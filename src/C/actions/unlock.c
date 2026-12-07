#include <stdio.h>
#include "unlock.h"
// "Door" & "Chest" actions.
// "Unlock" staff action can be found in "staff.c".

// Undo a chest being opened.
void REW_undoChestOpened(struct REW_RewindEntry* entry) {
  struct REW_UnitCoords* unitCoords = (struct REW_UnitCoords*)entry->data;
  struct Unit* unit;
  u8 unitID;
  int item;
  
  // Find unit.
  unitID = gBmMapUnit[unitCoords->y][unitCoords->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit)) {
    DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_UNDOCHEST_UNIT);
    return;
  }
  
  // Re-enable selecting unit.
  unit->state &= ~US_UNSELECTABLE;
  
  // Increment key item uses.
  item = unit->items[entry->flags];
  if (!(GetItemAttributes(item) & IA_UNBREAKABLE))
    unit->items[entry->flags] += (1 << 8);
  
  // Close chest.
  UntriggerMapChange(GetMapChangeIdAt(unitCoords->x, unitCoords->y), 0, NULL);
}

// Redo a chest being opened.
void REW_redoChestOpened(struct REW_RewindEntry* entry) {
  struct REW_UnitCoords* unitCoords = (struct REW_UnitCoords*)entry->data;
  struct Unit* unit;
  u8 unitID;
  int item;
  
  // Find unit.
  unitID = gBmMapUnit[unitCoords->y][unitCoords->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit)) {
    DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_REDOCHEST_UNIT);
    return;
  }
  
  // Disable selecting unit.
  unit->state |= US_UNSELECTABLE;
  
  // Decrement key item uses.
  item = unit->items[entry->flags];
  if (!(GetItemAttributes(item) & IA_UNBREAKABLE))
    unit->items[entry->flags] -= (1 << 8);
  
  // Open chest.
  TriggerMapChanges(GetMapChangeIdAt(unitCoords->x, unitCoords->y), 0, NULL);
}

// Track when a unit opens a chest.
void REW_actionOpenChest(u8 itemSlot) {
  struct REW_RewindEntry* entry;
  struct REW_UnitCoords* unitCoords;
  
  // If itemSlot is not in [0, 4]
  // force it to be 0.
  if (itemSlot > 4)
    itemSlot = 0;
  
  // Create new RewindEntry for UNIT_ACTION_CHEST.
  entry = REW_mallocNewRewindEntry(REW_ENTRY_UNITCOORDS_SIZE);
  if (entry == NULL)
    return;
  entry->diffType = UNIT_ACTION_CHEST;
  
  // Track itemSlot.
  entry->flags = itemSlot;
  
  // Track X, Y.
  unitCoords = (struct REW_UnitCoords*)entry->data;
  unitCoords->x = gActiveUnit->xPos;
  unitCoords->y = gActiveUnit->yPos;
  
  // Align entry.
  REW_alignEntry();
}