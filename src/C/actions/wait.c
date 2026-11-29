#include <stdio.h>
#include "wait.h"
// Wait actions. Also a fallback for actions
// that are tracked as consequences.

// Undo a unit waiting.
void REW_undoWait(struct REW_RewindEntry* entry) {
  struct REW_Wait* wait = (struct REW_Wait*)entry->data;
  struct Unit* unit;
  u8 unitID;
  
  // Find unit.
  unitID = gBmMapUnit[wait->y][wait->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit)) {
    // FIXME, add debug printing, we're not supposed to get here!
    return;
  }
  
  // Re-enable selecting unit.
  unit->state &= ~(US_UNSELECTABLE | US_HAS_MOVED);
}

// Redo a unit waiting.
void REW_redoWait(struct REW_RewindEntry* entry) {
  struct REW_Wait* wait = (struct REW_Wait*)entry->data;
  struct Unit* unit;
  u8 unitID;
  
  // Find unit.
  unitID = gBmMapUnit[wait->y][wait->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit)) {
    // FIXME, add debug printing, we're not supposed to get here!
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
  struct REW_Wait* wait;
  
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
  entry = REW_mallocNewRewindEntry(REW_ACTION_WAIT_SIZE);
  if (entry == NULL)
    return;
  entry->diffType = UNIT_ACTION_WAIT;
  
  // Track unit's X, Y.
  wait = (struct REW_Wait*)entry->data;
  wait->x = x;
  wait->y = y;
  
  // Align entry.
  REW_alignEntry();
}