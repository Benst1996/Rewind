#include <stdio.h>
#include "combat.h"

// Undo combat where target is obstacle (snag or wall).
void REW_undoObstacleCombat(struct REW_RewindEntry* entry) {
  struct Trap* trapData = (struct Trap*)entry->data;
  struct Trap* trap = GetTypedTrapAt(trapData->xPos, trapData->yPos, trapData->type);
  
  if (trap != NULL) {
    
    // Obstacle was not destroyed.
    // Update HP.
    trap->extra -= trapData->extra;
  } else {
    
    // Obstacle was destroyed.
    // Undo map change.
    int mapChangeID = GetMapChangeIdAt(trapData->xPos, trapData->yPos);
    UntriggerMapChange(mapChangeID, 0, NULL);
    
    // Add obstacle back as trap.
    AddTrap(trapData->xPos, trapData->yPos, trapData->type, 0 - trapData->extra);
  }
}

// Redo combat where target is obstacle (snag or wall).
void REW_redoObstacleCombat(struct REW_RewindEntry* entry) {
  struct Trap* trapData = (struct Trap*)entry->data;
  struct Trap* trap = GetTypedTrapAt(trapData->xPos, trapData->yPos, trapData->type);
  
  // Update obstacle HP.
  trap->extra += trapData->extra;
  
  if (trap->extra == 0) {
    
    // Obstacle was destroyed.
    // Remove obstacle.
    RemoveTrap(trap);
    
    // Redo map change.
    int mapChangeID = GetMapChangeIdAt(trapData->xPos, trapData->yPos);
    TriggerMapChanges(mapChangeID, 0, NULL);
  }
}

