#include <stdio.h>
#include "phaseChange.h"

// Undo phase change action.
void REW_undoPhaseChange(struct REW_RewindEntry* entry) {
  struct Unit* unit;
  struct REW_UnitCoords* unitCoords;
  
  // Set phase to phase prior to phase change.
  gPlaySt.faction = (entry->flags & REW_PHASE_PRE_MASK) << 6;
  
  // Decrement turn counter.
  if (entry->flags & REW_PHASECHANGE_TURNINCR)
    gPlaySt.chapterTurnNumber--;
  
  // Set relevant units to unavailable.
  for (int i = 0; i < entry->size - REW_ENTRY_BASESIZE; i += REW_ENTRY_UNITCOORDS_SIZE) {
    
    // Find unit's x, y.
    unitCoords = (struct REW_UnitCoords*)(&entry->data[i]);
    
    // Find unit.
    unit = GetUnit(gBmMapUnit[unitCoords->y][unitCoords->x]);
    if (!UNIT_IS_VALID(unit)) {
      DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_UNDOPHASECHANGE_UNIT);
      return;
    }
    
    // Set unit as unavailable.
    unit->state |= US_UNSELECTABLE;
  }
}


// Redo phase change action.
void REW_redoPhaseChange(struct REW_RewindEntry* entry) {
  struct Unit* unit;
  struct REW_UnitCoords* unitCoords;
  
  // Set phase to phase after phase change.
  gPlaySt.faction = (entry->flags & REW_PHASE_POST_MASK) << 4;
  
  // Increment turn counter.
  if (entry->flags & REW_PHASECHANGE_TURNINCR)
    gPlaySt.chapterTurnNumber++;
  
  // Set relevant units to available.
  for (int i = 0; i < entry->size - REW_ENTRY_BASESIZE; i += REW_ENTRY_UNITCOORDS_SIZE) {
    
    // Find unit's x, y.
    unitCoords = (struct REW_UnitCoords*)(&entry->data[i]);
    
    // Find unit.
    unit = GetUnit(gBmMapUnit[unitCoords->y][unitCoords->x]);
    if (!UNIT_IS_VALID(unit)) {
      DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_REDOPHASECHANGE_UNIT);
      return;
    }
    
    // Set unit as available.
    unit->state &= ~(US_UNSELECTABLE | US_HAS_MOVED);
  }
}

// Given phase, determine next phase.
// Also increment turn if phase change would do so.
// Also indicate if next phase is skipped.
u8 REW_nextPhase(u8 phase, u8* turn, u8* skip) {
  u8 nextPhase = FACTION_BLUE;
  
  switch(phase) {
    case FACTION_BLUE:
      nextPhase = FACTION_RED;
      break;
    case FACTION_RED:
      nextPhase = FACTION_GREEN;
      break;
    case FACTION_GREEN:
    default:
      *turn += 1;
  }
  
  if (GetPhaseAbleUnitCount(nextPhase) == 0)
    *skip = true;
  
  return nextPhase;
}

// Start phase change sequence.
// Track greyed out units.
void REW_actionPhaseChangeStart() {
  u8 nextPhase, turnIncr = 0, skip = false;
  int counter = 0, unitID, unitIDCurrFaction;
  struct Unit* unit;
  struct REW_UnitCoords* unitCoords;
  struct REW_RewindEntry* entry;
  
  nextPhase = REW_nextPhase(gPlaySt.faction, &turnIncr, &skip);
  
  // Create new entry.
  entry = REW_mallocNewRewindEntry(REW_ENTRY_PHASECHANGEDATA_BASESIZE);
  if (entry == NULL)
    return;
  entry->diffType = REW_ACTION_PHASECHANGE;
  
  // Setup flags.
  entry->flags = 0;
  entry->flags |= (gPlaySt.faction >> 6);
  entry->flags |= (nextPhase >> 4);
  if (turnIncr) { entry->flags |= REW_PHASECHANGE_TURNINCR; }
  if (skip) { entry->flags |= REW_PHASECHANGE_SKIPPHASE; }
  
  // Track current phase unit if they performed action during their phase.
  for (unitID = 1; unitID < 0x40; unitID++) {
    unitIDCurrFaction = unitID + gPlaySt.faction;
    unit = GetUnit(unitIDCurrFaction);
    if (UNIT_IS_VALID(unit)) {
      if (unit->state & US_UNSELECTABLE) {
        
        // Allocate additional space.
        if (!(REW_mallocSize(entry, REW_ENTRY_UNITCOORDS_SIZE)))
          return;
        
        // Store unit's x, y.
        unitCoords = (struct REW_UnitCoords*)(&entry->data[counter * REW_ENTRY_UNITCOORDS_SIZE]);
        unitCoords->x = unit->xPos;
        unitCoords->y = unit->yPos;
        
        // Increment counter.
        counter++;
      }
    }
  }
  
  // Align rewindEntry.
  REW_alignEntry();
}

