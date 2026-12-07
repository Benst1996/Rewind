#include <stdio.h>
#include "item.h"

// Given a before- and after-inventory, this function
// will generate the matrix that can be used to
// transition from one to the other (REW_ReorderPositions).
struct REW_ReorderPositions REW_createReorderPositions(u16* inventoryBefore, u16* inventoryAfter) {
  int i, j, k, l;
  u8 inventorySlotAvailabilityMask = 0;
  struct REW_ReorderPositions reorderPositions = {0, 0, 0, 0};
  u16 inventoryAfterCopy[UNIT_ITEM_COUNT] = {inventoryAfter[0],
                                             inventoryAfter[1],
                                             inventoryAfter[2],
                                             inventoryAfter[3],
                                             inventoryAfter[4]};
  
  // Build the transitionMatrix (REW_ReorderPositions).
  for (i = 0; i < UNIT_ITEM_COUNT; i++) {
    for (j = 0; j < UNIT_ITEM_COUNT; j++) {
      
      // If matching item has been found.
      if (inventoryBefore[i] == inventoryAfterCopy[j]) {
        
        // Hard to document how this exactly works.
        k = 0;
        l = 0;
        while (k != j) {
          
          // if slot is open.
          if (!(inventorySlotAvailabilityMask & (1 << k)))
            l++;
          
          k++;
        }
        
        inventorySlotAvailabilityMask |= (1 << j);
        
        // To ensure duplicate items don't throw things off,
        // we replace filled slots with special code 0xFFFF.
        inventoryAfterCopy[j] = 0xFFFF;
        
        // Set item location in transitionMatrix.
        if (i == 0)
          reorderPositions.item1Pos = l;
        else if (i == 1)
          reorderPositions.item2Pos = l;
        else if (i == 2)
          reorderPositions.item3Pos = l;
        else if (i == 3)
          reorderPositions.item4Pos = l;
        
        break;
      }
    }
    
    if (j >= UNIT_ITEM_COUNT) {
      // We should only get here if there's X number of some item
      // in inventoryBefore and less than X of that item in inventoryAfter.
      DBG_displayDebugTextBG("inventoryReorder failed", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_REORDERFAILED);
      
      // Return a default value.
      return (struct REW_ReorderPositions){0, 0, 0, 0};
    }
  }
  
  return reorderPositions;
}

// Transitions an inventory from before to after or vice versa
// depending on direction. The resulting inventory is returned
// via the resultInventory argument (call-by-reference).
void REW_reorderInventory(u16* inventory, u16* resultInventory, struct REW_ReorderPositions reorderPositions, bool direction) {
  u8 inventorySlotAvailabilityMask = 0;
  int i, j, k, l;
  
  // Prepare item location array.
  int itemPositions[UNIT_ITEM_COUNT] = {reorderPositions.item1Pos,
                                        reorderPositions.item2Pos,
                                        reorderPositions.item3Pos,
                                        reorderPositions.item4Pos,
                                        0};
  
  // Determine new positions of items.
  for (l = 0; l < UNIT_ITEM_COUNT; l++) {
  
    // Hard to document how this exactly works.
    i = 0;
    j = itemPositions[l];
    k = 1;
    while (true) {
      
      if (!(inventorySlotAvailabilityMask & k)) {
        
        if (j == 0)
          break;      // Found the inventory slot.
        else
          j--;        // Not this inventory slot.
      }
      
      k <<= 1;
      i++;
    }
    
    inventorySlotAvailabilityMask |= k;
    
    if (direction == REW_REORDER_PAST)
      resultInventory[l] = inventory[i];
    else // REW_REORDER_FUTURE.
      resultInventory[i] = inventory[l];
  }
}

// Used when two units are trading.
// Given two before- and two after-inventories, this function
// will generate the matrix that can be used to
// transition from one to the other (REW_TradePositions).
struct REW_TradePositions REW_createTradePositions(u16* inventoriesBefore, u16* inventoriesAfter) {
  int i, j, k, l;
  u16 inventoriesSlotAvailabilityMask = 0;
  struct REW_TradePositions tradePositions = {0, 0, 0, 0, 0, 0, 0, 0, 0};
  u16 inventoriesAfterCopy[UNIT_ITEM_COUNT * 2] = {inventoriesAfter[0],
                                                   inventoriesAfter[1],
                                                   inventoriesAfter[2],
                                                   inventoriesAfter[3],
                                                   inventoriesAfter[4],
                                                   inventoriesAfter[5],
                                                   inventoriesAfter[6],
                                                   inventoriesAfter[7],
                                                   inventoriesAfter[8],
                                                   inventoriesAfter[9]};
  