// Undo generic combat action.
void REW_undoCombat(struct REW_RewindEntry* entry) {
  u8 unitID = 0;
  struct Unit* unit;
  struct Unit* supporterUnit;
  struct Trap* trap;
  struct REW_UnitCoords* unitCoords;
  struct REW_UnitDefData* unitDefData = NULL;
  struct REW_UnitChangeData* unitChangeData = NULL;
  u8* unitArr;
  int i, unitSupporterCount, unitSupporterIndex;
  int changeCount = entry->size - (REW_ENTRY_BASESIZE + REW_ENTRY_UNITCOORDS_SIZE);
  
  // Check if unit died.
  if ((entry->flags & REW_UNITDEATHMASK) == REW_UNITDIED_CLEARED) {
    
    // Unit died and got cleared.
    // entry->data is REW_UnitCoords followed by REW_UnitDefData followed by REW_UnitChangeData.
    unitCoords = (struct REW_UnitCoords*)entry->data;
    unitDefData = (struct REW_UnitDefData*)((u32)unitCoords + REW_ENTRY_UNITCOORDS_SIZE);
    unitChangeData = (struct REW_UnitChangeData*)((u32)unitDefData + REW_ENTRY_UNITDEFDATA_SIZE);
    
    // Re-load unit.
    unit = GetFreeUnit(unitDefData->allegiance << 6);
    if (unit == NULL) {
      DBG_displayDebugTextBG("Could not find free unit", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_UNDOCOMBAT_KILL_CLEAR);
      return;
    }
    
    // Store index, as it'll be cleared.
    i = unit->index;
    
    // Load unit from unitDefData.
    REW_loadUnit(unit, unitDefData, unitCoords->x, unitCoords->y);
    
    // Re-set index, as it got cleared.
    unit->index = i;
    
    // Also set exp to -1 as clear-on-death units don't gain exp.
    unit->exp = 0xFF;
    
    // REW_UnitDefData are not unitChangeData, so remove from changeCount.
    changeCount -= REW_ENTRY_UNITDEFDATA_SIZE;
    
  } else if ((entry->flags & REW_UNITDEATHMASK) == REW_UNITDIED_NOCLEAR) {
    
    // Unit died but did not get cleared.
    // entry->data is REW_UnitCoords followed by supporter values followed by REW_UnitChangeData.
    unitCoords = (struct REW_UnitCoords*)entry->data;
    // Supports size is unknown at this time.
    
    // Find unit.
    // TODO, this might find rescuee first. Handle rescuees!
    for (i = REW_UNITFACTIONMASK & entry->flags; i < (REW_UNITFACTIONMASK & entry->flags) + 0x40; i++) {
      unit = GetUnit(i);
      
      if (!UNIT_IS_VALID(unit))
        continue;
      
      if (unit->xPos == unitCoords->x && unit->yPos == unitCoords->y)
        break;
    }
    
    if (i >= (REW_UNITFACTIONMASK & entry->flags) + 0x40) {
      DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_UNDOCOMBAT_KILL_NOCLEAR);
      return;
    }
      
    // Re-set supports.
    unitSupporterCount = GetUnitSupporterCount(unit);
    for (i = 0; i < unitSupporterCount; i++) {
      
      supporterUnit = GetUnitSupporterUnit(unit, i);
      if (!supporterUnit)
        continue;
      
      unitSupporterIndex = GetUnitSupporterNum(supporterUnit, unit->pCharacterData->number);
      supporterUnit->supports[unitSupporterIndex] = entry->data[i + REW_ENTRY_UNITCOORDS_SIZE];
      unit->supports[i] = entry->data[i + REW_ENTRY_UNITCOORDS_SIZE];     // Main unit's supports also got cleared.
    }
    
    // Data after supports is REW_UnitChangeData.
    unitChangeData = (struct REW_UnitChangeData*)(entry->data + REW_ENTRY_UNITCOORDS_SIZE + unitSupporterCount);
    
    // support array is not unitChangeData, so remove from changeCount.
    changeCount -= unitSupporterCount;
  
  } else {
    
    // Unit did not die. entry->data is REW_UnitCoords followed by REW_UnitChangeData.
    unitCoords = (struct REW_UnitCoords*)entry->data;
    unitChangeData = (struct REW_UnitChangeData*)((u32)unitCoords + REW_ENTRY_UNITCOORDS_SIZE);
    
    // Find unit.
    unitID = gBmMapUnit[unitCoords->y][unitCoords->x];
    unit = GetUnit(unitID);
    if (!UNIT_IS_VALID(unit)) {
      DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_UNDOCOMBAT_NOKILL);
      return;
    }
  }
  
  // Change is offs and diff, so size / 2.
  changeCount /= 2;
  
  // Undo changes applied to unit due to combat.
  unitArr = (u8*)unit;
  for (int i = 0; i < changeCount; i++) {
    
    if (unitChangeData[i].offs < REW_UNITSIZE) {
      
      // If unit is riding ballista, alter relevant trap struct.
      if (unitChangeData[i].offs == REW_UNITOFFS_BALLISTA_ID) {
        unit->ballistaIndex = 0;    // Sometimes ballista-index is not cleared on unit-death.

        trap = GetTrap((unitArr[unitChangeData[i].offs] - unitChangeData[i].diff) & 0xFF);
        SetBallistaOccupied(trap);
        trap->xPos = unit->xPos;
        trap->yPos = unit->yPos;
      }
      
      // Undo generic changes applied to unit due to combat.
      unitArr[unitChangeData[i].offs] -= unitChangeData[i].diff;
    
    } else if (unitChangeData[i].offs < (REW_UNITOFFS_BWL + REW_BWLSIZE)) {
      
      // Undo BWL-data change.
      ((u8*)GetPidStats(unit->pCharacterData->number))[unitChangeData[i].offs - REW_UNITOFFS_BWL] -= unitChangeData[i].diff;
    
    } else if (unitChangeData[i].offs == REW_UNITOFFS_BALLISTA_USES) {
      
      // Undo/Incr. ballista uses.
      GetTrap(unit->ballistaIndex)->data[TRAP_EXTDATA_BLST_ITEMUSES] -= unitChangeData[i].diff;
    }
  }
  
  // Add unit to unit map in case they were cleared.
  gBmMapUnit[unit->yPos][unit->xPos] = unit->index;
}

