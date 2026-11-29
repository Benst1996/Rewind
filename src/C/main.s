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
	ldr	r3, .L3
	lsls	r0, r0, #2
	bl	.L5
	ldr	r5, .L3+4
	ldr	r0, .L3+8
	movs	r1, r5
	ldr	r3, .L3+12
	bl	.L5
	movs	r2, #0
	ldr	r3, .L3+16
	movs	r1, r5
	ldr	r0, .L3+20
	bl	.L5
	movs	r0, r4
	ldr	r5, .L3+24
	movs	r1, #2
	adds	r0, r0, #64
	bl	.L6
	movs	r0, r4
	movs	r1, #2
	adds	r0, r0, #72
	bl	.L6
	add	r0, sp, #16
	movs	r1, #3
	bl	.L6
	ldr	r3, .L3+28
	movs	r1, #1
	add	r0, sp, #16
	mov	r10, r3
	bl	.L5
	movs	r0, #225
	ldr	r3, .L3+32
	lsls	r0, r0, #1
	mov	r9, r3
	bl	.L5
	ldr	r3, .L3+36
	movs	r1, r0
	add	r0, sp, #16
	mov	r8, r3
	bl	.L5
	ldr	r6, .L3+40
	ldr	r7, .L3+44
	movs	r1, r6
	add	r0, sp, #16
	bl	.L7
	add	r0, sp, #8
	movs	r1, #4
	bl	.L6
	movs	r1, #1
	add	r0, sp, #8
	bl	.L8
	ldr	r0, .L3+48
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	bl	.L9
	movs	r1, r0
	add	r0, sp, #8
	bl	.L10
	movs	r1, r6
	add	r0, sp, #8
	adds	r1, r1, #128
	bl	.L7
	movs	r0, r4
	movs	r1, #15
	adds	r0, r0, #48
	bl	.L6
	movs	r0, r4
	movs	r1, #15
	adds	r0, r0, #56
	bl	.L6
	movs	r5, #0
	movs	r2, #0
	movs	r1, #0
	movs	r3, #0
	str	r5, [sp, #4]
	str	r5, [sp]
	ldr	r6, .L3+52
	ldr	r0, .L3+56
	bl	.L11
	str	r5, [r4, #92]
	str	r0, [r4, #88]
	str	r5, [r4, #96]
	movs	r0, #1
	ldr	r3, .L3+60
	bl	.L5
	add	sp, sp, #24
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L4:
	.align	2
.L3:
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
	ldr	r5, .L29
	ldr	r0, [r0, #88]
	bl	.L6
	ldr	r0, [r4, #96]
	cmp	r0, #0
	beq	.L13
	bl	.L6
.L13:
	ldr	r0, [r4, #92]
	cmp	r0, #0
	beq	.L14
	bl	.L6
.L14:
	ldr	r0, [r4, #80]
	cmp	r0, #0
	beq	.L15
	bl	.L6
.L15:
	ldr	r0, [r4, #84]
	cmp	r0, #0
	beq	.L16
	bl	.L6
.L16:
	@ sp needed
	ldr	r3, .L29+4
	bl	.L5
	ldr	r3, .L29+8
	bl	.L5
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L30:
	.align	2
.L29:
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
	beq	.L38
	movs	r1, #2
	movs	r2, #0
	rsbs	r1, r1, #0
	mov	ip, r2
	movs	r7, #0
	movs	r5, #0
	movs	r4, #0
	adds	r3, r0, #2
	subs	r1, r1, r0
	b	.L37
.L33:
	cmp	r2, #17
	beq	.L35
	movs	r2, r4
	ands	r2, r5
.L34:
	cmp	r2, #0
	bne	.L40
.L36:
	adds	r3, r3, #2
	adds	r2, r1, r3
	cmp	r6, r2
	ble	.L40
.L37:
	ldrb	r2, [r3]
	cmp	r2, #16
	bne	.L33
	movs	r7, #1
	movs	r2, r5
	movs	r4, #1
	ldrsb	r7, [r3, r7]
	cmp	r2, #0
	beq	.L36
.L40:
	mov	r3, ip
.L32:
	@ sp needed
	movs	r2, #1
	ldrsb	r2, [r0, r2]
	adds	r3, r2, r3
	ldr	r2, .L41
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
.L35:
	movs	r2, #1
	ldrsb	r2, [r3, r2]
	movs	r5, #1
	mov	ip, r2
	movs	r2, r4
	b	.L34
.L38:
	movs	r7, #0
	movs	r3, #0
	b	.L32
.L42:
	.align	2
.L41:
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
	ldr	r3, .L50
	push	{r4, r5, r6, lr}
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r3, .L50+4
	lsls	r3, r3, #16
	movs	r5, r0
	lsrs	r0, r3, #16
	ldr	r3, .L50+8
	add	r4, r4, ip
	bl	.L5
	ldr	r2, .L50+12
	ldr	r6, .L50+16
	ldrh	r0, [r0]
	ldr	r3, .L50+20
	lsls	r2, r2, #16
	ldr	r3, [r3]
	lsrs	r2, r2, #16
	ldr	r1, [r6]
	adds	r0, r4, r0
	bl	.L5
	ldr	r3, [r6]
	ldr	r2, [r3]
	cmp	r2, #0
	beq	.L49
	movs	r2, #41
	movs	r1, #2
	ldr	r3, [r3, #4]
	str	r3, [r5, #44]
	strb	r1, [r5, r2]
	ldrh	r3, [r3]
	cmp	r3, #0
	beq	.L43
	movs	r3, #6
	strb	r3, [r5, r2]
.L43:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L49:
	movs	r0, r5
	ldr	r3, .L50+24
	bl	.L5
	b	.L43
.L51:
	.align	2
.L50:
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
	ldr	r3, .L53
	@ sp needed
	ldrb	r2, [r0]
	ldrsb	r0, [r3, r2]
	bx	lr
.L54:
	.align	2
.L53:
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
	ldr	r4, .L101
	add	sp, sp, r4
	str	r1, [sp, #12]
	mov	r8, r0
	ldrh	r0, [r1, #2]
	ands	r2, r0
	str	r2, [sp, #8]
	tst	r3, r0
	bne	.L58
	mov	r2, r8
	adds	r3, r1, r0
	mov	r1, r8
	ldrh	r2, [r2, #2]
	adds	r1, r2, r1
	movs	r4, r3
	cmp	r3, r1
	bcs	.L95
	cmp	r3, #0
	bne	.L60
.L95:
	subs	r3, r2, r0
	mov	r2, r8
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	strh	r3, [r2, #2]
	cmp	r3, #4
	bne	.L57
.L68:
	movs	r3, #0
	mov	r2, r8
	strh	r3, [r2, #2]
	b	.L57
.L58:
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
	bcs	.L63
	cmp	r3, #0
	beq	.L63
.L60:
	add	r3, sp, #16
	mov	r10, r3
	ldr	r3, .L101+4
	mov	r9, r3
	movs	r3, #128
	lsls	r3, r3, #19
	movs	r7, #0
	movs	r6, #3
	mov	fp, r3
	str	r0, [sp, #4]
	b	.L67
.L100:
	cmp	r4, #0
	beq	.L96
.L67:
	movs	r3, r6
	ldrh	r5, [r4, #2]
	ands	r3, r5
	tst	r6, r5
	beq	.L64
	movs	r2, #4
	subs	r3, r2, r3
	adds	r5, r5, r3
.L64:
	mov	r3, fp
	asrs	r2, r5, #2
	orrs	r2, r3
	mov	r3, r10
	movs	r0, r4
	adds	r1, r3, r7
	bl	.L9
	movs	r2, r6
	ldrh	r3, [r4, #2]
	adds	r7, r7, r5
	ands	r2, r3
	tst	r6, r3
	beq	.L65
	adds	r3, r3, #4
	subs	r3, r3, r2
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L65:
	adds	r4, r4, r3
	mov	r3, r8
	mov	r2, r8
	ldrh	r3, [r3, #2]
	adds	r2, r2, r3
	cmp	r4, r2
	bcc	.L100
.L96:
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	cmp	r2, #0
	beq	.L71
	subs	r2, r0, r2
	adds	r2, r2, #4
	lsls	r2, r2, #16
	lsrs	r0, r2, #16
.L71:
	mov	r2, r8
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	strh	r3, [r2, #2]
	cmp	r3, #4
	beq	.L68
	cmp	r7, #0
	ble	.L57
	movs	r2, #128
	lsls	r7, r7, #9
	lsrs	r7, r7, #11
	lsls	r2, r2, #19
	mov	r0, r10
	ldr	r1, [sp, #12]
	orrs	r2, r7
	bl	.L9
.L57:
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
.L63:
	ldr	r3, [sp, #8]
	subs	r0, r0, r3
	adds	r0, r0, #4
	b	.L95
.L102:
	.align	2
.L101:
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
	ldr	r2, .L111
	ldr	r4, [r2]
	ldr	r2, .L111+4
	ldrh	r1, [r4, #2]
	movs	r3, r0
	cmp	r1, r2
	beq	.L104
	ldr	r2, .L111+8
	adds	r0, r1, #4
	lsls	r2, r2, #16
	adds	r0, r0, r3
	lsrs	r2, r2, #16
	cmp	r0, r2
	bgt	.L109
	subs	r0, r1, #0
	beq	.L110
.L107:
	adds	r3, r3, #4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	adds	r0, r4, r0
	strh	r3, [r0, #2]
	adds	r3, r3, r1
	strh	r3, [r4, #2]
.L103:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L110:
	movs	r0, #4
	movs	r1, #4
	b	.L107
.L109:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
.L104:
	movs	r0, #0
	b	.L103
.L112:
	.align	2
.L111:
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
	ldr	r3, .L118
	ldr	r4, [r3]
	ldr	r2, .L118+4
	ldrh	r3, [r4, #2]
	cmp	r3, r2
	beq	.L114
	ldr	r2, .L118+8
	adds	r3, r3, r1
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r3, r2
	bgt	.L117
	strh	r3, [r4, #2]
	ldrh	r3, [r0, #2]
	adds	r1, r1, r3
	strh	r1, [r0, #2]
	movs	r0, #1
.L116:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L117:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
.L114:
	movs	r0, #0
	b	.L116
.L119:
	.align	2
.L118:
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
	ldr	r3, .L129
	ldr	r5, [r3]
	ldr	r2, .L129+4
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L120
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L129+8
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L120
	cmp	r4, #0
	bne	.L128
.L120:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L128:
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L120
.L130:
	.align	2
.L129:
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
	ldr	r3, .L134
	ldr	r3, [r3]
	ldr	r3, [r3, #4]
	cmp	r3, r0
	beq	.L133
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
.L132:
	@ sp needed
	bx	lr
.L133:
	movs	r0, #0
	b	.L132
.L135:
	.align	2
.L134:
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
	ldr	r3, .L140
	ldr	r3, [r3]
	adds	r3, r3, #8
	cmp	r0, r3
	beq	.L139
	ldrh	r3, [r0]
	cmp	r3, #0
	beq	.L139
	subs	r0, r0, r3
.L136:
	@ sp needed
	bx	lr
.L139:
	movs	r0, #0
	b	.L136
.L141:
	.align	2
.L140:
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
	beq	.L143
	adds	r2, r2, #4
	subs	r2, r2, r4
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L143:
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
	beq	.L150
	adds	r0, r0, #4
	subs	r0, r0, r5
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
.L150:
	ldrh	r4, [r2, #2]
	adds	r0, r3, r0
	adds	r2, r2, r4
	cmp	r0, r2
	sbcs	r4, r4, r4
	ands	r0, r4
	cmp	r3, r1
	beq	.L157
	cmp	r1, r0
	beq	.L158
	movs	r4, #3
	b	.L155
.L159:
	movs	r0, r3
.L155:
	movs	r5, r4
	ldrh	r3, [r0, #2]
	ands	r5, r3
	tst	r4, r3
	beq	.L153
	adds	r3, r3, #4
	subs	r3, r3, r5
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L153:
	adds	r3, r0, r3
	cmp	r3, r2
	sbcs	r5, r5, r5
	ands	r3, r5
	cmp	r1, r3
	bne	.L159
.L149:
	@ sp needed
	pop	{r4, r5}
	pop	{r1}
	bx	r1
.L158:
	movs	r0, r3
	b	.L149
.L157:
	movs	r0, #0
	b	.L149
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
	beq	.L170
	movs	r2, #3
	movs	r4, r2
	adds	r1, r1, r3
	ldrh	r3, [r0, #2]
	ands	r4, r3
	tst	r2, r3
	beq	.L168
.L176:
	adds	r3, r3, #4
	subs	r3, r3, r4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L168:
	adds	r3, r0, r3
	cmp	r3, r1
	bcs	.L166
.L177:
	cmp	r3, #0
	beq	.L166
	movs	r0, r3
	movs	r4, r2
	ldrh	r3, [r0, #2]
	ands	r4, r3
	tst	r2, r3
	bne	.L176
	adds	r3, r0, r3
	cmp	r3, r1
	bcc	.L177
.L166:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L170:
	movs	r0, #0
	b	.L166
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
	beq	.L186
	adds	r6, r3, r2
.L180:
	movs	r0, r1
.L183:
	cmp	r0, #0
	beq	.L178
	cmp	r3, #0
	ble	.L185
	movs	r1, r2
	ldrb	r5, [r0]
	b	.L181
.L195:
	adds	r1, r1, #1
	cmp	r1, r6
	beq	.L185
.L181:
	ldrb	r4, [r1]
	cmp	r4, r5
	bne	.L195
.L178:
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.L185:
	movs	r4, #3
	movs	r5, r4
	ldrh	r1, [r0, #2]
	ands	r5, r1
	tst	r4, r1
	beq	.L182
	adds	r1, r1, #4
	subs	r1, r1, r5
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L182:
	mov	r4, ip
	adds	r0, r0, r1
	adds	r4, r7, r4
	movs	r1, #0
	cmp	r0, r4
	bcc	.L183
	b	.L180
.L186:
	movs	r0, #0
	b	.L178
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
	ldr	r3, .L198
	@ sp needed
	ldr	r3, [r3]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	sbcs	r0, r0, r0
	rsbs	r0, r0, #0
	bx	lr
.L199:
	.align	2
.L198:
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
	beq	.L200
	movs	r7, #0
	movs	r6, #0
	b	.L207
.L203:
	cmp	r5, #17
	beq	.L205
	movs	r5, r6
	ands	r5, r7
.L204:
	cmp	r5, #0
	bne	.L200
	adds	r4, r4, #2
	adds	r0, r0, #2
	cmp	r1, r4
	ble	.L200
.L207:
	ldrb	r5, [r0]
	cmp	r5, #16
	bne	.L203
	ldrb	r5, [r0, #1]
	strb	r5, [r2]
	ldrb	r5, [r0]
	cmp	r5, #17
	beq	.L210
	movs	r5, r7
	movs	r6, #1
	b	.L204
.L205:
	ldrb	r5, [r0, #1]
	movs	r7, #1
	strb	r5, [r3]
	movs	r5, r6
	b	.L204
.L210:
	ldrb	r2, [r0, #1]
	strb	r2, [r3]
.L200:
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
	beq	.L215
	movs	r0, #0
	cmp	r2, #1
	beq	.L216
.L213:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L215:
	bl	REW_getUnitID.part.0
	b	.L213
.L216:
	movs	r2, #1
	ldr	r1, .L217
	ldrsb	r2, [r3, r2]
	ldr	r1, [r1]
	ldrb	r3, [r3]
	lsls	r2, r2, #2
	ldr	r2, [r2, r1]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	ldrb	r0, [r2, r3]
	b	.L213
.L218:
	.align	2
.L217:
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
	ldr	r5, .L229
	ldr	r6, .L229+4
.L221:
	movs	r0, r4
	bl	.L6
	cmp	r0, #0
	beq	.L220
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L220
	movs	r3, #17
	movs	r2, #16
	ldrsb	r3, [r0, r3]
	ldr	r1, [r6]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r3, [r3, r2]
	cmp	r3, #34
	bne	.L220
	ldr	r3, [r0, #12]
	orrs	r3, r7
	str	r3, [r0, #12]
.L220:
	adds	r4, r4, #1
	cmp	r4, #192
	bne	.L221
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L230:
	.align	2
.L229:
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
	ldr	r2, .L232
	ldr	r3, .L232+4
	bl	.L5
	movs	r1, r4
	movs	r0, r5
	ldr	r3, .L232+8
	bl	.L5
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
.L233:
	.align	2
.L232:
	.word	83886098
	.word	CpuSet
	.word	UnitInitFromDefinition
	.size	REW_loadUnit, .-REW_loadUnit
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
	push	{r4, lr}
	ldr	r3, .L240
	movs	r4, r0
	bl	.L5
	movs	r2, r0
	adds	r2, r2, #200
	b	.L237
.L235:
	adds	r0, r0, #2
	cmp	r2, r0
	beq	.L239
.L237:
	ldrh	r3, [r0]
	cmp	r3, r4
	bne	.L235
	movs	r3, #0
	strh	r3, [r0]
	movs	r0, #0
.L234:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L239:
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L234
.L241:
	.align	2
.L240:
	.word	GetConvoyItemArray
	.size	REW_removeItemFromSupply, .-REW_removeItemFromSupply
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
	ldr	r3, .L245
	movs	r4, r0
	ldrb	r2, [r0, #6]
	ldrb	r1, [r0, #5]
	ldrb	r0, [r0, #4]
	bl	.L5
	cmp	r0, #0
	beq	.L243
	ldrb	r3, [r0, #3]
	ldrb	r2, [r4, #7]
	subs	r3, r3, r2
	strb	r3, [r0, #3]
.L242:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L243:
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	ldr	r3, .L245+4
	bl	.L5
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L245+8
	lsrs	r0, r0, #16
	bl	.L5
	ldrb	r3, [r4, #7]
	ldrb	r2, [r4, #6]
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	rsbs	r3, r3, #0
	ldr	r4, .L245+12
	bl	.L247
	b	.L242
.L246:
	.align	2
.L245:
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
	ldr	r3, .L251
	ldrb	r2, [r0, #6]
	movs	r4, r0
	ldrb	r1, [r0, #5]
	ldrb	r0, [r0, #4]
	bl	.L5
	ldrb	r2, [r4, #7]
	ldrb	r3, [r0, #3]
	adds	r3, r3, r2
	lsls	r3, r3, #24
	lsrs	r3, r3, #24
	strb	r3, [r0, #3]
	beq	.L250
.L248:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L250:
	ldr	r3, .L251+4
	bl	.L5
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	ldr	r3, .L251+8
	bl	.L5
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L251+12
	lsrs	r0, r0, #16
	bl	.L5
	b	.L248
.L252:
	.align	2
.L251:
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
	bne	.LCB1538
	b	.L286	@long jump
.LCB1538:
	movs	r3, #63
	mov	r2, r9
	bics	r2, r3
	cmp	r2, #192
	beq	.L287
	subs	r7, r7, #4
	adds	r5, r0, #4
	lsls	r1, r7, #16
	lsrs	r1, r1, #16
	movs	r0, r5
	bl	REW_getUnitID.part.0
	ldr	r3, .L292
	bl	.L5
	subs	r4, r0, #0
	beq	.L253
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L253
.L255:
	mov	r3, r8
	lsrs	r7, r3, #31
	add	r7, r7, r8
	movs	r6, #0
	asrs	r7, r7, #1
	adds	r5, r5, #2
	cmp	r3, #1
	ble	.L269
	ldr	r3, .L292+4
	mov	r8, r3
	b	.L268
.L289:
	cmp	r3, #28
	beq	.L288
.L265:
	ldrb	r2, [r4, r3]
	ldrb	r1, [r5, #1]
	subs	r2, r2, r1
	strb	r2, [r4, r3]
.L266:
	adds	r6, r6, #1
	adds	r5, r5, #2
	cmp	r7, r6
	ble	.L269
.L268:
	ldrb	r3, [r5]
	cmp	r3, #71
	bls	.L289
	cmp	r3, #87
	bls	.L290
	cmp	r3, #88
	bne	.L266
	ldr	r3, .L292+8
	ldrb	r0, [r4, #28]
	bl	.L5
	ldrb	r2, [r5, #1]
	ldrb	r3, [r0, #6]
	adds	r6, r6, #1
	subs	r3, r3, r2
	strb	r3, [r0, #6]
	adds	r5, r5, #2
	cmp	r7, r6
	bgt	.L268
.L269:
	movs	r3, #17
	ldr	r2, .L292+12
	ldr	r1, [r2]
	movs	r2, #16
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r4, r2]
	ldrb	r1, [r4, #11]
	strb	r1, [r3, r2]
.L253:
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
.L290:
	ldr	r3, [r4]
	ldrb	r0, [r3, #4]
	bl	.L10
	ldrb	r3, [r5]
	subs	r3, r3, #72
	ldrb	r2, [r0, r3]
	ldrb	r1, [r5, #1]
	subs	r2, r2, r1
	strb	r2, [r0, r3]
	b	.L266
.L288:
	movs	r3, #0
	ldrb	r0, [r5, #1]
	rsbs	r0, r0, #0
	lsls	r0, r0, #24
	strb	r3, [r4, #28]
	lsrs	r0, r0, #24
	ldr	r3, .L292+8
	bl	.L5
	mov	r9, r0
	ldr	r3, .L292+16
	bl	.L5
	mov	r2, r9
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	strb	r3, [r2, #1]
	ldrb	r3, [r5]
	b	.L265
.L287:
	mov	r0, r9
	ldr	r3, .L292
	bics	r0, r2
	bl	.L5
	subs	r4, r0, #0
	beq	.L253
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L253
	ldr	r3, .L292+20
	bl	.L5
	mov	r9, r0
	cmp	r0, #0
	ble	.L291
	ldr	r3, .L292+24
	mov	r10, r3
	ldr	r3, .L292+28
	mov	fp, r3
	movs	r3, #50
	mov	ip, r3
	add	ip, ip, r4
	mov	r3, ip
	movs	r7, #0
	str	r3, [sp, #4]
	adds	r6, r6, #4
.L260:
	movs	r1, r7
	movs	r0, r4
	bl	.L8
	subs	r5, r0, #0
	beq	.L261
	ldr	r3, [r4]
	ldrb	r1, [r3, #4]
	bl	.L294
	ldrb	r3, [r6, r7]
	ldr	r2, [sp, #4]
	adds	r5, r5, r0
	adds	r5, r5, #50
	strb	r3, [r5]
	strb	r3, [r2, r7]
.L261:
	adds	r7, r7, #1
	cmp	r9, r7
	bne	.L260
.L262:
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
	b	.L255
.L286:
	ldrb	r0, [r0, #6]
	lsls	r0, r0, #29
	lsrs	r0, r0, #30
	ldr	r3, .L292+32
	lsls	r0, r0, #6
	bl	.L5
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
	b	.L255
.L291:
	adds	r6, r6, #4
	b	.L262
.L293:
	.align	2
.L292:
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
	bne	.LCB1799
	b	.L321	@long jump
.LCB1799:
	movs	r3, #63
	movs	r2, r0
	bics	r2, r3
	cmp	r2, #192
	beq	.L322
	movs	r3, #5
	ldr	r2, .L327
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r5, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r5, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L327+4
	bl	.L5
	subs	r6, r0, #0
	beq	.L295
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L295
	adds	r3, r5, #4
	mov	r8, r3
.L298:
	lsrs	r7, r4, #31
	adds	r7, r7, r4
	asrs	r7, r7, #1
	cmp	r4, #1
	ble	.L295
	mov	r4, r8
	ldr	r3, .L327+8
	movs	r5, #0
	mov	r8, r3
	adds	r4, r4, #2
	b	.L307
.L324:
	cmp	r3, #28
	beq	.L323
.L303:
	ldrb	r2, [r6, r3]
	ldrb	r1, [r4, #1]
	adds	r2, r2, r1
	strb	r2, [r6, r3]
.L305:
	adds	r5, r5, #1
	adds	r4, r4, #2
	cmp	r7, r5
	ble	.L295
.L307:
	ldrb	r3, [r4]
	cmp	r3, #71
	bls	.L324
	cmp	r3, #87
	bls	.L325
	cmp	r3, #88
	bne	.L305
	ldr	r3, .L327+12
	ldrb	r0, [r6, #28]
	bl	.L5
	ldrb	r2, [r4, #1]
	ldrb	r3, [r0, #6]
	adds	r5, r5, #1
	adds	r3, r3, r2
	strb	r3, [r0, #6]
	adds	r4, r4, #2
	cmp	r7, r5
	bgt	.L307
.L295:
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L325:
	ldr	r3, [r6]
	ldrb	r0, [r3, #4]
	bl	.L10
	ldrb	r3, [r4]
	subs	r3, r3, #72
	ldrb	r2, [r0, r3]
	ldrb	r1, [r4, #1]
	adds	r2, r2, r1
	strb	r2, [r0, r3]
	b	.L305
.L323:
	ldr	r3, .L327+12
	ldrb	r0, [r6, #28]
	bl	.L5
	ldr	r3, .L327+16
	mov	r9, r0
	movs	r0, r6
	bl	.L5
	cmp	r0, #0
	beq	.L326
.L304:
	mov	r2, r9
	ldrb	r3, [r6, #16]
	strb	r3, [r2]
	ldrb	r3, [r6, #17]
	strb	r3, [r2, #1]
	ldrb	r3, [r4]
	b	.L303
.L322:
	ldr	r3, .L327+4
	bics	r0, r2
	bl	.L5
	subs	r6, r0, #0
	beq	.L295
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L295
	ldr	r3, .L327+20
	bl	.L5
	adds	r5, r5, #4
	ldr	r3, .L327+24
	movs	r0, r6
	bl	.L5
	mov	r8, r5
	add	r8, r8, r0
	mov	r3, r8
	ldr	r2, .L327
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
	b	.L298
.L321:
	movs	r3, #1
	ldr	r2, .L327
	ldr	r1, [r2]
	mov	r9, r2
	movs	r2, #7
	adds	r4, r5, #7
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r5, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L327+4
	bl	.L5
	mov	r8, r4
	subs	r6, r0, #0
	beq	.L297
	movs	r3, #0
	str	r3, [r0]
.L297:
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
	b	.L298
.L326:
	mov	r0, r9
	ldr	r3, .L327+28
	bl	.L5
	b	.L304
.L328:
	.align	2
.L327:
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
	ldr	r3, .L379
	movs	r6, r1
	bl	.L5
	mov	r4, sp
	cmp	r0, #0
	beq	.L331
	movs	r2, #8
	mov	r1, sp
	ldr	r3, .L379+4
	bl	.L5
	movs	r2, #11
	ldr	r7, .L379+8
	ldrsb	r2, [r7, r2]
	cmp	r2, #0
	beq	.L331
	movs	r3, #110
	ldrsb	r1, [r6, r3]
	cmp	r1, #0
	beq	.L332
	ldr	r3, [sp, #8]
	lsls	r3, r3, #8
	lsrs	r3, r3, #20
	adds	r3, r3, r1
	movs	r1, #250
	lsls	r1, r1, #4
	cmp	r3, r1
	bgt	.L373
.L333:
	ldr	r1, [r4, #8]
	ldr	r0, .L379+12
	lsls	r3, r3, #20
	lsrs	r3, r3, #8
	ands	r1, r0
	orrs	r3, r1
	str	r3, [r4, #8]
.L332:
	movs	r1, #11
	movs	r3, #192
	ldrsb	r1, [r6, r1]
	tst	r3, r1
	beq	.L334
	ldr	r3, .L379+16
	mov	r8, r3
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	beq	.L335
	cmp	r2, r1
	bne	.LCB2082
	b	.L372	@long jump
.LCB2082:
.L331:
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
.L334:
	movs	r0, #250
	ldrh	r3, [r4, #12]
	lsls	r3, r3, #18
	lsrs	r3, r3, #20
	adds	r3, r3, #1
	lsls	r0, r0, #4
	cmp	r3, r0
	bgt	.L374
.L338:
	lsls	r3, r3, #20
	lsrs	r3, r3, #18
	mov	r8, r3
	ldrh	r0, [r4, #12]
	ldr	r3, .L379+20
	ands	r0, r3
	mov	r3, r8
	orrs	r3, r0
	strh	r3, [r4, #12]
	ldr	r3, .L379+16
	mov	r8, r3
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	beq	.L335
	cmp	r2, r1
	beq	.L372
.L346:
	mov	r3, r8
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	bne	.LCB2140
	b	.L375	@long jump
.LCB2140:
.L347:
	movs	r3, #11
	ldrsb	r3, [r7, r3]
	cmp	r3, r1
	bne	.L331
	mov	r0, r8
	ldr	r3, .L379+24
	bl	.L5
	cmp	r0, #0
	bne	.L331
.L350:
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
	bcs	.L331
	adds	r3, r3, #1
	strb	r3, [r4, #11]
	lsrs	r3, r3, #8
	ands	r3, r1
	bics	r2, r1
	orrs	r2, r3
	strb	r2, [r4, #12]
	b	.L331
.L373:
	movs	r3, r1
	b	.L333
.L374:
	movs	r3, r0
	b	.L338
.L335:
	ldr	r3, .L379+24
	mov	r0, r8
	mov	r9, r3
	bl	.L5
	cmp	r0, #0
	bne	.L376
.L340:
	ldr	r3, .L379+28
	bl	.L5
	cmp	r0, #2
	beq	.L377
	movs	r2, #63
	ldr	r3, .L379+32
	ldrb	r1, [r3, #14]
	ands	r2, r1
	movs	r1, #0
.L343:
	ldrh	r3, [r3, #16]
	lsls	r3, r3, #22
	lsls	r2, r2, #8
	lsrs	r3, r3, #8
	orrs	r3, r2
	ldr	r0, .L379+36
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
	beq	.L378
	mov	r3, r8
	ldr	r3, [r3]
	ldrb	r0, [r3, #4]
.L345:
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
.L341:
	movs	r3, #192
	tst	r3, r1
	beq	.LCB2287
	b	.L331	@long jump
.LCB2287:
	b	.L346
.L372:
	ldr	r3, .L379+24
	mov	r9, r3
.L336:
	movs	r0, r7
	bl	.L9
	cmp	r0, #0
	beq	.L340
	movs	r1, #11
	ldrsb	r1, [r6, r1]
	b	.L341
.L376:
	movs	r1, #11
	movs	r3, #11
	ldrsb	r1, [r6, r1]
	ldrsb	r3, [r7, r3]
	cmp	r3, r1
	bne	.L341
	b	.L336
.L375:
	movs	r0, r7
	ldr	r3, .L379+24
	bl	.L5
	cmp	r0, #0
	bne	.LCB2322
	b	.L350	@long jump
.LCB2322:
	movs	r1, #11
	ldrsb	r1, [r6, r1]
	b	.L347
.L378:
	ldr	r3, [r7]
	ldrb	r0, [r3, #4]
	b	.L345
.L377:
	movs	r2, #63
	ldr	r3, .L379+40
	ldrb	r3, [r3, #17]
	movs	r1, #1
	ands	r2, r3
	ldr	r3, .L379+32
	b	.L343
.L380:
	.align	2
.L379:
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
	ldr	r3, .L432
	movs	r2, #36
	movs	r0, r7
	bl	.L5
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
	beq	.L382
	movs	r3, #81
	movs	r2, #72
	ldrb	r3, [r7, r3]
	adds	r3, r3, #12
	ldrh	r2, [r7, r2]
	lsls	r3, r3, #1
	adds	r3, r6, r3
	strh	r2, [r3, #6]
.L382:
	movs	r3, #111
	ldrsb	r1, [r7, r3]
	cmp	r1, #0
	blt	.L383
	movs	r0, r6
	ldr	r3, .L432+4
	bl	.L5
.L383:
	movs	r2, #115
	ldr	r0, [sp, #44]
	ldrb	r2, [r7, r2]
	ldrb	r3, [r6, #18]
	adds	r3, r3, r2
	movs	r2, r0
	strb	r3, [r6, #18]
	ldr	r1, .L432+8
	ldr	r3, [r7, #116]
	ands	r2, r1
	ands	r1, r3
	adds	r2, r2, r1
	ldr	r1, .L432+12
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
	ldr	r3, .L432+16
	bl	.L5
	movs	r0, r7
	ldr	r3, .L432+20
	bl	.L5
	cmp	r0, #0
	ble	.L384
	movs	r3, #80
	ldrb	r3, [r7, r3]
	adds	r3, r6, r3
	adds	r3, r3, #40
	strb	r0, [r3]
.L384:
	movs	r0, r6
	ldr	r3, .L432+24
	bl	.L5
	ldr	r3, [r6, #12]
	orrs	r3, r5
	str	r3, [r6, #12]
	ldr	r3, .L432+28
	ldr	r0, [r3]
	mov	r9, r3
	ldr	r2, .L432+32
	ldrh	r3, [r0, #2]
	mov	ip, r2
	cmp	r3, r2
	bne	.LCB2483
	b	.L381	@long jump
.LCB2483:
	ldr	r2, .L432+36
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	adds	r3, r3, #2
	mov	r8, r2
	cmp	r3, r2
	ble	.LCB2490
	b	.L427	@long jump
.LCB2490:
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
	b	.L390
.L388:
	adds	r2, r2, #1
	adds	r1, r1, #1
	cmp	r2, #72
	beq	.L428
.L390:
	ldrb	r0, [r4, r2]
	ldrb	r3, [r1]
	subs	r3, r3, r0
	lsls	r3, r3, #24
	lsrs	r0, r3, #24
	mov	fp, r0
	cmp	r3, #0
	beq	.L388
	ldr	r3, [sp]
	ldrh	r3, [r3, #2]
	cmp	r3, ip
	bne	.LCB2529
	b	.L381	@long jump
.LCB2529:
	adds	r3, r3, #2
	ldr	r0, [sp]
	cmp	r8, r3
	blt	.L427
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
	bne	.L390
.L428:
	movs	r4, r7
	mov	r7, r10
	ldr	r3, [r7]
	ldrb	r0, [r3, #4]
	ldr	r3, .L432+40
	bl	.L5
	mov	r10, r0
	cmp	r0, #0
	beq	.L391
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
	ldr	r2, .L432+32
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
	b	.L394
.L392:
	adds	r3, r3, #1
	cmp	r3, #17
	beq	.L429
.L394:
	mov	r2, ip
	ldrb	r1, [r0, r3]
	ldrb	r2, [r2, r3]
	subs	r2, r2, r1
	lsls	r2, r2, #24
	lsrs	r1, r2, #24
	cmp	r2, #0
	beq	.L392
	ldrh	r2, [r7, #2]
	cmp	r2, r10
	beq	.L381
	adds	r2, r2, #2
	cmp	r8, r2
	blt	.L430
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
	bne	.L394
.L429:
	ldr	r3, [sp, #4]
	mov	r7, fp
	mov	r9, r3
	ldr	r5, [sp]
.L391:
	ldrb	r3, [r6, #28]
	cmp	r3, #0
	beq	.L397
	movs	r3, #72
	ldrh	r0, [r7, r3]
	cmp	r0, #0
	bne	.L431
.L397:
	mov	r3, r9
	ldr	r0, [r3]
.L396:
	ldrh	r3, [r0, #2]
	ldr	r2, .L432+32
	cmp	r3, r2
	beq	.L381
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
	beq	.L381
	cmp	r1, #0
	beq	.L381
	adds	r3, r3, #4
	subs	r3, r3, r1
	strh	r3, [r0, #2]
	b	.L381
.L427:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
.L381:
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
.L430:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L381
.L431:
	ldr	r3, .L432+44
	bl	.L5
	ldr	r3, .L432+48
	movs	r7, r0
	ldrb	r0, [r6, #28]
	bl	.L5
	mov	r1, r9
	ldrb	r3, [r0, #6]
	subs	r3, r7, r3
	lsls	r3, r3, #24
	ldr	r0, [r1]
	lsrs	r2, r3, #24
	cmp	r3, #0
	beq	.L396
	ldrh	r3, [r0, #2]
	ldr	r1, .L432+32
	cmp	r3, r1
	beq	.L381
	adds	r3, r3, #2
	cmp	r8, r3
	blt	.L427
	strh	r3, [r0, #2]
	ldrh	r3, [r4, #2]
	adds	r3, r3, #2
	strh	r3, [r4, #2]
	movs	r3, #88
	lsls	r5, r5, #1
	adds	r4, r4, r5
	strb	r3, [r4, #6]
	strb	r2, [r4, #7]
	b	.L396
.L433:
	.align	2
.L432:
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
	bne	.L435
	ldr	r3, [r0, #4]
	ldrb	r3, [r3, #4]
	cmp	r3, #81
	beq	.LCB2784
	b	.L488	@long jump
.LCB2784:
.L435:
	movs	r3, #255
	ldr	r6, .L495
	strb	r3, [r5, #1]
	ldr	r0, [r6]
	mov	r9, r3
	ldr	r2, .L495+4
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	bne	.LCB2794
	b	.L434	@long jump
.LCB2794:
	ldr	r2, .L495+8
	adds	r3, r3, #5
	mov	fp, r2
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r3, r2
	ble	.LCB2801
	b	.L489	@long jump
.LCB2801:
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
.L440:
	ldr	r3, .L495+4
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
	b	.L446
.L444:
	adds	r2, r2, #1
	adds	r0, r0, #1
	cmp	r2, #72
	beq	.L490
.L446:
	ldrb	r6, [r4, r2]
	ldrb	r3, [r0]
	subs	r3, r3, r6
	lsls	r3, r3, #24
	lsrs	r6, r3, #24
	cmp	r3, #0
	beq	.L444
	ldrh	r3, [r1, #2]
	cmp	r3, ip
	beq	.L434
	adds	r3, r3, #2
	cmp	r3, r9
	bgt	.L487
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
	bne	.L446
.L490:
	ldr	r3, [r4]
	ldrb	r0, [r3, #4]
	ldr	r3, .L495+12
	bl	.L5
	mov	r6, r8
	mov	r9, r0
	cmp	r0, #0
	bne	.LCB2902
	b	.L447	@long jump
.LCB2902:
	ldr	r1, [sp, #4]
	add	r0, sp, #16
	bl	REW_applyBWLChanges
	movs	r2, #1
	add	r1, sp, #16
	mov	ip, r1
	rsbs	r2, r2, #0
	add	r2, r2, ip
	mov	ip, r2
	ldr	r2, .L495+4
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
	b	.L450
.L448:
	adds	r3, r3, #1
	cmp	r3, #17
	bne	.LCB2932
	b	.L491	@long jump
.LCB2932:
.L450:
	mov	r2, ip
	ldrb	r1, [r0, r3]
	ldrb	r2, [r2, r3]
	subs	r2, r2, r1
	lsls	r2, r2, #24
	lsrs	r1, r2, #24
	cmp	r2, #0
	beq	.L448
	ldrh	r2, [r4, #2]
	cmp	r2, r9
	beq	.L434
	ldr	r6, [sp, #8]
	adds	r2, r2, #2
	cmp	r2, r6
	ble	.LCB2949
	b	.L492	@long jump
.LCB2949:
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
	b	.L448
.L487:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
.L434:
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
.L488:
	movs	r3, #64
	rsbs	r3, r3, #0
	orrs	r3, r1
	strb	r3, [r5, #1]
	ldr	r3, .L495+16
	bl	.L5
	movs	r3, r0
	ldr	r6, .L495
	ldr	r2, [r6]
	mov	r9, r0
	adds	r3, r3, #2
	ldrh	r1, [r2, #2]
	ldr	r0, .L495+4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r1, r0
	beq	.L434
	ldr	r0, .L495+8
	adds	r1, r1, r3
	mov	fp, r0
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r1, r0
	bgt	.L493
	strh	r1, [r2, #2]
	ldrh	r1, [r5, #2]
	adds	r3, r3, r1
	strh	r3, [r5, #2]
	mov	r3, r9
	cmp	r3, #0
	ble	.L442
	ldr	r3, .L495+20
	mov	r10, r3
	ldr	r3, .L495+24
	str	r3, [sp]
	movs	r3, r6
	mov	r6, r9
	mov	r9, r3
	str	r5, [sp, #144]
.L439:
	movs	r1, r7
	movs	r0, r4
	bl	.L8
	subs	r5, r0, #0
	beq	.L441
	ldr	r3, [r4]
	ldrb	r1, [r3, #4]
	ldr	r3, [sp]
	bl	.L5
	mov	r2, r8
	adds	r5, r5, r0
	adds	r5, r5, #50
	ldrb	r3, [r5]
	strb	r3, [r2, r7]
.L441:
	adds	r7, r7, #1
	cmp	r6, r7
	bne	.L439
	mov	r3, r9
	mov	r9, r6
	movs	r6, r3
	ldr	r5, [sp, #144]
.L442:
	mov	r2, r8
	add	r2, r2, r9
	str	r2, [sp]
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	add	r7, sp, #32
	strb	r3, [r2, #1]
	movs	r1, r7
	ldr	r2, .L495+28
	ldr	r3, .L495+32
	movs	r0, r4
	bl	.L5
	ldr	r3, [r7, #12]
	ldr	r2, [sp, #8]
	orrs	r2, r3
	movs	r3, r2
	ldr	r2, .L495+36
	ands	r3, r2
	str	r3, [r7, #12]
	movs	r3, #0
	strb	r3, [r7, #28]
	b	.L440
.L491:
	mov	r6, r10
	ldr	r4, [sp, #12]
.L447:
	ldrb	r3, [r4, #28]
	cmp	r3, #0
	beq	.L453
	movs	r3, #72
	ldr	r2, [sp, #4]
	ldrh	r0, [r2, r3]
	cmp	r0, #0
	bne	.L494
.L453:
	ldr	r1, [r6]
.L452:
	ldrh	r2, [r1, #2]
	ldr	r3, .L495+4
	cmp	r2, r3
	bne	.LCB3103
	b	.L434	@long jump
.LCB3103:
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
	bne	.LCB3120
	b	.L434	@long jump
.LCB3120:
	cmp	r4, #0
	bne	.LCB3125
	b	.L434	@long jump
.LCB3125:
	adds	r2, r2, #4
	subs	r2, r2, r4
	strh	r2, [r1, #2]
	b	.L434
.L489:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L434
.L493:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L434
.L492:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
	b	.L434
.L494:
	ldr	r3, .L495+40
	bl	.L5
	mov	r9, r0
	ldr	r3, .L495+44
	ldrb	r0, [r4, #28]
	bl	.L5
	mov	r2, r9
	ldrb	r3, [r0, #6]
	subs	r3, r2, r3
	lsls	r3, r3, #24
	ldr	r1, [r6]
	lsrs	r2, r3, #24
	cmp	r3, #0
	beq	.L452
	ldrh	r3, [r1, #2]
	ldr	r0, .L495+4
	cmp	r3, r0
	bne	.LCB3172
	b	.L434	@long jump
.LCB3172:
	mov	r0, fp
	adds	r3, r3, #2
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r3, r0
	ble	.LCB3178
	b	.L487	@long jump
.LCB3178:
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
	b	.L452
.L496:
	.align	2
.L495:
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
	ldr	r7, .L521
	ldr	r3, [r7]
	mov	r10, r3
	ldr	r3, .L521+4
	ldr	r4, .L521+8
	ldrsb	r0, [r3, r0]
	sub	sp, sp, #12
	mov	r8, r3
	bl	.L247
	movs	r5, r0
	movs	r0, #11
	ldr	r3, .L521+12
	ldrsb	r0, [r3, r0]
	mov	r9, r3
	bl	.L247
	ldr	r1, [r7]
	ldr	r2, .L521+16
	ldrh	r3, [r1, #2]
	movs	r6, r0
	cmp	r3, r2
	beq	.L497
	ldr	r4, .L521+20
	adds	r2, r3, #4
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	cmp	r2, r4
	bgt	.L519
	cmp	r3, #0
	beq	.L510
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L501:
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
	bne	.L502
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
.L503:
	ldr	r1, [r7]
	ldr	r2, .L521+16
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	beq	.L497
	adds	r2, r3, #4
	cmp	r4, r2
	blt	.L519
	cmp	r3, #0
	beq	.L511
	adds	r5, r1, r3
	movs	r3, #4
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	strh	r3, [r5, #2]
	mov	r8, r3
	strh	r2, [r1, #2]
	cmp	r6, #0
	beq	.L507
.L520:
	subs	r3, r3, #2
	strb	r3, [r5]
	mov	r3, r9
	ldrb	r3, [r3, #19]
	lsls	r3, r3, #24
	str	r5, [sp]
	asrs	r3, r3, #24
	beq	.LCB3310
	b	.L508	@long jump
.LCB3310:
	mov	r3, r10
	movs	r2, #5
	mov	r1, r9
	movs	r0, r6
	bl	REW_storeCombatDataDead
.L497:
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
.L510:
	movs	r2, #8
	movs	r3, #4
	b	.L501
.L502:
	str	r3, [sp]
	movs	r2, #3
	mov	r3, r10
	mov	r1, r8
	movs	r0, r5
	bl	REW_storeCombatData
	b	.L503
.L519:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
	b	.L497
.L511:
	movs	r3, #4
	movs	r2, #8
	adds	r5, r1, r3
	movs	r3, #4
	strh	r3, [r5, #2]
	mov	r8, r3
	strh	r2, [r1, #2]
	cmp	r6, #0
	bne	.L520
.L507:
	mov	r3, r9
	movs	r1, #17
	movs	r0, #16
	ldrsb	r1, [r3, r1]
	ldrsb	r0, [r3, r0]
	ldr	r3, .L521+24
	bl	.L5
	movs	r3, #65
	strh	r3, [r5]
	mov	r3, r9
	ldr	r2, .L521+28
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
	ldr	r3, .L521+16
	ldrh	r2, [r1, #2]
	mov	fp, r3
	cmp	r2, r3
	beq	.L497
	adds	r7, r2, #4
	cmp	r4, r7
	blt	.L519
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
	beq	.L497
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
	beq	.L497
	cmp	r5, #0
	beq	.L497
	adds	r2, r2, #8
	subs	r2, r2, r5
	strh	r2, [r1, #2]
	b	.L497
.L508:
	mov	r3, r10
	movs	r2, #0
	mov	r1, r9
	movs	r0, r6
	bl	REW_storeCombatData
	b	.L497
.L522:
	.align	2
.L521:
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
	ldr	r2, .L539
	lsls	r1, r3, #6
	movs	r5, r0
	strb	r1, [r2, #15]
	lsls	r3, r3, #27
	bpl	.L524
	ldrh	r3, [r2, #16]
	subs	r3, r3, #1
	strh	r3, [r2, #16]
.L524:
	ldrh	r3, [r5, #2]
	cmp	r3, #4
	bls	.L523
	movs	r3, #2
	movs	r4, #0
	mov	r8, r3
	ldr	r6, .L539+4
	adds	r7, r5, #4
.L527:
	ldrb	r0, [r7, r4]
	bl	.L11
	cmp	r0, #0
	beq	.L526
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L526
	mov	r2, r8
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
.L526:
	ldrh	r3, [r5, #2]
	adds	r4, r4, #1
	subs	r3, r3, #4
	cmp	r3, r4
	bgt	.L527
.L523:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L540:
	.align	2
.L539:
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
	ldr	r1, .L557
	lsls	r2, r3, #4
	bics	r2, r0
	strb	r2, [r1, #15]
	lsls	r3, r3, #27
	bpl	.L542
	ldrh	r3, [r1, #16]
	adds	r3, r3, #1
	strh	r3, [r1, #16]
.L542:
	ldrh	r3, [r5, #2]
	cmp	r3, #4
	bls	.L541
	movs	r3, #66
	movs	r4, #0
	mov	r8, r3
	ldr	r6, .L557+4
	adds	r7, r5, #4
.L545:
	ldrb	r0, [r7, r4]
	bl	.L11
	cmp	r0, #0
	beq	.L544
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L544
	mov	r2, r8
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
.L544:
	ldrh	r3, [r5, #2]
	adds	r4, r4, #1
	subs	r3, r3, #4
	cmp	r3, r4
	bgt	.L545
.L541:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L558:
	.align	2
.L557:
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
	beq	.L562
	cmp	r0, #128
	bne	.L564
	movs	r0, #64
	movs	r5, #64
.L560:
	ldr	r3, .L565
	bl	.L5
	cmp	r0, #0
	bne	.L561
	movs	r3, #1
	strb	r3, [r4]
.L561:
	@ sp needed
	movs	r0, r5
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
.L564:
	ldrb	r3, [r1]
	adds	r3, r3, #1
	movs	r0, #0
	movs	r5, #0
	strb	r3, [r1]
	b	.L560
.L562:
	movs	r0, #128
	movs	r5, #128
	b	.L560
.L566:
	.align	2
.L565:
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
	ldr	r6, .L603
	ldrb	r5, [r6, #15]
	sub	sp, sp, #12
	cmp	r5, #0
	bne	.LCB3678
	b	.L580	@long jump
.LCB3678:
	cmp	r5, #128
	beq	.LCB3680
	b	.L599	@long jump
.LCB3680:
	movs	r0, #64
	movs	r5, #0
	movs	r7, #64
.L568:
	ldr	r3, .L603+4
	bl	.L5
	ldr	r3, .L603+8
	ldr	r1, [r3]
	mov	fp, r3
	ldr	r2, .L603+12
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	beq	.L567
	ldr	r2, .L603+16
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	movs	r4, r2
	str	r2, [sp, #4]
	adds	r2, r3, #4
	cmp	r2, r4
	ble	.LCB3702
	b	.L600	@long jump
.LCB3702:
	cmp	r3, #0
	bne	.LCB3704
	b	.L582	@long jump
.LCB3704:
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L572:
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
	bne	.L573
	ldrb	r3, [r2, #1]
	movs	r2, #32
	orrs	r3, r2
	mov	r2, r8
	strb	r3, [r2, #1]
.L573:
	movs	r3, #0
	mov	r10, r3
	adds	r3, r3, #2
	movs	r5, #1
	mov	r9, r3
	ldr	r7, .L603+20
	b	.L579
.L574:
	adds	r5, r5, #1
	cmp	r5, #64
	beq	.L601
.L577:
	ldrb	r4, [r6, #15]
.L579:
	adds	r4, r4, r5
	movs	r0, r4
	bl	.L7
	cmp	r0, #0
	beq	.L574
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L574
	mov	r2, r9
	ldr	r3, [r0, #12]
	tst	r3, r2
	beq	.L574
	mov	r3, fp
	ldr	r2, [r3]
	ldr	r1, .L603+12
	ldrh	r3, [r2, #2]
	cmp	r3, r1
	beq	.L567
	ldr	r1, [sp, #4]
	cmp	r1, r3
	ble	.L602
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
	bne	.L577
.L601:
	mov	r3, fp
	ldr	r4, [r3]
	ldr	r2, .L603+12
	ldrh	r3, [r4, #2]
	cmp	r3, r2
	beq	.L567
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
	beq	.L567
	cmp	r1, #0
	beq	.L567
	adds	r3, r3, #4
	subs	r3, r3, r1
	strh	r3, [r4, #2]
	b	.L567
.L599:
	movs	r0, #0
	movs	r5, #1
	movs	r7, #0
	b	.L568
.L602:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
.L567:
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
.L582:
	movs	r2, #8
	movs	r3, #4
	b	.L572
.L580:
	movs	r0, #128
	movs	r7, #128
	b	.L568
.L600:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
	b	.L567
.L604:
	.align	2
.L603:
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
	ldr	r3, .L652
	ldrh	r2, [r3, #16]
	sub	sp, sp, #52
	cmp	r2, #1
	bne	.LCB3897
	b	.L605	@long jump
.LCB3897:
	ldrb	r3, [r3, #20]
	cmp	r3, #127
	bls	.LCB3900
	b	.L605	@long jump
.LCB3900:
	movs	r3, #0
	str	r3, [sp, #12]
	adds	r3, r3, #1
	mov	fp, r3
	ldr	r3, .L652+4
	mov	r9, r3
	ldr	r3, .L652+8
	str	r3, [sp, #36]
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	mov	r6, fp
	mov	r10, r9
	str	r3, [sp, #44]
	str	r3, [sp, #40]
	b	.L626
.L623:
	adds	r6, r6, #1
	cmp	r6, #64
	bne	.LCB3921
	b	.L605	@long jump
.LCB3921:
.L626:
	movs	r0, r6
	bl	.L8
	subs	r4, r0, #0
	beq	.L623
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L623
	ldr	r3, [r0, #12]
	ldr	r7, .L652+12
	tst	r3, r7
	bne	.L623
	ldr	r3, .L652+16
	str	r3, [sp, #8]
	bl	.L5
	cmp	r0, #4
	bgt	.L623
	movs	r0, r4
	ldr	r3, .L652+20
	bl	.L5
	mov	fp, r0
	cmp	r0, #0
	bgt	.LCB3947
	b	.L610	@long jump
.LCB3947:
	movs	r3, #0
	str	r3, [sp, #16]
	ldr	r3, .L652+24
	mov	r8, r3
	movs	r3, #192
	mov	r9, r3
	ldr	r3, .L652+28
	str	r6, [sp, #24]
	movs	r5, #0
	mov	r6, r8
	str	r3, [sp, #20]
	b	.L622
.L650:
	cmp	r3, #1
	bne	.L613
	ldr	r3, [r4, #12]
	orrs	r1, r3
	lsls	r1, r1, #26
	bpl	.L616
.L613:
	adds	r5, r5, #1
	cmp	fp, r5
	bne	.LCB3974
	b	.L649	@long jump
.LCB3974:
.L622:
	movs	r1, r5
	movs	r0, r4
	bl	.L11
	cmp	r0, #0
	beq	.L613
	ldr	r1, [r0, #12]
	tst	r1, r7
	bne	.L613
	movs	r3, #11
	ldrsb	r3, [r0, r3]
	mov	ip, r3
	mov	r3, r9
	mov	r2, ip
	tst	r3, r2
	bne	.L613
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
	bne	.L650
	ldrb	r3, [r4, #27]
	cmp	ip, r3
	bne	.L613
.L616:
	ldr	r3, [sp, #8]
	bl	.L5
	cmp	r0, #4
	bgt	.L613
	movs	r3, #50
	mov	r8, r3
	add	r8, r8, r4
	mov	r3, r8
	ldrb	r3, [r3, r5]
	ldr	r2, [sp, #20]
	movs	r1, r5
	movs	r0, r4
	str	r3, [sp, #4]
	bl	.L654
	mov	r2, r8
	ldrb	r3, [r2, r5]
	mov	r8, r3
	ldr	r3, [sp, #4]
	cmp	r3, r8
	beq	.L613
	ldr	r3, .L652+32
	ldr	r0, [sp, #12]
	ldr	r1, [r3]
	ldrh	r3, [r1, #2]
	cmp	r0, #0
	bne	.L617
	ldr	r0, .L652+36
	cmp	r3, r0
	beq	.L605
	adds	r2, r3, #6
	mov	ip, r2
	ldr	r2, [sp, #40]
	ldr	r0, [sp, #36]
	cmp	ip, r2
	bgt	.L648
	cmp	r3, #0
	beq	.L651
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
.L617:
	ldr	r0, .L652+36
	cmp	r3, r0
	beq	.L605
	ldr	r0, .L652+8
.L620:
	lsls	r0, r0, #16
	adds	r3, r3, #2
	lsrs	r0, r0, #16
	cmp	r3, r0
	bgt	.L648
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
	beq	.LCB4109
	b	.L622	@long jump
.LCB4109:
.L649:
	ldr	r6, [sp, #24]
.L610:
	ldr	r3, [sp, #12]
	cmp	r3, #0
	bne	.LCB4116
	b	.L623	@long jump
.LCB4116:
	movs	r3, #66
	ldr	r2, [sp, #28]
	strb	r3, [r2]
	strb	r6, [r2, #1]
	ldr	r2, [sp, #32]
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	strb	r3, [r2, #1]
	ldr	r3, .L652+32
	ldr	r1, [r3]
	ldr	r2, .L652+36
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	bne	.LCB4131
	b	.L623	@long jump
.LCB4131:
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
	bne	.LCB4146
	b	.L623	@long jump
.LCB4146:
	cmp	r0, #0
	bne	.LCB4151
	b	.L623	@long jump
.LCB4151:
	adds	r3, r3, #4
	subs	r3, r3, r0
	adds	r6, r6, #1
	strh	r3, [r1, #2]
	cmp	r6, #64
	beq	.LCB4157
	b	.L626	@long jump
.LCB4157:
.L605:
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
.L648:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
	b	.L605
.L651:
	adds	r3, r1, #4
	movs	r2, r3
	str	r3, [sp, #28]
	movs	r3, #6
	strh	r3, [r2, #2]
	adds	r3, r2, #4
	str	r3, [sp, #32]
	movs	r3, #10
	b	.L620
.L653:
	.align	2
.L652:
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
	ldr	r3, .L666
	ldr	r4, [r3]
	movs	r3, #0
	push	{r6, r7, lr}
	ldr	r5, .L666+4
	sub	sp, sp, #8
	ldrb	r6, [r5, #15]
	movs	r1, r4
	str	r3, [sp, #4]
	ldr	r2, .L666+8
	ldr	r3, .L666+12
	add	r0, sp, #4
	bl	.L5
	ldrb	r5, [r5, #15]
	adds	r6, r6, #64
	adds	r5, r5, #1
	cmp	r6, r5
	ble	.L656
	lsls	r3, r5, #3
	adds	r4, r4, r3
	ldr	r3, .L666+16
	mov	r9, r3
	movs	r3, #19
	mov	r10, r3
	adds	r3, r3, #29
	mov	r8, r3
	movs	r7, #49
.L658:
	movs	r0, r5
	bl	.L9
	cmp	r0, #0
	beq	.L657
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L657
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
.L657:
	adds	r5, r5, #1
	adds	r4, r4, #8
	cmp	r6, r5
	bgt	.L658
.L656:
	ldr	r3, .L666+20
	bl	.L5
	add	sp, sp, #8
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L667:
	.align	2
.L666:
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
	ldr	r3, .L702
	ldr	r3, [r3]
	sub	sp, sp, #36
	str	r3, [sp, #24]
	ldr	r3, .L702+4
	ldrb	r7, [r3, #15]
	ldr	r3, .L702+8
	str	r3, [sp, #12]
	ldr	r3, .L702+12
	str	r3, [sp, #20]
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	str	r3, [sp, #16]
	str	r3, [sp, #28]
	adds	r7, r7, #1
.L682:
	movs	r0, r7
	ldr	r3, [sp, #12]
	bl	.L5
	cmp	r0, #0
	beq	.L669
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L669
	ldr	r3, .L702+16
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
	ldr	r2, .L702+20
	mov	fp, r2
	ldr	r2, .L702+12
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
.L679:
	mov	r1, ip
	ldrb	r2, [r3]
	ldrb	r4, [r3, #1]
	ldrb	r1, [r1, r2]
	cmp	r1, r4
	beq	.L670
	ldrh	r2, [r7, #2]
	cmp	r0, #0
	bne	.L671
	cmp	r2, fp
	beq	.L668
	ldr	r0, [sp, #20]
	str	r0, [sp, #4]
	ldr	r0, [sp, #16]
	adds	r5, r2, #6
	cmp	r5, r0
	bgt	.L700
	cmp	r2, #0
	bne	.L675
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
	bgt	.L700
.L678:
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
.L670:
	ldr	r2, [sp]
	adds	r3, r3, #2
	cmp	r2, r3
	bne	.L679
	movs	r3, r7
	mov	r7, r8
	mov	r8, r0
	mov	r0, ip
	mov	ip, r3
	mov	r3, r8
	mov	r4, r9
	mov	r6, r10
	cmp	r3, #0
	bne	.L701
.L669:
	subs	r6, r6, #1
	adds	r7, r7, #1
	cmp	r6, #0
	bne	.L682
.L668:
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
.L675:
	movs	r0, r2
	lsls	r5, r5, #16
	lsrs	r2, r5, #16
	adds	r5, r7, r0
	movs	r0, #6
	strh	r0, [r5, #2]
	adds	r0, r5, #4
	mov	r9, r0
	strh	r2, [r7, #2]
.L671:
	cmp	r2, fp
	beq	.L668
	ldr	r0, [sp, #8]
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	adds	r2, r2, #2
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r2, r0
	ble	.L678
.L700:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L668
.L701:
	movs	r3, #66
	strb	r7, [r5, #1]
	strb	r3, [r5]
	ldrb	r3, [r0, #16]
	strb	r3, [r4]
	ldrb	r3, [r0, #17]
	strb	r3, [r4, #1]
	mov	r3, ip
	ldr	r2, .L702+20
	ldrh	r3, [r3, #2]
	mov	fp, r3
	cmp	r3, r2
	beq	.L669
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
	beq	.L669
	mov	r3, r9
	cmp	r3, #0
	beq	.L669
	mov	r3, fp
	mov	r2, r9
	adds	r3, r3, #4
	subs	r3, r3, r2
	mov	r2, ip
	strh	r3, [r2, #2]
	b	.L669
.L703:
	.align	2
.L702:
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
	ldr	r2, .L715
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	movs	r5, r0
	ldrb	r0, [r3, r2]
	ldr	r3, .L715+4
	bl	.L5
	subs	r4, r0, #0
	beq	.L704
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L704
	movs	r2, #2
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
	ldrb	r3, [r5, #1]
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r0, r3
	ldrh	r0, [r3, #6]
	ldr	r3, .L715+8
	bl	.L5
	lsls	r0, r0, #28
	bpl	.L714
.L706:
	movs	r1, #5
	movs	r0, #4
	ldrsb	r1, [r5, r1]
	ldr	r3, .L715+12
	ldrsb	r0, [r5, r0]
	bl	.L5
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L715+16
	lsrs	r0, r0, #16
	bl	.L5
.L704:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L714:
	ldrb	r3, [r5, #1]
	lsls	r3, r3, #1
	adds	r4, r4, r3
	ldrh	r3, [r4, #30]
	adds	r3, r3, #1
	adds	r3, r3, #255
	strh	r3, [r4, #30]
	b	.L706
.L716:
	.align	2
.L715:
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
	bl	.L5
	subs	r4, r0, #0
	beq	.L717
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L717
	movs	r2, #2
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
	ldrb	r3, [r5, #1]
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r0, r3
	ldrh	r0, [r3, #6]
	ldr	r3, .L728+8
	bl	.L5
	lsls	r0, r0, #28
	bpl	.L727
.L719:
	movs	r1, #5
	movs	r0, #4
	ldrsb	r1, [r5, r1]
	ldr	r3, .L728+12
	ldrsb	r0, [r5, r0]
	bl	.L5
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L728+16
	lsrs	r0, r0, #16
	bl	.L5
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
	subs	r3, r3, #1
	subs	r3, r3, #255
	strh	r3, [r4, #30]
	b	.L719
.L729:
	.align	2
.L728:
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
	ldr	r3, .L747
	ldr	r4, [r3]
	ldr	r6, .L747+4
	ldrh	r1, [r4, #2]
	cmp	r1, r6
	beq	.L730
	ldr	r3, .L747+8
	adds	r2, r1, #6
	lsls	r3, r3, #16
	lsrs	r5, r3, #16
	cmp	r2, r5
	bgt	.L745
	cmp	r1, #0
	beq	.L735
	movs	r7, #6
	lsls	r2, r2, #16
	lsrs	r3, r2, #16
	adds	r2, r4, r1
	strh	r7, [r2, #2]
	adds	r7, r7, #14
	strh	r3, [r4, #2]
	strb	r0, [r2, #1]
	strb	r7, [r2]
	ldr	r0, .L747+12
	ldr	r0, [r0]
	ldrh	r0, [r0, #16]
	strh	r0, [r2, #4]
	cmp	r3, r6
	beq	.L730
.L737:
	movs	r0, #3
	ands	r0, r3
	subs	r2, r3, r0
	adds	r2, r2, #4
	asrs	r3, r5, #31
	lsrs	r6, r2, #31
	cmp	r5, r2
	adcs	r3, r3, r6
	lsls	r3, r3, #24
	beq	.L730
	cmp	r0, #0
	bne	.L746
.L730:
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L735:
	movs	r2, #6
	strh	r2, [r4, #6]
	adds	r2, r2, #4
	strh	r2, [r4, #2]
	adds	r2, r2, #10
	strb	r2, [r4, #4]
	strb	r0, [r4, #5]
	ldr	r2, .L747+12
	ldr	r2, [r2]
	ldrh	r2, [r2, #16]
	movs	r3, #10
	movs	r1, #4
	strh	r2, [r4, #8]
	b	.L737
.L746:
	adds	r1, r1, #10
	subs	r1, r1, r0
	strh	r1, [r4, #2]
	b	.L730
.L745:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
	b	.L730
.L748:
	.align	2
.L747:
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
	ldr	r2, .L757
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L757+4
	bl	.L5
	cmp	r0, #0
	beq	.L749
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L749
	movs	r2, #66
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
.L749:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L758:
	.align	2
.L757:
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
	ldr	r2, .L767
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L767+4
	bl	.L5
	cmp	r0, #0
	beq	.L759
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L759
	movs	r2, #66
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
.L759:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L768:
	.align	2
.L767:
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
	ldr	r3, .L797
	ldr	r7, [r3]
	mov	ip, r1
	ldrh	r1, [r7, #2]
	mov	r8, r0
	adds	r3, r7, #4
	cmp	r1, #0
	beq	.L792
	movs	r4, #3
	ldr	r5, .L797+4
	adds	r6, r7, r1
.L773:
	subs	r2, r3, #0
	beq	.L795
.L778:
	ldrb	r3, [r2]
	ldrsb	r3, [r5, r3]
	cmp	r3, #0
	bne	.L769
	movs	r0, r4
	ldrh	r3, [r2, #2]
	ands	r0, r3
	tst	r4, r3
	beq	.L776
	adds	r3, r3, #4
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L776:
	adds	r2, r2, r3
	movs	r3, #0
	cmp	r2, r6
	bcs	.L773
	cmp	r2, #0
	bne	.L778
.L795:
	ldr	r5, .L797+8
	cmp	r1, r5
	beq	.L769
	ldr	r2, .L797+12
	adds	r3, r1, #6
	lsls	r4, r2, #16
	lsrs	r4, r4, #16
	cmp	r3, r4
	bgt	.L771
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
	beq	.L769
.L780:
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
	beq	.L769
	cmp	r4, #0
	bne	.L796
.L769:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L792:
	ldr	r2, .L797+12
	lsls	r1, r2, #16
	lsrs	r1, r1, #16
	cmp	r1, #5
	ble	.L771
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
	b	.L780
.L796:
	adds	r1, r1, #10
	subs	r1, r1, r4
	strh	r1, [r7, #2]
	b	.L769
.L771:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L769
.L798:
	.align	2
.L797:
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
	ldr	r3, .L807
	ldrb	r0, [r0, #1]
	bl	.L5
	cmp	r0, #0
	beq	.L799
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L799
	ldr	r3, .L807+4
	bl	.L5
.L799:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L808:
	.align	2
.L807:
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
	ldr	r3, .L810
	@ sp needed
	adds	r0, r0, #4
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L811:
	.align	2
.L810:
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
	ldr	r7, .L825
	ldr	r2, [r7]
	movs	r4, r0
	ldrh	r5, [r2, #2]
	movs	r0, r1
	cmp	r4, #0
	beq	.L812
	cmp	r5, #0
	beq	.L812
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L812
	ldr	r3, .L825+4
	adds	r1, r5, r3
	cmp	r1, #0
	beq	.L812
	movs	r1, r5
	ldr	r6, .L825+8
	adds	r1, r1, #24
	lsls	r6, r6, #16
	lsrs	r6, r6, #16
	cmp	r1, r6
	bgt	.L824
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
	ldr	r3, .L825+12
	bl	.L5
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
	ldr	r2, .L825+16
	ldrh	r3, [r4, #2]
	cmp	r3, r2
	beq	.L812
	movs	r0, #3
	ands	r0, r3
	subs	r1, r3, r0
	adds	r1, r1, #4
	asrs	r2, r6, #31
	lsrs	r5, r1, #31
	cmp	r6, r1
	adcs	r2, r2, r5
	lsls	r2, r2, #24
	beq	.L812
	cmp	r0, #0
	beq	.L812
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r4, #2]
.L812:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L824:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L812
.L826:
	.align	2
.L825:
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
	ldr	r6, .L877
	ldr	r2, [r6]
	ldrh	r1, [r2, #2]
	cmp	r1, #0
	bne	.L875
.L827:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L875:
	movs	r0, #3
	adds	r4, r2, #4
.L831:
	cmp	r4, #0
	beq	.L827
	ldrb	r3, [r4]
	cmp	r3, #67
	beq	.L876
	movs	r5, r0
	ldrh	r3, [r4, #2]
	ands	r5, r3
	tst	r0, r3
	beq	.L830
	adds	r3, r3, #4
	subs	r3, r3, r5
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L830:
	adds	r4, r4, r3
	adds	r3, r2, r1
	cmp	r4, r3
	bcc	.L831
	b	.L827
.L876:
	movs	r5, #3
	ldr	r7, .L877+4
.L840:
	ldrb	r0, [r4, #1]
	bl	.L7
	cmp	r0, #0
	beq	.L834
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L834
	movs	r3, #68
	movs	r2, #63
	strb	r3, [r4]
	ldrb	r3, [r0, #17]
	ldrb	r1, [r0, #16]
	ands	r3, r2
	lsls	r3, r3, #6
	ands	r2, r1
	orrs	r3, r2
	ldr	r1, .L877+8
	ldr	r2, [r4, #8]
	ands	r2, r1
	orrs	r3, r2
	str	r3, [r4, #8]
	movs	r3, #0
	str	r3, [r4, #12]
.L834:
	movs	r1, r5
	ldrh	r3, [r4, #2]
	ldr	r2, [r6]
	ands	r1, r3
	tst	r5, r3
	beq	.L835
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L835:
	adds	r4, r4, r3
	ldrh	r3, [r2, #2]
	adds	r2, r2, r3
	cmp	r4, r2
	sbcs	r1, r1, r1
	ands	r4, r1
	cmp	r3, #0
	beq	.L827
.L839:
	cmp	r4, #0
	beq	.L827
	ldrb	r3, [r4]
	cmp	r3, #67
	beq	.L840
	movs	r1, r5
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r5, r3
	beq	.L838
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L838:
	adds	r4, r4, r3
	cmp	r2, r4
	bhi	.L839
	b	.L827
.L878:
	.align	2
.L877:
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
	ldr	r5, .L887
	ldrsb	r3, [r0, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r6, [r3, r2]
	movs	r4, r0
	lsls	r0, r6, #24
	ldr	r3, .L887+4
	asrs	r0, r0, #24
	bl	.L5
	cmp	r0, #0
	beq	.L879
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L879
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
	ldr	r3, .L887+8
	bl	.L5
.L879:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L888:
	.align	2
.L887:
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
	ldr	r5, .L897
	ldrsb	r3, [r0, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r6, [r3, r2]
	movs	r4, r0
	lsls	r0, r6, #24
	ldr	r3, .L897+4
	asrs	r0, r0, #24
	bl	.L5
	cmp	r0, #0
	beq	.L889
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L889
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
	ldr	r3, .L897+8
	bl	.L5
.L889:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L898:
	.align	2
.L897:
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
	bne	.L912
	cmp	r1, r3
	bne	.L912
.L899:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L912:
	ldr	r4, .L931
	ldr	r7, [r4]
	ldrh	r6, [r7, #2]
	cmp	r6, #0
	beq	.L902
	movs	r3, #3
	mov	ip, r3
	adds	r5, r7, #4
.L905:
	cmp	r5, #0
	beq	.L906
	ldrb	r4, [r5]
	cmp	r4, #75
	beq	.L899
	mov	r3, ip
	ldrh	r4, [r5, #2]
	ands	r3, r4
	mov	r8, r3
	mov	r3, ip
	tst	r3, r4
	beq	.L904
	mov	r3, r8
	adds	r4, r4, #4
	subs	r4, r4, r3
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
.L904:
	adds	r5, r5, r4
	adds	r4, r7, r6
	cmp	r5, r4
	bcc	.L905
.L906:
	ldr	r5, .L931+4
	cmp	r6, r5
	beq	.L899
	ldr	r4, .L931+8
	lsls	r4, r4, #16
	lsrs	r3, r4, #16
	movs	r4, r6
	adds	r4, r4, #8
	mov	r8, r3
	cmp	r3, r4
	blt	.L908
	lsls	r4, r4, #16
	lsrs	r3, r4, #16
	mov	ip, r3
	movs	r3, #8
	adds	r4, r7, r6
	strh	r3, [r4, #2]
	mov	r3, ip
	strh	r3, [r7, #2]
	movs	r3, #75
	strb	r3, [r4]
	mov	r3, r10
	strb	r0, [r4, #4]
	strb	r1, [r4, #5]
	strb	r2, [r4, #6]
	strb	r3, [r4, #7]
	cmp	ip, r5
	beq	.L899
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
	beq	.L899
	cmp	r3, #0
	beq	.L899
	adds	r6, r6, #12
	subs	r6, r6, r3
	strh	r6, [r7, #2]
	b	.L899
.L902:
	ldr	r4, .L931+8
	ldr	r5, .L931+12
	tst	r4, r5
	beq	.L908
	movs	r5, #8
	mov	r3, r10
	strh	r5, [r7, #6]
	adds	r5, r5, #4
	strh	r5, [r7, #2]
	adds	r5, r5, #63
	strb	r5, [r7, #4]
	strb	r0, [r7, #8]
	strb	r1, [r7, #9]
	strb	r2, [r7, #10]
	strb	r3, [r7, #11]
	b	.L899
.L908:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L899
.L932:
	.align	2
.L931:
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
	ldr	r1, .L993
	ldr	r1, [r1]
	ldrh	r5, [r1, #2]
	movs	r6, r0
	mov	r10, r1
	cmp	r5, #0
	beq	.L933
	cmp	r0, r2
	bne	.L956
	cmp	r7, r3
	bne	.L956
.L933:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L956:
	mov	r3, r10
	adds	r3, r3, #4
	mov	ip, r3
	movs	r2, #3
.L938:
	mov	r3, ip
	cmp	r3, #0
	beq	.L933
	ldrb	r3, [r3]
	cmp	r3, #75
	beq	.L991
	mov	r3, ip
	movs	r1, r2
	ldrh	r3, [r3, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L937
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L937:
	add	ip, ip, r3
	mov	r3, r10
	adds	r3, r3, r5
	cmp	ip, r3
	bcc	.L938
	b	.L933
.L991:
	mov	r2, r10
	adds	r2, r2, r5
	mov	r3, ip
	movs	r4, #2
	movs	r1, #3
	mov	r8, r2
.L942:
	cmp	r3, #0
	beq	.L943
	ldrb	r2, [r3]
	bics	r2, r4
	cmp	r2, #69
	beq	.L992
	movs	r0, r1
	ldrh	r2, [r3, #2]
	ands	r0, r2
	tst	r1, r2
	beq	.L941
	adds	r2, r2, #4
	subs	r2, r2, r0
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L941:
	adds	r3, r3, r2
	cmp	r3, r8
	bcc	.L942
.L943:
	mov	r1, ip
	mov	r0, r10
	bl	REW_deleteRewindEntry
	b	.L933
.L992:
	movs	r4, #3
	movs	r1, #2
	add	r5, r5, r10
.L951:
	movs	r0, r4
	ldrh	r2, [r3, #2]
	strb	r6, [r3, #4]
	strb	r7, [r3, #5]
	ands	r0, r2
	tst	r4, r2
	beq	.L945
	adds	r2, r2, #4
	subs	r2, r2, r0
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L945:
	adds	r3, r3, r2
	cmp	r3, r5
	sbcs	r2, r2, r2
	ands	r3, r2
.L950:
	cmp	r3, #0
	beq	.L943
	ldrb	r2, [r3]
	bics	r2, r1
	cmp	r2, #69
	beq	.L951
	movs	r0, r4
	ldrh	r2, [r3, #2]
	ands	r0, r2
	tst	r4, r2
	beq	.L948
	adds	r2, r2, #4
	subs	r2, r2, r0
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L948:
	adds	r3, r3, r2
	cmp	r5, r3
	bhi	.L950
	mov	r1, ip
	mov	r0, r10
	bl	REW_deleteRewindEntry
	b	.L933
.L994:
	.align	2
.L993:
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
	movs	r6, #0
	mov	fp, r3
	mov	r8, r3
	mov	r9, r3
	mov	ip, r3
	movs	r1, #0
	str	r2, [sp, #8]
.L996:
	lsls	r3, r6, #1
	ldrh	r7, [r0, r3]
	movs	r2, r5
	movs	r3, #0
.L1006:
	ldrh	r4, [r2]
	cmp	r4, r7
	beq	.L1011
	adds	r3, r3, #1
	adds	r2, r2, #2
	cmp	r3, #5
	bne	.L1006
	movs	r0, #0
.L1007:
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
.L1011:
	movs	r7, #0
	cmp	r3, #0
	beq	.L998
	movs	r2, #1
	str	r1, [sp, #4]
	movs	r4, #0
	mov	r1, ip
	mov	r10, r2
	mov	ip, r0
.L1000:
	movs	r2, r1
	mov	r0, r10
	asrs	r2, r2, r4
	ands	r2, r0
	rsbs	r0, r2, #0
	adcs	r2, r2, r0
	adds	r4, r4, #1
	adds	r7, r7, r2
	cmp	r3, r4
	bne	.L1000
	mov	r0, ip
	mov	ip, r1
	ldr	r1, [sp, #4]
.L998:
	movs	r4, #1
	lsls	r2, r3, #1
	rsbs	r4, r4, #0
	strh	r4, [r2, r5]
	cmp	r6, #0
	beq	.L1012
	cmp	r6, #1
	beq	.L1013
	cmp	r6, #2
	beq	.L1014
	cmp	r6, #3
	beq	.L1015
	mov	r3, r9
	lsls	r0, r3, #3
	mov	r3, r8
	mov	r2, fp
	lsls	r3, r3, #5
	orrs	r0, r1
	lsls	r2, r2, #7
	orrs	r0, r3
	orrs	r0, r2
	b	.L1007
.L1012:
	movs	r1, #7
	adds	r6, r6, #1
	ands	r1, r7
.L1002:
	movs	r2, #1
	lsls	r2, r2, r3
	movs	r3, r2
	mov	r2, ip
	orrs	r2, r3
	lsls	r3, r2, #24
	lsrs	r3, r3, #24
	mov	ip, r3
	b	.L996
.L1015:
	movs	r2, #1
	ands	r2, r7
	mov	fp, r2
	adds	r6, r6, #1
	b	.L1002
.L1014:
	movs	r2, #3
	ands	r2, r7
	mov	r8, r2
	adds	r6, r6, #1
	b	.L1002
.L1013:
	movs	r2, #3
	ands	r2, r7
	mov	r9, r2
	adds	r6, r6, #1
	b	.L1002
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
.L1022:
	movs	r2, #1
	movs	r3, #0
	ldr	r1, [r4]
	b	.L1019
.L1024:
	subs	r1, r1, #1
.L1017:
	lsls	r2, r2, #1
	adds	r3, r3, #1
.L1019:
	tst	r0, r2
	bne	.L1017
	cmp	r1, #0
	bne	.L1024
	orrs	r0, r2
	mov	r2, ip
	lsls	r0, r0, #24
	lsrs	r0, r0, #24
	lsls	r3, r3, #1
	cmp	r2, #1
	beq	.L1025
	ldrh	r2, [r6, r5]
	strh	r2, [r7, r3]
.L1021:
	adds	r5, r5, #2
	adds	r4, r4, #4
	cmp	r5, #10
	bne	.L1022
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1025:
	ldrh	r3, [r6, r3]
	strh	r3, [r7, r5]
	b	.L1021
	.size	REW_reorderInventory, .-REW_reorderInventory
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
	bhi	.L1026
	movs	r2, #96
	ands	r2, r0
	cmp	r2, #96
	beq	.L1026
	movs	r3, #5
	ldr	r2, .L1038
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r4, r2]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1038+4
	bl	.L5
	subs	r5, r0, #0
	beq	.L1026
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1026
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
.L1026:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1039:
	.align	2
.L1038:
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
	ldr	r2, .L1048
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1048+4
	bl	.L5
	subs	r4, r0, #0
	beq	.L1040
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1040
	ldr	r3, .L1048+8
	bl	.L5
	movs	r3, #0
	lsls	r0, r0, #1
	adds	r4, r4, r0
	strh	r3, [r4, #28]
.L1040:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1049:
	.align	2
.L1048:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetUnitItemCount
	.size	REW_undoItemObtainedUnit, .-REW_undoItemObtainedUnit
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
	@ link register save eliminated.
	@ sp needed
	bx	lr
	.size	REW_undoItemObtainedSupply, .-REW_undoItemObtainedSupply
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
	@ link register save eliminated.
	@ sp needed
	bx	lr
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
	ldr	r2, .L1059
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	movs	r5, r0
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1059+4
	bl	.L5
	subs	r4, r0, #0
	beq	.L1052
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1052
	ldr	r3, .L1059+8
	bl	.L5
	cmp	r0, #4
	bgt	.L1052
	adds	r0, r0, #12
	ldrh	r3, [r5, #6]
	lsls	r0, r0, #1
	adds	r4, r4, r0
	strh	r3, [r4, #6]
.L1052:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1060:
	.align	2
.L1059:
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
	@ link register save eliminated.
	@ sp needed
	bx	lr
	.size	REW_redoItemObtainedSupply, .-REW_redoItemObtainedSupply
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
	@ link register save eliminated.
	@ sp needed
	bx	lr
	.size	REW_redoItemRemovedSupply, .-REW_redoItemRemovedSupply
	.align	1
	.p2align 2,,3
	.global	REW_undoUnitSupplyExchange
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoUnitSupplyExchange, %function
REW_undoUnitSupplyExchange:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r10
	mov	r7, r9
	mov	r6, r8
	push	{r6, r7, lr}
	sub	sp, sp, #24
	movs	r7, r0
	movs	r2, #10
	movs	r1, #0
	ldr	r5, .L1103
	mov	r0, sp
	bl	.L6
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #12
	bl	.L6
	movs	r3, #5
	ldr	r2, .L1103+4
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r7, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r7, r2]
	ldr	r3, [r3, r1]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1103+8
	bl	.L5
	subs	r2, r0, #0
	beq	.L1065
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1065
	movs	r1, #16
	add	r5, sp, #12
	mov	r8, r1
	mov	r6, sp
	movs	r4, r5
	mov	r1, sp
	adds	r3, r7, #6
	adds	r2, r2, #30
	add	r8, r8, r7
.L1068:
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
	bne	.L1068
	movs	r2, #10
	mov	ip, r2
	add	r3, sp, #12
	add	r3, r3, ip
	mov	r8, r3
	add	r3, sp, #12
.L1072:
	ldrh	r0, [r3]
	cmp	r0, #0
	bne	.L1099
.L1069:
	adds	r3, r3, #2
	cmp	r3, r8
	bne	.L1072
	ldr	r3, .L1103+12
	mov	r9, r3
	movs	r3, #0
	movs	r7, #10
	mov	r10, r3
	add	r7, r7, sp
.L1077:
	ldrh	r4, [r6]
	cmp	r4, #0
	bne	.L1100
.L1075:
	adds	r6, r6, #2
	cmp	r6, r7
	bne	.L1077
	ldr	r3, .L1103+16
	bl	.L5
	ldr	r4, .L1103+20
.L1079:
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L1101
.L1078:
	adds	r5, r5, #2
	cmp	r5, r8
	bne	.L1079
.L1065:
	add	sp, sp, #24
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1100:
	bl	.L9
	movs	r2, r0
	adds	r2, r2, #200
	b	.L1076
.L1074:
	adds	r0, r0, #2
	cmp	r0, r2
	beq	.L1075
.L1076:
	ldrh	r3, [r0]
	cmp	r3, r4
	bne	.L1074
	mov	r3, r10
	strh	r3, [r0]
	b	.L1075
.L1101:
	bl	.L247
	b	.L1078
.L1099:
	mov	r1, sp
	ldrh	r4, [r1]
	movs	r2, #0
	cmp	r4, r0
	beq	.L1102
.L1070:
	adds	r2, r2, #1
	adds	r1, r1, #2
	cmp	r2, #5
	beq	.L1069
	ldrh	r4, [r1]
	cmp	r4, r0
	bne	.L1070
.L1102:
	movs	r1, #0
	mov	r0, sp
	lsls	r2, r2, #1
	strh	r1, [r3]
	strh	r1, [r0, r2]
	b	.L1069
.L1104:
	.align	2
.L1103:
	.word	memset
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetConvoyItemArray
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
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r9
	mov	r7, r8
	push	{r7, lr}
	sub	sp, sp, #28
	movs	r7, r0
	movs	r2, #10
	movs	r1, #0
	ldr	r5, .L1143
	mov	r0, sp
	bl	.L6
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #12
	bl	.L6
	movs	r3, #5
	ldr	r2, .L1143+4
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r7, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r7, r2]
	ldr	r3, [r3, r1]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1143+8
	bl	.L5
	subs	r2, r0, #0
	beq	.L1105
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1105
	add	r6, sp, #12
	mov	r5, sp
	movs	r4, r6
	mov	r1, sp
	adds	r3, r7, #6
	adds	r2, r2, #30
	adds	r7, r7, #16
.L1108:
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
	bne	.L1108
	add	r7, sp, #12
	adds	r7, r7, #10
	add	r3, sp, #12
.L1112:
	ldrh	r0, [r3]
	cmp	r0, #0
	bne	.L1139
.L1109:
	adds	r3, r3, #2
	cmp	r3, r7
	bne	.L1112
	ldr	r3, .L1143+12
	mov	r8, r3
	movs	r3, #0
	mov	r9, r3
.L1117:
	ldrh	r4, [r6]
	cmp	r4, #0
	bne	.L1140
.L1115:
	adds	r6, r6, #2
	cmp	r6, r7
	bne	.L1117
	movs	r4, #10
	ldr	r3, .L1143+16
	bl	.L5
	ldr	r6, .L1143+20
	add	r4, r4, sp
.L1119:
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L1141
.L1118:
	adds	r5, r5, #2
	cmp	r4, r5
	bne	.L1119
.L1105:
	add	sp, sp, #28
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1140:
	bl	.L10
	movs	r2, r0
	adds	r2, r2, #200
	b	.L1116
.L1114:
	adds	r0, r0, #2
	cmp	r0, r2
	beq	.L1115
.L1116:
	ldrh	r3, [r0]
	cmp	r3, r4
	bne	.L1114
	mov	r3, r9
	strh	r3, [r0]
	b	.L1115
.L1141:
	bl	.L11
	b	.L1118
.L1139:
	mov	r1, sp
	ldrh	r4, [r1]
	movs	r2, #0
	cmp	r4, r0
	beq	.L1142
.L1110:
	adds	r2, r2, #1
	adds	r1, r1, #2
	cmp	r2, #5
	beq	.L1109
	ldrh	r4, [r1]
	cmp	r4, r0
	bne	.L1110
.L1142:
	movs	r1, #0
	mov	r0, sp
	lsls	r2, r2, #1
	strh	r1, [r3]
	strh	r1, [r0, r2]
	b	.L1109
.L1144:
	.align	2
.L1143:
	.word	memset
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetConvoyItemArray
	.word	ShrinkConvoyItemList
	.word	AddItemToConvoy
	.size	REW_redoUnitSupplyExchange, .-REW_redoUnitSupplyExchange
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
	ldr	r4, .L1220
	movs	r7, r1
	movs	r6, r2
	movs	r1, #0
	movs	r2, #10
	add	r0, sp, #16
	bl	.L247
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #28
	bl	.L247
	movs	r2, #16
	movs	r1, #0
	add	r0, sp, #40
	bl	.L247
	cmp	r5, #0
	beq	.L1145
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L1145
	cmp	r6, #1
	bne	.L1176
	cmp	r7, #0
	ble	.L1145
.L1176:
	cmp	r6, #0
	bne	.L1177
	movs	r3, #1
	cmp	r7, #3
	ble	.L1214
	lsls	r3, r3, #24
	beq	.L1177
.L1145:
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
.L1177:
	movs	r0, #11
	ldr	r3, .L1220+4
	ldrsb	r0, [r5, r0]
	bl	.L5
	cmp	r5, r0
	bne	.L1145
	ldr	r3, .L1220+8
	movs	r0, r5
	bl	.L5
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
	ldr	r3, .L1220+12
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
	bne	.LCB6806
	b	.L1215	@long jump
.LCB6806:
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L1153
.L1216:
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1153:
	adds	r3, r4, r3
	cmp	r0, r3
	bls	.L1212
	cmp	r3, #0
	beq	.L1212
	movs	r4, r3
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L1153
	b	.L1216
.L1214:
	movs	r3, #0
	lsls	r3, r3, #24
	bne	.L1145
	b	.L1177
.L1212:
	movs	r3, r6
	movs	r1, r4
	mov	r6, r9
	mov	r4, r8
	mov	r9, r3
	mov	r8, r5
	mov	r5, fp
	b	.L1169
.L1156:
	cmp	r3, #69
	bne	.L1158
	movs	r3, #4
	ldrsb	r3, [r1, r3]
	cmp	r3, r4
	beq	.L1217
.L1157:
	movs	r0, r5
	bl	REW_prevEntry
	subs	r1, r0, #0
	beq	.L1158
.L1169:
	ldrb	r3, [r1]
	cmp	r3, #75
	bne	.L1156
	movs	r3, #6
	ldrsb	r3, [r1, r3]
	cmp	r3, r4
	bne	.L1157
	movs	r3, #7
	ldrsb	r3, [r1, r3]
	cmp	r3, r6
	bne	.L1157
	ldrb	r4, [r1, #4]
	ldrb	r6, [r1, #5]
	b	.L1157
.L1217:
	movs	r3, #5
	ldrsb	r3, [r1, r3]
	cmp	r3, r6
	bne	.L1157
	movs	r3, r7
	mov	r5, r8
	mov	r6, r9
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r5, r3
	movs	r4, r1
	ldrh	r3, [r3, #6]
	cmp	r6, #1
	bne	.LCB6901
	b	.L1218	@long jump
.LCB6901:
	ldr	r0, [sp, #12]
	subs	r0, r0, #1
	lsls	r2, r0, #1
	add	r1, sp, #16
	strh	r3, [r1, r2]
	cmp	r0, #0
	bgt	.LCB6908
	b	.L1213	@long jump
.LCB6908:
	adds	r5, r5, #30
	movs	r2, r5
	movs	r3, #0
	add	r1, sp, #16
.L1168:
	cmp	r7, r3
	bge	.LCB6916
	b	.L1166	@long jump
.LCB6916:
	ldrh	r6, [r2, #2]
.L1167:
	adds	r3, r3, #1
	strh	r6, [r1]
	adds	r2, r2, #2
	adds	r1, r1, #2
	cmp	r0, r3
	bgt	.L1168
.L1165:
	movs	r3, #1
	movs	r0, r5
	ldrb	r2, [r4, #1]
	add	r1, sp, #28
	bl	REW_reorderInventory
	add	r1, sp, #16
	add	r0, sp, #28
	bl	REW_createReorderPositions
	strb	r0, [r4, #1]
	b	.L1145
.L1158:
	ldr	r3, .L1220+16
	mov	fp, r5
	mov	r6, r9
	cmp	r10, r3
	bne	.LCB6945
	b	.L1145	@long jump
.LCB6945:
	mov	r3, r10
	ldr	r2, .L1220+20
	adds	r3, r3, #6
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r3, r2
	bgt	.L1151
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1152:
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
	beq	.L1219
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
.L1173:
	ldr	r0, .L1220+16
	cmp	r3, r0
	bne	.LCB6999
	b	.L1145	@long jump
.LCB6999:
	movs	r4, #3
	ands	r4, r3
	subs	r3, r3, r4
	adds	r3, r3, #4
	lsrs	r5, r3, #31
	asrs	r0, r2, #31
	cmp	r2, r3
	adcs	r0, r0, r5
	lsls	r3, r0, #24
	bne	.LCB7013
	b	.L1145	@long jump
.LCB7013:
	cmp	r4, #0
	bne	.LCB7018
	b	.L1145	@long jump
.LCB7018:
	mov	r1, r10
	mov	r3, fp
	adds	r1, r1, #10
	subs	r1, r1, r4
	strh	r1, [r3, #2]
	b	.L1145
.L1219:
	strb	r6, [r4, #1]
	cmp	r7, #1
	ble	.L1173
	movs	r0, #1
	movs	r5, #8
	orrs	r0, r5
	strb	r0, [r4, #1]
	cmp	r7, #2
	beq	.L1173
	movs	r5, #96
	lsls	r0, r0, #24
	lsrs	r0, r0, #24
	bics	r0, r5
	movs	r5, #32
	orrs	r0, r5
	strb	r0, [r4, #1]
	cmp	r7, #3
	beq	.L1173
	lsls	r5, r0, #24
	movs	r0, #128
	lsrs	r5, r5, #24
	rsbs	r0, r0, #0
	orrs	r0, r5
	strb	r0, [r4, #1]
	b	.L1173
.L1215:
	ldr	r2, .L1220+20
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r2, #5
	ble	.L1151
	movs	r1, #4
	adds	r3, r3, #10
	mov	r10, r1
	str	r1, [sp]
	b	.L1152
.L1166:
	ldrh	r6, [r2]
	b	.L1167
.L1151:
	movs	r3, #1
	mov	r2, fp
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L1145
.L1218:
	mov	r2, sp
	strh	r3, [r2, #16]
	ldr	r3, [sp, #12]
	cmp	r3, #1
	ble	.L1213
	adds	r5, r5, #30
	movs	r1, r5
	movs	r3, #1
	ldr	r6, [sp, #12]
	add	r2, sp, #16
.L1164:
	cmp	r7, r3
	blt	.L1162
	ldrh	r0, [r1]
.L1163:
	adds	r3, r3, #1
	strh	r0, [r2, #2]
	adds	r1, r1, #2
	adds	r2, r2, #2
	cmp	r6, r3
	bne	.L1164
	b	.L1165
.L1162:
	ldrh	r0, [r1, #2]
	b	.L1163
.L1213:
	adds	r5, r5, #30
	b	.L1165
.L1221:
	.align	2
.L1220:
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
	ldr	r3, .L1242
	movs	r5, r1
	movs	r4, r2
	bl	.L5
	cmp	r0, #0
	beq	.L1240
.L1222:
	add	sp, sp, #8
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1240:
	ldr	r3, .L1242+4
	bl	.L5
	rsbs	r1, r4, #0
	adcs	r4, r4, r1
	rsbs	r3, r6, #0
	adcs	r3, r3, r6
	orrs	r3, r4
	bne	.L1222
	cmp	r0, #0
	bne	.L1222
	ldr	r3, [r6]
	cmp	r3, #0
	beq	.L1222
	movs	r3, #19
	ldrsb	r3, [r6, r3]
	cmp	r3, #0
	beq	.L1222
	ldr	r3, .L1242+8
	ldr	r0, [r3]
	ldr	r3, .L1242+12
	ldrh	r4, [r0, #2]
	mov	r8, r3
	cmp	r4, r3
	beq	.L1222
	ldr	r2, .L1242+16
	lsls	r2, r2, #16
	lsrs	r3, r2, #16
	movs	r2, r4
	adds	r2, r2, #8
	cmp	r2, r3
	bgt	.L1241
	cmp	r4, #0
	beq	.L1227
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
	beq	.L1222
	movs	r5, #3
	ands	r5, r2
	subs	r2, r2, r5
	adds	r2, r2, #4
	asrs	r1, r3, #31
	lsrs	r6, r2, #31
	cmp	r3, r2
	adcs	r1, r1, r6
	lsls	r3, r1, #24
	beq	.L1222
	cmp	r5, #0
	beq	.L1222
	adds	r4, r4, #12
	subs	r3, r4, r5
	strh	r3, [r0, #2]
	b	.L1222
.L1227:
	movs	r2, #8
	strh	r2, [r0, #6]
	adds	r2, r2, #4
	strh	r2, [r0, #2]
	adds	r2, r2, #58
	strb	r2, [r0, #4]
	ldrh	r2, [r6, #16]
	strh	r5, [r0, #10]
	strh	r2, [r0, #8]
	b	.L1222
.L1241:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L1222
.L1243:
	.align	2
.L1242:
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
	ldr	r3, .L1261
	movs	r4, r1
	bl	.L5
	cmp	r0, #0
	beq	.L1259
.L1244:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1259:
	ldr	r3, .L1261+4
	bl	.L5
	cmp	r0, #0
	bne	.L1244
	cmp	r5, #0
	beq	.L1244
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L1244
	movs	r0, r5
	ldr	r3, .L1261+8
	bl	.L5
	cmp	r0, #0
	ble	.L1244
	ldr	r3, .L1261+12
	ldr	r6, [r3]
	ldr	r3, .L1261+16
	ldrh	r7, [r6, #2]
	mov	r8, r3
	cmp	r7, r3
	beq	.L1244
	ldr	r2, .L1261+20
	lsls	r2, r2, #16
	lsrs	r3, r2, #16
	movs	r2, r7
	adds	r2, r2, #8
	cmp	r2, r3
	bgt	.L1260
	cmp	r7, #0
	beq	.L1249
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
	beq	.L1244
	movs	r0, #3
	ands	r0, r2
	subs	r2, r2, r0
	adds	r2, r2, #4
	asrs	r1, r3, #31
	lsrs	r4, r2, #31
	cmp	r3, r2
	adcs	r1, r1, r4
	lsls	r3, r1, #24
	beq	.L1244
	cmp	r0, #0
	beq	.L1244
	adds	r7, r7, #12
	subs	r3, r7, r0
	strh	r3, [r6, #2]
	b	.L1244
.L1249:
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
	b	.L1244
.L1260:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r6, #2]
	b	.L1244
.L1262:
	.align	2
.L1261:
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
	ldr	r3, .L1278
	movs	r4, r0
	movs	r0, #0
	bl	.L5
	cmp	r0, #0
	beq	.L1276
.L1263:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1276:
	ldr	r3, .L1278+4
	bl	.L5
	cmp	r0, #0
	bne	.L1263
	ldr	r3, .L1278+8
	ldr	r0, [r3]
	ldr	r2, .L1278+12
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	beq	.L1263
	ldr	r2, .L1278+16
	adds	r1, r3, #6
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r1, r2
	bgt	.L1277
	cmp	r3, #0
	beq	.L1269
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L1268:
	movs	r5, #6
	adds	r3, r0, r3
	strh	r5, [r3, #2]
	strh	r1, [r0, #2]
	movs	r1, #72
	strh	r4, [r3, #4]
	strb	r1, [r3]
	ldr	r1, .L1278+12
	ldrh	r3, [r0, #2]
	cmp	r3, r1
	beq	.L1263
	subs	r5, r5, #3
	ands	r5, r3
	subs	r4, r3, r5
	adds	r4, r4, #4
	asrs	r1, r2, #31
	lsrs	r6, r4, #31
	cmp	r2, r4
	adcs	r1, r1, r6
	lsls	r2, r1, #24
	beq	.L1263
	cmp	r5, #0
	beq	.L1263
	adds	r3, r3, #4
	subs	r3, r3, r5
	strh	r3, [r0, #2]
	b	.L1263
.L1269:
	movs	r1, #10
	movs	r3, #4
	b	.L1268
.L1277:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L1263
.L1279:
	.align	2
.L1278:
	.word	PrepAtMenuExists
	.word	WM_Exists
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
	ldr	r3, .L1295
	movs	r4, r0
	movs	r0, #0
	bl	.L5
	cmp	r0, #0
	beq	.L1293
.L1280:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1293:
	ldr	r3, .L1295+4
	bl	.L5
	cmp	r0, #0
	bne	.L1280
	ldr	r3, .L1295+8
	ldr	r0, [r3]
	ldr	r2, .L1295+12
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	beq	.L1280
	ldr	r2, .L1295+16
	adds	r1, r3, #6
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r1, r2
	bgt	.L1294
	cmp	r3, #0
	beq	.L1286
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L1285:
	movs	r5, #6
	adds	r3, r0, r3
	strh	r5, [r3, #2]
	strh	r1, [r0, #2]
	movs	r1, #73
	strh	r4, [r3, #4]
	strb	r1, [r3]
	ldr	r1, .L1295+12
	ldrh	r3, [r0, #2]
	cmp	r3, r1
	beq	.L1280
	subs	r5, r5, #3
	ands	r5, r3
	subs	r4, r3, r5
	adds	r4, r4, #4
	asrs	r1, r2, #31
	lsrs	r6, r4, #31
	cmp	r2, r4
	adcs	r1, r1, r6
	lsls	r2, r1, #24
	beq	.L1280
	cmp	r5, #0
	beq	.L1280
	adds	r3, r3, #4
	subs	r3, r3, r5
	strh	r3, [r0, #2]
	b	.L1280
.L1286:
	movs	r1, #10
	movs	r3, #4
	b	.L1285
.L1294:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L1280
.L1296:
	.align	2
.L1295:
	.word	PrepAtMenuExists
	.word	WM_Exists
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
.L1298:
	ldrh	r2, [r0, r3]
	strh	r2, [r1, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1298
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
	ldr	r3, .L1335
	movs	r4, r1
	bl	.L5
	cmp	r0, #0
	beq	.L1330
.L1300:
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1330:
	ldr	r3, .L1335+4
	bl	.L5
	cmp	r0, #0
	bne	.L1300
	movs	r1, r5
	movs	r3, #0
	adds	r1, r1, #30
.L1305:
	ldrh	r0, [r1, r3]
	ldrh	r2, [r4, r3]
	cmp	r0, r2
	bne	.L1304
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1305
	b	.L1300
.L1304:
	ldr	r3, .L1335+8
	ldr	r6, [r3]
	ldrh	r3, [r6, #2]
	mov	r9, r3
	cmp	r3, #0
	beq	.L1331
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
	beq	.L1306
.L1332:
	mov	r0, r8
	adds	r3, r3, #4
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1306:
	adds	r3, r7, r3
	cmp	r3, r2
	bcs	.L1307
.L1333:
	cmp	r3, #0
	beq	.L1307
	movs	r7, r3
	mov	r0, ip
	ldrh	r3, [r7, #2]
	ands	r0, r3
	mov	r8, r0
	mov	r0, ip
	tst	r0, r3
	bne	.L1332
	adds	r3, r7, r3
	cmp	r3, r2
	bcc	.L1333
.L1307:
	ldrb	r3, [r7]
	cmp	r3, #74
	beq	.L1334
	ldr	r3, .L1335+12
	cmp	r9, r3
	beq	.L1300
	mov	r0, r9
	ldr	r3, .L1335+16
	adds	r0, r0, #24
	mov	ip, r3
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r3, r0
	blt	.L1310
	lsls	r5, r0, #16
	lsrs	r5, r5, #16
	b	.L1311
.L1331:
	ldr	r3, .L1335+16
	mov	ip, r3
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r3, #23
	ble	.L1310
	movs	r3, #4
	movs	r5, #28
	mov	r9, r3
	adds	r2, r6, #4
.L1311:
	movs	r3, #24
	strh	r3, [r2, #2]
	adds	r3, r3, #50
	strh	r5, [r6, #2]
	strb	r3, [r2]
	ldr	r3, .L1335+20
	ldr	r3, [r3]
	ldrh	r3, [r3, #16]
	adds	r0, r2, #6
	strh	r3, [r2, #4]
	mov	r8, r0
	movs	r3, #0
	adds	r2, r2, #16
.L1313:
	mov	r0, r8
	ldrh	r7, [r4, r3]
	strh	r7, [r0, r3]
	ldrh	r7, [r1, r3]
	strh	r7, [r2, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1313
	ldr	r3, .L1335+12
	cmp	r5, r3
	bne	.LCB7790
	b	.L1300	@long jump
.LCB7790:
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
	bne	.LCB7807
	b	.L1300	@long jump
.LCB7807:
	cmp	r1, #0
	bne	.LCB7812
	b	.L1300	@long jump
.LCB7812:
	mov	r0, r9
	adds	r0, r0, #28
	subs	r0, r0, r1
	strh	r0, [r6, #2]
	b	.L1300
.L1310:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r6, #2]
	b	.L1300
.L1334:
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
	b	.L1300
.L1336:
	.align	2
.L1335:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	gActiveUnit
	.size	REW_conseqSupplyTrackInventoryChanges, .-REW_conseqSupplyTrackInventoryChanges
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
	ldr	r3, .L1338
	push	{r4, lr}
	ldrh	r4, [r3, #12]
	@ sp needed
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1338+4
	lsls	r0, r0, #16
	ldr	r3, .L1338+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r0, [r0]
	adds	r0, r4, r0
	pop	{r4}
	pop	{r1}
	bx	r1
.L1339:
	.align	2
.L1338:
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
	ldr	r3, .L1341
	push	{r4, r5, r6, lr}
	ldr	r5, [r3]
	@ sp needed
	movs	r3, #0
	strh	r3, [r5]
	strh	r3, [r5, #2]
	ldr	r3, .L1341+4
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1341+8
	lsls	r0, r0, #16
	ldr	r3, .L1341+12
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	ldr	r3, .L1341+16
	adds	r1, r4, r1
	bl	.L5
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1342:
	.align	2
.L1341:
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
	ldr	r3, .L1344
	push	{r4, lr}
	ldrh	r4, [r3, #12]
	@ sp needed
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1344+4
	lsls	r0, r0, #16
	ldr	r3, .L1344+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r0, [r0]
	adds	r0, r4, r0
	pop	{r4}
	pop	{r1}
	bx	r1
.L1345:
	.align	2
.L1344:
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
	ldr	r3, .L1347
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1347+4
	lsls	r0, r0, #16
	ldr	r3, .L1347+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r1, [r0]
	movs	r2, #8
	mov	r0, sp
	ldr	r3, .L1347+12
	adds	r1, r4, r1
	bl	.L5
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1348:
	.align	2
.L1347:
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
	ldr	r3, .L1351
	movs	r4, r0
	ldrb	r0, [r3, #15]
	ldr	r3, .L1351+4
	bl	.L5
	cmp	r0, #0
	ble	.L1350
	movs	r2, #2
	ldr	r3, .L1351+8
	movs	r0, #3
	strb	r2, [r3, #22]
	ldr	r3, .L1351+12
	bl	.L5
.L1350:
	@ sp needed
	movs	r0, r4
	ldr	r3, .L1351+16
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L1352:
	.align	2
.L1351:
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
	ldr	r3, .L1354
	sub	sp, sp, #8
	add	r4, sp, #4
	movs	r2, r1
	ldr	r3, [r3]
	movs	r1, r4
	bl	.L5
	movs	r2, #0
	ldr	r3, .L1354+4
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
.L1355:
	.align	2
.L1354:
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
	ldr	r1, .L1357
	sub	sp, sp, #8
	ldrh	r4, [r1]
	add	r0, sp, #4
	strb	r4, [r0]
	ldrh	r1, [r1, #2]
	strb	r1, [r0, #1]
	movs	r1, r3
	ldr	r3, .L1357+4
	bl	.L5
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1358:
	.align	2
.L1357:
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
	ldr	r3, .L1360
	push	{r4, lr}
	movs	r2, r1
	@ sp needed
	ldr	r1, [r3]
	ldr	r3, .L1360+4
	ldr	r3, [r3]
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L1361:
	.align	2
.L1360:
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
	ldr	r3, .L1364
	ldrb	r3, [r3, #22]
	bics	r3, r2
	cmp	r3, #1
	bne	.L1362
	ldr	r3, .L1364+4
	ldr	r3, [r3]
	movs	r2, r1
	movs	r1, r0
	movs	r0, r3
	ldr	r3, .L1364+8
	bl	.L5
.L1362:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1365:
	.align	2
.L1364:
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
	ldr	r3, .L1367
	push	{r4, lr}
	movs	r2, r1
	@ sp needed
	ldr	r1, [r3]
	ldr	r3, .L1367+4
	ldr	r3, [r3]
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L1368:
	.align	2
.L1367:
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
	ldr	r7, .L1393
	ldr	r3, [r7]
	movs	r6, r0
	ldrh	r4, [r3]
	ldr	r0, .L1393+4
	movs	r2, r1
	cmp	r4, r0
	bne	.LCB8212
	b	.L1390	@long jump
.LCB8212:
	ldrh	r3, [r3, #2]
	cmp	r3, #0
	beq	.L1369
	movs	r5, #8
	ldr	r3, .L1393+8
	ldrb	r3, [r3, #22]
	bics	r3, r5
	cmp	r3, #1
	beq	.L1369
	ldr	r3, .L1393+12
	mov	r8, r3
	ldr	r1, [r3]
	ldr	r3, .L1393+16
	movs	r0, r6
	ldr	r3, [r3]
	bl	.L5
	mov	r3, r8
	ldr	r0, [r3]
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.L1391
.L1372:
	movs	r3, r0
	ldr	r2, [r7]
	ldr	r1, .L1393+20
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
	bcs	.L1374
.L1373:
	ldrh	r2, [r3, #2]
	subs	r4, r4, r2
	adds	r5, r5, r2
	cmp	r10, r3
	beq	.L1392
	adds	r3, r3, r2
	mov	r2, ip
	adds	r2, r4, r2
	cmp	r2, r1
	bls	.L1374
	cmp	r3, #0
	bne	.L1373
	strh	r3, [r3]
	.inst	0xdeff
.L1374:
	movs	r1, #0
	strh	r1, [r3]
	adds	r3, r0, r4
	mov	ip, r3
	mov	r3, r10
	cmp	r3, #0
	beq	.L1378
	mov	r1, r9
	ldrh	r3, [r3, #2]
	strh	r3, [r1]
.L1378:
	mov	r3, ip
	str	r3, [r0, #4]
	ldr	r3, .L1393+24
	movs	r1, r6
	str	r2, [r0]
	movs	r2, #8
	mov	r9, r3
	bl	.L5
	mov	r3, r8
	movs	r2, r4
	movs	r1, r6
	ldr	r0, [r3]
	adds	r0, r0, #8
	subs	r2, r2, #8
	adds	r1, r1, #8
	adds	r0, r0, r5
	bl	.L9
	ldr	r0, [r7]
	adds	r1, r6, r4
	ldrh	r2, [r0, #2]
	bl	.L9
	movs	r3, #0
	ldr	r5, [r7]
	strh	r3, [r5, #2]
	strh	r3, [r5]
	ldr	r3, .L1393+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1393+32
	lsls	r0, r0, #16
	ldr	r3, .L1393+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	adds	r1, r4, r1
	bl	.L9
.L1369:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1392:
	movs	r3, #0
	strh	r3, [r3]
	.inst	0xdeff
.L1391:
	str	r5, [r0]
	adds	r4, r4, #8
	b	.L1372
.L1390:
	ldr	r3, .L1393+12
	movs	r1, r6
	movs	r2, #8
	ldr	r0, [r3]
	ldr	r6, .L1393+24
	bl	.L11
	movs	r3, #0
	ldr	r5, [r7]
	strh	r3, [r5, #2]
	strh	r3, [r5]
	ldr	r3, .L1393+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1393+32
	lsls	r0, r0, #16
	ldr	r3, .L1393+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	adds	r1, r4, r1
	bl	.L11
	b	.L1369
.L1394:
	.align	2
.L1393:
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
	ldr	r3, .L1398
	push	{r4, r5, lr}
	ldr	r5, [r3]
	ldr	r3, .L1398+4
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1398+8
	lsls	r0, r0, #16
	sub	sp, sp, #12
	ldr	r3, .L1398+12
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r0, [r0]
	movs	r2, #4
	adds	r0, r4, r0
	add	r1, sp, #4
	bl	.L6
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
.L1399:
	.align	2
.L1398:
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
	ldr	r3, .L1401
	@ sp needed
	bl	.L5
	ldr	r3, .L1401+4
	movs	r1, #3
	ldr	r0, .L1401+8
	bl	.L5
	movs	r3, #0
	str	r3, [r0, #80]
	str	r3, [r0, #84]
	movs	r0, #23
	pop	{r4}
	pop	{r1}
	bx	r1
.L1402:
	.align	2
.L1401:
	.word	LockGame
	.word	Proc_Start
	.word	.LANCHOR0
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
	bne	.L1404
	ldrb	r0, [r1, #1]
	cmp	r0, #255
	beq	.L1409
	movs	r3, #63
	movs	r2, r0
	bics	r2, r3
	cmp	r2, #192
	beq	.L1410
.L1408:
	ldr	r3, .L1411
	bl	.L5
	movs	r4, r0
.L1406:
	ldr	r3, [r4, #4]
	ldrb	r7, [r3, #4]
	ldr	r3, [r4]
	ldrh	r0, [r3]
	ldr	r3, .L1411+4
	bl	.L5
	ldr	r3, .L1411+8
	movs	r1, r0
	movs	r0, r6
	bl	.L5
	movs	r0, r4
	ldr	r3, .L1411+12
	bl	.L5
	movs	r3, #1
	movs	r2, r7
	str	r0, [sp]
	movs	r1, #0
	ldr	r4, .L1411+16
	rsbs	r3, r3, #0
	movs	r0, #0
	bl	.L247
	movs	r3, #128
	movs	r2, #70
	lsls	r3, r3, #3
	str	r0, [r5, #80]
	ldr	r1, [r0, #48]
	strh	r3, [r0, r2]
	ldr	r4, .L1411+20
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
	ldr	r3, .L1411+24
	bl	.L5
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1404:
	ldr	r2, .L1411+28
	ldrb	r3, [r1, #5]
	ldr	r0, [r2]
	lsls	r3, r3, #2
	ldrb	r2, [r1, #4]
	ldr	r3, [r3, r0]
	ldrb	r0, [r3, r2]
	b	.L1408
.L1409:
	movs	r3, #0
	movs	r2, #0
	adds	r1, r1, #4
	add	r0, sp, #8
	bl	REW_loadUnit
	add	r4, sp, #8
	b	.L1406
.L1410:
	ldr	r3, .L1411
	bics	r0, r2
	bl	.L5
	movs	r4, r0
	b	.L1406
.L1412:
	.align	2
.L1411:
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
	ldr	r6, .L1425
	ldrb	r0, [r1, #1]
	sub	sp, sp, #80
	mov	r8, r2
	bl	.L11
	ldrb	r3, [r4]
	movs	r5, r0
	cmp	r3, #2
	beq	.L1420
	cmp	r3, #65
	beq	.L1421
.L1413:
	add	sp, sp, #80
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1421:
	ldrb	r3, [r4, #1]
	lsls	r3, r3, #31
	bmi	.L1422
	movs	r0, #27
	ldr	r3, .L1425+4
	bl	.L5
	movs	r1, r0
.L1419:
	mov	r0, r8
	ldr	r3, .L1425+8
	bl	.L5
	b	.L1413
.L1420:
	ldrb	r0, [r4, #1]
	cmp	r0, #255
	beq	.L1423
	movs	r3, #63
	movs	r2, r0
	bics	r2, r3
	cmp	r2, #192
	beq	.L1424
.L1416:
	ldr	r3, [r5, #4]
	ldrb	r6, [r3, #4]
	ldr	r3, [r5]
	ldrh	r0, [r3]
	ldr	r3, .L1425+12
	bl	.L5
	ldr	r3, .L1425+8
	movs	r1, r0
	mov	r0, r8
	bl	.L5
	mov	r0, r8
	ldr	r3, .L1425+16
	bl	.L5
	ldr	r3, .L1425+20
	movs	r4, r0
	movs	r0, r5
	bl	.L5
	movs	r3, #1
	movs	r2, r6
	str	r0, [sp]
	movs	r1, #0
	ldr	r5, .L1425+24
	rsbs	r3, r3, #0
	movs	r0, #0
	bl	.L6
	movs	r3, #128
	movs	r2, #70
	lsls	r3, r3, #3
	str	r0, [r7, #84]
	ldr	r1, [r0, #48]
	strh	r3, [r0, r2]
	ldr	r5, .L1425+28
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
	ldr	r3, .L1425+32
	bl	.L5
	b	.L1413
.L1422:
	movs	r0, #51
	ldr	r3, .L1425+4
	bl	.L5
	movs	r1, r0
	b	.L1419
.L1423:
	movs	r3, #0
	movs	r2, #0
	adds	r1, r4, #4
	add	r0, sp, #8
	bl	REW_loadUnit
	add	r5, sp, #8
	b	.L1416
.L1424:
	bics	r0, r2
	bl	.L11
	movs	r5, r0
	b	.L1416
.L1426:
	.align	2
.L1425:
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
	ldr	r4, .L1438
	ldrh	r3, [r1, #2]
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	ands	r6, r3
	tst	r2, r3
	beq	.L1428
	adds	r3, r3, #4
	subs	r3, r3, r6
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1428:
	ldrh	r2, [r0, #2]
	adds	r3, r1, r3
	adds	r0, r0, r2
	cmp	r3, r0
	bcs	.L1429
	ldrb	r2, [r3]
	cmp	r2, #65
	beq	.L1437
.L1432:
	@ sp needed
	movs	r0, r4
	ldr	r3, .L1438+4
	bl	.L5
	ldr	r3, .L1438+8
	movs	r1, r0
	movs	r0, r5
	bl	.L5
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1437:
	ldrb	r2, [r3, #6]
	ldrb	r1, [r3, #5]
	ldrb	r0, [r3, #4]
	ldr	r3, .L1438+12
	bl	.L5
	cmp	r0, #0
	bne	.L1432
	ldr	r4, .L1438+16
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	b	.L1432
.L1429:
	movs	r3, #0
	ldrb	r3, [r3]
	.inst	0xdeff
.L1439:
	.align	2
.L1438:
	.word	REW_txtCombat
	.word	GetStringFromIndex
	.word	Text_DrawString
	.word	GetTypedTrapAt
	.word	REW_txtObstacleDestroyed
	.size	REW_displayCombatVerb, .-REW_displayCombatVerb
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC314:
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
	ldr	r0, .L1477
	lsls	r3, r3, #3
	movs	r2, r0
	mov	ip, r3
	movs	r1, #0
	adds	r2, r2, #48
	add	r0, r0, ip
.L1441:
	movs	r3, r2
	subs	r3, r3, #48
.L1442:
	strh	r1, [r3]
	adds	r3, r3, #2
	cmp	r3, r2
	bne	.L1442
	adds	r3, r3, #64
	movs	r2, r3
	cmp	r3, r0
	bne	.L1441
	movs	r3, #41
	movs	r6, r4
	ldrb	r3, [r4, r3]
	adds	r6, r6, #48
	lsls	r2, r3, #27
	bpl	.L1445
	adds	r6, r6, #8
.L1445:
	movs	r2, #16
	eors	r3, r2
	movs	r2, #41
	movs	r0, r6
	strb	r3, [r4, r2]
	ldr	r3, .L1477+4
	bl	.L5
	movs	r1, #2
	movs	r0, r6
	ldr	r3, .L1477+8
	bl	.L5
	movs	r1, #3
	ldr	r2, [r4, #44]
	ldr	r0, .L1477+12
	adds	r7, r2, #4
.L1446:
	subs	r5, r7, #0
	beq	.L1452
.L1461:
	ldrb	r3, [r5]
	ldrsb	r7, [r0, r3]
	cmp	r7, #0
	bne	.L1476
	movs	r7, r1
	ldrh	r3, [r5, #2]
	ands	r7, r3
	tst	r1, r3
	beq	.L1459
	adds	r3, r3, #4
	subs	r3, r3, r7
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1459:
	adds	r5, r5, r3
	ldrh	r3, [r2, #2]
	adds	r3, r2, r3
	movs	r7, #0
	cmp	r5, r3
	bcs	.L1446
	cmp	r5, #0
	bne	.L1461
.L1452:
	movs	r0, #0
	@ sp needed
	ldr	r3, .L1477+16
	bl	.L5
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1476:
	cmp	r3, #20
	beq	.L1448
	bhi	.L1449
	cmp	r3, #1
	beq	.L1450
	cmp	r3, #2
	bne	.L1452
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
	beq	.L1454
	adds	r1, r1, #4
	subs	r1, r1, r0
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L1454:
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
	ldr	r1, .L1477+20
	ldr	r3, .L1477+24
	bl	.L5
	movs	r0, r6
	ldr	r1, .L1477+28
	ldr	r3, .L1477+32
	bl	.L5
	b	.L1452
.L1450:
	movs	r0, r4
	movs	r2, r6
	movs	r1, r5
	bl	REW_displayActor
	ldr	r0, .L1477+36
.L1474:
	lsls	r0, r0, #16
	ldr	r3, .L1477+40
	lsrs	r0, r0, #16
	bl	.L5
	ldr	r3, .L1477+44
	movs	r1, r0
	movs	r0, r6
	bl	.L5
	movs	r0, r6
	ldr	r1, .L1477+48
	ldr	r3, .L1477+32
	bl	.L5
	b	.L1452
.L1449:
	cmp	r3, #64
	bne	.L1452
	ldr	r3, .L1477+52
	ldrb	r3, [r3, #15]
	cmp	r3, #0
	beq	.L1456
	cmp	r3, #128
	beq	.L1457
	movs	r0, r6
	movs	r1, #4
	ldr	r3, .L1477+56
	bl	.L5
	ldr	r0, .L1477+60
	b	.L1474
.L1448:
	movs	r0, r4
	movs	r2, r6
	movs	r1, r5
	bl	REW_displayActor
	ldr	r0, .L1477+64
	b	.L1474
.L1457:
	movs	r0, r6
	movs	r1, #1
	ldr	r3, .L1477+56
	bl	.L5
	ldr	r0, .L1477+68
	b	.L1474
.L1456:
	ldr	r0, .L1477+72
	b	.L1474
.L1478:
	.align	2
.L1477:
	.word	gBG0TilemapBuffer
	.word	ClearText
	.word	Text_SetCursor
	.word	actionDiffTypes
	.word	BG_EnableSync
	.word	.LC314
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
	bpl	.L1480
	movs	r5, r0
	ldr	r3, .L1513
	ldrh	r6, [r3, #16]
	adds	r5, r5, #64
	lsls	r3, r6, #31
	bpl	.L1482
	adds	r5, r5, #8
.L1482:
	movs	r0, r5
	ldr	r3, .L1513+4
	bl	.L5
	movs	r1, #2
	movs	r0, r5
	ldr	r3, .L1513+8
	bl	.L5
	cmp	r6, #9
	ble	.L1508
	cmp	r6, #99
	bgt	.LCB9123
	b	.L1509	@long jump
.LCB9123:
.L1484:
	ldr	r1, .L1513+12
	ldr	r3, .L1513+16
	movs	r0, r5
	bl	.L5
	movs	r2, #41
	movs	r1, #2
	ldrb	r3, [r4, r2]
	bics	r3, r1
	strb	r3, [r4, r2]
.L1480:
	lsls	r2, r3, #31
	bpl	.L1485
	ldr	r2, .L1513
	ldrb	r2, [r2, #15]
	cmp	r2, #64
	beq	.L1491
	subs	r2, r2, #128
	rsbs	r1, r2, #0
	adcs	r2, r2, r1
	lsls	r2, r2, #12
.L1486:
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
.L1485:
	movs	r2, #4
	movs	r5, r2
	ldr	r0, [r4, #92]
	ands	r5, r3
	tst	r2, r3
	beq	.L1487
	cmp	r0, #0
	beq	.L1510
.L1488:
	movs	r2, #8
	movs	r5, r2
	ldr	r0, [r4, #96]
	ands	r5, r3
	tst	r2, r3
	beq	.L1489
.L1512:
	cmp	r0, #0
	beq	.L1511
.L1490:
	ldr	r3, .L1513+20
	bl	.L5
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
.L1487:
	cmp	r0, #0
	beq	.L1488
	ldr	r3, .L1513+24
	bl	.L5
	movs	r2, #8
	movs	r3, #41
	str	r5, [r4, #92]
	movs	r5, r2
	ldrb	r3, [r4, r3]
	ldr	r0, [r4, #96]
	ands	r5, r3
	tst	r2, r3
	bne	.L1512
.L1489:
	cmp	r0, #0
	beq	.L1490
	ldr	r3, .L1513+24
	bl	.L5
	str	r5, [r4, #96]
	b	.L1490
.L1491:
	movs	r2, #128
	lsls	r2, r2, #6
	b	.L1486
.L1508:
	movs	r0, r5
	movs	r1, #6
	ldr	r3, .L1513+28
	bl	.L5
	movs	r1, r6
	movs	r0, r5
	ldr	r3, .L1513+32
	bl	.L5
	b	.L1484
.L1511:
	ldr	r5, .L1513+36
	str	r0, [sp, #4]
	str	r0, [sp]
	movs	r3, #0
	movs	r0, r5
	movs	r2, #0
	movs	r1, #0
	ldr	r5, .L1513+40
	bl	.L6
	str	r0, [r4, #96]
	b	.L1490
.L1510:
	ldr	r5, .L1513+44
	movs	r3, #0
	str	r0, [sp, #4]
	str	r0, [sp]
	movs	r2, #0
	movs	r0, r5
	movs	r1, #0
	ldr	r5, .L1513+40
	bl	.L6
	movs	r3, #41
	str	r0, [r4, #92]
	ldrb	r3, [r4, r3]
	b	.L1488
.L1509:
	ldr	r3, .L1513+48
	movs	r1, #10
	movs	r0, r6
	bl	.L5
	ldr	r7, .L1513+32
	movs	r1, r0
	movs	r0, r5
	bl	.L7
	movs	r0, r5
	movs	r1, #16
	ldr	r3, .L1513+28
	bl	.L5
	movs	r0, r6
	ldr	r3, .L1513+52
	movs	r1, #10
	bl	.L5
	movs	r0, r5
	bl	.L7
	b	.L1484
.L1514:
	.align	2
.L1513:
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
	beq	.L1515
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L1517
.L1548:
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1517:
	adds	r3, r4, r3
	cmp	r3, r0
	bcs	.L1518
.L1549:
	cmp	r3, #0
	beq	.L1518
	movs	r4, r3
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	bne	.L1548
	adds	r3, r4, r3
	cmp	r3, r0
	bcc	.L1549
.L1518:
	ldr	r6, .L1550
.L1533:
	ldrb	r3, [r4]
	cmp	r3, #75
	bhi	.L1520
	lsls	r3, r3, #2
	ldr	r3, [r6, r3]
	mov	pc, r3
	.section	.rodata
	.align	2
.L1522:
	.word	.L1520
	.word	.L1532
	.word	.L1528
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1531
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1520
	.word	.L1530
	.word	.L1529
	.word	.L1528
	.word	.L1527
	.word	.L1527
	.word	.L1526
	.word	.L1525
	.word	.L1524
	.word	.L1520
	.word	.L1520
	.word	.L1523
	.word	.L1521
	.text
.L1530:
	movs	r0, r4
	bl	REW_undoPhaseChange
.L1520:
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1533
.L1515:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1527:
	ldrb	r0, [r4, #1]
	ldr	r3, .L1550+4
	bl	.L5
	cmp	r0, #0
	beq	.L1520
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1520
	ldr	r3, .L1550+8
	bl	.L5
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1533
	b	.L1515
.L1528:
	movs	r0, r4
	bl	REW_undoCombat
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1533
	b	.L1515
.L1529:
	movs	r0, r4
	bl	REW_undoObstacleCombat
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1533
	b	.L1515
.L1532:
	movs	r0, r4
	bl	REW_undoWait
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1533
	b	.L1515
.L1531:
	movs	r0, r4
	bl	REW_undoChestOpened
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1533
	b	.L1515
.L1521:
	movs	r0, r4
	bl	REW_undoUnitMove
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1533
	b	.L1515
.L1525:
	movs	r0, r4
	bl	REW_undoItemObtainedUnit
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1533
	b	.L1515
.L1526:
	movs	r0, r4
	movs	r1, #1
	bl	REW_doInventoryReorder
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB9504
	b	.L1533	@long jump
.LCB9504:
	b	.L1515
.L1523:
	movs	r0, r4
	bl	REW_undoUnitSupplyExchange
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB9516
	b	.L1533	@long jump
.LCB9516:
	b	.L1515
.L1524:
	movs	r0, r4
	bl	REW_redoItemObtainedUnit
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB9528
	b	.L1533	@long jump
.LCB9528:
	b	.L1515
.L1551:
	.align	2
.L1550:
	.word	.L1522
	.word	GetUnit
	.word	ClearUnit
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
	ldr	r7, .L1573
	adds	r4, r0, #4
.L1568:
	ldrb	r3, [r4]
	cmp	r3, #75
	bhi	.L1553
	lsls	r3, r3, #2
	ldr	r3, [r7, r3]
	mov	pc, r3
	.section	.rodata
	.align	2
.L1555:
	.word	.L1553
	.word	.L1565
	.word	.L1561
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1564
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1553
	.word	.L1563
	.word	.L1562
	.word	.L1561
	.word	.L1560
	.word	.L1560
	.word	.L1559
	.word	.L1558
	.word	.L1557
	.word	.L1553
	.word	.L1553
	.word	.L1556
	.word	.L1554
	.text
.L1563:
	movs	r0, r4
	bl	REW_redoPhaseChange
.L1553:
	movs	r2, r6
	ldrh	r3, [r4, #2]
	ands	r2, r3
	tst	r6, r3
	beq	.L1566
	adds	r3, r3, #4
	subs	r3, r3, r2
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1566:
	adds	r4, r4, r3
	ldrh	r3, [r5, #2]
	adds	r3, r5, r3
	cmp	r4, r3
	bcs	.L1552
	cmp	r4, #0
	bne	.L1568
.L1552:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1560:
	ldr	r3, .L1573+4
	adds	r0, r4, #4
	bl	.L5
	b	.L1553
.L1561:
	movs	r0, r4
	bl	REW_redoCombat
	b	.L1553
.L1565:
	movs	r0, r4
	bl	REW_redoWait
	b	.L1553
.L1556:
	movs	r0, r4
	bl	REW_redoUnitSupplyExchange
	b	.L1553
.L1557:
	movs	r0, r4
	bl	REW_undoItemObtainedUnit
	b	.L1553
.L1564:
	movs	r0, r4
	bl	REW_redoChestOpened
	b	.L1553
.L1554:
	movs	r0, r4
	bl	REW_redoUnitMove
	b	.L1553
.L1562:
	movs	r0, r4
	bl	REW_redoObstacleCombat
	b	.L1553
.L1558:
	movs	r0, r4
	bl	REW_redoItemObtainedUnit
	b	.L1553
.L1559:
	movs	r1, #0
	movs	r0, r4
	bl	REW_doInventoryReorder
	b	.L1553
.L1574:
	.align	2
.L1573:
	.word	.L1555
	.word	LoadUnit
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
	ldr	r5, .L1644
	ldrh	r3, [r5, #16]
	mov	r8, r3
	ldr	r3, .L1644+4
	ldr	r3, [r3]
	ldrh	r3, [r3, #6]
	movs	r4, r0
	ldrb	r7, [r5, #15]
	lsls	r2, r3, #25
	bpl	.L1576
	movs	r2, #41
	ldrb	r2, [r0, r2]
	lsls	r2, r2, #29
	bpl	.L1576
	movs	r3, #65
	ldrb	r3, [r5, r3]
	lsls	r3, r3, #30
	bmi	.LCB9705
	b	.L1635	@long jump
.LCB9705:
.L1577:
	ldr	r3, .L1644+8
	ldr	r3, [r3]
	ldrh	r2, [r3, #2]
	ldr	r0, [r4, #44]
	ldr	r6, .L1644+12
	cmp	r2, #0
	beq	.L1578
	ldr	r2, [r6]
	ldr	r2, [r2, #4]
	cmp	r2, r0
	bne	.LCB9717
	b	.L1636	@long jump
.LCB9717:
.L1578:
	bl	REW_undo
	ldrb	r3, [r5, #15]
	cmp	r3, r7
	beq	.L1579
	movs	r2, #41
	movs	r1, #1
	ldrb	r3, [r4, r2]
	orrs	r3, r1
	strb	r3, [r4, r2]
.L1579:
	ldrh	r3, [r5, #16]
	cmp	r3, r8
	beq	.L1580
	movs	r2, #41
	movs	r1, #2
	ldrb	r3, [r4, r2]
	orrs	r3, r1
	strb	r3, [r4, r2]
.L1580:
	ldr	r2, [r6]
	ldr	r3, [r4, #44]
	adds	r2, r2, #8
	cmp	r3, r2
	bne	.LCB9744
	b	.L1581	@long jump
.LCB9744:
	ldrh	r2, [r3]
	cmp	r2, #0
	bne	.LCB9747
	b	.L1581	@long jump
.LCB9747:
	subs	r3, r3, r2
	movs	r2, #41
	str	r3, [r4, #44]
	ldrh	r3, [r3]
	ldrb	r2, [r4, r2]
	cmp	r3, #0
	bne	.LCB9754
	b	.L1637	@long jump
.LCB9754:
.L1582:
	movs	r3, #8
	orrs	r2, r3
	movs	r3, #41
	strb	r2, [r4, r3]
.L1634:
	movs	r0, r4
	bl	REW_uiRefresh
	ldr	r3, .L1644+16
	bl	.L5
	ldr	r3, .L1644+20
	bl	.L5
	b	.L1575
.L1576:
	lsls	r2, r3, #24
	bpl	.L1584
	movs	r2, #41
	ldrb	r2, [r4, r2]
	lsls	r2, r2, #28
	bpl	.L1584
	movs	r3, #65
	ldrb	r3, [r5, r3]
	lsls	r3, r3, #30
	bmi	.LCB9793
	b	.L1638	@long jump
.LCB9793:
.L1585:
	ldr	r6, .L1644+12
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bne	.LCB9800
	b	.L1604	@long jump
.LCB9800:
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
.L1586:
	str	r0, [r4, #44]
	bl	REW_redo
	ldr	r3, .L1644+8
	ldr	r0, [r3]
	ldr	r3, [r6]
	ldr	r1, [r3, #4]
	ldrh	r3, [r0, #2]
	ldr	r2, [r4, #44]
	cmp	r3, #0
	bne	.LCB9814
	b	.L1587	@long jump
.LCB9814:
	cmp	r2, r1
	bcc	.LCB9816
	b	.L1588	@long jump
.LCB9816:
	movs	r3, #41
	ldrb	r0, [r5, #15]
	ldrb	r3, [r4, r3]
	cmp	r0, r7
	bne	.LCB9821
	b	.L1639	@long jump
.LCB9821:
.L1589:
	movs	r0, #1
	orrs	r3, r0
.L1592:
	ldrh	r0, [r5, #16]
	cmp	r0, r8
	beq	.L1593
.L1590:
	movs	r0, #2
	orrs	r3, r0
.L1593:
	cmp	r1, r2
	bhi	.L1591
	movs	r2, #8
	bics	r3, r2
.L1591:
	movs	r2, #4
	orrs	r3, r2
	movs	r2, #41
	strb	r3, [r4, r2]
	b	.L1634
.L1584:
	movs	r2, #2
	tst	r2, r3
	beq	.L1594
	movs	r3, #65
	ldrb	r3, [r5, r3]
	tst	r2, r3
	beq	.L1640
.L1595:
	ldr	r6, .L1644+12
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bcs	.L1599
.L1596:
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
	str	r0, [r4, #44]
	bl	REW_redo
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bcc	.L1596
.L1599:
	ldr	r3, .L1644+8
	ldr	r0, [r3]
	ldrh	r3, [r0, #2]
	cmp	r3, #0
	bne	.L1641
.L1598:
	ldr	r3, .L1644+16
	bl	.L5
	ldr	r3, .L1644+20
	bl	.L5
	movs	r1, #3
	movs	r0, r4
	ldr	r3, .L1644+24
	bl	.L5
.L1575:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1594:
	lsls	r3, r3, #31
	bpl	.L1575
	movs	r3, #65
	ldrb	r3, [r5, r3]
	ands	r2, r3
	cmp	r7, #0
	bne	.L1642
	cmp	r2, #0
	beq	.L1643
.L1603:
	movs	r1, #3
	ldr	r3, .L1644+24
	movs	r0, r4
	bl	.L5
	ldr	r2, .L1644+12
	ldr	r2, [r2]
	ldr	r3, [r4, #44]
	ldr	r1, [r2, #4]
	cmp	r3, r1
	bcs	.L1575
	movs	r0, #2
	ldr	r1, .L1644+8
	ldr	r1, [r1]
	rsbs	r0, r0, #0
	strh	r0, [r1]
	str	r3, [r2, #4]
	ldrh	r1, [r3, #2]
	subs	r3, r3, r2
	adds	r3, r1, r3
	str	r3, [r2]
	ldr	r3, .L1644+28
	bl	.L5
	b	.L1575
.L1640:
	movs	r0, #107
	ldr	r3, .L1644+32
	bl	.L5
	b	.L1595
.L1641:
	bl	REW_redo
	b	.L1598
.L1635:
	movs	r0, #102
	ldr	r3, .L1644+32
	bl	.L5
	b	.L1577
.L1637:
	adds	r3, r3, #4
	bics	r2, r3
	b	.L1582
.L1588:
	bl	REW_redo
	ldr	r3, [r6]
	ldr	r2, [r4, #44]
	ldr	r1, [r3, #4]
.L1587:
	movs	r3, #41
	ldrb	r0, [r5, #15]
	ldrb	r3, [r4, r3]
	cmp	r0, r7
	beq	.LCB9992
	b	.L1589	@long jump
.LCB9992:
	b	.L1592
.L1638:
	movs	r0, #102
	ldr	r3, .L1644+32
	bl	.L5
	b	.L1585
.L1636:
	movs	r0, r3
	bl	REW_undo
	ldr	r0, [r4, #44]
	b	.L1578
.L1639:
	ldrh	r0, [r5, #16]
	cmp	r0, r8
	beq	.LCB10013
	b	.L1590	@long jump
.LCB10013:
	b	.L1591
.L1642:
	cmp	r2, #0
	bne	.L1575
	movs	r0, #107
	ldr	r3, .L1644+32
	bl	.L5
	b	.L1575
.L1604:
	movs	r0, #0
	b	.L1586
.L1643:
	movs	r0, #106
	ldr	r3, .L1644+32
	bl	.L5
	b	.L1603
.L1581:
	movs	r3, #0
	str	r3, [r4, #44]
	ldrh	r3, [r3]
	.inst	0xdeff
.L1645:
	.align	2
.L1644:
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
.LC367:
	.ascii	"REW_proc\000"
	.global	actionDiffTypes
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	REW_procScr, %object
	.size	REW_procScr, 96
REW_procScr:
	.short	1
	.short	0
	.word	.LC367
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
.L654:
	bx	r2
.L5:
	bx	r3
.L247:
	bx	r4
.L6:
	bx	r5
.L11:
	bx	r6
.L7:
	bx	r7
.L10:
	bx	r8
.L9:
	bx	r9
.L8:
	bx	r10
.L294:
	bx	fp