  // Build the transitionMatrix (REW_TradePositions).
  for (i = 0; i < UNIT_ITEM_COUNT * 2; i++) {
    for (j = 0; j < UNIT_ITEM_COUNT * 2; j++) {
      
      // If matching item has been found.
      if (inventoriesBefore[i] == inventoriesAfterCopy[j]) {
        
        // Hard to document how this exactly works.
        k = 0;
        l = 0;
        while (k != j) {
          
          // if slot is open.
          if (!(inventoriesSlotAvailabilityMask & (1 << k)))
            l++;
          
          k++;
        }
        
        inventoriesSlotAvailabilityMask |= (1 << j);
        
        // To ensure duplicate items don't throw things off,
        // we replace filled slots with special code 0xFFFF.
        inventoriesAfterCopy[j] = 0xFFFF;
        
        // Set item location in transitionMatrix.
        if (i == 0)
          tradePositions.item1Pos = l;
        else if (i == 1)
          tradePositions.item2Pos = l;
        else if (i == 2)
          tradePositions.item3Pos = l;
        else if (i == 3)
          tradePositions.item4Pos = l;
        else if (i == 4)
          tradePositions.item5Pos = l;
        else if (i == 5)
          tradePositions.item6Pos = l;
        else if (i == 6)
          tradePositions.item7Pos = l;
        else if (i == 7)
          tradePositions.item8Pos = l;
        else if (i == 8)
          tradePositions.item9Pos = l;
        
        break;
      }
    }
    
    if (j >= (UNIT_ITEM_COUNT * 2)) {
      // We should only get here if there's X number of some item
      // in inventoriesBefore and less than X of that item in inventoriesAfter.
      DBG_displayDebugTextBG("tradeReorder failed", 2, 0, 0x3800, 19 * 0x20);
      REW_logDebugInfo(REW_DBG_TRADEREORDERFAILED);
      
      // Return a default value.
      return (struct REW_TradePositions){0, 0, 0, 0, 0, 0, 0, 0, 0};
    }
  }
 
  return tradePositions;
}

// Used when two units are trading.
// Transitions two inventories from before to after or vice versa
// depending on direction. The resulting inventories are returned
// via the resultInventories argument (call-by-reference).
void REW_tradeReorderInventories(u16* inventories, u16* resultInventories, struct REW_TradePositions tradePositions, bool direction) {
  u16 inventoriesSlotAvailabilityMask = 0;
  int i, j, k, l;
  
  // Prepare item location array.
  int itemPositions[UNIT_ITEM_COUNT * 2] = {tradePositions.item1Pos,
                                            tradePositions.item2Pos,
                                            tradePositions.item3Pos,
                                            tradePositions.item4Pos,
                                            tradePositions.item5Pos,
                                            tradePositions.item6Pos,
                                            tradePositions.item7Pos,
                                            tradePositions.item8Pos,
                                            tradePositions.item9Pos,
                                            0};
  
  // Determine new positions of items.
  for (l = 0; l < UNIT_ITEM_COUNT * 2; l++) {
  
    // Hard to document how this exactly works.
    i = 0;
    j = itemPositions[l];
    k = 1;
    while (true) {
      
      if (!(inventoriesSlotAvailabilityMask & k)) {
        
        if (j == 0)
          break;      // Found the inventory slot.
        else
          j--;        // Not this inventory slot.
      }
      
      k <<= 1;
      i++;
    }
    
    inventoriesSlotAvailabilityMask |= k;
    
    if (direction == REW_REORDER_PAST)
      resultInventories[l] = inventories[i];
    else // REW_REORDER_FUTURE.
      resultInventories[i] = inventories[l];
  }
}

// Undo or redo a reordering of a unit's inventory.
// bool undo is true if undoing the reorder, false if redoing the reorder.
void REW_doInventoryReorder(struct REW_RewindEntry* entry, bool undo) {
  struct REW_InventoryReorder* inventoryReorder;
  struct REW_ReorderPositions* reorderPositions;
  s8 unitID;
  struct Unit* unit;
  u16 items[UNIT_ITEM_COUNT];
  int i;
  
  inventoryReorder = (struct REW_InventoryReorder*)entry->data;
  reorderPositions = (struct REW_ReorderPositions*)&entry->flags;
  
  // Sanity checks. These values will not be accepted.
  if (reorderPositions->item1Pos > 4 ||
      reorderPositions->item3Pos > 2) {
        
    DBG_displayDebugTextBG("inventoryReorder values corrupted", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_REORDERCORRUPTED);
    return;
  }
  
  // Find unit.
  unitID = gBmMapUnit[inventoryReorder->y][inventoryReorder->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit)) {
    DBG_displayDebugTextBG("Could not find unit", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_DOREORDER_UNIT);
    return;
  }
  
  // Generate unit's new inventory.
  REW_reorderInventory(unit->items, items, *reorderPositions, undo);
  
  // Reorder unit's inventory.
  for (i = 0; i < UNIT_ITEM_COUNT; i++)
    unit->items[i] = items[i];
}

// Undo unit obtaining an item.
void REW_undoItemObtainedUnit(struct REW_RewindEntry* entry) {
  struct REW_ItemUnit* itemUnit;
  s8 unitID;
  struct Unit* unit;
  
  itemUnit = (struct REW_ItemUnit*)entry->data;
  
  // Find unit.
  unitID = gBmMapUnit[itemUnit->y][itemUnit->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit))
    return;
  
  // Remove last item in unit's inventory.
  unit->items[GetUnitItemCount(unit) - 1] = 0;
}

// Undo unit losing an item.
void REW_undoItemRemovedUnit(struct REW_RewindEntry* entry) {
  
  // Comes down to the same thing.
  REW_redoItemObtainedUnit(entry);
}

