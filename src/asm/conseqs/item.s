.thumb


@ Whenever a unit equips an item
@ we need to track how the inventory is reordered.
@
@ Hooked at 0x16BC0, EquipUnitItemSlot.
.global REW_hookEquipItem
REW_hookEquipItem:
push  {r4-r5, r14}
mov   r4, r0
mov   r5, r1

@ Call REW_conseqMoveItem.
mov   r2, #0x1          @ REW_MOVEITEM_TOP
ldr   r3, =REW_conseqMoveItem
bl    GOTO_R3
mov   r0, r4
mov   r1, r5

@ Vanilla, overwritten by hook.
mov   r3, r0
lsl   r4, r1, #0x1
add   r0, #0x1E

@ Return
ldr   r5, =0x8016BC9
bx    r5

GOTO_R3:
bx    r3
GOTO_R0:
bx    r0


@ Track whenever a unit gains an item.
@
@ Hooked at 0x17948 UnitAddItem.
.global REW_hookItemObtained
REW_hookItemObtained:

@ Vanilla, overwritten by hook.
push  {r4-r6, r14}
mov   r4, r0
mov   r5, r1
mov   r3, #0x0
mov   r2, r0
add   r2, #0x1E

@ Execute UnitAddItem.
@ We push pc because UnitAddItem's initial
@ lr push has been overwritten by hook.
mov   r0, r15
add   r0, #0x9
push  {r0}
ldr   r0, =0x8017951
bl    GOTO_R0
mov   r6, r0

@ Call REW_conseqItemObtainedUnit.
mov   r0, r4
mov   r1, r5
mov   r2, r6
ldr   r3, =REW_conseqItemObtainedUnit
bl    GOTO_R3

@ Return the UnitAddItem result.
mov   r0, r6
pop   {r4-r6}
pop   {r1}
bx    r1


@ Track whenever a unit loses an item.
@
@ Hooked at 0x19484, UnitRemoveItem
.global REW_hookItemRemoved
REW_hookItemRemoved:

@ Vanilla, overwritten by hook.
push  {r14}
push  {r0-r1}
push  {r0-r1}

@ Track moving item to bottom of inventory.
mov   r2, #0x0          @ REW_MOVEITEM_BOTTOM
ldr   r3, =REW_conseqMoveItem
bl    GOTO_R3

@ Track item being removed.
pop   {r0-r1}
ldr   r3, =REW_conseqItemRemovedUnit
bl    GOTO_R3

@ Vanilla, overwritten by hook.
pop   {r0-r1}
lsl   r1, #0x1
mov   r2, r0
add   r2, #0x1E

@ Return
ldr   r3, =0x801948D
bx    r3


@ Track whenever an item is added to supply.
@
@ RegisterValues:
@   r0: slot item was added to, or -1 if item was not added.
@   r4: item that was added if item was added.
@
@ Hooked at 0x315BC, AddItemToConvoy.
.global REW_hookItemAddedToSupply
REW_hookItemAddedToSupply:

@ Check if item was added to supply.
@ If not, we don't need to track it.
mov   r1, #0x1
neg   r1, r1
cmp   r0, r1
beq   return1
  
  @ Track item being added to Supply.
  push  {r0}
  mov   r0, r4
  ldr   r3, =REW_conseqItemObtainedSupply
  bl    GOTO_R3
  pop   {r0}

return1:
pop   {r4}
pop   {r1}
bx    r1


@ Track whenever an item is removed from supply.
@
@ RegisterValues:
@   r0: index of item to be removed.
@
@ Hooked at 0x315CC, RemoveItemFromConvoy.
.global REW_hookItemRemovedFromSupply
REW_hookItemRemovedFromSupply:

@ Vanilla, overwritten by hook.
push  {r14}
ldr   r1, =gConvoyItemArray
lsl   r2, r0, #0x1
add   r2, r1
push  {r2}

@ Preserve REW_DONOTTRACKSUPPLYCHANGE bit if set
@ and add it to the item before calling REW_conseqItemRemovedSupply.
mov   r1, #0x1
lsl   r1, #0x1F
and   r1, r0
ldrh  r0, [r2]
orr   r0, r1