// Track support exp gains.
// Mimics ProcessTurnSupportExp 0x8028434,
// but adds exp gains to rewind data.
void REW_actionPhaseChangeSuppports() {
  int i, j, jMax, k, exp;
  bool rewindEntryAllocated;
  struct REW_RewindEntry* entry;
  struct REW_UnitCoords* unitCoords;
  struct REW_UnitChangeData* unitChangeData;
  struct Unit* unit, *other;

  if (gPlaySt.chapterTurnNumber == 1)
    return;

  if (gPlaySt.chapterStateBits & 0x80)   // PLAY_FLAG_EXTRA_MAP
    return;

  // Iterate over units.
  for (i = 1; i < 0x40; i++) {
    
    // This unit has yet to have a rewindEntry allocated for them.
    rewindEntryAllocated = false;
    
    unit = GetUnit(i);

    if (!UNIT_IS_VALID(unit))
      continue;

    if (unit->state & US_UNAVAILABLE)
      continue;

    if (GetUnitTotalSupportLevel(unit) >= REW_MAX_SIMULTANEOUS_SUPPORT_COUNT)
      continue;
    
    k = 0;
    jMax = GetUnitSupporterCount(unit);
    for (j = 0; j < jMax; j++) {
      other = GetUnitSupporterUnit(unit, j);

      if (!other)
        continue;

      if (other->state & US_UNAVAILABLE)
        continue;

      if (UNIT_FACTION(other) != FACTION_BLUE)
        continue;

      switch (RECT_DISTANCE(unit->xPos, unit->yPos, other->xPos, other->yPos)) {
        case 0:
          if (!(unit->rescue == other->index))
            continue;
          break;

        case 1:
          if ((unit->state & US_RESCUED) || (other->state & US_RESCUED))
            continue;
          break;

        default:
          continue;
      }

      if (GetUnitTotalSupportLevel(other) < REW_MAX_SIMULTANEOUS_SUPPORT_COUNT) {
        exp = unit->supports[j];
        UnitGainSupportExp(unit, j);
        exp = unit->supports[j] - exp;
        
        // Add support gain to unit change data.
        if (exp) {
          
          // First time a support gained for the unit.
          if (!(rewindEntryAllocated)) {
            
            // Allocate space for new rewindEntry.
            entry = REW_mallocNewRewindEntry(REW_ENTRY_UNITCOORDS_SIZE);
            if (entry == NULL)
              return;
            entry->diffType = REW_CONSEQ_UNITCHANGE;
            entry->flags = 0;
            
            // Track support exp gains, if unit gets any.
            unitCoords = (struct REW_UnitCoords*)entry->data;
            unitChangeData = (struct REW_UnitChangeData*)((u32)unitCoords + REW_ENTRY_UNITCOORDS_SIZE);
            
            // Add x, y.
            unitCoords->x = unit->xPos;
            unitCoords->y = unit->yPos;
            
            rewindEntryAllocated = true;
          }
          
          // Allocate additional space.
          if (!(REW_mallocSize(entry, REW_ENTRY_UNITCHANGEDATA_ELEMENTSIZE)))
            return;
          
          unitChangeData[k].offs = 0x32 + j;
          unitChangeData[k].diff = exp;
          k++;
        }
      }
    }
    
    // If any support exp was gained, align rewindEntry.
    if (rewindEntryAllocated) {
      
      // Align rewindEntry.
      REW_alignEntry();
    }
  }
}