// Undo item sent to supply.
void REW_undoItemObtainedSupply(struct REW_RewindEntry* entry) {
  int index;
  int item = ((u16*)entry->data)[0];
  
  // Items are technically halfwords/shorts.
  item &= 0xFFFF;
  
  // Find item in supply.
  index = GetConvoyItemSlot(item);
  
  // Couldn't find item in convoy.
  if (index == -1) {
    DBG_displayDebugTextBG("Could not find item in supply", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_UNDOITEMOBTAINEDSUPPLY_ITEM);
    return;
  }
  
  // Set REW_DONOTTRACKSUPPLYCHANGE, so that
  // we won't add the supplyChange to a rewindSequence.
  item |= REW_DONOTTRACKSUPPLYCHANGE;
  
  // Remove item from supply.
  REW_removeItemFromSupply(item);
  REW_refactorSupply();
}

// Undo item removed from supply.
void REW_undoItemRemovedSupply(struct REW_RewindEntry* entry) { 
  
  // Comes down to the same thing.
  REW_redoItemObtainedSupply(entry);
}

// Redo unit obtaining an item.
void REW_redoItemObtainedUnit(struct REW_RewindEntry* entry) { 
  struct REW_ItemUnit* itemUnit;
  s8 unitID;
  struct Unit* unit;
  int itemCount;
  
  itemUnit = (struct REW_ItemUnit*)entry->data;
  
  // Find unit.
  unitID = gBmMapUnit[itemUnit->y][itemUnit->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit))
    return;
  
  // Can't re-add item if inventory is full.
  itemCount = GetUnitItemCount(unit);
  if (itemCount >= UNIT_ITEM_COUNT) {
    DBG_displayDebugTextBG("Could not add item; Inventory full", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_REDOITEMOBTAINEDUNIT_FULL);
    return;
  }
  
  // Add obtained item to unit's inventory.
  unit->items[itemCount] = itemUnit->item;
}

// Redo unit losing an item.
void REW_redoItemRemovedUnit(struct REW_RewindEntry* entry) { 
  
  // Comes down to the same thing.
  REW_undoItemObtainedUnit(entry);
}

// Redo item removed from supply.
void REW_redoItemObtainedSupply(struct REW_RewindEntry* entry) { 
  int item = ((u16*)entry->data)[0];
  
  // Set REW_DONOTTRACKSUPPLYCHANGE, so that
  // we won't add the supplyChange to a rewindSequence.
  item |= REW_DONOTTRACKSUPPLYCHANGE;
  
  // Add item to supply.
  if (AddItemToConvoy(item) == -1) {
    DBG_displayDebugTextBG("Could not add item to supply (full?)", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_REDOITEMOBTAINEDSUPPLY_FULL);
  }
}

// Redo item removed from supply.
void REW_redoItemRemovedSupply(struct REW_RewindEntry* entry) { 
  
  // Comes down to the same thing.
  REW_undoItemObtainedSupply(entry);
}

// Undo unit exchanging items with supply.
void REW_undoUnitSupplyExchange(struct REW_RewindEntry* entry) {
  s8 unitID;
  struct Unit* unit;
  int a, b, item;
  u16 itemsBefore[UNIT_ITEM_COUNT] = {0, 0, 0, 0, 0};
  u16 itemsAfter[UNIT_ITEM_COUNT] = {0, 0, 0, 0, 0};
  struct REW_UnitSupplyExchange* unitSupplyExchange;
  unitSupplyExchange = (struct REW_UnitSupplyExchange*)entry->data;
  bool doesSupplyNeedRefactoring;
  
  // Find unit.
  unitID = gBmMapUnit[unitSupplyExchange->y][unitSupplyExchange->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit))
    return;
  
  // Copy units' items before and after supply exchange.
  for (b = 0; b < UNIT_ITEM_COUNT; b++) {
    itemsBefore[b] = unitSupplyExchange->itemsBefore[b];
    itemsAfter[b] = unitSupplyExchange->itemsAfter[b];
    
    // Set unit's inventory to inventory before supply exchange.
    unit->items[b] = unitSupplyExchange->itemsBefore[b];
  }
  
  // Iterate over units' items before and after exchange
  // and clear matching items in both arrays.
  for (a = 0; a < UNIT_ITEM_COUNT; a++) {
    if (itemsAfter[a] != 0) {
      for (b = 0; b < UNIT_ITEM_COUNT; b++) {
        if (itemsAfter[a] == itemsBefore[b]) {
          itemsAfter[a] = 0;
          itemsBefore[b] = 0;
          break;
        }
      }
    }
  }
  
  // Remove leftover before-items from supply.
  doesSupplyNeedRefactoring = false;
  for (b = 0; b < UNIT_ITEM_COUNT; b++) {
    if (itemsBefore[b] != 0) {
      
      // Don't track item in rewindSequence.
      item = ((u32)itemsBefore[b]) | REW_DONOTTRACKSUPPLYCHANGE;
      
      if (REW_removeItemFromSupply(item) == -1) {
        // Item could not be found in supply.
        DBG_displayDebugTextBG("Could not find item in supply.", 2, 0, 0x3800, 19 * 0x20);
        REW_logDebugInfo(REW_DBG_UNDOUNITSUPPLYEXCHANGE_ITEM);
      } else {
        doesSupplyNeedRefactoring = true;
      }
    }
  }
  // Refactor supply if at least one item was removed.
  if (doesSupplyNeedRefactoring)
    REW_refactorSupply();
  
  // Clean up empty item gaps in supply.
  // ShrinkConvoyItemList doesn't clear gGenericBuffer before using it,
  // which is why we clear it beforehand.
  CpuFill32(0, gGenericBuffer, CONVOY_ITEM_COUNT * 2);
  ShrinkConvoyItemList();
  
  // Add leftover after-items to supply.
  for (a = 0; a < UNIT_ITEM_COUNT; a++) {
    if (itemsAfter[a] != 0) {
      
      // Don't track item in rewindSequence.
      item = ((u32)itemsAfter[a]) | REW_DONOTTRACKSUPPLYCHANGE;
      
      if (AddItemToConvoy(item) == -1) {
        // No more room in supply for item.
        DBG_displayDebugTextBG("Could not add item to supply (full?)", 2, 0, 0x3800, 19 * 0x20);
        REW_logDebugInfo(REW_DBG_UNDOUNITSUPPLYEXCHANGE_FULL);
      }
    }
  }
}