@ Track item being removed from Supply.
ldr   r3, =REW_conseqItemRemovedSupply
bl    GOTO_R3

@ Return.
pop   {r0}
ldr   r3, =0x80315D5
bx    r3


@ Take a snapshot of a unit's inventory
@ before they interact with the supply.
@ We allocate an additional 0xA bytes 
@ to the PrepItemSupplyProc procState
@ to temporarily store this snapshot.
@
@ Hooked at 0x9EB38, StartBmSupply.
.global REW_hookSupplyTakeSnapshot
REW_hookSupplyTakeSnapshot:

@ Vanilla, overwritten by hook.
push  {r4, r14}
mov   r4, r0
ldr   r0, =ProcScr_BmSupplyScreen
mov   r1, #0x3
ldr   r3, =Proc_Start
bl    GOTO_R3
str   r4, [r0, #0x2C]

@ Take snapshot of unit's inventory.
mov   r1, #0x5E   @ Right after PrepItemSupplyProc->
add   r1, r0      @ yOffsetPerPage[9] there's room.
mov   r2, r0
mov   r0, r4
mov   r4, r2      @ Keep proc* for later.
ldr   r3, =REW_conseqSupplyWriteInventorySnapshot
bl    GOTO_R3
mov   r0, r4      @ Need proc* when we return.

@ Return.
ldr   r3, =0x809EB47
bx    r3


@ Compare unit's inventory to prior snapshot
@ and track the two inventories.
@
@ Registers:
@   r0: PrepItemSupplyProc procState. Unit* in procState + 0x2C.
@
@ Hooked at 0x9EA7C, PrepItemSupply_OnEnd.
.global REW_hookSupplyTrackInventories
REW_hookSupplyTrackInventories:

@ Vanilla, overwritten by hook.
push  {r4, r14}
mov   r4, r0

@ Track inventory changes.
ldr   r0, [r4, #0x2C]     @ Unit*.
mov   r1, r4
add   r1, #0x5E           @ Pointer to inventory snapshot.
ldr   r3, =REW_conseqSupplyTrackInventoryChanges
bl    GOTO_R3

@ Vanilla, overwritten by hook.
ldr   r0, =gGMData
ldrb  r1, [r0]

@ Return.
ldr   r3, =0x809EA85
bx    r3


@ For trading, Take a snapshot of each units'
@ inventory before they trade.
@ We allocate an additional 0x14 bytes 
@ to the TradeMenuProc procState
@ to temporarily store this snapshot.
@
@ Registers:
@   r2: TradeMenuProc* procState.
@   r4: Unit* target.
@   r6: Unit* actor.
@
@ Hooked at 0x2DD7C, StartTradeMenu.
.global REW_hookTradeTakeSnapshot
REW_hookTradeTakeSnapshot:

@ Take snapshot of units' inventories.
push  {r2}
mov   r0, r6      @ actor.
mov   r1, r4      @ target.
add   r2, #0x4E   @ snapshot.
ldr   r3, =REW_conseqTradeWriteSnapshot
bl    GOTO_R3

@ Vanilla, overwritten by hook.
pop   {r2}
str   r6, [r2, #0x2C]
str   r4, [r2, #0x30]
mov   r1, r2
add   r1, #0x40

@ Return.
ldr   r3, =0x802DD85
bx    r3


@ Compare trading units' inventories to prior snapshot
@ and track the differences.
@
@ Registers:
@   r0: TradeMenuProc* procState.
@       actor* in procState + 0x2C.
@       target* in procState + 0x30.
@
@ Hooked at 0x2DB48, TradeMenu_ClearDisplay.
.global REW_hookTradeTrackInventories
REW_hookTradeTrackInventories:

@ Track inventories' changes.
push  {r14}
mov   r2, r0
add   r2, #0x4E         @ snapshot.
ldr   r1, [r0, #0x30]   @ target.
ldr   r0, [r0, #0x2C]   @ actor.
ldr   r3, =REW_conseqTradeTrackChanges
bl    GOTO_R3

@ Vanilla, overwritten by hook.
mov   r0, #0x0
ldr   r3, =EndFaceById
bl    GOTO_R3

@ Return.
ldr   r3, =0x802DB51
bx    r3
