#ifndef WAIT_H
#define WAIT_H
#include "gbafe.h"
#include "../internal.h"

void REW_undoWait(struct REW_RewindEntry* entry);
void REW_redoWait(struct REW_RewindEntry* entry);

void REW_actionWait(u8 x, u8 y);

#endif // WAIT_H