// Redo unit exchanging items with supply.
void REW_redoUnitSupplyExchange(struct REW_RewindEntry* entry) {
  s8 unitID;
  struct Unit* unit;
  int a, b, item;
  u16 itemsBefore[UNIT_ITEM_COUNT] = {0, 0, 0, 0, 0};
  u16 itemsAfter[UNIT_ITEM_COUNT] = {0, 0, 0, 0, 0};
  struct REW_UnitSupplyExchange* unitSupplyExchange;
  unitSupplyExchange = (struct REW_UnitSupplyExchange*)entry->data;
  bool doesSupplyNeedRefactoring;
  
  // Find unit.
  unitID = gBmMapUnit[unitSupplyExchange->y][unitSupplyExchange->x];
  unit = GetUnit(unitID);
  if (!UNIT_IS_VALID(unit))
    return;
  
  // Copy units' items before and after supply exchange.
  for (a = 0; a < UNIT_ITEM_COUNT; a++) {
    itemsBefore[a] = unitSupplyExchange->itemsBefore[a];
    itemsAfter[a] = unitSupplyExchange->itemsAfter[a];
    
    // Set unit's inventory to inventory after supply exchange.
    unit->items[a] = unitSupplyExchange->itemsAfter[a];
  }
  
  // Iterate over units' items before and after exchange
  // and clear matching items in both arrays.
  for (a = 0; a < UNIT_ITEM_COUNT; a++) {
    if (itemsAfter[a] != 0) {
      for (b = 0; b < UNIT_ITEM_COUNT; b++) {
        if (itemsAfter[a] == itemsBefore[b]) {
          itemsAfter[a] = 0;
          itemsBefore[b] = 0;
          break;
        }
      }
    }
  }
  
  // Remove leftover after-items from supply.
  doesSupplyNeedRefactoring = false;
  for (a = 0; a < UNIT_ITEM_COUNT; a++) {
    if (itemsAfter[a] != 0) {
      
      // Don't track item in rewindSequence.
      item = ((u32)itemsAfter[a]) | REW_DONOTTRACKSUPPLYCHANGE;
      
      if (REW_removeItemFromSupply(item) == -1) {
        // Item could not be found in supply.
        DBG_displayDebugTextBG("Could not find item in supply.", 2, 0, 0x3800, 19 * 0x20);
        REW_logDebugInfo(REW_DBG_REDOUNITSUPPLYEXCHANGE_ITEM);
      } else {
        doesSupplyNeedRefactoring = true;
      }
    }
  }
  // Refactor supply if at least one item was removed.
  if (doesSupplyNeedRefactoring)
    REW_refactorSupply();
  
  // Clean up empty item gaps in supply.
  // ShrinkConvoyItemList doesn't clear gGenericBuffer before using it,
  // which is why we clear it beforehand.
  CpuFill32(0, gGenericBuffer, CONVOY_ITEM_COUNT * 2);
  ShrinkConvoyItemList();
  
  // Add leftover before-items to supply.
  for (b = 0; b < UNIT_ITEM_COUNT; b++) {
    if (itemsBefore[b] != 0) {
      
      // Don't track item in rewindSequence.
      item = ((u32)itemsBefore[b]) | REW_DONOTTRACKSUPPLYCHANGE;
      
      if (AddItemToConvoy(item) == -1) {
        // No more room in supply for item.
        DBG_displayDebugTextBG("Could not add item to supply (full?)", 2, 0, 0x3800, 19 * 0x20);
        REW_logDebugInfo(REW_DBG_REDOUNITSUPPLYEXCHANGE_FULL);
      }
    }
  }
}