// Track:
//  - Status (unit can recover from status),
//  - HP (unit can lose health due to poison,
//        or gain health due to healtile),
// Doesn't track BWL Favoritism. TODO
void REW_actionPhaseChangeTrackStatus() {
  u8* unit;
  struct Unit* unit2;
  const int unitIDEnd = gPlaySt.faction + 0x40;
  u8* phaseChangeBuffer = (u8*)REW_rewindBuffer;    // Tracks all units' changes
  
  // Empty phaseChangeBuffer.
  CpuFastFill(0, phaseChangeBuffer, REW_PHASECHANGEBUFFER_ENTRYSIZE * 0x40);
  
  // Track unit stats that might change during phase change.
  for (int unitID = gPlaySt.faction + 1; unitID < unitIDEnd; unitID++) {
    unit2 = GetUnit(unitID);
    if (!UNIT_IS_VALID(unit2))
      continue;
    unit = (u8*)unit2;
    
    // Track unit hp change (healtiles, poison & gorgon egg hatching can change HP).
    phaseChangeBuffer[unitID * REW_PHASECHANGEBUFFER_ENTRYSIZE + 0] = 0x13;
    phaseChangeBuffer[unitID * REW_PHASECHANGEBUFFER_ENTRYSIZE + 1] = unit[0x13];
    
    // Track status, torch, barrier.
    phaseChangeBuffer[unitID * REW_PHASECHANGEBUFFER_ENTRYSIZE + 2] = 0x30;
    phaseChangeBuffer[unitID * REW_PHASECHANGEBUFFER_ENTRYSIZE + 3] = unit[0x30];
    phaseChangeBuffer[unitID * REW_PHASECHANGEBUFFER_ENTRYSIZE + 4] = 0x31;
    phaseChangeBuffer[unitID * REW_PHASECHANGEBUFFER_ENTRYSIZE + 5] = unit[0x31];
    
    // Fill leftover space with unit index as this value shouldn't change.
    phaseChangeBuffer[unitID * REW_PHASECHANGEBUFFER_ENTRYSIZE + 6] = 0xB;
    phaseChangeBuffer[unitID * REW_PHASECHANGEBUFFER_ENTRYSIZE + 7] = unit[0xB];
    
    // We don't track BWL-favoritism. TODO
  }
  
  // Call to REW_actionPhaseChangeTrackStatus replaced
  // the call to this function, so we call it here.
  TickActiveFactionTurn();
}

// Add rewind entries for values tracked in
// REW_actionPhaseChangeTrackStatus if these
// values changed.
void REW_actionPhaseChangeRecordStatus() {
  int i, j, diff, offs;
  bool rewindEntryAllocated = false;
  u8* unit;
  struct Unit* unit2;
  struct REW_RewindEntry* entry;
  struct REW_UnitCoords* unitCoords;
  struct REW_UnitChangeData* unitChangeData;
  const int unitIDEnd = gPlaySt.faction + 0x40;
  u8* phaseChangeBuffer = (u8*)REW_rewindBuffer;    // Tracks all units' changes
  
  // Add changed unit stats to rewind data.
  for (int unitID = gPlaySt.faction + 1; unitID < unitIDEnd; unitID++) {
    unit2 = GetUnit(unitID);
    if (!UNIT_IS_VALID(unit2))
      continue;
    unit = (u8*)unit2;
    
    // Add changed unit data to new rewind entry.
    j = 0;
    for (i = 0; i < REW_PHASECHANGEBUFFER_ENTRYSIZE; i += 2) {
      offs = unitID * REW_PHASECHANGEBUFFER_ENTRYSIZE + i;
      diff = unit[phaseChangeBuffer[offs]] - phaseChangeBuffer[offs + 1];
      
      if (diff) {
        
        // First data changed for a unit.
        if (!(rewindEntryAllocated)) {
          
          // Allocate space for new rewindEntry.
          entry = REW_mallocNewRewindEntry(REW_ENTRY_UNITCOORDS_SIZE);
          if (entry == NULL)
            return;
          entry->diffType = REW_CONSEQ_UNITCHANGE;
          entry->flags = unitID & REW_UNITFACTIONMASK;
          
          // Add x, y.
          unitCoords = (struct REW_UnitCoords*)entry->data;
          unitCoords->x = unit2->xPos;
          unitCoords->y = unit2->yPos;
          
          // Add changed unit data to new rewind entry.
          unitChangeData = (struct REW_UnitChangeData*)((u32)unitCoords + REW_ENTRY_UNITCOORDS_SIZE);
          
          rewindEntryAllocated = true;
        }
        
        // Allocate additional space.
        if (!(REW_mallocSize(entry, REW_ENTRY_UNITCHANGEDATA_ELEMENTSIZE)))
          return;
        
        unitChangeData[j].offs = phaseChangeBuffer[offs];
        unitChangeData[j].diff = diff;
        j++;
      }
    }
    
    // If any unit data changed, align rewindEntry.
    if (rewindEntryAllocated) {
      
      // Align rewindEntry.
      REW_alignEntry();
      
      // This unit's rewindEntry is finalized.
      // The next unit will need their own rewindEntry again.
      rewindEntryAllocated = false;
    }
  }
}