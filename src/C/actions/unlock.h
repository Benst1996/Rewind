#ifndef UNLOCK_H
#define UNLOCK_H
#include "gbafe.h"
#include "../internal.h"

void REW_undoChestOpened(struct REW_RewindEntry* entry);
void REW_redoChestOpened(struct REW_RewindEntry* entry);

void REW_actionOpenChest(u8 itemSlot);

#endif // UNLOCK_H