// Undo or redo a trade between two units.
// bool undo is true if undoing the trade, false if redoing the trade.
void REW_doTrade(struct REW_RewindEntry* entry, bool undo) {
  struct REW_Trade* trade;
  s8 unitID;
  struct Unit* actor, *target;
  u16 itemsInput[UNIT_ITEM_COUNT * 2];
  u16 itemsResult[UNIT_ITEM_COUNT * 2];
  int i;
  
  trade = (struct REW_Trade*)entry->data;
  
  // Sanity checks. These values will not be accepted.
  if (trade->positions.item1Pos > 9 ||
      trade->positions.item2Pos > 8 ||
      trade->positions.item4Pos > 6 ||
      trade->positions.item5Pos > 5 ||
      trade->positions.item6Pos > 4 ||
      trade->positions.item8Pos > 2) {
    DBG_displayDebugTextBG("tradeReorder values corrupted", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_TRADEREORDERCORRUPTED);
    return;
  }
  
  // Find actor.
  unitID = gBmMapUnit[trade->yActor][trade->xActor];
  actor = GetUnit(unitID);
  if (!UNIT_IS_VALID(actor)) {
    DBG_displayDebugTextBG("Could not find trade actor", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_DOTRADEREORDER_ACTOR);
    return;
  }
  
  // Find target.
  unitID = gBmMapUnit[trade->yTarget][trade->xTarget];
  target = GetUnit(unitID);
  if (!UNIT_IS_VALID(target)) {
    DBG_displayDebugTextBG("Could not find trade target", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_DOTRADEREORDER_TARGET);
    return;
  }
  
  // Generate units' new inventory.
  for (i = 0; i < UNIT_ITEM_COUNT; i++) {
    itemsInput[i] = actor->items[i];
    itemsInput[i + UNIT_ITEM_COUNT] = target->items[i];
  }
  REW_tradeReorderInventories(itemsInput, itemsResult, trade->positions, undo);
  
  // Reorder units' inventories.
  for (i = 0; i < UNIT_ITEM_COUNT; i++) {
    actor->items[i] = itemsResult[i];
    target->items[i] = itemsResult[i + UNIT_ITEM_COUNT];
  }
}

// Track when a unit equips a different item.
// - itemSlot is the new slot the to-be-equipped item previously occupied.
// - direction determines if item is moved to the top or bottom of inventory.
void REW_conseqMoveItem(struct Unit* unit, int itemSlot, bool direction) {
  struct REW_RewindEntry* entry;
  struct REW_InventoryReorder* inventoryReorder;
  struct REW_ReorderPositions* reorderPositions;
  struct REW_UnitMove* unitMove;
  int i, itemCount;
  u16 itemsFuture[UNIT_ITEM_COUNT] = {0, 0, 0, 0, 0};
  u16 itemsPast[UNIT_ITEM_COUNT] = {0, 0, 0, 0, 0};
  int itemPositions[UNIT_ITEM_COUNT - 1] = {0, 0, 0, 0};
  u8 x, y;
  
  // If unit is not valid, return.
  if (!UNIT_IS_VALID(unit))
    return;
  
  // If item is already in designated slot,
  // nothing to reorder, return.
  if (direction == REW_MOVEITEM_TOP && itemSlot <= 0)
    return;
  
  // Same as above.
  if (direction == REW_MOVEITEM_BOTTOM && itemSlot >= (UNIT_ITEM_COUNT - 1))
    return;
  
  // Don't track reordering for temporary/copy units.
  if (GetUnit(unit->index) != unit)
    return;
  
  // Determine how many items unit has.
  itemCount = GetUnitItemCount(unit);
  
  // If possible, merge inventoryReorder into existing preceding
  // REW_CONSEQ_INVENTORYREORDER instead of creating a new one.
  x = unit->xPos;
  y = unit->yPos;
  entry = REW_lastEntry(REW_curSequence);
  while (entry != NULL) {
    
    // We can iterate over unitMoves, but we have to
    // track how the unit's coordinates change.
    if (entry->diffType == REW_CONSEQ_UNITMOVE) {
      
      unitMove = (struct REW_UnitMove*)entry->data;
      if (unitMove->xAfter == x && unitMove->yAfter == y) {
        x = unitMove->xBefore;
        y = unitMove->yBefore;
      }
    
    // If the previous entry is an REW_CONSEQ_INVENTORYREORDER
    // of the same unit, merge changes.
    } else if (entry->diffType == REW_CONSEQ_INVENTORYREORDER) {
      inventoryReorder = (struct REW_InventoryReorder*)entry->data;
      reorderPositions = (struct REW_ReorderPositions*)&entry->flags;
      
      // Confirm it's the same unit by checking the coordinates.
      if (inventoryReorder->x == x && inventoryReorder->y == y) {
        
        // Create what will be the new inventory setup
        // when item gets equipped.
        if (direction == REW_MOVEITEM_TOP) {
          
          // Move equipped item to top.
          itemsFuture[0] = unit->items[itemSlot];
          
          // Move all items that were above item down by one.
          // Other items are left in the same slot.
          for (i = 1; i < itemCount; i++) {
            if (i <= itemSlot)
              itemsFuture[i] = unit->items[i - 1];
            else
              itemsFuture[i] = unit->items[i];
          }

        } else {  // direction == REW_MOVEITEM_BOTTOM
        
          // Move equipped item to bottom.
          itemsFuture[itemCount - 1] = unit->items[itemSlot];
          
          // Move all items that were below item up by one.
          // Other items are left in the same slot.
          for (i = 0; i < itemCount - 1; i++) {
            if (i <= itemSlot)
              itemsFuture[i] = unit->items[i + 1];
            else
              itemsFuture[i] = unit->items[i];
          }
        }
        
        // Create past inventory-order.
        REW_reorderInventory(unit->items, itemsPast, reorderPositions[0], REW_REORDER_PAST);
        
        // Create new reorderTransitionMatrix based on past and future inventory-orders.
        reorderPositions[0] = REW_createReorderPositions(itemsPast, itemsFuture);
        
        // Now that we've merged the inventoryReorders, we're done.
        return;
      }
    
    // If we find any other diffType, give up on merging.
    } else {
      break;
    }
    
    entry = REW_prevEntry(REW_curSequence, entry);
  }
  
  // No option to merge, so
  // create new RewindEntry for REW_CONSEQ_INVENTORYREORDER.
  entry = REW_mallocNewRewindEntry(REW_ENTRY_INVENTORYREORDER_SIZE);
  if (entry == NULL)
    return;
  entry->diffType = REW_CONSEQ_INVENTORYREORDER;
  reorderPositions = (struct REW_ReorderPositions*)&entry->flags;
  inventoryReorder = (struct REW_InventoryReorder*)entry->data;
  
  // Track unit's X and Y.
  inventoryReorder->x = unit->xPos;
  inventoryReorder->y = unit->yPos;
  
  // Setup inventory order.
  if (direction == REW_MOVEITEM_TOP) {
    // When moving item to top.
    
    // Setup default inventory order 
    reorderPositions->item1Pos = 1;       // This item is guaranteed to have moved one down.
    reorderPositions->item2Pos = 0;
    reorderPositions->item3Pos = 0;
    reorderPositions->item4Pos = 0;
    
    // Second item location.
    if (itemSlot > 1)
      reorderPositions->item2Pos = 1;
    
    // Third item location.
    if (itemSlot > 2)
      reorderPositions->item3Pos = 1;
    
    // Fourth item location.
    if (itemSlot > 3)
      reorderPositions->item4Pos = 1;
    
  } else { // direction == REW_MOVEITEM_BOTTOM
    // When moving item to bottom.
    
    // itemPositions is filled with zeroes.
    itemPositions[itemSlot] = (itemCount - 1) - itemSlot;
    
    reorderPositions->item1Pos = itemPositions[0];
    reorderPositions->item2Pos = itemPositions[1];
    reorderPositions->item3Pos = itemPositions[2];
    reorderPositions->item4Pos = itemPositions[3];
  }
  
  // Align rewindEntry.
  REW_alignEntry();
}