// Redo generic combat action.
void REW_redoCombat(struct REW_RewindEntry* entry) {
  u8 unitID = 0;
  struct Unit* unit;
  struct Trap* trap;
  struct REW_UnitCoords* unitCoords;
  struct REW_UnitChangeData* unitChangeData = NULL;
  u8* unitArr;
  int unitSupporterCount;
  int changeCount = entry->size - (REW_ENTRY_BASESIZE + REW_ENTRY_UNITCOORDS_SIZE);
  
  // Check if unit died.
  if ((entry->flags & REW_UNITDEATHMASK) == REW_UNITDIED_CLEARED) {
    
    // Unit died and got cleared.
    // entry->data is REW_UnitCoords followed by REW_UnitDefData followed by REW_UnitChangeData.
    unitCoords = (struct REW_UnitCoords*)entry->data;
    unitChangeData = (struct REW_UnitChangeData*)(entry->data + REW_ENTRY_UNITCOORDS_SIZE + REW_ENTRY_UNITDEFDATA_SIZE);
    
    // Find unit.
    unit = GetUnit(gBmMapUnit[unitCoords->y][unitCoords->x]);
    if (!UNIT_IS_VALID(unit)) {
      DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_REDOCOMBAT_KILL_CLEAR);
      return;
    }
    
    // Mark unit slot as available.
    unit->pCharacterData = NULL;
    
    // Clear unit from unitMap.
    gBmMapUnit[unitCoords->y][unitCoords->x] = 0;
    
    // REW_UnitDefData are not unitChangeData, so remove from changeCount.
    changeCount -= REW_ENTRY_UNITDEFDATA_SIZE;
    
  } else if ((entry->flags & REW_UNITDEATHMASK) == REW_UNITDIED_NOCLEAR) {
    
    // Unit died but did not get cleared.
    // entry->data is REW_UnitCoords followed by supporter values followed by REW_UnitChangeData.
    unitCoords = (struct REW_UnitCoords*)entry->data;
    
    // Find unit.
    unit = GetUnit(gBmMapUnit[unitCoords->y][unitCoords->x]);
    if (!UNIT_IS_VALID(unit)) {
      DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_REDOCOMBAT_KILL_NOCLEAR);
      return;
    }
    
    // Clear supports.
    InitUnitsupports(unit);
    unitSupporterCount = GetUnitSupporterCount(unit);
    
    // Data after supports is REW_UnitChangeData.
    unitChangeData = (struct REW_UnitChangeData*)((u32)unitCoords + REW_ENTRY_UNITCOORDS_SIZE + unitSupporterCount);
    
    // Clear unit from unitMap.
    gBmMapUnit[unitCoords->y][unitCoords->x] = 0;
    
    // support array is not unitChangeData, so remove from changeCount.
    changeCount -= unitSupporterCount;
  
  } else {
    
    // Unit did not die. entry->data is REW_UnitCoords followed by REW_UnitChangeData.
    unitCoords = (struct REW_UnitCoords*)entry->data;
    unitChangeData = (struct REW_UnitChangeData*)((u32)unitCoords + REW_ENTRY_UNITCOORDS_SIZE);
    
    // Find unit.
    unitID = gBmMapUnit[unitCoords->y][unitCoords->x];
    unit = GetUnit(unitID);
    if (!UNIT_IS_VALID(unit)) {
      DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_REDOCOMBAT_NOKILL);
      return;
    }
  }
  
  // Change is offs and diff, so size / 2.
  changeCount /= 2;
  
  // Redo changes applied to unit due to combat.
  unitArr = (u8*)unit;
  for (int i = 0; i < changeCount; i++) {
    
    if (unitChangeData[i].offs < REW_UNITSIZE) {
      
      // If unit is riding ballista, alter relevant trap struct.
      if (unitChangeData[i].offs == REW_UNITOFFS_BALLISTA_ID) {
        trap = GetTrap(unit->ballistaIndex);
        
        if (GetUnitCurrentHp(unit) == 0)
          ClearBallistaOccupied(trap);
        
        trap->xPos = unit->xPos;
        trap->yPos = unit->yPos;
      }
      
      // Redo generic changes applied to unit due to combat.
      unitArr[unitChangeData[i].offs] += unitChangeData[i].diff;
    
    } else if (unitChangeData[i].offs < (REW_UNITOFFS_BWL + REW_BWLSIZE)) {
      
      // Redo BWL-data change.
      ((u8*)GetPidStats(unit->pCharacterData->number))[unitChangeData[i].offs - REW_UNITOFFS_BWL] += unitChangeData[i].diff;
    
    } else if (unitChangeData[i].offs == REW_UNITOFFS_BALLISTA_USES) {
      
      // Redo/Decr. ballista uses.
      GetTrap(unit->ballistaIndex)->data[TRAP_EXTDATA_BLST_ITEMUSES] += unitChangeData[i].diff;
    }
  }
}

