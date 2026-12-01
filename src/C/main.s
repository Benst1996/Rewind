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
	ldr	r3, .L237
	movs	r4, r0
	ldrb	r2, [r0, #6]
	ldrb	r1, [r0, #5]
	ldrb	r0, [r0, #4]
	bl	.L5
	cmp	r0, #0
	beq	.L235
	ldrb	r3, [r0, #3]
	ldrb	r2, [r4, #7]
	subs	r3, r3, r2
	strb	r3, [r0, #3]
.L234:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L235:
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	ldr	r3, .L237+4
	bl	.L5
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L237+8
	lsrs	r0, r0, #16
	bl	.L5
	ldrb	r3, [r4, #7]
	ldrb	r2, [r4, #6]
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	rsbs	r3, r3, #0
	ldr	r4, .L237+12
	bl	.L239
	b	.L234
.L238:
	.align	2
.L237:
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
	ldr	r3, .L243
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
	beq	.L242
.L240:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L242:
	ldr	r3, .L243+4
	bl	.L5
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	ldr	r3, .L243+8
	bl	.L5
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L243+12
	lsrs	r0, r0, #16
	bl	.L5
	b	.L240
.L244:
	.align	2
.L243:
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
	bne	.LCB1493
	b	.L278	@long jump
.LCB1493:
	movs	r3, #63
	mov	r2, r9
	bics	r2, r3
	cmp	r2, #192
	beq	.L279
	subs	r7, r7, #4
	adds	r5, r0, #4
	lsls	r1, r7, #16
	lsrs	r1, r1, #16
	movs	r0, r5
	bl	REW_getUnitID.part.0
	ldr	r3, .L284
	bl	.L5
	subs	r4, r0, #0
	beq	.L245
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L245
.L247:
	mov	r3, r8
	lsrs	r7, r3, #31
	add	r7, r7, r8
	movs	r6, #0
	asrs	r7, r7, #1
	adds	r5, r5, #2
	cmp	r3, #1
	ble	.L261
	ldr	r3, .L284+4
	mov	r8, r3
	b	.L260
.L281:
	cmp	r3, #28
	beq	.L280
.L257:
	ldrb	r2, [r4, r3]
	ldrb	r1, [r5, #1]
	subs	r2, r2, r1
	strb	r2, [r4, r3]
.L258:
	adds	r6, r6, #1
	adds	r5, r5, #2
	cmp	r7, r6
	ble	.L261
.L260:
	ldrb	r3, [r5]
	cmp	r3, #71
	bls	.L281
	cmp	r3, #87
	bls	.L282
	cmp	r3, #88
	bne	.L258
	ldr	r3, .L284+8
	ldrb	r0, [r4, #28]
	bl	.L5
	ldrb	r2, [r5, #1]
	ldrb	r3, [r0, #6]
	adds	r6, r6, #1
	subs	r3, r3, r2
	strb	r3, [r0, #6]
	adds	r5, r5, #2
	cmp	r7, r6
	bgt	.L260
.L261:
	movs	r3, #17
	ldr	r2, .L284+12
	ldr	r1, [r2]
	movs	r2, #16
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r4, r2]
	ldrb	r1, [r4, #11]
	strb	r1, [r3, r2]
.L245:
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
.L282:
	ldr	r3, [r4]
	ldrb	r0, [r3, #4]
	bl	.L10
	ldrb	r3, [r5]
	subs	r3, r3, #72
	ldrb	r2, [r0, r3]
	ldrb	r1, [r5, #1]
	subs	r2, r2, r1
	strb	r2, [r0, r3]
	b	.L258
.L280:
	movs	r3, #0
	ldrb	r0, [r5, #1]
	rsbs	r0, r0, #0
	lsls	r0, r0, #24
	strb	r3, [r4, #28]
	lsrs	r0, r0, #24
	ldr	r3, .L284+8
	bl	.L5
	mov	r9, r0
	ldr	r3, .L284+16
	bl	.L5
	mov	r2, r9
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	strb	r3, [r2, #1]
	ldrb	r3, [r5]
	b	.L257
.L279:
	mov	r0, r9
	ldr	r3, .L284
	bics	r0, r2
	bl	.L5
	subs	r4, r0, #0
	beq	.L245
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L245
	ldr	r3, .L284+20
	bl	.L5
	mov	r9, r0
	cmp	r0, #0
	ble	.L283
	ldr	r3, .L284+24
	mov	r10, r3
	ldr	r3, .L284+28
	mov	fp, r3
	movs	r3, #50
	mov	ip, r3
	add	ip, ip, r4
	mov	r3, ip
	movs	r7, #0
	str	r3, [sp, #4]
	adds	r6, r6, #4
.L252:
	movs	r1, r7
	movs	r0, r4
	bl	.L8
	subs	r5, r0, #0
	beq	.L253
	ldr	r3, [r4]
	ldrb	r1, [r3, #4]
	bl	.L286
	ldrb	r3, [r6, r7]
	ldr	r2, [sp, #4]
	adds	r5, r5, r0
	adds	r5, r5, #50
	strb	r3, [r5]
	strb	r3, [r2, r7]
.L253:
	adds	r7, r7, #1
	cmp	r9, r7
	bne	.L252
.L254:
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
	b	.L247
.L278:
	ldrb	r0, [r0, #6]
	lsls	r0, r0, #29
	lsrs	r0, r0, #30
	ldr	r3, .L284+32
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
	b	.L247
.L283:
	adds	r6, r6, #4
	b	.L254
.L285:
	.align	2
.L284:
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
	bne	.LCB1754
	b	.L313	@long jump
.LCB1754:
	movs	r3, #63
	movs	r2, r0
	bics	r2, r3
	cmp	r2, #192
	beq	.L314
	movs	r3, #5
	ldr	r2, .L319
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r5, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r5, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L319+4
	bl	.L5
	subs	r6, r0, #0
	beq	.L287
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L287
	adds	r3, r5, #4
	mov	r8, r3
.L290:
	lsrs	r7, r4, #31
	adds	r7, r7, r4
	asrs	r7, r7, #1
	cmp	r4, #1
	ble	.L287
	mov	r4, r8
	ldr	r3, .L319+8
	movs	r5, #0
	mov	r8, r3
	adds	r4, r4, #2
	b	.L299
.L316:
	cmp	r3, #28
	beq	.L315
.L295:
	ldrb	r2, [r6, r3]
	ldrb	r1, [r4, #1]
	adds	r2, r2, r1
	strb	r2, [r6, r3]
.L297:
	adds	r5, r5, #1
	adds	r4, r4, #2
	cmp	r7, r5
	ble	.L287
.L299:
	ldrb	r3, [r4]
	cmp	r3, #71
	bls	.L316
	cmp	r3, #87
	bls	.L317
	cmp	r3, #88
	bne	.L297
	ldr	r3, .L319+12
	ldrb	r0, [r6, #28]
	bl	.L5
	ldrb	r2, [r4, #1]
	ldrb	r3, [r0, #6]
	adds	r5, r5, #1
	adds	r3, r3, r2
	strb	r3, [r0, #6]
	adds	r4, r4, #2
	cmp	r7, r5
	bgt	.L299
.L287:
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L317:
	ldr	r3, [r6]
	ldrb	r0, [r3, #4]
	bl	.L10
	ldrb	r3, [r4]
	subs	r3, r3, #72
	ldrb	r2, [r0, r3]
	ldrb	r1, [r4, #1]
	adds	r2, r2, r1
	strb	r2, [r0, r3]
	b	.L297
.L315:
	ldr	r3, .L319+12
	ldrb	r0, [r6, #28]
	bl	.L5
	ldr	r3, .L319+16
	mov	r9, r0
	movs	r0, r6
	bl	.L5
	cmp	r0, #0
	beq	.L318
.L296:
	mov	r2, r9
	ldrb	r3, [r6, #16]
	strb	r3, [r2]
	ldrb	r3, [r6, #17]
	strb	r3, [r2, #1]
	ldrb	r3, [r4]
	b	.L295
.L314:
	ldr	r3, .L319+4
	bics	r0, r2
	bl	.L5
	subs	r6, r0, #0
	beq	.L287
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L287
	ldr	r3, .L319+20
	bl	.L5
	adds	r5, r5, #4
	ldr	r3, .L319+24
	movs	r0, r6
	bl	.L5
	mov	r8, r5
	add	r8, r8, r0
	mov	r3, r8
	ldr	r2, .L319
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
	b	.L290
.L313:
	movs	r3, #1
	ldr	r2, .L319
	ldr	r1, [r2]
	mov	r9, r2
	movs	r2, #7
	adds	r4, r5, #7
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r5, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L319+4
	bl	.L5
	mov	r8, r4
	subs	r6, r0, #0
	beq	.L289
	movs	r3, #0
	str	r3, [r0]
.L289:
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
	b	.L290
.L318:
	mov	r0, r9
	ldr	r3, .L319+28
	bl	.L5
	b	.L296
.L320:
	.align	2
.L319:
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
	ldr	r3, .L371
	movs	r6, r1
	bl	.L5
	mov	r4, sp
	cmp	r0, #0
	beq	.L323
	movs	r2, #8
	mov	r1, sp
	ldr	r3, .L371+4
	bl	.L5
	movs	r2, #11
	ldr	r7, .L371+8
	ldrsb	r2, [r7, r2]
	cmp	r2, #0
	beq	.L323
	movs	r3, #110
	ldrsb	r1, [r6, r3]
	cmp	r1, #0
	beq	.L324
	ldr	r3, [sp, #8]
	lsls	r3, r3, #8
	lsrs	r3, r3, #20
	adds	r3, r3, r1
	movs	r1, #250
	lsls	r1, r1, #4
	cmp	r3, r1
	bgt	.L365
.L325:
	ldr	r1, [r4, #8]
	ldr	r0, .L371+12
	lsls	r3, r3, #20
	lsrs	r3, r3, #8
	ands	r1, r0
	orrs	r3, r1
	str	r3, [r4, #8]
.L324:
	movs	r1, #11
	movs	r3, #192
	ldrsb	r1, [r6, r1]
	tst	r3, r1
	beq	.L326
	ldr	r3, .L371+16
	mov	r8, r3
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	beq	.L327
	cmp	r2, r1
	bne	.LCB2037
	b	.L364	@long jump
.LCB2037:
.L323:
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
.L326:
	movs	r0, #250
	ldrh	r3, [r4, #12]
	lsls	r3, r3, #18
	lsrs	r3, r3, #20
	adds	r3, r3, #1
	lsls	r0, r0, #4
	cmp	r3, r0
	bgt	.L366
.L330:
	lsls	r3, r3, #20
	lsrs	r3, r3, #18
	mov	r8, r3
	ldrh	r0, [r4, #12]
	ldr	r3, .L371+20
	ands	r0, r3
	mov	r3, r8
	orrs	r3, r0
	strh	r3, [r4, #12]
	ldr	r3, .L371+16
	mov	r8, r3
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	beq	.L327
	cmp	r2, r1
	beq	.L364
.L338:
	mov	r3, r8
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	bne	.LCB2095
	b	.L367	@long jump
.LCB2095:
.L339:
	movs	r3, #11
	ldrsb	r3, [r7, r3]
	cmp	r3, r1
	bne	.L323
	mov	r0, r8
	ldr	r3, .L371+24
	bl	.L5
	cmp	r0, #0
	bne	.L323
.L342:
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
	bcs	.L323
	adds	r3, r3, #1
	strb	r3, [r4, #11]
	lsrs	r3, r3, #8
	ands	r3, r1
	bics	r2, r1
	orrs	r2, r3
	strb	r2, [r4, #12]
	b	.L323
.L365:
	movs	r3, r1
	b	.L325
.L366:
	movs	r3, r0
	b	.L330
.L327:
	ldr	r3, .L371+24
	mov	r0, r8
	mov	r9, r3
	bl	.L5
	cmp	r0, #0
	bne	.L368
.L332:
	ldr	r3, .L371+28
	bl	.L5
	cmp	r0, #2
	beq	.L369
	movs	r2, #63
	ldr	r3, .L371+32
	ldrb	r1, [r3, #14]
	ands	r2, r1
	movs	r1, #0
.L335:
	ldrh	r3, [r3, #16]
	lsls	r3, r3, #22
	lsls	r2, r2, #8
	lsrs	r3, r3, #8
	orrs	r3, r2
	ldr	r0, .L371+36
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
	beq	.L370
	mov	r3, r8
	ldr	r3, [r3]
	ldrb	r0, [r3, #4]
.L337:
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
.L333:
	movs	r3, #192
	tst	r3, r1
	beq	.LCB2242
	b	.L323	@long jump
.LCB2242:
	b	.L338
.L364:
	ldr	r3, .L371+24
	mov	r9, r3
.L328:
	movs	r0, r7
	bl	.L9
	cmp	r0, #0
	beq	.L332
	movs	r1, #11
	ldrsb	r1, [r6, r1]
	b	.L333
.L368:
	movs	r1, #11
	movs	r3, #11
	ldrsb	r1, [r6, r1]
	ldrsb	r3, [r7, r3]
	cmp	r3, r1
	bne	.L333
	b	.L328
.L367:
	movs	r0, r7
	ldr	r3, .L371+24
	bl	.L5
	cmp	r0, #0
	bne	.LCB2277
	b	.L342	@long jump
.LCB2277:
	movs	r1, #11
	ldrsb	r1, [r6, r1]
	b	.L339
.L370:
	ldr	r3, [r7]
	ldrb	r0, [r3, #4]
	b	.L337
.L369:
	movs	r2, #63
	ldr	r3, .L371+40
	ldrb	r3, [r3, #17]
	movs	r1, #1
	ands	r2, r3
	ldr	r3, .L371+32
	b	.L335
.L372:
	.align	2
.L371:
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
	ldr	r3, .L424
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
	beq	.L374
	movs	r3, #81
	movs	r2, #72
	ldrb	r3, [r7, r3]
	adds	r3, r3, #12
	ldrh	r2, [r7, r2]
	lsls	r3, r3, #1
	adds	r3, r6, r3
	strh	r2, [r3, #6]
.L374:
	movs	r3, #111
	ldrsb	r1, [r7, r3]
	cmp	r1, #0
	blt	.L375
	movs	r0, r6
	ldr	r3, .L424+4
	bl	.L5
.L375:
	movs	r2, #115
	ldr	r0, [sp, #44]
	ldrb	r2, [r7, r2]
	ldrb	r3, [r6, #18]
	adds	r3, r3, r2
	movs	r2, r0
	strb	r3, [r6, #18]
	ldr	r1, .L424+8
	ldr	r3, [r7, #116]
	ands	r2, r1
	ands	r1, r3
	adds	r2, r2, r1
	ldr	r1, .L424+12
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
	ldr	r3, .L424+16
	bl	.L5
	movs	r0, r7
	ldr	r3, .L424+20
	bl	.L5
	cmp	r0, #0
	ble	.L376
	movs	r3, #80
	ldrb	r3, [r7, r3]
	adds	r3, r6, r3
	adds	r3, r3, #40
	strb	r0, [r3]
.L376:
	movs	r0, r6
	ldr	r3, .L424+24
	bl	.L5
	ldr	r3, [r6, #12]
	orrs	r3, r5
	str	r3, [r6, #12]
	ldr	r3, .L424+28
	ldr	r0, [r3]
	mov	r9, r3
	ldr	r2, .L424+32
	ldrh	r3, [r0, #2]
	mov	ip, r2
	cmp	r3, r2
	bne	.LCB2438
	b	.L373	@long jump
.LCB2438:
	ldr	r2, .L424+36
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	adds	r3, r3, #2
	mov	r8, r2
	cmp	r3, r2
	ble	.LCB2445
	b	.L419	@long jump
.LCB2445:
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
	b	.L382
.L380:
	adds	r2, r2, #1
	adds	r1, r1, #1
	cmp	r2, #72
	beq	.L420
.L382:
	ldrb	r0, [r4, r2]
	ldrb	r3, [r1]
	subs	r3, r3, r0
	lsls	r3, r3, #24
	lsrs	r0, r3, #24
	mov	fp, r0
	cmp	r3, #0
	beq	.L380
	ldr	r3, [sp]
	ldrh	r3, [r3, #2]
	cmp	r3, ip
	bne	.LCB2484
	b	.L373	@long jump
.LCB2484:
	adds	r3, r3, #2
	ldr	r0, [sp]
	cmp	r8, r3
	blt	.L419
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
	bne	.L382
.L420:
	movs	r4, r7
	mov	r7, r10
	ldr	r3, [r7]
	ldrb	r0, [r3, #4]
	ldr	r3, .L424+40
	bl	.L5
	mov	r10, r0
	cmp	r0, #0
	beq	.L383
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
	ldr	r2, .L424+32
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
	b	.L386
.L384:
	adds	r3, r3, #1
	cmp	r3, #17
	beq	.L421
.L386:
	mov	r2, ip
	ldrb	r1, [r0, r3]
	ldrb	r2, [r2, r3]
	subs	r2, r2, r1
	lsls	r2, r2, #24
	lsrs	r1, r2, #24
	cmp	r2, #0
	beq	.L384
	ldrh	r2, [r7, #2]
	cmp	r2, r10
	beq	.L373
	adds	r2, r2, #2
	cmp	r8, r2
	blt	.L422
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
	bne	.L386
.L421:
	ldr	r3, [sp, #4]
	mov	r7, fp
	mov	r9, r3
	ldr	r5, [sp]
.L383:
	ldrb	r3, [r6, #28]
	cmp	r3, #0
	beq	.L389
	movs	r3, #72
	ldrh	r0, [r7, r3]
	cmp	r0, #0
	bne	.L423
.L389:
	mov	r3, r9
	ldr	r0, [r3]
.L388:
	ldrh	r3, [r0, #2]
	ldr	r2, .L424+32
	cmp	r3, r2
	beq	.L373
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
	beq	.L373
	cmp	r1, #0
	beq	.L373
	adds	r3, r3, #4
	subs	r3, r3, r1
	strh	r3, [r0, #2]
	b	.L373
.L419:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
.L373:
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
.L422:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L373
.L423:
	ldr	r3, .L424+44
	bl	.L5
	ldr	r3, .L424+48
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
	beq	.L388
	ldrh	r3, [r0, #2]
	ldr	r1, .L424+32
	cmp	r3, r1
	beq	.L373
	adds	r3, r3, #2
	cmp	r8, r3
	blt	.L419
	strh	r3, [r0, #2]
	ldrh	r3, [r4, #2]
	adds	r3, r3, #2
	strh	r3, [r4, #2]
	movs	r3, #88
	lsls	r5, r5, #1
	adds	r4, r4, r5
	strb	r3, [r4, #6]
	strb	r2, [r4, #7]
	b	.L388
.L425:
	.align	2
.L424:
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
	bne	.L427
	ldr	r3, [r0, #4]
	ldrb	r3, [r3, #4]
	cmp	r3, #81
	beq	.LCB2739
	b	.L480	@long jump
.LCB2739:
.L427:
	movs	r3, #255
	ldr	r6, .L487
	strb	r3, [r5, #1]
	ldr	r0, [r6]
	mov	r9, r3
	ldr	r2, .L487+4
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	bne	.LCB2749
	b	.L426	@long jump
.LCB2749:
	ldr	r2, .L487+8
	adds	r3, r3, #5
	mov	fp, r2
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r3, r2
	ble	.LCB2756
	b	.L481	@long jump
.LCB2756:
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
.L432:
	ldr	r3, .L487+4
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
	b	.L438
.L436:
	adds	r2, r2, #1
	adds	r0, r0, #1
	cmp	r2, #72
	beq	.L482
.L438:
	ldrb	r6, [r4, r2]
	ldrb	r3, [r0]
	subs	r3, r3, r6
	lsls	r3, r3, #24
	lsrs	r6, r3, #24
	cmp	r3, #0
	beq	.L436
	ldrh	r3, [r1, #2]
	cmp	r3, ip
	beq	.L426
	adds	r3, r3, #2
	cmp	r3, r9
	bgt	.L479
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
	bne	.L438
.L482:
	ldr	r3, [r4]
	ldrb	r0, [r3, #4]
	ldr	r3, .L487+12
	bl	.L5
	mov	r6, r8
	mov	r9, r0
	cmp	r0, #0
	bne	.LCB2857
	b	.L439	@long jump
.LCB2857:
	ldr	r1, [sp, #4]
	add	r0, sp, #16
	bl	REW_applyBWLChanges
	movs	r2, #1
	add	r1, sp, #16
	mov	ip, r1
	rsbs	r2, r2, #0
	add	r2, r2, ip
	mov	ip, r2
	ldr	r2, .L487+4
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
	b	.L442
.L440:
	adds	r3, r3, #1
	cmp	r3, #17
	bne	.LCB2887
	b	.L483	@long jump
.LCB2887:
.L442:
	mov	r2, ip
	ldrb	r1, [r0, r3]
	ldrb	r2, [r2, r3]
	subs	r2, r2, r1
	lsls	r2, r2, #24
	lsrs	r1, r2, #24
	cmp	r2, #0
	beq	.L440
	ldrh	r2, [r4, #2]
	cmp	r2, r9
	beq	.L426
	ldr	r6, [sp, #8]
	adds	r2, r2, #2
	cmp	r2, r6
	ble	.LCB2904
	b	.L484	@long jump
.LCB2904:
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
	b	.L440
.L479:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
.L426:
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
.L480:
	movs	r3, #64
	rsbs	r3, r3, #0
	orrs	r3, r1
	strb	r3, [r5, #1]
	ldr	r3, .L487+16
	bl	.L5
	movs	r3, r0
	ldr	r6, .L487
	ldr	r2, [r6]
	mov	r9, r0
	adds	r3, r3, #2
	ldrh	r1, [r2, #2]
	ldr	r0, .L487+4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r1, r0
	beq	.L426
	ldr	r0, .L487+8
	adds	r1, r1, r3
	mov	fp, r0
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r1, r0
	bgt	.L485
	strh	r1, [r2, #2]
	ldrh	r1, [r5, #2]
	adds	r3, r3, r1
	strh	r3, [r5, #2]
	mov	r3, r9
	cmp	r3, #0
	ble	.L434
	ldr	r3, .L487+20
	mov	r10, r3
	ldr	r3, .L487+24
	str	r3, [sp]
	movs	r3, r6
	mov	r6, r9
	mov	r9, r3
	str	r5, [sp, #144]
.L431:
	movs	r1, r7
	movs	r0, r4
	bl	.L8
	subs	r5, r0, #0
	beq	.L433
	ldr	r3, [r4]
	ldrb	r1, [r3, #4]
	ldr	r3, [sp]
	bl	.L5
	mov	r2, r8
	adds	r5, r5, r0
	adds	r5, r5, #50
	ldrb	r3, [r5]
	strb	r3, [r2, r7]
.L433:
	adds	r7, r7, #1
	cmp	r6, r7
	bne	.L431
	mov	r3, r9
	mov	r9, r6
	movs	r6, r3
	ldr	r5, [sp, #144]
.L434:
	mov	r2, r8
	add	r2, r2, r9
	str	r2, [sp]
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	add	r7, sp, #32
	strb	r3, [r2, #1]
	movs	r1, r7
	ldr	r2, .L487+28
	ldr	r3, .L487+32
	movs	r0, r4
	bl	.L5
	ldr	r3, [r7, #12]
	ldr	r2, [sp, #8]
	orrs	r2, r3
	movs	r3, r2
	ldr	r2, .L487+36
	ands	r3, r2
	str	r3, [r7, #12]
	movs	r3, #0
	strb	r3, [r7, #28]
	b	.L432
.L483:
	mov	r6, r10
	ldr	r4, [sp, #12]
.L439:
	ldrb	r3, [r4, #28]
	cmp	r3, #0
	beq	.L445
	movs	r3, #72
	ldr	r2, [sp, #4]
	ldrh	r0, [r2, r3]
	cmp	r0, #0
	bne	.L486
.L445:
	ldr	r1, [r6]
.L444:
	ldrh	r2, [r1, #2]
	ldr	r3, .L487+4
	cmp	r2, r3
	bne	.LCB3058
	b	.L426	@long jump
.LCB3058:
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
	bne	.LCB3075
	b	.L426	@long jump
.LCB3075:
	cmp	r4, #0
	bne	.LCB3080
	b	.L426	@long jump
.LCB3080:
	adds	r2, r2, #4
	subs	r2, r2, r4
	strh	r2, [r1, #2]
	b	.L426
.L481:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L426
.L485:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L426
.L484:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
	b	.L426
.L486:
	ldr	r3, .L487+40
	bl	.L5
	mov	r9, r0
	ldr	r3, .L487+44
	ldrb	r0, [r4, #28]
	bl	.L5
	mov	r2, r9
	ldrb	r3, [r0, #6]
	subs	r3, r2, r3
	lsls	r3, r3, #24
	ldr	r1, [r6]
	lsrs	r2, r3, #24
	cmp	r3, #0
	beq	.L444
	ldrh	r3, [r1, #2]
	ldr	r0, .L487+4
	cmp	r3, r0
	bne	.LCB3127
	b	.L426	@long jump
.LCB3127:
	mov	r0, fp
	adds	r3, r3, #2
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r3, r0
	ble	.LCB3133
	b	.L479	@long jump
.LCB3133:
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
	b	.L444
.L488:
	.align	2
.L487:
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
	ldr	r7, .L513
	ldr	r3, [r7]
	mov	r10, r3
	ldr	r3, .L513+4
	ldr	r4, .L513+8
	ldrsb	r0, [r3, r0]
	sub	sp, sp, #12
	mov	r8, r3
	bl	.L239
	movs	r5, r0
	movs	r0, #11
	ldr	r3, .L513+12
	ldrsb	r0, [r3, r0]
	mov	r9, r3
	bl	.L239
	ldr	r1, [r7]
	ldr	r2, .L513+16
	ldrh	r3, [r1, #2]
	movs	r6, r0
	cmp	r3, r2
	beq	.L489
	ldr	r4, .L513+20
	adds	r2, r3, #4
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	cmp	r2, r4
	bgt	.L511
	cmp	r3, #0
	beq	.L502
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L493:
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
	bne	.L494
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
.L495:
	ldr	r1, [r7]
	ldr	r2, .L513+16
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	beq	.L489
	adds	r2, r3, #4
	cmp	r4, r2
	blt	.L511
	cmp	r3, #0
	beq	.L503
	adds	r5, r1, r3
	movs	r3, #4
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	strh	r3, [r5, #2]
	mov	r8, r3
	strh	r2, [r1, #2]
	cmp	r6, #0
	beq	.L499
.L512:
	subs	r3, r3, #2
	strb	r3, [r5]
	mov	r3, r9
	ldrb	r3, [r3, #19]
	lsls	r3, r3, #24
	str	r5, [sp]
	asrs	r3, r3, #24
	beq	.LCB3265
	b	.L500	@long jump
.LCB3265:
	mov	r3, r10
	movs	r2, #5
	mov	r1, r9
	movs	r0, r6
	bl	REW_storeCombatDataDead
.L489:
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
.L502:
	movs	r2, #8
	movs	r3, #4
	b	.L493
.L494:
	str	r3, [sp]
	movs	r2, #3
	mov	r3, r10
	mov	r1, r8
	movs	r0, r5
	bl	REW_storeCombatData
	b	.L495
.L511:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
	b	.L489
.L503:
	movs	r3, #4
	movs	r2, #8
	adds	r5, r1, r3
	movs	r3, #4
	strh	r3, [r5, #2]
	mov	r8, r3
	strh	r2, [r1, #2]
	cmp	r6, #0
	bne	.L512
.L499:
	mov	r3, r9
	movs	r1, #17
	movs	r0, #16
	ldrsb	r1, [r3, r1]
	ldrsb	r0, [r3, r0]
	ldr	r3, .L513+24
	bl	.L5
	movs	r3, #65
	strh	r3, [r5]
	mov	r3, r9
	ldr	r2, .L513+28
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
	ldr	r3, .L513+16
	ldrh	r2, [r1, #2]
	mov	fp, r3
	cmp	r2, r3
	beq	.L489
	adds	r7, r2, #4
	cmp	r4, r7
	blt	.L511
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
	beq	.L489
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
	beq	.L489
	cmp	r5, #0
	beq	.L489
	adds	r2, r2, #8
	subs	r2, r2, r5
	strh	r2, [r1, #2]
	b	.L489
.L500:
	mov	r3, r10
	movs	r2, #0
	mov	r1, r9
	movs	r0, r6
	bl	REW_storeCombatData
	b	.L489
.L514:
	.align	2
.L513:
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
	ldr	r2, .L531
	lsls	r1, r3, #6
	movs	r5, r0
	strb	r1, [r2, #15]
	lsls	r3, r3, #27
	bpl	.L516
	ldrh	r3, [r2, #16]
	subs	r3, r3, #1
	strh	r3, [r2, #16]
.L516:
	ldrh	r3, [r5, #2]
	cmp	r3, #4
	bls	.L515
	movs	r3, #2
	movs	r4, #0
	mov	r8, r3
	ldr	r6, .L531+4
	adds	r7, r5, #4
.L519:
	ldrb	r0, [r7, r4]
	bl	.L11
	cmp	r0, #0
	beq	.L518
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L518
	mov	r2, r8
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
.L518:
	ldrh	r3, [r5, #2]
	adds	r4, r4, #1
	subs	r3, r3, #4
	cmp	r3, r4
	bgt	.L519
.L515:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L532:
	.align	2
.L531:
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
	ldr	r1, .L549
	lsls	r2, r3, #4
	bics	r2, r0
	strb	r2, [r1, #15]
	lsls	r3, r3, #27
	bpl	.L534
	ldrh	r3, [r1, #16]
	adds	r3, r3, #1
	strh	r3, [r1, #16]
.L534:
	ldrh	r3, [r5, #2]
	cmp	r3, #4
	bls	.L533
	movs	r3, #66
	movs	r4, #0
	mov	r8, r3
	ldr	r6, .L549+4
	adds	r7, r5, #4
.L537:
	ldrb	r0, [r7, r4]
	bl	.L11
	cmp	r0, #0
	beq	.L536
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L536
	mov	r2, r8
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
.L536:
	ldrh	r3, [r5, #2]
	adds	r4, r4, #1
	subs	r3, r3, #4
	cmp	r3, r4
	bgt	.L537
.L533:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L550:
	.align	2
.L549:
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
	beq	.L554
	cmp	r0, #128
	bne	.L556
	movs	r0, #64
	movs	r5, #64
.L552:
	ldr	r3, .L557
	bl	.L5
	cmp	r0, #0
	bne	.L553
	movs	r3, #1
	strb	r3, [r4]
.L553:
	@ sp needed
	movs	r0, r5
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
.L556:
	ldrb	r3, [r1]
	adds	r3, r3, #1
	movs	r0, #0
	movs	r5, #0
	strb	r3, [r1]
	b	.L552
.L554:
	movs	r0, #128
	movs	r5, #128
	b	.L552
.L558:
	.align	2
.L557:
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
	ldr	r6, .L595
	ldrb	r5, [r6, #15]
	sub	sp, sp, #12
	cmp	r5, #0
	bne	.LCB3633
	b	.L572	@long jump
.LCB3633:
	cmp	r5, #128
	beq	.LCB3635
	b	.L591	@long jump
.LCB3635:
	movs	r0, #64
	movs	r5, #0
	movs	r7, #64
.L560:
	ldr	r3, .L595+4
	bl	.L5
	ldr	r3, .L595+8
	ldr	r1, [r3]
	mov	fp, r3
	ldr	r2, .L595+12
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	beq	.L559
	ldr	r2, .L595+16
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	movs	r4, r2
	str	r2, [sp, #4]
	adds	r2, r3, #4
	cmp	r2, r4
	ble	.LCB3657
	b	.L592	@long jump
.LCB3657:
	cmp	r3, #0
	bne	.LCB3659
	b	.L574	@long jump
.LCB3659:
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L564:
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
	bne	.L565
	ldrb	r3, [r2, #1]
	movs	r2, #32
	orrs	r3, r2
	mov	r2, r8
	strb	r3, [r2, #1]
.L565:
	movs	r3, #0
	mov	r10, r3
	adds	r3, r3, #2
	movs	r5, #1
	mov	r9, r3
	ldr	r7, .L595+20
	b	.L571
.L566:
	adds	r5, r5, #1
	cmp	r5, #64
	beq	.L593
.L569:
	ldrb	r4, [r6, #15]
.L571:
	adds	r4, r4, r5
	movs	r0, r4
	bl	.L7
	cmp	r0, #0
	beq	.L566
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L566
	mov	r2, r9
	ldr	r3, [r0, #12]
	tst	r3, r2
	beq	.L566
	mov	r3, fp
	ldr	r2, [r3]
	ldr	r1, .L595+12
	ldrh	r3, [r2, #2]
	cmp	r3, r1
	beq	.L559
	ldr	r1, [sp, #4]
	cmp	r1, r3
	ble	.L594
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
	bne	.L569
.L593:
	mov	r3, fp
	ldr	r4, [r3]
	ldr	r2, .L595+12
	ldrh	r3, [r4, #2]
	cmp	r3, r2
	beq	.L559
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
	beq	.L559
	cmp	r1, #0
	beq	.L559
	adds	r3, r3, #4
	subs	r3, r3, r1
	strh	r3, [r4, #2]
	b	.L559
.L591:
	movs	r0, #0
	movs	r5, #1
	movs	r7, #0
	b	.L560
.L594:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
.L559:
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
.L574:
	movs	r2, #8
	movs	r3, #4
	b	.L564
.L572:
	movs	r0, #128
	movs	r7, #128
	b	.L560
.L592:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
	b	.L559
.L596:
	.align	2
.L595:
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
	ldr	r3, .L644
	ldrh	r2, [r3, #16]
	sub	sp, sp, #52
	cmp	r2, #1
	bne	.LCB3852
	b	.L597	@long jump
.LCB3852:
	ldrb	r3, [r3, #20]
	cmp	r3, #127
	bls	.LCB3855
	b	.L597	@long jump
.LCB3855:
	movs	r3, #0
	str	r3, [sp, #12]
	adds	r3, r3, #1
	mov	fp, r3
	ldr	r3, .L644+4
	mov	r9, r3
	ldr	r3, .L644+8
	str	r3, [sp, #36]
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	mov	r6, fp
	mov	r10, r9
	str	r3, [sp, #44]
	str	r3, [sp, #40]
	b	.L618
.L615:
	adds	r6, r6, #1
	cmp	r6, #64
	bne	.LCB3876
	b	.L597	@long jump
.LCB3876:
.L618:
	movs	r0, r6
	bl	.L8
	subs	r4, r0, #0
	beq	.L615
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L615
	ldr	r3, [r0, #12]
	ldr	r7, .L644+12
	tst	r3, r7
	bne	.L615
	ldr	r3, .L644+16
	str	r3, [sp, #8]
	bl	.L5
	cmp	r0, #4
	bgt	.L615
	movs	r0, r4
	ldr	r3, .L644+20
	bl	.L5
	mov	fp, r0
	cmp	r0, #0
	bgt	.LCB3902
	b	.L602	@long jump
.LCB3902:
	movs	r3, #0
	str	r3, [sp, #16]
	ldr	r3, .L644+24
	mov	r8, r3
	movs	r3, #192
	mov	r9, r3
	ldr	r3, .L644+28
	str	r6, [sp, #24]
	movs	r5, #0
	mov	r6, r8
	str	r3, [sp, #20]
	b	.L614
.L642:
	cmp	r3, #1
	bne	.L605
	ldr	r3, [r4, #12]
	orrs	r1, r3
	lsls	r1, r1, #26
	bpl	.L608
.L605:
	adds	r5, r5, #1
	cmp	fp, r5
	bne	.LCB3929
	b	.L641	@long jump
.LCB3929:
.L614:
	movs	r1, r5
	movs	r0, r4
	bl	.L11
	cmp	r0, #0
	beq	.L605
	ldr	r1, [r0, #12]
	tst	r1, r7
	bne	.L605
	movs	r3, #11
	ldrsb	r3, [r0, r3]
	mov	ip, r3
	mov	r3, r9
	mov	r2, ip
	tst	r3, r2
	bne	.L605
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
	bne	.L642
	ldrb	r3, [r4, #27]
	cmp	ip, r3
	bne	.L605
.L608:
	ldr	r3, [sp, #8]
	bl	.L5
	cmp	r0, #4
	bgt	.L605
	movs	r3, #50
	mov	r8, r3
	add	r8, r8, r4
	mov	r3, r8
	ldrb	r3, [r3, r5]
	ldr	r2, [sp, #20]
	movs	r1, r5
	movs	r0, r4
	str	r3, [sp, #4]
	bl	.L646
	mov	r2, r8
	ldrb	r3, [r2, r5]
	mov	r8, r3
	ldr	r3, [sp, #4]
	cmp	r3, r8
	beq	.L605
	ldr	r3, .L644+32
	ldr	r0, [sp, #12]
	ldr	r1, [r3]
	ldrh	r3, [r1, #2]
	cmp	r0, #0
	bne	.L609
	ldr	r0, .L644+36
	cmp	r3, r0
	beq	.L597
	adds	r2, r3, #6
	mov	ip, r2
	ldr	r2, [sp, #40]
	ldr	r0, [sp, #36]
	cmp	ip, r2
	bgt	.L640
	cmp	r3, #0
	beq	.L643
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
.L609:
	ldr	r0, .L644+36
	cmp	r3, r0
	beq	.L597
	ldr	r0, .L644+8
.L612:
	lsls	r0, r0, #16
	adds	r3, r3, #2
	lsrs	r0, r0, #16
	cmp	r3, r0
	bgt	.L640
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
	beq	.LCB4064
	b	.L614	@long jump
.LCB4064:
.L641:
	ldr	r6, [sp, #24]
.L602:
	ldr	r3, [sp, #12]
	cmp	r3, #0
	bne	.LCB4071
	b	.L615	@long jump
.LCB4071:
	movs	r3, #66
	ldr	r2, [sp, #28]
	strb	r3, [r2]
	strb	r6, [r2, #1]
	ldr	r2, [sp, #32]
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	strb	r3, [r2, #1]
	ldr	r3, .L644+32
	ldr	r1, [r3]
	ldr	r2, .L644+36
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	bne	.LCB4086
	b	.L615	@long jump
.LCB4086:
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
	bne	.LCB4101
	b	.L615	@long jump
.LCB4101:
	cmp	r0, #0
	bne	.LCB4106
	b	.L615	@long jump
.LCB4106:
	adds	r3, r3, #4
	subs	r3, r3, r0
	adds	r6, r6, #1
	strh	r3, [r1, #2]
	cmp	r6, #64
	beq	.LCB4112
	b	.L618	@long jump
.LCB4112:
.L597:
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
.L640:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r1, #2]
	b	.L597
.L643:
	adds	r3, r1, #4
	movs	r2, r3
	str	r3, [sp, #28]
	movs	r3, #6
	strh	r3, [r2, #2]
	adds	r3, r2, #4
	str	r3, [sp, #32]
	movs	r3, #10
	b	.L612
.L645:
	.align	2
.L644:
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
	ldr	r3, .L658
	ldr	r4, [r3]
	movs	r3, #0
	push	{r6, r7, lr}
	ldr	r5, .L658+4
	sub	sp, sp, #8
	ldrb	r6, [r5, #15]
	movs	r1, r4
	str	r3, [sp, #4]
	ldr	r2, .L658+8
	ldr	r3, .L658+12
	add	r0, sp, #4
	bl	.L5
	ldrb	r5, [r5, #15]
	adds	r6, r6, #64
	adds	r5, r5, #1
	cmp	r6, r5
	ble	.L648
	lsls	r3, r5, #3
	adds	r4, r4, r3
	ldr	r3, .L658+16
	mov	r9, r3
	movs	r3, #19
	mov	r10, r3
	adds	r3, r3, #29
	mov	r8, r3
	movs	r7, #49
.L650:
	movs	r0, r5
	bl	.L9
	cmp	r0, #0
	beq	.L649
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L649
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
.L649:
	adds	r5, r5, #1
	adds	r4, r4, #8
	cmp	r6, r5
	bgt	.L650
.L648:
	ldr	r3, .L658+20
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
.L659:
	.align	2
.L658:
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
	ldr	r3, .L694
	ldr	r3, [r3]
	sub	sp, sp, #36
	str	r3, [sp, #24]
	ldr	r3, .L694+4
	ldrb	r7, [r3, #15]
	ldr	r3, .L694+8
	str	r3, [sp, #12]
	ldr	r3, .L694+12
	str	r3, [sp, #20]
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	str	r3, [sp, #16]
	str	r3, [sp, #28]
	adds	r7, r7, #1
.L674:
	movs	r0, r7
	ldr	r3, [sp, #12]
	bl	.L5
	cmp	r0, #0
	beq	.L661
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L661
	ldr	r3, .L694+16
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
	ldr	r2, .L694+20
	mov	fp, r2
	ldr	r2, .L694+12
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
.L671:
	mov	r1, ip
	ldrb	r2, [r3]
	ldrb	r4, [r3, #1]
	ldrb	r1, [r1, r2]
	cmp	r1, r4
	beq	.L662
	ldrh	r2, [r7, #2]
	cmp	r0, #0
	bne	.L663
	cmp	r2, fp
	beq	.L660
	ldr	r0, [sp, #20]
	str	r0, [sp, #4]
	ldr	r0, [sp, #16]
	adds	r5, r2, #6
	cmp	r5, r0
	bgt	.L692
	cmp	r2, #0
	bne	.L667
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
	bgt	.L692
.L670:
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
.L662:
	ldr	r2, [sp]
	adds	r3, r3, #2
	cmp	r2, r3
	bne	.L671
	movs	r3, r7
	mov	r7, r8
	mov	r8, r0
	mov	r0, ip
	mov	ip, r3
	mov	r3, r8
	mov	r4, r9
	mov	r6, r10
	cmp	r3, #0
	bne	.L693
.L661:
	subs	r6, r6, #1
	adds	r7, r7, #1
	cmp	r6, #0
	bne	.L674
.L660:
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
.L667:
	movs	r0, r2
	lsls	r5, r5, #16
	lsrs	r2, r5, #16
	adds	r5, r7, r0
	movs	r0, #6
	strh	r0, [r5, #2]
	adds	r0, r5, #4
	mov	r9, r0
	strh	r2, [r7, #2]
.L663:
	cmp	r2, fp
	beq	.L660
	ldr	r0, [sp, #8]
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	adds	r2, r2, #2
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	cmp	r2, r0
	ble	.L670
.L692:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L660
.L693:
	movs	r3, #66
	strb	r7, [r5, #1]
	strb	r3, [r5]
	ldrb	r3, [r0, #16]
	strb	r3, [r4]
	ldrb	r3, [r0, #17]
	strb	r3, [r4, #1]
	mov	r3, ip
	ldr	r2, .L694+20
	ldrh	r3, [r3, #2]
	mov	fp, r3
	cmp	r3, r2
	beq	.L661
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
	beq	.L661
	mov	r3, r9
	cmp	r3, #0
	beq	.L661
	mov	r3, fp
	mov	r2, r9
	adds	r3, r3, #4
	subs	r3, r3, r2
	mov	r2, ip
	strh	r3, [r2, #2]
	b	.L661
.L695:
	.align	2
.L694:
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
	ldr	r2, .L707
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	movs	r5, r0
	ldrb	r0, [r3, r2]
	ldr	r3, .L707+4
	bl	.L5
	subs	r4, r0, #0
	beq	.L696
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L696
	movs	r2, #2
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
	ldrb	r3, [r5, #1]
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r0, r3
	ldrh	r0, [r3, #6]
	ldr	r3, .L707+8
	bl	.L5
	lsls	r0, r0, #28
	bpl	.L706
.L698:
	movs	r1, #5
	movs	r0, #4
	ldrsb	r1, [r5, r1]
	ldr	r3, .L707+12
	ldrsb	r0, [r5, r0]
	bl	.L5
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L707+16
	lsrs	r0, r0, #16
	bl	.L5
.L696:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L706:
	ldrb	r3, [r5, #1]
	lsls	r3, r3, #1
	adds	r4, r4, r3
	ldrh	r3, [r4, #30]
	adds	r3, r3, #1
	adds	r3, r3, #255
	strh	r3, [r4, #30]
	b	.L698
.L708:
	.align	2
.L707:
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
	ldr	r2, .L720
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	movs	r5, r0
	ldrb	r0, [r3, r2]
	ldr	r3, .L720+4
	bl	.L5
	subs	r4, r0, #0
	beq	.L709
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L709
	movs	r2, #2
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
	ldrb	r3, [r5, #1]
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r0, r3
	ldrh	r0, [r3, #6]
	ldr	r3, .L720+8
	bl	.L5
	lsls	r0, r0, #28
	bpl	.L719
.L711:
	movs	r1, #5
	movs	r0, #4
	ldrsb	r1, [r5, r1]
	ldr	r3, .L720+12
	ldrsb	r0, [r5, r0]
	bl	.L5
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L720+16
	lsrs	r0, r0, #16
	bl	.L5
.L709:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L719:
	ldrb	r3, [r5, #1]
	lsls	r3, r3, #1
	adds	r4, r4, r3
	ldrh	r3, [r4, #30]
	subs	r3, r3, #1
	subs	r3, r3, #255
	strh	r3, [r4, #30]
	b	.L711
.L721:
	.align	2
.L720:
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
	ldr	r3, .L739
	ldr	r4, [r3]
	ldr	r6, .L739+4
	ldrh	r1, [r4, #2]
	cmp	r1, r6
	beq	.L722
	ldr	r3, .L739+8
	adds	r2, r1, #6
	lsls	r3, r3, #16
	lsrs	r5, r3, #16
	cmp	r2, r5
	bgt	.L737
	cmp	r1, #0
	beq	.L727
	movs	r7, #6
	lsls	r2, r2, #16
	lsrs	r3, r2, #16
	adds	r2, r4, r1
	strh	r7, [r2, #2]
	adds	r7, r7, #14
	strh	r3, [r4, #2]
	strb	r0, [r2, #1]
	strb	r7, [r2]
	ldr	r0, .L739+12
	ldr	r0, [r0]
	ldrh	r0, [r0, #16]
	strh	r0, [r2, #4]
	cmp	r3, r6
	beq	.L722
.L729:
	movs	r0, #3
	ands	r0, r3
	subs	r2, r3, r0
	adds	r2, r2, #4
	asrs	r3, r5, #31
	lsrs	r6, r2, #31
	cmp	r5, r2
	adcs	r3, r3, r6
	lsls	r3, r3, #24
	beq	.L722
	cmp	r0, #0
	bne	.L738
.L722:
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L727:
	movs	r2, #6
	strh	r2, [r4, #6]
	adds	r2, r2, #4
	strh	r2, [r4, #2]
	adds	r2, r2, #10
	strb	r2, [r4, #4]
	strb	r0, [r4, #5]
	ldr	r2, .L739+12
	ldr	r2, [r2]
	ldrh	r2, [r2, #16]
	movs	r3, #10
	movs	r1, #4
	strh	r2, [r4, #8]
	b	.L729
.L738:
	adds	r1, r1, #10
	subs	r1, r1, r0
	strh	r1, [r4, #2]
	b	.L722
.L737:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
	b	.L722
.L740:
	.align	2
.L739:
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
	ldr	r2, .L749
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L749+4
	bl	.L5
	cmp	r0, #0
	beq	.L741
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L741
	movs	r2, #66
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
.L741:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L750:
	.align	2
.L749:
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
	ldr	r2, .L759
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrb	r0, [r3, r2]
	ldr	r3, .L759+4
	bl	.L5
	cmp	r0, #0
	beq	.L751
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L751
	movs	r2, #66
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
.L751:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L760:
	.align	2
.L759:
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
	ldr	r3, .L789
	ldr	r7, [r3]
	mov	ip, r1
	ldrh	r1, [r7, #2]
	mov	r8, r0
	adds	r3, r7, #4
	cmp	r1, #0
	beq	.L784
	movs	r4, #3
	ldr	r5, .L789+4
	adds	r6, r7, r1
.L765:
	subs	r2, r3, #0
	beq	.L787
.L770:
	ldrb	r3, [r2]
	ldrsb	r3, [r5, r3]
	cmp	r3, #0
	bne	.L761
	movs	r0, r4
	ldrh	r3, [r2, #2]
	ands	r0, r3
	tst	r4, r3
	beq	.L768
	adds	r3, r3, #4
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L768:
	adds	r2, r2, r3
	movs	r3, #0
	cmp	r2, r6
	bcs	.L765
	cmp	r2, #0
	bne	.L770
.L787:
	ldr	r5, .L789+8
	cmp	r1, r5
	beq	.L761
	ldr	r2, .L789+12
	adds	r3, r1, #6
	lsls	r4, r2, #16
	lsrs	r4, r4, #16
	cmp	r3, r4
	bgt	.L763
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
	beq	.L761
.L772:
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
	beq	.L761
	cmp	r4, #0
	bne	.L788
.L761:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L784:
	ldr	r2, .L789+12
	lsls	r1, r2, #16
	lsrs	r1, r1, #16
	cmp	r1, #5
	ble	.L763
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
	b	.L772
.L788:
	adds	r1, r1, #10
	subs	r1, r1, r4
	strh	r1, [r7, #2]
	b	.L761
.L763:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L761
.L790:
	.align	2
.L789:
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
	ldr	r3, .L799
	ldrb	r0, [r0, #1]
	bl	.L5
	cmp	r0, #0
	beq	.L791
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L791
	ldr	r3, .L799+4
	bl	.L5
.L791:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L800:
	.align	2
.L799:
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
	ldr	r3, .L802
	@ sp needed
	adds	r0, r0, #4
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L803:
	.align	2
.L802:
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
	ldr	r7, .L817
	ldr	r2, [r7]
	movs	r4, r0
	ldrh	r5, [r2, #2]
	movs	r0, r1
	cmp	r4, #0
	beq	.L804
	cmp	r5, #0
	beq	.L804
	ldr	r1, [r4]
	cmp	r1, #0
	beq	.L804
	ldr	r3, .L817+4
	adds	r1, r5, r3
	cmp	r1, #0
	beq	.L804
	movs	r1, r5
	ldr	r6, .L817+8
	adds	r1, r1, #24
	lsls	r6, r6, #16
	lsrs	r6, r6, #16
	cmp	r1, r6
	bgt	.L816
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
	ldr	r3, .L817+12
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
	ldr	r2, .L817+16
	ldrh	r3, [r4, #2]
	cmp	r3, r2
	beq	.L804
	movs	r0, #3
	ands	r0, r3
	subs	r1, r3, r0
	adds	r1, r1, #4
	asrs	r2, r6, #31
	lsrs	r5, r1, #31
	cmp	r6, r1
	adcs	r2, r2, r5
	lsls	r2, r2, #24
	beq	.L804
	cmp	r0, #0
	beq	.L804
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r4, #2]
.L804:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L816:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L804
.L818:
	.align	2
.L817:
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
	ldr	r6, .L869
	ldr	r2, [r6]
	ldrh	r1, [r2, #2]
	cmp	r1, #0
	bne	.L867
.L819:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L867:
	movs	r0, #3
	adds	r4, r2, #4
.L823:
	cmp	r4, #0
	beq	.L819
	ldrb	r3, [r4]
	cmp	r3, #67
	beq	.L868
	movs	r5, r0
	ldrh	r3, [r4, #2]
	ands	r5, r3
	tst	r0, r3
	beq	.L822
	adds	r3, r3, #4
	subs	r3, r3, r5
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L822:
	adds	r4, r4, r3
	adds	r3, r2, r1
	cmp	r4, r3
	bcc	.L823
	b	.L819
.L868:
	movs	r5, #3
	ldr	r7, .L869+4
.L832:
	ldrb	r0, [r4, #1]
	bl	.L7
	cmp	r0, #0
	beq	.L826
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L826
	movs	r3, #68
	movs	r2, #63
	strb	r3, [r4]
	ldrb	r3, [r0, #17]
	ldrb	r1, [r0, #16]
	ands	r3, r2
	lsls	r3, r3, #6
	ands	r2, r1
	orrs	r3, r2
	ldr	r1, .L869+8
	ldr	r2, [r4, #8]
	ands	r2, r1
	orrs	r3, r2
	str	r3, [r4, #8]
	movs	r3, #0
	str	r3, [r4, #12]
.L826:
	movs	r1, r5
	ldrh	r3, [r4, #2]
	ldr	r2, [r6]
	ands	r1, r3
	tst	r5, r3
	beq	.L827
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L827:
	adds	r4, r4, r3
	ldrh	r3, [r2, #2]
	adds	r2, r2, r3
	cmp	r4, r2
	sbcs	r1, r1, r1
	ands	r4, r1
	cmp	r3, #0
	beq	.L819
.L831:
	cmp	r4, #0
	beq	.L819
	ldrb	r3, [r4]
	cmp	r3, #67
	beq	.L832
	movs	r1, r5
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r5, r3
	beq	.L830
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L830:
	adds	r4, r4, r3
	cmp	r2, r4
	bhi	.L831
	b	.L819
.L870:
	.align	2
.L869:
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
	ldr	r5, .L879
	ldrsb	r3, [r0, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r6, [r3, r2]
	movs	r4, r0
	lsls	r0, r6, #24
	ldr	r3, .L879+4
	asrs	r0, r0, #24
	bl	.L5
	cmp	r0, #0
	beq	.L871
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L871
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
	ldr	r3, .L879+8
	bl	.L5
.L871:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L880:
	.align	2
.L879:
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
	ldr	r5, .L889
	ldrsb	r3, [r0, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r6, [r3, r2]
	movs	r4, r0
	lsls	r0, r6, #24
	ldr	r3, .L889+4
	asrs	r0, r0, #24
	bl	.L5
	cmp	r0, #0
	beq	.L881
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L881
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
	ldr	r3, .L889+8
	bl	.L5
.L881:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L890:
	.align	2
.L889:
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
	bne	.L904
	cmp	r1, r3
	bne	.L904
.L891:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L904:
	ldr	r4, .L923
	ldr	r7, [r4]
	ldrh	r6, [r7, #2]
	cmp	r6, #0
	beq	.L894
	movs	r3, #3
	mov	ip, r3
	adds	r5, r7, #4
.L897:
	cmp	r5, #0
	beq	.L898
	ldrb	r4, [r5]
	cmp	r4, #76
	beq	.L891
	mov	r3, ip
	ldrh	r4, [r5, #2]
	ands	r3, r4
	mov	r8, r3
	mov	r3, ip
	tst	r3, r4
	beq	.L896
	mov	r3, r8
	adds	r4, r4, #4
	subs	r4, r4, r3
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
.L896:
	adds	r5, r5, r4
	adds	r4, r7, r6
	cmp	r5, r4
	bcc	.L897
.L898:
	ldr	r5, .L923+4
	cmp	r6, r5
	beq	.L891
	ldr	r4, .L923+8
	lsls	r4, r4, #16
	lsrs	r3, r4, #16
	movs	r4, r6
	adds	r4, r4, #8
	mov	r8, r3
	cmp	r3, r4
	blt	.L900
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
	beq	.L891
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
	beq	.L891
	cmp	r3, #0
	beq	.L891
	adds	r6, r6, #12
	subs	r6, r6, r3
	strh	r6, [r7, #2]
	b	.L891
.L894:
	ldr	r4, .L923+8
	ldr	r5, .L923+12
	tst	r4, r5
	beq	.L900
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
	b	.L891
.L900:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r7, #2]
	b	.L891
.L924:
	.align	2
.L923:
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
	ldr	r1, .L985
	ldr	r1, [r1]
	ldrh	r5, [r1, #2]
	movs	r6, r0
	mov	r10, r1
	cmp	r5, #0
	beq	.L925
	cmp	r0, r2
	bne	.L948
	cmp	r7, r3
	bne	.L948
.L925:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L948:
	mov	r3, r10
	adds	r3, r3, #4
	mov	ip, r3
	movs	r2, #3
.L930:
	mov	r3, ip
	cmp	r3, #0
	beq	.L925
	ldrb	r3, [r3]
	cmp	r3, #76
	beq	.L983
	mov	r3, ip
	movs	r1, r2
	ldrh	r3, [r3, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L929
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L929:
	add	ip, ip, r3
	mov	r3, r10
	adds	r3, r3, r5
	cmp	ip, r3
	bcc	.L930
	b	.L925
.L983:
	mov	r2, r10
	adds	r2, r2, r5
	mov	r3, ip
	movs	r4, #2
	movs	r1, #3
	mov	r8, r2
.L934:
	cmp	r3, #0
	beq	.L935
	ldrb	r2, [r3]
	bics	r2, r4
	cmp	r2, #69
	beq	.L984
	movs	r0, r1
	ldrh	r2, [r3, #2]
	ands	r0, r2
	tst	r1, r2
	beq	.L933
	adds	r2, r2, #4
	subs	r2, r2, r0
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L933:
	adds	r3, r3, r2
	cmp	r3, r8
	bcc	.L934
.L935:
	mov	r1, ip
	mov	r0, r10
	bl	REW_deleteRewindEntry
	b	.L925
.L984:
	movs	r4, #3
	movs	r1, #2
	add	r5, r5, r10
.L943:
	movs	r0, r4
	ldrh	r2, [r3, #2]
	strb	r6, [r3, #4]
	strb	r7, [r3, #5]
	ands	r0, r2
	tst	r4, r2
	beq	.L937
	adds	r2, r2, #4
	subs	r2, r2, r0
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L937:
	adds	r3, r3, r2
	cmp	r3, r5
	sbcs	r2, r2, r2
	ands	r3, r2
.L942:
	cmp	r3, #0
	beq	.L935
	ldrb	r2, [r3]
	bics	r2, r1
	cmp	r2, #69
	beq	.L943
	movs	r0, r4
	ldrh	r2, [r3, #2]
	ands	r0, r2
	tst	r4, r2
	beq	.L940
	adds	r2, r2, #4
	subs	r2, r2, r0
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L940:
	adds	r3, r3, r2
	cmp	r5, r3
	bhi	.L942
	mov	r1, ip
	mov	r0, r10
	bl	REW_deleteRewindEntry
	b	.L925
.L986:
	.align	2
.L985:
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
.L988:
	lsls	r3, r6, #1
	ldrh	r7, [r0, r3]
	movs	r2, r5
	movs	r3, #0
.L998:
	ldrh	r4, [r2]
	cmp	r4, r7
	beq	.L1003
	adds	r3, r3, #1
	adds	r2, r2, #2
	cmp	r3, #5
	bne	.L998
	movs	r0, #0
.L999:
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
.L1003:
	movs	r7, #0
	cmp	r3, #0
	beq	.L990
	movs	r2, #1
	str	r1, [sp, #4]
	movs	r4, #0
	mov	r1, ip
	mov	r10, r2
	mov	ip, r0
.L992:
	movs	r2, r1
	mov	r0, r10
	asrs	r2, r2, r4
	ands	r2, r0
	rsbs	r0, r2, #0
	adcs	r2, r2, r0
	adds	r4, r4, #1
	adds	r7, r7, r2
	cmp	r3, r4
	bne	.L992
	mov	r0, ip
	mov	ip, r1
	ldr	r1, [sp, #4]
.L990:
	movs	r4, #1
	lsls	r2, r3, #1
	rsbs	r4, r4, #0
	strh	r4, [r2, r5]
	cmp	r6, #0
	beq	.L1004
	cmp	r6, #1
	beq	.L1005
	cmp	r6, #2
	beq	.L1006
	cmp	r6, #3
	beq	.L1007
	mov	r3, r9
	lsls	r0, r3, #3
	mov	r3, r8
	mov	r2, fp
	lsls	r3, r3, #5
	orrs	r0, r1
	lsls	r2, r2, #7
	orrs	r0, r3
	orrs	r0, r2
	b	.L999
.L1004:
	movs	r1, #7
	adds	r6, r6, #1
	ands	r1, r7
.L994:
	movs	r2, #1
	lsls	r2, r2, r3
	movs	r3, r2
	mov	r2, ip
	orrs	r2, r3
	lsls	r3, r2, #24
	lsrs	r3, r3, #24
	mov	ip, r3
	b	.L988
.L1007:
	movs	r2, #1
	ands	r2, r7
	mov	fp, r2
	adds	r6, r6, #1
	b	.L994
.L1006:
	movs	r2, #3
	ands	r2, r7
	mov	r8, r2
	adds	r6, r6, #1
	b	.L994
.L1005:
	movs	r2, #3
	ands	r2, r7
	mov	r9, r2
	adds	r6, r6, #1
	b	.L994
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
.L1014:
	movs	r2, #1
	movs	r3, #0
	ldr	r1, [r4]
	b	.L1011
.L1016:
	subs	r1, r1, #1
.L1009:
	lsls	r2, r2, #1
	adds	r3, r3, #1
.L1011:
	tst	r0, r2
	bne	.L1009
	cmp	r1, #0
	bne	.L1016
	orrs	r0, r2
	mov	r2, ip
	lsls	r0, r0, #24
	lsrs	r0, r0, #24
	lsls	r3, r3, #1
	cmp	r2, #1
	beq	.L1017
	ldrh	r2, [r6, r5]
	strh	r2, [r7, r3]
.L1013:
	adds	r5, r5, #2
	adds	r4, r4, #4
	cmp	r5, #10
	bne	.L1014
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1017:
	ldrh	r3, [r6, r3]
	strh	r3, [r7, r5]
	b	.L1013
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	sub	sp, sp, #8
	add	sp, sp, #8
	@ sp needed
	bx	lr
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	add	sp, sp, #8
	@ sp needed
	bx	lr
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
	bhi	.L1020
	movs	r2, #96
	ands	r2, r0
	cmp	r2, #96
	beq	.L1020
	movs	r3, #5
	ldr	r2, .L1032
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r4, r2]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1032+4
	bl	.L5
	subs	r5, r0, #0
	beq	.L1020
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1020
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
.L1020:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1033:
	.align	2
.L1032:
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
	ldr	r2, .L1042
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1042+4
	bl	.L5
	subs	r4, r0, #0
	beq	.L1034
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1034
	ldr	r3, .L1042+8
	bl	.L5
	movs	r3, #0
	lsls	r0, r0, #1
	adds	r4, r4, r0
	strh	r3, [r4, #28]
.L1034:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1043:
	.align	2
.L1042:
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
	ldr	r3, .L1045
	@ sp needed
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L1046:
	.align	2
.L1045:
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
	ldr	r2, .L1054
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	movs	r5, r0
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1054+4
	bl	.L5
	subs	r4, r0, #0
	beq	.L1047
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1047
	ldr	r3, .L1054+8
	bl	.L5
	cmp	r0, #4
	bgt	.L1047
	adds	r0, r0, #12
	ldrh	r3, [r5, #6]
	lsls	r0, r0, #1
	adds	r4, r4, r0
	strh	r3, [r4, #6]
.L1047:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1055:
	.align	2
.L1054:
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
	ldr	r3, .L1059
	@ sp needed
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L1060:
	.align	2
.L1059:
	.word	AddItemToConvoy
	.size	REW_redoItemObtainedSupply, .-REW_redoItemObtainedSupply
	.align	1
	.p2align 2,,3
	.global	REW_undoTrade
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoTrade, %function
REW_undoTrade:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	@ sp needed
	bx	lr
	.size	REW_undoTrade, .-REW_undoTrade
	.align	1
	.p2align 2,,3
	.global	REW_redoTrade
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoTrade, %function
REW_redoTrade:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	@ sp needed
	bx	lr
	.size	REW_redoTrade, .-REW_redoTrade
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
	ldr	r4, .L1138
	movs	r7, r1
	movs	r6, r2
	movs	r1, #0
	movs	r2, #10
	add	r0, sp, #16
	bl	.L239
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #28
	bl	.L239
	movs	r2, #16
	movs	r1, #0
	add	r0, sp, #40
	bl	.L239
	cmp	r5, #0
	beq	.L1063
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L1063
	cmp	r6, #1
	bne	.L1094
	cmp	r7, #0
	ble	.L1063
.L1094:
	cmp	r6, #0
	bne	.L1095
	movs	r3, #1
	cmp	r7, #3
	ble	.L1132
	lsls	r3, r3, #24
	beq	.L1095
.L1063:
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
.L1095:
	movs	r0, #11
	ldr	r3, .L1138+4
	ldrsb	r0, [r5, r0]
	bl	.L5
	cmp	r5, r0
	bne	.L1063
	ldr	r3, .L1138+8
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
	ldr	r3, .L1138+12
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
	bne	.LCB6492
	b	.L1133	@long jump
.LCB6492:
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L1071
.L1134:
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1071:
	adds	r3, r4, r3
	cmp	r0, r3
	bls	.L1130
	cmp	r3, #0
	beq	.L1130
	movs	r4, r3
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L1071
	b	.L1134
.L1132:
	movs	r3, #0
	lsls	r3, r3, #24
	bne	.L1063
	b	.L1095
.L1130:
	movs	r3, r6
	movs	r1, r4
	mov	r6, r9
	mov	r4, r8
	mov	r9, r3
	mov	r8, r5
	mov	r5, fp
	b	.L1087
.L1074:
	cmp	r3, #69
	bne	.L1076
	movs	r3, #4
	ldrsb	r3, [r1, r3]
	cmp	r3, r4
	beq	.L1135
.L1075:
	movs	r0, r5
	bl	REW_prevEntry
	subs	r1, r0, #0
	beq	.L1076
.L1087:
	ldrb	r3, [r1]
	cmp	r3, #76
	bne	.L1074
	movs	r3, #6
	ldrsb	r3, [r1, r3]
	cmp	r3, r4
	bne	.L1075
	movs	r3, #7
	ldrsb	r3, [r1, r3]
	cmp	r3, r6
	bne	.L1075
	ldrb	r4, [r1, #4]
	ldrb	r6, [r1, #5]
	b	.L1075
.L1135:
	movs	r3, #5
	ldrsb	r3, [r1, r3]
	cmp	r3, r6
	bne	.L1075
	movs	r3, r7
	mov	r5, r8
	mov	r6, r9
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r5, r3
	movs	r4, r1
	ldrh	r3, [r3, #6]
	cmp	r6, #1
	bne	.LCB6587
	b	.L1136	@long jump
.LCB6587:
	ldr	r0, [sp, #12]
	subs	r0, r0, #1
	lsls	r2, r0, #1
	add	r1, sp, #16
	strh	r3, [r1, r2]
	cmp	r0, #0
	bgt	.LCB6594
	b	.L1131	@long jump
.LCB6594:
	adds	r5, r5, #30
	movs	r2, r5
	movs	r3, #0
	add	r1, sp, #16
.L1086:
	cmp	r7, r3
	bge	.LCB6602
	b	.L1084	@long jump
.LCB6602:
	ldrh	r6, [r2, #2]
.L1085:
	adds	r3, r3, #1
	strh	r6, [r1]
	adds	r2, r2, #2
	adds	r1, r1, #2
	cmp	r0, r3
	bgt	.L1086
.L1083:
	movs	r3, #1
	movs	r0, r5
	ldrb	r2, [r4, #1]
	add	r1, sp, #28
	bl	REW_reorderInventory
	add	r1, sp, #16
	add	r0, sp, #28
	bl	REW_createReorderPositions
	strb	r0, [r4, #1]
	b	.L1063
.L1076:
	ldr	r3, .L1138+16
	mov	fp, r5
	mov	r6, r9
	cmp	r10, r3
	bne	.LCB6631
	b	.L1063	@long jump
.LCB6631:
	mov	r3, r10
	ldr	r2, .L1138+20
	adds	r3, r3, #6
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r3, r2
	bgt	.L1069
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1070:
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
	beq	.L1137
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
.L1091:
	ldr	r0, .L1138+16
	cmp	r3, r0
	bne	.LCB6685
	b	.L1063	@long jump
.LCB6685:
	movs	r4, #3
	ands	r4, r3
	subs	r3, r3, r4
	adds	r3, r3, #4
	lsrs	r5, r3, #31
	asrs	r0, r2, #31
	cmp	r2, r3
	adcs	r0, r0, r5
	lsls	r3, r0, #24
	bne	.LCB6699
	b	.L1063	@long jump
.LCB6699:
	cmp	r4, #0
	bne	.LCB6704
	b	.L1063	@long jump
.LCB6704:
	mov	r1, r10
	mov	r3, fp
	adds	r1, r1, #10
	subs	r1, r1, r4
	strh	r1, [r3, #2]
	b	.L1063
.L1137:
	strb	r6, [r4, #1]
	cmp	r7, #1
	ble	.L1091
	movs	r0, #1
	movs	r5, #8
	orrs	r0, r5
	strb	r0, [r4, #1]
	cmp	r7, #2
	beq	.L1091
	movs	r5, #96
	lsls	r0, r0, #24
	lsrs	r0, r0, #24
	bics	r0, r5
	movs	r5, #32
	orrs	r0, r5
	strb	r0, [r4, #1]
	cmp	r7, #3
	beq	.L1091
	lsls	r5, r0, #24
	movs	r0, #128
	lsrs	r5, r5, #24
	rsbs	r0, r0, #0
	orrs	r0, r5
	strb	r0, [r4, #1]
	b	.L1091
.L1133:
	ldr	r2, .L1138+20
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r2, #5
	ble	.L1069
	movs	r1, #4
	adds	r3, r3, #10
	mov	r10, r1
	str	r1, [sp]
	b	.L1070
.L1084:
	ldrh	r6, [r2]
	b	.L1085
.L1069:
	movs	r3, #1
	mov	r2, fp
	rsbs	r3, r3, #0
	strh	r3, [r2, #2]
	b	.L1063
.L1136:
	mov	r2, sp
	strh	r3, [r2, #16]
	ldr	r3, [sp, #12]
	cmp	r3, #1
	ble	.L1131
	adds	r5, r5, #30
	movs	r1, r5
	movs	r3, #1
	ldr	r6, [sp, #12]
	add	r2, sp, #16
.L1082:
	cmp	r7, r3
	blt	.L1080
	ldrh	r0, [r1]
.L1081:
	adds	r3, r3, #1
	strh	r0, [r2, #2]
	adds	r1, r1, #2
	adds	r2, r2, #2
	cmp	r6, r3
	bne	.L1082
	b	.L1083
.L1080:
	ldrh	r0, [r1, #2]
	b	.L1081
.L1131:
	adds	r5, r5, #30
	b	.L1083
.L1139:
	.align	2
.L1138:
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
	ldr	r3, .L1160
	movs	r5, r1
	movs	r4, r2
	bl	.L5
	cmp	r0, #0
	beq	.L1158
.L1140:
	add	sp, sp, #8
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1158:
	ldr	r3, .L1160+4
	bl	.L5
	rsbs	r1, r4, #0
	adcs	r4, r4, r1
	rsbs	r3, r6, #0
	adcs	r3, r3, r6
	orrs	r3, r4
	bne	.L1140
	cmp	r0, #0
	bne	.L1140
	ldr	r3, [r6]
	cmp	r3, #0
	beq	.L1140
	movs	r3, #19
	ldrsb	r3, [r6, r3]
	cmp	r3, #0
	beq	.L1140
	ldr	r3, .L1160+8
	ldr	r0, [r3]
	ldr	r3, .L1160+12
	ldrh	r4, [r0, #2]
	mov	r8, r3
	cmp	r4, r3
	beq	.L1140
	ldr	r2, .L1160+16
	lsls	r2, r2, #16
	lsrs	r3, r2, #16
	movs	r2, r4
	adds	r2, r2, #8
	cmp	r2, r3
	bgt	.L1159
	cmp	r4, #0
	beq	.L1145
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
	beq	.L1140
	movs	r5, #3
	ands	r5, r2
	subs	r2, r2, r5
	adds	r2, r2, #4
	asrs	r1, r3, #31
	lsrs	r6, r2, #31
	cmp	r3, r2
	adcs	r1, r1, r6
	lsls	r3, r1, #24
	beq	.L1140
	cmp	r5, #0
	beq	.L1140
	adds	r4, r4, #12
	subs	r3, r4, r5
	strh	r3, [r0, #2]
	b	.L1140
.L1145:
	movs	r2, #8
	strh	r2, [r0, #6]
	adds	r2, r2, #4
	strh	r2, [r0, #2]
	adds	r2, r2, #58
	strb	r2, [r0, #4]
	ldrh	r2, [r6, #16]
	strh	r5, [r0, #10]
	strh	r2, [r0, #8]
	b	.L1140
.L1159:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L1140
.L1161:
	.align	2
.L1160:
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
	ldr	r3, .L1179
	movs	r4, r1
	bl	.L5
	cmp	r0, #0
	beq	.L1177
.L1162:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1177:
	ldr	r3, .L1179+4
	bl	.L5
	cmp	r0, #0
	bne	.L1162
	cmp	r5, #0
	beq	.L1162
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L1162
	movs	r0, r5
	ldr	r3, .L1179+8
	bl	.L5
	cmp	r0, #0
	ble	.L1162
	ldr	r3, .L1179+12
	ldr	r6, [r3]
	ldr	r3, .L1179+16
	ldrh	r7, [r6, #2]
	mov	r8, r3
	cmp	r7, r3
	beq	.L1162
	ldr	r2, .L1179+20
	lsls	r2, r2, #16
	lsrs	r3, r2, #16
	movs	r2, r7
	adds	r2, r2, #8
	cmp	r2, r3
	bgt	.L1178
	cmp	r7, #0
	beq	.L1167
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
	beq	.L1162
	movs	r0, #3
	ands	r0, r2
	subs	r2, r2, r0
	adds	r2, r2, #4
	asrs	r1, r3, #31
	lsrs	r4, r2, #31
	cmp	r3, r2
	adcs	r1, r1, r4
	lsls	r3, r1, #24
	beq	.L1162
	cmp	r0, #0
	beq	.L1162
	adds	r7, r7, #12
	subs	r3, r7, r0
	strh	r3, [r6, #2]
	b	.L1162
.L1167:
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
	b	.L1162
.L1178:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r6, #2]
	b	.L1162
.L1180:
	.align	2
.L1179:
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
	blt	.L1181
	movs	r0, #0
	ldr	r3, .L1196
	bl	.L5
	cmp	r0, #0
	beq	.L1194
.L1181:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1194:
	ldr	r3, .L1196+4
	bl	.L5
	cmp	r0, #0
	bne	.L1181
	ldr	r0, .L1196+8
	ldr	r3, .L1196+12
	bl	.L5
	cmp	r0, #0
	bne	.L1181
	ldr	r3, .L1196+16
	ldr	r0, [r3]
	ldr	r2, .L1196+20
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	beq	.L1181
	ldr	r2, .L1196+24
	adds	r1, r3, #6
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r1, r2
	bgt	.L1195
	cmp	r3, #0
	beq	.L1187
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L1186:
	movs	r5, #6
	adds	r3, r0, r3
	strh	r5, [r3, #2]
	strh	r1, [r0, #2]
	movs	r1, #72
	strh	r4, [r3, #4]
	strb	r1, [r3]
	ldr	r1, .L1196+20
	ldrh	r3, [r0, #2]
	cmp	r3, r1
	beq	.L1181
	movs	r4, #3
	ands	r4, r3
	subs	r5, r3, r4
	adds	r5, r5, #4
	asrs	r1, r2, #31
	lsrs	r6, r5, #31
	cmp	r2, r5
	adcs	r1, r1, r6
	lsls	r2, r1, #24
	beq	.L1181
	cmp	r4, #0
	beq	.L1181
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r0, #2]
	b	.L1181
.L1187:
	movs	r1, #10
	movs	r3, #4
	b	.L1186
.L1195:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L1181
.L1197:
	.align	2
.L1196:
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
	blt	.L1198
	movs	r0, #0
	ldr	r3, .L1213
	bl	.L5
	cmp	r0, #0
	beq	.L1211
.L1198:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1211:
	ldr	r3, .L1213+4
	bl	.L5
	cmp	r0, #0
	bne	.L1198
	ldr	r0, .L1213+8
	ldr	r3, .L1213+12
	bl	.L5
	cmp	r0, #0
	bne	.L1198
	ldr	r3, .L1213+16
	ldr	r0, [r3]
	ldr	r2, .L1213+20
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	beq	.L1198
	ldr	r2, .L1213+24
	adds	r1, r3, #6
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r1, r2
	bgt	.L1212
	cmp	r3, #0
	beq	.L1204
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L1203:
	movs	r5, #6
	adds	r3, r0, r3
	strh	r5, [r3, #2]
	strh	r1, [r0, #2]
	movs	r1, #73
	strh	r4, [r3, #4]
	strb	r1, [r3]
	ldr	r1, .L1213+20
	ldrh	r3, [r0, #2]
	cmp	r3, r1
	beq	.L1198
	movs	r4, #3
	ands	r4, r3
	subs	r5, r3, r4
	adds	r5, r5, #4
	asrs	r1, r2, #31
	lsrs	r6, r5, #31
	cmp	r2, r5
	adcs	r1, r1, r6
	lsls	r2, r1, #24
	beq	.L1198
	cmp	r4, #0
	beq	.L1198
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r0, #2]
	b	.L1198
.L1204:
	movs	r1, #10
	movs	r3, #4
	b	.L1203
.L1212:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r0, #2]
	b	.L1198
.L1214:
	.align	2
.L1213:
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
.L1216:
	ldrh	r2, [r0, r3]
	strh	r2, [r1, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1216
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
	ldr	r3, .L1253
	movs	r4, r1
	bl	.L5
	cmp	r0, #0
	beq	.L1248
.L1218:
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1248:
	ldr	r3, .L1253+4
	bl	.L5
	cmp	r0, #0
	bne	.L1218
	movs	r1, r5
	movs	r3, #0
	adds	r1, r1, #30
.L1223:
	ldrh	r0, [r1, r3]
	ldrh	r2, [r4, r3]
	cmp	r0, r2
	bne	.L1222
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1223
	b	.L1218
.L1222:
	ldr	r3, .L1253+8
	ldr	r6, [r3]
	ldrh	r3, [r6, #2]
	mov	r9, r3
	cmp	r3, #0
	beq	.L1249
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
	beq	.L1224
.L1250:
	mov	r0, r8
	adds	r3, r3, #4
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1224:
	adds	r3, r7, r3
	cmp	r3, r2
	bcs	.L1225
.L1251:
	cmp	r3, #0
	beq	.L1225
	movs	r7, r3
	mov	r0, ip
	ldrh	r3, [r7, #2]
	ands	r0, r3
	mov	r8, r0
	mov	r0, ip
	tst	r0, r3
	bne	.L1250
	adds	r3, r7, r3
	cmp	r3, r2
	bcc	.L1251
.L1225:
	ldrb	r3, [r7]
	cmp	r3, #74
	beq	.L1252
	ldr	r3, .L1253+12
	cmp	r9, r3
	beq	.L1218
	mov	r0, r9
	ldr	r3, .L1253+16
	adds	r0, r0, #26
	mov	ip, r3
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r3, r0
	blt	.L1228
	lsls	r5, r0, #16
	lsrs	r5, r5, #16
	b	.L1229
.L1249:
	ldr	r3, .L1253+16
	mov	ip, r3
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r3, #25
	ble	.L1228
	movs	r3, #4
	movs	r5, #30
	mov	r9, r3
	adds	r2, r6, #4
.L1229:
	movs	r3, #26
	strh	r3, [r2, #2]
	adds	r3, r3, #48
	strh	r5, [r6, #2]
	strb	r3, [r2]
	ldr	r3, .L1253+20
	ldr	r3, [r3]
	ldrh	r3, [r3, #16]
	adds	r0, r2, #6
	strh	r3, [r2, #4]
	mov	r8, r0
	movs	r3, #0
	adds	r2, r2, #16
.L1231:
	mov	r0, r8
	ldrh	r7, [r4, r3]
	strh	r7, [r0, r3]
	ldrh	r7, [r1, r3]
	strh	r7, [r2, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1231
	ldr	r3, .L1253+12
	cmp	r5, r3
	bne	.LCB7496
	b	.L1218	@long jump
.LCB7496:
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
	bne	.LCB7513
	b	.L1218	@long jump
.LCB7513:
	cmp	r1, #0
	bne	.LCB7518
	b	.L1218	@long jump
.LCB7518:
	mov	r0, r9
	adds	r0, r0, #30
	subs	r0, r0, r1
	strh	r0, [r6, #2]
	b	.L1218
.L1228:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r6, #2]
	b	.L1218
.L1252:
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
	b	.L1218
.L1254:
	.align	2
.L1253:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	gActiveUnit
	.size	REW_conseqSupplyTrackInventoryChanges, .-REW_conseqSupplyTrackInventoryChanges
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
	movs	r3, #0
	push	{r4, lr}
	adds	r0, r0, #30
.L1256:
	ldrh	r4, [r0, r3]
	strh	r4, [r2, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1256
	movs	r3, #0
	adds	r1, r1, #30
	adds	r2, r2, #10
.L1257:
	ldrh	r0, [r1, r3]
	strh	r0, [r2, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1257
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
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
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r9
	mov	r7, r8
	movs	r6, r2
	movs	r3, #30
	push	{r7, lr}
	subs	r6, r6, #30
	subs	r2, r2, #20
.L1262:
	ldrh	r5, [r0, r3]
	ldrh	r4, [r6, r3]
	cmp	r5, r4
	bne	.L1261
	ldrh	r5, [r1, r3]
	ldrh	r4, [r2, r3]
	cmp	r5, r4
	bne	.L1261
	adds	r3, r3, #2
	cmp	r3, #40
	bne	.L1262
.L1260:
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1261:
	ldr	r3, .L1277
	ldr	r5, [r3]
	ldr	r3, .L1277+4
	ldrh	r4, [r5, #2]
	mov	r9, r3
	cmp	r4, r3
	beq	.L1260
	movs	r2, r4
	ldr	r3, .L1277+8
	adds	r2, r2, #12
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	cmp	r2, r3
	bgt	.L1276
	cmp	r4, #0
	beq	.L1265
	lsls	r2, r2, #16
	lsrs	r7, r2, #16
	adds	r2, r5, r4
	mov	ip, r2
	movs	r2, #12
	mov	r6, ip
	strh	r2, [r6, #2]
	adds	r2, r2, #63
	strh	r7, [r5, #2]
	strb	r2, [r6]
	ldrb	r2, [r0, #17]
	lsls	r2, r2, #8
	mov	r8, r2
	mov	r6, r8
	ldrb	r2, [r0, #16]
	ldrb	r0, [r1, #16]
	ldrb	r1, [r1, #17]
	lsls	r0, r0, #16
	orrs	r2, r6
	lsls	r1, r1, #24
	orrs	r2, r0
	orrs	r2, r1
	mov	r1, ip
	str	r2, [r1, #4]
	cmp	r7, r9
	beq	.L1260
	movs	r1, #3
	ands	r1, r7
	subs	r7, r7, r1
	adds	r7, r7, #4
	asrs	r2, r3, #31
	lsrs	r0, r7, #31
	cmp	r3, r7
	adcs	r2, r2, r0
	lsls	r3, r2, #24
	beq	.L1260
	cmp	r1, #0
	beq	.L1260
	adds	r4, r4, #16
	subs	r4, r4, r1
	strh	r4, [r5, #2]
	b	.L1260
.L1265:
	movs	r3, #12
	strh	r3, [r5, #6]
	adds	r3, r3, #4
	strh	r3, [r5, #2]
	adds	r3, r3, #59
	strb	r3, [r5, #4]
	ldrb	r2, [r0, #17]
	ldrb	r3, [r0, #16]
	lsls	r2, r2, #8
	ldrb	r0, [r1, #16]
	orrs	r3, r2
	ldrb	r2, [r1, #17]
	lsls	r0, r0, #16
	lsls	r2, r2, #24
	orrs	r3, r0
	orrs	r3, r2
	str	r3, [r5, #8]
	b	.L1260
.L1276:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r5, #2]
	b	.L1260
.L1278:
	.align	2
.L1277:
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
	ldr	r3, .L1285
	movs	r5, r0
	bl	.L5
	movs	r1, r0
	lsls	r2, r5, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1282
.L1280:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1284
.L1282:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1280
	movs	r0, r5
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	movs	r0, #0
	strh	r3, [r4]
.L1279:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
.L1284:
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L1279
.L1286:
	.align	2
.L1285:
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
	ldr	r3, .L1297
	bl	.L5
	movs	r4, r0
	movs	r3, r0
	movs	r1, #0
	adds	r4, r4, #200
.L1289:
	ldrh	r2, [r3]
	cmp	r2, #0
	beq	.L1288
	lsls	r5, r1, #1
	strh	r2, [r5, r0]
	adds	r1, r1, #1
.L1288:
	adds	r3, r3, #2
	cmp	r3, r4
	bne	.L1289
	cmp	r1, #99
	bgt	.L1287
	movs	r3, #0
	lsls	r1, r1, #1
	adds	r0, r0, r1
.L1291:
	strh	r3, [r0]
	adds	r0, r0, #2
	cmp	r0, r4
	bne	.L1291
.L1287:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1298:
	.align	2
.L1297:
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
	ldr	r3, .L1309
	movs	r0, r4
	bl	.L5
	adds	r0, r0, #1
	beq	.L1299
	ldr	r3, .L1309+4
	bl	.L5
	movs	r5, #128
	movs	r1, r0
	lsls	r5, r5, #24
	orrs	r5, r4
	lsls	r2, r5, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1303
.L1301:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1302
.L1303:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1301
	movs	r0, r5
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
.L1302:
	bl	REW_refactorSupply
.L1299:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1310:
	.align	2
.L1309:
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
	ldr	r5, .L1354
	add	r0, sp, #16
	bl	.L6
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #28
	bl	.L6
	movs	r3, #5
	ldr	r2, .L1354+4
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r7, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r7, r2]
	ldr	r3, [r3, r1]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1354+8
	bl	.L5
	subs	r2, r0, #0
	beq	.L1311
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1311
	movs	r1, #16
	add	r6, sp, #16
	mov	r8, r1
	add	r5, sp, #28
	movs	r4, r5
	movs	r1, r6
	adds	r3, r7, #6
	adds	r2, r2, #30
	add	r8, r8, r7
.L1314:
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
	bne	.L1314
	movs	r2, #10
	mov	ip, r2
	add	r3, sp, #28
	add	r3, r3, ip
	mov	r9, r3
	add	r3, sp, #28
.L1318:
	ldrh	r0, [r3]
	cmp	r0, #0
	bne	.L1349
.L1315:
	adds	r3, r3, #2
	cmp	r3, r9
	bne	.L1318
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
	ldr	r3, .L1354+12
	str	r3, [sp, #4]
.L1323:
	ldrh	r7, [r6]
	cmp	r7, #0
	bne	.L1350
.L1321:
	adds	r6, r6, #2
	cmp	r6, r8
	bne	.L1323
	mov	r3, r10
	cmp	r3, #0
	bne	.L1351
.L1324:
	movs	r3, #0
	movs	r6, #128
	str	r3, [sp, #12]
	ldr	r1, .L1354+16
	ldr	r2, .L1354+20
	ldr	r3, .L1354+24
	add	r0, sp, #12
	bl	.L5
	ldr	r3, .L1354+28
	bl	.L5
	ldr	r4, .L1354+32
	lsls	r6, r6, #24
.L1326:
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L1352
.L1325:
	adds	r5, r5, #2
	cmp	r5, r9
	bne	.L1326
.L1311:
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
.L1350:
	mov	r3, fp
	orrs	r7, r3
	ldr	r3, [sp, #4]
	bl	.L5
	movs	r1, r0
	lsls	r2, r7, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1322
.L1320:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1321
.L1322:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1320
	movs	r0, r7
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
	adds	r3, r3, #1
	mov	r10, r3
	b	.L1321
.L1352:
	orrs	r0, r6
	bl	.L239
	b	.L1325
.L1349:
	add	r1, sp, #16
	ldrh	r4, [r1]
	movs	r2, #0
	cmp	r4, r0
	beq	.L1353
.L1316:
	adds	r2, r2, #1
	adds	r1, r1, #2
	cmp	r2, #5
	beq	.L1315
	ldrh	r4, [r1]
	cmp	r4, r0
	bne	.L1316
.L1353:
	movs	r4, #8
	movs	r1, #0
	add	r0, sp, #8
	lsls	r2, r2, #1
	adds	r0, r0, r4
	strh	r1, [r3]
	strh	r1, [r0, r2]
	b	.L1315
.L1351:
	bl	REW_refactorSupply
	b	.L1324
.L1355:
	.align	2
.L1354:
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
	ldr	r5, .L1399
	add	r0, sp, #8
	bl	.L6
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #20
	bl	.L6
	movs	r3, #5
	ldr	r2, .L1399+4
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r7, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r7, r2]
	ldr	r3, [r3, r1]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1399+8
	bl	.L5
	subs	r2, r0, #0
	beq	.L1356
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1356
	add	r5, sp, #8
	add	r6, sp, #20
	movs	r4, r6
	movs	r1, r5
	adds	r3, r7, #6
	adds	r2, r2, #30
	adds	r7, r7, #16
.L1359:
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
	bne	.L1359
	movs	r2, #10
	mov	ip, r2
	add	r3, sp, #20
	add	r3, r3, ip
	mov	r8, r3
	add	r3, sp, #20
.L1363:
	ldrh	r0, [r3]
	cmp	r0, #0
	bne	.L1394
.L1360:
	adds	r3, r3, #2
	cmp	r3, r8
	bne	.L1363
	movs	r3, #0
	mov	r9, r3
	movs	r3, #128
	lsls	r3, r3, #24
	mov	fp, r3
	ldr	r3, .L1399+12
	mov	r10, r3
.L1368:
	ldrh	r7, [r6]
	cmp	r7, #0
	bne	.L1395
.L1366:
	adds	r6, r6, #2
	cmp	r6, r8
	bne	.L1368
	mov	r3, r9
	cmp	r3, #0
	bne	.L1396
.L1369:
	movs	r3, #0
	movs	r7, #128
	str	r3, [sp, #4]
	ldr	r1, .L1399+16
	ldr	r2, .L1399+20
	ldr	r3, .L1399+24
	add	r0, sp, #4
	bl	.L5
	ldr	r3, .L1399+28
	bl	.L5
	add	r4, sp, #8
	ldr	r6, .L1399+32
	adds	r4, r4, #10
	lsls	r7, r7, #24
.L1371:
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L1397
.L1370:
	adds	r5, r5, #2
	cmp	r4, r5
	bne	.L1371
.L1356:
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
.L1395:
	mov	r3, fp
	orrs	r7, r3
	bl	.L8
	movs	r1, r0
	lsls	r2, r7, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1367
.L1365:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1366
.L1367:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1365
	movs	r0, r7
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
	adds	r3, r3, #1
	mov	r9, r3
	b	.L1366
.L1397:
	orrs	r0, r7
	bl	.L11
	b	.L1370
.L1394:
	add	r1, sp, #8
	ldrh	r4, [r1]
	movs	r2, #0
	cmp	r4, r0
	beq	.L1398
.L1361:
	adds	r2, r2, #1
	adds	r1, r1, #2
	cmp	r2, #5
	beq	.L1360
	ldrh	r4, [r1]
	cmp	r4, r0
	bne	.L1361
.L1398:
	mov	r0, sp
	movs	r4, #8
	movs	r1, #0
	lsls	r2, r2, #1
	adds	r0, r0, r4
	strh	r1, [r3]
	strh	r1, [r0, r2]
	b	.L1360
.L1396:
	bl	REW_refactorSupply
	b	.L1369
.L1400:
	.align	2
.L1399:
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
	ldr	r3, .L1411
	movs	r0, r4
	bl	.L5
	adds	r0, r0, #1
	beq	.L1401
	ldr	r3, .L1411+4
	bl	.L5
	movs	r5, #128
	movs	r1, r0
	lsls	r5, r5, #24
	orrs	r5, r4
	lsls	r2, r5, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1405
.L1403:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1404
.L1405:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1403
	movs	r0, r5
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
.L1404:
	bl	REW_refactorSupply
.L1401:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1412:
	.align	2
.L1411:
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
	ldr	r3, .L1414
	push	{r4, lr}
	ldrh	r4, [r3, #12]
	@ sp needed
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1414+4
	lsls	r0, r0, #16
	ldr	r3, .L1414+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r0, [r0]
	adds	r0, r4, r0
	pop	{r4}
	pop	{r1}
	bx	r1
.L1415:
	.align	2
.L1414:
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
	ldr	r3, .L1417
	push	{r4, r5, r6, lr}
	ldr	r5, [r3]
	@ sp needed
	movs	r3, #0
	strh	r3, [r5]
	strh	r3, [r5, #2]
	ldr	r3, .L1417+4
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1417+8
	lsls	r0, r0, #16
	ldr	r3, .L1417+12
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	ldr	r3, .L1417+16
	adds	r1, r4, r1
	bl	.L5
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1418:
	.align	2
.L1417:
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
	ldr	r3, .L1420
	push	{r4, lr}
	ldrh	r4, [r3, #12]
	@ sp needed
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1420+4
	lsls	r0, r0, #16
	ldr	r3, .L1420+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r0, [r0]
	adds	r0, r4, r0
	pop	{r4}
	pop	{r1}
	bx	r1
.L1421:
	.align	2
.L1420:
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
	ldr	r3, .L1423
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1423+4
	lsls	r0, r0, #16
	ldr	r3, .L1423+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r1, [r0]
	movs	r2, #8
	mov	r0, sp
	ldr	r3, .L1423+12
	adds	r1, r4, r1
	bl	.L5
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1424:
	.align	2
.L1423:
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
	ldr	r3, .L1427
	movs	r4, r0
	ldrb	r0, [r3, #15]
	ldr	r3, .L1427+4
	bl	.L5
	cmp	r0, #0
	ble	.L1426
	movs	r2, #2
	ldr	r3, .L1427+8
	movs	r0, #3
	strb	r2, [r3, #22]
	ldr	r3, .L1427+12
	bl	.L5
.L1426:
	@ sp needed
	movs	r0, r4
	ldr	r3, .L1427+16
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L1428:
	.align	2
.L1427:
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
	ldr	r3, .L1430
	sub	sp, sp, #8
	add	r4, sp, #4
	movs	r2, r1
	ldr	r3, [r3]
	movs	r1, r4
	bl	.L5
	movs	r2, #0
	ldr	r3, .L1430+4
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
.L1431:
	.align	2
.L1430:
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
	ldr	r1, .L1433
	sub	sp, sp, #8
	ldrh	r4, [r1]
	add	r0, sp, #4
	strb	r4, [r0]
	ldrh	r1, [r1, #2]
	strb	r1, [r0, #1]
	movs	r1, r3
	ldr	r3, .L1433+4
	bl	.L5
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1434:
	.align	2
.L1433:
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
	ldr	r3, .L1436
	push	{r4, lr}
	movs	r2, r1
	@ sp needed
	ldr	r1, [r3]
	ldr	r3, .L1436+4
	ldr	r3, [r3]
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L1437:
	.align	2
.L1436:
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
	ldr	r3, .L1440
	ldrb	r3, [r3, #22]
	bics	r3, r2
	cmp	r3, #1
	bne	.L1438
	ldr	r3, .L1440+4
	ldr	r3, [r3]
	movs	r2, r1
	movs	r1, r0
	movs	r0, r3
	ldr	r3, .L1440+8
	bl	.L5
.L1438:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1441:
	.align	2
.L1440:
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
	ldr	r3, .L1443
	push	{r4, lr}
	movs	r2, r1
	@ sp needed
	ldr	r1, [r3]
	ldr	r3, .L1443+4
	ldr	r3, [r3]
	bl	.L5
	pop	{r4}
	pop	{r0}
	bx	r0
.L1444:
	.align	2
.L1443:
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
	ldr	r7, .L1469
	ldr	r3, [r7]
	movs	r6, r0
	ldrh	r4, [r3]
	ldr	r0, .L1469+4
	movs	r2, r1
	cmp	r4, r0
	bne	.LCB8757
	b	.L1466	@long jump
.LCB8757:
	ldrh	r3, [r3, #2]
	cmp	r3, #0
	beq	.L1445
	movs	r5, #8
	ldr	r3, .L1469+8
	ldrb	r3, [r3, #22]
	bics	r3, r5
	cmp	r3, #1
	beq	.L1445
	ldr	r3, .L1469+12
	mov	r8, r3
	ldr	r1, [r3]
	ldr	r3, .L1469+16
	movs	r0, r6
	ldr	r3, [r3]
	bl	.L5
	mov	r3, r8
	ldr	r0, [r3]
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.L1467
.L1448:
	movs	r3, r0
	ldr	r2, [r7]
	ldr	r1, .L1469+20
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
	bcs	.L1450
.L1449:
	ldrh	r2, [r3, #2]
	subs	r4, r4, r2
	adds	r5, r5, r2
	cmp	r10, r3
	beq	.L1468
	adds	r3, r3, r2
	mov	r2, ip
	adds	r2, r4, r2
	cmp	r2, r1
	bls	.L1450
	cmp	r3, #0
	bne	.L1449
	strh	r3, [r3]
	.inst	0xdeff
.L1450:
	movs	r1, #0
	strh	r1, [r3]
	adds	r3, r0, r4
	mov	ip, r3
	mov	r3, r10
	cmp	r3, #0
	beq	.L1454
	mov	r1, r9
	ldrh	r3, [r3, #2]
	strh	r3, [r1]
.L1454:
	mov	r3, ip
	str	r3, [r0, #4]
	ldr	r3, .L1469+24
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
	ldr	r3, .L1469+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1469+32
	lsls	r0, r0, #16
	ldr	r3, .L1469+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	adds	r1, r4, r1
	bl	.L9
.L1445:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1468:
	movs	r3, #0
	strh	r3, [r3]
	.inst	0xdeff
.L1467:
	str	r5, [r0]
	adds	r4, r4, #8
	b	.L1448
.L1466:
	ldr	r3, .L1469+12
	movs	r1, r6
	movs	r2, #8
	ldr	r0, [r3]
	ldr	r6, .L1469+24
	bl	.L11
	movs	r3, #0
	ldr	r5, [r7]
	strh	r3, [r5, #2]
	strh	r3, [r5]
	ldr	r3, .L1469+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1469+32
	lsls	r0, r0, #16
	ldr	r3, .L1469+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L5
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	adds	r1, r4, r1
	bl	.L11
	b	.L1445
.L1470:
	.align	2
.L1469:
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
	ldr	r3, .L1474
	push	{r4, r5, lr}
	ldr	r5, [r3]
	ldr	r3, .L1474+4
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1474+8
	lsls	r0, r0, #16
	sub	sp, sp, #12
	ldr	r3, .L1474+12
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
.L1475:
	.align	2
.L1474:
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
	ldr	r3, .L1477
	@ sp needed
	bl	.L5
	ldr	r3, .L1477+4
	movs	r1, #3
	ldr	r0, .L1477+8
	bl	.L5
	movs	r3, #0
	str	r3, [r0, #80]
	str	r3, [r0, #84]
	movs	r0, #23
	pop	{r4}
	pop	{r1}
	bx	r1
.L1478:
	.align	2
.L1477:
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
	bne	.L1480
	ldrb	r0, [r1, #1]
	cmp	r0, #255
	beq	.L1485
	movs	r3, #63
	movs	r2, r0
	bics	r2, r3
	cmp	r2, #192
	beq	.L1486
.L1484:
	ldr	r3, .L1487
	bl	.L5
	movs	r4, r0
.L1482:
	ldr	r3, [r4, #4]
	ldrb	r7, [r3, #4]
	ldr	r3, [r4]
	ldrh	r0, [r3]
	ldr	r3, .L1487+4
	bl	.L5
	ldr	r3, .L1487+8
	movs	r1, r0
	movs	r0, r6
	bl	.L5
	movs	r0, r4
	ldr	r3, .L1487+12
	bl	.L5
	movs	r3, #1
	movs	r2, r7
	str	r0, [sp]
	movs	r1, #0
	ldr	r4, .L1487+16
	rsbs	r3, r3, #0
	movs	r0, #0
	bl	.L239
	movs	r3, #128
	movs	r2, #70
	lsls	r3, r3, #3
	str	r0, [r5, #80]
	ldr	r1, [r0, #48]
	strh	r3, [r0, r2]
	ldr	r4, .L1487+20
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
	ldr	r3, .L1487+24
	bl	.L5
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1480:
	ldr	r2, .L1487+28
	ldrb	r3, [r1, #5]
	ldr	r0, [r2]
	lsls	r3, r3, #2
	ldrb	r2, [r1, #4]
	ldr	r3, [r3, r0]
	ldrb	r0, [r3, r2]
	b	.L1484
.L1485:
	movs	r3, #0
	movs	r2, #0
	adds	r1, r1, #4
	add	r0, sp, #8
	bl	REW_loadUnit
	add	r4, sp, #8
	b	.L1482
.L1486:
	ldr	r3, .L1487
	bics	r0, r2
	bl	.L5
	movs	r4, r0
	b	.L1482
.L1488:
	.align	2
.L1487:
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
	ldr	r6, .L1501
	ldrb	r0, [r1, #1]
	sub	sp, sp, #80
	mov	r8, r2
	bl	.L11
	ldrb	r3, [r4]
	movs	r5, r0
	cmp	r3, #2
	beq	.L1496
	cmp	r3, #65
	beq	.L1497
.L1489:
	add	sp, sp, #80
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1497:
	ldrb	r3, [r4, #1]
	lsls	r3, r3, #31
	bmi	.L1498
	movs	r0, #27
	ldr	r3, .L1501+4
	bl	.L5
	movs	r1, r0
.L1495:
	mov	r0, r8
	ldr	r3, .L1501+8
	bl	.L5
	b	.L1489
.L1496:
	ldrb	r0, [r4, #1]
	cmp	r0, #255
	beq	.L1499
	movs	r3, #63
	movs	r2, r0
	bics	r2, r3
	cmp	r2, #192
	beq	.L1500
.L1492:
	ldr	r3, [r5, #4]
	ldrb	r6, [r3, #4]
	ldr	r3, [r5]
	ldrh	r0, [r3]
	ldr	r3, .L1501+12
	bl	.L5
	ldr	r3, .L1501+8
	movs	r1, r0
	mov	r0, r8
	bl	.L5
	mov	r0, r8
	ldr	r3, .L1501+16
	bl	.L5
	ldr	r3, .L1501+20
	movs	r4, r0
	movs	r0, r5
	bl	.L5
	movs	r3, #1
	movs	r2, r6
	str	r0, [sp]
	movs	r1, #0
	ldr	r5, .L1501+24
	rsbs	r3, r3, #0
	movs	r0, #0
	bl	.L6
	movs	r3, #128
	movs	r2, #70
	lsls	r3, r3, #3
	str	r0, [r7, #84]
	ldr	r1, [r0, #48]
	strh	r3, [r0, r2]
	ldr	r5, .L1501+28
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
	ldr	r3, .L1501+32
	bl	.L5
	b	.L1489
.L1498:
	movs	r0, #51
	ldr	r3, .L1501+4
	bl	.L5
	movs	r1, r0
	b	.L1495
.L1499:
	movs	r3, #0
	movs	r2, #0
	adds	r1, r4, #4
	add	r0, sp, #8
	bl	REW_loadUnit
	add	r5, sp, #8
	b	.L1492
.L1500:
	bics	r0, r2
	bl	.L11
	movs	r5, r0
	b	.L1492
.L1502:
	.align	2
.L1501:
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
	ldr	r4, .L1514
	ldrh	r3, [r1, #2]
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	ands	r6, r3
	tst	r2, r3
	beq	.L1504
	adds	r3, r3, #4
	subs	r3, r3, r6
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1504:
	ldrh	r2, [r0, #2]
	adds	r3, r1, r3
	adds	r0, r0, r2
	cmp	r3, r0
	bcs	.L1505
	ldrb	r2, [r3]
	cmp	r2, #65
	beq	.L1513
.L1508:
	@ sp needed
	movs	r0, r4
	ldr	r3, .L1514+4
	bl	.L5
	ldr	r3, .L1514+8
	movs	r1, r0
	movs	r0, r5
	bl	.L5
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1513:
	ldrb	r2, [r3, #6]
	ldrb	r1, [r3, #5]
	ldrb	r0, [r3, #4]
	ldr	r3, .L1514+12
	bl	.L5
	cmp	r0, #0
	bne	.L1508
	ldr	r4, .L1514+16
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	b	.L1508
.L1505:
	movs	r3, #0
	ldrb	r3, [r3]
	.inst	0xdeff
.L1515:
	.align	2
.L1514:
	.word	REW_txtCombat
	.word	GetStringFromIndex
	.word	Text_DrawString
	.word	GetTypedTrapAt
	.word	REW_txtObstacleDestroyed
	.size	REW_displayCombatVerb, .-REW_displayCombatVerb
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC332:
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
	ldr	r0, .L1553
	lsls	r3, r3, #3
	movs	r2, r0
	mov	ip, r3
	movs	r1, #0
	adds	r2, r2, #48
	add	r0, r0, ip
.L1517:
	movs	r3, r2
	subs	r3, r3, #48
.L1518:
	strh	r1, [r3]
	adds	r3, r3, #2
	cmp	r3, r2
	bne	.L1518
	adds	r3, r3, #64
	movs	r2, r3
	cmp	r3, r0
	bne	.L1517
	movs	r3, #41
	movs	r6, r4
	ldrb	r3, [r4, r3]
	adds	r6, r6, #48
	lsls	r2, r3, #27
	bpl	.L1521
	adds	r6, r6, #8
.L1521:
	movs	r2, #16
	eors	r3, r2
	movs	r2, #41
	movs	r0, r6
	strb	r3, [r4, r2]
	ldr	r3, .L1553+4
	bl	.L5
	movs	r1, #2
	movs	r0, r6
	ldr	r3, .L1553+8
	bl	.L5
	movs	r1, #3
	ldr	r2, [r4, #44]
	ldr	r0, .L1553+12
	adds	r7, r2, #4
.L1522:
	subs	r5, r7, #0
	beq	.L1528
.L1537:
	ldrb	r3, [r5]
	ldrsb	r7, [r0, r3]
	cmp	r7, #0
	bne	.L1552
	movs	r7, r1
	ldrh	r3, [r5, #2]
	ands	r7, r3
	tst	r1, r3
	beq	.L1535
	adds	r3, r3, #4
	subs	r3, r3, r7
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1535:
	adds	r5, r5, r3
	ldrh	r3, [r2, #2]
	adds	r3, r2, r3
	movs	r7, #0
	cmp	r5, r3
	bcs	.L1522
	cmp	r5, #0
	bne	.L1537
.L1528:
	movs	r0, #0
	@ sp needed
	ldr	r3, .L1553+16
	bl	.L5
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1552:
	cmp	r3, #20
	beq	.L1524
	bhi	.L1525
	cmp	r3, #1
	beq	.L1526
	cmp	r3, #2
	bne	.L1528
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
	beq	.L1530
	adds	r1, r1, #4
	subs	r1, r1, r0
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L1530:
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
	ldr	r1, .L1553+20
	ldr	r3, .L1553+24
	bl	.L5
	movs	r0, r6
	ldr	r1, .L1553+28
	ldr	r3, .L1553+32
	bl	.L5
	b	.L1528
.L1526:
	movs	r0, r4
	movs	r2, r6
	movs	r1, r5
	bl	REW_displayActor
	ldr	r0, .L1553+36
.L1550:
	lsls	r0, r0, #16
	ldr	r3, .L1553+40
	lsrs	r0, r0, #16
	bl	.L5
	ldr	r3, .L1553+44
	movs	r1, r0
	movs	r0, r6
	bl	.L5
	movs	r0, r6
	ldr	r1, .L1553+48
	ldr	r3, .L1553+32
	bl	.L5
	b	.L1528
.L1525:
	cmp	r3, #64
	bne	.L1528
	ldr	r3, .L1553+52
	ldrb	r3, [r3, #15]
	cmp	r3, #0
	beq	.L1532
	cmp	r3, #128
	beq	.L1533
	movs	r0, r6
	movs	r1, #4
	ldr	r3, .L1553+56
	bl	.L5
	ldr	r0, .L1553+60
	b	.L1550
.L1524:
	movs	r0, r4
	movs	r2, r6
	movs	r1, r5
	bl	REW_displayActor
	ldr	r0, .L1553+64
	b	.L1550
.L1533:
	movs	r0, r6
	movs	r1, #1
	ldr	r3, .L1553+56
	bl	.L5
	ldr	r0, .L1553+68
	b	.L1550
.L1532:
	ldr	r0, .L1553+72
	b	.L1550
.L1554:
	.align	2
.L1553:
	.word	gBG0TilemapBuffer
	.word	ClearText
	.word	Text_SetCursor
	.word	actionDiffTypes
	.word	BG_EnableSync
	.word	.LC332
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
	bpl	.L1556
	movs	r5, r0
	ldr	r3, .L1589
	ldrh	r6, [r3, #16]
	adds	r5, r5, #64
	lsls	r3, r6, #31
	bpl	.L1558
	adds	r5, r5, #8
.L1558:
	movs	r0, r5
	ldr	r3, .L1589+4
	bl	.L5
	movs	r1, #2
	movs	r0, r5
	ldr	r3, .L1589+8
	bl	.L5
	cmp	r6, #9
	ble	.L1584
	cmp	r6, #99
	bgt	.LCB9668
	b	.L1585	@long jump
.LCB9668:
.L1560:
	ldr	r1, .L1589+12
	ldr	r3, .L1589+16
	movs	r0, r5
	bl	.L5
	movs	r2, #41
	movs	r1, #2
	ldrb	r3, [r4, r2]
	bics	r3, r1
	strb	r3, [r4, r2]
.L1556:
	lsls	r2, r3, #31
	bpl	.L1561
	ldr	r2, .L1589
	ldrb	r2, [r2, #15]
	cmp	r2, #64
	beq	.L1567
	subs	r2, r2, #128
	rsbs	r1, r2, #0
	adcs	r2, r2, r1
	lsls	r2, r2, #12
.L1562:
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
.L1561:
	movs	r2, #4
	movs	r5, r2
	ldr	r0, [r4, #92]
	ands	r5, r3
	tst	r2, r3
	beq	.L1563
	cmp	r0, #0
	beq	.L1586
.L1564:
	movs	r2, #8
	movs	r5, r2
	ldr	r0, [r4, #96]
	ands	r5, r3
	tst	r2, r3
	beq	.L1565
.L1588:
	cmp	r0, #0
	beq	.L1587
.L1566:
	ldr	r3, .L1589+20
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
.L1563:
	cmp	r0, #0
	beq	.L1564
	ldr	r3, .L1589+24
	bl	.L5
	movs	r2, #8
	movs	r3, #41
	str	r5, [r4, #92]
	movs	r5, r2
	ldrb	r3, [r4, r3]
	ldr	r0, [r4, #96]
	ands	r5, r3
	tst	r2, r3
	bne	.L1588
.L1565:
	cmp	r0, #0
	beq	.L1566
	ldr	r3, .L1589+24
	bl	.L5
	str	r5, [r4, #96]
	b	.L1566
.L1567:
	movs	r2, #128
	lsls	r2, r2, #6
	b	.L1562
.L1584:
	movs	r0, r5
	movs	r1, #6
	ldr	r3, .L1589+28
	bl	.L5
	movs	r1, r6
	movs	r0, r5
	ldr	r3, .L1589+32
	bl	.L5
	b	.L1560
.L1587:
	ldr	r5, .L1589+36
	str	r0, [sp, #4]
	str	r0, [sp]
	movs	r3, #0
	movs	r0, r5
	movs	r2, #0
	movs	r1, #0
	ldr	r5, .L1589+40
	bl	.L6
	str	r0, [r4, #96]
	b	.L1566
.L1586:
	ldr	r5, .L1589+44
	movs	r3, #0
	str	r0, [sp, #4]
	str	r0, [sp]
	movs	r2, #0
	movs	r0, r5
	movs	r1, #0
	ldr	r5, .L1589+40
	bl	.L6
	movs	r3, #41
	str	r0, [r4, #92]
	ldrb	r3, [r4, r3]
	b	.L1564
.L1585:
	ldr	r3, .L1589+48
	movs	r1, #10
	movs	r0, r6
	bl	.L5
	ldr	r7, .L1589+32
	movs	r1, r0
	movs	r0, r5
	bl	.L7
	movs	r0, r5
	movs	r1, #16
	ldr	r3, .L1589+28
	bl	.L5
	movs	r0, r6
	ldr	r3, .L1589+52
	movs	r1, #10
	bl	.L5
	movs	r0, r5
	bl	.L7
	b	.L1560
.L1590:
	.align	2
.L1589:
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
	beq	.L1591
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L1593
.L1626:
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1593:
	adds	r3, r4, r3
	cmp	r3, r0
	bcs	.L1594
.L1627:
	cmp	r3, #0
	beq	.L1594
	movs	r4, r3
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	bne	.L1626
	adds	r3, r4, r3
	cmp	r3, r0
	bcc	.L1627
.L1594:
	ldr	r6, .L1628
.L1611:
	ldrb	r3, [r4]
	cmp	r3, #76
	bhi	.L1596
	lsls	r3, r3, #2
	ldr	r3, [r6, r3]
	mov	pc, r3
	.section	.rodata
	.align	2
.L1598:
	.word	.L1596
	.word	.L1610
	.word	.L1606
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1609
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1596
	.word	.L1608
	.word	.L1607
	.word	.L1606
	.word	.L1605
	.word	.L1605
	.word	.L1604
	.word	.L1603
	.word	.L1602
	.word	.L1601
	.word	.L1600
	.word	.L1599
	.word	.L1596
	.word	.L1597
	.text
.L1608:
	movs	r0, r4
	bl	REW_undoPhaseChange
.L1596:
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1611
.L1591:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1605:
	ldrb	r0, [r4, #1]
	ldr	r3, .L1628+4
	bl	.L5
	cmp	r0, #0
	beq	.L1596
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1596
	ldr	r3, .L1628+8
	bl	.L5
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1611
	b	.L1591
.L1606:
	movs	r0, r4
	bl	REW_undoCombat
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1611
	b	.L1591
.L1610:
	movs	r0, r4
	bl	REW_undoWait
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1611
	b	.L1591
.L1609:
	movs	r0, r4
	bl	REW_undoChestOpened
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1611
	b	.L1591
.L1599:
	movs	r0, r4
	bl	REW_undoUnitSupplyExchange
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1611
	b	.L1591
.L1600:
	movs	r0, #128
	ldrh	r3, [r4, #4]
	lsls	r0, r0, #24
	orrs	r0, r3
	ldr	r3, .L1628+12
	bl	.L5
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L1611
	b	.L1591
.L1601:
	movs	r0, r4
	bl	REW_undoItemObtainedSupply
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10040
	b	.L1611	@long jump
.LCB10040:
	b	.L1591
.L1602:
	movs	r0, r4
	bl	REW_redoItemObtainedUnit
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10052
	b	.L1611	@long jump
.LCB10052:
	b	.L1591
.L1597:
	movs	r0, r4
	bl	REW_undoUnitMove
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10064
	b	.L1611	@long jump
.LCB10064:
	b	.L1591
.L1607:
	movs	r0, r4
	bl	REW_undoObstacleCombat
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10076
	b	.L1611	@long jump
.LCB10076:
	b	.L1591
.L1603:
	movs	r0, r4
	bl	REW_undoItemObtainedUnit
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10088
	b	.L1611	@long jump
.LCB10088:
	b	.L1591
.L1604:
	movs	r0, r4
	movs	r1, #1
	bl	REW_doInventoryReorder
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB10101
	b	.L1611	@long jump
.LCB10101:
	b	.L1591
.L1629:
	.align	2
.L1628:
	.word	.L1598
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
	ldr	r7, .L1653
	adds	r4, r0, #4
.L1648:
	ldrb	r3, [r4]
	cmp	r3, #76
	bhi	.L1631
	lsls	r3, r3, #2
	ldr	r3, [r7, r3]
	mov	pc, r3
	.section	.rodata
	.align	2
.L1633:
	.word	.L1631
	.word	.L1645
	.word	.L1641
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1644
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1631
	.word	.L1643
	.word	.L1642
	.word	.L1641
	.word	.L1640
	.word	.L1640
	.word	.L1639
	.word	.L1638
	.word	.L1637
	.word	.L1636
	.word	.L1635
	.word	.L1634
	.word	.L1631
	.word	.L1632
	.text
.L1643:
	movs	r0, r4
	bl	REW_redoPhaseChange
.L1631:
	movs	r2, r6
	ldrh	r3, [r4, #2]
	ands	r2, r3
	tst	r6, r3
	beq	.L1646
	adds	r3, r3, #4
	subs	r3, r3, r2
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1646:
	adds	r4, r4, r3
	ldrh	r3, [r5, #2]
	adds	r3, r5, r3
	cmp	r4, r3
	bcs	.L1630
	cmp	r4, #0
	bne	.L1648
.L1630:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1640:
	ldr	r3, .L1653+4
	adds	r0, r4, #4
	bl	.L5
	b	.L1631
.L1641:
	movs	r0, r4
	bl	REW_redoCombat
	b	.L1631
.L1645:
	movs	r0, r4
	bl	REW_redoWait
	b	.L1631
.L1644:
	movs	r0, r4
	bl	REW_redoChestOpened
	b	.L1631
.L1634:
	movs	r0, r4
	bl	REW_redoUnitSupplyExchange
	b	.L1631
.L1635:
	movs	r0, r4
	bl	REW_undoItemObtainedSupply
	b	.L1631
.L1636:
	movs	r0, #128
	ldrh	r3, [r4, #4]
	lsls	r0, r0, #24
	orrs	r0, r3
	ldr	r3, .L1653+8
	bl	.L5
	b	.L1631
.L1637:
	movs	r0, r4
	bl	REW_undoItemObtainedUnit
	b	.L1631
.L1632:
	movs	r0, r4
	bl	REW_redoUnitMove
	b	.L1631
.L1642:
	movs	r0, r4
	bl	REW_redoObstacleCombat
	b	.L1631
.L1638:
	movs	r0, r4
	bl	REW_redoItemObtainedUnit
	b	.L1631
.L1639:
	movs	r1, #0
	movs	r0, r4
	bl	REW_doInventoryReorder
	b	.L1631
.L1654:
	.align	2
.L1653:
	.word	.L1633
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
	ldr	r5, .L1726
	ldrh	r3, [r5, #16]
	mov	r8, r3
	ldr	r3, .L1726+4
	ldr	r3, [r3]
	ldrh	r3, [r3, #6]
	movs	r4, r0
	ldrb	r7, [r5, #15]
	lsls	r2, r3, #25
	bpl	.L1656
	movs	r2, #41
	ldrb	r2, [r0, r2]
	lsls	r2, r2, #29
	bpl	.L1656
	movs	r3, #65
	ldrb	r3, [r5, r3]
	lsls	r3, r3, #30
	bmi	.LCB10296
	b	.L1718	@long jump
.LCB10296:
.L1657:
	ldr	r3, .L1726+8
	ldr	r3, [r3]
	ldrh	r2, [r3, #2]
	ldr	r0, [r4, #44]
	ldr	r6, .L1726+12
	cmp	r2, #0
	beq	.L1658
	ldr	r2, [r6]
	ldr	r2, [r2, #4]
	cmp	r2, r0
	bne	.LCB10308
	b	.L1719	@long jump
.LCB10308:
.L1658:
	bl	REW_undo
	ldrb	r3, [r5, #15]
	cmp	r3, r7
	beq	.L1659
	movs	r2, #41
	movs	r1, #1
	ldrb	r3, [r4, r2]
	orrs	r3, r1
	strb	r3, [r4, r2]
.L1659:
	ldrh	r3, [r5, #16]
	cmp	r3, r8
	beq	.L1660
	movs	r2, #41
	movs	r1, #2
	ldrb	r3, [r4, r2]
	orrs	r3, r1
	strb	r3, [r4, r2]
.L1660:
	ldr	r2, [r6]
	ldr	r3, [r4, #44]
	adds	r2, r2, #8
	cmp	r3, r2
	bne	.LCB10335
	b	.L1661	@long jump
.LCB10335:
	ldrh	r2, [r3]
	cmp	r2, #0
	bne	.LCB10338
	b	.L1661	@long jump
.LCB10338:
	subs	r3, r3, r2
	movs	r2, #41
	str	r3, [r4, #44]
	ldrh	r3, [r3]
	ldrb	r2, [r4, r2]
	cmp	r3, #0
	bne	.LCB10345
	b	.L1720	@long jump
.LCB10345:
.L1662:
	movs	r3, #8
	orrs	r2, r3
	movs	r3, #41
	strb	r2, [r4, r3]
.L1717:
	movs	r0, r4
	bl	REW_uiRefresh
	ldr	r3, .L1726+16
	bl	.L5
	ldr	r3, .L1726+20
	bl	.L5
.L1655:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1656:
	lsls	r2, r3, #24
	bpl	.L1664
	movs	r2, #41
	ldrb	r2, [r4, r2]
	lsls	r2, r2, #28
	bpl	.L1664
	movs	r3, #65
	ldrb	r3, [r5, r3]
	lsls	r3, r3, #30
	bmi	.LCB10393
	b	.L1721	@long jump
.LCB10393:
.L1665:
	ldr	r6, .L1726+12
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bne	.LCB10400
	b	.L1683	@long jump
.LCB10400:
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
.L1666:
	str	r0, [r4, #44]
	bl	REW_redo
	ldr	r3, .L1726+8
	ldr	r0, [r3]
	ldr	r3, [r6]
	ldr	r1, [r3, #4]
	ldrh	r3, [r0, #2]
	ldr	r2, [r4, #44]
	cmp	r3, #0
	beq	.L1667
	cmp	r2, r1
	bcs	.L1668
	movs	r3, #41
	ldrb	r0, [r5, #15]
	ldrb	r3, [r4, r3]
	cmp	r0, r7
	bne	.LCB10421
	b	.L1722	@long jump
.LCB10421:
.L1669:
	movs	r0, #1
	orrs	r3, r0
.L1672:
	ldrh	r0, [r5, #16]
	cmp	r0, r8
	beq	.L1673
.L1670:
	movs	r0, #2
	orrs	r3, r0
.L1673:
	cmp	r1, r2
	bhi	.L1671
	movs	r2, #8
	bics	r3, r2
.L1671:
	movs	r2, #4
	orrs	r3, r2
	movs	r2, #41
	strb	r3, [r4, r2]
	b	.L1717
.L1664:
	movs	r2, #2
	tst	r2, r3
	beq	.L1674
	movs	r3, #65
	ldrb	r3, [r5, r3]
	tst	r2, r3
	beq	.L1723
.L1675:
	ldr	r6, .L1726+12
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bcs	.L1677
.L1676:
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
	str	r0, [r4, #44]
	bl	REW_redo
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bcc	.L1676
	ldr	r3, .L1726+8
	ldr	r0, [r3]
	ldrh	r3, [r0, #2]
	cmp	r3, #0
	beq	.L1677
	bl	REW_redo
.L1677:
	ldr	r3, .L1726+16
	bl	.L5
	ldr	r3, .L1726+20
	bl	.L5
	movs	r1, #3
	movs	r0, r4
	ldr	r3, .L1726+24
	bl	.L5
	b	.L1655
.L1674:
	lsls	r3, r3, #31
	bpl	.L1655
	movs	r3, #65
	ldrb	r3, [r5, r3]
	ands	r2, r3
	cmp	r7, #0
	bne	.L1724
	cmp	r2, #0
	beq	.L1725
.L1682:
	movs	r1, #3
	ldr	r3, .L1726+24
	movs	r0, r4
	bl	.L5
	ldr	r2, .L1726+12
	ldr	r2, [r2]
	ldr	r3, [r4, #44]
	ldr	r1, [r2, #4]
	cmp	r3, r1
	bcc	.LCB10530
	b	.L1655	@long jump
.LCB10530:
	movs	r0, #2
	ldr	r1, .L1726+8
	ldr	r1, [r1]
	rsbs	r0, r0, #0
	strh	r0, [r1]
	str	r3, [r2, #4]
	ldrh	r1, [r3, #2]
	subs	r3, r3, r2
	adds	r3, r1, r3
	str	r3, [r2]
	ldr	r3, .L1726+28
	bl	.L5
	b	.L1655
.L1723:
	movs	r0, #107
	ldr	r3, .L1726+32
	bl	.L5
	b	.L1675
.L1718:
	movs	r0, #102
	ldr	r3, .L1726+32
	bl	.L5
	b	.L1657
.L1720:
	adds	r3, r3, #4
	bics	r2, r3
	b	.L1662
.L1668:
	bl	REW_redo
	ldr	r3, [r6]
	ldr	r2, [r4, #44]
	ldr	r1, [r3, #4]
.L1667:
	movs	r3, #41
	ldrb	r0, [r5, #15]
	ldrb	r3, [r4, r3]
	cmp	r0, r7
	bne	.L1669
	b	.L1672
.L1721:
	movs	r0, #102
	ldr	r3, .L1726+32
	bl	.L5
	b	.L1665
.L1719:
	movs	r0, r3
	bl	REW_undo
	ldr	r0, [r4, #44]
	b	.L1658
.L1722:
	ldrh	r0, [r5, #16]
	cmp	r0, r8
	beq	.LCB10600
	b	.L1670	@long jump
.LCB10600:
	b	.L1671
.L1724:
	cmp	r2, #0
	beq	.LCB10606
	b	.L1655	@long jump
.LCB10606:
	movs	r0, #107
	ldr	r3, .L1726+32
	bl	.L5
	b	.L1655
.L1683:
	movs	r0, #0
	b	.L1666
.L1725:
	movs	r0, #106
	ldr	r3, .L1726+32
	bl	.L5
	b	.L1682
.L1661:
	movs	r3, #0
	str	r3, [r4, #44]
	ldrh	r3, [r3]
	.inst	0xdeff
.L1727:
	.align	2
.L1726:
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
.LC387:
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
	.word	.LC387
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
.L646:
	bx	r2
.L5:
	bx	r3
.L239:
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
.L286:
	bx	fp