// Track when a unit obtains an item.
//  - wasItemObtainedSuccessfully is the return value of UnitAddItem
//    which is sometimes called prior to this function. If this value is false
//    we don't track but return immediately.
void REW_conseqItemObtainedUnit(struct Unit* unit, u16 item, bool wasItemObtainedSuccessfully) {
  struct REW_RewindEntry* entry;
  struct REW_ItemUnit* itemUnit;
  
  // If we are in preparations nothing to track; Return.
  if (PrepAtMenuExists(NULL))
    return;
  
  // If we are in world map nothing to track; Return.
  if (WM_Exists())
    return;
  
  // If item was not obtained (UnitAddItem returned false)
  // nothing to track; Return.
  if (!wasItemObtainedSuccessfully)
    return;
  
  // If unit is not valid, return.
  if (!UNIT_IS_VALID(unit))
    return;
  
  // If unit has no HP (unit is being loaded),
  // don't track; Return.
  if (unit->curHP == 0)
    return;
  
  // Create new RewindEntry for REW_CONSEQ_ITEMOBTAINED_UNIT.
  entry = REW_mallocNewRewindEntry(REW_CONSEQ_ITEMOBTAINED_UNIT_SIZE);
  if (entry == NULL)
    return;
  
  entry->diffType = REW_CONSEQ_ITEMOBTAINED_UNIT;
  itemUnit = (struct REW_ItemUnit*)entry->data;
  
  // Track unit's X and Y.
  itemUnit->x = unit->xPos;
  itemUnit->y = unit->yPos;
  
  // Track item.
  itemUnit->item = item;
  
  // Align rewindEntry.
  REW_alignEntry();
}

// Track when a unit loses an item.
// - itemSlot argument contains the slot the to-be-removed
//   item occupies at the moment.
void REW_conseqItemRemovedUnit(struct Unit* unit, int itemSlot) {
  struct REW_RewindEntry* entry;
  struct REW_ItemUnit* itemUnit;
  int itemCount;
  
  // If we are in preparations nothing to track; Return.
  if (PrepAtMenuExists(NULL))
    return;
  
  // If we are in world map nothing to track; Return.
  if (WM_Exists())
    return;
  
  // If unit is not valid, return.
  if (!UNIT_IS_VALID(unit))
    return;
  
  // If unit has no items, nothing to remove.
  itemCount = GetUnitItemCount(unit);
  if (itemCount <= 0) {
    DBG_displayDebugTextBG("Unit has empty inventory", 2, 0, 0x3800, 19 * 0x20);
    REW_logDebugInfo(REW_DBG_REMOVEITEMUNIT_EMPTY);
    return;
  }
  
  // Create new RewindEntry for REW_CONSEQ_ITEMREMOVED_UNIT.
  entry = REW_mallocNewRewindEntry(REW_CONSEQ_ITEMREMOVED_UNIT_SIZE);
  if (entry == NULL)
    return;
  
  entry->diffType = REW_CONSEQ_ITEMREMOVED_UNIT;
  itemUnit = (struct REW_ItemUnit*)entry->data;
  
  // Track unit's X and Y.
  itemUnit->x = unit->xPos;
  itemUnit->y = unit->yPos;
  
  // Track item.
  itemUnit->item = unit->items[itemSlot];
  
  // Align rewindEntry.
  REW_alignEntry();
}

