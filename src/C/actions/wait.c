#include <stdio.h>
#include "wait.h"
// Wait actions. Also a fallback for actions
// that are tracked as consequences.

// Undo a unit waiting.
void REW_undoWait(struct REW_RewindEntry* entry) {
  struct REW_UnitCoords* unitCoords = (struct REW_UnitCoords*)entry->data;
  struct Unit* unit;
  u8 unitID;
  
  // Find unit.
  unitID = gBmMapUnit[unitCoords->y][unitCoords->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit)) {
    DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_UNDOWAIT_UNIT);
    return;
  }
  
  // Re-enable selecting unit.
  unit->state &= ~(US_UNSELECTABLE | US_HAS_MOVED);
}

// Redo a unit waiting.
void REW_redoWait(struct REW_RewindEntry* entry) {
  struct REW_UnitCoords* unitCoords = (struct REW_UnitCoords*)entry->data;
  struct Unit* unit;
  u8 unitID;
  
  // Find unit.
  unitID = gBmMapUnit[unitCoords->y][unitCoords->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit)) {
    DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_REDOWAIT_UNIT);
    return;
  }
  
  // Disable selecting unit.
  unit->state |= (US_UNSELECTABLE | US_HAS_MOVED);
}

// Track when a unit waits.
// Used as fallback if no other actions
// have been tracked yet for this sequence.
void REW_actionWait(u8 x, u8 y) {
  struct REW_RewindEntry* entry;
  struct REW_UnitCoords* unitCoords;
  
  // Iterate over sequence and search for an action.
  // If no action present, "wait" will be added as the action.
  if (!(REW_isSequenceEmpty(REW_curSequence))) {
    entry = REW_curSequence->entry;
    
    while (entry != NULL) {
      
      // If sequence already contains an action,
      // don't add additional "wait" action.
      if (REW_isRewindEntryAnAction(entry))
        return;
      
      entry = REW_nextEntry(REW_curSequence, entry);
    }
  }
  
  // No action in sequence.
  // Create new RewindEntry for UNIT_ACTION_WAIT.
  entry = REW_mallocNewRewindEntry(REW_ENTRY_UNITCOORDS_SIZE);
  if (entry == NULL)
    return;
  entry->diffType = UNIT_ACTION_WAIT;
  
  // Track unit's X, Y.
  unitCoords = (struct REW_UnitCoords*)entry->data;
  unitCoords->x = x;
  unitCoords->y = y;
  
  // Align entry.
  REW_alignEntry();
}