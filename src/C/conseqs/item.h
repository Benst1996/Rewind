#ifndef ITEM_H
#define ITEM_H
#include "gbafe.h"
#include "../internal.h"

enum {
  
  // Sizes.
  REW_ENTRY_INVENTORYREORDER_SIZE =   2,
  REW_CONSEQ_ITEMOBTAINED_UNIT_SIZE = 4,
  REW_CONSEQ_ITEMREMOVED_UNIT_SIZE = 4,
  REW_CONSEQ_ITEMOBTAINED_SUPPLY_SIZE = 2,
  REW_CONSEQ_ITEMREMOVED_SUPPLY_SIZE = 2,
  REW_CONSEQ_UNITSUPPLYEXCHANGE_SIZE = 2 + UNIT_ITEM_COUNT * 2 * 2,
  REW_CONSEQ_TRADE_SIZE = 8,
  
  // Reordering inventory.
  REW_REORDER_FUTURE = false,
  REW_REORDER_PAST = true,
  
  // Moving items to start or end of inventory.
  REW_MOVEITEM_TOP = true,
  REW_MOVEITEM_BOTTOM = false,
  
  // Used to make changes to supply without
  // adding those changes to the rewindSequence.
  REW_DONOTTRACKSUPPLYCHANGE = (1 << 31),
  
};

// rewindEntry flags for an REW_InventoryReorder.
struct REW_ReorderPositions {
  /* 00 */ u8 item1Pos : 3;
  /* 00 */ u8 item2Pos : 2;
  /* 00 */ u8 item3Pos : 2;
  /* 00 */ u8 item4Pos : 1;
  // item5Pos can be inferred.
};

// Rewind entry data.
// Tracks how a unit's inventory gets reordered.
// X and Y hold absolute position of unit.
struct REW_InventoryReorder {
  /* 00 */ s8 x;
  /* 01 */ s8 y;
};

// tradePositions for a REW_Trade.
struct REW_TradePositions {
  /* 00 */ u32 item1Pos : 4;
  /* 00 */ u32 item2Pos : 4;
  /* 01 */ u32 item3Pos : 3;
  /* 01 */ u32 item4Pos : 3;
  /* 01 */ u32 item5Pos : 3;
  /* 02 */ u32 item6Pos : 3;
  /* 02 */ u32 item7Pos : 2;
  /* 02 */ u32 item8Pos : 2;
  /* 03 */ u32 item9Pos : 1;
  // item10Pos can be inferred.
};

// Rewind entry data.
// Tracks when units trade.
struct REW_Trade {
  /* 00 */ s8 xActor;
  /* 01 */ s8 yActor;
  /* 02 */ s8 xTarget;
  /* 03 */ s8 yTarget;
  /* 04 */ struct REW_TradePositions positions;
};


// Rewind entry data.
// Tracks when a unit obtained/lost an item.
struct REW_ItemUnit {
  /* 00 */ s8 x;
  /* 01 */ s8 y;
  /* 02 */ u16 item;
};

// Tracks the exchange of items between units and
// supply whenever a unit accesses the supply by
// storing the inventory of the unit before
// and after the exchange.
struct REW_UnitSupplyExchange {
  /* 00 */ s8 x;
  /* 01 */ s8 y;
  /* 02 */ u16 itemsBefore[UNIT_ITEM_COUNT];
  /* 0C */ u16 itemsAfter[UNIT_ITEM_COUNT];
};

struct REW_ReorderPositions REW_createReorderPositions(u16* inventoryBefore, u16* inventoryAfter);
void REW_reorderInventory(u16* inventory, u16* resultInventory, struct REW_ReorderPositions reorderPositions, bool direction);
struct REW_TradePositions REW_createTradePositions(u16* inventoriesBefore, u16* inventoriesAfter);
void REW_tradeReorderInventories(u16* inventories, u16* resultInventories, struct REW_TradePositions tradePositions, bool direction);

void REW_doInventoryReorder(struct REW_RewindEntry* entry, bool undo);
void REW_undoItemObtainedUnit(struct REW_RewindEntry* entry);
void REW_undoItemRemovedUnit(struct REW_RewindEntry* entry);
void REW_undoItemObtainedSupply(struct REW_RewindEntry* entry);
void REW_undoItemRemovedSupply(struct REW_RewindEntry* entry);

void REW_redoItemObtainedUnit(struct REW_RewindEntry* entry);
void REW_redoItemRemovedUnit(struct REW_RewindEntry* entry);
void REW_redoItemObtainedSupply(struct REW_RewindEntry* entry);
void REW_redoItemRemovedSupply(struct REW_RewindEntry* entry);

void REW_undoUnitSupplyExchange(struct REW_RewindEntry* entry);
void REW_redoUnitSupplyExchange(struct REW_RewindEntry* entry);

void REW_doTrade(struct REW_RewindEntry* entry, bool undo);

void REW_conseqMoveItem(struct Unit* unit, int itemSlot, bool direction);
void REW_conseqItemObtainedUnit(struct Unit* unit, u16 item, bool wasItemObtainedSuccessfully);
void REW_conseqItemRemovedUnit(struct Unit* unit, int itemSlot);
void REW_conseqItemObtainedSupply(int item);
void REW_conseqItemRemovedSupply(int item);

void REW_conseqSupplyWriteInventorySnapshot(struct Unit* unit, u16* snapshotPtr);
void REW_conseqSupplyTrackInventoryChanges(struct Unit* unit, u16* snapshotPtr);

void REW_conseqTradeWriteSnapshot(struct Unit* actor, struct Unit* target, u16* snapshotPtr);
void REW_conseqTradeTrackChanges(struct Unit* actor, struct Unit* target, u16* snapshotPtr);

int REW_removeItemFromSupply(int item);
void REW_refactorSupply();

#endif // ITEM_H