// Track when an item is sent to supply.
void REW_conseqItemObtainedSupply(int item) {
  struct REW_RewindEntry* entry;
  u16* rewindEntryItem;
  
  // If REW_DONOTTRACKSUPPLYCHANGE bit is set,
  // Do not track the supply change.
  if (item & REW_DONOTTRACKSUPPLYCHANGE)
    return;
  
  // If we are in preparations nothing to track; Return.
  if (PrepAtMenuExists(NULL))
    return;
  
  // If we are in world map nothing to track; Return.
  if (WM_Exists())
    return;
  
  // If unit is exchanging with supply,
  // item will be tracked in an
  // REW_CONSEQ_UNITSUPPLYEXCHANGE rewindEntry.
  // So we don't need to track it.
  if (Proc_Find(ProcScr_BmSupplyScreen) != NULL)
    return;
  
  // Create new RewindEntry for REW_CONSEQ_ITEMOBTAINED_SUPPLY.
  entry = REW_mallocNewRewindEntry(REW_CONSEQ_ITEMOBTAINED_SUPPLY_SIZE);
  if (entry == NULL)
    return;
  entry->diffType = REW_CONSEQ_ITEMOBTAINED_SUPPLY;
  
  // Track item.
  rewindEntryItem = (u16*)entry->data;
  rewindEntryItem[0] = (u16)item;
  
  // Align rewindEntry.
  REW_alignEntry();
}

// Track when an item is removed from supply.
void REW_conseqItemRemovedSupply(int item) {
  struct REW_RewindEntry* entry;
  u16* rewindEntryItem;
  
  // If REW_DONOTTRACKSUPPLYCHANGE bit is set,
  // Do not track the supply change.
  if (item & REW_DONOTTRACKSUPPLYCHANGE)
    return;
  
  // If we are in preparations nothing to track; Return.
  if (PrepAtMenuExists(NULL))
    return;
  
  // If we are in world map nothing to track; Return.
  if (WM_Exists())
    return;
  
  // If unit is exchanging with supply,
  // item will be tracked in an
  // REW_CONSEQ_UNITSUPPLYEXCHANGE rewindEntry.
  // So we don't need to track it.
  if (Proc_Find(ProcScr_BmSupplyScreen) != NULL)
    return;
  
  // Create new RewindEntry for REW_CONSEQ_ITEMREMOVED_SUPPLY.
  entry = REW_mallocNewRewindEntry(REW_CONSEQ_ITEMREMOVED_SUPPLY_SIZE);
  if (entry == NULL)
    return;
  entry->diffType = REW_CONSEQ_ITEMREMOVED_SUPPLY;
  
  // Track item.
  rewindEntryItem = (u16*)entry->data;
  rewindEntryItem[0] = (u16)item;
  
  // Align rewindEntry.
  REW_alignEntry();
}

// Take a snapshot of a unit's inventory before they open supply.
// This will allow us to track how their inventory changes after they've
// interacted with the supply.
void REW_conseqSupplyWriteInventorySnapshot(struct Unit* unit, u16* snapshotPtr) {
  int i;
  
  // Take the snapshot (copy unit inventory).
  for (i = 0; i < UNIT_ITEM_COUNT; i++)
    snapshotPtr[i] = unit->items[i];
}

// Track how a unit's inventory has changed after they've interacted with the supply
// by comparing their current inventory to a snapshot taken prior.
void REW_conseqSupplyTrackInventoryChanges(struct Unit* unit, u16* snapshotPtr) {
  struct REW_RewindEntry* entry;
  struct REW_UnitSupplyExchange* unitSupplyExchange;
  bool didInventoryChange = false;
  int i;
  
  // If we are in preparations nothing to track; Return.
  if (PrepAtMenuExists(NULL))
    return;
  
  // If we are in world map nothing to track; Return.
  if (WM_Exists())
    return;
  
  // If snapshot and current inventory are the same, return.
  for (i = 0; i < UNIT_ITEM_COUNT; i++) {
    if (unit->items[i] != snapshotPtr[i]) {
      didInventoryChange = true;
      break;
    }
  }
  if (!didInventoryChange)
    return;
  
  // If last rewindEntry is a REW_CONSEQ_UNITSUPPLYEXCHANGE
  // change itemsAfter of that rewindEntry instead
  // of creating another REW_CONSEQ_UNITSUPPLYEXCHANGE rewindEntry.
  if (!(REW_isSequenceEmpty(REW_curSequence))) {
    entry = REW_lastEntry(REW_curSequence);
    
    if (entry->diffType == REW_CONSEQ_UNITSUPPLYEXCHANGE) {
      
      unitSupplyExchange = (struct REW_UnitSupplyExchange*)entry->data;
    
      for (i = 0; i < UNIT_ITEM_COUNT; i++)
        unitSupplyExchange->itemsAfter[i] = unit->items[i];
      
      return;
    }
  }
  
  // Create new RewindEntry for REW_CONSEQ_UNITSUPPLYEXCHANGE.
  entry = REW_mallocNewRewindEntry(REW_CONSEQ_UNITSUPPLYEXCHANGE_SIZE);
  if (entry == NULL)
    return;
  entry->diffType = REW_CONSEQ_UNITSUPPLYEXCHANGE;
  unitSupplyExchange = (struct REW_UnitSupplyExchange*)entry->data;
  
  // Track unit's X and Y.
  unitSupplyExchange->x = gActiveUnit->xPos;
  unitSupplyExchange->y = gActiveUnit->yPos;
  
  // Track inventory before and after supply exchange.
  unitSupplyExchange = (struct REW_UnitSupplyExchange*)entry->data;
  for (i = 0; i < UNIT_ITEM_COUNT; i++) {
    unitSupplyExchange->itemsBefore[i] = snapshotPtr[i];
    unitSupplyExchange->itemsAfter[i] = unit->items[i];
  }
  
  // Align rewindEntry.
  REW_alignEntry();
}

