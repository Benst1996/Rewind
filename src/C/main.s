	.cpu arm7tdmi
	.arch armv4t
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"main.c"
	.text
	.align	1
	.p2align 2,,3
	.global	DBG_objDrawDebugText
	.syntax unified
	.code	16
	.thumb_func
	.type	DBG_objDrawDebugText, %function
DBG_objDrawDebugText:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r4, r0
	ldr	r2, [r0, #52]
	ldrh	r1, [r0, #48]
	ldr	r3, .L5
	ldrh	r0, [r0, #50]
	bl	.L7
	movs	r2, #150
	ldr	r3, [r4, #44]
	adds	r3, r3, #1
	str	r3, [r4, #44]
	lsls	r2, r2, #1
	cmp	r3, r2
	bge	.L4
.L1:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L4:
	movs	r0, r4
	ldr	r3, .L5+4
	bl	.L7
	b	.L1
.L6:
	.align	2
.L5:
	.word	PrintDebugStringAsOBJ
	.word	Proc_Break
	.size	DBG_objDrawDebugText, .-DBG_objDrawDebugText
	.align	1
	.p2align 2,,3
	.global	REW_uiInit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_uiInit, %function
REW_uiInit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r10
	mov	r7, r9
	mov	r6, r8
	movs	r4, r0
	movs	r0, #216
	push	{r6, r7, lr}
	movs	r1, #3
	sub	sp, sp, #24
	ldr	r3, .L9
	lsls	r0, r0, #2
	bl	.L7
	ldr	r5, .L9+4
	ldr	r0, .L9+8
	movs	r1, r5
	ldr	r3, .L9+12
	bl	.L7
	movs	r2, #0
	ldr	r3, .L9+16
	movs	r1, r5
	ldr	r0, .L9+20
	bl	.L7
	movs	r0, r4
	ldr	r5, .L9+24
	movs	r1, #2
	adds	r0, r0, #64
	bl	.L11
	movs	r0, r4
	movs	r1, #2
	adds	r0, r0, #72
	bl	.L11
	add	r0, sp, #16
	movs	r1, #3
	bl	.L11
	ldr	r3, .L9+28
	movs	r1, #1
	add	r0, sp, #16
	mov	r10, r3
	bl	.L7
	movs	r0, #225
	ldr	r3, .L9+32
	lsls	r0, r0, #1
	mov	r9, r3
	bl	.L7
	ldr	r3, .L9+36
	movs	r1, r0
	add	r0, sp, #16
	mov	r8, r3
	bl	.L7
	ldr	r6, .L9+40
	ldr	r7, .L9+44
	movs	r1, r6
	add	r0, sp, #16
	bl	.L12
	add	r0, sp, #8
	movs	r1, #4
	bl	.L11
	movs	r1, #1
	add	r0, sp, #8
	bl	.L13
	ldr	r0, .L9+48
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	bl	.L14
	movs	r1, r0
	add	r0, sp, #8
	bl	.L15
	movs	r1, r6
	add	r0, sp, #8
	adds	r1, r1, #128
	bl	.L12
	movs	r0, r4
	movs	r1, #15
	adds	r0, r0, #48
	bl	.L11
	movs	r0, r4
	movs	r1, #15
	adds	r0, r0, #56
	bl	.L11
	movs	r5, #0
	movs	r2, #0
	movs	r1, #0
	movs	r3, #0
	str	r5, [sp, #4]
	str	r5, [sp]
	ldr	r6, .L9+52
	ldr	r0, .L9+56
	bl	.L16
	str	r5, [r4, #92]
	str	r0, [r4, #88]
	str	r5, [r4, #96]
	movs	r0, #1
	ldr	r3, .L9+60
	bl	.L7
	add	sp, sp, #24
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L10:
	.align	2
.L9:
	.word	UnpackUiVArrowGfx
	.word	gGenericBuffer
	.word	REW_menuTSA
	.word	Decompress
	.word	CallARM_FillTileRect
	.word	gBG1TilemapBuffer
	.word	InitText
	.word	Text_SetCursor
	.word	GetStringFromIndex
	.word	Text_DrawString
	.word	gBG0TilemapBuffer+112
	.word	PutText
	.word	REW_txtPhaseIndicator
	.word	APProc_Create
	.word	REW_phaseAPDef
	.word	BG_EnableSync
	.size	REW_uiInit, .-REW_uiInit
	.align	1
	.p2align 2,,3
	.global	REW_procEnd
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_procEnd, %function
REW_procEnd:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r4, r0
	ldr	r5, .L34
	ldr	r0, [r0, #88]
	bl	.L11
	ldr	r0, [r4, #96]
	cmp	r0, #0
	beq	.L18
	bl	.L11
.L18:
	ldr	r0, [r4, #92]
	cmp	r0, #0
	beq	.L19
	bl	.L11
.L19:
	ldr	r0, [r4, #80]
	cmp	r0, #0
	beq	.L20
	bl	.L11
.L20:
	ldr	r0, [r4, #84]
	cmp	r0, #0
	beq	.L21
	bl	.L11
.L21:
	@ sp needed
	ldr	r3, .L34+4
	bl	.L7
	ldr	r3, .L34+8
	bl	.L7
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L35:
	.align	2
.L34:
	.word	Proc_End
	.word	ClearBg0Bg1
	.word	UnlockGame
	.size	REW_procEnd, .-REW_procEnd
	.align	1
	.p2align 2,,3
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_getUnitID.part.0, %function
REW_getUnitID.part.0:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #2
	lsls	r1, r1, #16
	push	{r4, r5, r6, r7, lr}
	lsrs	r6, r1, #16
	cmp	r1, #0
	beq	.L43
	movs	r1, #2
	movs	r2, #0
	rsbs	r1, r1, #0
	mov	ip, r2
	movs	r7, #0
	movs	r5, #0
	movs	r4, #0
	adds	r3, r0, #2
	subs	r1, r1, r0
	b	.L42
.L38:
	cmp	r2, #17
	beq	.L40
	movs	r2, r4
	ands	r2, r5
.L39:
	cmp	r2, #0
	bne	.L45
.L41:
	adds	r3, r3, #2
	adds	r2, r1, r3
	cmp	r6, r2
	ble	.L45
.L42:
	ldrb	r2, [r3]
	cmp	r2, #16
	bne	.L38
	movs	r7, #1
	movs	r2, r5
	movs	r4, #1
	ldrsb	r7, [r3, r7]
	cmp	r2, #0
	beq	.L41
.L45:
	mov	r3, ip
.L37:
	@ sp needed
	movs	r2, #1
	ldrsb	r2, [r0, r2]
	adds	r3, r2, r3
	ldr	r2, .L46
	ldr	r1, [r2]
	movs	r2, #0
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	adds	r3, r3, r7
	ldrb	r0, [r3, r2]
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.L40:
	movs	r2, #1
	ldrsb	r2, [r3, r2]
	movs	r5, #1
	mov	ip, r2
	movs	r2, r4
	b	.L39
.L43:
	movs	r7, #0
	movs	r3, #0
	b	.L37
.L47:
	.align	2
.L46:
	.word	gBmMapUnit
	.size	REW_getUnitID.part.0, .-REW_getUnitID.part.0
	.align	1
	.p2align 2,,3
	.global	REW_initProc
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_initProc, %function
REW_initProc:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L55
	push	{r4, r5, r6, lr}
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r3, .L55+4
	lsls	r3, r3, #16
	movs	r5, r0
	lsrs	r0, r3, #16
	ldr	r3, .L55+8
	add	r4, r4, ip
	bl	.L7
	ldr	r2, .L55+12
	ldr	r6, .L55+16
	ldrh	r0, [r0]
	ldr	r3, .L55+20
	lsls	r2, r2, #16
	ldr	r3, [r3]
	lsrs	r2, r2, #16
	ldr	r1, [r6]
	adds	r0, r4, r0
	bl	.L7
	ldr	r3, [r6]
	ldr	r2, [r3]
	cmp	r2, #0
	beq	.L54
	movs	r2, #41
	movs	r1, #2
	ldr	r3, [r3, #4]
	str	r3, [r5, #44]
	strb	r1, [r5, r2]
	ldrh	r3, [r3]
	cmp	r3, #0
	beq	.L48
	movs	r3, #6
	strb	r3, [r5, r2]
.L48:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L54:
	movs	r0, r5
	ldr	r3, .L55+24
	bl	.L7
	b	.L48
.L56:
	.align	2
.L55:
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_BUF
	.word	MS_FindSuspendSaveChunk
	.word	REW_rewindMaxSize
	.word	REW_rewindBuffer
	.word	ReadSramFast
	.word	Proc_End
	.size	REW_initProc, .-REW_initProc
	.align	1
	.p2align 2,,3
	.global	REW_isRewindEntryAnAction
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_isRewindEntryAnAction, %function
REW_isRewindEntryAnAction:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L58
	@ sp needed
	ldrb	r2, [r0]
	ldrsb	r0, [r3, r2]
	bx	lr
.L59:
	.align	2
.L58:
	.word	actionDiffTypes
	.size	REW_isRewindEntryAnAction, .-REW_isRewindEntryAnAction
	.align	1
	.p2align 2,,3
	.global	REW_clearRewindSeq
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_clearRewindSeq, %function
REW_clearRewindSeq:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	@ sp needed
	strh	r3, [r0, #2]
	bx	lr
	.size	REW_clearRewindSeq, .-REW_clearRewindSeq
	.align	1
	.p2align 2,,3
	.global	REW_isSequenceEmpty
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_isSequenceEmpty, %function
REW_isSequenceEmpty:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r0, [r0, #2]
	@ sp needed
	rsbs	r3, r0, #0
	adcs	r0, r0, r3
	bx	lr
	.size	REW_isSequenceEmpty, .-REW_isSequenceEmpty
	.align	1
	.p2align 2,,3
	.global	REW_deleteRewindEntry
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_deleteRewindEntry, %function
REW_deleteRewindEntry:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 784
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #3
	push	{r4, r5, r6, r7, lr}
	mov	r5, r8
	mov	lr, fp
	mov	r7, r10
	mov	r6, r9
	movs	r2, r3
	push	{r5, r6, r7, lr}
	ldr	r4, .L106
	add	sp, sp, r4
	str	r1, [sp, #12]
	mov	r8, r0
	ldrh	r0, [r1, #2]
	ands	r2, r0
	str	r2, [sp, #8]
	tst	r3, r0
	bne	.L63
	mov	r2, r8
	adds	r3, r1, r0
	mov	r1, r8
	ldrh	r2, [r2, #2]
	adds	r1, r2, r1
	movs	r4, r3
	cmp	r3, r1
	bcs	.L100
	cmp	r3, #0
	bne	.L65
.L100:
	subs	r3, r2, r0
	mov	r2, r8
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	strh	r3, [r2, #2]
	cmp	r3, #4
	bne	.L62
.L73:
	movs	r3, #0
	mov	r2, r8
	strh	r3, [r2, #2]
	b	.L62
.L63:
	ldr	r2, [sp, #8]
	adds	r3, r0, #4
	subs	r3, r3, r2
	ldr	r2, [sp, #12]
	mov	ip, r2
	mov	r2, r8
	mov	r1, r8
	ldrh	r2, [r2, #2]
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	add	r3, r3, ip
	adds	r1, r2, r1
	movs	r4, r3
	cmp	r3, r1
	bcs	.L68
	cmp	r3, #0
	beq	.L68
.L65:
	add	r3, sp, #16
	mov	r10, r3
	ldr	r3, .L106+4
	mov	r9, r3
	movs	r3, #128
	lsls	r3, r3, #19
	movs	r7, #0
	movs	r6, #3
	mov	fp, r3
	str	r0, [sp, #4]
	b	.L72
.L105:
	cmp	r4, #0
	beq	.L101
.L72:
	movs	r3, r6
	ldrh	r5, [r4, #2]
	ands	r3, r5
	tst	r6, r5
	beq	.L69
	movs	r2, #4
	subs	r3, r2, r3
	adds	r5, r5, r3
.L69:
	mov	r3, fp
	asrs	r2, r5, #2
	orrs	r2, r3
	mov	r3, r10
	movs	r0, r4
	adds	r1, r3, r7
	bl	.L14
	movs	r2, r6
	ldrh	r3, [r4, #2]
	adds	r7, r7, r5
	ands	r2, r3
	tst	r6, r3
	beq	.L70
	adds	r3, r3, #4
	subs	r3, r3, r2
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L70:
	adds	r4, r4, r3
	mov	r3, r8
	mov	r2, r8
	ldrh	r3, [r3, #2]
	adds	r2, r2, r3
	cmp	r4, r2
	bcc	.L105
.L101:
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	cmp	r2, #0
	beq	.L76
	subs	r2, r0, r2
	adds	r2, r2, #4
	lsls	r2, r2, #16
	lsrs	r0, r2, #16
.L76:
	mov	r2, r8
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	strh	r3, [r2, #2]
	cmp	r3, #4
	beq	.L73
	cmp	r7, #0
	ble	.L62
	movs	r2, #128
	lsls	r7, r7, #9
	lsrs	r7, r7, #11
	lsls	r2, r2, #19
	mov	r0, r10
	ldr	r1, [sp, #12]
	orrs	r2, r7
	bl	.L14
.L62:
	movs	r3, #197
	lsls	r3, r3, #2
	add	sp, sp, r3
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L68:
	ldr	r3, [sp, #8]
	subs	r0, r0, r3
	adds	r0, r0, #4
	b	.L100
.L107:
	.align	2
.L106:
	.word	-788
	.word	CpuSet
	.size	REW_deleteRewindEntry, .-REW_deleteRewindEntry
	.align	1
	.p2align 2,,3
	.global	REW_mallocNewRewindEntry
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_mallocNewRewindEntry, %function
REW_mallocNewRewindEntry:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L116
	ldr	r4, [r2]
	ldr	r2, .L116+4
	ldrh	r1, [r4, #2]
	movs	r3, r0
	cmp	r1, r2
	beq	.L109
	ldr	r2, .L116+8
	adds	r0, r1, #4
	lsls	r2, r2, #16
	adds	r0, r0, r3
	lsrs	r2, r2, #16
	cmp	r0, r2
	bgt	.L114
	subs	r0, r1, #0
	beq	.L115
.L112:
	adds	r3, r3, #4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	adds	r0, r4, r0
	strh	r3, [r0, #2]
	adds	r3, r3, r1
	strh	r3, [r4, #2]
.L108:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L115:
	movs	r0, #4
	movs	r1, #4
	b	.L112
.L114:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
.L109:
	movs	r0, #0
	b	.L108
.L117:
	.align	2
.L116:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_mallocNewRewindEntry, .-REW_mallocNewRewindEntry
	.align	1
	.p2align 2,,3
	.global	REW_mallocSize
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_mallocSize, %function
REW_mallocSize:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L123
	ldr	r4, [r3]
	ldr	r2, .L123+4
	ldrh	r3, [r4, #2]
	cmp	r3, r2
	beq	.L119
	ldr	r2, .L123+8
	adds	r3, r3, r1
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r3, r2
	bgt	.L122
	strh	r3, [r4, #2]
	ldrh	r3, [r0, #2]
	adds	r1, r1, r3
	strh	r1, [r0, #2]
	movs	r0, #1
.L121:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L122:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
.L119:
	movs	r0, #0
	b	.L121
.L124:
	.align	2
.L123:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_mallocSize, .-REW_mallocSize
	.align	1
	.p2align 2,,3
	.global	REW_alignEntry
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_alignEntry, %function
REW_alignEntry:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L134
	ldr	r5, [r3]
	ldr	r2, .L134+4
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L125
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L134+8
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L125
	cmp	r4, #0
	bne	.L133
.L125:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L133:
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L125
.L135:
	.align	2
.L134:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_alignEntry, .-REW_alignEntry
	.align	1
	.p2align 2,,3
	.global	REW_nextSequence
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_nextSequence, %function
REW_nextSequence:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L139
	ldr	r3, [r3]
	ldr	r3, [r3, #4]
	cmp	r3, r0
	beq	.L138
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
.L137:
	@ sp needed
	bx	lr
.L138:
	movs	r0, #0
	b	.L137
.L140:
	.align	2
.L139:
	.word	REW_rewindBuffer
	.size	REW_nextSequence, .-REW_nextSequence
	.align	1
	.p2align 2,,3
	.global	REW_prevSequence
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_prevSequence, %function
REW_prevSequence:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L145
	ldr	r3, [r3]
	adds	r3, r3, #8
	cmp	r0, r3
	beq	.L144
	ldrh	r3, [r0]
	cmp	r3, #0
	beq	.L144
	subs	r0, r0, r3
.L141:
	@ sp needed
	bx	lr
.L144:
	movs	r0, #0
	b	.L141
.L146:
	.align	2
.L145:
	.word	REW_rewindBuffer
	.size	REW_prevSequence, .-REW_prevSequence
	.align	1
	.p2align 2,,3
	.global	REW_nextEntry
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_nextEntry, %function
REW_nextEntry:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, r0
	movs	r0, #3
	push	{r4, lr}
	movs	r4, r0
	ldrh	r2, [r1, #2]
	ands	r4, r2
	tst	r0, r2
	beq	.L148
	adds	r2, r2, #4
	subs	r2, r2, r4
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L148:
	adds	r0, r1, r2
	ldrh	r2, [r3, #2]
	@ sp needed
	adds	r3, r3, r2
	cmp	r0, r3
	sbcs	r3, r3, r3
	ands	r0, r3
	pop	{r4}
	pop	{r1}
	bx	r1
	.size	REW_nextEntry, .-REW_nextEntry
	.align	1
	.p2align 2,,3
	.global	REW_prevEntry
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_prevEntry, %function
REW_prevEntry:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	movs	r4, #3
	movs	r5, r4
	movs	r2, r0
	adds	r3, r0, #4
	ldrh	r0, [r0, #6]
	ands	r5, r0
	tst	r4, r0
	beq	.L155
	adds	r0, r0, #4
	subs	r0, r0, r5
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
.L155:
	ldrh	r4, [r2, #2]
	adds	r0, r3, r0
	adds	r2, r2, r4
	cmp	r0, r2
	sbcs	r4, r4, r4
	ands	r0, r4
	cmp	r3, r1
	beq	.L162
	cmp	r1, r0
	beq	.L163
	movs	r4, #3
	b	.L160
.L164:
	movs	r0, r3
.L160:
	movs	r5, r4
	ldrh	r3, [r0, #2]
	ands	r5, r3
	tst	r4, r3
	beq	.L158
	adds	r3, r3, #4
	subs	r3, r3, r5
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L158:
	adds	r3, r0, r3
	cmp	r3, r2
	sbcs	r5, r5, r5
	ands	r3, r5
	cmp	r1, r3
	bne	.L164
.L154:
	@ sp needed
	pop	{r4, r5}
	pop	{r1}
	bx	r1
.L163:
	movs	r0, r3
	b	.L154
.L162:
	movs	r0, #0
	b	.L154
	.size	REW_prevEntry, .-REW_prevEntry
	.align	1
	.p2align 2,,3
	.global	REW_lastEntry
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_lastEntry, %function
REW_lastEntry:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r1, r0
	push	{r4, lr}
	ldrh	r3, [r1, #2]
	adds	r0, r0, #4
	cmp	r3, #0
	beq	.L175
	movs	r2, #3
	movs	r4, r2
	adds	r1, r1, r3
	ldrh	r3, [r0, #2]
	ands	r4, r3
	tst	r2, r3
	beq	.L173
.L181:
	adds	r3, r3, #4
	subs	r3, r3, r4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L173:
	adds	r3, r0, r3
	cmp	r3, r1
	bcs	.L171
.L182:
	cmp	r3, #0
	beq	.L171
	movs	r0, r3
	movs	r4, r2
	ldrh	r3, [r0, #2]
	ands	r4, r3
	tst	r2, r3
	bne	.L181
	adds	r3, r0, r3
	cmp	r3, r1
	bcc	.L182
.L171:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L175:
	movs	r0, #0
	b	.L171
	.size	REW_lastEntry, .-REW_lastEntry
	.align	1
	.p2align 2,,3
	.global	REW_findEntry
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_findEntry, %function
REW_findEntry:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r7, r0
	ldrh	r0, [r0, #2]
	mov	ip, r0
	cmp	r0, #0
	beq	.L191
	adds	r6, r3, r2
.L185:
	movs	r0, r1
.L188:
	cmp	r0, #0
	beq	.L183
	cmp	r3, #0
	ble	.L190
	movs	r1, r2
	ldrb	r5, [r0]
	b	.L186
.L200:
	adds	r1, r1, #1
	cmp	r1, r6
	beq	.L190
.L186:
	ldrb	r4, [r1]
	cmp	r4, r5
	bne	.L200
.L183:
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.L190:
	movs	r4, #3
	movs	r5, r4
	ldrh	r1, [r0, #2]
	ands	r5, r1
	tst	r4, r1
	beq	.L187
	adds	r1, r1, #4
	subs	r1, r1, r5
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L187:
	mov	r4, ip
	adds	r0, r0, r1
	adds	r4, r7, r4
	movs	r1, #0
	cmp	r0, r4
	bcc	.L188
	b	.L185
.L191:
	movs	r0, #0
	b	.L183
	.size	REW_findEntry, .-REW_findEntry
	.align	1
	.p2align 2,,3
	.global	REW_isUndoAvailable
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_isUndoAvailable, %function
REW_isUndoAvailable:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r0, [r0]
	@ sp needed
	subs	r3, r0, #1
	sbcs	r0, r0, r3
	bx	lr
	.size	REW_isUndoAvailable, .-REW_isUndoAvailable
	.align	1
	.p2align 2,,3
	.global	REW_isRedoAvailable
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_isRedoAvailable, %function
REW_isRedoAvailable:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L203
	@ sp needed
	ldr	r3, [r3]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	sbcs	r0, r0, r0
	rsbs	r0, r0, #0
	bx	lr
.L204:
	.align	2
.L203:
	.word	REW_rewindBuffer
	.size	REW_isRedoAvailable, .-REW_isRedoAvailable
	.align	1
	.p2align 2,,3
	.global	REW_getCoordinateDifference
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_getCoordinateDifference, %function
REW_getCoordinateDifference:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r4, #0
	strb	r4, [r2]
	strb	r4, [r3]
	cmp	r1, #0
	beq	.L205
	movs	r7, #0
	movs	r6, #0
	b	.L212
.L208:
	cmp	r5, #17
	beq	.L210
	movs	r5, r6
	ands	r5, r7
.L209:
	cmp	r5, #0
	bne	.L205
	adds	r4, r4, #2
	adds	r0, r0, #2
	cmp	r1, r4
	ble	.L205
.L212:
	ldrb	r5, [r0]
	cmp	r5, #16
	bne	.L208
	ldrb	r5, [r0, #1]
	strb	r5, [r2]
	ldrb	r5, [r0]
	cmp	r5, #17
	beq	.L215
	movs	r5, r7
	movs	r6, #1
	b	.L209
.L210:
	ldrb	r5, [r0, #1]
	movs	r7, #1
	strb	r5, [r3]
	movs	r5, r6
	b	.L209
.L215:
	ldrb	r2, [r0, #1]
	strb	r2, [r3]
.L205:
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size	REW_getCoordinateDifference, .-REW_getCoordinateDifference
	.align	1
	.p2align 2,,3
	.global	REW_getUnitID
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_getUnitID, %function
REW_getUnitID:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, r0
	push	{r4, lr}
	cmp	r2, #0
	beq	.L220
	movs	r0, #0
	cmp	r2, #1
	beq	.L221
.L218:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L220:
	bl	REW_getUnitID.part.0
	b	.L218
.L221:
	movs	r2, #1
	ldr	r1, .L222
	ldrsb	r2, [r3, r2]
	ldr	r1, [r1]
	ldrb	r3, [r3]
	lsls	r2, r2, #2
	ldr	r2, [r2, r1]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	ldrb	r0, [r2, r3]
	b	.L218
.L223:
	.align	2
.L222:
	.word	gBmMapUnit
	.size	REW_getUnitID, .-REW_getUnitID
	.align	1
	.p2align 2,,3
	.global	REW_hideRoofedUnits
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_hideRoofedUnits, %function
REW_hideRoofedUnits:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r4, #1
	movs	r7, #129
	ldr	r5, .L234
	ldr	r6, .L234+4
.L226:
	movs	r0, r4
	bl	.L11
	cmp	r0, #0
	beq	.L225
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L225
	movs	r3, #17
	movs	r2, #16
	ldrsb	r3, [r0, r3]
	ldr	r1, [r6]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r3, [r3, r2]
	cmp	r3, #34
	bne	.L225
	ldr	r3, [r0, #12]
	orrs	r3, r7
	str	r3, [r0, #12]
.L225:
	adds	r4, r4, #1
	cmp	r4, #192
	bne	.L226
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L235:
	.align	2
.L234:
	.word	GetUnit
	.word	gBmMapTerrain
	.size	REW_hideRoofedUnits, .-REW_hideRoofedUnits
	.align	1
	.p2align 2,,3
	.global	REW_loadUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_loadUnit, %function
REW_loadUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r5, r0
	sub	sp, sp, #24
	ldrb	r0, [r1]
	add	r4, sp, #4
	strb	r0, [r4]
	ldrb	r0, [r1, #1]
	strb	r0, [r4, #1]
	movs	r0, #1
	ldrb	r1, [r1, #2]
	ands	r0, r1
	lsrs	r6, r1, #3
	lsls	r1, r1, #29
	lsrs	r1, r1, #30
	lsls	r6, r6, #11
	lsls	r1, r1, #9
	orrs	r1, r6
	strh	r1, [r4, #2]
	movs	r1, #63
	ands	r3, r1
	lsls	r3, r3, #6
	ands	r1, r2
	orrs	r3, r1
	movs	r1, #128
	ldr	r2, [sp, #8]
	lsls	r0, r0, #13
	lsls	r1, r1, #7
	ands	r2, r1
	orrs	r3, r0
	orrs	r3, r2
	str	r3, [sp, #8]
	movs	r3, #0
	movs	r1, r5
	mov	r0, sp
	str	r3, [sp, #12]
	str	r3, [sp, #16]
	str	r3, [sp, #20]
	str	r3, [sp]
	ldr	r2, .L237
	ldr	r3, .L237+4
	bl	.L7
	movs	r1, r4
	movs	r0, r5
	ldr	r3, .L237+8
	bl	.L7
	ldrb	r3, [r4, #3]
	lsls	r3, r3, #29
	lsrs	r3, r3, #30
	lsls	r3, r3, #6
	strb	r3, [r5, #11]
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L238:
	.align	2
.L237:
	.word	83886098
	.word	CpuSet
	.word	UnitInitFromDefinition
	.size	REW_loadUnit, .-REW_loadUnit
	.align	1
	.p2align 2,,3
	.global	DBG_displayDebugTextBG
	.syntax unified
	.code	16
	.thumb_func
	.type	DBG_displayDebugTextBG, %function
DBG_displayDebugTextBG:
	@ Function supports interworking.
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r5, r1
	movs	r7, r3
	ldr	r3, [sp, #24]
	lsls	r4, r3, #1
	ldr	r3, .L247
	adds	r4, r4, r3
	lsls	r3, r5, #11
	movs	r6, r0
	movs	r1, r2
	adds	r4, r4, r3
	cmp	r2, #255
	beq	.L240
	movs	r0, r5
	ldr	r3, .L247+4
	bl	.L7
.L240:
	movs	r1, r7
	movs	r0, r5
	ldr	r3, .L247+8
	bl	.L7
	ldr	r3, .L247+12
	movs	r1, r6
	movs	r0, r4
	bl	.L7
	movs	r2, #65
	ldr	r3, .L247+16
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L246
.L239:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L246:
	movs	r0, #100
	ldr	r3, .L247+20
	bl	.L7
	b	.L239
.L248:
	.align	2
.L247:
	.word	gBG0TilemapBuffer
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	gPlaySt
	.word	m4aSongNumStart
	.size	DBG_displayDebugTextBG, .-DBG_displayDebugTextBG
	.align	1
	.p2align 2,,3
	.global	DBG_displayDebugTextOBJ
	.syntax unified
	.code	16
	.thumb_func
	.type	DBG_displayDebugTextOBJ, %function
DBG_displayDebugTextOBJ:
	@ Function supports interworking.
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r4, r0
	movs	r5, r1
	movs	r0, r3
	ldr	r1, [sp, #16]
	ldr	r3, .L253
	movs	r6, r2
	bl	.L7
	ldr	r3, .L253+4
	movs	r1, #1
	ldr	r0, .L253+8
	bl	.L7
	movs	r3, #0
	movs	r2, #65
	str	r3, [r0, #44]
	ldr	r3, .L253+12
	ldrb	r3, [r3, r2]
	strh	r6, [r0, #48]
	strh	r5, [r0, #50]
	str	r4, [r0, #52]
	lsls	r3, r3, #30
	bpl	.L252
.L249:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L252:
	movs	r0, #100
	ldr	r3, .L253+16
	bl	.L7
	b	.L249
.L254:
	.align	2
.L253:
	.word	SetupDebugFontForOBJ
	.word	Proc_Start
	.word	.LANCHOR0
	.word	gPlaySt
	.word	m4aSongNumStart
	.size	DBG_displayDebugTextOBJ, .-DBG_displayDebugTextOBJ
	.align	1
	.p2align 2,,3
	.global	REW_undoObstacleCombat
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoObstacleCombat, %function
REW_undoObstacleCombat:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L258
	movs	r4, r0
	ldrb	r2, [r0, #6]
	ldrb	r1, [r0, #5]
	ldrb	r0, [r0, #4]
	bl	.L7
	cmp	r0, #0
	beq	.L256
	ldrb	r3, [r0, #3]
	ldrb	r2, [r4, #7]
	subs	r3, r3, r2
	strb	r3, [r0, #3]
.L255:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L256:
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	ldr	r3, .L258+4
	bl	.L7
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L258+8
	lsrs	r0, r0, #16
	bl	.L7
	ldrb	r3, [r4, #7]
	ldrb	r2, [r4, #6]
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	rsbs	r3, r3, #0
	ldr	r4, .L258+12
	bl	.L260
	b	.L255
.L259:
	.align	2
.L258:
	.word	GetTypedTrapAt
	.word	GetMapChangeIdAt
	.word	UntriggerMapChange
	.word	AddTrap
	.size	REW_undoObstacleCombat, .-REW_undoObstacleCombat
	.align	1
	.p2align 2,,3
	.global	REW_redoObstacleCombat
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoObstacleCombat, %function
REW_redoObstacleCombat:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L264
	ldrb	r2, [r0, #6]
	movs	r4, r0
	ldrb	r1, [r0, #5]
	ldrb	r0, [r0, #4]
	bl	.L7
	ldrb	r2, [r4, #7]
	ldrb	r3, [r0, #3]
	adds	r3, r3, r2
	lsls	r3, r3, #24
	lsrs	r3, r3, #24
	strb	r3, [r0, #3]
	beq	.L263
.L261:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L263:
	ldr	r3, .L264+4
	bl	.L7
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	ldr	r3, .L264+8
	bl	.L7
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L264+12
	lsrs	r0, r0, #16
	bl	.L7
	b	.L261
.L265:
	.align	2
.L264:
	.word	GetTypedTrapAt
	.word	RemoveTrap
	.word	GetMapChangeIdAt
	.word	TriggerMapChanges
	.size	REW_redoObstacleCombat, .-REW_redoObstacleCombat
	.align	1
	.p2align 2,,3
	.global	REW_undoCombat
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoCombat, %function
REW_undoCombat:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r9
	mov	r7, r10
	mov	r5, r8
	mov	lr, fp
	push	{r5, r6, r7, lr}
	ldrh	r7, [r0, #2]
	subs	r3, r7, #6
	mov	r8, r3
	ldrb	r3, [r0, #1]
	movs	r6, r0
	mov	r9, r3
	sub	sp, sp, #12
	cmp	r3, #255
	bne	.LCB1656
	b	.L299	@long jump
.LCB1656:
	movs	r3, #63
	mov	r2, r9
	bics	r2, r3
	cmp	r2, #192
	beq	.L300
	subs	r7, r7, #4
	adds	r5, r0, #4
	lsls	r1, r7, #16
	lsrs	r1, r1, #16
	movs	r0, r5
	bl	REW_getUnitID.part.0
	ldr	r3, .L305
	bl	.L7
	subs	r4, r0, #0
	beq	.L266
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L266
.L268:
	mov	r3, r8
	lsrs	r7, r3, #31
	add	r7, r7, r8
	movs	r6, #0
	asrs	r7, r7, #1
	adds	r5, r5, #2
	cmp	r3, #1
	ble	.L282
	ldr	r3, .L305+4
	mov	r8, r3
	b	.L281
.L302:
	cmp	r3, #28
	beq	.L301
.L278:
	ldrb	r2, [r4, r3]
	ldrb	r1, [r5, #1]
	subs	r2, r2, r1
	strb	r2, [r4, r3]
.L279:
	adds	r6, r6, #1
	adds	r5, r5, #2
	cmp	r7, r6
	ble	.L282
.L281:
	ldrb	r3, [r5]
	cmp	r3, #71
	bls	.L302
	cmp	r3, #87
	bls	.L303
	cmp	r3, #88
	bne	.L279
	ldr	r3, .L305+8
	ldrb	r0, [r4, #28]
	bl	.L7
	ldrb	r2, [r5, #1]
	ldrb	r3, [r0, #6]
	adds	r6, r6, #1
	subs	r3, r3, r2
	strb	r3, [r0, #6]
	adds	r5, r5, #2
	cmp	r7, r6
	bgt	.L281
.L282:
	movs	r3, #17
	ldr	r2, .L305+12
	ldr	r1, [r2]
	movs	r2, #16
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r4, r2]
	ldrb	r1, [r4, #11]
	strb	r1, [r3, r2]
.L266:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L303:
	ldr	r3, [r4]
	ldrb	r0, [r3, #4]
	bl	.L15
	ldrb	r3, [r5]
	subs	r3, r3, #72
	ldrb	r2, [r0, r3]
	ldrb	r1, [r5, #1]
	subs	r2, r2, r1
	strb	r2, [r0, r3]
	b	.L279
.L301:
	movs	r3, #0
	ldrb	r0, [r5, #1]
	rsbs	r0, r0, #0
	lsls	r0, r0, #24
	strb	r3, [r4, #28]
	lsrs	r0, r0, #24
	ldr	r3, .L305+8
	bl	.L7
	mov	r9, r0
	ldr	r3, .L305+16
	bl	.L7
	mov	r2, r9
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	strb	r3, [r2, #1]
	ldrb	r3, [r5]
	b	.L278
.L300:
	mov	r0, r9
	ldr	r3, .L305
	bics	r0, r2
	bl	.L7
	subs	r4, r0, #0
	beq	.L266
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L266
	ldr	r3, .L305+20
	bl	.L7
	mov	r9, r0
	cmp	r0, #0
	ble	.L304
	ldr	r3, .L305+24
	mov	r10, r3
	ldr	r3, .L305+28
	mov	fp, r3
	movs	r3, #50
	mov	ip, r3
	add	ip, ip, r4
	mov	r3, ip
	movs	r7, #0
	str	r3, [sp, #4]
	adds	r6, r6, #4
.L273:
	movs	r1, r7
	movs	r0, r4
	bl	.L13
	subs	r5, r0, #0
	beq	.L274
	ldr	r3, [r4]
	ldrb	r1, [r3, #4]
	bl	.L307
	ldrb	r3, [r6, r7]
	ldr	r2, [sp, #4]
	adds	r5, r5, r0
	adds	r5, r5, #50
	strb	r3, [r5]
	strb	r3, [r2, r7]
.L274:
	adds	r7, r7, #1
	cmp	r9, r7
	bne	.L273
.L275:
	mov	r3, r9
	adds	r5, r6, r3
	ldrb	r3, [r6, r3]
	strb	r3, [r4, #16]
	ldrb	r3, [r5, #1]
	mov	r2, r9
	strb	r3, [r4, #17]
	mov	r3, r8
	subs	r3, r3, r2
	mov	r8, r3
	b	.L268
.L299:
	ldrb	r0, [r0, #6]
	lsls	r0, r0, #29
	lsrs	r0, r0, #30
	ldr	r3, .L305+32
	lsls	r0, r0, #6
	bl	.L7
	movs	r3, #11
	ldrsb	r3, [r0, r3]
	movs	r2, #7
	mov	r8, r3
	movs	r3, #8
	ldrsb	r2, [r6, r2]
	ldrsb	r3, [r6, r3]
	adds	r1, r6, #4
	movs	r4, r0
	bl	REW_loadUnit
	mov	r3, r8
	strb	r3, [r4, #11]
	mov	r3, r9
	strb	r3, [r4, #9]
	movs	r3, #9
	rsbs	r3, r3, #0
	mov	r8, r3
	adds	r5, r6, #7
	add	r8, r8, r7
	b	.L268
.L304:
	adds	r6, r6, #4
	b	.L275
.L306:
	.align	2
.L305:
	.word	GetUnit
	.word	GetPidStats
	.word	GetTrap
	.word	gBmMapUnit
	.word	SetBallistaOccupied
	.word	GetUnitSupporterCount
	.word	GetUnitSupporterUnit
	.word	GetUnitSupporterNum
	.word	GetFreeUnit
	.size	REW_undoCombat, .-REW_undoCombat
	.align	1
	.p2align 2,,3
	.global	REW_redoCombat
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoCombat, %function
REW_redoCombat:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r8
	mov	lr, r9
	push	{r7, lr}
	movs	r5, r0
	ldrh	r7, [r0, #2]
	ldrb	r0, [r0, #1]
	subs	r4, r7, #6
	cmp	r0, #255
	bne	.LCB1917
	b	.L334	@long jump
.LCB1917:
	movs	r3, #63
	movs	r2, r0
	bics	r2, r3
	cmp	r2, #192
	beq	.L335
	movs	r3, #5
	ldr	r2, .L340
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r5, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r5, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L340+4
	bl	.L7
	subs	r6, r0, #0
	beq	.L308
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L308
	adds	r3, r5, #4
	mov	r8, r3
.L311:
	lsrs	r7, r4, #31
	adds	r7, r7, r4
	asrs	r7, r7, #1
	cmp	r4, #1
	ble	.L308
	mov	r4, r8
	ldr	r3, .L340+8
	movs	r5, #0
	mov	r8, r3
	adds	r4, r4, #2
	b	.L320
.L337:
	cmp	r3, #28
	beq	.L336
.L316:
	ldrb	r2, [r6, r3]
	ldrb	r1, [r4, #1]
	adds	r2, r2, r1
	strb	r2, [r6, r3]
.L318:
	adds	r5, r5, #1
	adds	r4, r4, #2
	cmp	r7, r5
	ble	.L308
.L320:
	ldrb	r3, [r4]
	cmp	r3, #71
	bls	.L337
	cmp	r3, #87
	bls	.L338
	cmp	r3, #88
	bne	.L318
	ldr	r3, .L340+12
	ldrb	r0, [r6, #28]
	bl	.L7
	ldrb	r2, [r4, #1]
	ldrb	r3, [r0, #6]
	adds	r5, r5, #1
	adds	r3, r3, r2
	strb	r3, [r0, #6]
	adds	r4, r4, #2
	cmp	r7, r5
	bgt	.L320
.L308:
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L338:
	ldr	r3, [r6]
	ldrb	r0, [r3, #4]
	bl	.L15
	ldrb	r3, [r4]
	subs	r3, r3, #72
	ldrb	r2, [r0, r3]
	ldrb	r1, [r4, #1]
	adds	r2, r2, r1
	strb	r2, [r0, r3]
	b	.L318
.L336:
	ldr	r3, .L340+12
	ldrb	r0, [r6, #28]
	bl	.L7
	ldr	r3, .L340+16
	mov	r9, r0
	movs	r0, r6
	bl	.L7
	cmp	r0, #0
	beq	.L339
.L317:
	mov	r2, r9
	ldrb	r3, [r6, #16]
	strb	r3, [r2]
	ldrb	r3, [r6, #17]
	strb	r3, [r2, #1]
	ldrb	r3, [r4]
	b	.L316
.L335:
	ldr	r3, .L340+4
	bics	r0, r2
	bl	.L7
	subs	r6, r0, #0
	beq	.L308
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L308
	ldr	r3, .L340+20
	bl	.L7
	adds	r5, r5, #4
	ldr	r3, .L340+24
	movs	r0, r6
	bl	.L7
	mov	r8, r5
	add	r8, r8, r0
	mov	r3, r8
	ldr	r2, .L340
	ldrb	r3, [r3, #1]
	ldr	r1, [r2]
	mov	r2, r8
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	movs	r1, #0
	ldrb	r2, [r2]
	lsls	r2, r2, #24
	asrs	r2, r2, #24
	strb	r1, [r3, r2]
	subs	r4, r4, r0
	b	.L311
.L334:
	movs	r3, #1
	ldr	r2, .L340
	ldr	r1, [r2]
	mov	r9, r2
	movs	r2, #7
	adds	r4, r5, #7
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r5, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L340+4
	bl	.L7
	mov	r8, r4
	subs	r6, r0, #0
	beq	.L310
	movs	r3, #0
	str	r3, [r0]
.L310:
	movs	r3, #1
	mov	r2, r9
	ldrsb	r3, [r4, r3]
	ldr	r1, [r2]
	movs	r2, #7
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	movs	r4, r7
	movs	r1, #0
	ldrsb	r2, [r5, r2]
	subs	r4, r4, #9
	strb	r1, [r3, r2]
	b	.L311
.L339:
	mov	r0, r9
	ldr	r3, .L340+28
	bl	.L7
	b	.L317
.L341:
	.align	2
.L340:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetPidStats
	.word	GetTrap
	.word	GetUnitCurrentHp
	.word	InitUnitsupports
	.word	GetUnitSupporterCount
	.word	ClearBallistaOccupied
	.size	REW_redoCombat, .-REW_redoCombat
	.align	1
	.p2align 2,,3
	.global	REW_applyBWLChanges
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_applyBWLChanges, %function
REW_applyBWLChanges:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r9
	mov	r7, r8
	push	{r7, lr}
	ldr	r3, [r1]
	sub	sp, sp, #20
	movs	r5, r0
	ldrb	r0, [r3, #4]
	ldr	r3, .L392
	movs	r6, r1
	bl	.L7
	mov	r4, sp
	cmp	r0, #0
	beq	.L344
	movs	r2, #8
	mov	r1, sp
	ldr	r3, .L392+4
	bl	.L7
	movs	r2, #11
	ldr	r7, .L392+8
	ldrsb	r2, [r7, r2]
	cmp	r2, #0
	beq	.L344
	movs	r3, #110
	ldrsb	r1, [r6, r3]
	cmp	r1, #0
	beq	.L345
	ldr	r3, [sp, #8]
	lsls	r3, r3, #8
	lsrs	r3, r3, #20
	adds	r3, r3, r1
	movs	r1, #250
	lsls	r1, r1, #4
	cmp	r3, r1
	bgt	.L386
.L346:
	ldr	r1, [r4, #8]
	ldr	r0, .L392+12
	lsls	r3, r3, #20
	lsrs	r3, r3, #8
	ands	r1, r0
	orrs	r3, r1
	str	r3, [r4, #8]
.L345:
	movs	r1, #11
	movs	r3, #192
	ldrsb	r1, [r6, r1]
	tst	r3, r1
	beq	.L347
	ldr	r3, .L392+16
	mov	r8, r3
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	beq	.L348
	cmp	r2, r1
	bne	.LCB2200
	b	.L385	@long jump
.LCB2200:
.L344:
	movs	r3, r5
	ldmia	r4!, {r0, r1, r2}
	stmia	r3!, {r0, r1, r2}
	movs	r0, r5
	ldr	r2, [r4]
	str	r2, [r3]
	add	sp, sp, #20
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.L347:
	movs	r0, #250
	ldrh	r3, [r4, #12]
	lsls	r3, r3, #18
	lsrs	r3, r3, #20
	adds	r3, r3, #1
	lsls	r0, r0, #4
	cmp	r3, r0
	bgt	.L387
.L351:
	lsls	r3, r3, #20
	lsrs	r3, r3, #18
	mov	r8, r3
	ldrh	r0, [r4, #12]
	ldr	r3, .L392+20
	ands	r0, r3
	mov	r3, r8
	orrs	r3, r0
	strh	r3, [r4, #12]
	ldr	r3, .L392+16
	mov	r8, r3
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	beq	.L348
	cmp	r2, r1
	beq	.L385
.L359:
	mov	r3, r8
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	bne	.LCB2258
	b	.L388	@long jump
.LCB2258:
.L360:
	movs	r3, #11
	ldrsb	r3, [r7, r3]
	cmp	r3, r1
	bne	.L344
	mov	r0, r8
	ldr	r3, .L392+24
	bl	.L7
	cmp	r0, #0
	bne	.L344
.L363:
	movs	r1, #3
	movs	r3, r1
	ldrb	r2, [r4, #12]
	ldrb	r0, [r4, #11]
	ands	r3, r2
	lsls	r3, r3, #8
	orrs	r3, r0
	movs	r0, #250
	lsls	r0, r0, #2
	cmp	r3, r0
	bcs	.L344
	adds	r3, r3, #1
	strb	r3, [r4, #11]
	lsrs	r3, r3, #8
	ands	r3, r1
	bics	r2, r1
	orrs	r2, r3
	strb	r2, [r4, #12]
	b	.L344
.L386:
	movs	r3, r1
	b	.L346
.L387:
	movs	r3, r0
	b	.L351
.L348:
	ldr	r3, .L392+24
	mov	r0, r8
	mov	r9, r3
	bl	.L7
	cmp	r0, #0
	bne	.L389
.L353:
	ldr	r3, .L392+28
	bl	.L7
	cmp	r0, #2
	beq	.L390
	movs	r2, #63
	ldr	r3, .L392+32
	ldrb	r1, [r3, #14]
	ands	r2, r1
	movs	r1, #0
.L356:
	ldrh	r3, [r3, #16]
	lsls	r3, r3, #22
	lsls	r2, r2, #8
	lsrs	r3, r3, #8
	orrs	r3, r2
	ldr	r0, .L392+36
	ldr	r2, [sp, #4]
	ands	r2, r0
	orrs	r3, r2
	str	r3, [sp, #4]
	movs	r3, #127
	ldrb	r2, [r4, #14]
	lsls	r1, r1, #7
	ands	r3, r2
	orrs	r3, r1
	strb	r3, [r4, #14]
	mov	r3, r8
	movs	r1, #11
	ldrb	r3, [r3, #11]
	ldrsb	r1, [r6, r1]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	beq	.L391
	mov	r3, r8
	ldr	r3, [r3]
	ldrb	r0, [r3, #4]
.L358:
	movs	r2, #3
	ands	r2, r0
	lsls	r3, r2, #6
	mov	r9, r3
	ldrb	r3, [r4, #13]
	mov	ip, r3
	movs	r3, #63
	mov	r2, ip
	ands	r3, r2
	mov	r2, r9
	orrs	r3, r2
	movs	r2, #127
	strb	r3, [r4, #13]
	ldrb	r3, [r4, #14]
	lsrs	r0, r0, #2
	bics	r3, r2
	orrs	r3, r0
	strb	r3, [r4, #14]
	ldrb	r3, [r4, #9]
	subs	r2, r2, #112
	bics	r3, r2
	movs	r2, #2
	orrs	r3, r2
	strb	r3, [r4, #9]
.L354:
	movs	r3, #192
	tst	r3, r1
	beq	.LCB2405
	b	.L344	@long jump
.LCB2405:
	b	.L359
.L385:
	ldr	r3, .L392+24
	mov	r9, r3
.L349:
	movs	r0, r7
	bl	.L14
	cmp	r0, #0
	beq	.L353
	movs	r1, #11
	ldrsb	r1, [r6, r1]
	b	.L354
.L389:
	movs	r1, #11
	movs	r3, #11
	ldrsb	r1, [r6, r1]
	ldrsb	r3, [r7, r3]
	cmp	r3, r1
	bne	.L354
	b	.L349
.L388:
	movs	r0, r7
	ldr	r3, .L392+24
	bl	.L7
	cmp	r0, #0
	bne	.LCB2440
	b	.L363	@long jump
.LCB2440:
	movs	r1, #11
	ldrsb	r1, [r6, r1]
	b	.L360
.L391:
	ldr	r3, [r7]
	ldrb	r0, [r3, #4]
	b	.L358
.L390:
	movs	r2, #63
	ldr	r3, .L392+40
	ldrb	r3, [r3, #17]
	movs	r1, #1
	ands	r2, r3
	ldr	r3, .L392+32
	b	.L356
.L393:
	.align	2
.L392:
	.word	GetPidStats
	.word	CpuSet
	.word	gBattleTarget
	.word	-16773121
	.word	gBattleActor
	.word	-16381
	.word	GetUnitCurrentHp
	.word	GetBattleMapKind
	.word	gPlaySt
	.word	-16776961
	.word	gGMData
	.size	REW_applyBWLChanges, .-REW_applyBWLChanges
	.align	1
	.p2align 2,,3
	.global	REW_storeCombatData
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_storeCombatData, %function
REW_storeCombatData:
	@ Function supports interworking.
	@ args = 4, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r10
	mov	lr, fp
	mov	r6, r9
	mov	r5, r8
	push	{r5, r6, r7, lr}
	movs	r7, r1
	mov	r10, r0
	sub	sp, sp, #100
	ldrb	r3, [r0, #11]
	ldr	r4, [sp, #136]
	add	r6, sp, #24
	movs	r1, r6
	strb	r3, [r4, #1]
	movs	r5, r2
	ldr	r3, .L445
	movs	r2, #36
	movs	r0, r7
	bl	.L7
	mov	r3, r10
	mov	r1, r10
	ldr	r2, [r3, #4]
	ldrb	r1, [r1, #26]
	ldrb	r3, [r7, #26]
	subs	r3, r3, r1
	ldrb	r1, [r2, #17]
	subs	r3, r3, r1
	mov	r1, r10
	ldr	r1, [r1]
	ldrb	r1, [r1, #19]
	subs	r3, r3, r1
	mov	r1, r10
	strb	r3, [r6, #26]
	ldrb	r3, [r7, #29]
	ldrb	r1, [r1, #29]
	ldrb	r2, [r2, #18]
	subs	r3, r3, r1
	subs	r3, r3, r2
	strb	r3, [r6, #29]
	movs	r3, #82
	ldrsb	r3, [r7, r3]
	cmp	r3, #0
	beq	.L395
	movs	r3, #81
	movs	r2, #72
	ldrb	r3, [r7, r3]
	adds	r3, r3, #12
	ldrh	r2, [r7, r2]
	lsls	r3, r3, #1
	adds	r3, r6, r3
	strh	r2, [r3, #6]
.L395:
	movs	r3, #111
	ldrsb	r1, [r7, r3]
	cmp	r1, #0
	blt	.L396
	movs	r0, r6
	ldr	r3, .L445+4
	bl	.L7
.L396:
	movs	r2, #115
	ldr	r0, [sp, #44]
	ldrb	r2, [r7, r2]
	ldrb	r3, [r6, #18]
	adds	r3, r3, r2
	movs	r2, r0
	strb	r3, [r6, #18]
	ldr	r1, .L445+8
	ldr	r3, [r7, #116]
	ands	r2, r1
	ands	r1, r3
	adds	r2, r2, r1
	ldr	r1, .L445+12
	eors	r3, r0
	ands	r3, r1
	eors	r3, r2
	movs	r2, #120
	str	r3, [sp, #44]
	ldrb	r2, [r7, r2]
	ldrb	r3, [r6, #24]
	adds	r3, r3, r2
	movs	r2, #121
	strb	r3, [r6, #24]
	ldrb	r3, [r6, #25]
	ldrb	r2, [r7, r2]
	adds	r3, r3, r2
	movs	r0, r6
	strb	r3, [r6, #25]
	ldr	r3, .L445+16
	bl	.L7
	movs	r0, r7
	ldr	r3, .L445+20
	bl	.L7
	cmp	r0, #0
	ble	.L397
	movs	r3, #80
	ldrb	r3, [r7, r3]
	adds	r3, r6, r3
	adds	r3, r3, #40
	strb	r0, [r3]
.L397:
	movs	r0, r6
	ldr	r3, .L445+24
	bl	.L7
	ldr	r3, [r6, #12]
	orrs	r3, r5
	str	r3, [r6, #12]
	ldr	r3, .L445+28
	ldr	r0, [r3]
	mov	r9, r3
	ldr	r2, .L445+32
	ldrh	r3, [r0, #2]
	mov	ip, r2
	cmp	r3, r2
	bne	.LCB2601
	b	.L394	@long jump
.LCB2601:
	ldr	r2, .L445+36
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	adds	r3, r3, #2
	mov	r8, r2
	cmp	r3, r2
	ble	.LCB2608
	b	.L440	@long jump
.LCB2608:
	strh	r3, [r0, #2]
	ldrh	r3, [r4, #2]
	adds	r3, r3, #2
	strh	r3, [r4, #2]
	mov	r3, r10
	ldrb	r3, [r3, #16]
	strb	r3, [r4, #4]
	mov	r3, r10
	ldrb	r3, [r3, #17]
	str	r4, [sp, #136]
	strb	r3, [r4, #5]
	movs	r1, r6
	mov	r4, r10
	movs	r5, #0
	mov	r10, r7
	movs	r2, #0
	str	r0, [sp]
	ldr	r7, [sp, #136]
	b	.L403
.L401:
	adds	r2, r2, #1
	adds	r1, r1, #1
	cmp	r2, #72
	beq	.L441
.L403:
	ldrb	r0, [r4, r2]
	ldrb	r3, [r1]
	subs	r3, r3, r0
	lsls	r3, r3, #24
	lsrs	r0, r3, #24
	mov	fp, r0
	cmp	r3, #0
	beq	.L401
	ldr	r3, [sp]
	ldrh	r3, [r3, #2]
	cmp	r3, ip
	bne	.LCB2647
	b	.L394	@long jump
.LCB2647:
	adds	r3, r3, #2
	ldr	r0, [sp]
	cmp	r8, r3
	blt	.L440
	strh	r3, [r0, #2]
	mov	r0, fp
	ldrh	r3, [r7, #2]
	adds	r3, r3, #2
	strh	r3, [r7, #2]
	lsls	r3, r5, #1
	adds	r3, r7, r3
	strb	r2, [r3, #6]
	adds	r2, r2, #1
	strb	r0, [r3, #7]
	adds	r5, r5, #1
	adds	r1, r1, #1
	cmp	r2, #72
	bne	.L403
.L441:
	movs	r4, r7
	mov	r7, r10
	ldr	r3, [r7]
	ldrb	r0, [r3, #4]
	ldr	r3, .L445+40
	bl	.L7
	mov	r10, r0
	cmp	r0, #0
	beq	.L404
	movs	r1, r7
	add	r0, sp, #8
	bl	REW_applyBWLChanges
	add	r1, sp, #8
	movs	r2, #1
	mov	ip, r1
	mov	r3, r9
	rsbs	r2, r2, #0
	add	r2, r2, ip
	ldr	r3, [r3]
	mov	ip, r2
	ldr	r2, .L445+32
	mov	fp, r3
	mov	r0, r10
	mov	r1, r9
	mov	r10, r2
	movs	r2, r7
	movs	r3, #1
	mov	r7, fp
	str	r5, [sp]
	mov	fp, r2
	str	r1, [sp, #4]
	subs	r0, r0, #1
	b	.L407
.L405:
	adds	r3, r3, #1
	cmp	r3, #17
	beq	.L442
.L407:
	mov	r2, ip
	ldrb	r1, [r0, r3]
	ldrb	r2, [r2, r3]
	subs	r2, r2, r1
	lsls	r2, r2, #24
	lsrs	r1, r2, #24
	cmp	r2, #0
	beq	.L405
	ldrh	r2, [r7, #2]
	cmp	r2, r10
	beq	.L394
	adds	r2, r2, #2
	cmp	r8, r2
	blt	.L443
	movs	r5, #71
	mov	r9, r5
	add	r9, r9, r3
	mov	r5, r9
	strh	r2, [r7, #2]
	ldrh	r2, [r4, #2]
	adds	r2, r2, #2
	strh	r2, [r4, #2]
	ldr	r2, [sp]
	lsls	r2, r2, #1
	adds	r2, r4, r2
	strb	r5, [r2, #6]
	strb	r1, [r2, #7]
	ldr	r2, [sp]
	adds	r3, r3, #1
	adds	r2, r2, #1
	str	r2, [sp]
	cmp	r3, #17
	bne	.L407
.L442:
	ldr	r3, [sp, #4]
	mov	r7, fp
	mov	r9, r3
	ldr	r5, [sp]
.L404:
	ldrb	r3, [r6, #28]
	cmp	r3, #0
	beq	.L410
	movs	r3, #72
	ldrh	r0, [r7, r3]
	cmp	r0, #0
	bne	.L444
.L410:
	mov	r3, r9
	ldr	r0, [r3]
.L409:
	ldrh	r3, [r0, #2]
	ldr	r2, .L445+32
	cmp	r3, r2
	beq	.L394
	movs	r1, #3
	mov	r2, r8
	mov	r6, r8
	ands	r1, r3
	subs	r4, r3, r1
	adds	r4, r4, #4
	asrs	r2, r2, #31
	lsrs	r5, r4, #31
	cmp	r6, r4
	adcs	r2, r2, r5
	lsls	r2, r2, #24
	beq	.L394
	cmp	r1, #0
	beq	.L394
	adds	r3, r3, #4
	subs	r3, r3, r1
	strh	r3, [r0, #2]
	b	.L394
.L440:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
.L394:
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L443:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L394
.L444:
	ldr	r3, .L445+44
	bl	.L7
	ldr	r3, .L445+48
	movs	r7, r0
	ldrb	r0, [r6, #28]
	bl	.L7
	mov	r1, r9
	ldrb	r3, [r0, #6]
	subs	r3, r7, r3
	lsls	r3, r3, #24
	ldr	r0, [r1]
	lsrs	r2, r3, #24
	cmp	r3, #0
	beq	.L409
	ldrh	r3, [r0, #2]
	ldr	r1, .L445+32
	cmp	r3, r1
	beq	.L394
	adds	r3, r3, #2
	cmp	r8, r3
	blt	.L440
	strh	r3, [r0, #2]
	ldrh	r3, [r4, #2]
	adds	r3, r3, #2
	strh	r3, [r4, #2]
	movs	r3, #88
	lsls	r5, r5, #1
	adds	r4, r4, r5
	strb	r3, [r4, #6]
	strb	r2, [r4, #7]
	b	.L409
.L446:
	.align	2
.L445:
	.word	CpuSet
	.word	SetUnitStatus
	.word	2139062143
	.word	-2139062144
	.word	UnitCheckStatCaps
	.word	GetBattleUnitUpdatedWeaponExp
	.word	UnitRemoveInvalidItems
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	GetPidStats
	.word	GetItemUses
	.word	GetTrap
	.size	REW_storeCombatData, .-REW_storeCombatData
	.align	1
	.p2align 2,,3
	.global	REW_storeCombatDataDead
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_storeCombatDataDead, %function
REW_storeCombatDataDead:
	@ Function supports interworking.
	@ args = 4, pretend = 0, frame = 104
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r8
	mov	r7, r10
	mov	lr, fp
	mov	r6, r9
	push	{r5, r6, r7, lr}
	sub	sp, sp, #108
	ldr	r5, [sp, #144]
	adds	r3, r5, #4
	mov	r8, r3
	movs	r3, #192
	str	r1, [sp, #4]
	movs	r1, #11
	movs	r7, r3
	str	r2, [sp, #8]
	ldrsb	r1, [r0, r1]
	movs	r4, r0
	ands	r7, r1
	tst	r3, r1
	bne	.L448
	ldr	r3, [r0, #4]
	ldrb	r3, [r3, #4]
	cmp	r3, #81
	beq	.LCB2902
	b	.L501	@long jump
.LCB2902:
.L448:
	movs	r3, #255
	ldr	r6, .L508
	strb	r3, [r5, #1]
	ldr	r0, [r6]
	mov	r9, r3
	ldr	r2, .L508+4
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	bne	.LCB2912
	b	.L447	@long jump
.LCB2912:
	ldr	r2, .L508+8
	adds	r3, r3, #5
	mov	fp, r2
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r3, r2
	ble	.LCB2919
	b	.L502	@long jump
.LCB2919:
	strh	r3, [r0, #2]
	ldrh	r3, [r5, #2]
	adds	r3, r3, #5
	strh	r3, [r5, #2]
	mov	r3, r8
	movs	r2, #16
	adds	r0, r3, #3
	str	r0, [sp]
	ldrsb	r2, [r4, r2]
	strb	r2, [r3, #3]
	movs	r3, #17
	ldrsb	r3, [r4, r3]
	strb	r3, [r0, #1]
	ldr	r0, [r4]
	ldrb	r0, [r0, #4]
	strb	r0, [r5, #4]
	ldr	r0, [r4, #4]
	ldrb	r0, [r0, #4]
	strb	r0, [r5, #5]
	movs	r0, #6
	asrs	r1, r1, #5
	ands	r1, r0
	ldr	r0, [r4, #12]
	lsls	r0, r0, #19
	lsrs	r0, r0, #31
	orrs	r1, r0
	ldrb	r0, [r4, #8]
	lsls	r0, r0, #3
	orrs	r1, r0
	add	r7, sp, #32
	strb	r1, [r5, #6]
	movs	r0, r7
	mov	r1, r8
	bl	REW_loadUnit
	mov	r3, r9
	strb	r3, [r7, #9]
	ldrb	r3, [r4, #11]
	strb	r3, [r7, #11]
	ldr	r3, [r4, #60]
	str	r3, [sp, #92]
.L453:
	ldr	r3, .L508+4
	mov	ip, r3
	mov	r3, fp
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	mov	r9, r3
	ldr	r3, [sp]
	movs	r0, r7
	movs	r2, #0
	movs	r7, #0
	mov	r10, r3
	mov	r8, r6
	ldr	r1, [r6]
	b	.L459
.L457:
	adds	r2, r2, #1
	adds	r0, r0, #1
	cmp	r2, #72
	beq	.L503
.L459:
	ldrb	r6, [r4, r2]
	ldrb	r3, [r0]
	subs	r3, r3, r6
	lsls	r3, r3, #24
	lsrs	r6, r3, #24
	cmp	r3, #0
	beq	.L457
	ldrh	r3, [r1, #2]
	cmp	r3, ip
	beq	.L447
	adds	r3, r3, #2
	cmp	r3, r9
	bgt	.L500
	strh	r3, [r1, #2]
	ldrh	r3, [r5, #2]
	adds	r3, r3, #2
	strh	r3, [r5, #2]
	lsls	r3, r7, #1
	add	r3, r3, r10
	strb	r2, [r3, #2]
	adds	r2, r2, #1
	strb	r6, [r3, #3]
	adds	r7, r7, #1
	adds	r0, r0, #1
	cmp	r2, #72
	bne	.L459
.L503:
	ldr	r3, [r4]
	ldrb	r0, [r3, #4]
	ldr	r3, .L508+12
	bl	.L7
	mov	r6, r8
	mov	r9, r0
	cmp	r0, #0
	bne	.LCB3020
	b	.L460	@long jump
.LCB3020:
	ldr	r1, [sp, #4]
	add	r0, sp, #16
	bl	REW_applyBWLChanges
	movs	r2, #1
	add	r1, sp, #16
	mov	ip, r1
	rsbs	r2, r2, #0
	add	r2, r2, ip
	mov	ip, r2
	ldr	r2, .L508+4
	mov	r0, r9
	ldr	r3, [r6]
	mov	r9, r2
	mov	r2, fp
	mov	r10, r3
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	str	r4, [sp, #12]
	movs	r3, #1
	mov	r4, r10
	str	r2, [sp, #8]
	mov	r10, r8
	subs	r0, r0, #1
	b	.L463
.L461:
	adds	r3, r3, #1
	cmp	r3, #17
	bne	.LCB3050
	b	.L504	@long jump
.LCB3050:
.L463:
	mov	r2, ip
	ldrb	r1, [r0, r3]
	ldrb	r2, [r2, r3]
	subs	r2, r2, r1
	lsls	r2, r2, #24
	lsrs	r1, r2, #24
	cmp	r2, #0
	beq	.L461
	ldrh	r2, [r4, #2]
	cmp	r2, r9
	beq	.L447
	ldr	r6, [sp, #8]
	adds	r2, r2, #2
	cmp	r2, r6
	ble	.LCB3067
	b	.L505	@long jump
.LCB3067:
	ldr	r6, [sp]
	mov	r8, r6
	movs	r6, r3
	strh	r2, [r4, #2]
	ldrh	r2, [r5, #2]
	adds	r2, r2, #2
	strh	r2, [r5, #2]
	lsls	r2, r7, #1
	add	r2, r2, r8
	adds	r6, r6, #71
	strb	r6, [r2, #2]
	strb	r1, [r2, #3]
	adds	r7, r7, #1
	b	.L461
.L500:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
.L447:
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L501:
	movs	r3, #64
	rsbs	r3, r3, #0
	orrs	r3, r1
	strb	r3, [r5, #1]
	ldr	r3, .L508+16
	bl	.L7
	movs	r3, r0
	ldr	r6, .L508
	ldr	r2, [r6]
	mov	r9, r0
	adds	r3, r3, #2
	ldrh	r1, [r2, #2]
	ldr	r0, .L508+4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r1, r0
	beq	.L447
	ldr	r0, .L508+8
	adds	r1, r1, r3
	mov	fp, r0
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r1, r0
	bgt	.L506
	strh	r1, [r2, #2]
	ldrh	r1, [r5, #2]
	adds	r3, r3, r1
	strh	r3, [r5, #2]
	mov	r3, r9
	cmp	r3, #0
	ble	.L455
	ldr	r3, .L508+20
	mov	r10, r3
	ldr	r3, .L508+24
	str	r3, [sp]
	movs	r3, r6
	mov	r6, r9
	mov	r9, r3
	str	r5, [sp, #144]
.L452:
	movs	r1, r7
	movs	r0, r4
	bl	.L13
	subs	r5, r0, #0
	beq	.L454
	ldr	r3, [r4]
	ldrb	r1, [r3, #4]
	ldr	r3, [sp]
	bl	.L7
	mov	r2, r8
	adds	r5, r5, r0
	adds	r5, r5, #50
	ldrb	r3, [r5]
	strb	r3, [r2, r7]
.L454:
	adds	r7, r7, #1
	cmp	r6, r7
	bne	.L452
	mov	r3, r9
	mov	r9, r6
	movs	r6, r3
	ldr	r5, [sp, #144]
.L455:
	mov	r2, r8
	add	r2, r2, r9
	str	r2, [sp]
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	add	r7, sp, #32
	strb	r3, [r2, #1]
	movs	r1, r7
	ldr	r2, .L508+28
	ldr	r3, .L508+32
	movs	r0, r4
	bl	.L7
	ldr	r3, [r7, #12]
	ldr	r2, [sp, #8]
	orrs	r2, r3
	movs	r3, r2
	ldr	r2, .L508+36
	ands	r3, r2
	str	r3, [r7, #12]
	movs	r3, #0
	strb	r3, [r7, #28]
	b	.L453
.L504:
	mov	r6, r10
	ldr	r4, [sp, #12]
.L460:
	ldrb	r3, [r4, #28]
	cmp	r3, #0
	beq	.L466
	movs	r3, #72
	ldr	r2, [sp, #4]
	ldrh	r0, [r2, r3]
	cmp	r0, #0
	bne	.L507
.L466:
	ldr	r1, [r6]
.L465:
	ldrh	r2, [r1, #2]
	ldr	r3, .L508+4
	cmp	r2, r3
	bne	.LCB3221
	b	.L447	@long jump
.LCB3221:
	movs	r4, #3
	mov	r3, fp
	movs	r6, #0
	ands	r4, r2
	subs	r5, r2, r4
	adds	r5, r5, #4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	lsrs	r0, r5, #31
	cmp	r3, r5
	adcs	r0, r0, r6
	lsls	r3, r0, #24
	bne	.LCB3238
	b	.L447	@long jump
.LCB3238:
	cmp	r4, #0
	bne	.LCB3243
	b	.L447	@long jump
.LCB3243:
	adds	r2, r2, #4
	subs	r2, r2, r4
	strh	r2, [r1, #2]
	b	.L447
.L502:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L447
.L506:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L447
.L505:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
	b	.L447
.L507:
	ldr	r3, .L508+40
	bl	.L7
	mov	r9, r0
	ldr	r3, .L508+44
	ldrb	r0, [r4, #28]
	bl	.L7
	mov	r2, r9
	ldrb	r3, [r0, #6]
	subs	r3, r2, r3
	lsls	r3, r3, #24
	ldr	r1, [r6]
	lsrs	r2, r3, #24
	cmp	r3, #0
	beq	.L465
	ldrh	r3, [r1, #2]
	ldr	r0, .L508+4
	cmp	r3, r0
	bne	.LCB3290
	b	.L447	@long jump
.LCB3290:
	mov	r0, fp
	adds	r3, r3, #2
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r3, r0
	ble	.LCB3296
	b	.L500	@long jump
.LCB3296:
	strh	r3, [r1, #2]
	ldrh	r3, [r5, #2]
	ldr	r0, [sp]
	adds	r3, r3, #2
	strh	r3, [r5, #2]
	lsls	r3, r7, #1
	adds	r7, r0, r3
	movs	r3, #88
	strb	r2, [r7, #3]
	strb	r3, [r7, #2]
	b	.L465
.L509:
	.align	2
.L508:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	GetPidStats
	.word	GetUnitSupporterCount
	.word	GetUnitSupporterUnit
	.word	GetUnitSupporterNum
	.word	67108882
	.word	CpuSet
	.word	-2049
	.word	GetItemUses
	.word	GetTrap
	.size	REW_storeCombatDataDead, .-REW_storeCombatDataDead
	.align	1
	.p2align 2,,3
	.global	REW_actionCombat
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_actionCombat, %function
REW_actionCombat:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, fp
	mov	r7, r10
	mov	r6, r9
	mov	r5, r8
	movs	r0, #11
	push	{r5, r6, r7, lr}
	ldr	r7, .L534
	ldr	r3, [r7]
	mov	r10, r3
	ldr	r3, .L534+4
	ldr	r4, .L534+8
	ldrsb	r0, [r3, r0]
	sub	sp, sp, #12
	mov	r8, r3
	bl	.L260
	movs	r5, r0
	movs	r0, #11
	ldr	r3, .L534+12
	ldrsb	r0, [r3, r0]
	mov	r9, r3
	bl	.L260
	ldr	r1, [r7]
	ldr	r2, .L534+16
	ldrh	r3, [r1, #2]
	movs	r6, r0
	cmp	r3, r2
	beq	.L510
	ldr	r4, .L534+20
	adds	r2, r3, #4
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	cmp	r2, r4
	bgt	.L532
	cmp	r3, #0
	beq	.L523
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L514:
	movs	r0, #4
	adds	r3, r1, r3
	strh	r0, [r3, #2]
	strh	r2, [r1, #2]
	movs	r2, #2
	strb	r2, [r3]
	mov	r2, r8
	ldrb	r2, [r2, #19]
	lsls	r2, r2, #24
	asrs	r2, r2, #24
	bne	.L515
	movs	r1, #1
	mov	fp, r1
	ldr	r2, [r5, #12]
	bics	r2, r1
	str	r2, [r5, #12]
	mov	r1, r8
	movs	r2, #7
	str	r3, [sp]
	movs	r0, r5
	mov	r3, r10
	bl	REW_storeCombatDataDead
	mov	r2, fp
	ldr	r3, [r5, #12]
	orrs	r3, r2
	str	r3, [r5, #12]
.L516:
	ldr	r1, [r7]
	ldr	r2, .L534+16
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	beq	.L510
	adds	r2, r3, #4
	cmp	r4, r2
	blt	.L532
	cmp	r3, #0
	beq	.L524
	adds	r5, r1, r3
	movs	r3, #4
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	strh	r3, [r5, #2]
	mov	r8, r3
	strh	r2, [r1, #2]
	cmp	r6, #0
	beq	.L520
.L533:
	subs	r3, r3, #2
	strb	r3, [r5]
	mov	r3, r9
	ldrb	r3, [r3, #19]
	lsls	r3, r3, #24
	str	r5, [sp]
	asrs	r3, r3, #24
	beq	.LCB3428
	b	.L521	@long jump
.LCB3428:
	mov	r3, r10
	movs	r2, #5
	mov	r1, r9
	movs	r0, r6
	bl	REW_storeCombatDataDead
.L510:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L523:
	movs	r2, #8
	movs	r3, #4
	b	.L514
.L515:
	str	r3, [sp]
	movs	r2, #3
	mov	r3, r10
	mov	r1, r8
	movs	r0, r5
	bl	REW_storeCombatData
	b	.L516
.L532:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
	b	.L510
.L524:
	movs	r3, #4
	movs	r2, #8
	adds	r5, r1, r3
	movs	r3, #4
	strh	r3, [r5, #2]
	mov	r8, r3
	strh	r2, [r1, #2]
	cmp	r6, #0
	bne	.L533
.L520:
	mov	r3, r9
	movs	r1, #17
	movs	r0, #16
	ldrsb	r1, [r3, r1]
	ldrsb	r0, [r3, r0]
	ldr	r3, .L534+24
	bl	.L7
	movs	r3, #65
	strh	r3, [r5]
	mov	r3, r9
	ldr	r2, .L534+28
	ldr	r1, [r2]
	mov	r2, r9
	ldrb	r3, [r3, #17]
	lsls	r3, r3, #24
	ldrb	r2, [r2, #16]
	asrs	r3, r3, #24
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	lsls	r2, r2, #24
	asrs	r2, r2, #24
	ldrb	r3, [r3, r2]
	subs	r3, r3, #51
	rsbs	r2, r3, #0
	adcs	r3, r3, r2
	strb	r3, [r5, #1]
	ldr	r1, [r7]
	ldr	r3, .L534+16
	ldrh	r2, [r1, #2]
	mov	fp, r3
	cmp	r2, r3
	beq	.L510
	adds	r7, r2, #4
	cmp	r4, r7
	blt	.L532
	lsls	r3, r7, #16
	lsrs	r3, r3, #16
	strh	r3, [r1, #2]
	ldrh	r6, [r5, #2]
	mov	ip, r6
	movs	r6, #4
	mov	r10, r6
	add	ip, ip, r10
	mov	r6, ip
	strh	r6, [r5, #2]
	ldrb	r6, [r0]
	strb	r6, [r5, #4]
	ldrb	r6, [r0, #1]
	strb	r6, [r5, #5]
	ldrb	r6, [r0, #2]
	strb	r6, [r5, #6]
	mov	r6, r9
	ldrb	r0, [r0, #3]
	ldrb	r6, [r6, #19]
	subs	r0, r6, r0
	strb	r0, [r5, #7]
	cmp	r3, fp
	beq	.L510
	movs	r5, #3
	ands	r5, r3
	mov	r3, r8
	subs	r3, r3, r5
	adds	r3, r3, r7
	lsrs	r6, r3, #31
	asrs	r0, r4, #31
	cmp	r4, r3
	adcs	r0, r0, r6
	lsls	r3, r0, #24
	beq	.L510
	cmp	r5, #0
	beq	.L510
	adds	r2, r2, #8
	subs	r2, r2, r5
	strh	r2, [r1, #2]
	b	.L510
.L521:
	mov	r3, r10
	movs	r2, #0
	mov	r1, r9
	movs	r0, r6
	bl	REW_storeCombatData
	b	.L510
.L535:
	.align	2
.L534:
	.word	REW_curSequence
	.word	gBattleActor
	.word	GetUnit
	.word	gBattleTarget
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	GetTrapAt
	.word	gBmMapTerrain
	.size	REW_actionCombat, .-REW_actionCombat
	.align	1
	.p2align 2,,3
	.global	REW_undoPhaseChange
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoPhaseChange, %function
REW_undoPhaseChange:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	push	{lr}
	ldrb	r3, [r0, #1]
	ldr	r2, .L552
	lsls	r1, r3, #6
	movs	r5, r0
	strb	r1, [r2, #15]
	lsls	r3, r3, #27
	bpl	.L537
	ldrh	r3, [r2, #16]
	subs	r3, r3, #1
	strh	r3, [r2, #16]
.L537:
	ldrh	r3, [r5, #2]
	cmp	r3, #4
	bls	.L536
	movs	r3, #2
	movs	r4, #0
	mov	r8, r3
	ldr	r6, .L552+4
	adds	r7, r5, #4
.L540:
	ldrb	r0, [r7, r4]
	bl	.L16
	cmp	r0, #0
	beq	.L539
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L539
	mov	r2, r8
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
.L539:
	ldrh	r3, [r5, #2]
	adds	r4, r4, #1
	subs	r3, r3, #4
	cmp	r3, r4
	bgt	.L540
.L536:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L553:
	.align	2
.L552:
	.word	gPlaySt
	.word	GetUnit
	.size	REW_undoPhaseChange, .-REW_undoPhaseChange
	.align	1
	.p2align 2,,3
	.global	REW_redoPhaseChange
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoPhaseChange, %function
REW_redoPhaseChange:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	push	{lr}
	movs	r5, r0
	ldrb	r3, [r0, #1]
	movs	r0, #63
	ldr	r1, .L570
	lsls	r2, r3, #4
	bics	r2, r0
	strb	r2, [r1, #15]
	lsls	r3, r3, #27
	bpl	.L555
	ldrh	r3, [r1, #16]
	adds	r3, r3, #1
	strh	r3, [r1, #16]
.L555:
	ldrh	r3, [r5, #2]
	cmp	r3, #4
	bls	.L554
	movs	r3, #66
	movs	r4, #0
	mov	r8, r3
	ldr	r6, .L570+4
	adds	r7, r5, #4
.L558:
	ldrb	r0, [r7, r4]
	bl	.L16
	cmp	r0, #0
	beq	.L557
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L557
	mov	r2, r8
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
.L557:
	ldrh	r3, [r5, #2]
	adds	r4, r4, #1
	subs	r3, r3, #4
	cmp	r3, r4
	bgt	.L558
.L554:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L571:
	.align	2
.L570:
	.word	gPlaySt
	.word	GetUnit
	.size	REW_redoPhaseChange, .-REW_redoPhaseChange
	.align	1
	.p2align 2,,3
	.global	REW_nextPhase
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_nextPhase, %function
REW_nextPhase:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r4, r2
	cmp	r0, #0
	beq	.L575
	cmp	r0, #128
	bne	.L577
	movs	r0, #64
	movs	r5, #64
.L573:
	ldr	r3, .L578
	bl	.L7
	cmp	r0, #0
	bne	.L574
	movs	r3, #1
	strb	r3, [r4]
.L574:
	@ sp needed
	movs	r0, r5
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
.L577:
	ldrb	r3, [r1]
	adds	r3, r3, #1
	movs	r0, #0
	movs	r5, #0
	strb	r3, [r1]
	b	.L573
.L575:
	movs	r0, #128
	movs	r5, #128
	b	.L573
.L579:
	.align	2
.L578:
	.word	GetPhaseAbleUnitCount
	.size	REW_nextPhase, .-REW_nextPhase
	.align	1
	.p2align 2,,3
	.global	REW_actionPhaseChangeStart
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_actionPhaseChangeStart, %function
REW_actionPhaseChangeStart:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r9
	mov	r5, r8
	mov	lr, fp
	mov	r7, r10
	push	{r5, r6, r7, lr}
	ldr	r6, .L616
	ldrb	r5, [r6, #15]
	sub	sp, sp, #12
	cmp	r5, #0
	bne	.LCB3796
	b	.L593	@long jump
.LCB3796:
	cmp	r5, #128
	beq	.LCB3798
	b	.L612	@long jump
.LCB3798:
	movs	r0, #64
	movs	r5, #0
	movs	r7, #64
.L581:
	ldr	r3, .L616+4
	bl	.L7
	ldr	r3, .L616+8
	ldr	r1, [r3]
	mov	fp, r3
	ldr	r2, .L616+12
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	beq	.L580
	ldr	r2, .L616+16
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	movs	r4, r2
	str	r2, [sp, #4]
	adds	r2, r3, #4
	cmp	r2, r4
	ble	.LCB3820
	b	.L613	@long jump
.LCB3820:
	cmp	r3, #0
	bne	.LCB3822
	b	.L595	@long jump
.LCB3822:
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L585:
	mov	r8, r3
	add	r8, r8, r1
	mov	r4, r8
	movs	r3, #4
	strh	r3, [r4, #2]
	strh	r2, [r1, #2]
	movs	r2, #16
	adds	r3, r3, #60
	strb	r3, [r4]
	ldrb	r4, [r6, #15]
	lsrs	r7, r7, #4
	lsrs	r3, r4, #6
	rsbs	r5, r5, #0
	ands	r2, r5
	orrs	r3, r7
	orrs	r3, r2
	mov	r2, r8
	strb	r3, [r2, #1]
	cmp	r0, #0
	bne	.L586
	ldrb	r3, [r2, #1]
	movs	r2, #32
	orrs	r3, r2
	mov	r2, r8
	strb	r3, [r2, #1]
.L586:
	movs	r3, #0
	mov	r10, r3
	adds	r3, r3, #2
	movs	r5, #1
	mov	r9, r3
	ldr	r7, .L616+20
	b	.L592
.L587:
	adds	r5, r5, #1
	cmp	r5, #64
	beq	.L614
.L590:
	ldrb	r4, [r6, #15]
.L592:
	adds	r4, r4, r5
	movs	r0, r4
	bl	.L12
	cmp	r0, #0
	beq	.L587
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L587
	mov	r2, r9
	ldr	r3, [r0, #12]
	tst	r3, r2
	beq	.L587
	mov	r3, fp
	ldr	r2, [r3]
	ldr	r1, .L616+12
	ldrh	r3, [r2, #2]
	cmp	r3, r1
	beq	.L580
	ldr	r1, [sp, #4]
	cmp	r1, r3
	ble	.L615
	adds	r3, r3, #1
	strh	r3, [r2, #2]
	mov	r3, r8
	mov	r2, r8
	ldrh	r3, [r3, #2]
	adds	r3, r3, #1
	strh	r3, [r2, #2]
	mov	r3, r8
	add	r3, r3, r10
	strb	r4, [r3, #4]
	movs	r3, #1
	mov	ip, r3
	adds	r5, r5, #1
	add	r10, r10, ip
	cmp	r5, #64
	bne	.L590
.L614:
	mov	r3, fp
	ldr	r4, [r3]
	ldr	r2, .L616+12
	ldrh	r3, [r4, #2]
	cmp	r3, r2
	beq	.L580
	movs	r1, #3
	ands	r1, r3
	ldr	r6, [sp, #4]
	subs	r0, r3, r1
	adds	r0, r0, #4
	asrs	r2, r6, #31
	lsrs	r5, r0, #31
	cmp	r6, r0
	adcs	r2, r2, r5
	lsls	r2, r2, #24
	beq	.L580
	cmp	r1, #0
	beq	.L580
	adds	r3, r3, #4
	subs	r3, r3, r1
	strh	r3, [r4, #2]
	b	.L580
.L612:
	movs	r0, #0
	movs	r5, #1
	movs	r7, #0
	b	.L581
.L615:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
.L580:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L595:
	movs	r2, #8
	movs	r3, #4
	b	.L585
.L593:
	movs	r0, #128
	movs	r7, #128
	b	.L581
.L613:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
	b	.L580
.L617:
	.align	2
.L616:
	.word	gPlaySt
	.word	GetPhaseAbleUnitCount
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	GetUnit
	.size	REW_actionPhaseChangeStart, .-REW_actionPhaseChangeStart
	.align	1
	.p2align 2,,3
	.global	REW_actionPhaseChangeSuppports
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_actionPhaseChangeSuppports, %function
REW_actionPhaseChangeSuppports:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, fp
	mov	r7, r10
	mov	r6, r9
	mov	r5, r8
	push	{r5, r6, r7, lr}
	ldr	r3, .L665
	ldrh	r2, [r3, #16]
	sub	sp, sp, #52
	cmp	r2, #1
	bne	.LCB4015
	b	.L618	@long jump
.LCB4015:
	ldrb	r3, [r3, #20]
	cmp	r3, #127
	bls	.LCB4018
	b	.L618	@long jump
.LCB4018:
	movs	r3, #0
	str	r3, [sp, #12]
	adds	r3, r3, #1
	mov	fp, r3
	ldr	r3, .L665+4
	mov	r9, r3
	ldr	r3, .L665+8
	str	r3, [sp, #36]
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	mov	r6, fp
	mov	r10, r9
	str	r3, [sp, #44]
	str	r3, [sp, #40]
	b	.L639
.L636:
	adds	r6, r6, #1
	cmp	r6, #64
	bne	.LCB4039
	b	.L618	@long jump
.LCB4039:
.L639:
	movs	r0, r6
	bl	.L13
	subs	r4, r0, #0
	beq	.L636
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L636
	ldr	r3, [r0, #12]
	ldr	r7, .L665+12
	tst	r3, r7
	bne	.L636
	ldr	r3, .L665+16
	str	r3, [sp, #8]
	bl	.L7
	cmp	r0, #4
	bgt	.L636
	movs	r0, r4
	ldr	r3, .L665+20
	bl	.L7
	mov	fp, r0
	cmp	r0, #0
	bgt	.LCB4065
	b	.L623	@long jump
.LCB4065:
	movs	r3, #0
	str	r3, [sp, #16]
	ldr	r3, .L665+24
	mov	r8, r3
	movs	r3, #192
	mov	r9, r3
	ldr	r3, .L665+28
	str	r6, [sp, #24]
	movs	r5, #0
	mov	r6, r8
	str	r3, [sp, #20]
	b	.L635
.L663:
	cmp	r3, #1
	bne	.L626
	ldr	r3, [r4, #12]
	orrs	r1, r3
	lsls	r1, r1, #26
	bpl	.L629
.L626:
	adds	r5, r5, #1
	cmp	fp, r5
	bne	.LCB4092
	b	.L662	@long jump
.LCB4092:
.L635:
	movs	r1, r5
	movs	r0, r4
	bl	.L16
	cmp	r0, #0
	beq	.L626
	ldr	r1, [r0, #12]
	tst	r1, r7
	bne	.L626
	movs	r3, #11
	ldrsb	r3, [r0, r3]
	mov	ip, r3
	mov	r3, r9
	mov	r2, ip
	tst	r3, r2
	bne	.L626
	movs	r3, #16
	movs	r2, #16
	ldrsb	r3, [r4, r3]
	ldrsb	r2, [r0, r2]
	subs	r3, r3, r2
	asrs	r2, r3, #31
	adds	r3, r3, r2
	eors	r3, r2
	movs	r2, #17
	str	r3, [sp, #4]
	ldrsb	r2, [r4, r2]
	mov	r8, r2
	movs	r2, #17
	mov	r3, r8
	ldrsb	r2, [r0, r2]
	subs	r2, r3, r2
	asrs	r3, r2, #31
	adds	r2, r2, r3
	eors	r2, r3
	ldr	r3, [sp, #4]
	adds	r3, r3, r2
	cmp	r3, #0
	bne	.L663
	ldrb	r3, [r4, #27]
	cmp	ip, r3
	bne	.L626
.L629:
	ldr	r3, [sp, #8]
	bl	.L7
	cmp	r0, #4
	bgt	.L626
	movs	r3, #50
	mov	r8, r3
	add	r8, r8, r4
	mov	r3, r8
	ldrb	r3, [r3, r5]
	ldr	r2, [sp, #20]
	movs	r1, r5
	movs	r0, r4
	str	r3, [sp, #4]
	bl	.L667
	mov	r2, r8
	ldrb	r3, [r2, r5]
	mov	r8, r3
	ldr	r3, [sp, #4]
	cmp	r3, r8
	beq	.L626
	ldr	r3, .L665+32
	ldr	r0, [sp, #12]
	ldr	r1, [r3]
	ldrh	r3, [r1, #2]
	cmp	r0, #0
	bne	.L630
	ldr	r0, .L665+36
	cmp	r3, r0
	beq	.L618
	adds	r2, r3, #6
	mov	ip, r2
	ldr	r2, [sp, #40]
	ldr	r0, [sp, #36]
	cmp	ip, r2
	bgt	.L661
	cmp	r3, #0
	beq	.L664
	movs	r0, r3
	mov	r3, ip
	adds	r0, r1, r0
	movs	r2, r0
	str	r0, [sp, #28]
	movs	r0, #6
	lsls	r3, r3, #16
	strh	r0, [r2, #2]
	lsrs	r3, r3, #16
	adds	r2, r2, #4
	strh	r3, [r1, #2]
	str	r2, [sp, #32]
.L630:
	ldr	r0, .L665+36
	cmp	r3, r0
	beq	.L618
	ldr	r0, .L665+8
.L633:
	lsls	r0, r0, #16
	adds	r3, r3, #2
	lsrs	r0, r0, #16
	cmp	r3, r0
	bgt	.L661
	strh	r3, [r1, #2]
	ldr	r1, [sp, #28]
	ldrh	r3, [r1, #2]
	adds	r3, r3, #2
	strh	r3, [r1, #2]
	ldr	r1, [sp, #32]
	mov	ip, r1
	movs	r1, r5
	mov	r2, r8
	ldr	r0, [sp, #16]
	lsls	r3, r0, #1
	add	r3, r3, ip
	adds	r1, r1, #50
	strb	r1, [r3, #2]
	ldr	r1, [sp, #4]
	subs	r2, r2, r1
	strb	r2, [r3, #3]
	adds	r3, r0, #1
	str	r3, [sp, #16]
	movs	r3, #1
	adds	r5, r5, #1
	str	r3, [sp, #12]
	cmp	fp, r5
	beq	.LCB4227
	b	.L635	@long jump
.LCB4227:
.L662:
	ldr	r6, [sp, #24]
.L623:
	ldr	r3, [sp, #12]
	cmp	r3, #0
	bne	.LCB4234
	b	.L636	@long jump
.LCB4234:
	movs	r3, #66
	ldr	r2, [sp, #28]
	strb	r3, [r2]
	strb	r6, [r2, #1]
	ldr	r2, [sp, #32]
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	strb	r3, [r2, #1]
	ldr	r3, .L665+32
	ldr	r1, [r3]
	ldr	r2, .L665+36
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	bne	.LCB4249
	b	.L636	@long jump
.LCB4249:
	movs	r0, #3
	ands	r0, r3
	ldr	r7, [sp, #44]
	subs	r4, r3, r0
	adds	r4, r4, #4
	lsrs	r2, r4, #31
	asrs	r5, r7, #31
	cmp	r7, r4
	adcs	r2, r2, r5
	lsls	r2, r2, #24
	bne	.LCB4264
	b	.L636	@long jump
.LCB4264:
	cmp	r0, #0
	bne	.LCB4269
	b	.L636	@long jump
.LCB4269:
	adds	r3, r3, #4
	subs	r3, r3, r0
	adds	r6, r6, #1
	strh	r3, [r1, #2]
	cmp	r6, #64
	beq	.LCB4275
	b	.L639	@long jump
.LCB4275:
.L618:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L661:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
	b	.L618
.L664:
	adds	r3, r1, #4
	movs	r2, r3
	str	r3, [sp, #28]
	movs	r3, #6
	strh	r3, [r2, #2]
	adds	r3, r2, #4
	str	r3, [sp, #32]
	movs	r3, #10
	b	.L633
.L666:
	.align	2
.L665:
	.word	gPlaySt
	.word	GetUnit
	.word	REW_curSequenceMaxSize
	.word	65548
	.word	GetUnitTotalSupportLevel
	.word	GetUnitSupporterCount
	.word	GetUnitSupporterUnit
	.word	UnitGainSupportExp
	.word	REW_curSequence
	.word	65535
	.size	REW_actionPhaseChangeSuppports, .-REW_actionPhaseChangeSuppports
	.align	1
	.p2align 2,,3
	.global	REW_actionPhaseChangeTrackStatus
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_actionPhaseChangeTrackStatus, %function
REW_actionPhaseChangeTrackStatus:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r10
	mov	r6, r8
	mov	r7, r9
	ldr	r3, .L679
	ldr	r4, [r3]
	movs	r3, #0
	push	{r6, r7, lr}
	ldr	r5, .L679+4
	sub	sp, sp, #8
	ldrb	r6, [r5, #15]
	movs	r1, r4
	str	r3, [sp, #4]
	ldr	r2, .L679+8
	ldr	r3, .L679+12
	add	r0, sp, #4
	bl	.L7
	ldrb	r5, [r5, #15]
	adds	r6, r6, #64
	adds	r5, r5, #1
	cmp	r6, r5
	ble	.L669
	lsls	r3, r5, #3
	adds	r4, r4, r3
	ldr	r3, .L679+16
	mov	r9, r3
	movs	r3, #19
	mov	r10, r3
	adds	r3, r3, #29
	mov	r8, r3
	movs	r7, #49
.L671:
	movs	r0, r5
	bl	.L14
	cmp	r0, #0
	beq	.L670
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L670
	mov	r3, r10
	strb	r3, [r4]
	ldrb	r3, [r0, #19]
	strb	r3, [r4, #1]
	mov	r3, r8
	strb	r3, [r4, #2]
	ldrb	r3, [r0, r3]
	strb	r7, [r4, #4]
	strb	r3, [r4, #3]
	ldrb	r3, [r0, r7]
	strb	r3, [r4, #5]
	movs	r3, #11
	strb	r3, [r4, #6]
	ldrb	r3, [r0, #11]
	strb	r3, [r4, #7]
.L670:
	adds	r5, r5, #1
	adds	r4, r4, #8
	cmp	r6, r5
	bgt	.L671
.L669:
	ldr	r3, .L679+20
	bl	.L7
	add	sp, sp, #8
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L680:
	.align	2
.L679:
	.word	REW_rewindBuffer
	.word	gPlaySt
	.word	16777344
	.word	CpuFastSet
	.word	GetUnit
	.word	TickActiveFactionTurn
	.size	REW_actionPhaseChangeTrackStatus, .-REW_actionPhaseChangeTrackStatus
	.align	1
	.p2align 2,,3
	.global	REW_actionPhaseChangeRecordStatus
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_actionPhaseChangeRecordStatus, %function
REW_actionPhaseChangeRecordStatus:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r10
	mov	r6, r9
	mov	lr, fp
	mov	r5, r8
	mov	r4, fp
	push	{r5, r6, r7, lr}
	movs	r6, #63
	ldr	r3, .L715
	ldr	r3, [r3]
	sub	sp, sp, #36
	str	r3, [sp, #24]
	ldr	r3, .L715+4
	ldrb	r7, [r3, #15]
	ldr	r3, .L715+8
	str	r3, [sp, #12]
	ldr	r3, .L715+12
	str	r3, [sp, #20]
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	str	r3, [sp, #16]
	str	r3, [sp, #28]
	adds	r7, r7, #1
.L695:
	movs	r0, r7
	ldr	r3, [sp, #12]
	bl	.L7
	cmp	r0, #0
	beq	.L682
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L682
	ldr	r3, .L715+16
	ldr	r1, [sp, #24]
	ldr	r3, [r3]
	lsls	r2, r7, #3
	mov	ip, r3
	adds	r3, r1, r2
	adds	r1, r1, #8
	mov	r10, r1
	add	r10, r10, r2
	movs	r2, #0
	mov	r8, r2
	mov	r9, r2
	ldr	r2, .L715+20
	mov	fp, r2
	ldr	r2, .L715+12
	str	r2, [sp, #8]
	mov	r2, ip
	mov	r1, r10
	mov	ip, r0
	mov	r10, r6
	mov	r0, r8
	mov	r6, r9
	mov	r8, r7
	mov	r9, r4
	movs	r7, r2
	str	r1, [sp]
.L692:
	mov	r1, ip
	ldrb	r2, [r3]
	ldrb	r4, [r3, #1]
	ldrb	r1, [r1, r2]
	cmp	r1, r4
	beq	.L683
	ldrh	r2, [r7, #2]
	cmp	r0, #0
	bne	.L684
	cmp	r2, fp
	beq	.L681
	ldr	r0, [sp, #20]
	str	r0, [sp, #4]
	ldr	r0, [sp, #16]
	adds	r5, r2, #6
	cmp	r5, r0
	bgt	.L713
	cmp	r2, #0
	bne	.L688
	adds	r5, r7, #4
	adds	r2, r2, #6
	strh	r2, [r5, #2]
	adds	r2, r5, #4
	mov	r9, r2
	movs	r2, #10
	ldr	r0, [sp, #4]
	adds	r2, r2, #2
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r2, r0
	bgt	.L713
.L691:
	strh	r2, [r7, #2]
	ldrh	r2, [r5, #2]
	adds	r2, r2, #2
	strh	r2, [r5, #2]
	lsls	r2, r6, #1
	ldrb	r0, [r3]
	add	r2, r2, r9
	strb	r0, [r2, #2]
	movs	r0, #1
	subs	r1, r1, r4
	strb	r1, [r2, #3]
	adds	r6, r6, #1
.L683:
	ldr	r2, [sp]
	adds	r3, r3, #2
	cmp	r2, r3
	bne	.L692
	movs	r3, r7
	mov	r7, r8
	mov	r8, r0
	mov	r0, ip
	mov	ip, r3
	mov	r3, r8
	mov	r4, r9
	mov	r6, r10
	cmp	r3, #0
	bne	.L714
.L682:
	subs	r6, r6, #1
	adds	r7, r7, #1
	cmp	r6, #0
	bne	.L695
.L681:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L688:
	movs	r0, r2
	lsls	r5, r5, #16
	lsrs	r2, r5, #16
	adds	r5, r7, r0
	movs	r0, #6
	strh	r0, [r5, #2]
	adds	r0, r5, #4
	mov	r9, r0
	strh	r2, [r7, #2]
.L684:
	cmp	r2, fp
	beq	.L681
	ldr	r0, [sp, #8]
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	adds	r2, r2, #2
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r2, r0
	ble	.L691
.L713:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L681
.L714:
	movs	r3, #66
	strb	r7, [r5, #1]
	strb	r3, [r5]
	ldrb	r3, [r0, #16]
	strb	r3, [r4]
	ldrb	r3, [r0, #17]
	strb	r3, [r4, #1]
	mov	r3, ip
	ldr	r2, .L715+20
	ldrh	r3, [r3, #2]
	mov	fp, r3
	cmp	r3, r2
	beq	.L682
	movs	r0, #3
	ands	r0, r3
	subs	r1, r3, r0
	ldr	r2, [sp, #16]
	adds	r1, r1, #4
	mov	r9, r0
	ldr	r0, [sp, #28]
	asrs	r2, r2, #31
	lsrs	r3, r1, #31
	cmp	r0, r1
	adcs	r3, r3, r2
	lsls	r2, r3, #24
	beq	.L682
	mov	r3, r9
	cmp	r3, #0
	beq	.L682
	mov	r3, fp
	mov	r2, r9
	adds	r3, r3, #4
	subs	r3, r3, r2
	mov	r2, ip
	strh	r3, [r2, #2]
	b	.L682
.L716:
	.align	2
.L715:
	.word	REW_rewindBuffer
	.word	gPlaySt
	.word	GetUnit
	.word	REW_curSequenceMaxSize
	.word	REW_curSequence
	.word	65535
	.size	REW_actionPhaseChangeRecordStatus, .-REW_actionPhaseChangeRecordStatus
	.align	1
	.p2align 2,,3
	.global	REW_undoChestOpened
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoChestOpened, %function
REW_undoChestOpened:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #5
	ldr	r2, .L728
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	movs	r5, r0
	ldrb	r0, [r3, r2]
	ldr	r3, .L728+4
	bl	.L7
	subs	r4, r0, #0
	beq	.L717
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L717
	movs	r2, #2
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
	ldrb	r3, [r5, #1]
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r0, r3
	ldrh	r0, [r3, #6]
	ldr	r3, .L728+8
	bl	.L7
	lsls	r0, r0, #28
	bpl	.L727
.L719:
	movs	r1, #5
	movs	r0, #4
	ldrsb	r1, [r5, r1]
	ldr	r3, .L728+12
	ldrsb	r0, [r5, r0]
	bl	.L7
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L728+16
	lsrs	r0, r0, #16
	bl	.L7
.L717:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L727:
	ldrb	r3, [r5, #1]
	lsls	r3, r3, #1
	adds	r4, r4, r3
	ldrh	r3, [r4, #30]
	adds	r3, r3, #1
	adds	r3, r3, #255
	strh	r3, [r4, #30]
	b	.L719
.L729:
	.align	2
.L728:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetItemAttributes
	.word	GetMapChangeIdAt
	.word	UntriggerMapChange
	.size	REW_undoChestOpened, .-REW_undoChestOpened
	.align	1
	.p2align 2,,3
	.global	REW_redoChestOpened
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoChestOpened, %function
REW_redoChestOpened:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #5
	ldr	r2, .L741
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	movs	r5, r0
	ldrb	r0, [r3, r2]
	ldr	r3, .L741+4
	bl	.L7
	subs	r4, r0, #0
	beq	.L730
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L730
	movs	r2, #2
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
	ldrb	r3, [r5, #1]
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r0, r3
	ldrh	r0, [r3, #6]
	ldr	r3, .L741+8
	bl	.L7
	lsls	r0, r0, #28
	bpl	.L740
.L732:
	movs	r1, #5
	movs	r0, #4
	ldrsb	r1, [r5, r1]
	ldr	r3, .L741+12
	ldrsb	r0, [r5, r0]
	bl	.L7
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L741+16
	lsrs	r0, r0, #16
	bl	.L7
.L730:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L740:
	ldrb	r3, [r5, #1]
	lsls	r3, r3, #1
	adds	r4, r4, r3
	ldrh	r3, [r4, #30]
	subs	r3, r3, #1
	subs	r3, r3, #255
	strh	r3, [r4, #30]
	b	.L732
.L742:
	.align	2
.L741:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetItemAttributes
	.word	GetMapChangeIdAt
	.word	TriggerMapChanges
	.size	REW_redoChestOpened, .-REW_redoChestOpened
	.align	1
	.p2align 2,,3
	.global	REW_actionOpenChest
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_actionOpenChest, %function
REW_actionOpenChest:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	movs	r2, #4
	cmp	r2, r0
	adcs	r3, r3, r3
	push	{r4, r5, r6, r7, lr}
	rsbs	r3, r3, #0
	ands	r0, r3
	ldr	r3, .L760
	ldr	r4, [r3]
	ldr	r6, .L760+4
	ldrh	r1, [r4, #2]
	cmp	r1, r6
	beq	.L743
	ldr	r3, .L760+8
	adds	r2, r1, #6
	lsls	r3, r3, #16
	lsrs	r5, r3, #16
	cmp	r2, r5
	bgt	.L758
	cmp	r1, #0
	beq	.L748
	movs	r7, #6
	lsls	r2, r2, #16
	lsrs	r3, r2, #16
	adds	r2, r4, r1
	strh	r7, [r2, #2]
	adds	r7, r7, #14
	strh	r3, [r4, #2]
	strb	r0, [r2, #1]
	strb	r7, [r2]
	ldr	r0, .L760+12
	ldr	r0, [r0]
	ldrh	r0, [r0, #16]
	strh	r0, [r2, #4]
	cmp	r3, r6
	beq	.L743
.L750:
	movs	r0, #3
	ands	r0, r3
	subs	r2, r3, r0
	adds	r2, r2, #4
	asrs	r3, r5, #31
	lsrs	r6, r2, #31
	cmp	r5, r2
	adcs	r3, r3, r6
	lsls	r3, r3, #24
	beq	.L743
	cmp	r0, #0
	bne	.L759
.L743:
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L748:
	movs	r2, #6
	strh	r2, [r4, #6]
	adds	r2, r2, #4
	strh	r2, [r4, #2]
	adds	r2, r2, #10
	strb	r2, [r4, #4]
	strb	r0, [r4, #5]
	ldr	r2, .L760+12
	ldr	r2, [r2]
	ldrh	r2, [r2, #16]
	movs	r3, #10
	movs	r1, #4
	strh	r2, [r4, #8]
	b	.L750
.L759:
	adds	r1, r1, #10
	subs	r1, r1, r0
	strh	r1, [r4, #2]
	b	.L743
.L758:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
	b	.L743
.L761:
	.align	2
.L760:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	gActiveUnit
	.size	REW_actionOpenChest, .-REW_actionOpenChest
	.align	1
	.p2align 2,,3
	.global	REW_undoWait
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoWait, %function
REW_undoWait:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #5
	ldr	r2, .L770
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L770+4
	bl	.L7
	cmp	r0, #0
	beq	.L762
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L762
	movs	r2, #66
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
.L762:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L771:
	.align	2
.L770:
	.word	gBmMapUnit
	.word	GetUnit
	.size	REW_undoWait, .-REW_undoWait
	.align	1
	.p2align 2,,3
	.global	REW_redoWait
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoWait, %function
REW_redoWait:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #5
	ldr	r2, .L780
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L780+4
	bl	.L7
	cmp	r0, #0
	beq	.L772
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L772
	movs	r2, #66
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
.L772:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L781:
	.align	2
.L780:
	.word	gBmMapUnit
	.word	GetUnit
	.size	REW_redoWait, .-REW_redoWait
	.align	1
	.p2align 2,,3
	.global	REW_actionWait
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_actionWait, %function
REW_actionWait:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	push	{lr}
	ldr	r3, .L810
	ldr	r7, [r3]
	mov	ip, r1
	ldrh	r1, [r7, #2]
	mov	r8, r0
	adds	r3, r7, #4
	cmp	r1, #0
	beq	.L805
	movs	r4, #3
	ldr	r5, .L810+4
	adds	r6, r7, r1
.L786:
	subs	r2, r3, #0
	beq	.L808
.L791:
	ldrb	r3, [r2]
	ldrsb	r3, [r5, r3]
	cmp	r3, #0
	bne	.L782
	movs	r0, r4
	ldrh	r3, [r2, #2]
	ands	r0, r3
	tst	r4, r3
	beq	.L789
	adds	r3, r3, #4
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L789:
	adds	r2, r2, r3
	movs	r3, #0
	cmp	r2, r6
	bcs	.L786
	cmp	r2, #0
	bne	.L791
.L808:
	ldr	r5, .L810+8
	cmp	r1, r5
	beq	.L782
	ldr	r2, .L810+12
	adds	r3, r1, #6
	lsls	r4, r2, #16
	lsrs	r4, r4, #16
	cmp	r3, r4
	bgt	.L784
	movs	r6, #6
	mov	r0, r8
	lsls	r3, r3, #16
	adds	r4, r7, r1
	lsrs	r3, r3, #16
	strh	r6, [r4, #2]
	strh	r3, [r7, #2]
	strb	r0, [r4, #4]
	mov	r0, ip
	subs	r6, r6, #5
	strb	r6, [r4]
	strb	r0, [r4, #5]
	cmp	r3, r5
	beq	.L782
.L793:
	movs	r4, #3
	movs	r5, #0
	ands	r4, r3
	subs	r3, r3, r4
	adds	r3, r3, #4
	lsls	r2, r2, #16
	lsrs	r0, r3, #31
	lsrs	r2, r2, #16
	cmp	r2, r3
	adcs	r0, r0, r5
	lsls	r3, r0, #24
	beq	.L782
	cmp	r4, #0
	bne	.L809
.L782:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L805:
	ldr	r2, .L810+12
	lsls	r1, r2, #16
	lsrs	r1, r1, #16
	cmp	r1, #5
	ble	.L784
	movs	r1, #6
	strh	r1, [r3, #2]
	adds	r1, r1, #4
	strh	r1, [r7, #2]
	subs	r1, r1, #9
	strb	r1, [r7, #4]
	mov	r1, ip
	strb	r0, [r3, #4]
	strb	r1, [r3, #5]
	movs	r3, #10
	movs	r1, #4
	b	.L793
.L809:
	adds	r1, r1, #10
	subs	r1, r1, r4
	strh	r1, [r7, #2]
	b	.L782
.L784:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L782
.L811:
	.align	2
.L810:
	.word	REW_curSequence
	.word	actionDiffTypes
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_actionWait, .-REW_actionWait
	.align	1
	.p2align 2,,3
	.global	REW_undoLoadUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoLoadUnit, %function
REW_undoLoadUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L820
	ldrb	r0, [r0, #1]
	bl	.L7
	cmp	r0, #0
	beq	.L812
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L812
	ldr	r3, .L820+4
	bl	.L7
.L812:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L821:
	.align	2
.L820:
	.word	GetUnit
	.word	ClearUnit
	.size	REW_undoLoadUnit, .-REW_undoLoadUnit
	.align	1
	.p2align 2,,3
	.global	REW_redoLoadUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoLoadUnit, %function
REW_redoLoadUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L823
	@ sp needed
	adds	r0, r0, #4
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L824:
	.align	2
.L823:
	.word	LoadUnit
	.size	REW_redoLoadUnit, .-REW_redoLoadUnit
	.align	1
	.p2align 2,,3
	.global	REW_conseqInitUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqInitUnit, %function
REW_conseqInitUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, .L838
	ldr	r2, [r7]
	movs	r4, r0
	ldrh	r5, [r2, #2]
	movs	r0, r1
	cmp	r4, #0
	beq	.L825
	cmp	r5, #0
	beq	.L825
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L825
	ldr	r3, .L838+4
	adds	r1, r5, r3
	cmp	r1, #0
	beq	.L825
	movs	r1, r5
	ldr	r6, .L838+8
	adds	r1, r1, #24
	lsls	r6, r6, #16
	lsrs	r6, r6, #16
	cmp	r1, r6
	bgt	.L837
	movs	r3, #24
	adds	r5, r2, r5
	strh	r3, [r5, #2]
	adds	r3, r3, #43
	strh	r1, [r2, #2]
	strb	r3, [r5]
	ldrb	r3, [r4, #11]
	movs	r2, #10
	strb	r3, [r5, #1]
	adds	r1, r5, #4
	ldr	r3, .L838+12
	bl	.L7
	movs	r3, #63
	ldrb	r2, [r4, #17]
	ldrb	r1, [r4, #16]
	ands	r2, r3
	lsls	r2, r2, #6
	ands	r3, r1
	orrs	r3, r2
	ldrh	r2, [r5, #8]
	lsrs	r2, r2, #12
	lsls	r2, r2, #12
	orrs	r3, r2
	strh	r3, [r5, #8]
	ldr	r4, [r7]
	ldr	r2, .L838+16
	ldrh	r3, [r4, #2]
	cmp	r3, r2
	beq	.L825
	movs	r0, #3
	ands	r0, r3
	subs	r1, r3, r0
	adds	r1, r1, #4
	asrs	r2, r6, #31
	lsrs	r5, r1, #31
	cmp	r6, r1
	adcs	r2, r2, r5
	lsls	r2, r2, #24
	beq	.L825
	cmp	r0, #0
	beq	.L825
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r4, #2]
.L825:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L837:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L825
.L839:
	.align	2
.L838:
	.word	REW_curSequence
	.word	-65535
	.word	REW_curSequenceMaxSize
	.word	CpuSet
	.word	65535
	.size	REW_conseqInitUnit, .-REW_conseqInitUnit
	.align	1
	.p2align 2,,3
	.global	REW_conseqFinalizeUnits
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqFinalizeUnits, %function
REW_conseqFinalizeUnits:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r6, .L890
	ldr	r2, [r6]
	ldrh	r1, [r2, #2]
	cmp	r1, #0
	bne	.L888
.L840:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L888:
	movs	r0, #3
	adds	r4, r2, #4
.L844:
	cmp	r4, #0
	beq	.L840
	ldrb	r3, [r4]
	cmp	r3, #67
	beq	.L889
	movs	r5, r0
	ldrh	r3, [r4, #2]
	ands	r5, r3
	tst	r0, r3
	beq	.L843
	adds	r3, r3, #4
	subs	r3, r3, r5
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L843:
	adds	r4, r4, r3
	adds	r3, r2, r1
	cmp	r4, r3
	bcc	.L844
	b	.L840
.L889:
	movs	r5, #3
	ldr	r7, .L890+4
.L853:
	ldrb	r0, [r4, #1]
	bl	.L12
	cmp	r0, #0
	beq	.L847
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L847
	movs	r3, #68
	movs	r2, #63
	strb	r3, [r4]
	ldrb	r3, [r0, #17]
	ldrb	r1, [r0, #16]
	ands	r3, r2
	lsls	r3, r3, #6
	ands	r2, r1
	orrs	r3, r2
	ldr	r1, .L890+8
	ldr	r2, [r4, #8]
	ands	r2, r1
	orrs	r3, r2
	str	r3, [r4, #8]
	movs	r3, #0
	str	r3, [r4, #12]
.L847:
	movs	r1, r5
	ldrh	r3, [r4, #2]
	ldr	r2, [r6]
	ands	r1, r3
	tst	r5, r3
	beq	.L848
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L848:
	adds	r4, r4, r3
	ldrh	r3, [r2, #2]
	adds	r2, r2, r3
	cmp	r4, r2
	sbcs	r1, r1, r1
	ands	r4, r1
	cmp	r3, #0
	beq	.L840
.L852:
	cmp	r4, #0
	beq	.L840
	ldrb	r3, [r4]
	cmp	r3, #67
	beq	.L853
	movs	r1, r5
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r5, r3
	beq	.L851
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L851:
	adds	r4, r4, r3
	cmp	r2, r4
	bhi	.L852
	b	.L840
.L891:
	.align	2
.L890:
	.word	REW_curSequence
	.word	GetUnit
	.word	16773120
	.size	REW_conseqFinalizeUnits, .-REW_conseqFinalizeUnits
	.align	1
	.p2align 2,,3
	.global	REW_undoUnitMove
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoUnitMove, %function
REW_undoUnitMove:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #7
	movs	r2, #6
	push	{r4, r5, r6, lr}
	ldr	r5, .L900
	ldrsb	r3, [r0, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r6, [r3, r2]
	movs	r4, r0
	lsls	r0, r6, #24
	ldr	r3, .L900+4
	asrs	r0, r0, #24
	bl	.L7
	cmp	r0, #0
	beq	.L892
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L892
	ldrb	r3, [r4, #4]
	strb	r3, [r0, #16]
	ldrb	r3, [r4, #5]
	strb	r3, [r0, #17]
	movs	r3, #7
	ldrsb	r3, [r4, r3]
	ldr	r1, [r5]
	movs	r2, #6
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	movs	r1, #0
	ldrsb	r2, [r4, r2]
	strb	r1, [r3, r2]
	movs	r3, #5
	movs	r2, #4
	ldrsb	r3, [r4, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r4, r2]
	strb	r6, [r3, r2]
	ldr	r3, .L900+8
	bl	.L7
.L892:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L901:
	.align	2
.L900:
	.word	gBmMapUnit
	.word	GetUnit
	.word	UnitFinalizeMovement
	.size	REW_undoUnitMove, .-REW_undoUnitMove
	.align	1
	.p2align 2,,3
	.global	REW_redoUnitMove
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoUnitMove, %function
REW_redoUnitMove:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #5
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldr	r5, .L910
	ldrsb	r3, [r0, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r6, [r3, r2]
	movs	r4, r0
	lsls	r0, r6, #24
	ldr	r3, .L910+4
	asrs	r0, r0, #24
	bl	.L7
	cmp	r0, #0
	beq	.L902
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L902
	ldrb	r3, [r4, #6]
	strb	r3, [r0, #16]
	ldrb	r3, [r4, #7]
	strb	r3, [r0, #17]
	movs	r3, #5
	ldrsb	r3, [r4, r3]
	ldr	r1, [r5]
	movs	r2, #4
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	movs	r1, #0
	ldrsb	r2, [r4, r2]
	strb	r1, [r3, r2]
	movs	r3, #7
	movs	r2, #6
	ldrsb	r3, [r4, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r4, r2]
	strb	r6, [r3, r2]
	ldr	r3, .L910+8
	bl	.L7
.L902:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L911:
	.align	2
.L910:
	.word	gBmMapUnit
	.word	GetUnit
	.word	UnitFinalizeMovement
	.size	REW_redoUnitMove, .-REW_redoUnitMove
	.align	1
	.p2align 2,,3
	.global	REW_conseqUnitMove
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqUnitMove, %function
REW_conseqUnitMove:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r10
	mov	r7, r9
	mov	r6, r8
	mov	r10, r3
	push	{r6, r7, lr}
	cmp	r0, r2
	bne	.L925
	cmp	r1, r3
	bne	.L925
.L912:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L925:
	ldr	r4, .L944
	ldr	r7, [r4]
	ldrh	r6, [r7, #2]
	cmp	r6, #0
	beq	.L915
	movs	r3, #3
	mov	ip, r3
	adds	r5, r7, #4
.L918:
	cmp	r5, #0
	beq	.L919
	ldrb	r4, [r5]
	cmp	r4, #76
	beq	.L912
	mov	r3, ip
	ldrh	r4, [r5, #2]
	ands	r3, r4
	mov	r8, r3
	mov	r3, ip
	tst	r3, r4
	beq	.L917
	mov	r3, r8
	adds	r4, r4, #4
	subs	r4, r4, r3
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
.L917:
	adds	r5, r5, r4
	adds	r4, r7, r6
	cmp	r5, r4
	bcc	.L918
.L919:
	ldr	r5, .L944+4
	cmp	r6, r5
	beq	.L912
	ldr	r4, .L944+8
	lsls	r4, r4, #16
	lsrs	r3, r4, #16
	movs	r4, r6
	adds	r4, r4, #8
	mov	r8, r3
	cmp	r3, r4
	blt	.L921
	lsls	r4, r4, #16
	lsrs	r3, r4, #16
	mov	ip, r3
	movs	r3, #8
	adds	r4, r7, r6
	strh	r3, [r4, #2]
	mov	r3, ip
	strh	r3, [r7, #2]
	movs	r3, #76
	strb	r3, [r4]
	mov	r3, r10
	strb	r0, [r4, #4]
	strb	r1, [r4, #5]
	strb	r2, [r4, #6]
	strb	r3, [r4, #7]
	cmp	ip, r5
	beq	.L912
	movs	r2, #3
	mov	r3, ip
	mov	r5, ip
	ands	r3, r2
	bics	r5, r2
	mov	r2, r8
	mov	r0, r8
	asrs	r1, r2, #31
	movs	r2, #0
	adds	r5, r5, #4
	cmp	r0, r5
	adcs	r2, r2, r1
	lsls	r2, r2, #24
	lsrs	r2, r2, #24
	beq	.L912
	cmp	r3, #0
	beq	.L912
	adds	r6, r6, #12
	subs	r6, r6, r3
	strh	r6, [r7, #2]
	b	.L912
.L915:
	ldr	r4, .L944+8
	ldr	r5, .L944+12
	tst	r4, r5
	beq	.L921
	movs	r5, #8
	mov	r3, r10
	strh	r5, [r7, #6]
	adds	r5, r5, #4
	strh	r5, [r7, #2]
	adds	r5, r5, #64
	strb	r5, [r7, #4]
	strb	r0, [r7, #8]
	strb	r1, [r7, #9]
	strb	r2, [r7, #10]
	strb	r3, [r7, #11]
	b	.L912
.L921:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L912
.L945:
	.align	2
.L944:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	65528
	.size	REW_conseqUnitMove, .-REW_conseqUnitMove
	.align	1
	.p2align 2,,3
	.global	REW_cancelUnitMove
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_cancelUnitMove, %function
REW_cancelUnitMove:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r10
	mov	r7, r9
	mov	r6, r8
	push	{r6, r7, lr}
	movs	r7, r1
	ldr	r1, .L1006
	ldr	r1, [r1]
	ldrh	r5, [r1, #2]
	movs	r6, r0
	mov	r10, r1
	cmp	r5, #0
	beq	.L946
	cmp	r0, r2
	bne	.L969
	cmp	r7, r3
	bne	.L969
.L946:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L969:
	mov	r3, r10
	adds	r3, r3, #4
	mov	ip, r3
	movs	r2, #3
.L951:
	mov	r3, ip
	cmp	r3, #0
	beq	.L946
	ldrb	r3, [r3]
	cmp	r3, #76
	beq	.L1004
	mov	r3, ip
	movs	r1, r2
	ldrh	r3, [r3, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L950
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L950:
	add	ip, ip, r3
	mov	r3, r10
	adds	r3, r3, r5
	cmp	ip, r3
	bcc	.L951
	b	.L946
.L1004:
	mov	r2, r10
	adds	r2, r2, r5
	mov	r3, ip
	movs	r4, #2
	movs	r1, #3
	mov	r8, r2
.L955:
	cmp	r3, #0
	beq	.L956
	ldrb	r2, [r3]
	bics	r2, r4
	cmp	r2, #69
	beq	.L1005
	movs	r0, r1
	ldrh	r2, [r3, #2]
	ands	r0, r2
	tst	r1, r2
	beq	.L954
	adds	r2, r2, #4
	subs	r2, r2, r0
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L954:
	adds	r3, r3, r2
	cmp	r3, r8
	bcc	.L955
.L956:
	mov	r1, ip
	mov	r0, r10
	bl	REW_deleteRewindEntry
	b	.L946
.L1005:
	movs	r4, #3
	movs	r1, #2
	add	r5, r5, r10
.L964:
	movs	r0, r4
	ldrh	r2, [r3, #2]
	strb	r6, [r3, #4]
	strb	r7, [r3, #5]
	ands	r0, r2
	tst	r4, r2
	beq	.L958
	adds	r2, r2, #4
	subs	r2, r2, r0
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L958:
	adds	r3, r3, r2
	cmp	r3, r5
	sbcs	r2, r2, r2
	ands	r3, r2
.L963:
	cmp	r3, #0
	beq	.L956
	ldrb	r2, [r3]
	bics	r2, r1
	cmp	r2, #69
	beq	.L964
	movs	r0, r4
	ldrh	r2, [r3, #2]
	ands	r0, r2
	tst	r4, r2
	beq	.L961
	adds	r2, r2, #4
	subs	r2, r2, r0
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L961:
	adds	r3, r3, r2
	cmp	r5, r3
	bhi	.L963
	mov	r1, ip
	mov	r0, r10
	bl	REW_deleteRewindEntry
	b	.L946
.L1007:
	.align	2
.L1006:
	.word	REW_curSequence
	.size	REW_cancelUnitMove, .-REW_cancelUnitMove
	.align	1
	.p2align 2,,3
	.global	REW_createReorderPositions
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_createReorderPositions, %function
REW_createReorderPositions:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r9
	mov	r5, r8
	mov	lr, fp
	mov	r7, r10
	ldrh	r2, [r1, #2]
	push	{r5, r6, r7, lr}
	ldrh	r3, [r1]
	lsls	r2, r2, #16
	orrs	r2, r3
	ldrh	r3, [r1, #6]
	ldrh	r4, [r1, #4]
	lsls	r3, r3, #16
	sub	sp, sp, #28
	orrs	r3, r4
	str	r3, [sp, #12]
	ldrh	r3, [r1, #8]
	add	r5, sp, #8
	strh	r3, [r5, #8]
	movs	r3, #0
	movs	r1, #0
	mov	fp, r3
	mov	r9, r3
	mov	r8, r3
	mov	ip, r3
	movs	r6, #0
	str	r2, [sp, #8]
.L1009:
	lsls	r3, r6, #1
	ldrh	r7, [r0, r3]
	movs	r2, r5
	movs	r3, #0
.L1019:
	ldrh	r4, [r2]
	cmp	r4, r7
	beq	.L1024
	adds	r3, r3, #1
	adds	r2, r2, #2
	cmp	r3, #5
	bne	.L1019
	movs	r0, #0
.L1020:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.L1024:
	movs	r7, #0
	cmp	r3, #0
	beq	.L1011
	movs	r2, #1
	mov	r10, r2
	mov	r2, r8
	str	r2, [sp, #4]
	movs	r2, r1
	movs	r4, #0
	mov	r1, ip
	mov	r8, r0
	mov	ip, r2
.L1013:
	movs	r2, r1
	mov	r0, r10
	asrs	r2, r2, r4
	ands	r2, r0
	rsbs	r0, r2, #0
	adcs	r2, r2, r0
	adds	r4, r4, #1
	adds	r7, r7, r2
	cmp	r3, r4
	bne	.L1013
	mov	r2, ip
	mov	ip, r1
	ldr	r1, [sp, #4]
	mov	r0, r8
	mov	r8, r1
	movs	r1, r2
.L1011:
	movs	r4, #1
	lsls	r2, r3, #1
	rsbs	r4, r4, #0
	strh	r4, [r2, r5]
	cmp	r6, #0
	beq	.L1025
	cmp	r6, #1
	beq	.L1026
	cmp	r6, #2
	beq	.L1027
	cmp	r6, #3
	beq	.L1028
	mov	r3, r8
	lsls	r0, r3, #3
	mov	r3, r9
	lsls	r2, r3, #5
	mov	r3, fp
	orrs	r0, r1
	lsls	r3, r3, #7
	orrs	r0, r2
	orrs	r0, r3
	b	.L1020
.L1025:
	movs	r1, #7
	adds	r6, r6, #1
	ands	r1, r7
.L1015:
	movs	r2, #1
	lsls	r2, r2, r3
	movs	r3, r2
	mov	r2, ip
	orrs	r2, r3
	lsls	r3, r2, #24
	lsrs	r3, r3, #24
	mov	ip, r3
	b	.L1009
.L1026:
	movs	r2, #3
	ands	r2, r7
	mov	r8, r2
	adds	r6, r6, #1
	b	.L1015
.L1027:
	movs	r2, #3
	ands	r2, r7
	mov	r9, r2
	adds	r6, r6, #1
	b	.L1015
.L1028:
	movs	r2, #1
	ands	r2, r7
	mov	fp, r2
	adds	r6, r6, #1
	b	.L1015
	.size	REW_createReorderPositions, .-REW_createReorderPositions
	.align	1
	.p2align 2,,3
	.global	REW_reorderInventory
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_reorderInventory, %function
REW_reorderInventory:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	ip, r3
	lsls	r3, r2, #29
	sub	sp, sp, #28
	lsrs	r3, r3, #29
	str	r3, [sp, #4]
	lsls	r3, r2, #27
	lsrs	r3, r3, #30
	str	r3, [sp, #8]
	lsls	r3, r2, #25
	lsrs	r3, r3, #30
	str	r3, [sp, #12]
	movs	r3, #0
	movs	r6, r0
	movs	r7, r1
	movs	r5, #0
	movs	r0, #0
	lsls	r2, r2, #24
	lsrs	r2, r2, #31
	str	r2, [sp, #16]
	str	r3, [sp, #20]
	add	r4, sp, #4
.L1035:
	movs	r2, #1
	movs	r3, #0
	ldr	r1, [r4]
	b	.L1032
.L1037:
	subs	r1, r1, #1
.L1030:
	lsls	r2, r2, #1
	adds	r3, r3, #1
.L1032:
	tst	r0, r2
	bne	.L1030
	cmp	r1, #0
	bne	.L1037
	orrs	r0, r2
	mov	r2, ip
	lsls	r0, r0, #24
	lsrs	r0, r0, #24
	lsls	r3, r3, #1
	cmp	r2, #1
	beq	.L1038
	ldrh	r2, [r6, r5]
	strh	r2, [r7, r3]
.L1034:
	adds	r5, r5, #2
	adds	r4, r4, #4
	cmp	r5, #10
	bne	.L1035
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1038:
	ldrh	r3, [r6, r3]
	strh	r3, [r7, r5]
	b	.L1034
	.size	REW_reorderInventory, .-REW_reorderInventory
	.align	1
	.p2align 2,,3
	.global	REW_createTradePositions
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_createTradePositions, %function
REW_createTradePositions:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r10
	mov	r6, r9
	mov	r5, r8
	mov	lr, fp
	ldrh	r2, [r1, #10]
	ldrh	r3, [r1, #8]
	lsls	r2, r2, #16
	orrs	r2, r3
	ldrh	r3, [r1, #14]
	push	{r5, r6, r7, lr}
	ldrh	r4, [r1, #12]
	ldrh	r5, [r1, #2]
	lsls	r3, r3, #16
	orrs	r3, r4
	ldrh	r4, [r1]
	lsls	r5, r5, #16
	orrs	r5, r4
	ldrh	r4, [r1, #6]
	sub	sp, sp, #52
	ldrh	r6, [r1, #4]
	str	r3, [sp, #36]
	lsls	r4, r4, #16
	ldrh	r3, [r1, #16]
	orrs	r4, r6
	add	r6, sp, #24
	strh	r3, [r6, #16]
	ldrh	r3, [r1, #18]
	strh	r3, [r6, #18]
	movs	r3, #0
	str	r5, [sp, #24]
	mov	fp, r3
	mov	r9, r3
	mov	r8, r3
	mov	r10, r3
	movs	r5, #0
	movs	r7, #0
	mov	ip, r0
	str	r4, [sp, #28]
	str	r2, [sp, #32]
	str	r3, [sp, #16]
	str	r3, [sp, #12]
	str	r3, [sp, #8]
	str	r3, [sp, #4]
	str	r3, [sp]
.L1040:
	mov	r2, ip
	lsls	r3, r7, #1
	ldrh	r0, [r2, r3]
	movs	r2, r6
	movs	r3, #0
.L1057:
	ldrh	r1, [r2]
	cmp	r1, r0
	beq	.L1062
	adds	r3, r3, #1
	adds	r2, r2, #2
	cmp	r3, #10
	bne	.L1057
	movs	r0, #0
.L1058:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.L1062:
	movs	r4, #0
	cmp	r3, #0
	beq	.L1042
	movs	r1, #0
	movs	r0, #1
	str	r7, [sp, #20]
.L1044:
	movs	r2, r5
	asrs	r2, r2, r1
	ands	r2, r0
	rsbs	r7, r2, #0
	adcs	r2, r2, r7
	adds	r1, r1, #1
	adds	r4, r4, r2
	cmp	r1, r3
	bne	.L1044
	ldr	r7, [sp, #20]
.L1042:
	movs	r1, #1
	lsls	r2, r3, #1
	rsbs	r1, r1, #0
	strh	r1, [r2, r6]
	cmp	r7, #8
	bhi	.L1045
	ldr	r2, .L1063
	lsls	r7, r7, #2
	ldr	r2, [r2, r7]
	mov	pc, r2
	.section	.rodata
	.align	2
.L1047:
	.word	.L1055
	.word	.L1054
	.word	.L1053
	.word	.L1052
	.word	.L1051
	.word	.L1050
	.word	.L1049
	.word	.L1048
	.word	.L1046
	.text
.L1048:
	movs	r2, #3
	movs	r7, #8
	ands	r2, r4
	str	r2, [sp, #12]
.L1056:
	movs	r2, #1
	lsls	r2, r2, r3
	movs	r3, r2
	orrs	r3, r5
	lsls	r3, r3, #16
	lsrs	r5, r3, #16
	b	.L1040
.L1046:
	movs	r2, #1
	ands	r2, r4
	movs	r7, #9
	str	r2, [sp, #16]
	b	.L1056
.L1055:
	movs	r2, #15
	ands	r2, r4
	mov	r8, r2
	movs	r7, #1
	b	.L1056
.L1054:
	movs	r2, #15
	ands	r2, r4
	mov	r10, r2
	movs	r7, #2
	b	.L1056
.L1053:
	movs	r2, #7
	ands	r2, r4
	mov	r9, r2
	movs	r7, #3
	b	.L1056
.L1052:
	movs	r2, #7
	ands	r2, r4
	mov	fp, r2
	movs	r7, #4
	b	.L1056
.L1051:
	movs	r2, #7
	ands	r2, r4
	movs	r7, #5
	str	r2, [sp]
	b	.L1056
.L1050:
	movs	r2, #7
	ands	r2, r4
	movs	r7, #6
	str	r2, [sp, #4]
	b	.L1056
.L1049:
	movs	r2, #3
	ands	r2, r4
	movs	r7, #7
	str	r2, [sp, #8]
	b	.L1056
.L1045:
	mov	r3, r10
	mov	r2, r8
	lsls	r0, r3, #4
	orrs	r2, r0
	mov	r3, r9
	movs	r0, r2
	mov	r2, fp
	lsls	r3, r3, #8
	orrs	r0, r3
	ldr	r3, [sp]
	lsls	r2, r2, #11
	lsls	r3, r3, #14
	orrs	r0, r2
	ldr	r2, [sp, #4]
	orrs	r0, r3
	ldr	r3, [sp, #8]
	lsls	r2, r2, #17
	lsls	r3, r3, #20
	orrs	r0, r2
	ldr	r2, [sp, #12]
	orrs	r0, r3
	ldr	r3, [sp, #16]
	lsls	r2, r2, #22
	lsls	r3, r3, #24
	orrs	r0, r2
	orrs	r0, r3
	b	.L1058
.L1064:
	.align	2
.L1063:
	.word	.L1047
	.size	REW_createTradePositions, .-REW_createTradePositions
	.align	1
	.p2align 2,,3
	.global	REW_tradeReorderInventories
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_tradeReorderInventories, %function
REW_tradeReorderInventories:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	ip, r3
	lsls	r3, r2, #28
	sub	sp, sp, #44
	lsrs	r3, r3, #28
	str	r3, [sp]
	lsls	r3, r2, #24
	lsrs	r3, r3, #28
	str	r3, [sp, #4]
	lsls	r3, r2, #21
	lsrs	r3, r3, #29
	str	r3, [sp, #8]
	lsls	r3, r2, #18
	lsrs	r3, r3, #29
	str	r3, [sp, #12]
	lsls	r3, r2, #15
	lsrs	r3, r3, #29
	str	r3, [sp, #16]
	lsls	r3, r2, #12
	lsrs	r3, r3, #29
	str	r3, [sp, #20]
	lsls	r3, r2, #10
	lsrs	r3, r3, #30
	str	r3, [sp, #24]
	lsls	r3, r2, #8
	lsrs	r3, r3, #30
	str	r3, [sp, #28]
	movs	r3, #0
	movs	r6, r0
	movs	r7, r1
	mov	r4, sp
	movs	r5, #0
	movs	r0, #0
	lsls	r2, r2, #7
	lsrs	r2, r2, #31
	str	r2, [sp, #32]
	str	r3, [sp, #36]
.L1071:
	movs	r2, #1
	movs	r3, #0
	ldr	r1, [r4]
	b	.L1068
.L1073:
	subs	r1, r1, #1
.L1066:
	lsls	r2, r2, #1
	adds	r3, r3, #1
.L1068:
	tst	r0, r2
	bne	.L1066
	cmp	r1, #0
	bne	.L1073
	orrs	r0, r2
	mov	r2, ip
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	lsls	r3, r3, #1
	cmp	r2, #1
	beq	.L1074
	ldrh	r2, [r6, r5]
	strh	r2, [r7, r3]
.L1070:
	adds	r5, r5, #2
	adds	r4, r4, #4
	cmp	r5, #20
	bne	.L1071
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1074:
	ldrh	r3, [r6, r3]
	strh	r3, [r7, r5]
	b	.L1070
	.size	REW_tradeReorderInventories, .-REW_tradeReorderInventories
	.align	1
	.p2align 2,,3
	.global	REW_doInventoryReorder
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_doInventoryReorder, %function
REW_doInventoryReorder:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r4, r0
	ldrb	r0, [r0, #1]
	lsls	r2, r0, #29
	movs	r6, r1
	sub	sp, sp, #16
	lsrs	r2, r2, #29
	cmp	r2, #4
	bhi	.L1075
	movs	r2, #96
	ands	r2, r0
	cmp	r2, #96
	beq	.L1075
	movs	r3, #5
	ldr	r2, .L1087
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r4, r2]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1087+4
	bl	.L7
	subs	r5, r0, #0
	beq	.L1075
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1075
	ldrb	r2, [r4, #1]
	mov	r4, sp
	movs	r3, r6
	mov	r1, sp
	adds	r0, r0, #30
	bl	REW_reorderInventory
	ldrh	r3, [r4]
	strh	r3, [r5, #30]
	ldrh	r3, [r4, #2]
	strh	r3, [r5, #32]
	ldrh	r3, [r4, #4]
	strh	r3, [r5, #34]
	ldrh	r3, [r4, #6]
	strh	r3, [r5, #36]
	ldrh	r3, [r4, #8]
	strh	r3, [r5, #38]
.L1075:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1088:
	.align	2
.L1087:
	.word	gBmMapUnit
	.word	GetUnit
	.size	REW_doInventoryReorder, .-REW_doInventoryReorder
	.align	1
	.p2align 2,,3
	.global	REW_undoItemObtainedUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoItemObtainedUnit, %function
REW_undoItemObtainedUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #5
	ldr	r2, .L1097
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1097+4
	bl	.L7
	subs	r4, r0, #0
	beq	.L1089
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1089
	ldr	r3, .L1097+8
	bl	.L7
	movs	r3, #0
	lsls	r0, r0, #1
	adds	r4, r4, r0
	strh	r3, [r4, #28]
.L1089:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1098:
	.align	2
.L1097:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetUnitItemCount
	.size	REW_undoItemObtainedUnit, .-REW_undoItemObtainedUnit
	.align	1
	.p2align 2,,3
	.global	REW_undoItemRemovedSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoItemRemovedSupply, %function
REW_undoItemRemovedSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r3, [r0, #4]
	movs	r0, #128
	push	{r4, lr}
	lsls	r0, r0, #24
	orrs	r0, r3
	ldr	r3, .L1100
	@ sp needed
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L1101:
	.align	2
.L1100:
	.word	AddItemToConvoy
	.size	REW_undoItemRemovedSupply, .-REW_undoItemRemovedSupply
	.align	1
	.p2align 2,,3
	.global	REW_redoItemObtainedUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoItemObtainedUnit, %function
REW_redoItemObtainedUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #5
	ldr	r2, .L1109
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	movs	r5, r0
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1109+4
	bl	.L7
	subs	r4, r0, #0
	beq	.L1102
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1102
	ldr	r3, .L1109+8
	bl	.L7
	cmp	r0, #4
	bgt	.L1102
	adds	r0, r0, #12
	ldrh	r3, [r5, #6]
	lsls	r0, r0, #1
	adds	r4, r4, r0
	strh	r3, [r4, #6]
.L1102:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1110:
	.align	2
.L1109:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetUnitItemCount
	.size	REW_redoItemObtainedUnit, .-REW_redoItemObtainedUnit
	.align	1
	.p2align 2,,3
	.global	REW_undoItemRemovedUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoItemRemovedUnit, %function
REW_undoItemRemovedUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	REW_redoItemObtainedUnit
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
	.size	REW_undoItemRemovedUnit, .-REW_undoItemRemovedUnit
	.align	1
	.p2align 2,,3
	.global	REW_redoItemRemovedUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoItemRemovedUnit, %function
REW_redoItemRemovedUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	REW_undoItemObtainedUnit
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
	.size	REW_redoItemRemovedUnit, .-REW_redoItemRemovedUnit
	.align	1
	.p2align 2,,3
	.global	REW_redoItemObtainedSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoItemObtainedSupply, %function
REW_redoItemObtainedSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r3, [r0, #4]
	movs	r0, #128
	push	{r4, lr}
	lsls	r0, r0, #24
	orrs	r0, r3
	ldr	r3, .L1114
	@ sp needed
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L1115:
	.align	2
.L1114:
	.word	AddItemToConvoy
	.size	REW_redoItemObtainedSupply, .-REW_redoItemObtainedSupply
	.align	1
	.p2align 2,,3
	.global	REW_doTrade
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_doTrade, %function
REW_doTrade:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	push	{lr}
	movs	r4, r0
	ldrb	r0, [r0, #8]
	lsls	r2, r0, #28
	movs	r5, r1
	sub	sp, sp, #40
	lsrs	r2, r2, #28
	cmp	r2, #9
	bhi	.L1116
	cmp	r0, #143
	bhi	.L1116
	movs	r3, #56
	ldrb	r2, [r4, #9]
	ands	r3, r2
	cmp	r3, #56
	beq	.L1116
	ldr	r2, [r4, #8]
	lsls	r2, r2, #15
	lsrs	r2, r2, #29
	cmp	r2, #5
	bhi	.L1116
	ldrb	r2, [r4, #10]
	lsls	r3, r2, #28
	lsrs	r3, r3, #29
	cmp	r3, #4
	bhi	.L1116
	movs	r3, #63
	bics	r2, r3
	cmp	r2, #192
	beq	.L1116
	movs	r3, #5
	ldr	r2, .L1141
	ldr	r1, [r2]
	mov	r8, r2
	movs	r2, #4
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r4, r2]
	ldr	r3, [r3, r1]
	ldr	r7, .L1141+4
	ldrsb	r0, [r3, r2]
	bl	.L12
	subs	r6, r0, #0
	beq	.L1116
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1116
	mov	r2, r8
	movs	r3, #7
	ldr	r1, [r2]
	movs	r2, #6
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r4, r2]
	ldr	r3, [r3, r1]
	ldrsb	r0, [r3, r2]
	bl	.L12
	subs	r7, r0, #0
	beq	.L1116
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1116
	movs	r3, #30
	add	r2, sp, #20
.L1118:
	ldrh	r1, [r6, r3]
	strh	r1, [r2]
	ldrh	r1, [r7, r3]
	adds	r3, r3, #2
	strh	r1, [r2, #10]
	adds	r2, r2, #2
	cmp	r3, #40
	bne	.L1118
	movs	r3, r5
	ldr	r2, [r4, #8]
	mov	r1, sp
	add	r0, sp, #20
	bl	REW_tradeReorderInventories
	mov	r2, sp
	movs	r3, #30
.L1119:
	ldrh	r1, [r2]
	strh	r1, [r6, r3]
	ldrh	r1, [r2, #10]
	strh	r1, [r7, r3]
	adds	r3, r3, #2
	adds	r2, r2, #2
	cmp	r3, #40
	bne	.L1119
.L1116:
	add	sp, sp, #40
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1142:
	.align	2
.L1141:
	.word	gBmMapUnit
	.word	GetUnit
	.size	REW_doTrade, .-REW_doTrade
	.align	1
	.p2align 2,,3
	.global	REW_conseqMoveItem
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqMoveItem, %function
REW_conseqMoveItem:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, fp
	mov	r7, r10
	mov	r6, r9
	mov	r5, r8
	push	{r5, r6, r7, lr}
	sub	sp, sp, #60
	movs	r5, r0
	ldr	r4, .L1218
	movs	r7, r1
	movs	r6, r2
	movs	r1, #0
	movs	r2, #10
	add	r0, sp, #16
	bl	.L260
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #28
	bl	.L260
	movs	r2, #16
	movs	r1, #0
	add	r0, sp, #40
	bl	.L260
	cmp	r5, #0
	beq	.L1143
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L1143
	cmp	r6, #1
	bne	.L1174
	cmp	r7, #0
	ble	.L1143
.L1174:
	cmp	r6, #0
	bne	.L1175
	movs	r3, #1
	cmp	r7, #3
	ble	.L1212
	lsls	r3, r3, #24
	beq	.L1175
.L1143:
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1175:
	movs	r0, #11
	ldr	r3, .L1218+4
	ldrsb	r0, [r5, r0]
	bl	.L7
	cmp	r5, r0
	bne	.L1143
	ldr	r3, .L1218+8
	movs	r0, r5
	bl	.L7
	movs	r3, #16
	str	r0, [sp, #12]
	ldrsb	r3, [r5, r3]
	str	r3, [sp, #4]
	lsls	r3, r3, #24
	lsrs	r3, r3, #24
	mov	r8, r3
	movs	r3, #17
	ldrsb	r3, [r5, r3]
	str	r3, [sp, #8]
	lsls	r3, r3, #24
	lsrs	r3, r3, #24
	mov	r9, r3
	ldr	r3, .L1218+12
	ldr	r3, [r3]
	mov	fp, r3
	adds	r4, r3, #4
	ldrh	r3, [r3, #2]
	mov	r0, fp
	mov	r10, r3
	movs	r2, #3
	str	r3, [sp]
	add	r0, r0, r10
	cmp	r3, #0
	bne	.LCB7122
	b	.L1213	@long jump
.LCB7122:
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L1151
.L1214:
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1151:
	adds	r3, r4, r3
	cmp	r0, r3
	bls	.L1210
	cmp	r3, #0
	beq	.L1210
	movs	r4, r3
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L1151
	b	.L1214
.L1212:
	movs	r3, #0
	lsls	r3, r3, #24
	bne	.L1143
	b	.L1175
.L1210:
	movs	r3, r6
	movs	r1, r4
	mov	r6, r9
	mov	r4, r8
	mov	r9, r3
	mov	r8, r5
	mov	r5, fp
	b	.L1167
.L1154:
	cmp	r3, #69
	bne	.L1156
	movs	r3, #4
	ldrsb	r3, [r1, r3]
	cmp	r3, r4
	beq	.L1215
.L1155:
	movs	r0, r5
	bl	REW_prevEntry
	subs	r1, r0, #0
	beq	.L1156
.L1167:
	ldrb	r3, [r1]
	cmp	r3, #76
	bne	.L1154
	movs	r3, #6
	ldrsb	r3, [r1, r3]
	cmp	r3, r4
	bne	.L1155
	movs	r3, #7
	ldrsb	r3, [r1, r3]
	cmp	r3, r6
	bne	.L1155
	ldrb	r4, [r1, #4]
	ldrb	r6, [r1, #5]
	b	.L1155
.L1215:
	movs	r3, #5
	ldrsb	r3, [r1, r3]
	cmp	r3, r6
	bne	.L1155
	movs	r3, r7
	mov	r5, r8
	mov	r6, r9
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r5, r3
	movs	r4, r1
	ldrh	r3, [r3, #6]
	cmp	r6, #1
	bne	.LCB7217
	b	.L1216	@long jump
.LCB7217:
	ldr	r0, [sp, #12]
	subs	r0, r0, #1
	lsls	r2, r0, #1
	add	r1, sp, #16
	strh	r3, [r1, r2]
	cmp	r0, #0
	bgt	.LCB7224
	b	.L1211	@long jump
.LCB7224:
	adds	r5, r5, #30
	movs	r2, r5
	movs	r3, #0
	add	r1, sp, #16
.L1166:
	cmp	r7, r3
	bge	.LCB7232
	b	.L1164	@long jump
.LCB7232:
	ldrh	r6, [r2, #2]
.L1165:
	adds	r3, r3, #1
	strh	r6, [r1]
	adds	r2, r2, #2
	adds	r1, r1, #2
	cmp	r0, r3
	bgt	.L1166
.L1163:
	movs	r3, #1
	movs	r0, r5
	ldrb	r2, [r4, #1]
	add	r1, sp, #28
	bl	REW_reorderInventory
	add	r1, sp, #16
	add	r0, sp, #28
	bl	REW_createReorderPositions
	strb	r0, [r4, #1]
	b	.L1143
.L1156:
	ldr	r3, .L1218+16
	mov	fp, r5
	mov	r6, r9
	cmp	r10, r3
	bne	.LCB7261
	b	.L1143	@long jump
.LCB7261:
	mov	r3, r10
	ldr	r2, .L1218+20
	adds	r3, r3, #6
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r3, r2
	bgt	.L1149
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1150:
	movs	r0, #6
	mov	r1, fp
	ldr	r4, [sp]
	add	r4, r4, fp
	strh	r0, [r4, #2]
	strh	r3, [r1, #2]
	ldr	r1, [sp, #4]
	strb	r1, [r4, #4]
	ldr	r1, [sp, #8]
	adds	r0, r0, #63
	strb	r0, [r4]
	strb	r1, [r4, #5]
	cmp	r6, #1
	beq	.L1217
	movs	r6, #24
	ldr	r0, [sp, #12]
	subs	r0, r0, #1
	lsls	r5, r7, #2
	subs	r0, r0, r7
	movs	r7, #7
	add	r1, sp, #16
	adds	r1, r1, r6
	str	r0, [r1, r5]
	ldr	r0, [sp, #44]
	ldr	r5, [sp, #40]
	subs	r6, r6, #21
	ands	r0, r6
	ands	r5, r7
	lsls	r0, r0, #3
	orrs	r0, r5
	ldr	r5, [sp, #48]
	ands	r5, r6
	lsls	r5, r5, #5
	orrs	r0, r5
	ldr	r5, [sp, #52]
	lsls	r5, r5, #7
	orrs	r0, r5
	strb	r0, [r4, #1]
.L1171:
	ldr	r0, .L1218+16
	cmp	r3, r0
	bne	.LCB7315
	b	.L1143	@long jump
.LCB7315:
	movs	r4, #3
	ands	r4, r3
	subs	r3, r3, r4
	adds	r3, r3, #4
	lsrs	r5, r3, #31
	asrs	r0, r2, #31
	cmp	r2, r3
	adcs	r0, r0, r5
	lsls	r3, r0, #24
	bne	.LCB7329
	b	.L1143	@long jump
.LCB7329:
	cmp	r4, #0
	bne	.LCB7334
	b	.L1143	@long jump
.LCB7334:
	mov	r1, r10
	mov	r3, fp
	adds	r1, r1, #10
	subs	r1, r1, r4
	strh	r1, [r3, #2]
	b	.L1143
.L1217:
	strb	r6, [r4, #1]
	cmp	r7, #1
	ble	.L1171
	movs	r0, #1
	movs	r5, #8
	orrs	r0, r5
	strb	r0, [r4, #1]
	cmp	r7, #2
	beq	.L1171
	movs	r5, #96
	lsls	r0, r0, #24
	lsrs	r0, r0, #24
	bics	r0, r5
	movs	r5, #32
	orrs	r0, r5
	strb	r0, [r4, #1]
	cmp	r7, #3
	beq	.L1171
	lsls	r5, r0, #24
	movs	r0, #128
	lsrs	r5, r5, #24
	rsbs	r0, r0, #0
	orrs	r0, r5
	strb	r0, [r4, #1]
	b	.L1171
.L1213:
	ldr	r2, .L1218+20
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r2, #5
	ble	.L1149
	movs	r1, #4
	adds	r3, r3, #10
	mov	r10, r1
	str	r1, [sp]
	b	.L1150
.L1164:
	ldrh	r6, [r2]
	b	.L1165
.L1149:
	movs	r3, #1
	mov	r2, fp
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L1143
.L1216:
	mov	r2, sp
	strh	r3, [r2, #16]
	ldr	r3, [sp, #12]
	cmp	r3, #1
	ble	.L1211
	adds	r5, r5, #30
	movs	r1, r5
	movs	r3, #1
	ldr	r6, [sp, #12]
	add	r2, sp, #16
.L1162:
	cmp	r7, r3
	blt	.L1160
	ldrh	r0, [r1]
.L1161:
	adds	r3, r3, #1
	strh	r0, [r2, #2]
	adds	r1, r1, #2
	adds	r2, r2, #2
	cmp	r6, r3
	bne	.L1162
	b	.L1163
.L1160:
	ldrh	r0, [r1, #2]
	b	.L1161
.L1211:
	adds	r5, r5, #30
	b	.L1163
.L1219:
	.align	2
.L1218:
	.word	memset
	.word	GetUnit
	.word	GetUnitItemCount
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_conseqMoveItem, .-REW_conseqMoveItem
	.align	1
	.p2align 2,,3
	.global	REW_conseqItemObtainedUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqItemObtainedUnit, %function
REW_conseqItemObtainedUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	push	{lr}
	movs	r6, r0
	sub	sp, sp, #8
	movs	r0, #0
	ldr	r3, .L1240
	movs	r5, r1
	movs	r4, r2
	bl	.L7
	cmp	r0, #0
	beq	.L1238
.L1220:
	add	sp, sp, #8
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1238:
	ldr	r3, .L1240+4
	bl	.L7
	rsbs	r1, r4, #0
	adcs	r4, r4, r1
	rsbs	r3, r6, #0
	adcs	r3, r3, r6
	orrs	r3, r4
	bne	.L1220
	cmp	r0, #0
	bne	.L1220
	ldr	r3, [r6]
	cmp	r3, #0
	beq	.L1220
	movs	r3, #19
	ldrsb	r3, [r6, r3]
	cmp	r3, #0
	beq	.L1220
	ldr	r3, .L1240+8
	ldr	r0, [r3]
	ldr	r3, .L1240+12
	ldrh	r4, [r0, #2]
	mov	r8, r3
	cmp	r4, r3
	beq	.L1220
	ldr	r2, .L1240+16
	lsls	r2, r2, #16
	lsrs	r3, r2, #16
	movs	r2, r4
	adds	r2, r2, #8
	cmp	r2, r3
	bgt	.L1239
	cmp	r4, #0
	beq	.L1225
	movs	r7, #8
	adds	r1, r0, r4
	lsls	r2, r2, #16
	strh	r7, [r1, #2]
	lsrs	r2, r2, #16
	adds	r7, r7, #62
	strh	r2, [r0, #2]
	strb	r7, [r1]
	ldrh	r6, [r6, #16]
	strh	r5, [r1, #6]
	strh	r6, [r1, #4]
	cmp	r2, r8
	beq	.L1220
	movs	r5, #3
	ands	r5, r2
	subs	r2, r2, r5
	adds	r2, r2, #4
	asrs	r1, r3, #31
	lsrs	r6, r2, #31
	cmp	r3, r2
	adcs	r1, r1, r6
	lsls	r3, r1, #24
	beq	.L1220
	cmp	r5, #0
	beq	.L1220
	adds	r4, r4, #12
	subs	r3, r4, r5
	strh	r3, [r0, #2]
	b	.L1220
.L1225:
	movs	r2, #8
	strh	r2, [r0, #6]
	adds	r2, r2, #4
	strh	r2, [r0, #2]
	adds	r2, r2, #58
	strb	r2, [r0, #4]
	ldrh	r2, [r6, #16]
	strh	r5, [r0, #10]
	strh	r2, [r0, #8]
	b	.L1220
.L1239:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L1220
.L1241:
	.align	2
.L1240:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_conseqItemObtainedUnit, .-REW_conseqItemObtainedUnit
	.align	1
	.p2align 2,,3
	.global	REW_conseqItemRemovedUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqItemRemovedUnit, %function
REW_conseqItemRemovedUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	movs	r5, r0
	push	{lr}
	movs	r0, #0
	ldr	r3, .L1259
	movs	r4, r1
	bl	.L7
	cmp	r0, #0
	beq	.L1257
.L1242:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1257:
	ldr	r3, .L1259+4
	bl	.L7
	cmp	r0, #0
	bne	.L1242
	cmp	r5, #0
	beq	.L1242
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L1242
	movs	r0, r5
	ldr	r3, .L1259+8
	bl	.L7
	cmp	r0, #0
	ble	.L1242
	ldr	r3, .L1259+12
	ldr	r6, [r3]
	ldr	r3, .L1259+16
	ldrh	r7, [r6, #2]
	mov	r8, r3
	cmp	r7, r3
	beq	.L1242
	ldr	r2, .L1259+20
	lsls	r2, r2, #16
	lsrs	r3, r2, #16
	movs	r2, r7
	adds	r2, r2, #8
	cmp	r2, r3
	bgt	.L1258
	cmp	r7, #0
	beq	.L1247
	movs	r1, #8
	adds	r0, r6, r7
	lsls	r2, r2, #16
	strh	r1, [r0, #2]
	lsrs	r2, r2, #16
	adds	r1, r1, #63
	strh	r2, [r6, #2]
	strb	r1, [r0]
	ldrh	r1, [r5, #16]
	adds	r4, r4, #12
	strh	r1, [r0, #4]
	lsls	r4, r4, #1
	adds	r4, r5, r4
	ldrh	r4, [r4, #6]
	strh	r4, [r0, #6]
	cmp	r2, r8
	beq	.L1242
	movs	r0, #3
	ands	r0, r2
	subs	r2, r2, r0
	adds	r2, r2, #4
	asrs	r1, r3, #31
	lsrs	r4, r2, #31
	cmp	r3, r2
	adcs	r1, r1, r4
	lsls	r3, r1, #24
	beq	.L1242
	cmp	r0, #0
	beq	.L1242
	adds	r7, r7, #12
	subs	r3, r7, r0
	strh	r3, [r6, #2]
	b	.L1242
.L1247:
	movs	r2, #8
	strh	r2, [r6, #6]
	adds	r2, r2, #4
	strh	r2, [r6, #2]
	adds	r2, r2, #59
	strb	r2, [r6, #4]
	ldrh	r2, [r5, #16]
	adds	r4, r4, #12
	strh	r2, [r6, #8]
	lsls	r1, r4, #1
	adds	r1, r5, r1
	ldrh	r2, [r1, #6]
	strh	r2, [r6, #10]
	b	.L1242
.L1258:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r6, #2]
	b	.L1242
.L1260:
	.align	2
.L1259:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	GetUnitItemCount
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_conseqItemRemovedUnit, .-REW_conseqItemRemovedUnit
	.align	1
	.p2align 2,,3
	.global	REW_conseqItemObtainedSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqItemObtainedSupply, %function
REW_conseqItemObtainedSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	subs	r4, r0, #0
	blt	.L1261
	movs	r0, #0
	ldr	r3, .L1276
	bl	.L7
	cmp	r0, #0
	beq	.L1274
.L1261:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1274:
	ldr	r3, .L1276+4
	bl	.L7
	cmp	r0, #0
	bne	.L1261
	ldr	r0, .L1276+8
	ldr	r3, .L1276+12
	bl	.L7
	cmp	r0, #0
	bne	.L1261
	ldr	r3, .L1276+16
	ldr	r0, [r3]
	ldr	r2, .L1276+20
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	beq	.L1261
	ldr	r2, .L1276+24
	adds	r1, r3, #6
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r1, r2
	bgt	.L1275
	cmp	r3, #0
	beq	.L1267
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L1266:
	movs	r5, #6
	adds	r3, r0, r3
	strh	r5, [r3, #2]
	strh	r1, [r0, #2]
	movs	r1, #72
	strh	r4, [r3, #4]
	strb	r1, [r3]
	ldr	r1, .L1276+20
	ldrh	r3, [r0, #2]
	cmp	r3, r1
	beq	.L1261
	movs	r4, #3
	ands	r4, r3
	subs	r5, r3, r4
	adds	r5, r5, #4
	asrs	r1, r2, #31
	lsrs	r6, r5, #31
	cmp	r2, r5
	adcs	r1, r1, r6
	lsls	r2, r1, #24
	beq	.L1261
	cmp	r4, #0
	beq	.L1261
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r0, #2]
	b	.L1261
.L1267:
	movs	r1, #10
	movs	r3, #4
	b	.L1266
.L1275:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L1261
.L1277:
	.align	2
.L1276:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	ProcScr_BmSupplyScreen
	.word	Proc_Find
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_conseqItemObtainedSupply, .-REW_conseqItemObtainedSupply
	.align	1
	.p2align 2,,3
	.global	REW_conseqItemRemovedSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqItemRemovedSupply, %function
REW_conseqItemRemovedSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	subs	r4, r0, #0
	blt	.L1278
	movs	r0, #0
	ldr	r3, .L1293
	bl	.L7
	cmp	r0, #0
	beq	.L1291
.L1278:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1291:
	ldr	r3, .L1293+4
	bl	.L7
	cmp	r0, #0
	bne	.L1278
	ldr	r0, .L1293+8
	ldr	r3, .L1293+12
	bl	.L7
	cmp	r0, #0
	bne	.L1278
	ldr	r3, .L1293+16
	ldr	r0, [r3]
	ldr	r2, .L1293+20
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	beq	.L1278
	ldr	r2, .L1293+24
	adds	r1, r3, #6
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r1, r2
	bgt	.L1292
	cmp	r3, #0
	beq	.L1284
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L1283:
	movs	r5, #6
	adds	r3, r0, r3
	strh	r5, [r3, #2]
	strh	r1, [r0, #2]
	movs	r1, #73
	strh	r4, [r3, #4]
	strb	r1, [r3]
	ldr	r1, .L1293+20
	ldrh	r3, [r0, #2]
	cmp	r3, r1
	beq	.L1278
	movs	r4, #3
	ands	r4, r3
	subs	r5, r3, r4
	adds	r5, r5, #4
	asrs	r1, r2, #31
	lsrs	r6, r5, #31
	cmp	r2, r5
	adcs	r1, r1, r6
	lsls	r2, r1, #24
	beq	.L1278
	cmp	r4, #0
	beq	.L1278
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r0, #2]
	b	.L1278
.L1284:
	movs	r1, #10
	movs	r3, #4
	b	.L1283
.L1292:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L1278
.L1294:
	.align	2
.L1293:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	ProcScr_BmSupplyScreen
	.word	Proc_Find
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_conseqItemRemovedSupply, .-REW_conseqItemRemovedSupply
	.align	1
	.p2align 2,,3
	.global	REW_conseqSupplyWriteInventorySnapshot
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqSupplyWriteInventorySnapshot, %function
REW_conseqSupplyWriteInventorySnapshot:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	adds	r0, r0, #30
.L1296:
	ldrh	r2, [r0, r3]
	strh	r2, [r1, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1296
	@ sp needed
	bx	lr
	.size	REW_conseqSupplyWriteInventorySnapshot, .-REW_conseqSupplyWriteInventorySnapshot
	.align	1
	.p2align 2,,3
	.global	REW_conseqSupplyTrackInventoryChanges
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqSupplyTrackInventoryChanges, %function
REW_conseqSupplyTrackInventoryChanges:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	lr, r9
	mov	r7, r8
	movs	r5, r0
	push	{r7, lr}
	movs	r0, #0
	ldr	r3, .L1333
	movs	r4, r1
	bl	.L7
	cmp	r0, #0
	beq	.L1328
.L1298:
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1328:
	ldr	r3, .L1333+4
	bl	.L7
	cmp	r0, #0
	bne	.L1298
	movs	r1, r5
	movs	r3, #0
	adds	r1, r1, #30
.L1303:
	ldrh	r0, [r1, r3]
	ldrh	r2, [r4, r3]
	cmp	r0, r2
	bne	.L1302
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1303
	b	.L1298
.L1302:
	ldr	r3, .L1333+8
	ldr	r6, [r3]
	ldrh	r3, [r6, #2]
	mov	r9, r3
	cmp	r3, #0
	beq	.L1329
	mov	r3, r9
	adds	r2, r6, r3
	movs	r3, #3
	mov	ip, r3
	mov	r0, ip
	ldrh	r3, [r6, #6]
	ands	r0, r3
	mov	r8, r0
	mov	r0, ip
	adds	r7, r6, #4
	tst	r0, r3
	beq	.L1304
.L1330:
	mov	r0, r8
	adds	r3, r3, #4
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1304:
	adds	r3, r7, r3
	cmp	r3, r2
	bcs	.L1305
.L1331:
	cmp	r3, #0
	beq	.L1305
	movs	r7, r3
	mov	r0, ip
	ldrh	r3, [r7, #2]
	ands	r0, r3
	mov	r8, r0
	mov	r0, ip
	tst	r0, r3
	bne	.L1330
	adds	r3, r7, r3
	cmp	r3, r2
	bcc	.L1331
.L1305:
	ldrb	r3, [r7]
	cmp	r3, #74
	beq	.L1332
	ldr	r3, .L1333+12
	cmp	r9, r3
	beq	.L1298
	mov	r0, r9
	ldr	r3, .L1333+16
	adds	r0, r0, #26
	mov	ip, r3
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r3, r0
	blt	.L1308
	lsls	r5, r0, #16
	lsrs	r5, r5, #16
	b	.L1309
.L1329:
	ldr	r3, .L1333+16
	mov	ip, r3
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r3, #25
	ble	.L1308
	movs	r3, #4
	movs	r5, #30
	mov	r9, r3
	adds	r2, r6, #4
.L1309:
	movs	r3, #26
	strh	r3, [r2, #2]
	adds	r3, r3, #48
	strh	r5, [r6, #2]
	strb	r3, [r2]
	ldr	r3, .L1333+20
	ldr	r3, [r3]
	ldrh	r3, [r3, #16]
	adds	r0, r2, #6
	strh	r3, [r2, #4]
	mov	r8, r0
	movs	r3, #0
	adds	r2, r2, #16
.L1311:
	mov	r0, r8
	ldrh	r7, [r4, r3]
	strh	r7, [r0, r3]
	ldrh	r7, [r1, r3]
	strh	r7, [r2, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1311
	ldr	r3, .L1333+12
	cmp	r5, r3
	bne	.LCB8126
	b	.L1298	@long jump
.LCB8126:
	movs	r1, #3
	mov	r3, ip
	movs	r4, #0
	ands	r1, r5
	subs	r5, r5, r1
	adds	r5, r5, #4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	lsrs	r2, r5, #31
	cmp	r3, r5
	adcs	r2, r2, r4
	lsls	r3, r2, #24
	bne	.LCB8143
	b	.L1298	@long jump
.LCB8143:
	cmp	r1, #0
	bne	.LCB8148
	b	.L1298	@long jump
.LCB8148:
	mov	r0, r9
	adds	r0, r0, #30
	subs	r0, r0, r1
	strh	r0, [r6, #2]
	b	.L1298
.L1308:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r6, #2]
	b	.L1298
.L1332:
	ldrh	r3, [r5, #30]
	strh	r3, [r7, #16]
	ldrh	r3, [r5, #32]
	strh	r3, [r7, #18]
	ldrh	r3, [r5, #34]
	strh	r3, [r7, #20]
	ldrh	r3, [r5, #36]
	strh	r3, [r7, #22]
	ldrh	r3, [r5, #38]
	strh	r3, [r7, #24]
	b	.L1298
.L1334:
	.align	2
.L1333:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	gActiveUnit
	.size	REW_conseqSupplyTrackInventoryChanges, .-REW_conseqSupplyTrackInventoryChanges
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC244:
	.ascii	"Hello Magvel!\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_conseqTradeWriteSnapshot
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqTradeWriteSnapshot, %function
REW_conseqTradeWriteSnapshot:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #9
	push	{r4, r5, r6, lr}
	sub	sp, sp, #8
	str	r3, [sp]
	movs	r3, #192
	movs	r6, r0
	lsls	r3, r3, #6
	movs	r5, r1
	movs	r4, r2
	movs	r1, #0
	movs	r2, #72
	ldr	r0, .L1340
	bl	DBG_displayDebugTextOBJ
	movs	r3, #0
	adds	r6, r6, #30
.L1336:
	ldrh	r2, [r6, r3]
	strh	r2, [r4, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1336
	movs	r3, #0
	adds	r5, r5, #30
	adds	r4, r4, #10
.L1337:
	ldrh	r2, [r5, r3]
	strh	r2, [r4, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1337
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1341:
	.align	2
.L1340:
	.word	.LC244
	.size	REW_conseqTradeWriteSnapshot, .-REW_conseqTradeWriteSnapshot
	.align	1
	.p2align 2,,3
	.global	REW_conseqTradeTrackChanges
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqTradeTrackChanges, %function
REW_conseqTradeTrackChanges:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r9
	mov	r6, r8
	mov	lr, r10
	push	{r6, r7, lr}
	movs	r6, r2
	movs	r7, r2
	movs	r5, r0
	movs	r3, #30
	movs	r0, r2
	sub	sp, sp, #24
	subs	r6, r6, #30
	subs	r7, r7, #20
.L1344:
	ldrh	r4, [r5, r3]
	ldrh	r2, [r6, r3]
	cmp	r4, r2
	bne	.L1343
	ldrh	r4, [r1, r3]
	ldrh	r2, [r7, r3]
	cmp	r4, r2
	bne	.L1343
	adds	r3, r3, #2
	cmp	r3, #40
	bne	.L1344
.L1342:
	add	sp, sp, #24
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1343:
	movs	r3, #30
	add	r4, sp, #4
.L1346:
	ldrh	r2, [r5, r3]
	strh	r2, [r4]
	ldrh	r2, [r1, r3]
	adds	r3, r3, #2
	strh	r2, [r4, #10]
	adds	r4, r4, #2
	cmp	r3, #40
	bne	.L1346
	ldr	r3, .L1359
	ldr	r3, [r3]
	mov	r8, r3
	ldrh	r7, [r3, #2]
	ldr	r3, .L1359+4
	mov	r9, r3
	cmp	r7, r3
	beq	.L1342
	movs	r6, r7
	ldr	r4, .L1359+8
	adds	r6, r6, #12
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	cmp	r6, r4
	bgt	.L1358
	cmp	r7, #0
	beq	.L1349
	mov	r10, r7
	add	r10, r10, r8
	mov	r2, r10
	movs	r3, #12
	strh	r3, [r2, #2]
	mov	r3, r8
	lsls	r6, r6, #16
	lsrs	r6, r6, #16
	strh	r6, [r3, #2]
	movs	r3, #75
	strb	r3, [r2]
	ldrb	r2, [r5, #17]
	ldrb	r3, [r5, #16]
	lsls	r2, r2, #8
	ldrb	r5, [r1, #16]
	orrs	r3, r2
	ldrb	r2, [r1, #17]
	lsls	r5, r5, #16
	lsls	r2, r2, #24
	orrs	r3, r5
	orrs	r3, r2
	mov	r2, r10
	add	r1, sp, #4
	str	r3, [r2, #4]
	bl	REW_createTradePositions
	mov	r3, r10
	str	r0, [r3, #8]
	cmp	r6, r9
	beq	.L1342
	movs	r2, #3
	ands	r2, r6
	subs	r6, r6, r2
	adds	r6, r6, #4
	asrs	r3, r4, #31
	lsrs	r1, r6, #31
	cmp	r4, r6
	adcs	r3, r3, r1
	lsls	r3, r3, #24
	beq	.L1342
	cmp	r2, #0
	beq	.L1342
	mov	r3, r8
	adds	r7, r7, #16
	subs	r7, r7, r2
	strh	r7, [r3, #2]
	b	.L1342
.L1349:
	mov	r3, r8
	adds	r4, r3, #4
	movs	r3, #12
	mov	r2, r8
	strh	r3, [r4, #2]
	adds	r3, r3, #4
	strh	r3, [r2, #2]
	adds	r3, r3, #59
	strb	r3, [r2, #4]
	ldrb	r2, [r5, #17]
	ldrb	r3, [r5, #16]
	lsls	r2, r2, #8
	ldrb	r5, [r1, #16]
	orrs	r3, r2
	ldrb	r2, [r1, #17]
	lsls	r5, r5, #16
	lsls	r2, r2, #24
	orrs	r3, r5
	orrs	r3, r2
	str	r3, [r4, #4]
	add	r1, sp, #4
	bl	REW_createTradePositions
	str	r0, [r4, #8]
	b	.L1342
.L1358:
	movs	r3, #1
	mov	r2, r8
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L1342
.L1360:
	.align	2
.L1359:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_conseqTradeTrackChanges, .-REW_conseqTradeTrackChanges
	.align	1
	.p2align 2,,3
	.global	REW_removeItemFromSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_removeItemFromSupply, %function
REW_removeItemFromSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L1367
	movs	r5, r0
	bl	.L7
	movs	r1, r0
	lsls	r2, r5, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1364
.L1362:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1366
.L1364:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1362
	movs	r0, r5
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	movs	r0, #0
	strh	r3, [r4]
.L1361:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
.L1366:
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L1361
.L1368:
	.align	2
.L1367:
	.word	GetConvoyItemArray
	.size	REW_removeItemFromSupply, .-REW_removeItemFromSupply
	.align	1
	.p2align 2,,3
	.global	REW_refactorSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_refactorSupply, %function
REW_refactorSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L1379
	bl	.L7
	movs	r4, r0
	movs	r3, r0
	movs	r1, #0
	adds	r4, r4, #200
.L1371:
	ldrh	r2, [r3]
	cmp	r2, #0
	beq	.L1370
	lsls	r5, r1, #1
	strh	r2, [r5, r0]
	adds	r1, r1, #1
.L1370:
	adds	r3, r3, #2
	cmp	r3, r4
	bne	.L1371
	cmp	r1, #99
	bgt	.L1369
	movs	r3, #0
	lsls	r1, r1, #1
	adds	r0, r0, r1
.L1373:
	strh	r3, [r0]
	adds	r0, r0, #2
	cmp	r0, r4
	bne	.L1373
.L1369:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1380:
	.align	2
.L1379:
	.word	GetConvoyItemArray
	.size	REW_refactorSupply, .-REW_refactorSupply
	.align	1
	.p2align 2,,3
	.global	REW_undoItemObtainedSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoItemObtainedSupply, %function
REW_undoItemObtainedSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrh	r4, [r0, #4]
	ldr	r3, .L1391
	movs	r0, r4
	bl	.L7
	adds	r0, r0, #1
	beq	.L1381
	ldr	r3, .L1391+4
	bl	.L7
	movs	r5, #128
	movs	r1, r0
	lsls	r5, r5, #24
	orrs	r5, r4
	lsls	r2, r5, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1385
.L1383:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1384
.L1385:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1383
	movs	r0, r5
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
.L1384:
	bl	REW_refactorSupply
.L1381:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1392:
	.align	2
.L1391:
	.word	GetConvoyItemSlot
	.word	GetConvoyItemArray
	.size	REW_undoItemObtainedSupply, .-REW_undoItemObtainedSupply
	.align	1
	.p2align 2,,3
	.global	REW_undoUnitSupplyExchange
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoUnitSupplyExchange, %function
REW_undoUnitSupplyExchange:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, fp
	mov	r7, r10
	mov	r5, r8
	mov	r6, r9
	push	{r5, r6, r7, lr}
	sub	sp, sp, #44
	movs	r7, r0
	movs	r2, #10
	movs	r1, #0
	ldr	r5, .L1436
	add	r0, sp, #16
	bl	.L11
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #28
	bl	.L11
	movs	r3, #5
	ldr	r2, .L1436+4
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r7, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r7, r2]
	ldr	r3, [r3, r1]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1436+8
	bl	.L7
	subs	r2, r0, #0
	beq	.L1393
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1393
	movs	r1, #16
	add	r6, sp, #16
	mov	r8, r1
	add	r5, sp, #28
	movs	r4, r5
	movs	r1, r6
	adds	r3, r7, #6
	adds	r2, r2, #30
	add	r8, r8, r7
.L1396:
	ldrh	r0, [r3]
	ldrh	r7, [r3, #10]
	adds	r3, r3, #2
	strh	r0, [r1]
	strh	r7, [r4]
	strh	r0, [r2]
	adds	r1, r1, #2
	adds	r4, r4, #2
	adds	r2, r2, #2
	cmp	r3, r8
	bne	.L1396
	movs	r2, #10
	mov	ip, r2
	add	r3, sp, #28
	add	r3, r3, ip
	mov	r9, r3
	add	r3, sp, #28
.L1400:
	ldrh	r0, [r3]
	cmp	r0, #0
	bne	.L1431
.L1397:
	adds	r3, r3, #2
	cmp	r3, r9
	bne	.L1400
	movs	r2, #10
	mov	ip, r2
	add	r3, sp, #16
	add	r3, r3, ip
	mov	r8, r3
	movs	r3, #0
	mov	r10, r3
	movs	r3, #128
	lsls	r3, r3, #24
	mov	fp, r3
	ldr	r3, .L1436+12
	str	r3, [sp, #4]
.L1405:
	ldrh	r7, [r6]
	cmp	r7, #0
	bne	.L1432
.L1403:
	adds	r6, r6, #2
	cmp	r6, r8
	bne	.L1405
	mov	r3, r10
	cmp	r3, #0
	bne	.L1433
.L1406:
	movs	r3, #0
	movs	r6, #128
	str	r3, [sp, #12]
	ldr	r1, .L1436+16
	ldr	r2, .L1436+20
	ldr	r3, .L1436+24
	add	r0, sp, #12
	bl	.L7
	ldr	r3, .L1436+28
	bl	.L7
	ldr	r4, .L1436+32
	lsls	r6, r6, #24
.L1408:
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L1434
.L1407:
	adds	r5, r5, #2
	cmp	r5, r9
	bne	.L1408
.L1393:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1432:
	mov	r3, fp
	orrs	r7, r3
	ldr	r3, [sp, #4]
	bl	.L7
	movs	r1, r0
	lsls	r2, r7, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1404
.L1402:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1403
.L1404:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1402
	movs	r0, r7
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
	adds	r3, r3, #1
	mov	r10, r3
	b	.L1403
.L1434:
	orrs	r0, r6
	bl	.L260
	b	.L1407
.L1431:
	add	r1, sp, #16
	ldrh	r4, [r1]
	movs	r2, #0
	cmp	r4, r0
	beq	.L1435
.L1398:
	adds	r2, r2, #1
	adds	r1, r1, #2
	cmp	r2, #5
	beq	.L1397
	ldrh	r4, [r1]
	cmp	r4, r0
	bne	.L1398
.L1435:
	movs	r4, #8
	movs	r1, #0
	add	r0, sp, #8
	lsls	r2, r2, #1
	adds	r0, r0, r4
	strh	r1, [r3]
	strh	r1, [r0, r2]
	b	.L1397
.L1433:
	bl	REW_refactorSupply
	b	.L1406
.L1437:
	.align	2
.L1436:
	.word	memset
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetConvoyItemArray
	.word	gGenericBuffer
	.word	83886130
	.word	CpuSet
	.word	ShrinkConvoyItemList
	.word	AddItemToConvoy
	.size	REW_undoUnitSupplyExchange, .-REW_undoUnitSupplyExchange
	.align	1
	.p2align 2,,3
	.global	REW_redoUnitSupplyExchange
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoUnitSupplyExchange, %function
REW_redoUnitSupplyExchange:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, fp
	mov	r7, r10
	mov	r5, r8
	mov	r6, r9
	push	{r5, r6, r7, lr}
	sub	sp, sp, #36
	movs	r7, r0
	movs	r2, #10
	movs	r1, #0
	ldr	r5, .L1481
	add	r0, sp, #8
	bl	.L11
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #20
	bl	.L11
	movs	r3, #5
	ldr	r2, .L1481+4
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r7, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r7, r2]
	ldr	r3, [r3, r1]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1481+8
	bl	.L7
	subs	r2, r0, #0
	beq	.L1438
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1438
	add	r5, sp, #8
	add	r6, sp, #20
	movs	r4, r6
	movs	r1, r5
	adds	r3, r7, #6
	adds	r2, r2, #30
	adds	r7, r7, #16
.L1441:
	ldrh	r0, [r3]
	strh	r0, [r1]
	ldrh	r0, [r3, #10]
	adds	r3, r3, #2
	strh	r0, [r4]
	strh	r0, [r2]
	adds	r1, r1, #2
	adds	r4, r4, #2
	adds	r2, r2, #2
	cmp	r3, r7
	bne	.L1441
	movs	r2, #10
	mov	ip, r2
	add	r3, sp, #20
	add	r3, r3, ip
	mov	r8, r3
	add	r3, sp, #20
.L1445:
	ldrh	r0, [r3]
	cmp	r0, #0
	bne	.L1476
.L1442:
	adds	r3, r3, #2
	cmp	r3, r8
	bne	.L1445
	movs	r3, #0
	mov	r9, r3
	movs	r3, #128
	lsls	r3, r3, #24
	mov	fp, r3
	ldr	r3, .L1481+12
	mov	r10, r3
.L1450:
	ldrh	r7, [r6]
	cmp	r7, #0
	bne	.L1477
.L1448:
	adds	r6, r6, #2
	cmp	r6, r8
	bne	.L1450
	mov	r3, r9
	cmp	r3, #0
	bne	.L1478
.L1451:
	movs	r3, #0
	movs	r7, #128
	str	r3, [sp, #4]
	ldr	r1, .L1481+16
	ldr	r2, .L1481+20
	ldr	r3, .L1481+24
	add	r0, sp, #4
	bl	.L7
	ldr	r3, .L1481+28
	bl	.L7
	add	r4, sp, #8
	ldr	r6, .L1481+32
	adds	r4, r4, #10
	lsls	r7, r7, #24
.L1453:
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L1479
.L1452:
	adds	r5, r5, #2
	cmp	r4, r5
	bne	.L1453
.L1438:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1477:
	mov	r3, fp
	orrs	r7, r3
	bl	.L13
	movs	r1, r0
	lsls	r2, r7, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1449
.L1447:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1448
.L1449:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1447
	movs	r0, r7
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
	adds	r3, r3, #1
	mov	r9, r3
	b	.L1448
.L1479:
	orrs	r0, r7
	bl	.L16
	b	.L1452
.L1476:
	add	r1, sp, #8
	ldrh	r4, [r1]
	movs	r2, #0
	cmp	r4, r0
	beq	.L1480
.L1443:
	adds	r2, r2, #1
	adds	r1, r1, #2
	cmp	r2, #5
	beq	.L1442
	ldrh	r4, [r1]
	cmp	r4, r0
	bne	.L1443
.L1480:
	mov	r0, sp
	movs	r4, #8
	movs	r1, #0
	lsls	r2, r2, #1
	adds	r0, r0, r4
	strh	r1, [r3]
	strh	r1, [r0, r2]
	b	.L1442
.L1478:
	bl	REW_refactorSupply
	b	.L1451
.L1482:
	.align	2
.L1481:
	.word	memset
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetConvoyItemArray
	.word	gGenericBuffer
	.word	83886130
	.word	CpuSet
	.word	ShrinkConvoyItemList
	.word	AddItemToConvoy
	.size	REW_redoUnitSupplyExchange, .-REW_redoUnitSupplyExchange
	.align	1
	.p2align 2,,3
	.global	REW_redoItemRemovedSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoItemRemovedSupply, %function
REW_redoItemRemovedSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrh	r4, [r0, #4]
	ldr	r3, .L1493
	movs	r0, r4
	bl	.L7
	adds	r0, r0, #1
	beq	.L1483
	ldr	r3, .L1493+4
	bl	.L7
	movs	r5, #128
	movs	r1, r0
	lsls	r5, r5, #24
	orrs	r5, r4
	lsls	r2, r5, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1487
.L1485:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1486
.L1487:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1485
	movs	r0, r5
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
.L1486:
	bl	REW_refactorSupply
.L1483:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1494:
	.align	2
.L1493:
	.word	GetConvoyItemSlot
	.word	GetConvoyItemArray
	.size	REW_redoItemRemovedSupply, .-REW_redoItemRemovedSupply
	.align	1
	.p2align 2,,3
	.global	REW_findCurSequence
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_findCurSequence, %function
REW_findCurSequence:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L1496
	push	{r4, lr}
	ldrh	r4, [r3, #12]
	@ sp needed
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1496+4
	lsls	r0, r0, #16
	ldr	r3, .L1496+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r0, [r0]
	adds	r0, r4, r0
	pop	{r4}
	pop	{r1}
	bx	r1
.L1497:
	.align	2
.L1496:
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_SEQ
	.word	MS_FindSuspendSaveChunk
	.size	REW_findCurSequence, .-REW_findCurSequence
	.align	1
	.p2align 2,,3
	.global	REW_clearCurSequence
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_clearCurSequence, %function
REW_clearCurSequence:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L1499
	push	{r4, r5, r6, lr}
	ldr	r5, [r3]
	@ sp needed
	movs	r3, #0
	strh	r3, [r5]
	strh	r3, [r5, #2]
	ldr	r3, .L1499+4
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1499+8
	lsls	r0, r0, #16
	ldr	r3, .L1499+12
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	ldr	r3, .L1499+16
	adds	r1, r4, r1
	bl	.L7
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1500:
	.align	2
.L1499:
	.word	REW_curSequence
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_SEQ
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.size	REW_clearCurSequence, .-REW_clearCurSequence
	.align	1
	.p2align 2,,3
	.global	REW_findRewindBuf
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_findRewindBuf, %function
REW_findRewindBuf:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L1502
	push	{r4, lr}
	ldrh	r4, [r3, #12]
	@ sp needed
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1502+4
	lsls	r0, r0, #16
	ldr	r3, .L1502+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r0, [r0]
	adds	r0, r4, r0
	pop	{r4}
	pop	{r1}
	bx	r1
.L1503:
	.align	2
.L1502:
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_BUF
	.word	MS_FindSuspendSaveChunk
	.size	REW_findRewindBuf, .-REW_findRewindBuf
	.align	1
	.p2align 2,,3
	.global	REW_clearRewindBuf
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_clearRewindBuf, %function
REW_clearRewindBuf:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #0
	movs	r3, #0
	push	{r4, lr}
	sub	sp, sp, #8
	str	r2, [sp]
	str	r3, [sp, #4]
	ldr	r3, .L1505
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1505+4
	lsls	r0, r0, #16
	ldr	r3, .L1505+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #8
	mov	r0, sp
	ldr	r3, .L1505+12
	adds	r1, r4, r1
	bl	.L7
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1506:
	.align	2
.L1505:
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_BUF
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.size	REW_clearRewindBuf, .-REW_clearRewindBuf
	.align	1
	.p2align 2,,3
	.global	REW_cpPhaseChangeSave
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_cpPhaseChangeSave, %function
REW_cpPhaseChangeSave:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L1509
	movs	r4, r0
	ldrb	r0, [r3, #15]
	ldr	r3, .L1509+4
	bl	.L7
	cmp	r0, #0
	ble	.L1508
	movs	r2, #2
	ldr	r3, .L1509+8
	movs	r0, #3
	strb	r2, [r3, #22]
	ldr	r3, .L1509+12
	bl	.L7
.L1508:
	@ sp needed
	movs	r0, r4
	ldr	r3, .L1509+16
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L1510:
	.align	2
.L1509:
	.word	gPlaySt
	.word	GetPhaseAbleUnitCount
	.word	gActionData
	.word	WriteSuspendSave
	.word	AiPhaseInit
	.size	REW_cpPhaseChangeSave, .-REW_cpPhaseChangeSave
	.align	1
	.p2align 2,,3
	.global	REW_loadActiveUnitMoveOrigin
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_loadActiveUnitMoveOrigin, %function
REW_loadActiveUnitMoveOrigin:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L1512
	sub	sp, sp, #8
	add	r4, sp, #4
	movs	r2, r1
	ldr	r3, [r3]
	movs	r1, r4
	bl	.L7
	movs	r2, #0
	ldr	r3, .L1512+4
	ldrsb	r2, [r4, r2]
	strh	r2, [r3]
	movs	r2, #1
	ldrsb	r2, [r4, r2]
	strh	r2, [r3, #2]
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1513:
	.align	2
.L1512:
	.word	ReadSramFast
	.word	gActiveUnitMoveOrigin
	.size	REW_loadActiveUnitMoveOrigin, .-REW_loadActiveUnitMoveOrigin
	.align	1
	.p2align 2,,3
	.global	REW_saveActiveUnitMoveOrigin
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_saveActiveUnitMoveOrigin, %function
REW_saveActiveUnitMoveOrigin:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, r0
	push	{r4, lr}
	movs	r2, r1
	ldr	r1, .L1515
	sub	sp, sp, #8
	ldrh	r4, [r1]
	add	r0, sp, #4
	strb	r4, [r0]
	ldrh	r1, [r1, #2]
	strb	r1, [r0, #1]
	movs	r1, r3
	ldr	r3, .L1515+4
	bl	.L7
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1516:
	.align	2
.L1515:
	.word	gActiveUnitMoveOrigin
	.word	WriteAndVerifySramFast
	.size	REW_saveActiveUnitMoveOrigin, .-REW_saveActiveUnitMoveOrigin
	.align	1
	.p2align 2,,3
	.global	REW_loadCurSequence
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_loadCurSequence, %function
REW_loadCurSequence:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L1518
	push	{r4, lr}
	movs	r2, r1
	@ sp needed
	ldr	r1, [r3]
	ldr	r3, .L1518+4
	ldr	r3, [r3]
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L1519:
	.align	2
.L1518:
	.word	REW_curSequence
	.word	ReadSramFast
	.size	REW_loadCurSequence, .-REW_loadCurSequence
	.align	1
	.p2align 2,,3
	.global	REW_saveCurSequence
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_saveCurSequence, %function
REW_saveCurSequence:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #8
	push	{r4, lr}
	ldr	r3, .L1522
	ldrb	r3, [r3, #22]
	bics	r3, r2
	cmp	r3, #1
	bne	.L1520
	ldr	r3, .L1522+4
	ldr	r3, [r3]
	movs	r2, r1
	movs	r1, r0
	movs	r0, r3
	ldr	r3, .L1522+8
	bl	.L7
.L1520:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1523:
	.align	2
.L1522:
	.word	gActionData
	.word	REW_curSequence
	.word	WriteAndVerifySramFast
	.size	REW_saveCurSequence, .-REW_saveCurSequence
	.align	1
	.p2align 2,,3
	.global	REW_loadRewind
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_loadRewind, %function
REW_loadRewind:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L1525
	push	{r4, lr}
	movs	r2, r1
	@ sp needed
	ldr	r1, [r3]
	ldr	r3, .L1525+4
	ldr	r3, [r3]
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L1526:
	.align	2
.L1525:
	.word	REW_rewindBuffer
	.word	ReadSramFast
	.size	REW_loadRewind, .-REW_loadRewind
	.align	1
	.p2align 2,,3
	.global	REW_saveRewind
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_saveRewind, %function
REW_saveRewind:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r9
	mov	r6, r8
	mov	lr, r10
	push	{r6, r7, lr}
	ldr	r7, .L1551
	ldr	r3, [r7]
	movs	r6, r0
	ldrh	r4, [r3]
	ldr	r0, .L1551+4
	movs	r2, r1
	cmp	r4, r0
	bne	.LCB9441
	b	.L1548	@long jump
.LCB9441:
	ldrh	r3, [r3, #2]
	cmp	r3, #0
	beq	.L1527
	movs	r5, #8
	ldr	r3, .L1551+8
	ldrb	r3, [r3, #22]
	bics	r3, r5
	cmp	r3, #1
	beq	.L1527
	ldr	r3, .L1551+12
	mov	r8, r3
	ldr	r1, [r3]
	ldr	r3, .L1551+16
	movs	r0, r6
	ldr	r3, [r3]
	bl	.L7
	mov	r3, r8
	ldr	r0, [r3]
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.L1549
.L1530:
	movs	r3, r0
	ldr	r2, [r7]
	ldr	r1, .L1551+20
	mov	r9, r2
	ldrh	r2, [r2, #2]
	ldr	r5, [r0, #4]
	mov	ip, r2
	lsls	r1, r1, #16
	adds	r2, r2, r4
	mov	r10, r5
	adds	r3, r3, #8
	movs	r5, #0
	lsrs	r1, r1, #16
	cmp	r1, r2
	bcs	.L1532
.L1531:
	ldrh	r2, [r3, #2]
	subs	r4, r4, r2
	adds	r5, r5, r2
	cmp	r10, r3
	beq	.L1550
	adds	r3, r3, r2
	mov	r2, ip
	adds	r2, r4, r2
	cmp	r2, r1
	bls	.L1532
	cmp	r3, #0
	bne	.L1531
	strh	r3, [r3]
	.inst	0xdeff
.L1532:
	movs	r1, #0
	strh	r1, [r3]
	adds	r3, r0, r4
	mov	ip, r3
	mov	r3, r10
	cmp	r3, #0
	beq	.L1536
	mov	r1, r9
	ldrh	r3, [r3, #2]
	strh	r3, [r1]
.L1536:
	mov	r3, ip
	str	r3, [r0, #4]
	ldr	r3, .L1551+24
	movs	r1, r6
	str	r2, [r0]
	movs	r2, #8
	mov	r9, r3
	bl	.L7
	mov	r3, r8
	movs	r2, r4
	movs	r1, r6
	ldr	r0, [r3]
	adds	r0, r0, #8
	subs	r2, r2, #8
	adds	r1, r1, #8
	adds	r0, r0, r5
	bl	.L14
	ldr	r0, [r7]
	adds	r1, r6, r4
	ldrh	r2, [r0, #2]
	bl	.L14
	movs	r3, #0
	ldr	r5, [r7]
	strh	r3, [r5, #2]
	strh	r3, [r5]
	ldr	r3, .L1551+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1551+32
	lsls	r0, r0, #16
	ldr	r3, .L1551+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	adds	r1, r4, r1
	bl	.L14
.L1527:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1550:
	movs	r3, #0
	strh	r3, [r3]
	.inst	0xdeff
.L1549:
	str	r5, [r0]
	adds	r4, r4, #8
	b	.L1530
.L1548:
	ldr	r3, .L1551+12
	movs	r1, r6
	movs	r2, #8
	ldr	r0, [r3]
	ldr	r6, .L1551+24
	bl	.L16
	movs	r3, #0
	ldr	r5, [r7]
	strh	r3, [r5, #2]
	strh	r3, [r5]
	ldr	r3, .L1551+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1551+32
	lsls	r0, r0, #16
	ldr	r3, .L1551+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	adds	r1, r4, r1
	bl	.L16
	b	.L1527
.L1552:
	.align	2
.L1551:
	.word	REW_curSequence
	.word	65534
	.word	gActionData
	.word	REW_rewindBuffer
	.word	ReadSramFast
	.word	REW_rewindMaxSize
	.word	WriteAndVerifySramFast
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_SEQ
	.word	MS_FindSuspendSaveChunk
	.size	REW_saveRewind, .-REW_saveRewind
	.align	1
	.p2align 2,,3
	.global	REW_rewindMenuUsability
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_rewindMenuUsability, %function
REW_rewindMenuUsability:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L1556
	push	{r4, r5, lr}
	ldr	r5, [r3]
	ldr	r3, .L1556+4
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1556+8
	lsls	r0, r0, #16
	sub	sp, sp, #12
	ldr	r3, .L1556+12
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r0, [r0]
	movs	r2, #4
	adds	r0, r4, r0
	add	r1, sp, #4
	bl	.L11
	ldr	r0, [sp, #4]
	rsbs	r3, r0, #0
	adcs	r0, r0, r3
	lsls	r0, r0, #1
	adds	r0, r0, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5}
	pop	{r1}
	bx	r1
.L1557:
	.align	2
.L1556:
	.word	ReadSramFast
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_BUF
	.word	MS_FindSuspendSaveChunk
	.size	REW_rewindMenuUsability, .-REW_rewindMenuUsability
	.align	1
	.p2align 2,,3
	.global	REW_rewindMenuEffect
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_rewindMenuEffect, %function
REW_rewindMenuEffect:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L1559
	@ sp needed
	bl	.L7
	ldr	r3, .L1559+4
	movs	r1, #3
	ldr	r0, .L1559+8
	bl	.L7
	movs	r3, #0
	str	r3, [r0, #80]
	str	r3, [r0, #84]
	movs	r0, #23
	pop	{r4}
	pop	{r1}
	bx	r1
.L1560:
	.align	2
.L1559:
	.word	LockGame
	.word	Proc_Start
	.word	.LANCHOR0+40
	.size	REW_rewindMenuEffect, .-REW_rewindMenuEffect
	.align	1
	.p2align 2,,3
	.global	REW_displayActor
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_displayActor, %function
REW_displayActor:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrb	r3, [r1]
	movs	r5, r0
	movs	r6, r2
	sub	sp, sp, #84
	cmp	r3, #2
	bne	.L1562
	ldrb	r0, [r1, #1]
	cmp	r0, #255
	beq	.L1567
	movs	r3, #63
	movs	r2, r0
	bics	r2, r3
	cmp	r2, #192
	beq	.L1568
.L1566:
	ldr	r3, .L1569
	bl	.L7
	movs	r4, r0
.L1564:
	ldr	r3, [r4, #4]
	ldrb	r7, [r3, #4]
	ldr	r3, [r4]
	ldrh	r0, [r3]
	ldr	r3, .L1569+4
	bl	.L7
	ldr	r3, .L1569+8
	movs	r1, r0
	movs	r0, r6
	bl	.L7
	movs	r0, r4
	ldr	r3, .L1569+12
	bl	.L7
	movs	r3, #1
	movs	r2, r7
	str	r0, [sp]
	movs	r1, #0
	ldr	r4, .L1569+16
	rsbs	r3, r3, #0
	movs	r0, #0
	bl	.L260
	movs	r3, #128
	movs	r2, #70
	lsls	r3, r3, #3
	str	r0, [r5, #80]
	ldr	r1, [r0, #48]
	strh	r3, [r0, r2]
	ldr	r4, .L1569+20
	ldrh	r2, [r1, #34]
	ands	r2, r4
	orrs	r3, r2
	movs	r2, #76
	strh	r3, [r1, #34]
	ldrh	r3, [r0, r2]
	adds	r3, r3, #1
	adds	r3, r3, #255
	strh	r3, [r0, r2]
	adds	r2, r2, #2
	ldrh	r3, [r0, r2]
	adds	r3, r3, #129
	adds	r3, r3, #255
	strh	r3, [r0, r2]
	movs	r1, #4
	ldr	r3, .L1569+24
	bl	.L7
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1562:
	ldr	r2, .L1569+28
	ldrb	r3, [r1, #5]
	ldr	r0, [r2]
	lsls	r3, r3, #2
	ldrb	r2, [r1, #4]
	ldr	r3, [r3, r0]
	ldrb	r0, [r3, r2]
	b	.L1566
.L1567:
	movs	r3, #0
	movs	r2, #0
	adds	r1, r1, #4
	add	r0, sp, #8
	bl	REW_loadUnit
	add	r4, sp, #8
	b	.L1564
.L1568:
	ldr	r3, .L1569
	bics	r0, r2
	bl	.L7
	movs	r4, r0
	b	.L1564
.L1570:
	.align	2
.L1569:
	.word	GetUnit
	.word	GetStringFromIndex
	.word	Text_DrawString
	.word	GetUnitSpritePalette
	.word	StartMuInternal
	.word	-3073
	.word	SetMuFacing
	.word	gBmMapUnit
	.size	REW_displayActor, .-REW_displayActor
	.align	1
	.p2align 2,,3
	.global	REW_displayTarget
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_displayTarget, %function
REW_displayTarget:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	push	{lr}
	movs	r4, r1
	movs	r7, r0
	ldr	r6, .L1583
	ldrb	r0, [r1, #1]
	sub	sp, sp, #80
	mov	r8, r2
	bl	.L16
	ldrb	r3, [r4]
	movs	r5, r0
	cmp	r3, #2
	beq	.L1578
	cmp	r3, #65
	beq	.L1579
.L1571:
	add	sp, sp, #80
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1579:
	ldrb	r3, [r4, #1]
	lsls	r3, r3, #31
	bmi	.L1580
	movs	r0, #27
	ldr	r3, .L1583+4
	bl	.L7
	movs	r1, r0
.L1577:
	mov	r0, r8
	ldr	r3, .L1583+8
	bl	.L7
	b	.L1571
.L1578:
	ldrb	r0, [r4, #1]
	cmp	r0, #255
	beq	.L1581
	movs	r3, #63
	movs	r2, r0
	bics	r2, r3
	cmp	r2, #192
	beq	.L1582
.L1574:
	ldr	r3, [r5, #4]
	ldrb	r6, [r3, #4]
	ldr	r3, [r5]
	ldrh	r0, [r3]
	ldr	r3, .L1583+12
	bl	.L7
	ldr	r3, .L1583+8
	movs	r1, r0
	mov	r0, r8
	bl	.L7
	mov	r0, r8
	ldr	r3, .L1583+16
	bl	.L7
	ldr	r3, .L1583+20
	movs	r4, r0
	movs	r0, r5
	bl	.L7
	movs	r3, #1
	movs	r2, r6
	str	r0, [sp]
	movs	r1, #0
	ldr	r5, .L1583+24
	rsbs	r3, r3, #0
	movs	r0, #0
	bl	.L11
	movs	r3, #128
	movs	r2, #70
	lsls	r3, r3, #3
	str	r0, [r7, #84]
	ldr	r1, [r0, #48]
	strh	r3, [r0, r2]
	ldr	r5, .L1583+28
	ldrh	r2, [r1, #34]
	ands	r2, r5
	orrs	r3, r2
	movs	r2, #76
	strh	r3, [r1, #34]
	ldrh	r3, [r0, r2]
	adds	r4, r4, #43
	adds	r3, r3, #128
	lsls	r4, r4, #4
	adds	r4, r4, r3
	strh	r4, [r0, r2]
	adds	r2, r2, #2
	ldrh	r3, [r0, r2]
	adds	r3, r3, #129
	adds	r3, r3, #255
	strh	r3, [r0, r2]
	movs	r1, #4
	ldr	r3, .L1583+32
	bl	.L7
	b	.L1571
.L1580:
	movs	r0, #51
	ldr	r3, .L1583+4
	bl	.L7
	movs	r1, r0
	b	.L1577
.L1581:
	movs	r3, #0
	movs	r2, #0
	adds	r1, r4, #4
	add	r0, sp, #8
	bl	REW_loadUnit
	add	r5, sp, #8
	b	.L1574
.L1582:
	bics	r0, r2
	bl	.L16
	movs	r5, r0
	b	.L1574
.L1584:
	.align	2
.L1583:
	.word	GetUnit
	.word	GetTerrainName
	.word	Text_DrawString
	.word	GetStringFromIndex
	.word	Text_GetCursor
	.word	GetUnitSpritePalette
	.word	StartMuInternal
	.word	-3073
	.word	SetMuFacing
	.size	REW_displayTarget, .-REW_displayTarget
	.align	1
	.p2align 2,,3
	.global	REW_displayCombatVerb
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_displayCombatVerb, %function
REW_displayCombatVerb:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r5, r2
	movs	r2, #3
	movs	r6, r2
	ldr	r4, .L1596
	ldrh	r3, [r1, #2]
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	ands	r6, r3
	tst	r2, r3
	beq	.L1586
	adds	r3, r3, #4
	subs	r3, r3, r6
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1586:
	ldrh	r2, [r0, #2]
	adds	r3, r1, r3
	adds	r0, r0, r2
	cmp	r3, r0
	bcs	.L1587
	ldrb	r2, [r3]
	cmp	r2, #65
	beq	.L1595
.L1590:
	@ sp needed
	movs	r0, r4
	ldr	r3, .L1596+4
	bl	.L7
	ldr	r3, .L1596+8
	movs	r1, r0
	movs	r0, r5
	bl	.L7
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1595:
	ldrb	r2, [r3, #6]
	ldrb	r1, [r3, #5]
	ldrb	r0, [r3, #4]
	ldr	r3, .L1596+12
	bl	.L7
	cmp	r0, #0
	bne	.L1590
	ldr	r4, .L1596+16
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	b	.L1590
.L1587:
	movs	r3, #0
	ldrb	r3, [r3]
	.inst	0xdeff
.L1597:
	.align	2
.L1596:
	.word	REW_txtCombat
	.word	GetStringFromIndex
	.word	Text_DrawString
	.word	GetTypedTrapAt
	.word	REW_txtObstacleDestroyed
	.size	REW_displayCombatVerb, .-REW_displayCombatVerb
	.section	.rodata.str1.4
	.align	2
.LC353:
	.ascii	".\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_uiDrawActionText
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_uiDrawActionText, %function
REW_uiDrawActionText:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r3, #166
	movs	r4, r0
	ldr	r0, .L1635
	lsls	r3, r3, #3
	movs	r2, r0
	mov	ip, r3
	movs	r1, #0
	adds	r2, r2, #48
	add	r0, r0, ip
.L1599:
	movs	r3, r2
	subs	r3, r3, #48
.L1600:
	strh	r1, [r3]
	adds	r3, r3, #2
	cmp	r3, r2
	bne	.L1600
	adds	r3, r3, #64
	movs	r2, r3
	cmp	r3, r0
	bne	.L1599
	movs	r3, #41
	movs	r6, r4
	ldrb	r3, [r4, r3]
	adds	r6, r6, #48
	lsls	r2, r3, #27
	bpl	.L1603
	adds	r6, r6, #8
.L1603:
	movs	r2, #16
	eors	r3, r2
	movs	r2, #41
	movs	r0, r6
	strb	r3, [r4, r2]
	ldr	r3, .L1635+4
	bl	.L7
	movs	r1, #2
	movs	r0, r6
	ldr	r3, .L1635+8
	bl	.L7
	movs	r1, #3
	ldr	r2, [r4, #44]
	ldr	r0, .L1635+12
	adds	r7, r2, #4
.L1604:
	subs	r5, r7, #0
	beq	.L1610
.L1619:
	ldrb	r3, [r5]
	ldrsb	r7, [r0, r3]
	cmp	r7, #0
	bne	.L1634
	movs	r7, r1
	ldrh	r3, [r5, #2]
	ands	r7, r3
	tst	r1, r3
	beq	.L1617
	adds	r3, r3, #4
	subs	r3, r3, r7
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1617:
	adds	r5, r5, r3
	ldrh	r3, [r2, #2]
	adds	r3, r2, r3
	movs	r7, #0
	cmp	r5, r3
	bcs	.L1604
	cmp	r5, #0
	bne	.L1619
.L1610:
	movs	r0, #0
	@ sp needed
	ldr	r3, .L1635+16
	bl	.L7
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1634:
	cmp	r3, #20
	beq	.L1606
	bhi	.L1607
	cmp	r3, #1
	beq	.L1608
	cmp	r3, #2
	bne	.L1610
	movs	r2, r6
	movs	r1, r5
	movs	r0, r4
	bl	REW_displayActor
	movs	r2, r6
	movs	r1, r5
	ldr	r0, [r4, #44]
	bl	REW_displayCombatVerb
	movs	r2, #3
	movs	r0, r2
	ldrh	r1, [r5, #2]
	ldr	r3, [r4, #44]
	ands	r0, r1
	tst	r2, r1
	beq	.L1612
	adds	r1, r1, #4
	subs	r1, r1, r0
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L1612:
	ldrh	r2, [r3, #2]
	adds	r1, r5, r1
	adds	r3, r3, r2
	cmp	r1, r3
	sbcs	r3, r3, r3
	movs	r2, r6
	movs	r0, r4
	ands	r1, r3
	bl	REW_displayTarget
	movs	r0, r6
	ldr	r1, .L1635+20
	ldr	r3, .L1635+24
	bl	.L7
	movs	r0, r6
	ldr	r1, .L1635+28
	ldr	r3, .L1635+32
	bl	.L7
	b	.L1610
.L1608:
	movs	r0, r4
	movs	r2, r6
	movs	r1, r5
	bl	REW_displayActor
	ldr	r0, .L1635+36
.L1632:
	lsls	r0, r0, #16
	ldr	r3, .L1635+40
	lsrs	r0, r0, #16
	bl	.L7
	ldr	r3, .L1635+44
	movs	r1, r0
	movs	r0, r6
	bl	.L7
	movs	r0, r6
	ldr	r1, .L1635+48
	ldr	r3, .L1635+32
	bl	.L7
	b	.L1610
.L1607:
	cmp	r3, #64
	bne	.L1610
	ldr	r3, .L1635+52
	ldrb	r3, [r3, #15]
	cmp	r3, #0
	beq	.L1614
	cmp	r3, #128
	beq	.L1615
	movs	r0, r6
	movs	r1, #4
	ldr	r3, .L1635+56
	bl	.L7
	ldr	r0, .L1635+60
	b	.L1632
.L1606:
	movs	r0, r4
	movs	r2, r6
	movs	r1, r5
	bl	REW_displayActor
	ldr	r0, .L1635+64
	b	.L1632
.L1615:
	movs	r0, r6
	movs	r1, #1
	ldr	r3, .L1635+56
	bl	.L7
	ldr	r0, .L1635+68
	b	.L1632
.L1614:
	ldr	r0, .L1635+72
	b	.L1632
.L1636:
	.align	2
.L1635:
	.word	gBG0TilemapBuffer
	.word	ClearText
	.word	Text_SetCursor
	.word	actionDiffTypes
	.word	BG_EnableSync
	.word	.LC353
	.word	Text_DrawCharacter
	.word	gBG0TilemapBuffer+138
	.word	PutText
	.word	REW_txtWait
	.word	GetStringFromIndex
	.word	Text_DrawString
	.word	gBG0TilemapBuffer+140
	.word	gPlaySt
	.word	Text_Skip
	.word	REW_txtPhaseGreen
	.word	REW_txtOpenedChest
	.word	REW_txtPhaseRed
	.word	REW_txtPhaseBlue
	.size	REW_uiDrawActionText, .-REW_uiDrawActionText
	.align	1
	.p2align 2,,3
	.global	REW_uiRefresh
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_uiRefresh, %function
REW_uiRefresh:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #41
	push	{r4, r5, r6, r7, lr}
	ldrb	r3, [r0, r3]
	movs	r4, r0
	sub	sp, sp, #12
	lsls	r2, r3, #30
	bpl	.L1638
	movs	r5, r0
	ldr	r3, .L1671
	ldrh	r6, [r3, #16]
	adds	r5, r5, #64
	lsls	r3, r6, #31
	bpl	.L1640
	adds	r5, r5, #8
.L1640:
	movs	r0, r5
	ldr	r3, .L1671+4
	bl	.L7
	movs	r1, #2
	movs	r0, r5
	ldr	r3, .L1671+8
	bl	.L7
	cmp	r6, #9
	ble	.L1666
	cmp	r6, #99
	bgt	.LCB10353
	b	.L1667	@long jump
.LCB10353:
.L1642:
	ldr	r1, .L1671+12
	ldr	r3, .L1671+16
	movs	r0, r5
	bl	.L7
	movs	r2, #41
	movs	r1, #2
	ldrb	r3, [r4, r2]
	bics	r3, r1
	strb	r3, [r4, r2]
.L1638:
	lsls	r2, r3, #31
	bpl	.L1643
	ldr	r2, .L1671
	ldrb	r2, [r2, #15]
	cmp	r2, #64
	beq	.L1649
	subs	r2, r2, #128
	rsbs	r1, r2, #0
	adcs	r2, r2, r1
	lsls	r2, r2, #12
.L1644:
	ldr	r1, [r4, #88]
	ldr	r0, [r1, #80]
	ldrh	r1, [r0, #34]
	lsls	r1, r1, #20
	lsrs	r1, r1, #20
	orrs	r2, r1
	strh	r2, [r0, #34]
	movs	r2, #1
	bics	r3, r2
	adds	r2, r2, #40
	strb	r3, [r4, r2]
.L1643:
	movs	r2, #4
	movs	r5, r2
	ldr	r0, [r4, #92]
	ands	r5, r3
	tst	r2, r3
	beq	.L1645
	cmp	r0, #0
	beq	.L1668
.L1646:
	movs	r2, #8
	movs	r5, r2
	ldr	r0, [r4, #96]
	ands	r5, r3
	tst	r2, r3
	beq	.L1647
.L1670:
	cmp	r0, #0
	beq	.L1669
.L1648:
	ldr	r3, .L1671+20
	bl	.L7
	movs	r3, #0
	movs	r0, r4
	str	r3, [r4, #80]
	str	r3, [r4, #84]
	bl	REW_uiDrawActionText
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1645:
	cmp	r0, #0
	beq	.L1646
	ldr	r3, .L1671+24
	bl	.L7
	movs	r2, #8
	movs	r3, #41
	str	r5, [r4, #92]
	movs	r5, r2
	ldrb	r3, [r4, r3]
	ldr	r0, [r4, #96]
	ands	r5, r3
	tst	r2, r3
	bne	.L1670
.L1647:
	cmp	r0, #0
	beq	.L1648
	ldr	r3, .L1671+24
	bl	.L7
	str	r5, [r4, #96]
	b	.L1648
.L1649:
	movs	r2, #128
	lsls	r2, r2, #6
	b	.L1644
.L1666:
	movs	r0, r5
	movs	r1, #6
	ldr	r3, .L1671+28
	bl	.L7
	movs	r1, r6
	movs	r0, r5
	ldr	r3, .L1671+32
	bl	.L7
	b	.L1642
.L1669:
	ldr	r5, .L1671+36
	str	r0, [sp, #4]
	str	r0, [sp]
	movs	r3, #0
	movs	r0, r5
	movs	r2, #0
	movs	r1, #0
	ldr	r5, .L1671+40
	bl	.L11
	str	r0, [r4, #96]
	b	.L1648
.L1668:
	ldr	r5, .L1671+44
	movs	r3, #0
	str	r0, [sp, #4]
	str	r0, [sp]
	movs	r2, #0
	movs	r0, r5
	movs	r1, #0
	ldr	r5, .L1671+40
	bl	.L11
	movs	r3, #41
	str	r0, [r4, #92]
	ldrb	r3, [r4, r3]
	b	.L1646
.L1667:
	ldr	r3, .L1671+48
	movs	r1, #10
	movs	r0, r6
	bl	.L7
	ldr	r7, .L1671+32
	movs	r1, r0
	movs	r0, r5
	bl	.L12
	movs	r0, r5
	movs	r1, #16
	ldr	r3, .L1671+28
	bl	.L7
	movs	r0, r6
	ldr	r3, .L1671+52
	movs	r1, #10
	bl	.L7
	movs	r0, r5
	bl	.L12
	b	.L1642
.L1672:
	.align	2
.L1671:
	.word	gPlaySt
	.word	ClearText
	.word	Text_SetColor
	.word	gBG0TilemapBuffer+118
	.word	PutText
	.word	EndAllMus
	.word	Proc_End
	.word	Text_Skip
	.word	Text_DrawNumber
	.word	REW_downArrowAPDef
	.word	APProc_Create
	.word	REW_upArrowAPDef
	.word	__aeabi_idiv
	.word	__aeabi_idivmod
	.size	REW_uiRefresh, .-REW_uiRefresh
	.align	1
	.p2align 2,,3
	.global	REW_undo
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undo, %function
REW_undo:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrh	r3, [r0, #2]
	movs	r5, r0
	adds	r4, r0, #4
	movs	r2, #3
	adds	r0, r0, r3
	cmp	r3, #0
	beq	.L1673
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L1675
.L1709:
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1675:
	adds	r3, r4, r3
	cmp	r3, r0
	bcs	.L1676
.L1710:
	cmp	r3, #0
	beq	.L1676
	movs	r4, r3
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	bne	.L1709
	adds	r3, r4, r3
	cmp	r3, r0
	bcc	.L1710
.L1676:
	ldr	r6, .L1711
.L1694:
	ldrb	r3, [r4]
	cmp	r3, #76
	bhi	.L1678
	lsls	r3, r3, #2
	ldr	r3, [r6, r3]
	mov	pc, r3
	.section	.rodata
	.align	2
.L1680:
	.word	.L1678
	.word	.L1693
	.word	.L1689
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1692
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1678
	.word	.L1691
	.word	.L1690
	.word	.L1689
	.word	.L1688
	.word	.L1688
	.word	.L1687
	.word	.L1686
	.word	.L1685
	.word	.L1684
	.word	.L1683
	.word	.L1682
	.word	.L1681
	.word	.L1679
	.text
.L1691:
	movs	r0, r4
	bl	REW_undoPhaseChange
.L1678:
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1694
.L1673:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1688:
	ldrb	r0, [r4, #1]
	ldr	r3, .L1711+4
	bl	.L7
	cmp	r0, #0
	beq	.L1678
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1678
	ldr	r3, .L1711+8
	bl	.L7
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1694
	b	.L1673
.L1689:
	movs	r0, r4
	bl	REW_undoCombat
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1694
	b	.L1673
.L1682:
	movs	r0, r4
	bl	REW_undoUnitSupplyExchange
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1694
	b	.L1673
.L1683:
	movs	r0, #128
	ldrh	r3, [r4, #4]
	lsls	r0, r0, #24
	orrs	r0, r3
	ldr	r3, .L1711+12
	bl	.L7
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1694
	b	.L1673
.L1684:
	movs	r0, r4
	bl	REW_undoItemObtainedSupply
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1694
	b	.L1673
.L1685:
	movs	r0, r4
	bl	REW_redoItemObtainedUnit
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1694
	b	.L1673
.L1690:
	movs	r0, r4
	bl	REW_undoObstacleCombat
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10725
	b	.L1694	@long jump
.LCB10725:
	b	.L1673
.L1693:
	movs	r0, r4
	bl	REW_undoWait
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10737
	b	.L1694	@long jump
.LCB10737:
	b	.L1673
.L1692:
	movs	r0, r4
	bl	REW_undoChestOpened
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10749
	b	.L1694	@long jump
.LCB10749:
	b	.L1673
.L1679:
	movs	r0, r4
	bl	REW_undoUnitMove
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10761
	b	.L1694	@long jump
.LCB10761:
	b	.L1673
.L1681:
	movs	r0, r4
	movs	r1, #1
	bl	REW_doTrade
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10774
	b	.L1694	@long jump
.LCB10774:
	b	.L1673
.L1686:
	movs	r0, r4
	bl	REW_undoItemObtainedUnit
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10786
	b	.L1694	@long jump
.LCB10786:
	b	.L1673
.L1687:
	movs	r0, r4
	movs	r1, #1
	bl	REW_doInventoryReorder
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10799
	b	.L1694	@long jump
.LCB10799:
	b	.L1673
.L1712:
	.align	2
.L1711:
	.word	.L1680
	.word	GetUnit
	.word	ClearUnit
	.word	AddItemToConvoy
	.size	REW_undo, .-REW_undo
	.align	1
	.p2align 2,,3
	.global	REW_redo
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redo, %function
REW_redo:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r5, r0
	movs	r6, #3
	ldr	r7, .L1737
	adds	r4, r0, #4
.L1732:
	ldrb	r3, [r4]
	cmp	r3, #76
	bhi	.L1714
	lsls	r3, r3, #2
	ldr	r3, [r7, r3]
	mov	pc, r3
	.section	.rodata
	.align	2
.L1716:
	.word	.L1714
	.word	.L1729
	.word	.L1725
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1728
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1714
	.word	.L1727
	.word	.L1726
	.word	.L1725
	.word	.L1724
	.word	.L1724
	.word	.L1723
	.word	.L1722
	.word	.L1721
	.word	.L1720
	.word	.L1719
	.word	.L1718
	.word	.L1717
	.word	.L1715
	.text
.L1727:
	movs	r0, r4
	bl	REW_redoPhaseChange
.L1714:
	movs	r2, r6
	ldrh	r3, [r4, #2]
	ands	r2, r3
	tst	r6, r3
	beq	.L1730
	adds	r3, r3, #4
	subs	r3, r3, r2
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1730:
	adds	r4, r4, r3
	ldrh	r3, [r5, #2]
	adds	r3, r5, r3
	cmp	r4, r3
	bcs	.L1713
	cmp	r4, #0
	bne	.L1732
.L1713:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1724:
	ldr	r3, .L1737+4
	adds	r0, r4, #4
	bl	.L7
	b	.L1714
.L1725:
	movs	r0, r4
	bl	REW_redoCombat
	b	.L1714
.L1718:
	movs	r0, r4
	bl	REW_redoUnitSupplyExchange
	b	.L1714
.L1719:
	movs	r0, r4
	bl	REW_undoItemObtainedSupply
	b	.L1714
.L1720:
	movs	r0, #128
	ldrh	r3, [r4, #4]
	lsls	r0, r0, #24
	orrs	r0, r3
	ldr	r3, .L1737+8
	bl	.L7
	b	.L1714
.L1721:
	movs	r0, r4
	bl	REW_undoItemObtainedUnit
	b	.L1714
.L1726:
	movs	r0, r4
	bl	REW_redoObstacleCombat
	b	.L1714
.L1729:
	movs	r0, r4
	bl	REW_redoWait
	b	.L1714
.L1728:
	movs	r0, r4
	bl	REW_redoChestOpened
	b	.L1714
.L1715:
	movs	r0, r4
	bl	REW_redoUnitMove
	b	.L1714
.L1717:
	movs	r1, #0
	movs	r0, r4
	bl	REW_doTrade
	b	.L1714
.L1722:
	movs	r0, r4
	bl	REW_redoItemObtainedUnit
	b	.L1714
.L1723:
	movs	r1, #0
	movs	r0, r4
	bl	REW_doInventoryReorder
	b	.L1714
.L1738:
	.align	2
.L1737:
	.word	.L1716
	.word	LoadUnit
	.word	AddItemToConvoy
	.size	REW_redo, .-REW_redo
	.align	1
	.p2align 2,,3
	.global	REW_handleInput
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_handleInput, %function
REW_handleInput:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	push	{lr}
	ldr	r5, .L1810
	ldrh	r3, [r5, #16]
	mov	r8, r3
	ldr	r3, .L1810+4
	ldr	r3, [r3]
	ldrh	r3, [r3, #6]
	movs	r4, r0
	ldrb	r7, [r5, #15]
	lsls	r2, r3, #25
	bpl	.L1740
	movs	r2, #41
	ldrb	r2, [r0, r2]
	lsls	r2, r2, #29
	bpl	.L1740
	movs	r3, #65
	ldrb	r3, [r5, r3]
	lsls	r3, r3, #30
	bmi	.LCB11001
	b	.L1802	@long jump
.LCB11001:
.L1741:
	ldr	r3, .L1810+8
	ldr	r3, [r3]
	ldrh	r2, [r3, #2]
	ldr	r0, [r4, #44]
	ldr	r6, .L1810+12
	cmp	r2, #0
	beq	.L1742
	ldr	r2, [r6]
	ldr	r2, [r2, #4]
	cmp	r2, r0
	bne	.LCB11013
	b	.L1803	@long jump
.LCB11013:
.L1742:
	bl	REW_undo
	ldrb	r3, [r5, #15]
	cmp	r3, r7
	beq	.L1743
	movs	r2, #41
	movs	r1, #1
	ldrb	r3, [r4, r2]
	orrs	r3, r1
	strb	r3, [r4, r2]
.L1743:
	ldrh	r3, [r5, #16]
	cmp	r3, r8
	beq	.L1744
	movs	r2, #41
	movs	r1, #2
	ldrb	r3, [r4, r2]
	orrs	r3, r1
	strb	r3, [r4, r2]
.L1744:
	ldr	r2, [r6]
	ldr	r3, [r4, #44]
	adds	r2, r2, #8
	cmp	r3, r2
	bne	.LCB11040
	b	.L1745	@long jump
.LCB11040:
	ldrh	r2, [r3]
	cmp	r2, #0
	bne	.LCB11043
	b	.L1745	@long jump
.LCB11043:
	subs	r3, r3, r2
	movs	r2, #41
	str	r3, [r4, #44]
	ldrh	r3, [r3]
	ldrb	r2, [r4, r2]
	cmp	r3, #0
	bne	.LCB11050
	b	.L1804	@long jump
.LCB11050:
.L1746:
	movs	r3, #8
	orrs	r2, r3
	movs	r3, #41
	strb	r2, [r4, r3]
.L1801:
	movs	r0, r4
	bl	REW_uiRefresh
	ldr	r3, .L1810+16
	bl	.L7
	ldr	r3, .L1810+20
	bl	.L7
.L1739:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1740:
	lsls	r2, r3, #24
	bpl	.L1748
	movs	r2, #41
	ldrb	r2, [r4, r2]
	lsls	r2, r2, #28
	bpl	.L1748
	movs	r3, #65
	ldrb	r3, [r5, r3]
	lsls	r3, r3, #30
	bmi	.LCB11098
	b	.L1805	@long jump
.LCB11098:
.L1749:
	ldr	r6, .L1810+12
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bne	.LCB11105
	b	.L1767	@long jump
.LCB11105:
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
.L1750:
	str	r0, [r4, #44]
	bl	REW_redo
	ldr	r3, .L1810+8
	ldr	r0, [r3]
	ldr	r3, [r6]
	ldr	r1, [r3, #4]
	ldrh	r3, [r0, #2]
	ldr	r2, [r4, #44]
	cmp	r3, #0
	beq	.L1751
	cmp	r2, r1
	bcs	.L1752
	movs	r3, #41
	ldrb	r0, [r5, #15]
	ldrb	r3, [r4, r3]
	cmp	r0, r7
	bne	.LCB11126
	b	.L1806	@long jump
.LCB11126:
.L1753:
	movs	r0, #1
	orrs	r3, r0
.L1756:
	ldrh	r0, [r5, #16]
	cmp	r0, r8
	beq	.L1757
.L1754:
	movs	r0, #2
	orrs	r3, r0
.L1757:
	cmp	r1, r2
	bhi	.L1755
	movs	r2, #8
	bics	r3, r2
.L1755:
	movs	r2, #4
	orrs	r3, r2
	movs	r2, #41
	strb	r3, [r4, r2]
	b	.L1801
.L1748:
	movs	r2, #2
	tst	r2, r3
	beq	.L1758
	movs	r3, #65
	ldrb	r3, [r5, r3]
	tst	r2, r3
	beq	.L1807
.L1759:
	ldr	r6, .L1810+12
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bcs	.L1761
.L1760:
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
	str	r0, [r4, #44]
	bl	REW_redo
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bcc	.L1760
	ldr	r3, .L1810+8
	ldr	r0, [r3]
	ldrh	r3, [r0, #2]
	cmp	r3, #0
	beq	.L1761
	bl	REW_redo
.L1761:
	ldr	r3, .L1810+16
	bl	.L7
	ldr	r3, .L1810+20
	bl	.L7
	movs	r1, #3
	movs	r0, r4
	ldr	r3, .L1810+24
	bl	.L7
	b	.L1739
.L1758:
	lsls	r3, r3, #31
	bpl	.L1739
	movs	r3, #65
	ldrb	r3, [r5, r3]
	ands	r2, r3
	cmp	r7, #0
	bne	.L1808
	cmp	r2, #0
	beq	.L1809
.L1766:
	movs	r1, #3
	ldr	r3, .L1810+24
	movs	r0, r4
	bl	.L7
	ldr	r2, .L1810+12
	ldr	r2, [r2]
	ldr	r3, [r4, #44]
	ldr	r1, [r2, #4]
	cmp	r3, r1
	bcc	.LCB11235
	b	.L1739	@long jump
.LCB11235:
	movs	r0, #2
	ldr	r1, .L1810+8
	ldr	r1, [r1]
	rsbs	r0, r0, #0
	strh	r0, [r1]
	str	r3, [r2, #4]
	ldrh	r1, [r3, #2]
	subs	r3, r3, r2
	adds	r3, r1, r3
	str	r3, [r2]
	ldr	r3, .L1810+28
	bl	.L7
	b	.L1739
.L1807:
	movs	r0, #107
	ldr	r3, .L1810+32
	bl	.L7
	b	.L1759
.L1802:
	movs	r0, #102
	ldr	r3, .L1810+32
	bl	.L7
	b	.L1741
.L1804:
	adds	r3, r3, #4
	bics	r2, r3
	b	.L1746
.L1752:
	bl	REW_redo
	ldr	r3, [r6]
	ldr	r2, [r4, #44]
	ldr	r1, [r3, #4]
.L1751:
	movs	r3, #41
	ldrb	r0, [r5, #15]
	ldrb	r3, [r4, r3]
	cmp	r0, r7
	bne	.L1753
	b	.L1756
.L1805:
	movs	r0, #102
	ldr	r3, .L1810+32
	bl	.L7
	b	.L1749
.L1803:
	movs	r0, r3
	bl	REW_undo
	ldr	r0, [r4, #44]
	b	.L1742
.L1806:
	ldrh	r0, [r5, #16]
	cmp	r0, r8
	beq	.LCB11305
	b	.L1754	@long jump
.LCB11305:
	b	.L1755
.L1808:
	cmp	r2, #0
	beq	.LCB11311
	b	.L1739	@long jump
.LCB11311:
	movs	r0, #107
	ldr	r3, .L1810+32
	bl	.L7
	b	.L1739
.L1767:
	movs	r0, #0
	b	.L1750
.L1809:
	movs	r0, #106
	ldr	r3, .L1810+32
	bl	.L7
	b	.L1766
.L1745:
	movs	r3, #0
	str	r3, [r4, #44]
	ldrh	r3, [r3]
	.inst	0xdeff
.L1811:
	.align	2
.L1810:
	.word	gPlaySt
	.word	gKeyStatusPtr
	.word	REW_curSequence
	.word	REW_rewindBuffer
	.word	RefreshEntityBmMaps
	.word	RefreshUnitSprites
	.word	Proc_Goto
	.word	PlayerPhase_Suspend
	.word	m4aSongNumStart
	.size	REW_handleInput, .-REW_handleInput
	.global	REW_procScr
	.section	.rodata.str1.4
	.align	2
.LC408:
	.ascii	"REW_proc\000"
	.global	DBG_objProcScr
	.align	2
.LC409:
	.ascii	"DBG_objProc\000"
	.global	actionDiffTypes
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	DBG_objProcScr, %object
	.size	DBG_objProcScr, 40
DBG_objProcScr:
	.short	1
	.short	0
	.word	.LC409
	.short	23
	.short	0
	.word	0
	.short	14
	.short	0
	.word	0
	.short	3
	.short	0
	.word	DBG_objDrawDebugText
	.short	0
	.short	0
	.word	0
	.type	REW_procScr, %object
	.size	REW_procScr, 96
REW_procScr:
	.short	1
	.short	0
	.word	.LC408
	.short	14
	.short	0
	.word	0
	.short	2
	.short	0
	.word	ResetText
	.short	2
	.short	0
	.word	REW_initProc
	.short	2
	.short	0
	.word	REW_uiInit
	.short	2
	.short	0
	.word	REW_uiRefresh
	.short	11
	.short	1
	.word	0
	.short	3
	.short	0
	.word	REW_handleInput
	.short	11
	.short	2
	.word	0
	.short	11
	.short	3
	.word	0
	.short	2
	.short	0
	.word	REW_procEnd
	.short	0
	.short	0
	.word	0
	.type	actionDiffTypes, %object
	.size	actionDiffTypes, 128
actionDiffTypes:
	.ascii	"\001\001\001\001\001\001\001\001\001\001\001\001\001"
	.ascii	"\001\001\001\001\001\001\001\001\001\001\001\001\001"
	.ascii	"\001\001\001\001\001\001\001\001\001\001\001\001\001"
	.ascii	"\001\001\001\001\001\001\001\001\001\001\001\001\001"
	.ascii	"\001\001\001\001\001\001\001\001\001\001\001\001\001"
	.ascii	"\001\000\000\000\000\000\000\000\000\000\000\000\000"
	.ascii	"\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.ascii	"\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.ascii	"\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.ascii	"\000\000\000\000\000\000\000\000\000\000\000"
	.global	__aeabi_idivmod
	.global	__aeabi_idiv
	.ident	"GCC: (devkitARM release 65) 14.2.0"
	.text
	.code 16
	.align	1
.L667:
	bx	r2
.L7:
	bx	r3
.L260:
	bx	r4
.L11:
	bx	r5
.L16:
	bx	r6
.L12:
	bx	r7
.L15:
	bx	r8
.L14:
	bx	r9
.L13:
	bx	r10
.L307:
	bx	fp