// Returns updated version of what bu's BWL data would be after battle.
struct UnitUsageStats REW_applyBWLChanges(struct BattleUnit* bu) {
  struct UnitUsageStats* bwlPre = GetPidStats(bu->unit.pCharacterData->number);
  struct UnitUsageStats bwlPost;
  int bwlVal, battleMapType;
  
  // No BWL? We're done here.
  if (bwlPre == NULL)
    return bwlPost;
  
  // Make a copy of BWL and alter it to reflect situation post-combat.
  CpuCopy16(bwlPre, &bwlPost, REW_BWLSIZE);
  
  // Is target an obstacle? No BWL changes for you.
  if (!gBattleTarget.unit.index)
    return bwlPost;
  
  // expGain.
  // NPC and enemy expGain is tracked,
  // granted they don't gain exp in vanilla.
  if (bu->expGain) {
    bwlVal = bwlPost.expGained + bu->expGain;
    if (bwlVal > 4000)
      bwlVal = 4000;
    bwlPost.expGained = bwlVal;
  }
  
  // battleAmt.
  // Only allies are tracked.
  if (FACTION_BLUE == UNIT_FACTION(&bu->unit)) {
    bwlVal = bwlPost.battleAmt + 1;
    if (bwlVal > 4000)
      bwlVal = 4000;
    bwlPost.battleAmt = bwlVal;
  }
  
  // lossAmt.
  // Vanilla doesn't rewind lossAmt even when
  // restarting the chapter a unit died in.
  // To be consistent with that spirit, we also don't rewind
  // lossAmt even when the player rewinds to before the unit died.
  
  // deathSkirm, deathLoc, deathTurn, killerPid, deathCause.
  // We do track and rewind these though.
  // Based on PidStatsRecordDefeatInfo, 0x80A4684.
  // NPC and enemies defeats are also tracked if they have BWL
  // as evidenced from KillUnitOnCombatDeath, 08032728.
  if (((gBattleActor.unit.index == bu->unit.index) &&
       (GetUnitCurrentHp(&gBattleActor.unit) == 0)) ||
      ((gBattleTarget.unit.index == bu->unit.index) &&
       (GetUnitCurrentHp(&gBattleTarget.unit) == 0))) {      // Unit was killed.
    
    battleMapType = GetBattleMapKind();
  
    switch (battleMapType) {
      case BATTLEMAP_KIND_SKIRMISH:
        bwlPost.deathSkirm = true;
        bwlPost.deathLoc = gGMData.units[0].location;
        break;

      case BATTLEMAP_KIND_STORY:
      case BATTLEMAP_KIND_DUNGEON:
      default:
        bwlPost.deathSkirm = false;
        bwlPost.deathLoc = gPlaySt.chapterIndex;
        break;
    }
    
    bwlPost.deathTurn = gPlaySt.chapterTurnNumber;
    bwlPost.killerPid = gBattleActor.unit.index == bu->unit.index ?
                        gBattleTarget.unit.pCharacterData->number :
                        gBattleActor.unit.pCharacterData->number;
    bwlPost.deathCause = DEFEAT_CAUSE_COMBAT;
  }
  
  // winAmt.
  // Only allies are tracked.
  if (FACTION_BLUE == UNIT_FACTION(&bu->unit)) {
    if (((gBattleActor.unit.index == bu->unit.index) &&
         (GetUnitCurrentHp(&gBattleTarget.unit) == 0)) ||
        ((gBattleTarget.unit.index == bu->unit.index) &&
         (GetUnitCurrentHp(&gBattleActor.unit) == 0))) {       // Unit killed someone.
      
      if (bwlPost.winAmt < 1000)
        bwlPost.winAmt++;
    }
  }
  