// Take a snapshot of two units' inventories before they trade.
// This will allow us to track how their inventories change after they've traded.
void REW_conseqTradeWriteSnapshot(struct Unit* actor, struct Unit* target, u16* snapshotPtr) {
  int i;
  
  // Take the snapshot.
  // Copy actor's inventory.
  for (i = 0; i < UNIT_ITEM_COUNT; i++)
    snapshotPtr[i] = actor->items[i];
  
  // Copy target's inventory.
  for (i = 0; i < UNIT_ITEM_COUNT; i++)
    snapshotPtr[i + UNIT_ITEM_COUNT] = target->items[i];
}

// Track how two units' inventories changed after they've traded with one another
// by comparing their current inventories to a snapshot taken prior.
void REW_conseqTradeTrackChanges(struct Unit* actor, struct Unit* target, u16* snapshotPtr) {
  struct REW_RewindEntry* entry;
  struct REW_Trade* trade;
  bool didInventoriesChange = false;
  u16 inventoriesAfter[UNIT_ITEM_COUNT * 2];
  int i;
  
  // If snapshot and current inventories are the same, return.
  for (i = 0; i < UNIT_ITEM_COUNT; i++) {
    if (actor->items[i] != snapshotPtr[i] ||
        target->items[i] != snapshotPtr[i + UNIT_ITEM_COUNT]) {
      didInventoriesChange = true;
      break;
    }
  }
  if (!didInventoriesChange)
    return;
  
  // Setup inventoriesAfter.
  for (i = 0; i < UNIT_ITEM_COUNT; i++) {
    inventoriesAfter[i] = actor->items[i];
    inventoriesAfter[i + UNIT_ITEM_COUNT] = target->items[i];
  }
  
  // Create new RewindEntry for REW_CONSEQ_TRADE.
  entry = REW_mallocNewRewindEntry(REW_CONSEQ_TRADE_SIZE);
  if (entry == NULL)
    return;
  entry->diffType = REW_CONSEQ_TRADE;
  trade = (struct REW_Trade*)entry->data;
  
  // Track units' X and Y.
  trade->xActor = actor->xPos;
  trade->yActor = actor->yPos;
  trade->xTarget = target->xPos;
  trade->yTarget = target->yPos;
  
  // Track inventory positions.
  trade->positions = REW_createTradePositions(snapshotPtr, inventoriesAfter);
  
  // Align rewindEntry.
  REW_alignEntry();
}

// Vanilla's RemoveItemFromConvoy requires an index
// and GetConvoyItemSlot doesn't care about the item's uses.
// Vanilla's RemoveItemFromConvoy also refactors the convoy
// once per item removed, which is excessive when removing
// multiple items. Therefore this function for our needs.
//
// Removes the item from supply and returns 0.
// If item isn't in supply, return -1 instead.
// Also calls REW_conseqItemRemovedSupply.
int REW_removeItemFromSupply(int item) {
  int i;
  u16* supply = GetConvoyItemArray();
  
  // Find item in supply.
  for (i = 0; i < CONVOY_ITEM_COUNT; i++) {
    if (supply[i] == (u16)item) {
      
      // Create a new rewindEntry if applicable.
      REW_conseqItemRemovedSupply(item);
      
      // Clear item.
      supply[i] = 0;
      return 0;
    }
  }
  
  // Couldn't find item.
  return -1;
}

// Cleans up empty entries in the supply
// ensuring no gaps between items exist.
void REW_refactorSupply() {
  int i, j;
  u16* supply = GetConvoyItemArray();
  
  // Shift items into gaps.
  j = 0;
  for (i = j; i < CONVOY_ITEM_COUNT; i++) {
    if (supply[i] != 0) {
      supply[j] = supply[i];
      j++;
    }
  }
  
  // Clean up the remaining items.
  while (j < CONVOY_ITEM_COUNT) {
    supply[j] = 0;
    j++;
  }
}