  return bwlPost;
}

// Store unit's changes resulting from combat which unit survived.
//
// REW_RewindEntry.data[] is REW_UnitCoords followed by
// an array of REW_UnitChangeData which are byte-pairs of the form:
//  - byte offset. Apply diff to Unit + this offset.
//  - byte diff. Subtract diff from value at offset when undoing, add when redoing.
void REW_storeCombatData(struct Unit* unit,
                         struct BattleUnit* bu,
                         u32 postCombatStateMask,
                         struct REW_RewindSequence* rewindSeq,
                         struct REW_RewindEntry* rewindEntry) {
  struct Unit buCopy;
  struct UnitUsageStats* bwlPre;
  struct UnitUsageStats bwlPost;
  u8* unitPre = (u8*)unit;
  u8* unitPost = (u8*)&buCopy;
  u8 diff;
  int i;
  int changeIdx = 0;
  struct REW_UnitCoords* unitCoords;
  struct REW_UnitChangeData* unitChangeData;
  
  // Unit survived.
  rewindEntry->flags = REW_UNITALIVE | UNIT_FACTION(unit);
  
  // Apply corrections first. Based on UpdateUnitFromBattle, 0x802C1EC.
  CpuCopy16(bu, &buCopy, REW_UNITSIZE);
  
  //  - ConBonus & movBonus are actually con & mov for battle unit.
  buCopy.conBonus = bu->unit.conBonus - UNIT_CON(unit);
  buCopy.movBonus = bu->unit.movBonus - UNIT_MOV(unit);
  
  //  - Weapon slot index. From BattleApplyUnitUpdates, 0x802C028.
  if (bu->canCounter)
    buCopy.items[bu->weaponSlotIndex] = bu->weapon;
  
  //  - Newly applied/removed status.
  if (bu->statusOut >= 0)
    SetUnitStatus(&buCopy, bu->statusOut);
  
  //  - Statups due to lvlup. Also run UnitCheckStatCaps.
  buCopy.maxHP += bu->changeHP;
  buCopy.pow   += bu->changePow;
  buCopy.skl   += bu->changeSkl;
  buCopy.spd   += bu->changeSpd;
  buCopy.def   += bu->changeDef;
  buCopy.res   += bu->changeRes;
  buCopy.lck   += bu->changeLck;
  UnitCheckStatCaps(&buCopy);
  
  //  - Weapon proficiency.
  i = GetBattleUnitUpdatedWeaponExp(bu);
  if (i > 0)
    buCopy.ranks[bu->weaponType] = i;

  //  - Item re-ordering.
  UnitRemoveInvalidItems(&buCopy);
  
  //  - unitState postCombat.
  buCopy.state |= postCombatStateMask;
  
  // Allocate space for combat data (x and y).
  // Return if no space available.
  if (!REW_mallocSize(rewindEntry, REW_ENTRY_UNITCOORDS_SIZE))
    return;
  unitCoords = (struct REW_UnitCoords*)rewindEntry->data;
  unitChangeData = (struct REW_UnitChangeData*)((u32)unitCoords + REW_ENTRY_UNITCOORDS_SIZE);
  
  //  - X and Y position.
  unitCoords->x = unit->xPos;
  unitCoords->y = unit->yPos;
  
  // Now store changes of unit.
  //  - Generic changes.
  for (i = 0; i < REW_UNITSIZE; i++) {
    diff = unitPost[i] - unitPre[i];
    if (diff) {
      
      // Allocate space for unitChangeData element.
      if (!REW_mallocSize(rewindEntry, REW_ENTRY_UNITCHANGEDATA_ELEMENTSIZE))
        return;
      
      unitChangeData[changeIdx].offs = i;
      unitChangeData[changeIdx].diff = diff;
      changeIdx += 1;
    }
  }
  
  //  - BWL changes.
  bwlPre = GetPidStats(bu->unit.pCharacterData->number);
  if (bwlPre != NULL) {
    bwlPost = REW_applyBWLChanges(bu);
    
    for (i = 0; i < REW_BWLSIZE; i++) {
      diff = ((u8*)(&bwlPost))[i] - ((u8*)bwlPre)[i];
      if (diff) {
        
        // Allocate space for unitChangeData element.
        if (!REW_mallocSize(rewindEntry, REW_ENTRY_UNITCHANGEDATA_ELEMENTSIZE))
          return;
        
        unitChangeData[changeIdx].offs = REW_UNITOFFS_BWL + i;
        unitChangeData[changeIdx].diff = diff;
        changeIdx += 1;
      }
    }
  }
  
  //  - Ballista uses. BattleApplyBallistaUpdates, 0x802C300.
  if (buCopy.ballistaIndex != 0 && bu->weapon != 0) {
    diff = GetItemUses(bu->weapon) - GetTrap(buCopy.ballistaIndex)->data[TRAP_EXTDATA_BLST_ITEMUSES];
    if (diff) {
      
      // Allocate space for unitChangeData element.
      if (!REW_mallocSize(rewindEntry, REW_ENTRY_UNITCHANGEDATA_ELEMENTSIZE))
        return;
      
      unitChangeData[changeIdx].offs = REW_UNITOFFS_BALLISTA_USES;
      unitChangeData[changeIdx].diff = diff;
      changeIdx += 1;
    }
  }
  
  // Align entry.
  REW_alignEntry();
}

// Store unit's changes resulting from combat in which the unit died.
// We re-load the unit and track all the data that differs
// from the current unit before they get cleared.
//
// If the dead unit doesn't get cleared REW_RewindEntry.data[] contains:
//  - REW_UnitCoords.
//  - support values of unit's allies. These need to be re-set
//    when undoing death, and unset when redoing death.
//  - an array of REW_UnitChangeData which tracks the data
//    that differs between loaded unit and unit to be cleared.
//
// If the dead unit does get cleared REW_RewindEntry.data[] contains:
//  - REW_UnitCoords.
//  - an instance of REW_UnitDefData. This will form
//    the unitDefinition from which unit will be loaded.
//  - an array of REW_UnitChangeData.
void REW_storeCombatDataDead(struct Unit* unit,
                             struct BattleUnit* bu,
                             u32 postCombatStateMask,
                             struct REW_RewindSequence* rewindSeq,
                             struct REW_RewindEntry* rewindEntry) {
  struct UnitUsageStats* bwlPre;
  struct UnitUsageStats bwlPost;
  int i, unitSupporterIndex, unitSupporterCount;
  int changeIdx = 0;
  u8 diff;
  struct Unit referenceUnit;
  struct Unit* supporterUnit;
  struct REW_UnitCoords* unitCoords;
  struct REW_UnitChangeData* unitChangeData = NULL;
  struct REW_UnitDefData* unitDefData = (struct REW_UnitDefData*)rewindEntry->data;
  u8* supports;
  
  // Confirm unit that died will be cleared from UnitArrray.
  // Based on UnitKill, 080183FC.
  if ((UNIT_FACTION(unit) == FACTION_BLUE) && (!UNIT_IS_PHANTOM(unit))) {
    
    // Unit won't get cleared.
    rewindEntry->flags = UNIT_FACTION(unit) | REW_UNITDIED_NOCLEAR;
    
    // Track supports. These will be cleared post-death.
    unitSupporterCount = GetUnitSupporterCount(unit);
    
    // Allocate space for x, y and support values.
    // Return if no space available.
    if (!REW_mallocSize(rewindEntry, REW_ENTRY_UNITCOORDS_SIZE + unitSupporterCount))
      return;
    
    // Set unit x and y.
    unitCoords = (struct REW_UnitCoords*)rewindEntry->data;
    unitCoords->x = unit->xPos;
    unitCoords->y = unit->yPos;
    
    // Track supports.
    supports = (u8*)((u32)unitCoords + REW_ENTRY_UNITCOORDS_SIZE);
    for (i = 0; i < unitSupporterCount; i++) {
      
      supporterUnit = GetUnitSupporterUnit(unit, i);
      if (!supporterUnit)
        continue;
      
      unitSupporterIndex = GetUnitSupporterNum(supporterUnit, unit->pCharacterData->number);
      supports[i] = supporterUnit->supports[unitSupporterIndex];
    }
    
    // Set unitChangeData to be after supports.
    unitChangeData = (struct REW_UnitChangeData*)((u32)supports + unitSupporterCount);
    
    // Copy unit.
    CpuCopy32(unit, &referenceUnit, REW_UNITSIZE);

    // Apply these changes, which will be applied postcombat, to the referenceUnit.
    referenceUnit.state |= postCombatStateMask;
    
    // Remove ballista if unit is riding one.
    referenceUnit.state &= ~US_IN_BALLISTA;
    referenceUnit.ballistaIndex = 0;
    
  } else {
    
    // Unit will get cleared.
    rewindEntry->flags = UNIT_FACTION(unit) | REW_UNITDIED_CLEARED;
    
    // Allocate space for x, y and unitDefData.
    if (!REW_mallocSize(rewindEntry, REW_ENTRY_UNITCOORDS_SIZE + REW_ENTRY_UNITDEFDATA_SIZE))
      return;
    
    // Set unit x and y.
    unitCoords = (struct REW_UnitCoords*)rewindEntry->data;
    unitCoords->x = unit->xPos;
    unitCoords->y = unit->yPos;
    
    // Set unitDefData before unitChangeData, after x and y.
    unitDefData = (struct REW_UnitDefData*)((u32)unitCoords + REW_ENTRY_UNITCOORDS_SIZE);
    unitChangeData = (struct REW_UnitChangeData*)((u32)unitDefData + REW_ENTRY_UNITDEFDATA_SIZE);
    
    // Build unitDefData.
    unitDefData->charIndex =          unit->pCharacterData->number;
    unitDefData->classIndex =         unit->pClassData->number;
    unitDefData->itemDrop =           ((unit->state / US_DROP_ITEM) & 1);
    unitDefData->allegiance =         (unit->index) >> 6;
    unitDefData->level =              unit->level & 0x1F;
    
    // Load unit from unitDefData.
    REW_loadUnit(&referenceUnit, unitDefData, unit->xPos, unit->yPos);
    
    // Copy over differences we don't want to track.
    referenceUnit.exp = 0xFF;               // non-blue and phantom units don't gain exp.
    referenceUnit.index = unit->index;      // Don't alter unit index in gUnitArray.
                                            // Unit might be loaded in different slot, that's okay.
    referenceUnit.pMapSpriteHandle = unit->pMapSpriteHandle;   // Need a new one when reloading.
  }
  
  // Now store changes of unit.
  //  - Generic changes.
  u8* unit1 = (u8*)&referenceUnit;
  u8* unit2 = (u8*)unit;
  
  for (i = 0; i < REW_UNITSIZE; i++) {
    diff = unit1[i] - unit2[i];
    
    if (diff) {
      
      // Allocate space for unitChangeData element.
      if (!REW_mallocSize(rewindEntry, REW_ENTRY_UNITCHANGEDATA_ELEMENTSIZE))
        return;
      
      unitChangeData[changeIdx].offs = i;
      unitChangeData[changeIdx].diff = diff;
      changeIdx += 1;
    }
  }
  
  //  - BWL changes.
  bwlPre = GetPidStats(unit->pCharacterData->number);
  if (bwlPre != NULL) {
    bwlPost = REW_applyBWLChanges(bu);
    
    for (i = 0; i < REW_BWLSIZE; i++) {
      diff = ((u8*)(&bwlPost))[i] - ((u8*)bwlPre)[i];
      if (diff) {
        
        // Allocate space for unitChangeData element.
        if (!REW_mallocSize(rewindEntry, REW_ENTRY_UNITCHANGEDATA_ELEMENTSIZE))
          return;
        
        unitChangeData[changeIdx].offs = REW_UNITOFFS_BWL + i;
        unitChangeData[changeIdx].diff = diff;
        changeIdx += 1;
      }
    }
  }
  
  //  - Ballista uses. BattleApplyBallistaUpdates, 0x802C300.
  if (unit->ballistaIndex != 0 && bu->weapon != 0) {
    diff = GetItemUses(bu->weapon) - GetTrap(unit->ballistaIndex)->data[TRAP_EXTDATA_BLST_ITEMUSES];
    if (diff) {
      
      // Allocate space for unitChangeData element.
      if (!REW_mallocSize(rewindEntry, REW_ENTRY_UNITCHANGEDATA_ELEMENTSIZE))
        return;
      
      unitChangeData[changeIdx].offs = REW_UNITOFFS_BALLISTA_USES;
      unitChangeData[changeIdx].diff = diff;
      changeIdx += 1;
    }
  }
  
  // Align entry.
  REW_alignEntry();
}

// Store changes resulting from a combat action.
void REW_actionCombat() {
  struct REW_RewindSequence* rewindSeq = REW_curSequence;
  struct REW_RewindEntry* rewindEntry;
  struct Unit* actor  = GetUnit(gBattleActor.unit.index);
  struct Unit* target = GetUnit(gBattleTarget.unit.index);
  
  // Actor.
  // Allocate new rewindEntry.
  rewindEntry = REW_mallocNewRewindEntry(0);
  if (rewindEntry == NULL)
    return;
  rewindEntry->diffType = UNIT_ACTION_COMBAT;   //  TODO Incorporate deaths and/or other flags.
  
  if (gBattleActor.unit.curHP == 0) {
    // TODO handle death.
    //  -- PidStatsRecordBattleRes, record win if actor is blue.
    //  -- Dead enemies get cleared from Unit* array.
    //  -- TryRemoveUnitFromBallista
    //  - Item drop
    //  - Rescue drop

    // Unset this value. Unit isn't hidden before combat,
    // but is hidden right now due to MU taking the place of standingSprite.
    // Unit will also be hidden post-combat (due to dying), so we need to
    // unset this bit to track that difference.
    actor->state &= ~US_HIDDEN;

    REW_storeCombatDataDead(actor,
                            &gBattleActor,
                            US_HIDDEN | US_UNSELECTABLE | US_DEAD,
                            rewindSeq,
                            rewindEntry);
    
    // Re-set this value.
    actor->state |= US_HIDDEN;
    
  } else {
    REW_storeCombatData(actor,
                        &gBattleActor,
                        US_HIDDEN | US_UNSELECTABLE,
                        rewindSeq,
                        rewindEntry);
  }
  
  // Target.
  // Allocate new rewindEntry.
  rewindEntry = REW_mallocNewRewindEntry(0);
  if (rewindEntry == NULL)
    return;
  
  if (target) {
    rewindEntry->diffType = UNIT_ACTION_COMBAT;   //  TODO Incorporate deaths and/or other flags.
    
    if (gBattleTarget.unit.curHP == 0) {
      // TODO handle death.
      //  -- PidStatsRecordBattleRes, record loss if target is blue.
      //  -- Dead enemies get cleared from Unit* array.
      //  -- TryRemoveUnitFromBallista
      //  - Item drop
      //  - Rescue drop
      
      REW_storeCombatDataDead(target,
                              &gBattleTarget,
                              US_HIDDEN | US_DEAD,
                              rewindSeq,
                              rewindEntry);
    } else {
      REW_storeCombatData(target,
                          &gBattleTarget,
                          0,
                          rewindSeq,
                          rewindEntry);
    }
  } else  {
    // Obstacle.
    struct Trap* trap = GetTrapAt(gBattleTarget.unit.xPos, gBattleTarget.unit.yPos);
    
    rewindEntry->diffType = REW_ACTION_BREAK;   // Snags & walls.
    rewindEntry->flags = 0;
    
    // If terrain is wall, do nothing, if snag, orr 1 with flags.
    if (gBmMapTerrain[gBattleTarget.unit.yPos][gBattleTarget.unit.xPos] == REW_SNAG_ID)
      rewindEntry->flags |= REW_OBSTACLE_SNAG;
    
    // Allocate space for trapData.
    // Return if no space available.
    if (!REW_mallocSize(rewindEntry, REW_ENTRY_OBSTACLE_BASESIZE))
      return;
    
    struct Trap* trapData = (struct Trap*)rewindEntry->data;
    trapData->xPos = trap->xPos;
    trapData->yPos = trap->yPos;
    trapData->type = trap->type;
    trapData->extra = gBattleTarget.unit.curHP - trap->extra;
    
    // Align entry.
    REW_alignEntry();
  }
}