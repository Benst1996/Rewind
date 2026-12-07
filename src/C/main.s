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
	.global	REW_initProc
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_initProc, %function
REW_initProc:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L43
	push	{r4, r5, r6, lr}
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r3, .L43+4
	lsls	r3, r3, #16
	movs	r5, r0
	lsrs	r0, r3, #16
	ldr	r3, .L43+8
	add	r4, r4, ip
	bl	.L7
	ldr	r2, .L43+12
	ldr	r6, .L43+16
	ldrh	r0, [r0]
	ldr	r3, .L43+20
	lsls	r2, r2, #16
	ldr	r3, [r3]
	lsrs	r2, r2, #16
	ldr	r1, [r6]
	adds	r0, r4, r0
	bl	.L7
	ldr	r3, [r6]
	ldr	r2, [r3]
	cmp	r2, #0
	beq	.L42
	movs	r2, #41
	movs	r1, #2
	ldr	r3, [r3, #4]
	str	r3, [r5, #44]
	strb	r1, [r5, r2]
	ldrh	r3, [r3]
	cmp	r3, #0
	beq	.L36
	movs	r3, #6
	strb	r3, [r5, r2]
.L36:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L42:
	movs	r0, r5
	ldr	r3, .L43+24
	bl	.L7
	b	.L36
.L44:
	.align	2
.L43:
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
	ldr	r3, .L46
	@ sp needed
	ldrb	r2, [r0]
	ldrsb	r0, [r3, r2]
	bx	lr
.L47:
	.align	2
.L46:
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
	ldr	r4, .L94
	add	sp, sp, r4
	str	r1, [sp, #12]
	mov	r8, r0
	ldrh	r0, [r1, #2]
	ands	r2, r0
	str	r2, [sp, #8]
	tst	r3, r0
	bne	.L51
	mov	r2, r8
	adds	r3, r1, r0
	mov	r1, r8
	ldrh	r2, [r2, #2]
	adds	r1, r2, r1
	movs	r4, r3
	cmp	r3, r1
	bcs	.L88
	cmp	r3, #0
	bne	.L53
.L88:
	subs	r3, r2, r0
	mov	r2, r8
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	strh	r3, [r2, #2]
	cmp	r3, #4
	bne	.L50
.L61:
	movs	r3, #0
	mov	r2, r8
	strh	r3, [r2, #2]
	b	.L50
.L51:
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
	bcs	.L56
	cmp	r3, #0
	beq	.L56
.L53:
	add	r3, sp, #16
	mov	r10, r3
	ldr	r3, .L94+4
	mov	r9, r3
	movs	r3, #128
	lsls	r3, r3, #19
	movs	r7, #0
	movs	r6, #3
	mov	fp, r3
	str	r0, [sp, #4]
	b	.L60
.L93:
	cmp	r4, #0
	beq	.L89
.L60:
	movs	r3, r6
	ldrh	r5, [r4, #2]
	ands	r3, r5
	tst	r6, r5
	beq	.L57
	movs	r2, #4
	subs	r3, r2, r3
	adds	r5, r5, r3
.L57:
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
	beq	.L58
	adds	r3, r3, #4
	subs	r3, r3, r2
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L58:
	adds	r4, r4, r3
	mov	r3, r8
	mov	r2, r8
	ldrh	r3, [r3, #2]
	adds	r2, r2, r3
	cmp	r4, r2
	bcc	.L93
.L89:
	ldr	r2, [sp, #8]
	ldr	r0, [sp, #4]
	cmp	r2, #0
	beq	.L64
	subs	r2, r0, r2
	adds	r2, r2, #4
	lsls	r2, r2, #16
	lsrs	r0, r2, #16
.L64:
	mov	r2, r8
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	strh	r3, [r2, #2]
	cmp	r3, #4
	beq	.L61
	cmp	r7, #0
	ble	.L50
	movs	r2, #128
	lsls	r7, r7, #9
	lsrs	r7, r7, #11
	lsls	r2, r2, #19
	mov	r0, r10
	ldr	r1, [sp, #12]
	orrs	r2, r7
	bl	.L14
.L50:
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
.L56:
	ldr	r3, [sp, #8]
	subs	r0, r0, r3
	adds	r0, r0, #4
	b	.L88
.L95:
	.align	2
.L94:
	.word	-788
	.word	CpuSet
	.size	REW_deleteRewindEntry, .-REW_deleteRewindEntry
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC40:
	.ascii	"REW_curSequence is full\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_mallocNewRewindEntry
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_mallocNewRewindEntry, %function
REW_mallocNewRewindEntry:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L115
	ldr	r4, [r2]
	ldr	r2, .L115+4
	ldrh	r1, [r4, #2]
	movs	r3, r0
	sub	sp, sp, #8
	cmp	r1, r2
	beq	.L97
	ldr	r2, .L115+8
	adds	r0, r1, #4
	lsls	r2, r2, #16
	adds	r0, r0, r3
	lsrs	r2, r2, #16
	cmp	r0, r2
	bgt	.L112
	subs	r0, r1, #0
	beq	.L113
.L103:
	adds	r3, r3, #4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	adds	r0, r4, r0
	strh	r3, [r0, #2]
	adds	r3, r3, r1
	strh	r3, [r4, #2]
.L96:
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L113:
	movs	r0, #4
	movs	r1, #4
	b	.L103
.L112:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
	movs	r3, #0
	ldr	r4, .L115+12
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	bne	.L114
.L97:
	movs	r0, #0
	b	.L96
.L114:
	movs	r0, #192
	movs	r1, #9
	ldr	r3, .L115+16
	lsls	r0, r0, #6
	bl	.L7
	ldr	r3, .L115+20
	movs	r1, #1
	ldr	r0, .L115+24
	bl	.L7
	movs	r3, #0
	movs	r2, #65
	str	r3, [r0, #44]
	adds	r3, r3, #72
	str	r3, [r0, #48]
	ldr	r3, .L115+28
	str	r3, [r0, #52]
	ldr	r3, .L115+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L100
.L111:
	movs	r2, #0
	movs	r3, #255
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L97
	ldr	r3, .L115+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L115+40
	lsls	r0, r0, #16
	ldr	r3, .L115+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r0, r3, #6
	adds	r1, r4, r1
	ldr	r3, .L115+48
	bl	.L7
	movs	r0, #0
	b	.L96
.L100:
	movs	r0, #100
	ldr	r3, .L115+52
	bl	.L7
	b	.L111
.L116:
	.align	2
.L115:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	REW_debugActive
	.word	SetupDebugFontForOBJ
	.word	Proc_Start
	.word	.LANCHOR0
	.word	.LC40
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L132
	ldr	r4, [r3]
	ldr	r2, .L132+4
	ldrh	r3, [r4, #2]
	sub	sp, sp, #8
	cmp	r3, r2
	beq	.L118
	ldr	r2, .L132+8
	adds	r3, r3, r1
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	cmp	r3, r2
	bgt	.L131
	strh	r3, [r4, #2]
	ldrh	r3, [r0, #2]
	adds	r1, r1, r3
	strh	r1, [r0, #2]
	movs	r0, #1
.L123:
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L131:
	movs	r3, #1
	rsbs	r3, r3, #0
	strh	r3, [r4, #2]
	movs	r3, #0
	ldr	r4, .L132+12
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L118
	movs	r0, #192
	movs	r1, #9
	ldr	r3, .L132+16
	lsls	r0, r0, #6
	bl	.L7
	ldr	r3, .L132+20
	movs	r1, #1
	ldr	r0, .L132+24
	bl	.L7
	movs	r3, #0
	movs	r2, #65
	str	r3, [r0, #44]
	adds	r3, r3, #72
	str	r3, [r0, #48]
	ldr	r3, .L132+28
	str	r3, [r0, #52]
	ldr	r3, .L132+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L121
.L130:
	movs	r2, #0
	movs	r3, #255
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L118
	ldr	r3, .L132+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L132+40
	lsls	r0, r0, #16
	ldr	r3, .L132+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r0, r3, #6
	adds	r1, r4, r1
	ldr	r3, .L132+48
	bl	.L7
.L118:
	movs	r0, #0
	b	.L123
.L121:
	movs	r0, #100
	ldr	r3, .L132+52
	bl	.L7
	b	.L130
.L133:
	.align	2
.L132:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	REW_debugActive
	.word	SetupDebugFontForOBJ
	.word	Proc_Start
	.word	.LANCHOR0
	.word	.LC40
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	ldr	r3, .L143
	ldr	r5, [r3]
	ldr	r2, .L143+4
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L134
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L143+8
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L134
	cmp	r4, #0
	bne	.L142
.L134:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L142:
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L134
.L144:
	.align	2
.L143:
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
	ldr	r3, .L148
	ldr	r3, [r3]
	ldr	r3, [r3, #4]
	cmp	r3, r0
	beq	.L147
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
.L146:
	@ sp needed
	bx	lr
.L147:
	movs	r0, #0
	b	.L146
.L149:
	.align	2
.L148:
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
	ldr	r3, .L154
	ldr	r3, [r3]
	adds	r3, r3, #8
	cmp	r0, r3
	beq	.L153
	ldrh	r3, [r0]
	cmp	r3, #0
	beq	.L153
	subs	r0, r0, r3
.L150:
	@ sp needed
	bx	lr
.L153:
	movs	r0, #0
	b	.L150
.L155:
	.align	2
.L154:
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
	beq	.L157
	adds	r2, r2, #4
	subs	r2, r2, r4
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L157:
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
	beq	.L164
	adds	r0, r0, #4
	subs	r0, r0, r5
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
.L164:
	ldrh	r4, [r2, #2]
	adds	r0, r3, r0
	adds	r2, r2, r4
	cmp	r0, r2
	sbcs	r4, r4, r4
	ands	r0, r4
	cmp	r3, r1
	beq	.L171
	cmp	r1, r0
	beq	.L172
	movs	r4, #3
	b	.L169
.L173:
	movs	r0, r3
.L169:
	movs	r5, r4
	ldrh	r3, [r0, #2]
	ands	r5, r3
	tst	r4, r3
	beq	.L167
	adds	r3, r3, #4
	subs	r3, r3, r5
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L167:
	adds	r3, r0, r3
	cmp	r3, r2
	sbcs	r5, r5, r5
	ands	r3, r5
	cmp	r1, r3
	bne	.L173
.L163:
	@ sp needed
	pop	{r4, r5}
	pop	{r1}
	bx	r1
.L172:
	movs	r0, r3
	b	.L163
.L171:
	movs	r0, #0
	b	.L163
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
	beq	.L184
	movs	r2, #3
	movs	r4, r2
	adds	r1, r1, r3
	ldrh	r3, [r0, #2]
	ands	r4, r3
	tst	r2, r3
	beq	.L182
.L190:
	adds	r3, r3, #4
	subs	r3, r3, r4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L182:
	adds	r3, r0, r3
	cmp	r3, r1
	bcs	.L180
.L191:
	cmp	r3, #0
	beq	.L180
	movs	r0, r3
	movs	r4, r2
	ldrh	r3, [r0, #2]
	ands	r4, r3
	tst	r2, r3
	bne	.L190
	adds	r3, r0, r3
	cmp	r3, r1
	bcc	.L191
.L180:
	@ sp needed
	pop	{r4}
	pop	{r1}
	bx	r1
.L184:
	movs	r0, #0
	b	.L180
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
	beq	.L200
	adds	r6, r3, r2
.L194:
	movs	r0, r1
.L197:
	cmp	r0, #0
	beq	.L192
	cmp	r3, #0
	ble	.L199
	movs	r1, r2
	ldrb	r5, [r0]
	b	.L195
.L209:
	adds	r1, r1, #1
	cmp	r1, r6
	beq	.L199
.L195:
	ldrb	r4, [r1]
	cmp	r4, r5
	bne	.L209
.L192:
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.L199:
	movs	r4, #3
	movs	r5, r4
	ldrh	r1, [r0, #2]
	ands	r5, r1
	tst	r4, r1
	beq	.L196
	adds	r1, r1, #4
	subs	r1, r1, r5
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L196:
	mov	r4, ip
	adds	r0, r0, r1
	adds	r4, r7, r4
	movs	r1, #0
	cmp	r0, r4
	bcc	.L197
	b	.L194
.L200:
	movs	r0, #0
	b	.L192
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
	ldr	r3, .L212
	@ sp needed
	ldr	r3, [r3]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	sbcs	r0, r0, r0
	rsbs	r0, r0, #0
	bx	lr
.L213:
	.align	2
.L212:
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
	beq	.L214
	movs	r7, #0
	movs	r6, #0
	b	.L221
.L217:
	cmp	r5, #17
	beq	.L219
	movs	r5, r6
	ands	r5, r7
.L218:
	cmp	r5, #0
	bne	.L214
	adds	r4, r4, #2
	adds	r0, r0, #2
	cmp	r1, r4
	ble	.L214
.L221:
	ldrb	r5, [r0]
	cmp	r5, #16
	bne	.L217
	ldrb	r5, [r0, #1]
	strb	r5, [r2]
	ldrb	r5, [r0]
	cmp	r5, #17
	beq	.L224
	movs	r5, r7
	movs	r6, #1
	b	.L218
.L219:
	ldrb	r5, [r0, #1]
	movs	r7, #1
	strb	r5, [r3]
	movs	r5, r6
	b	.L218
.L224:
	ldrb	r2, [r0, #1]
	strb	r2, [r3]
.L214:
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
	.size	REW_getCoordinateDifference, .-REW_getCoordinateDifference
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
	ldr	r5, .L235
	ldr	r6, .L235+4
.L227:
	movs	r0, r4
	bl	.L11
	cmp	r0, #0
	beq	.L226
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L226
	movs	r3, #17
	movs	r2, #16
	ldrsb	r3, [r0, r3]
	ldr	r1, [r6]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r3, [r3, r2]
	cmp	r3, #34
	bne	.L226
	ldr	r3, [r0, #12]
	orrs	r3, r7
	str	r3, [r0, #12]
.L226:
	adds	r4, r4, #1
	cmp	r4, #192
	bne	.L227
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L236:
	.align	2
.L235:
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
	ldr	r2, .L238
	ldr	r3, .L238+4
	bl	.L7
	movs	r1, r4
	movs	r0, r5
	ldr	r3, .L238+8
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
.L239:
	.align	2
.L238:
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
	push	{r4, r5, r6, lr}
	movs	r6, r3
	ldr	r3, .L251
	ldrb	r3, [r3]
	lsls	r3, r3, #24
	movs	r4, r1
	movs	r5, r0
	movs	r1, r2
	asrs	r3, r3, #24
	beq	.L240
	cmp	r2, #255
	bne	.L249
.L243:
	movs	r0, r4
	movs	r1, r6
	ldr	r3, .L251+4
	bl	.L7
	ldr	r3, [sp, #16]
	ldr	r2, .L251+8
	lsls	r3, r3, #1
	adds	r3, r3, r2
	lsls	r4, r4, #11
	adds	r0, r3, r4
	movs	r1, r5
	ldr	r3, .L251+12
	bl	.L7
	movs	r2, #65
	ldr	r3, .L251+16
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L250
.L240:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L249:
	movs	r0, r4
	ldr	r3, .L251+20
	bl	.L7
	b	.L243
.L250:
	movs	r0, #100
	ldr	r3, .L251+24
	bl	.L7
	b	.L240
.L252:
	.align	2
.L251:
	.word	REW_debugActive
	.word	SetupDebugFontForBG
	.word	gBG0TilemapBuffer
	.word	PrintDebugStringToBG
	.word	gPlaySt
	.word	BG_SetPriority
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
	movs	r6, r2
	ldr	r2, .L259
	ldrb	r2, [r2]
	lsls	r2, r2, #24
	movs	r4, r0
	movs	r5, r1
	movs	r0, r3
	asrs	r2, r2, #24
	bne	.L258
.L253:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L258:
	ldr	r1, [sp, #16]
	ldr	r3, .L259+4
	bl	.L7
	ldr	r3, .L259+8
	movs	r1, #1
	ldr	r0, .L259+12
	bl	.L7
	movs	r3, #0
	movs	r2, #65
	str	r3, [r0, #44]
	ldr	r3, .L259+16
	ldrb	r3, [r3, r2]
	strh	r6, [r0, #48]
	strh	r5, [r0, #50]
	str	r4, [r0, #52]
	lsls	r3, r3, #30
	bmi	.L253
	movs	r0, #100
	ldr	r3, .L259+20
	bl	.L7
	b	.L253
.L260:
	.align	2
.L259:
	.word	REW_debugActive
	.word	SetupDebugFontForOBJ
	.word	Proc_Start
	.word	.LANCHOR0
	.word	gPlaySt
	.word	m4aSongNumStart
	.size	DBG_displayDebugTextOBJ, .-DBG_displayDebugTextOBJ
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
	ldr	r3, .L262
	push	{r4, lr}
	ldrh	r4, [r3, #12]
	@ sp needed
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L262+4
	lsls	r0, r0, #16
	ldr	r3, .L262+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r0, [r0]
	adds	r0, r4, r0
	pop	{r4}
	pop	{r1}
	bx	r1
.L263:
	.align	2
.L262:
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
	ldr	r3, .L265
	push	{r4, r5, r6, lr}
	ldr	r5, [r3]
	@ sp needed
	movs	r3, #0
	strh	r3, [r5]
	strh	r3, [r5, #2]
	ldr	r3, .L265+4
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L265+8
	lsls	r0, r0, #16
	ldr	r3, .L265+12
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	ldr	r3, .L265+16
	adds	r1, r4, r1
	bl	.L7
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L266:
	.align	2
.L265:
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
	ldr	r3, .L268
	push	{r4, lr}
	ldrh	r4, [r3, #12]
	@ sp needed
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L268+4
	lsls	r0, r0, #16
	ldr	r3, .L268+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r0, [r0]
	adds	r0, r4, r0
	pop	{r4}
	pop	{r1}
	bx	r1
.L269:
	.align	2
.L268:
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
	ldr	r3, .L271
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L271+4
	lsls	r0, r0, #16
	ldr	r3, .L271+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #8
	mov	r0, sp
	ldr	r3, .L271+12
	adds	r1, r4, r1
	bl	.L7
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L272:
	.align	2
.L271:
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_BUF
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.size	REW_clearRewindBuf, .-REW_clearRewindBuf
	.align	1
	.p2align 2,,3
	.global	REW_findDebugInfo
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_findDebugInfo, %function
REW_findDebugInfo:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L274
	push	{r4, lr}
	ldrh	r4, [r3, #12]
	@ sp needed
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L274+4
	lsls	r0, r0, #16
	ldr	r3, .L274+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r0, [r0]
	adds	r0, r4, r0
	pop	{r4}
	pop	{r1}
	bx	r1
.L275:
	.align	2
.L274:
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.size	REW_findDebugInfo, .-REW_findDebugInfo
	.align	1
	.p2align 2,,3
	.global	REW_clearDebugInfo
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_clearDebugInfo, %function
REW_clearDebugInfo:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #8
	mov	r2, sp
	movs	r3, #0
	strh	r3, [r2, #4]
	ldr	r3, .L277
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L277+4
	lsls	r0, r0, #16
	ldr	r3, .L277+8
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #2
	ldr	r3, .L277+12
	adds	r1, r4, r1
	add	r0, sp, #4
	bl	.L7
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L278:
	.align	2
.L277:
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.size	REW_clearDebugInfo, .-REW_clearDebugInfo
	.align	1
	.p2align 2,,3
	.global	REW_logDebugInfo
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_logDebugInfo, %function
REW_logDebugInfo:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #12
	mov	r3, sp
	strh	r0, [r3, #6]
	adds	r5, r3, #6
	ldr	r3, .L284
	ldrb	r3, [r3]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	beq	.L279
	ldr	r3, .L284+4
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L284+8
	lsls	r0, r0, #16
	ldr	r3, .L284+12
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #2
	movs	r0, r5
	ldr	r3, .L284+16
	adds	r1, r4, r1
	bl	.L7
.L279:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5}
	pop	{r0}
	bx	r0
.L285:
	.align	2
.L284:
	.word	REW_debugActive
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.size	REW_logDebugInfo, .-REW_logDebugInfo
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
	ldr	r3, .L288
	movs	r4, r0
	ldrb	r0, [r3, #15]
	ldr	r3, .L288+4
	bl	.L7
	cmp	r0, #0
	ble	.L287
	movs	r2, #2
	ldr	r3, .L288+8
	movs	r0, #3
	strb	r2, [r3, #22]
	ldr	r3, .L288+12
	bl	.L7
.L287:
	@ sp needed
	movs	r0, r4
	ldr	r3, .L288+16
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L289:
	.align	2
.L288:
	.word	gPlaySt
	.word	GetPhaseAbleUnitCount
	.word	gActionData
	.word	WriteSuspendSave
	.word	AiPhaseInit
	.size	REW_cpPhaseChangeSave, .-REW_cpPhaseChangeSave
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
	ldr	r3, .L291
	push	{r4, lr}
	movs	r2, r1
	@ sp needed
	ldr	r1, [r3]
	ldr	r3, .L291+4
	ldr	r3, [r3]
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L292:
	.align	2
.L291:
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
	ldr	r3, .L295
	ldrb	r3, [r3, #22]
	bics	r3, r2
	cmp	r3, #1
	bne	.L293
	ldr	r3, .L295+4
	ldr	r3, [r3]
	movs	r2, r1
	movs	r1, r0
	movs	r0, r3
	ldr	r3, .L295+8
	bl	.L7
.L293:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L296:
	.align	2
.L295:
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
	ldr	r3, .L298
	push	{r4, lr}
	movs	r2, r1
	@ sp needed
	ldr	r1, [r3]
	ldr	r3, .L298+4
	ldr	r3, [r3]
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L299:
	.align	2
.L298:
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
	ldr	r7, .L324
	ldr	r3, [r7]
	movs	r6, r0
	ldrh	r4, [r3]
	ldr	r0, .L324+4
	movs	r2, r1
	cmp	r4, r0
	bne	.LCB1992
	b	.L321	@long jump
.LCB1992:
	ldrh	r3, [r3, #2]
	cmp	r3, #0
	beq	.L300
	movs	r5, #8
	ldr	r3, .L324+8
	ldrb	r3, [r3, #22]
	bics	r3, r5
	cmp	r3, #1
	beq	.L300
	ldr	r3, .L324+12
	mov	r8, r3
	ldr	r1, [r3]
	ldr	r3, .L324+16
	movs	r0, r6
	ldr	r3, [r3]
	bl	.L7
	mov	r3, r8
	ldr	r0, [r3]
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.L322
.L303:
	movs	r3, r0
	ldr	r2, [r7]
	ldr	r1, .L324+20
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
	bcs	.L305
.L304:
	ldrh	r2, [r3, #2]
	subs	r4, r4, r2
	adds	r5, r5, r2
	cmp	r10, r3
	beq	.L323
	adds	r3, r3, r2
	mov	r2, ip
	adds	r2, r4, r2
	cmp	r2, r1
	bls	.L305
	cmp	r3, #0
	bne	.L304
	strh	r3, [r3]
	.inst	0xdeff
.L305:
	movs	r1, #0
	strh	r1, [r3]
	adds	r3, r0, r4
	mov	ip, r3
	mov	r3, r10
	cmp	r3, #0
	beq	.L309
	mov	r1, r9
	ldrh	r3, [r3, #2]
	strh	r3, [r1]
.L309:
	mov	r3, ip
	str	r3, [r0, #4]
	ldr	r3, .L324+24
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
	ldr	r3, .L324+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L324+32
	lsls	r0, r0, #16
	ldr	r3, .L324+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	adds	r1, r4, r1
	bl	.L14
.L300:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L323:
	movs	r3, #0
	strh	r3, [r3]
	.inst	0xdeff
.L322:
	str	r5, [r0]
	adds	r4, r4, #8
	b	.L303
.L321:
	ldr	r3, .L324+12
	movs	r1, r6
	movs	r2, #8
	ldr	r0, [r3]
	ldr	r6, .L324+24
	bl	.L16
	movs	r3, #0
	ldr	r5, [r7]
	strh	r3, [r5, #2]
	strh	r3, [r5]
	ldr	r3, .L324+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L324+32
	lsls	r0, r0, #16
	ldr	r3, .L324+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #4
	movs	r0, r5
	adds	r1, r4, r1
	bl	.L16
	b	.L300
.L325:
	.align	2
.L324:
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
	ldr	r3, .L329
	movs	r4, r0
	ldrb	r2, [r0, #6]
	ldrb	r1, [r0, #5]
	ldrb	r0, [r0, #4]
	bl	.L7
	cmp	r0, #0
	beq	.L327
	ldrb	r3, [r0, #3]
	ldrb	r2, [r4, #7]
	subs	r3, r3, r2
	strb	r3, [r0, #3]
.L326:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L327:
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	ldr	r3, .L329+4
	bl	.L7
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L329+8
	lsrs	r0, r0, #16
	bl	.L7
	ldrb	r3, [r4, #7]
	ldrb	r2, [r4, #6]
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	rsbs	r3, r3, #0
	ldr	r4, .L329+12
	bl	.L331
	b	.L326
.L330:
	.align	2
.L329:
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
	ldr	r3, .L335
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
	beq	.L334
.L332:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L334:
	ldr	r3, .L335+4
	bl	.L7
	ldrb	r1, [r4, #5]
	ldrb	r0, [r4, #4]
	ldr	r3, .L335+8
	bl	.L7
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L335+12
	lsrs	r0, r0, #16
	bl	.L7
	b	.L332
.L336:
	.align	2
.L335:
	.word	GetTypedTrapAt
	.word	RemoveTrap
	.word	GetMapChangeIdAt
	.word	TriggerMapChanges
	.size	REW_redoObstacleCombat, .-REW_redoObstacleCombat
	.section	.rodata.str1.4
	.align	2
.LC162:
	.ascii	"Could not find free unit\000"
	.align	2
.LC173:
	.ascii	"Could not find unit\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_undoCombat
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoCombat, %function
REW_undoCombat:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r8
	mov	r7, r10
	mov	r6, r9
	mov	lr, fp
	push	{r5, r6, r7, lr}
	ldrh	r7, [r0, #2]
	subs	r3, r7, #6
	mov	r8, r3
	movs	r3, #3
	ldrb	r6, [r0, #1]
	movs	r5, r0
	sub	sp, sp, #20
	ands	r3, r6
	cmp	r3, #1
	bne	.LCB2305
	b	.L412	@long jump
.LCB2305:
	cmp	r3, #2
	bne	.L345
	adds	r3, r3, #61
	bics	r6, r3
	movs	r3, r6
	adds	r3, r3, #63
	lsls	r3, r3, #24
	lsrs	r3, r3, #24
	cmp	r6, r3
	ble	.LCB2317
	b	.L351	@long jump
.LCB2317:
	movs	r3, #63
	ldr	r7, .L417
	mov	r9, r3
	b	.L346
.L349:
	mov	r2, r9
	ldrb	r3, [r5, #1]
	bics	r3, r2
	adds	r3, r3, #63
	lsls	r3, r3, #24
	adds	r6, r6, #1
	lsrs	r3, r3, #24
	cmp	r3, r6
	bge	.LCB2333
	b	.L351	@long jump
.LCB2333:
.L346:
	movs	r0, r6
	bl	.L12
	subs	r4, r0, #0
	beq	.L349
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L349
	movs	r2, #16
	ldrb	r3, [r5, #4]
	ldrsb	r2, [r0, r2]
	cmp	r2, r3
	bne	.L349
	movs	r2, #17
	ldrb	r3, [r5, #5]
	ldrsb	r2, [r0, r2]
	cmp	r2, r3
	bne	.L349
	movs	r2, #63
	ldrb	r3, [r5, #1]
	bics	r3, r2
	adds	r3, r3, #63
	lsls	r3, r3, #24
	lsrs	r3, r3, #24
	cmp	r6, r3
	ble	.LCB2360
	b	.L351	@long jump
.LCB2360:
	ldr	r3, .L417+4
	bl	.L7
	mov	r9, r0
	cmp	r0, #0
	ble	.L357
	ldr	r3, .L417+8
	mov	r10, r3
	ldr	r3, .L417+12
	mov	fp, r3
	adds	r3, r5, #6
	str	r3, [sp]
	movs	r3, #50
	mov	ip, r3
	add	ip, ip, r4
	mov	r3, ip
	movs	r7, #0
	str	r3, [sp, #4]
.L355:
	movs	r1, r7
	movs	r0, r4
	bl	.L13
	subs	r6, r0, #0
	beq	.L356
	ldr	r3, [r4]
	ldrb	r1, [r3, #4]
	bl	.L419
	ldr	r3, [sp]
	ldr	r2, [sp, #4]
	ldrb	r3, [r3, r7]
	adds	r6, r6, r0
	adds	r6, r6, #50
	strb	r3, [r6]
	strb	r3, [r2, r7]
.L356:
	adds	r7, r7, #1
	cmp	r9, r7
	bne	.L355
.L357:
	mov	r3, r8
	mov	r2, r9
	add	r5, r5, r9
	movs	r6, r5
	subs	r3, r3, r2
	mov	r8, r3
	ldr	r3, .L417+16
	adds	r6, r6, #6
	mov	r9, r3
	b	.L344
.L345:
	ldr	r2, .L417+16
	ldrb	r3, [r0, #5]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	mov	r9, r2
	ldrb	r2, [r0, #4]
	ldrb	r0, [r3, r2]
	ldr	r3, .L417
	bl	.L7
	subs	r4, r0, #0
	bne	.LCB2429
	b	.L358	@long jump
.LCB2429:
	ldr	r3, [r0]
	adds	r6, r5, #6
	cmp	r3, #0
	bne	.LCB2433
	b	.L358	@long jump
.LCB2433:
.L344:
	mov	r3, r8
	lsrs	r3, r3, #31
	add	r3, r3, r8
	asrs	r7, r3, #1
	mov	r3, r8
	movs	r5, r6
	movs	r6, #0
	cmp	r3, #1
	ble	.L369
	ldr	r3, .L417+20
	mov	r8, r3
	b	.L368
.L414:
	cmp	r3, #28
	beq	.L413
.L365:
	ldrb	r2, [r4, r3]
	ldrb	r1, [r5, #1]
	subs	r2, r2, r1
	strb	r2, [r4, r3]
.L366:
	adds	r6, r6, #1
	adds	r5, r5, #2
	cmp	r7, r6
	ble	.L369
.L368:
	ldrb	r3, [r5]
	cmp	r3, #71
	bls	.L414
	cmp	r3, #87
	bls	.L415
	cmp	r3, #88
	bne	.L366
	ldr	r3, .L417+24
	ldrb	r0, [r4, #28]
	bl	.L7
	ldrb	r2, [r5, #1]
	ldrb	r3, [r0, #6]
	adds	r6, r6, #1
	subs	r3, r3, r2
	strb	r3, [r0, #6]
	adds	r5, r5, #2
	cmp	r7, r6
	bgt	.L368
.L369:
	mov	r2, r9
	movs	r3, #17
	ldr	r1, [r2]
	movs	r2, #16
	ldrsb	r3, [r4, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r4, r2]
	ldrb	r1, [r4, #11]
	strb	r1, [r3, r2]
.L337:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L415:
	ldr	r3, [r4]
	ldrb	r0, [r3, #4]
	bl	.L15
	ldrb	r3, [r5]
	subs	r3, r3, #72
	ldrb	r2, [r0, r3]
	ldrb	r1, [r5, #1]
	subs	r2, r2, r1
	strb	r2, [r0, r3]
	b	.L366
.L413:
	movs	r3, #0
	ldrb	r0, [r5, #1]
	rsbs	r0, r0, #0
	lsls	r0, r0, #24
	strb	r3, [r4, #28]
	lsrs	r0, r0, #24
	ldr	r3, .L417+24
	bl	.L7
	mov	r10, r0
	ldr	r3, .L417+28
	bl	.L7
	mov	r2, r10
	ldrb	r3, [r4, #16]
	strb	r3, [r2]
	ldrb	r3, [r4, #17]
	strb	r3, [r2, #1]
	ldrb	r3, [r5]
	b	.L365
.L412:
	adds	r3, r0, #6
	movs	r6, r0
	ldrb	r0, [r0, #8]
	lsls	r0, r0, #29
	lsrs	r0, r0, #30
	mov	r8, r3
	lsls	r0, r0, #6
	ldr	r3, .L417+32
	bl	.L7
	adds	r6, r6, #9
	subs	r4, r0, #0
	beq	.L416
	movs	r3, #11
	ldrsb	r3, [r0, r3]
	mov	r9, r3
	mov	r1, r8
	ldrb	r3, [r5, #5]
	ldrb	r2, [r5, #4]
	bl	REW_loadUnit
	mov	r3, r9
	strb	r3, [r4, #11]
	movs	r3, #255
	strb	r3, [r4, #9]
	subs	r3, r3, #9
	subs	r3, r3, #255
	mov	r8, r3
	ldr	r3, .L417+16
	add	r8, r8, r7
	mov	r9, r3
	b	.L344
.L351:
	movs	r3, #0
	ldr	r4, .L417+36
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L337
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L417+40
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L417+44
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L417+48
	ldr	r1, .L417+52
	ldr	r0, .L417+56
	bl	.L7
	movs	r2, #65
	ldr	r3, .L417+60
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L353
.L409:
	movs	r3, #0
	movs	r2, #24
	ldrsb	r3, [r4, r3]
	add	r1, sp, #8
	strh	r2, [r1, #6]
	cmp	r3, #0
	beq	.L337
.L411:
	ldr	r3, .L417+64
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L417+68
	lsls	r0, r0, #16
	ldr	r3, .L417+72
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	add	r3, sp, #8
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L417+76
	bl	.L7
	b	.L337
.L358:
	movs	r3, #0
	ldr	r4, .L417+36
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	bne	.LCB2649
	b	.L337	@long jump
.LCB2649:
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L417+40
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L417+44
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L417+48
	ldr	r1, .L417+52
	ldr	r0, .L417+56
	bl	.L7
	movs	r2, #65
	ldr	r3, .L417+60
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L361
.L410:
	movs	r2, #0
	movs	r3, #26
	ldrsb	r2, [r4, r2]
	add	r1, sp, #8
	strh	r3, [r1, #6]
	cmp	r2, #0
	bne	.L411
	b	.L337
.L416:
	movs	r3, #0
	ldr	r4, .L417+36
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	bne	.LCB2690
	b	.L337	@long jump
.LCB2690:
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L417+40
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L417+44
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L417+48
	ldr	r1, .L417+80
	ldr	r0, .L417+56
	bl	.L7
	movs	r2, #65
	ldr	r3, .L417+60
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L341
.L408:
	movs	r3, #0
	movs	r2, #25
	ldrsb	r3, [r4, r3]
	add	r1, sp, #8
	strh	r2, [r1, #6]
	cmp	r3, #0
	bne	.L411
	b	.L337
.L361:
	movs	r0, #100
	ldr	r3, .L417+84
	bl	.L7
	b	.L410
.L353:
	movs	r0, #100
	ldr	r3, .L417+84
	bl	.L7
	b	.L409
.L341:
	movs	r0, #100
	ldr	r3, .L417+84
	bl	.L7
	b	.L408
.L418:
	.align	2
.L417:
	.word	GetUnit
	.word	GetUnitSupporterCount
	.word	GetUnitSupporterUnit
	.word	GetUnitSupporterNum
	.word	gBmMapUnit
	.word	GetPidStats
	.word	GetTrap
	.word	SetBallistaOccupied
	.word	GetFreeUnit
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	.LC162
	.word	m4aSongNumStart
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r8
	mov	lr, r9
	push	{r7, lr}
	ldrh	r7, [r0, #2]
	subs	r3, r7, #6
	mov	r8, r3
	movs	r3, #3
	movs	r5, r0
	ldrb	r2, [r0, #1]
	ldr	r4, .L488
	ands	r3, r2
	ldrb	r2, [r0, #5]
	ldr	r0, [r4]
	lsls	r2, r2, #2
	ldrb	r1, [r5, #4]
	ldr	r2, [r2, r0]
	sub	sp, sp, #12
	ldrb	r0, [r2, r1]
	cmp	r3, #1
	bne	.LCB2800
	b	.L482	@long jump
.LCB2800:
	cmp	r3, #2
	beq	.L483
	ldr	r3, .L488+4
	bl	.L7
	subs	r6, r0, #0
	bne	.LCB2807
	b	.L435	@long jump
.LCB2807:
	ldr	r2, [r0]
	adds	r3, r5, #6
	cmp	r2, #0
	bne	.LCB2811
	b	.L435	@long jump
.LCB2811:
.L428:
	mov	r2, r8
	lsrs	r7, r2, #31
	add	r7, r7, r8
	movs	r4, r3
	movs	r5, #0
	asrs	r7, r7, #1
	cmp	r2, #1
	ble	.L420
	ldr	r3, .L488+8
	mov	r8, r3
	b	.L446
.L485:
	cmp	r3, #28
	beq	.L484
.L442:
	ldrb	r2, [r6, r3]
	ldrb	r1, [r4, #1]
	adds	r2, r2, r1
	strb	r2, [r6, r3]
.L444:
	adds	r5, r5, #1
	adds	r4, r4, #2
	cmp	r7, r5
	ble	.L420
.L446:
	ldrb	r3, [r4]
	cmp	r3, #71
	bls	.L485
	cmp	r3, #87
	bls	.L486
	cmp	r3, #88
	bne	.L444
	ldr	r3, .L488+12
	ldrb	r0, [r6, #28]
	bl	.L7
	ldrb	r2, [r4, #1]
	ldrb	r3, [r0, #6]
	adds	r5, r5, #1
	adds	r3, r3, r2
	strb	r3, [r0, #6]
	adds	r4, r4, #2
	cmp	r7, r5
	bgt	.L446
.L420:
	add	sp, sp, #12
	@ sp needed
	pop	{r6, r7}
	mov	r9, r7
	mov	r8, r6
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L486:
	ldr	r3, [r6]
	ldrb	r0, [r3, #4]
	bl	.L15
	ldrb	r3, [r4]
	subs	r3, r3, #72
	ldrb	r2, [r0, r3]
	ldrb	r1, [r4, #1]
	adds	r2, r2, r1
	strb	r2, [r0, r3]
	b	.L444
.L484:
	ldr	r3, .L488+12
	ldrb	r0, [r6, #28]
	bl	.L7
	ldr	r3, .L488+16
	mov	r9, r0
	movs	r0, r6
	bl	.L7
	cmp	r0, #0
	bne	.LCB2899
	b	.L487	@long jump
.LCB2899:
.L443:
	mov	r2, r9
	ldrb	r3, [r6, #16]
	strb	r3, [r2]
	ldrb	r3, [r6, #17]
	strb	r3, [r2, #1]
	ldrb	r3, [r4]
	b	.L442
.L483:
	ldr	r3, .L488+4
	bl	.L7
	subs	r6, r0, #0
	beq	.L430
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L430
	ldr	r3, .L488+20
	bl	.L7
	ldr	r3, .L488+24
	movs	r0, r6
	bl	.L7
	ldrb	r2, [r5, #5]
	ldr	r4, [r4]
	lsls	r2, r2, #2
	ldr	r2, [r2, r4]
	movs	r4, #0
	ldrb	r1, [r5, #4]
	strb	r4, [r2, r1]
	mov	r2, r8
	adds	r3, r5, #6
	subs	r2, r2, r0
	mov	r8, r2
	adds	r3, r3, r0
	b	.L428
.L482:
	ldr	r3, .L488+4
	bl	.L7
	subs	r6, r0, #0
	beq	.L422
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L422
	movs	r1, #0
	str	r1, [r0]
	ldrb	r2, [r5, #5]
	ldr	r4, [r4]
	lsls	r2, r2, #2
	ldr	r2, [r2, r4]
	ldrb	r0, [r5, #4]
	strb	r1, [r2, r0]
	movs	r2, #9
	rsbs	r2, r2, #0
	movs	r3, r5
	mov	r8, r2
	adds	r3, r3, #9
	add	r8, r8, r7
	b	.L428
.L430:
	movs	r3, #0
	ldr	r4, .L488+28
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L420
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L488+32
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L488+36
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L488+40
	ldr	r1, .L488+44
	ldr	r0, .L488+48
	bl	.L7
	movs	r2, #65
	ldr	r3, .L488+52
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L433
.L478:
	movs	r3, #0
	movs	r2, #27
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #6]
	cmp	r3, #0
	bne	.L481
	b	.L420
.L435:
	movs	r3, #0
	ldr	r4, .L488+28
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	bne	.LCB3011
	b	.L420	@long jump
.LCB3011:
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L488+32
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L488+36
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L488+40
	ldr	r1, .L488+44
	ldr	r0, .L488+48
	bl	.L7
	movs	r2, #65
	ldr	r3, .L488+52
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L438
.L479:
	movs	r2, #0
	movs	r3, #29
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	bne	.LCB3043
	b	.L420	@long jump
.LCB3043:
.L481:
	ldr	r3, .L488+56
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L488+60
	lsls	r0, r0, #16
	ldr	r3, .L488+64
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L488+68
	bl	.L7
	b	.L420
.L422:
	movs	r3, #0
	ldr	r4, .L488+28
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	bne	.LCB3072
	b	.L420	@long jump
.LCB3072:
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L488+32
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L488+36
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L488+40
	ldr	r1, .L488+44
	ldr	r0, .L488+48
	bl	.L7
	movs	r2, #65
	ldr	r3, .L488+52
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L425
.L477:
	movs	r2, #0
	movs	r3, #28
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	bne	.L481
	b	.L420
.L487:
	mov	r0, r9
	ldr	r3, .L488+72
	bl	.L7
	b	.L443
.L433:
	movs	r0, #100
	ldr	r3, .L488+76
	bl	.L7
	b	.L478
.L438:
	movs	r0, #100
	ldr	r3, .L488+76
	bl	.L7
	b	.L479
.L425:
	movs	r0, #100
	ldr	r3, .L488+76
	bl	.L7
	b	.L477
.L489:
	.align	2
.L488:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetPidStats
	.word	GetTrap
	.word	GetUnitCurrentHp
	.word	InitUnitsupports
	.word	GetUnitSupporterCount
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	ClearBallistaOccupied
	.word	m4aSongNumStart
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
	ldr	r3, .L540
	movs	r6, r1
	bl	.L7
	mov	r4, sp
	cmp	r0, #0
	beq	.L492
	movs	r2, #8
	mov	r1, sp
	ldr	r3, .L540+4
	bl	.L7
	movs	r2, #11
	ldr	r7, .L540+8
	ldrsb	r2, [r7, r2]
	cmp	r2, #0
	beq	.L492
	movs	r3, #110
	ldrsb	r1, [r6, r3]
	cmp	r1, #0
	beq	.L493
	ldr	r3, [sp, #8]
	lsls	r3, r3, #8
	lsrs	r3, r3, #20
	adds	r3, r3, r1
	movs	r1, #250
	lsls	r1, r1, #4
	cmp	r3, r1
	bgt	.L534
.L494:
	ldr	r1, [r4, #8]
	ldr	r0, .L540+12
	lsls	r3, r3, #20
	lsrs	r3, r3, #8
	ands	r1, r0
	orrs	r3, r1
	str	r3, [r4, #8]
.L493:
	movs	r1, #11
	movs	r3, #192
	ldrsb	r1, [r6, r1]
	tst	r3, r1
	beq	.L495
	ldr	r3, .L540+16
	mov	r8, r3
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	beq	.L496
	cmp	r2, r1
	bne	.LCB3227
	b	.L533	@long jump
.LCB3227:
.L492:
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
.L495:
	movs	r0, #250
	ldrh	r3, [r4, #12]
	lsls	r3, r3, #18
	lsrs	r3, r3, #20
	adds	r3, r3, #1
	lsls	r0, r0, #4
	cmp	r3, r0
	bgt	.L535
.L499:
	lsls	r3, r3, #20
	lsrs	r3, r3, #18
	mov	r8, r3
	ldrh	r0, [r4, #12]
	ldr	r3, .L540+20
	ands	r0, r3
	mov	r3, r8
	orrs	r3, r0
	strh	r3, [r4, #12]
	ldr	r3, .L540+16
	mov	r8, r3
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	beq	.L496
	cmp	r2, r1
	beq	.L533
.L507:
	mov	r3, r8
	ldrb	r3, [r3, #11]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	cmp	r3, r1
	bne	.LCB3285
	b	.L536	@long jump
.LCB3285:
.L508:
	movs	r3, #11
	ldrsb	r3, [r7, r3]
	cmp	r3, r1
	bne	.L492
	mov	r0, r8
	ldr	r3, .L540+24
	bl	.L7
	cmp	r0, #0
	bne	.L492
.L511:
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
	bcs	.L492
	adds	r3, r3, #1
	strb	r3, [r4, #11]
	lsrs	r3, r3, #8
	ands	r3, r1
	bics	r2, r1
	orrs	r2, r3
	strb	r2, [r4, #12]
	b	.L492
.L534:
	movs	r3, r1
	b	.L494
.L535:
	movs	r3, r0
	b	.L499
.L496:
	ldr	r3, .L540+24
	mov	r0, r8
	mov	r9, r3
	bl	.L7
	cmp	r0, #0
	bne	.L537
.L501:
	ldr	r3, .L540+28
	bl	.L7
	cmp	r0, #2
	beq	.L538
	movs	r2, #63
	ldr	r3, .L540+32
	ldrb	r1, [r3, #14]
	ands	r2, r1
	movs	r1, #0
.L504:
	ldrh	r3, [r3, #16]
	lsls	r3, r3, #22
	lsls	r2, r2, #8
	lsrs	r3, r3, #8
	orrs	r3, r2
	ldr	r0, .L540+36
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
	beq	.L539
	mov	r3, r8
	ldr	r3, [r3]
	ldrb	r0, [r3, #4]
.L506:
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
.L502:
	movs	r3, #192
	tst	r3, r1
	beq	.LCB3432
	b	.L492	@long jump
.LCB3432:
	b	.L507
.L533:
	ldr	r3, .L540+24
	mov	r9, r3
.L497:
	movs	r0, r7
	bl	.L14
	cmp	r0, #0
	beq	.L501
	movs	r1, #11
	ldrsb	r1, [r6, r1]
	b	.L502
.L537:
	movs	r1, #11
	movs	r3, #11
	ldrsb	r1, [r6, r1]
	ldrsb	r3, [r7, r3]
	cmp	r3, r1
	bne	.L502
	b	.L497
.L536:
	movs	r0, r7
	ldr	r3, .L540+24
	bl	.L7
	cmp	r0, #0
	bne	.LCB3467
	b	.L511	@long jump
.LCB3467:
	movs	r1, #11
	ldrsb	r1, [r6, r1]
	b	.L508
.L539:
	ldr	r3, [r7]
	ldrb	r0, [r3, #4]
	b	.L506
.L538:
	movs	r2, #63
	ldr	r3, .L540+40
	ldrb	r3, [r3, #17]
	movs	r1, #1
	ands	r2, r3
	ldr	r3, .L540+32
	b	.L504
.L541:
	.align	2
.L540:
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
	@ args = 4, pretend = 0, frame = 88
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r9
	mov	lr, fp
	mov	r7, r10
	mov	r5, r8
	movs	r4, r2
	movs	r2, #63
	mov	r10, r1
	push	{r5, r6, r7, lr}
	ldrb	r3, [r0, #11]
	sub	sp, sp, #92
	bics	r3, r2
	ldr	r2, [sp, #128]
	strb	r3, [r2, #1]
	add	r3, sp, #16
	movs	r6, r0
	mov	r9, r3
	movs	r1, r3
	movs	r2, #36
	ldr	r3, .L596
	mov	r0, r10
	bl	.L7
	mov	r3, r10
	ldrb	r1, [r6, #26]
	ldrb	r3, [r3, #26]
	ldr	r2, [r6, #4]
	subs	r3, r3, r1
	ldrb	r1, [r2, #17]
	subs	r3, r3, r1
	ldr	r1, [r6]
	ldrb	r1, [r1, #19]
	subs	r3, r3, r1
	mov	r1, r9
	strb	r3, [r1, #26]
	mov	r3, r10
	ldrb	r1, [r6, #29]
	ldrb	r3, [r3, #29]
	ldrb	r2, [r2, #18]
	subs	r3, r3, r1
	subs	r3, r3, r2
	mov	r2, r9
	strb	r3, [r2, #29]
	movs	r3, #82
	mov	r2, r10
	ldrsb	r3, [r2, r3]
	cmp	r3, #0
	beq	.L543
	movs	r3, #81
	mov	r1, r10
	ldrb	r3, [r2, r3]
	movs	r2, #72
	adds	r3, r3, #12
	ldrh	r2, [r1, r2]
	lsls	r3, r3, #1
	add	r3, r3, r9
	strh	r2, [r3, #6]
.L543:
	movs	r3, #111
	mov	r2, r10
	ldrsb	r1, [r2, r3]
	cmp	r1, #0
	blt	.L544
	mov	r0, r9
	ldr	r3, .L596+4
	bl	.L7
.L544:
	mov	r1, r10
	mov	r3, r9
	movs	r2, #115
	ldrb	r3, [r3, #18]
	ldrb	r2, [r1, r2]
	adds	r3, r3, r2
	mov	r2, r9
	ldr	r0, [sp, #36]
	strb	r3, [r2, #18]
	movs	r2, r0
	ldr	r3, [r1, #116]
	ldr	r1, .L596+8
	ands	r2, r1
	ands	r1, r3
	adds	r2, r2, r1
	ldr	r1, .L596+12
	eors	r3, r0
	ands	r3, r1
	eors	r3, r2
	str	r3, [sp, #36]
	mov	r1, r10
	mov	r3, r9
	movs	r2, #120
	ldrb	r3, [r3, #24]
	ldrb	r2, [r1, r2]
	adds	r3, r3, r2
	mov	r2, r9
	strb	r3, [r2, #24]
	ldrb	r3, [r2, #25]
	movs	r2, #121
	ldrb	r2, [r1, r2]
	adds	r3, r3, r2
	mov	r2, r9
	mov	r0, r9
	strb	r3, [r2, #25]
	ldr	r3, .L596+16
	bl	.L7
	mov	r0, r10
	ldr	r3, .L596+20
	bl	.L7
	cmp	r0, #0
	ble	.L545
	movs	r3, #80
	mov	r2, r10
	ldrb	r3, [r2, r3]
	add	r3, r3, r9
	adds	r3, r3, #40
	strb	r0, [r3]
.L545:
	mov	r0, r9
	ldr	r3, .L596+24
	bl	.L7
	mov	r3, r9
	mov	r2, r9
	ldr	r3, [r3, #12]
	movs	r1, #2
	orrs	r3, r4
	ldr	r0, [sp, #128]
	str	r3, [r2, #12]
	bl	REW_mallocSize
	cmp	r0, #0
	bne	.LCB3643
	b	.L542	@long jump
.LCB3643:
	ldr	r3, [sp, #128]
	adds	r3, r3, #6
	ldr	r2, [sp, #128]
	mov	fp, r3
	ldrb	r3, [r6, #16]
	strb	r3, [r2, #4]
	ldrb	r3, [r6, #17]
	strb	r3, [r2, #5]
	movs	r3, #0
	mov	r5, r9
	mov	r8, r3
	movs	r4, #0
	b	.L548
.L547:
	adds	r4, r4, #1
	adds	r5, r5, #1
	cmp	r4, #72
	beq	.L594
.L548:
	ldrb	r3, [r5]
	ldrb	r2, [r6, r4]
	subs	r3, r3, r2
	lsls	r3, r3, #24
	lsrs	r7, r3, #24
	cmp	r3, #0
	beq	.L547
	movs	r1, #2
	ldr	r0, [sp, #128]
	bl	REW_mallocSize
	cmp	r0, #0
	beq	.L542
	mov	r3, r8
	lsls	r3, r3, #1
	add	r3, r3, fp
	strb	r4, [r3]
	strb	r7, [r3, #1]
	movs	r3, #1
	mov	ip, r3
	adds	r4, r4, #1
	add	r8, r8, ip
	adds	r5, r5, #1
	cmp	r4, #72
	bne	.L548
.L594:
	mov	r3, r10
	ldr	r3, [r3]
	ldrb	r0, [r3, #4]
	ldr	r3, .L596+28
	bl	.L7
	subs	r7, r0, #0
	beq	.L549
	mov	r1, r10
	mov	r0, sp
	bl	REW_applyBWLChanges
	mov	r3, sp
	subs	r4, r4, #71
	subs	r6, r3, #1
	subs	r7, r7, #1
	b	.L551
.L550:
	adds	r4, r4, #1
	cmp	r4, #17
	beq	.L549
.L551:
	ldrb	r3, [r6, r4]
	ldrb	r2, [r7, r4]
	subs	r3, r3, r2
	lsls	r3, r3, #24
	lsrs	r5, r3, #24
	cmp	r3, #0
	beq	.L550
	movs	r1, #2
	ldr	r0, [sp, #128]
	bl	REW_mallocSize
	cmp	r0, #0
	beq	.L542
	mov	r3, r8
	movs	r2, r4
	lsls	r3, r3, #1
	add	r3, r3, fp
	adds	r2, r2, #71
	strb	r2, [r3]
	strb	r5, [r3, #1]
	movs	r3, #1
	mov	ip, r3
	adds	r4, r4, #1
	add	r8, r8, ip
	cmp	r4, #17
	bne	.L551
.L549:
	mov	r3, r9
	ldrb	r3, [r3, #28]
	cmp	r3, #0
	beq	.L553
	movs	r3, #72
	mov	r2, r10
	ldrh	r0, [r2, r3]
	cmp	r0, #0
	beq	.L553
	ldr	r3, .L596+32
	bl	.L7
	mov	r3, r9
	movs	r4, r0
	ldrb	r0, [r3, #28]
	ldr	r3, .L596+36
	bl	.L7
	ldrb	r3, [r0, #6]
	subs	r3, r4, r3
	lsls	r3, r3, #24
	lsrs	r4, r3, #24
	cmp	r3, #0
	bne	.L595
.L553:
	ldr	r3, .L596+40
	ldr	r5, [r3]
	ldr	r2, .L596+44
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L542
	movs	r0, #3
	movs	r6, #0
	ldr	r1, .L596+48
	ands	r0, r3
	subs	r4, r3, r0
	adds	r4, r4, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r4, #31
	cmp	r1, r4
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L542
	cmp	r0, #0
	beq	.L542
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r5, #2]
.L542:
	add	sp, sp, #92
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
	movs	r1, #2
	ldr	r0, [sp, #128]
	bl	REW_mallocSize
	cmp	r0, #0
	beq	.L542
	mov	r3, r8
	movs	r2, #88
	lsls	r3, r3, #1
	add	r3, r3, fp
	strb	r2, [r3]
	strb	r4, [r3, #1]
	b	.L553
.L597:
	.align	2
.L596:
	.word	CpuSet
	.word	SetUnitStatus
	.word	2139062143
	.word	-2139062144
	.word	UnitCheckStatCaps
	.word	GetBattleUnitUpdatedWeaponExp
	.word	UnitRemoveInvalidItems
	.word	GetPidStats
	.word	GetItemUses
	.word	GetTrap
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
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
	@ args = 4, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r10
	mov	r6, r9
	mov	lr, fp
	mov	r5, r8
	mov	r10, r2
	movs	r2, #192
	movs	r3, #11
	push	{r5, r6, r7, lr}
	movs	r6, r2
	sub	sp, sp, #100
	str	r1, [sp, #4]
	ldrsb	r3, [r0, r3]
	movs	r4, r0
	ands	r6, r3
	tst	r2, r3
	bne	.L599
	ldr	r2, [r0, #4]
	ldrb	r2, [r2, #4]
	cmp	r2, #81
	beq	.LCB3873
	b	.L659	@long jump
.LCB3873:
.L599:
	movs	r2, #63
	bics	r3, r2
	movs	r2, #1
	orrs	r3, r2
	ldr	r2, [sp, #136]
	movs	r1, #5
	movs	r0, r2
	strb	r3, [r2, #1]
	bl	REW_mallocSize
	cmp	r0, #0
	bne	.L660
.L598:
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
.L660:
	ldrb	r2, [r4, #16]
	ldr	r3, [sp, #136]
	strb	r2, [r3, #4]
	ldr	r1, [sp, #136]
	ldrb	r3, [r4, #17]
	ldr	r0, [sp, #136]
	strb	r3, [r1, #5]
	adds	r0, r0, #9
	str	r0, [sp]
	ldr	r0, [r4]
	ldr	r5, [sp, #136]
	ldrb	r0, [r0, #4]
	strb	r0, [r5, #6]
	ldr	r0, [r4, #4]
	ldrb	r0, [r0, #4]
	strb	r0, [r1, #7]
	movs	r0, #11
	movs	r5, #6
	ldrsb	r0, [r4, r0]
	ldr	r6, [r4, #12]
	asrs	r0, r0, #5
	lsrs	r6, r6, #12
	ands	r0, r5
	subs	r5, r5, #5
	ands	r5, r6
	orrs	r0, r5
	ldrb	r5, [r4, #8]
	lsls	r5, r5, #3
	add	r6, sp, #24
	orrs	r0, r5
	adds	r1, r1, #6
	strb	r0, [r1, #2]
	movs	r0, r6
	bl	REW_loadUnit
	movs	r3, #255
	strb	r3, [r6, #9]
	ldrb	r3, [r4, #11]
	strb	r3, [r6, #11]
	ldr	r3, [r4, #60]
	str	r3, [r6, #60]
.L604:
	movs	r5, #0
	movs	r7, #0
	b	.L606
.L605:
	adds	r7, r7, #1
	adds	r6, r6, #1
	cmp	r7, #72
	beq	.L661
.L606:
	ldrb	r2, [r4, r7]
	ldrb	r3, [r6]
	subs	r3, r3, r2
	lsls	r3, r3, #24
	lsrs	r2, r3, #24
	mov	r10, r2
	cmp	r3, #0
	beq	.L605
	movs	r1, #2
	ldr	r0, [sp, #136]
	bl	REW_mallocSize
	cmp	r0, #0
	beq	.L598
	ldr	r2, [sp]
	mov	ip, r2
	mov	r2, r10
	lsls	r3, r5, #1
	add	r3, r3, ip
	strb	r7, [r3]
	adds	r7, r7, #1
	strb	r2, [r3, #1]
	adds	r5, r5, #1
	adds	r6, r6, #1
	cmp	r7, #72
	bne	.L606
.L661:
	ldr	r3, [r4]
	ldrb	r0, [r3, #4]
	ldr	r3, .L663
	bl	.L7
	mov	r9, r0
	cmp	r0, #0
	beq	.L607
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	bl	REW_applyBWLChanges
	movs	r3, #1
	add	r2, sp, #8
	mov	ip, r2
	mov	r8, r3
	subs	r3, r3, #2
	add	r3, r3, ip
	mov	fp, r3
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	ip, r3
	add	r9, r9, ip
	b	.L609
.L608:
	movs	r3, #1
	mov	ip, r3
	add	r8, r8, ip
	mov	r3, r8
	cmp	r3, #17
	beq	.L607
.L609:
	mov	r2, r8
	mov	r3, fp
	mov	r1, r8
	ldrb	r3, [r3, r2]
	mov	r2, r9
	ldrb	r2, [r2, r1]
	subs	r3, r3, r2
	lsls	r3, r3, #24
	lsrs	r6, r3, #24
	cmp	r3, #0
	beq	.L608
	movs	r1, #2
	ldr	r0, [sp, #136]
	bl	REW_mallocSize
	cmp	r0, #0
	bne	.LCB4034
	b	.L598	@long jump
.LCB4034:
	ldr	r2, [sp]
	mov	ip, r2
	mov	r2, r8
	lsls	r3, r5, #1
	add	r3, r3, ip
	adds	r2, r2, #71
	strb	r2, [r3]
	strb	r6, [r3, #1]
	adds	r5, r5, #1
	b	.L608
.L659:
	movs	r3, #2
	ldr	r2, [sp, #136]
	strb	r3, [r2, #1]
	ldr	r3, .L663+4
	bl	.L7
	adds	r1, r0, #2
	lsls	r1, r1, #16
	movs	r7, r0
	lsrs	r1, r1, #16
	ldr	r0, [sp, #136]
	bl	REW_mallocSize
	cmp	r0, #0
	bne	.LCB4061
	b	.L598	@long jump
.LCB4061:
	ldrb	r3, [r4, #16]
	ldr	r2, [sp, #136]
	strb	r3, [r2, #4]
	ldrb	r3, [r4, #17]
	strb	r3, [r2, #5]
	movs	r3, r2
	adds	r3, r3, #6
	mov	r8, r3
	cmp	r7, #0
	ble	.L601
	ldr	r3, .L663+8
	mov	r9, r3
	ldr	r3, .L663+12
	mov	fp, r3
.L603:
	movs	r1, r6
	movs	r0, r4
	bl	.L14
	subs	r5, r0, #0
	beq	.L602
	ldr	r3, [r4]
	ldrb	r1, [r3, #4]
	bl	.L419
	mov	r2, r8
	adds	r5, r5, r0
	adds	r5, r5, #50
	ldrb	r3, [r5]
	strb	r3, [r2, r6]
.L602:
	adds	r6, r6, #1
	cmp	r7, r6
	bne	.L603
.L601:
	movs	r3, r7
	add	r6, sp, #24
	add	r3, r3, r8
	str	r3, [sp]
	ldr	r2, .L663+16
	ldr	r3, .L663+20
	movs	r1, r6
	movs	r0, r4
	bl	.L7
	mov	r2, r10
	ldr	r3, [r6, #12]
	orrs	r2, r3
	movs	r3, r2
	ldr	r2, .L663+24
	ands	r3, r2
	str	r3, [r6, #12]
	movs	r3, #0
	strb	r3, [r6, #28]
	b	.L604
.L607:
	ldrb	r3, [r4, #28]
	cmp	r3, #0
	beq	.L611
	movs	r3, #72
	ldr	r2, [sp, #4]
	ldrh	r0, [r2, r3]
	cmp	r0, #0
	bne	.L662
.L611:
	ldr	r3, .L663+28
	ldr	r5, [r3]
	ldr	r2, .L663+32
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	bne	.LCB4135
	b	.L598	@long jump
.LCB4135:
	movs	r0, #3
	movs	r6, #0
	ldr	r1, .L663+36
	ands	r0, r3
	subs	r4, r3, r0
	adds	r4, r4, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r4, #31
	cmp	r1, r4
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	bne	.LCB4152
	b	.L598	@long jump
.LCB4152:
	cmp	r0, #0
	bne	.LCB4157
	b	.L598	@long jump
.LCB4157:
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r5, #2]
	b	.L598
.L662:
	ldr	r3, .L663+40
	bl	.L7
	mov	r8, r0
	ldr	r3, .L663+44
	ldrb	r0, [r4, #28]
	bl	.L7
	mov	r2, r8
	ldrb	r3, [r0, #6]
	subs	r3, r2, r3
	lsls	r3, r3, #24
	lsrs	r4, r3, #24
	cmp	r3, #0
	beq	.L611
	movs	r1, #2
	ldr	r0, [sp, #136]
	bl	REW_mallocSize
	cmp	r0, #0
	bne	.LCB4184
	b	.L598	@long jump
.LCB4184:
	ldr	r3, [sp]
	lsls	r5, r5, #1
	adds	r7, r3, r5
	movs	r3, #88
	strb	r4, [r7, #1]
	strb	r3, [r7]
	b	.L611
.L664:
	.align	2
.L663:
	.word	GetPidStats
	.word	GetUnitSupporterCount
	.word	GetUnitSupporterUnit
	.word	GetUnitSupporterNum
	.word	67108882
	.word	CpuSet
	.word	-2049
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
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
	mov	lr, r10
	mov	r7, r9
	mov	r6, r8
	movs	r0, #11
	push	{r6, r7, lr}
	ldr	r3, .L686
	ldr	r7, [r3]
	mov	r8, r3
	ldr	r3, .L686+4
	ldr	r5, .L686+8
	sub	sp, sp, #8
	ldrsb	r0, [r3, r0]
	mov	r9, r3
	bl	.L11
	movs	r4, r0
	movs	r0, #11
	ldr	r6, .L686+12
	ldrsb	r0, [r6, r0]
	bl	.L11
	movs	r5, r0
	movs	r0, #0
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	beq	.L665
	movs	r2, #2
	mov	r3, r9
	strb	r2, [r0]
	movs	r2, #19
	ldrsb	r2, [r3, r2]
	cmp	r2, #0
	beq	.L685
	str	r0, [sp]
	movs	r3, r7
	movs	r2, #3
	mov	r1, r9
	movs	r0, r4
	bl	REW_storeCombatData
.L669:
	movs	r0, #0
	bl	REW_mallocNewRewindEntry
	subs	r4, r0, #0
	beq	.L665
	cmp	r5, #0
	beq	.L671
	movs	r3, #2
	strb	r3, [r0]
	movs	r3, #19
	ldrsb	r3, [r6, r3]
	str	r0, [sp]
	cmp	r3, #0
	bne	.L672
	movs	r3, r7
	movs	r2, #5
	movs	r1, r6
	movs	r0, r5
	bl	REW_storeCombatDataDead
.L665:
	add	sp, sp, #8
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L685:
	movs	r3, #1
	mov	r10, r3
	ldr	r2, [r4, #12]
	bics	r2, r3
	str	r2, [r4, #12]
	movs	r3, r7
	movs	r2, #7
	str	r0, [sp]
	mov	r1, r9
	movs	r0, r4
	bl	REW_storeCombatDataDead
	mov	r2, r10
	ldr	r3, [r4, #12]
	orrs	r3, r2
	str	r3, [r4, #12]
	b	.L669
.L672:
	movs	r3, r7
	movs	r2, #0
	movs	r1, r6
	movs	r0, r5
	bl	REW_storeCombatData
	b	.L665
.L671:
	movs	r1, #17
	movs	r0, #16
	ldrsb	r1, [r6, r1]
	ldr	r3, .L686+16
	ldrsb	r0, [r6, r0]
	bl	.L7
	movs	r3, #65
	strh	r3, [r4]
	movs	r3, #17
	ldr	r2, .L686+20
	ldr	r1, [r2]
	movs	r2, #16
	ldrsb	r3, [r6, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r6, r2]
	ldr	r3, [r3, r1]
	ldrb	r3, [r3, r2]
	subs	r3, r3, #51
	rsbs	r2, r3, #0
	adcs	r3, r3, r2
	movs	r5, r0
	movs	r1, #4
	movs	r0, r4
	strb	r3, [r4, #1]
	bl	REW_mallocSize
	cmp	r0, #0
	beq	.L665
	ldrb	r3, [r5]
	strb	r3, [r4, #4]
	ldrb	r3, [r5, #1]
	strb	r3, [r4, #5]
	ldrb	r3, [r5, #2]
	strb	r3, [r4, #6]
	ldrb	r2, [r5, #3]
	ldrb	r3, [r6, #19]
	subs	r3, r3, r2
	strb	r3, [r4, #7]
	mov	r3, r8
	ldr	r5, [r3]
	ldr	r2, .L686+24
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L665
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L686+28
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L665
	cmp	r4, #0
	beq	.L665
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L665
.L687:
	.align	2
.L686:
	.word	REW_curSequence
	.word	gBattleActor
	.word	GetUnit
	.word	gBattleTarget
	.word	GetTrapAt
	.word	gBmMapTerrain
	.word	65535
	.word	REW_curSequenceMaxSize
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L715
	push	{r4, r5, r6, r7, lr}
	mov	lr, r10
	mov	r10, r2
	mov	r7, r9
	mov	r6, r8
	mov	r1, r10
	push	{r6, r7, lr}
	ldrb	r3, [r0, #1]
	lsls	r2, r3, #6
	sub	sp, sp, #8
	movs	r5, r0
	strb	r2, [r1, #15]
	lsls	r3, r3, #27
	bpl	.L689
	ldrh	r3, [r1, #16]
	subs	r3, r3, #1
	strh	r3, [r1, #16]
.L689:
	ldrh	r3, [r5, #2]
	cmp	r3, #4
	bls	.L688
	ldr	r3, .L715+4
	movs	r6, #4
	mov	r8, r3
	movs	r3, #2
	rsbs	r6, r6, #0
	mov	r9, r3
	ldr	r7, .L715+8
	adds	r4, r5, #4
	subs	r6, r6, r5
	b	.L697
.L714:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L692
	mov	r2, r9
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
	ldrh	r3, [r5, #2]
	adds	r4, r4, #2
	subs	r3, r3, #4
	adds	r2, r6, r4
	cmp	r3, r2
	ble	.L688
.L697:
	mov	r2, r8
	ldrb	r3, [r4, #1]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldrb	r2, [r4]
	ldr	r3, [r3, r1]
	ldrb	r0, [r3, r2]
	bl	.L12
	cmp	r0, #0
	bne	.L714
.L692:
	movs	r3, #0
	ldr	r4, .L715+12
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L688
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L715+16
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L715+20
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L715+24
	ldr	r1, .L715+28
	ldr	r0, .L715+32
	bl	.L7
	movs	r3, #65
	mov	r2, r10
	ldrb	r3, [r2, r3]
	lsls	r3, r3, #30
	bpl	.L695
.L713:
	movs	r3, #0
	movs	r2, #30
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #6]
	cmp	r3, #0
	beq	.L688
	ldr	r3, .L715+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L715+40
	lsls	r0, r0, #16
	ldr	r3, .L715+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r0, r3, #6
	adds	r1, r4, r1
	ldr	r3, .L715+48
	bl	.L7
.L688:
	add	sp, sp, #8
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L695:
	movs	r0, #100
	ldr	r3, .L715+52
	bl	.L7
	b	.L713
.L716:
	.align	2
.L715:
	.word	gPlaySt
	.word	gBmMapUnit
	.word	GetUnit
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r10
	mov	r7, r9
	mov	r6, r8
	ldr	r2, .L744
	movs	r1, #63
	mov	r10, r2
	push	{r6, r7, lr}
	ldrb	r3, [r0, #1]
	lsls	r2, r3, #4
	bics	r2, r1
	mov	r1, r10
	sub	sp, sp, #8
	movs	r5, r0
	strb	r2, [r1, #15]
	lsls	r3, r3, #27
	bpl	.L718
	ldrh	r3, [r1, #16]
	adds	r3, r3, #1
	strh	r3, [r1, #16]
.L718:
	ldrh	r3, [r5, #2]
	cmp	r3, #4
	bls	.L717
	ldr	r3, .L744+4
	movs	r6, #4
	mov	r8, r3
	movs	r3, #66
	rsbs	r6, r6, #0
	mov	r9, r3
	ldr	r7, .L744+8
	adds	r4, r5, #4
	subs	r6, r6, r5
	b	.L726
.L743:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L721
	mov	r2, r9
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
	ldrh	r3, [r5, #2]
	adds	r4, r4, #2
	subs	r3, r3, #4
	adds	r2, r6, r4
	cmp	r3, r2
	ble	.L717
.L726:
	mov	r2, r8
	ldrb	r3, [r4, #1]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldrb	r2, [r4]
	ldr	r3, [r3, r1]
	ldrb	r0, [r3, r2]
	bl	.L12
	cmp	r0, #0
	bne	.L743
.L721:
	movs	r3, #0
	ldr	r4, .L744+12
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L717
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L744+16
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L744+20
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L744+24
	ldr	r1, .L744+28
	ldr	r0, .L744+32
	bl	.L7
	movs	r3, #65
	mov	r2, r10
	ldrb	r3, [r2, r3]
	lsls	r3, r3, #30
	bpl	.L724
.L742:
	movs	r3, #0
	movs	r2, #31
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #6]
	cmp	r3, #0
	beq	.L717
	ldr	r3, .L744+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L744+40
	lsls	r0, r0, #16
	ldr	r3, .L744+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r0, r3, #6
	adds	r1, r4, r1
	ldr	r3, .L744+48
	bl	.L7
.L717:
	add	sp, sp, #8
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L724:
	movs	r0, #100
	ldr	r3, .L744+52
	bl	.L7
	b	.L742
.L745:
	.align	2
.L744:
	.word	gPlaySt
	.word	gBmMapUnit
	.word	GetUnit
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	beq	.L749
	cmp	r0, #128
	bne	.L751
	movs	r0, #64
	movs	r5, #64
.L747:
	ldr	r3, .L752
	bl	.L7
	cmp	r0, #0
	bne	.L748
	movs	r3, #1
	strb	r3, [r4]
.L748:
	@ sp needed
	movs	r0, r5
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
.L751:
	ldrb	r3, [r1]
	adds	r3, r3, #1
	movs	r0, #0
	movs	r5, #0
	strb	r3, [r1]
	b	.L747
.L749:
	movs	r0, #128
	movs	r5, #128
	b	.L747
.L753:
	.align	2
.L752:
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
	mov	r6, r8
	mov	lr, r10
	mov	r7, r9
	push	{r6, r7, lr}
	ldr	r6, .L804
	ldrb	r3, [r6, #15]
	sub	sp, sp, #8
	cmp	r3, #0
	bne	.LCB4805
	b	.L755	@long jump
.LCB4805:
	cmp	r3, #128
	bne	.L801
	ldr	r3, .L804+4
	movs	r0, #64
	bl	.L7
	rsbs	r4, r0, #0
	adcs	r4, r4, r0
	movs	r0, #0
	bl	REW_mallocNewRewindEntry
	mov	r9, r0
	cmp	r0, #0
	beq	.L754
	movs	r3, #64
	mov	r2, r9
	strb	r3, [r2]
	movs	r2, #4
	ldrb	r0, [r6, #15]
	lsrs	r3, r0, #6
	orrs	r3, r2
	mov	r2, r9
	strb	r3, [r2, #1]
.L760:
	cmp	r4, #0
	beq	.L761
.L767:
	mov	r3, r9
	movs	r2, #32
	ldrb	r3, [r3, #1]
	orrs	r3, r2
	mov	r2, r9
	strb	r3, [r2, #1]
.L761:
	movs	r3, #0
	mov	r10, r3
	adds	r3, r3, #2
	movs	r5, #1
	mov	r8, r3
	ldr	r7, .L804+8
	b	.L766
.L762:
	adds	r5, r5, #1
	cmp	r5, #64
	beq	.L802
.L764:
	ldrb	r0, [r6, #15]
.L766:
	adds	r0, r0, r5
	bl	.L12
	subs	r4, r0, #0
	beq	.L762
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L762
	mov	r2, r8
	ldr	r3, [r0, #12]
	tst	r3, r2
	beq	.L762
	movs	r1, #2
	mov	r0, r9
	bl	REW_mallocSize
	cmp	r0, #0
	beq	.L754
	mov	r3, r10
	lsls	r3, r3, #1
	ldrb	r2, [r4, #16]
	adds	r3, r3, #4
	add	r3, r3, r9
	strb	r2, [r3]
	ldrb	r2, [r4, #17]
	strb	r2, [r3, #1]
	movs	r3, #1
	mov	ip, r3
	adds	r5, r5, #1
	add	r10, r10, ip
	cmp	r5, #64
	bne	.L764
.L802:
	ldr	r3, .L804+12
	ldr	r5, [r3]
	ldr	r2, .L804+16
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L754
	movs	r0, #3
	movs	r6, #0
	ldr	r1, .L804+20
	ands	r0, r3
	subs	r4, r3, r0
	adds	r4, r4, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r4, #31
	cmp	r1, r4
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L754
	cmp	r0, #0
	bne	.L803
.L754:
	add	sp, sp, #8
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L801:
	ldr	r3, .L804+4
	movs	r0, #0
	bl	.L7
	movs	r4, r0
	movs	r0, #0
	bl	REW_mallocNewRewindEntry
	mov	r9, r0
	cmp	r0, #0
	beq	.L754
	movs	r3, #64
	mov	r2, r9
	strb	r3, [r2]
	movs	r2, #16
	ldrb	r0, [r6, #15]
	lsrs	r3, r0, #6
	orrs	r3, r2
	mov	r2, r9
	strb	r3, [r2, #1]
	cmp	r4, #0
	bne	.L761
	b	.L767
.L755:
	ldr	r3, .L804+4
	movs	r0, #128
	bl	.L7
	rsbs	r4, r0, #0
	adcs	r4, r4, r0
	movs	r0, #0
	bl	REW_mallocNewRewindEntry
	mov	r9, r0
	cmp	r0, #0
	beq	.L754
	movs	r3, #64
	movs	r2, #8
	strb	r3, [r0]
	ldrb	r0, [r6, #15]
	lsrs	r3, r0, #6
	orrs	r3, r2
	mov	r2, r9
	strb	r3, [r2, #1]
	b	.L760
.L803:
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r5, #2]
	b	.L754
.L805:
	.align	2
.L804:
	.word	gPlaySt
	.word	GetPhaseAbleUnitCount
	.word	GetUnit
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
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
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, fp
	mov	r7, r10
	mov	r6, r9
	mov	r5, r8
	push	{r5, r6, r7, lr}
	ldr	r3, .L853
	ldrh	r2, [r3, #16]
	sub	sp, sp, #44
	cmp	r2, #1
	bne	.LCB5016
	b	.L806	@long jump
.LCB5016:
	ldrb	r3, [r3, #20]
	cmp	r3, #127
	bls	.LCB5019
	b	.L806	@long jump
.LCB5019:
	movs	r3, #1
	mov	fp, r3
	ldr	r3, .L853+4
	mov	r9, r3
	ldr	r3, .L853+8
	str	r3, [sp, #8]
	ldr	r3, .L853+12
	str	r3, [sp, #24]
	ldr	r3, .L853+16
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	mov	r6, fp
	mov	r10, r9
	str	r3, [sp, #36]
	b	.L820
.L819:
	adds	r6, r6, #1
	cmp	r6, #64
	bne	.LCB5040
	b	.L806	@long jump
.LCB5040:
.L820:
	movs	r0, r6
	bl	.L13
	subs	r4, r0, #0
	beq	.L819
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L819
	ldr	r3, [r0, #12]
	ldr	r7, .L853+20
	tst	r3, r7
	bne	.L819
	ldr	r3, [sp, #8]
	bl	.L7
	cmp	r0, #4
	bgt	.L819
	movs	r0, r4
	ldr	r3, .L853+24
	bl	.L7
	mov	fp, r0
	cmp	r0, #0
	ble	.L819
	movs	r3, #0
	str	r3, [sp, #12]
	str	r3, [sp, #16]
	ldr	r3, .L853+28
	mov	r8, r3
	movs	r3, #192
	str	r6, [sp, #20]
	movs	r5, #0
	mov	r9, r3
	mov	r6, r8
	b	.L816
.L852:
	cmp	r3, #1
	bne	.L811
	ldr	r3, [r4, #12]
	orrs	r1, r3
	lsls	r1, r1, #26
	bpl	.L814
.L811:
	adds	r5, r5, #1
	cmp	fp, r5
	beq	.L851
.L816:
	movs	r1, r5
	movs	r0, r4
	bl	.L16
	cmp	r0, #0
	beq	.L811
	ldr	r1, [r0, #12]
	tst	r1, r7
	bne	.L811
	movs	r3, #11
	ldrsb	r3, [r0, r3]
	mov	ip, r3
	mov	r3, r9
	mov	r2, ip
	tst	r3, r2
	bne	.L811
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
	bne	.L852
	ldrb	r3, [r4, #27]
	cmp	ip, r3
	bne	.L811
.L814:
	ldr	r3, [sp, #8]
	bl	.L7
	cmp	r0, #4
	bgt	.L811
	movs	r3, #50
	mov	r8, r3
	add	r8, r8, r4
	mov	r3, r8
	ldrb	r3, [r3, r5]
	ldr	r2, [sp, #24]
	movs	r1, r5
	movs	r0, r4
	str	r3, [sp, #4]
	bl	.L855
	mov	r2, r8
	ldr	r3, [sp, #4]
	ldrb	r2, [r2, r5]
	mov	r8, r2
	cmp	r3, r2
	beq	.L811
	ldr	r3, [sp, #12]
	cmp	r3, #0
	bne	.L815
	movs	r0, #2
	bl	REW_mallocNewRewindEntry
	str	r0, [sp, #28]
	cmp	r0, #0
	beq	.L806
	movs	r3, #66
	strh	r3, [r0]
	adds	r3, r0, #6
	str	r3, [sp, #32]
	ldrh	r3, [r4, #16]
	strh	r3, [r0, #4]
.L815:
	movs	r1, #2
	ldr	r0, [sp, #28]
	bl	REW_mallocSize
	str	r0, [sp, #12]
	cmp	r0, #0
	beq	.L806
	ldr	r3, [sp, #32]
	mov	ip, r3
	movs	r3, r5
	ldr	r1, [sp, #16]
	lsls	r2, r1, #1
	add	r2, r2, ip
	adds	r3, r3, #50
	strb	r3, [r2]
	mov	r3, r8
	ldr	r0, [sp, #4]
	subs	r3, r3, r0
	strb	r3, [r2, #1]
	adds	r5, r5, #1
	adds	r3, r1, #1
	str	r3, [sp, #16]
	cmp	fp, r5
	bne	.L816
.L851:
	ldr	r3, [sp, #12]
	ldr	r6, [sp, #20]
	cmp	r3, #0
	bne	.LCB5204
	b	.L819	@long jump
.LCB5204:
	ldr	r3, .L853+32
	ldr	r1, [r3]
	ldr	r2, .L853+36
	ldrh	r3, [r1, #2]
	cmp	r3, r2
	bne	.LCB5210
	b	.L819	@long jump
.LCB5210:
	movs	r0, #3
	ands	r0, r3
	ldr	r7, [sp, #36]
	subs	r4, r3, r0
	adds	r4, r4, #4
	lsrs	r2, r4, #31
	asrs	r5, r7, #31
	cmp	r7, r4
	adcs	r2, r2, r5
	lsls	r2, r2, #24
	bne	.LCB5225
	b	.L819	@long jump
.LCB5225:
	cmp	r0, #0
	bne	.LCB5230
	b	.L819	@long jump
.LCB5230:
	adds	r3, r3, #4
	subs	r3, r3, r0
	adds	r6, r6, #1
	strh	r3, [r1, #2]
	cmp	r6, #64
	beq	.LCB5236
	b	.L820	@long jump
.LCB5236:
.L806:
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
.L854:
	.align	2
.L853:
	.word	gPlaySt
	.word	GetUnit
	.word	GetUnitTotalSupportLevel
	.word	UnitGainSupportExp
	.word	REW_curSequenceMaxSize
	.word	65548
	.word	GetUnitSupporterCount
	.word	GetUnitSupporterUnit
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
	ldr	r3, .L867
	ldr	r4, [r3]
	movs	r3, #0
	push	{r6, r7, lr}
	ldr	r5, .L867+4
	sub	sp, sp, #8
	ldrb	r6, [r5, #15]
	movs	r1, r4
	str	r3, [sp, #4]
	ldr	r2, .L867+8
	ldr	r3, .L867+12
	add	r0, sp, #4
	bl	.L7
	ldrb	r5, [r5, #15]
	adds	r6, r6, #64
	adds	r5, r5, #1
	cmp	r6, r5
	ble	.L857
	lsls	r3, r5, #3
	adds	r4, r4, r3
	ldr	r3, .L867+16
	mov	r9, r3
	movs	r3, #19
	mov	r10, r3
	adds	r3, r3, #29
	mov	r8, r3
	movs	r7, #49
.L859:
	movs	r0, r5
	bl	.L14
	cmp	r0, #0
	beq	.L858
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L858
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
.L858:
	adds	r5, r5, #1
	adds	r4, r4, #8
	cmp	r6, r5
	bgt	.L859
.L857:
	ldr	r3, .L867+20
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
.L868:
	.align	2
.L867:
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
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r10
	mov	r6, r9
	mov	r5, r8
	mov	lr, fp
	push	{r5, r6, r7, lr}
	movs	r7, #63
	mov	r9, r7
	ldr	r3, .L902
	ldr	r3, [r3]
	sub	sp, sp, #28
	str	r3, [sp, #16]
	ldr	r3, .L902+4
	ldrb	r5, [r3, #15]
	ldr	r3, .L902+8
	str	r3, [sp, #8]
	ldr	r3, .L902+12
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
	str	r3, [sp, #20]
	adds	r5, r5, #1
.L877:
	ldr	r3, [sp, #8]
	movs	r0, r5
	bl	.L7
	subs	r3, r0, #0
	beq	.L870
	ldr	r2, [r0]
	cmp	r2, #0
	beq	.L870
	ldr	r1, [sp, #16]
	lsls	r2, r5, #3
	adds	r4, r1, r2
	adds	r1, r1, #8
	mov	r10, r1
	add	r10, r10, r2
	movs	r2, #0
	movs	r1, r5
	mov	r8, r2
	adds	r2, r2, #63
	bics	r1, r2
	mov	r2, r10
	movs	r0, #0
	mov	r10, r3
	str	r1, [sp, #4]
	str	r5, [sp, #12]
	str	r2, [sp]
.L874:
	mov	r2, r10
	ldrb	r3, [r4]
	ldrb	r7, [r4, #1]
	ldrb	r5, [r2, r3]
	cmp	r5, r7
	beq	.L871
	cmp	r0, #0
	bne	.L872
	adds	r0, r0, #2
	bl	REW_mallocNewRewindEntry
	subs	r6, r0, #0
	beq	.L869
	movs	r3, #66
	strb	r3, [r0]
	ldr	r3, [sp, #4]
	strb	r3, [r0, #1]
	mov	r3, r10
	ldrh	r3, [r3, #16]
	strh	r3, [r0, #4]
	adds	r3, r0, #6
	mov	fp, r3
.L872:
	movs	r1, #2
	movs	r0, r6
	bl	REW_mallocSize
	cmp	r0, #0
	beq	.L869
	mov	r3, r8
	ldrb	r2, [r4]
	lsls	r3, r3, #1
	add	r3, r3, fp
	subs	r5, r5, r7
	strb	r2, [r3]
	strb	r5, [r3, #1]
	movs	r3, #1
	mov	ip, r3
	add	r8, r8, ip
.L871:
	ldr	r3, [sp]
	adds	r4, r4, #2
	cmp	r4, r3
	bne	.L874
	ldr	r5, [sp, #12]
	cmp	r0, #0
	bne	.L901
.L870:
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	ip, r3
	add	r9, r9, ip
	mov	r3, r9
	adds	r5, r5, #1
	cmp	r3, #0
	bne	.L877
.L869:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L901:
	ldr	r3, .L902+16
	ldr	r3, [r3]
	ldr	r2, .L902+20
	mov	ip, r3
	ldrh	r3, [r3, #2]
	cmp	r3, r2
	beq	.L870
	movs	r0, #3
	ands	r0, r3
	ldr	r1, [sp, #20]
	subs	r4, r3, r0
	adds	r4, r4, #4
	lsrs	r2, r4, #31
	asrs	r7, r1, #31
	cmp	r1, r4
	adcs	r2, r2, r7
	lsls	r2, r2, #24
	beq	.L870
	cmp	r0, #0
	beq	.L870
	mov	r2, ip
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r2, #2]
	b	.L870
.L903:
	.align	2
.L902:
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r2, .L924
	ldrb	r3, [r0, #5]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrb	r2, [r0, #4]
	movs	r5, r0
	sub	sp, sp, #12
	ldrb	r0, [r3, r2]
	ldr	r3, .L924+4
	bl	.L7
	subs	r4, r0, #0
	beq	.L905
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L905
	movs	r2, #2
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
	ldrb	r3, [r5, #1]
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r0, r3
	ldrh	r0, [r3, #6]
	ldr	r3, .L924+8
	bl	.L7
	lsls	r0, r0, #28
	bpl	.L923
.L911:
	ldrb	r1, [r5, #5]
	ldr	r3, .L924+12
	ldrb	r0, [r5, #4]
	bl	.L7
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L924+16
	lsrs	r0, r0, #16
	bl	.L7
.L904:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5}
	pop	{r0}
	bx	r0
.L923:
	ldrb	r3, [r5, #1]
	lsls	r3, r3, #1
	adds	r4, r4, r3
	ldrh	r3, [r4, #30]
	adds	r3, r3, #1
	adds	r3, r3, #255
	strh	r3, [r4, #30]
	b	.L911
.L905:
	movs	r3, #0
	ldr	r4, .L924+20
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L904
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L924+24
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L924+28
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L924+32
	ldr	r1, .L924+36
	ldr	r0, .L924+40
	bl	.L7
	movs	r2, #65
	ldr	r3, .L924+44
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L908
.L922:
	movs	r2, #0
	movs	r3, #1
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L904
	ldr	r3, .L924+48
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L924+52
	lsls	r0, r0, #16
	ldr	r3, .L924+56
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L924+60
	bl	.L7
	b	.L904
.L908:
	movs	r0, #100
	ldr	r3, .L924+64
	bl	.L7
	b	.L922
.L925:
	.align	2
.L924:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetItemAttributes
	.word	GetMapChangeIdAt
	.word	UntriggerMapChange
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r2, .L946
	ldrb	r3, [r0, #5]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrb	r2, [r0, #4]
	movs	r5, r0
	sub	sp, sp, #12
	ldrb	r0, [r3, r2]
	ldr	r3, .L946+4
	bl	.L7
	subs	r4, r0, #0
	beq	.L927
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L927
	movs	r2, #2
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
	ldrb	r3, [r5, #1]
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r0, r3
	ldrh	r0, [r3, #6]
	ldr	r3, .L946+8
	bl	.L7
	lsls	r0, r0, #28
	bpl	.L945
.L933:
	ldrb	r1, [r5, #5]
	ldr	r3, .L946+12
	ldrb	r0, [r5, #4]
	bl	.L7
	lsls	r0, r0, #16
	movs	r2, #0
	movs	r1, #0
	ldr	r3, .L946+16
	lsrs	r0, r0, #16
	bl	.L7
.L926:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5}
	pop	{r0}
	bx	r0
.L945:
	ldrb	r3, [r5, #1]
	lsls	r3, r3, #1
	adds	r4, r4, r3
	ldrh	r3, [r4, #30]
	subs	r3, r3, #1
	subs	r3, r3, #255
	strh	r3, [r4, #30]
	b	.L933
.L927:
	movs	r3, #0
	ldr	r4, .L946+20
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L926
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L946+24
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L946+28
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L946+32
	ldr	r1, .L946+36
	ldr	r0, .L946+40
	bl	.L7
	movs	r2, #65
	ldr	r3, .L946+44
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L930
.L944:
	movs	r2, #0
	movs	r3, #2
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L926
	ldr	r3, .L946+48
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L946+52
	lsls	r0, r0, #16
	ldr	r3, .L946+56
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L946+60
	bl	.L7
	b	.L926
.L930:
	movs	r0, #100
	ldr	r3, .L946+64
	bl	.L7
	b	.L944
.L947:
	.align	2
.L946:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetItemAttributes
	.word	GetMapChangeIdAt
	.word	TriggerMapChanges
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	push	{r4, r5, r6, lr}
	movs	r3, #0
	movs	r5, #4
	cmp	r5, r0
	adcs	r3, r3, r3
	movs	r4, r0
	rsbs	r3, r3, #0
	movs	r0, #2
	ands	r4, r3
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	beq	.L948
	movs	r3, #20
	strb	r4, [r0, #1]
	strb	r3, [r0]
	ldr	r3, .L961
	ldr	r3, [r3]
	ldrh	r3, [r3, #16]
	strh	r3, [r0, #4]
	ldr	r3, .L961+4
	ldr	r0, [r3]
	ldr	r2, .L961+8
	ldrh	r3, [r0, #2]
	cmp	r3, r2
	beq	.L948
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L961+12
	ands	r4, r3
	subs	r5, r5, r4
	adds	r5, r5, r3
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r5, #31
	cmp	r1, r5
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L948
	cmp	r4, #0
	bne	.L960
.L948:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L960:
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r0, #2]
	b	.L948
.L962:
	.align	2
.L961:
	.word	gActiveUnit
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L980
	ldrb	r3, [r0, #5]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrb	r2, [r0, #4]
	sub	sp, sp, #8
	ldrb	r0, [r3, r2]
	ldr	r3, .L980+4
	bl	.L7
	cmp	r0, #0
	beq	.L964
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L964
	movs	r2, #66
	ldr	r3, [r0, #12]
	bics	r3, r2
	str	r3, [r0, #12]
.L963:
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L964:
	movs	r3, #0
	ldr	r4, .L980+8
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L963
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L980+12
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L980+16
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L980+20
	ldr	r1, .L980+24
	ldr	r0, .L980+28
	bl	.L7
	movs	r2, #65
	ldr	r3, .L980+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L967
.L979:
	movs	r2, #0
	movs	r3, #3
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L963
	ldr	r3, .L980+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L980+40
	lsls	r0, r0, #16
	ldr	r3, .L980+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L980+48
	bl	.L7
	b	.L963
.L967:
	movs	r0, #100
	ldr	r3, .L980+52
	bl	.L7
	b	.L979
.L981:
	.align	2
.L980:
	.word	gBmMapUnit
	.word	GetUnit
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L999
	ldrb	r3, [r0, #5]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrb	r2, [r0, #4]
	sub	sp, sp, #8
	ldrb	r0, [r3, r2]
	ldr	r3, .L999+4
	bl	.L7
	cmp	r0, #0
	beq	.L983
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L983
	movs	r2, #66
	ldr	r3, [r0, #12]
	orrs	r3, r2
	str	r3, [r0, #12]
.L982:
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L983:
	movs	r3, #0
	ldr	r4, .L999+8
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L982
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L999+12
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L999+16
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L999+20
	ldr	r1, .L999+24
	ldr	r0, .L999+28
	bl	.L7
	movs	r2, #65
	ldr	r3, .L999+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L986
.L998:
	movs	r2, #0
	movs	r3, #4
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L982
	ldr	r3, .L999+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L999+40
	lsls	r0, r0, #16
	ldr	r3, .L999+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L999+48
	bl	.L7
	b	.L982
.L986:
	movs	r0, #100
	ldr	r3, .L999+52
	bl	.L7
	b	.L998
.L1000:
	.align	2
.L999:
	.word	gBmMapUnit
	.word	GetUnit
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	ldr	r6, .L1028
	movs	r5, r0
	ldr	r0, [r6]
	ldrh	r2, [r0, #2]
	mov	r8, r1
	cmp	r2, #0
	beq	.L1002
	movs	r1, #3
	ldr	r7, .L1028+4
	adds	r3, r0, #4
	adds	r0, r0, r2
.L1003:
	subs	r2, r3, #0
	beq	.L1002
.L1008:
	ldrb	r3, [r2]
	ldrsb	r3, [r7, r3]
	cmp	r3, #0
	bne	.L1001
	movs	r4, r1
	ldrh	r3, [r2, #2]
	ands	r4, r3
	tst	r1, r3
	beq	.L1006
	adds	r3, r3, #4
	subs	r3, r3, r4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1006:
	adds	r2, r2, r3
	movs	r3, #0
	cmp	r2, r0
	bcs	.L1003
	cmp	r2, #0
	bne	.L1008
.L1002:
	movs	r0, #2
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	beq	.L1001
	movs	r3, #1
	strb	r3, [r0]
	mov	r3, r8
	strb	r5, [r0, #4]
	strb	r3, [r0, #5]
	ldr	r5, [r6]
	ldr	r2, .L1028+8
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L1001
	movs	r0, #3
	movs	r6, #0
	ldr	r1, .L1028+12
	ands	r0, r3
	subs	r4, r3, r0
	adds	r4, r4, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r4, #31
	cmp	r1, r4
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L1001
	cmp	r0, #0
	bne	.L1027
.L1001:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1027:
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r5, #2]
	b	.L1001
.L1029:
	.align	2
.L1028:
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
	ldr	r3, .L1038
	ldrb	r0, [r0, #1]
	bl	.L7
	cmp	r0, #0
	beq	.L1030
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1030
	ldr	r3, .L1038+4
	bl	.L7
.L1030:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1039:
	.align	2
.L1038:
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
	ldr	r3, .L1041
	@ sp needed
	adds	r0, r0, #4
	bl	.L7
	pop	{r4}
	pop	{r0}
	bx	r0
.L1042:
	.align	2
.L1041:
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
	ldr	r5, .L1060
	ldr	r3, [r5]
	ldrh	r3, [r3, #2]
	movs	r4, r0
	movs	r6, r1
	cmp	r3, #0
	beq	.L1043
	cmp	r0, #0
	beq	.L1043
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1043
	movs	r0, #20
	bl	REW_mallocNewRewindEntry
	subs	r7, r0, #0
	beq	.L1043
	movs	r3, #67
	strb	r3, [r0]
	ldrb	r3, [r4, #11]
	adds	r1, r0, #4
	strb	r3, [r0, #1]
	movs	r2, #10
	ldr	r3, .L1060+4
	movs	r0, r6
	bl	.L7
	movs	r3, #63
	ldrb	r2, [r4, #17]
	ldrb	r1, [r4, #16]
	ands	r2, r3
	lsls	r2, r2, #6
	ands	r3, r1
	orrs	r3, r2
	ldrh	r2, [r7, #8]
	lsrs	r2, r2, #12
	lsls	r2, r2, #12
	orrs	r3, r2
	strh	r3, [r7, #8]
	ldr	r5, [r5]
	ldr	r2, .L1060+8
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L1043
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L1060+12
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L1043
	cmp	r4, #0
	beq	.L1043
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
.L1043:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1061:
	.align	2
.L1060:
	.word	REW_curSequence
	.word	CpuSet
	.word	65535
	.word	REW_curSequenceMaxSize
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
	ldr	r6, .L1112
	ldr	r2, [r6]
	ldrh	r1, [r2, #2]
	cmp	r1, #0
	bne	.L1110
.L1062:
	@ sp needed
	pop	{r3, r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1110:
	movs	r0, #3
	adds	r4, r2, #4
.L1066:
	cmp	r4, #0
	beq	.L1062
	ldrb	r3, [r4]
	cmp	r3, #67
	beq	.L1111
	movs	r5, r0
	ldrh	r3, [r4, #2]
	ands	r5, r3
	tst	r0, r3
	beq	.L1065
	adds	r3, r3, #4
	subs	r3, r3, r5
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1065:
	adds	r4, r4, r3
	adds	r3, r2, r1
	cmp	r4, r3
	bcc	.L1066
	b	.L1062
.L1111:
	movs	r5, #3
	ldr	r7, .L1112+4
.L1075:
	ldrb	r0, [r4, #1]
	bl	.L12
	cmp	r0, #0
	beq	.L1069
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1069
	movs	r3, #68
	movs	r2, #63
	strb	r3, [r4]
	ldrb	r3, [r0, #17]
	ldrb	r1, [r0, #16]
	ands	r3, r2
	lsls	r3, r3, #6
	ands	r2, r1
	orrs	r3, r2
	ldr	r1, .L1112+8
	ldr	r2, [r4, #8]
	ands	r2, r1
	orrs	r3, r2
	str	r3, [r4, #8]
	movs	r3, #0
	str	r3, [r4, #12]
.L1069:
	movs	r1, r5
	ldrh	r3, [r4, #2]
	ldr	r2, [r6]
	ands	r1, r3
	tst	r5, r3
	beq	.L1070
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1070:
	adds	r4, r4, r3
	ldrh	r3, [r2, #2]
	adds	r2, r2, r3
	cmp	r4, r2
	sbcs	r1, r1, r1
	ands	r4, r1
	cmp	r3, #0
	beq	.L1062
.L1074:
	cmp	r4, #0
	beq	.L1062
	ldrb	r3, [r4]
	cmp	r3, #67
	beq	.L1075
	movs	r1, r5
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r5, r3
	beq	.L1073
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1073:
	adds	r4, r4, r3
	cmp	r2, r4
	bhi	.L1074
	b	.L1062
.L1113:
	.align	2
.L1112:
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #7
	movs	r2, #6
	push	{r4, r5, r6, lr}
	ldr	r5, .L1131
	ldrsb	r3, [r0, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r6, [r3, r2]
	movs	r4, r0
	lsls	r0, r6, #24
	sub	sp, sp, #8
	ldr	r3, .L1131+4
	asrs	r0, r0, #24
	bl	.L7
	cmp	r0, #0
	beq	.L1115
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1115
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
	ldr	r3, .L1131+8
	bl	.L7
.L1114:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1115:
	movs	r3, #0
	ldr	r4, .L1131+12
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1114
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1131+16
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1131+20
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1131+24
	ldr	r1, .L1131+28
	ldr	r0, .L1131+32
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1131+36
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1118
.L1130:
	movs	r2, #0
	movs	r3, #5
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L1114
	ldr	r3, .L1131+40
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1131+44
	lsls	r0, r0, #16
	ldr	r3, .L1131+48
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L1131+52
	bl	.L7
	b	.L1114
.L1118:
	movs	r0, #100
	ldr	r3, .L1131+56
	bl	.L7
	b	.L1130
.L1132:
	.align	2
.L1131:
	.word	gBmMapUnit
	.word	GetUnit
	.word	UnitFinalizeMovement
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #5
	movs	r2, #4
	push	{r4, r5, r6, lr}
	ldr	r5, .L1150
	ldrsb	r3, [r0, r3]
	ldr	r1, [r5]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldrb	r6, [r3, r2]
	movs	r4, r0
	lsls	r0, r6, #24
	sub	sp, sp, #8
	ldr	r3, .L1150+4
	asrs	r0, r0, #24
	bl	.L7
	cmp	r0, #0
	beq	.L1134
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1134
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
	ldr	r3, .L1150+8
	bl	.L7
.L1133:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1134:
	movs	r3, #0
	ldr	r4, .L1150+12
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1133
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1150+16
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1150+20
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1150+24
	ldr	r1, .L1150+28
	ldr	r0, .L1150+32
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1150+36
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1137
.L1149:
	movs	r2, #0
	movs	r3, #6
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L1133
	ldr	r3, .L1150+40
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1150+44
	lsls	r0, r0, #16
	ldr	r3, .L1150+48
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L1150+52
	bl	.L7
	b	.L1133
.L1137:
	movs	r0, #100
	ldr	r3, .L1150+56
	bl	.L7
	b	.L1149
.L1151:
	.align	2
.L1150:
	.word	gBmMapUnit
	.word	GetUnit
	.word	UnitFinalizeMovement
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	mov	r7, r9
	mov	r6, r8
	mov	lr, r10
	movs	r5, r0
	push	{r6, r7, lr}
	movs	r4, r2
	movs	r7, r1
	movs	r6, r3
	cmp	r0, r2
	bne	.L1161
	cmp	r1, r3
	bne	.L1161
.L1152:
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1161:
	ldr	r3, .L1188
	ldr	r1, [r3]
	mov	r8, r3
	ldrh	r3, [r1, #2]
	mov	r10, r3
	cmp	r3, #0
	beq	.L1155
	movs	r3, #3
	mov	ip, r3
	adds	r2, r1, #4
.L1158:
	cmp	r2, #0
	beq	.L1155
	ldrb	r3, [r2]
	cmp	r3, #76
	beq	.L1152
	mov	r0, ip
	ldrh	r3, [r2, #2]
	ands	r0, r3
	mov	r9, r0
	mov	r0, ip
	tst	r0, r3
	beq	.L1157
	mov	r0, r9
	adds	r3, r3, #4
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1157:
	adds	r2, r2, r3
	mov	r3, r10
	adds	r3, r1, r3
	cmp	r2, r3
	bcc	.L1158
.L1155:
	movs	r0, #4
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	beq	.L1152
	movs	r3, #76
	strb	r3, [r0]
	mov	r3, r8
	strb	r5, [r0, #4]
	strb	r7, [r0, #5]
	strb	r4, [r0, #6]
	strb	r6, [r0, #7]
	ldr	r5, [r3]
	ldr	r2, .L1188+4
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L1152
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L1188+8
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L1152
	cmp	r4, #0
	beq	.L1152
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L1152
.L1189:
	.align	2
.L1188:
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_conseqUnitMove, .-REW_conseqUnitMove
	.section	.rodata.str1.4
	.align	2
.LC439:
	.ascii	"Could not cancel unitMove rewindEntry\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_cancelUnitMove
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_cancelUnitMove, %function
REW_cancelUnitMove:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r9
	mov	r6, r8
	mov	lr, r10
	push	{r6, r7, lr}
	movs	r7, r0
	ldr	r0, .L1259
	ldr	r0, [r0]
	ldrh	r6, [r0, #2]
	sub	sp, sp, #8
	cmp	r6, #0
	beq	.L1190
	cmp	r7, r2
	bne	.L1218
	cmp	r1, r3
	bne	.L1218
.L1190:
	add	sp, sp, #8
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1218:
	adds	r3, r0, #4
	mov	r10, r3
	movs	r2, #3
.L1195:
	mov	r3, r10
	cmp	r3, #0
	beq	.L1196
	ldrb	r3, [r3]
	cmp	r3, #76
	beq	.L1257
	mov	r3, r10
	movs	r4, r2
	ldrh	r3, [r3, #2]
	ands	r4, r3
	tst	r2, r3
	beq	.L1194
	adds	r3, r3, #4
	subs	r3, r3, r4
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1194:
	add	r10, r10, r3
	adds	r3, r0, r6
	cmp	r10, r3
	bcc	.L1195
	movs	r3, #0
	mov	r10, r3
.L1196:
	movs	r3, #0
	ldr	r4, .L1259+4
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1190
	movs	r0, #192
	movs	r1, #9
	ldr	r3, .L1259+8
	lsls	r0, r0, #6
	bl	.L7
	ldr	r3, .L1259+12
	movs	r1, #1
	ldr	r0, .L1259+16
	bl	.L7
	mov	r3, r10
	str	r3, [r0, #44]
	movs	r3, #72
	movs	r2, #65
	str	r3, [r0, #48]
	ldr	r3, .L1259+20
	str	r3, [r0, #52]
	ldr	r3, .L1259+24
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1200
.L1255:
	movs	r3, #0
	movs	r2, #7
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #6]
	cmp	r3, #0
	beq	.L1190
	ldr	r3, .L1259+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1259+32
	lsls	r0, r0, #16
	ldr	r3, .L1259+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L1259+40
	bl	.L7
	b	.L1190
.L1257:
	movs	r2, #2
	mov	ip, r2
	adds	r2, r0, r6
	mov	r3, r10
	movs	r4, #3
	mov	r8, r2
.L1203:
	cmp	r3, #0
	beq	.L1204
	mov	r5, ip
	ldrb	r2, [r3]
	bics	r2, r5
	cmp	r2, #69
	beq	.L1258
	movs	r5, r4
	ldrh	r2, [r3, #2]
	ands	r5, r2
	tst	r4, r2
	beq	.L1202
	adds	r2, r2, #4
	subs	r2, r2, r5
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L1202:
	adds	r3, r3, r2
	cmp	r3, r8
	bcc	.L1203
.L1204:
	mov	r1, r10
	bl	REW_deleteRewindEntry
	b	.L1190
.L1258:
	subs	r2, r2, #67
	movs	r4, #3
	mov	ip, r2
	adds	r6, r0, r6
.L1212:
	movs	r5, r4
	ldrh	r2, [r3, #2]
	strb	r7, [r3, #4]
	strb	r1, [r3, #5]
	ands	r5, r2
	tst	r4, r2
	beq	.L1206
	adds	r2, r2, #4
	subs	r2, r2, r5
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L1206:
	adds	r3, r3, r2
	cmp	r3, r6
	sbcs	r2, r2, r2
	ands	r3, r2
.L1211:
	cmp	r3, #0
	beq	.L1204
	mov	r5, ip
	ldrb	r2, [r3]
	bics	r2, r5
	cmp	r2, #69
	beq	.L1212
	movs	r5, r4
	ldrh	r2, [r3, #2]
	ands	r5, r2
	tst	r4, r2
	beq	.L1209
	adds	r2, r2, #4
	subs	r2, r2, r5
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
.L1209:
	adds	r3, r3, r2
	cmp	r6, r3
	bhi	.L1211
	mov	r1, r10
	bl	REW_deleteRewindEntry
	b	.L1190
.L1200:
	movs	r0, #100
	ldr	r3, .L1259+44
	bl	.L7
	b	.L1255
.L1260:
	.align	2
.L1259:
	.word	REW_curSequence
	.word	REW_debugActive
	.word	SetupDebugFontForOBJ
	.word	Proc_Start
	.word	.LANCHOR0
	.word	.LC439
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
	.size	REW_cancelUnitMove, .-REW_cancelUnitMove
	.section	.rodata.str1.4
	.align	2
.LC452:
	.ascii	"inventoryReorder failed\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_createReorderPositions
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_createReorderPositions, %function
REW_createReorderPositions:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 32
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
	sub	sp, sp, #36
	orrs	r3, r4
	str	r3, [sp, #20]
	ldrh	r3, [r1, #8]
	add	r5, sp, #16
	strh	r3, [r5, #8]
	movs	r3, #0
	movs	r1, #0
	mov	fp, r3
	mov	r9, r3
	mov	r8, r3
	mov	ip, r3
	movs	r6, #0
	str	r2, [sp, #16]
.L1262:
	lsls	r3, r6, #1
	ldrh	r7, [r0, r3]
	movs	r2, r5
	movs	r3, #0
.L1272:
	ldrh	r4, [r2]
	cmp	r4, r7
	beq	.L1287
	adds	r3, r3, #1
	adds	r2, r2, #2
	cmp	r3, #5
	bne	.L1272
	movs	r3, #0
	ldr	r4, .L1292
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1273
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1292+4
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1292+8
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1292+12
	ldr	r1, .L1292+16
	ldr	r0, .L1292+20
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1292+24
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1274
.L1286:
	movs	r2, #0
	movs	r3, #9
	ldrsb	r2, [r4, r2]
	add	r1, sp, #8
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L1273
	ldr	r3, .L1292+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1292+32
	lsls	r0, r0, #16
	ldr	r3, .L1292+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	add	r3, sp, #8
	adds	r0, r3, #6
	movs	r2, #2
	ldr	r3, .L1292+40
	adds	r1, r4, r1
	bl	.L7
.L1273:
	movs	r0, #0
.L1276:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.L1287:
	movs	r7, #0
	cmp	r3, #0
	beq	.L1264
	movs	r2, #1
	mov	r10, r2
	mov	r2, fp
	str	r2, [sp, #4]
	movs	r2, r1
	movs	r4, #0
	mov	r1, ip
	mov	fp, r0
	mov	ip, r2
.L1266:
	movs	r2, r1
	mov	r0, r10
	asrs	r2, r2, r4
	ands	r2, r0
	rsbs	r0, r2, #0
	adcs	r2, r2, r0
	adds	r4, r4, #1
	adds	r7, r7, r2
	cmp	r3, r4
	bne	.L1266
	mov	r2, ip
	mov	ip, r1
	ldr	r1, [sp, #4]
	mov	r0, fp
	mov	fp, r1
	movs	r1, r2
.L1264:
	movs	r4, #1
	lsls	r2, r3, #1
	rsbs	r4, r4, #0
	strh	r4, [r2, r5]
	cmp	r6, #0
	beq	.L1288
	cmp	r6, #1
	beq	.L1289
	cmp	r6, #2
	beq	.L1290
	cmp	r6, #3
	beq	.L1291
	mov	r3, r8
	lsls	r0, r3, #3
	mov	r3, r9
	lsls	r2, r3, #5
	mov	r3, fp
	orrs	r0, r1
	lsls	r3, r3, #7
	orrs	r0, r2
	orrs	r0, r3
	b	.L1276
.L1274:
	movs	r0, #100
	ldr	r3, .L1292+44
	bl	.L7
	b	.L1286
.L1288:
	movs	r1, #7
	adds	r6, r6, #1
	ands	r1, r7
.L1268:
	movs	r2, #1
	lsls	r2, r2, r3
	movs	r3, r2
	mov	r2, ip
	orrs	r2, r3
	lsls	r3, r2, #24
	lsrs	r3, r3, #24
	mov	ip, r3
	b	.L1262
.L1289:
	movs	r2, #3
	ands	r2, r7
	mov	r8, r2
	adds	r6, r6, #1
	b	.L1268
.L1290:
	movs	r2, #3
	ands	r2, r7
	mov	r9, r2
	adds	r6, r6, #1
	b	.L1268
.L1291:
	movs	r2, #1
	ands	r2, r7
	mov	fp, r2
	adds	r6, r6, #1
	b	.L1268
.L1293:
	.align	2
.L1292:
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC452
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
.L1300:
	movs	r2, #1
	movs	r3, #0
	ldr	r1, [r4]
	b	.L1297
.L1302:
	subs	r1, r1, #1
.L1295:
	lsls	r2, r2, #1
	adds	r3, r3, #1
.L1297:
	tst	r0, r2
	bne	.L1295
	cmp	r1, #0
	bne	.L1302
	orrs	r0, r2
	mov	r2, ip
	lsls	r0, r0, #24
	lsrs	r0, r0, #24
	lsls	r3, r3, #1
	cmp	r2, #1
	beq	.L1303
	ldrh	r2, [r6, r5]
	strh	r2, [r7, r3]
.L1299:
	adds	r5, r5, #2
	adds	r4, r4, #4
	cmp	r5, #10
	bne	.L1300
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1303:
	ldrh	r3, [r6, r3]
	strh	r3, [r7, r5]
	b	.L1299
	.size	REW_reorderInventory, .-REW_reorderInventory
	.section	.rodata.str1.4
	.align	2
.LC469:
	.ascii	"tradeReorder failed\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_createTradePositions
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_createTradePositions, %function
REW_createTradePositions:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 56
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
	sub	sp, sp, #60
	ldrh	r6, [r1, #4]
	str	r3, [sp, #44]
	lsls	r4, r4, #16
	ldrh	r3, [r1, #16]
	orrs	r4, r6
	add	r6, sp, #32
	strh	r3, [r6, #16]
	ldrh	r3, [r1, #18]
	strh	r3, [r6, #18]
	movs	r3, #0
	str	r5, [sp, #32]
	mov	fp, r3
	mov	r9, r3
	mov	r8, r3
	mov	r10, r3
	movs	r5, #0
	movs	r7, #0
	mov	ip, r0
	str	r4, [sp, #36]
	str	r2, [sp, #40]
	str	r3, [sp, #16]
	str	r3, [sp, #12]
	str	r3, [sp, #8]
	str	r3, [sp, #4]
	str	r3, [sp]
.L1305:
	mov	r2, ip
	lsls	r3, r7, #1
	ldrh	r0, [r2, r3]
	movs	r2, r6
	movs	r3, #0
.L1322:
	ldrh	r1, [r2]
	cmp	r1, r0
	beq	.L1337
	adds	r3, r3, #1
	adds	r2, r2, #2
	cmp	r3, #10
	bne	.L1322
	movs	r3, #0
	ldr	r4, .L1338
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1323
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1338+4
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1338+8
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1338+12
	ldr	r1, .L1338+16
	ldr	r0, .L1338+20
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1338+24
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1324
.L1336:
	movs	r2, #0
	movs	r3, #12
	ldrsb	r2, [r4, r2]
	add	r1, sp, #24
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L1323
	ldr	r3, .L1338+28
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1338+32
	lsls	r0, r0, #16
	ldr	r3, .L1338+36
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	add	r3, sp, #24
	adds	r0, r3, #6
	movs	r2, #2
	ldr	r3, .L1338+40
	adds	r1, r4, r1
	bl	.L7
.L1323:
	movs	r0, #0
.L1326:
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7}
	pop	{r1}
	bx	r1
.L1337:
	movs	r4, #0
	cmp	r3, #0
	beq	.L1307
	movs	r1, #0
	movs	r0, #1
	str	r7, [sp, #20]
.L1309:
	movs	r2, r5
	asrs	r2, r2, r1
	ands	r2, r0
	rsbs	r7, r2, #0
	adcs	r2, r2, r7
	adds	r1, r1, #1
	adds	r4, r4, r2
	cmp	r1, r3
	bne	.L1309
	ldr	r7, [sp, #20]
.L1307:
	movs	r1, #1
	lsls	r2, r3, #1
	rsbs	r1, r1, #0
	strh	r1, [r2, r6]
	cmp	r7, #8
	bhi	.L1310
	ldr	r2, .L1338+44
	lsls	r7, r7, #2
	ldr	r2, [r2, r7]
	mov	pc, r2
	.section	.rodata
	.align	2
.L1312:
	.word	.L1320
	.word	.L1319
	.word	.L1318
	.word	.L1317
	.word	.L1316
	.word	.L1315
	.word	.L1314
	.word	.L1313
	.word	.L1311
	.text
.L1324:
	movs	r0, #100
	ldr	r3, .L1338+48
	bl	.L7
	b	.L1336
.L1313:
	movs	r2, #3
	movs	r7, #8
	ands	r2, r4
	str	r2, [sp, #12]
.L1321:
	movs	r2, #1
	lsls	r2, r2, r3
	movs	r3, r2
	orrs	r3, r5
	lsls	r3, r3, #16
	lsrs	r5, r3, #16
	b	.L1305
.L1311:
	movs	r2, #1
	ands	r2, r4
	movs	r7, #9
	str	r2, [sp, #16]
	b	.L1321
.L1320:
	movs	r2, #15
	ands	r2, r4
	mov	r8, r2
	movs	r7, #1
	b	.L1321
.L1319:
	movs	r2, #15
	ands	r2, r4
	mov	r10, r2
	movs	r7, #2
	b	.L1321
.L1318:
	movs	r2, #7
	ands	r2, r4
	mov	r9, r2
	movs	r7, #3
	b	.L1321
.L1317:
	movs	r2, #7
	ands	r2, r4
	mov	fp, r2
	movs	r7, #4
	b	.L1321
.L1316:
	movs	r2, #7
	ands	r2, r4
	movs	r7, #5
	str	r2, [sp]
	b	.L1321
.L1315:
	movs	r2, #7
	ands	r2, r4
	movs	r7, #6
	str	r2, [sp, #4]
	b	.L1321
.L1314:
	movs	r2, #3
	ands	r2, r4
	movs	r7, #7
	str	r2, [sp, #8]
	b	.L1321
.L1310:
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
	b	.L1326
.L1339:
	.align	2
.L1338:
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC469
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	.L1312
	.word	m4aSongNumStart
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
.L1346:
	movs	r2, #1
	movs	r3, #0
	ldr	r1, [r4]
	b	.L1343
.L1348:
	subs	r1, r1, #1
.L1341:
	lsls	r2, r2, #1
	adds	r3, r3, #1
.L1343:
	tst	r0, r2
	bne	.L1341
	cmp	r1, #0
	bne	.L1348
	orrs	r0, r2
	mov	r2, ip
	lsls	r0, r0, #16
	lsrs	r0, r0, #16
	lsls	r3, r3, #1
	cmp	r2, #1
	beq	.L1349
	ldrh	r2, [r6, r5]
	strh	r2, [r7, r3]
.L1345:
	adds	r5, r5, #2
	adds	r4, r4, #4
	cmp	r5, #20
	bne	.L1346
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1349:
	ldrh	r3, [r6, r3]
	strh	r3, [r7, r5]
	b	.L1345
	.size	REW_tradeReorderInventories, .-REW_tradeReorderInventories
	.section	.rodata.str1.4
	.align	2
.LC485:
	.ascii	"inventoryReorder values corrupted\000"
	.text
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
	movs	r6, r1
	ldrb	r1, [r0, #1]
	lsls	r2, r1, #29
	movs	r4, r0
	sub	sp, sp, #16
	lsrs	r2, r2, #29
	cmp	r2, #4
	bhi	.L1351
	movs	r3, #96
	ands	r3, r1
	cmp	r3, #96
	beq	.L1351
	movs	r3, #5
	ldr	r2, .L1380
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1380+4
	bl	.L7
	subs	r5, r0, #0
	beq	.L1357
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1357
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
.L1350:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1351:
	movs	r3, #0
	ldr	r4, .L1380+8
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1350
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1380+12
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1380+16
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1380+20
	ldr	r1, .L1380+24
	ldr	r0, .L1380+28
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1380+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1354
.L1377:
	movs	r3, #0
	movs	r2, #10
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1]
	cmp	r3, #0
	beq	.L1350
.L1379:
	ldr	r3, .L1380+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1380+40
	lsls	r0, r0, #16
	ldr	r3, .L1380+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #2
	mov	r0, sp
	ldr	r3, .L1380+48
	adds	r1, r4, r1
	bl	.L7
	b	.L1350
.L1357:
	movs	r3, #0
	ldr	r4, .L1380+8
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1350
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1380+12
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1380+16
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1380+20
	ldr	r1, .L1380+52
	ldr	r0, .L1380+28
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1380+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1360
.L1378:
	movs	r3, #0
	movs	r2, #11
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1]
	cmp	r3, #0
	bne	.L1379
	b	.L1350
.L1354:
	movs	r0, #100
	ldr	r3, .L1380+56
	bl	.L7
	b	.L1377
.L1360:
	movs	r0, #100
	ldr	r3, .L1380+56
	bl	.L7
	b	.L1378
.L1381:
	.align	2
.L1380:
	.word	gBmMapUnit
	.word	GetUnit
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC485
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	.LC173
	.word	m4aSongNumStart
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
	ldr	r2, .L1390
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1390+4
	bl	.L7
	subs	r4, r0, #0
	beq	.L1382
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1382
	ldr	r3, .L1390+8
	bl	.L7
	movs	r3, #0
	lsls	r0, r0, #1
	adds	r4, r4, r0
	strh	r3, [r4, #28]
.L1382:
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1391:
	.align	2
.L1390:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetUnitItemCount
	.size	REW_undoItemObtainedUnit, .-REW_undoItemObtainedUnit
	.section	.rodata.str1.4
	.align	2
.LC508:
	.ascii	"Could not add item to supply (full?)\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_undoItemRemovedSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoItemRemovedSupply, %function
REW_undoItemRemovedSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r3, [r0, #4]
	movs	r0, #128
	push	{r4, lr}
	lsls	r0, r0, #24
	sub	sp, sp, #8
	orrs	r0, r3
	ldr	r3, .L1406
	bl	.L7
	adds	r0, r0, #1
	beq	.L1405
.L1392:
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1405:
	movs	r3, #0
	ldr	r4, .L1406+4
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1392
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1406+8
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1406+12
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1406+16
	ldr	r1, .L1406+20
	ldr	r0, .L1406+24
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1406+28
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1395
.L1404:
	movs	r3, #0
	movs	r2, #18
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #6]
	cmp	r3, #0
	beq	.L1392
	ldr	r3, .L1406+32
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1406+36
	lsls	r0, r0, #16
	ldr	r3, .L1406+40
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L1406+44
	bl	.L7
	b	.L1392
.L1395:
	movs	r0, #100
	ldr	r3, .L1406+48
	bl	.L7
	b	.L1404
.L1407:
	.align	2
.L1406:
	.word	AddItemToConvoy
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC508
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
	.size	REW_undoItemRemovedSupply, .-REW_undoItemRemovedSupply
	.section	.rodata.str1.4
	.align	2
.LC527:
	.ascii	"Could not add item; Inventory full\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_redoItemObtainedUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_redoItemObtainedUnit, %function
REW_redoItemObtainedUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #5
	ldr	r2, .L1428
	ldr	r1, [r2]
	movs	r2, #4
	push	{r4, r5, lr}
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrsb	r2, [r0, r2]
	movs	r5, r0
	sub	sp, sp, #12
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1428+4
	bl	.L7
	subs	r4, r0, #0
	beq	.L1408
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1408
	ldr	r3, .L1428+8
	bl	.L7
	cmp	r0, #4
	bgt	.L1427
	adds	r0, r0, #12
	ldrh	r3, [r5, #6]
	lsls	r0, r0, #1
	adds	r4, r4, r0
	strh	r3, [r4, #6]
.L1408:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5}
	pop	{r0}
	bx	r0
.L1427:
	movs	r3, #0
	ldr	r4, .L1428+12
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1408
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1428+16
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1428+20
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1428+24
	ldr	r1, .L1428+28
	ldr	r0, .L1428+32
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1428+36
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1412
.L1426:
	movs	r2, #0
	movs	r3, #17
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L1408
	ldr	r3, .L1428+40
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1428+44
	lsls	r0, r0, #16
	ldr	r3, .L1428+48
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L1428+52
	bl	.L7
	b	.L1408
.L1412:
	movs	r0, #100
	ldr	r3, .L1428+56
	bl	.L7
	b	.L1426
.L1429:
	.align	2
.L1428:
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetUnitItemCount
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC527
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r3, [r0, #4]
	movs	r0, #128
	push	{r4, lr}
	lsls	r0, r0, #24
	sub	sp, sp, #8
	orrs	r0, r3
	ldr	r3, .L1446
	bl	.L7
	adds	r0, r0, #1
	beq	.L1445
.L1432:
	add	sp, sp, #8
	@ sp needed
	pop	{r4}
	pop	{r0}
	bx	r0
.L1445:
	movs	r3, #0
	ldr	r4, .L1446+4
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1432
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1446+8
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1446+12
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1446+16
	ldr	r1, .L1446+20
	ldr	r0, .L1446+24
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1446+28
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1435
.L1444:
	movs	r3, #0
	movs	r2, #18
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #6]
	cmp	r3, #0
	beq	.L1432
	ldr	r3, .L1446+32
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1446+36
	lsls	r0, r0, #16
	ldr	r3, .L1446+40
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L1446+44
	bl	.L7
	b	.L1432
.L1435:
	movs	r0, #100
	ldr	r3, .L1446+48
	bl	.L7
	b	.L1444
.L1447:
	.align	2
.L1446:
	.word	AddItemToConvoy
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC508
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
	.size	REW_redoItemObtainedSupply, .-REW_redoItemObtainedSupply
	.section	.rodata.str1.4
	.align	2
.LC559:
	.ascii	"tradeReorder values corrupted\000"
	.align	2
.LC571:
	.ascii	"Could not find trade actor\000"
	.align	2
.LC573:
	.ascii	"Could not find trade target\000"
	.text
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
	ldrb	r3, [r0, #8]
	lsls	r2, r3, #28
	movs	r4, r0
	movs	r5, r1
	sub	sp, sp, #40
	lsrs	r2, r2, #28
	cmp	r2, #9
	bhi	.L1449
	cmp	r3, #143
	bhi	.L1449
	movs	r3, #56
	ldrb	r2, [r0, #9]
	ands	r3, r2
	cmp	r3, #56
	beq	.L1449
	ldr	r3, [r0, #8]
	lsls	r3, r3, #15
	lsrs	r3, r3, #29
	cmp	r3, #5
	bhi	.L1449
	ldrb	r2, [r0, #10]
	lsls	r3, r2, #28
	lsrs	r3, r3, #29
	cmp	r3, #4
	bhi	.L1449
	movs	r3, #63
	bics	r2, r3
	cmp	r2, #192
	beq	.L1449
	movs	r3, #5
	ldr	r2, .L1500
	ldr	r1, [r2]
	mov	r8, r2
	movs	r2, #4
	ldrsb	r3, [r0, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r0, r2]
	ldr	r3, [r3, r1]
	ldr	r7, .L1500+4
	ldrsb	r0, [r3, r2]
	bl	.L12
	subs	r6, r0, #0
	bne	.LCB8794
	b	.L1455	@long jump
.LCB8794:
	ldr	r3, [r0]
	cmp	r3, #0
	bne	.LCB8797
	b	.L1455	@long jump
.LCB8797:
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
	bne	.LCB8810
	b	.L1460	@long jump
.LCB8810:
	ldr	r3, [r0]
	cmp	r3, #0
	bne	.LCB8813
	b	.L1460	@long jump
.LCB8813:
	movs	r3, #30
	add	r2, sp, #20
.L1465:
	ldrh	r1, [r6, r3]
	strh	r1, [r2]
	ldrh	r1, [r7, r3]
	adds	r3, r3, #2
	strh	r1, [r2, #10]
	adds	r2, r2, #2
	cmp	r3, #40
	bne	.L1465
	movs	r3, r5
	ldr	r2, [r4, #8]
	mov	r1, sp
	add	r0, sp, #20
	bl	REW_tradeReorderInventories
	mov	r2, sp
	movs	r3, #30
.L1466:
	ldrh	r1, [r2]
	strh	r1, [r6, r3]
	ldrh	r1, [r2, #10]
	strh	r1, [r7, r3]
	adds	r3, r3, #2
	adds	r2, r2, #2
	cmp	r3, #40
	bne	.L1466
.L1448:
	add	sp, sp, #40
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1449:
	movs	r3, #0
	ldr	r4, .L1500+8
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1448
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1500+12
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1500+16
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1500+20
	ldr	r1, .L1500+24
	ldr	r0, .L1500+28
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1500+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1452
.L1496:
	movs	r3, #0
	movs	r2, #13
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #20]
	cmp	r3, #0
	beq	.L1448
.L1499:
	ldr	r3, .L1500+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1500+40
	lsls	r0, r0, #16
	ldr	r3, .L1500+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #2
	ldr	r3, .L1500+48
	adds	r1, r4, r1
	add	r0, sp, #20
	bl	.L7
	b	.L1448
.L1452:
	movs	r0, #100
	ldr	r3, .L1500+52
	bl	.L7
	b	.L1496
.L1455:
	movs	r3, #0
	ldr	r4, .L1500+8
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1448
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1500+12
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1500+16
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1500+20
	ldr	r1, .L1500+56
	ldr	r0, .L1500+28
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1500+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1458
.L1497:
	movs	r2, #0
	movs	r3, #14
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #20]
	cmp	r2, #0
	bne	.L1499
	b	.L1448
.L1460:
	movs	r3, #0
	ldr	r4, .L1500+8
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	bne	.LCB8971
	b	.L1448	@long jump
.LCB8971:
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1500+12
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1500+16
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1500+20
	ldr	r1, .L1500+60
	ldr	r0, .L1500+28
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1500+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1463
.L1498:
	movs	r3, #0
	movs	r2, #15
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #20]
	cmp	r3, #0
	bne	.L1499
	b	.L1448
.L1458:
	movs	r0, #100
	ldr	r3, .L1500+52
	bl	.L7
	b	.L1497
.L1463:
	movs	r0, #100
	ldr	r3, .L1500+52
	bl	.L7
	b	.L1498
.L1501:
	.align	2
.L1500:
	.word	gBmMapUnit
	.word	GetUnit
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC559
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
	.word	.LC571
	.word	.LC573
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
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, fp
	mov	r7, r10
	mov	r6, r9
	mov	r5, r8
	push	{r5, r6, r7, lr}
	sub	sp, sp, #52
	movs	r5, r0
	ldr	r4, .L1575
	movs	r7, r1
	movs	r6, r2
	movs	r1, #0
	movs	r2, #10
	add	r0, sp, #8
	bl	.L331
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #20
	bl	.L331
	movs	r2, #16
	movs	r1, #0
	add	r0, sp, #32
	bl	.L331
	cmp	r5, #0
	beq	.L1502
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L1502
	cmp	r6, #1
	bne	.L1529
	cmp	r7, #0
	ble	.L1502
.L1529:
	cmp	r6, #0
	bne	.L1530
	movs	r3, #1
	cmp	r7, #3
	ble	.L1570
	lsls	r3, r3, #24
	beq	.L1530
.L1502:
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
.L1530:
	movs	r0, #11
	ldr	r3, .L1575+4
	ldrsb	r0, [r5, r0]
	bl	.L7
	cmp	r5, r0
	bne	.L1502
	ldr	r3, .L1575+8
	movs	r0, r5
	bl	.L7
	str	r0, [sp, #4]
	ldrb	r3, [r5, #16]
	mov	r9, r3
	ldrb	r3, [r5, #17]
	mov	r10, r3
	ldr	r3, .L1575+12
	mov	fp, r3
	ldr	r3, [r3]
	ldrh	r1, [r3, #2]
	mov	r8, r3
	adds	r4, r3, #4
	cmp	r1, #0
	beq	.L1507
	movs	r2, #3
	movs	r0, r2
	ldrh	r3, [r4, #2]
	add	r1, r1, r8
	ands	r0, r3
	tst	r2, r3
	beq	.L1508
.L1571:
	adds	r3, r3, #4
	subs	r3, r3, r0
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1508:
	adds	r3, r4, r3
	cmp	r1, r3
	bls	.L1523
	cmp	r3, #0
	beq	.L1523
	movs	r4, r3
	movs	r0, r2
	ldrh	r3, [r4, #2]
	ands	r0, r3
	tst	r2, r3
	beq	.L1508
	b	.L1571
.L1570:
	movs	r3, #0
	lsls	r3, r3, #24
	bne	.L1502
	b	.L1530
.L1511:
	cmp	r3, #69
	bne	.L1507
	movs	r3, #4
	ldrsb	r3, [r4, r3]
	cmp	r3, r9
	beq	.L1572
.L1512:
	movs	r1, r4
	mov	r0, r8
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.L1507
.L1523:
	ldrb	r3, [r4]
	cmp	r3, #76
	bne	.L1511
	movs	r3, #6
	ldrsb	r3, [r4, r3]
	cmp	r3, r9
	bne	.L1512
	movs	r3, #7
	ldrsb	r3, [r4, r3]
	cmp	r3, r10
	bne	.L1512
	ldrb	r3, [r4, #4]
	mov	r9, r3
	ldrb	r3, [r4, #5]
	mov	r10, r3
	b	.L1512
.L1572:
	movs	r3, #5
	ldrsb	r3, [r4, r3]
	cmp	r3, r10
	bne	.L1512
	movs	r3, r7
	adds	r3, r3, #12
	lsls	r3, r3, #1
	adds	r3, r5, r3
	ldrh	r3, [r3, #6]
	cmp	r6, #1
	bne	.LCB9227
	b	.L1573	@long jump
.LCB9227:
	ldr	r0, [sp, #4]
	subs	r0, r0, #1
	lsls	r2, r0, #1
	add	r1, sp, #8
	strh	r3, [r1, r2]
	cmp	r0, #0
	bgt	.LCB9234
	b	.L1569	@long jump
.LCB9234:
	adds	r5, r5, #30
	movs	r2, r5
	movs	r3, #0
	add	r1, sp, #8
.L1522:
	cmp	r7, r3
	blt	.L1520
	ldrh	r6, [r2, #2]
.L1521:
	adds	r3, r3, #1
	strh	r6, [r1]
	adds	r2, r2, #2
	adds	r1, r1, #2
	cmp	r0, r3
	bgt	.L1522
.L1519:
	movs	r3, #1
	movs	r0, r5
	ldrb	r2, [r4, #1]
	add	r1, sp, #20
	bl	REW_reorderInventory
	add	r1, sp, #8
	add	r0, sp, #20
	bl	REW_createReorderPositions
	strb	r0, [r4, #1]
	b	.L1502
.L1507:
	movs	r0, #2
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	bne	.LCB9270
	b	.L1502	@long jump
.LCB9270:
	movs	r3, #69
	strb	r3, [r0]
	ldrb	r3, [r5, #16]
	strb	r3, [r0, #4]
	ldrb	r3, [r5, #17]
	strb	r3, [r0, #5]
	cmp	r6, #1
	beq	.L1574
	movs	r4, #24
	ldr	r3, [sp, #4]
	add	r1, sp, #8
	subs	r3, r3, #1
	adds	r1, r1, r4
	lsls	r2, r7, #2
	subs	r3, r3, r7
	str	r3, [r1, r2]
	movs	r1, #3
	ldr	r3, [sp, #36]
	ldr	r2, [sp, #32]
	ands	r3, r1
	subs	r4, r4, #17
	ands	r2, r4
	lsls	r3, r3, #3
	orrs	r3, r2
	ldr	r2, [sp, #40]
	ands	r2, r1
	lsls	r2, r2, #5
	orrs	r3, r2
	ldr	r2, [sp, #44]
	lsls	r2, r2, #7
	orrs	r3, r2
	strb	r3, [r0, #1]
.L1526:
	mov	r3, fp
	ldr	r5, [r3]
	ldr	r2, .L1575+16
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	bne	.LCB9310
	b	.L1502	@long jump
.LCB9310:
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L1575+20
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	bne	.LCB9327
	b	.L1502	@long jump
.LCB9327:
	cmp	r4, #0
	bne	.LCB9332
	b	.L1502	@long jump
.LCB9332:
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L1502
.L1574:
	strb	r6, [r0, #1]
	cmp	r7, #1
	ble	.L1526
	movs	r3, #1
	movs	r2, #8
	orrs	r3, r2
	strb	r3, [r0, #1]
	cmp	r7, #2
	beq	.L1526
	movs	r2, #96
	lsls	r3, r3, #24
	lsrs	r3, r3, #24
	bics	r3, r2
	movs	r2, #32
	orrs	r3, r2
	strb	r3, [r0, #1]
	cmp	r7, #3
	beq	.L1526
	lsls	r2, r3, #24
	movs	r3, #128
	lsrs	r2, r2, #24
	rsbs	r3, r3, #0
	orrs	r3, r2
	strb	r3, [r0, #1]
	b	.L1526
.L1520:
	ldrh	r6, [r2]
	b	.L1521
.L1573:
	mov	r2, sp
	strh	r3, [r2, #8]
	ldr	r3, [sp, #4]
	cmp	r3, #1
	ble	.L1569
	adds	r5, r5, #30
	movs	r1, r5
	movs	r3, #1
	add	r2, sp, #8
.L1518:
	cmp	r7, r3
	blt	.L1516
	ldrh	r0, [r1]
.L1517:
	strh	r0, [r2, #2]
	ldr	r0, [sp, #4]
	adds	r3, r3, #1
	adds	r2, r2, #2
	adds	r1, r1, #2
	cmp	r0, r3
	bne	.L1518
	b	.L1519
.L1516:
	ldrh	r0, [r1, #2]
	b	.L1517
.L1569:
	adds	r5, r5, #30
	b	.L1519
.L1576:
	.align	2
.L1575:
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
	push	{r4, r5, r6, lr}
	ldr	r3, .L1597
	movs	r5, r0
	sub	sp, sp, #8
	movs	r0, #0
	movs	r6, r1
	movs	r4, r2
	bl	.L7
	cmp	r0, #0
	beq	.L1596
.L1577:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1596:
	ldr	r3, .L1597+4
	bl	.L7
	rsbs	r2, r4, #0
	adcs	r2, r2, r4
	rsbs	r3, r5, #0
	adcs	r3, r3, r5
	orrs	r2, r3
	bne	.L1577
	cmp	r0, #0
	bne	.L1577
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L1577
	movs	r3, #19
	ldrsb	r3, [r5, r3]
	cmp	r3, #0
	beq	.L1577
	adds	r0, r0, #4
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	beq	.L1577
	movs	r3, #70
	strb	r3, [r0]
	ldrh	r3, [r5, #16]
	strh	r3, [r0, #4]
	ldr	r3, .L1597+8
	strh	r6, [r0, #6]
	ldr	r5, [r3]
	ldr	r2, .L1597+12
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L1577
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L1597+16
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L1577
	cmp	r4, #0
	beq	.L1577
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L1577
.L1598:
	.align	2
.L1597:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.size	REW_conseqItemObtainedUnit, .-REW_conseqItemObtainedUnit
	.section	.rodata.str1.4
	.align	2
.LC595:
	.ascii	"Unit has empty inventory\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_conseqItemRemovedUnit
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_conseqItemRemovedUnit, %function
REW_conseqItemRemovedUnit:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L1628
	movs	r4, r0
	sub	sp, sp, #8
	movs	r0, #0
	movs	r5, r1
	bl	.L7
	cmp	r0, #0
	beq	.L1626
.L1599:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1626:
	ldr	r3, .L1628+4
	bl	.L7
	cmp	r4, #0
	beq	.L1599
	cmp	r0, #0
	bne	.L1599
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L1599
	movs	r0, r4
	ldr	r3, .L1628+8
	bl	.L7
	cmp	r0, #0
	ble	.L1627
	movs	r0, #4
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	beq	.L1599
	movs	r3, #71
	strb	r3, [r0]
	ldrh	r3, [r4, #16]
	adds	r5, r5, #12
	strh	r3, [r0, #4]
	lsls	r1, r5, #1
	adds	r4, r4, r1
	ldrh	r3, [r4, #6]
	strh	r3, [r0, #6]
	ldr	r3, .L1628+12
	ldr	r5, [r3]
	ldr	r2, .L1628+16
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L1599
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L1628+20
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L1599
	cmp	r4, #0
	beq	.L1599
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L1599
.L1627:
	movs	r3, #0
	ldr	r4, .L1628+24
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1599
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1628+28
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1628+32
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1628+36
	ldr	r1, .L1628+40
	ldr	r0, .L1628+44
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1628+48
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1605
.L1625:
	movs	r3, #0
	movs	r2, #23
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #6]
	cmp	r3, #0
	beq	.L1599
	ldr	r3, .L1628+52
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1628+56
	lsls	r0, r0, #16
	ldr	r3, .L1628+60
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L1628+64
	bl	.L7
	b	.L1599
.L1605:
	movs	r0, #100
	ldr	r3, .L1628+68
	bl	.L7
	b	.L1625
.L1629:
	.align	2
.L1628:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	GetUnitItemCount
	.word	REW_curSequence
	.word	65535
	.word	REW_curSequenceMaxSize
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC595
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	blt	.L1630
	movs	r0, #0
	ldr	r3, .L1644
	bl	.L7
	cmp	r0, #0
	beq	.L1643
.L1630:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1643:
	ldr	r3, .L1644+4
	bl	.L7
	cmp	r0, #0
	bne	.L1630
	ldr	r0, .L1644+8
	ldr	r3, .L1644+12
	bl	.L7
	cmp	r0, #0
	bne	.L1630
	adds	r0, r0, #2
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	beq	.L1630
	movs	r3, #72
	strb	r3, [r0]
	ldr	r3, .L1644+16
	strh	r4, [r0, #4]
	ldr	r5, [r3]
	ldr	r2, .L1644+20
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L1630
	movs	r0, #3
	movs	r6, #0
	ldr	r1, .L1644+24
	ands	r0, r3
	subs	r4, r3, r0
	adds	r4, r4, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r4, #31
	cmp	r1, r4
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L1630
	cmp	r0, #0
	beq	.L1630
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r5, #2]
	b	.L1630
.L1645:
	.align	2
.L1644:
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
	blt	.L1646
	movs	r0, #0
	ldr	r3, .L1660
	bl	.L7
	cmp	r0, #0
	beq	.L1659
.L1646:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1659:
	ldr	r3, .L1660+4
	bl	.L7
	cmp	r0, #0
	bne	.L1646
	ldr	r0, .L1660+8
	ldr	r3, .L1660+12
	bl	.L7
	cmp	r0, #0
	bne	.L1646
	adds	r0, r0, #2
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	beq	.L1646
	movs	r3, #73
	strb	r3, [r0]
	ldr	r3, .L1660+16
	strh	r4, [r0, #4]
	ldr	r5, [r3]
	ldr	r2, .L1660+20
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L1646
	movs	r0, #3
	movs	r6, #0
	ldr	r1, .L1660+24
	ands	r0, r3
	subs	r4, r3, r0
	adds	r4, r4, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r4, #31
	cmp	r1, r4
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L1646
	cmp	r0, #0
	beq	.L1646
	adds	r3, r3, #4
	subs	r3, r3, r0
	strh	r3, [r5, #2]
	b	.L1646
.L1661:
	.align	2
.L1660:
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
.L1663:
	ldrh	r2, [r0, r3]
	strh	r2, [r1, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1663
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
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	movs	r5, r0
	push	{lr}
	movs	r0, #0
	ldr	r3, .L1697
	movs	r4, r1
	bl	.L7
	cmp	r0, #0
	beq	.L1693
.L1665:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1693:
	ldr	r3, .L1697+4
	bl	.L7
	cmp	r0, #0
	bne	.L1665
	movs	r6, r5
	movs	r3, #0
	adds	r6, r6, #30
.L1670:
	ldrh	r1, [r6, r3]
	ldrh	r2, [r4, r3]
	cmp	r1, r2
	bne	.L1669
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1670
	b	.L1665
.L1669:
	ldr	r3, .L1697+8
	ldr	r0, [r3]
	mov	r8, r3
	ldrh	r3, [r0, #2]
	cmp	r3, #0
	beq	.L1674
	movs	r1, #3
	movs	r7, r1
	adds	r2, r0, #4
	adds	r0, r0, r3
	ldrh	r3, [r2, #2]
	ands	r7, r3
	tst	r1, r3
	beq	.L1671
.L1694:
	adds	r3, r3, #4
	subs	r3, r3, r7
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L1671:
	adds	r3, r2, r3
	cmp	r3, r0
	bcs	.L1672
.L1695:
	cmp	r3, #0
	beq	.L1672
	movs	r2, r3
	movs	r7, r1
	ldrh	r3, [r2, #2]
	ands	r7, r3
	tst	r1, r3
	bne	.L1694
	adds	r3, r2, r3
	cmp	r3, r0
	bcc	.L1695
.L1672:
	ldrb	r3, [r2]
	cmp	r3, #74
	beq	.L1696
.L1674:
	movs	r0, #22
	bl	REW_mallocNewRewindEntry
	cmp	r0, #0
	beq	.L1665
	movs	r3, #74
	strb	r3, [r0]
	ldr	r3, .L1697+12
	ldr	r3, [r3]
	ldrh	r3, [r3, #16]
	strh	r3, [r0, #4]
	movs	r3, #0
	adds	r1, r0, #6
	adds	r0, r0, #16
.L1675:
	ldrh	r2, [r4, r3]
	strh	r2, [r1, r3]
	ldrh	r2, [r6, r3]
	strh	r2, [r0, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1675
	mov	r3, r8
	ldr	r5, [r3]
	ldr	r2, .L1697+16
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L1665
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L1697+20
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L1665
	cmp	r4, #0
	beq	.L1665
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L1665
.L1696:
	ldrh	r3, [r5, #30]
	strh	r3, [r2, #16]
	ldrh	r3, [r5, #32]
	strh	r3, [r2, #18]
	ldrh	r3, [r5, #34]
	strh	r3, [r2, #20]
	ldrh	r3, [r5, #36]
	strh	r3, [r2, #22]
	ldrh	r3, [r5, #38]
	strh	r3, [r2, #24]
	b	.L1665
.L1698:
	.align	2
.L1697:
	.word	PrepAtMenuExists
	.word	WM_Exists
	.word	REW_curSequence
	.word	gActiveUnit
	.word	65535
	.word	REW_curSequenceMaxSize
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
.L1700:
	ldrh	r4, [r0, r3]
	strh	r4, [r2, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1700
	movs	r3, #0
	adds	r1, r1, #30
	adds	r2, r2, #10
.L1701:
	ldrh	r0, [r1, r3]
	strh	r0, [r2, r3]
	adds	r3, r3, #2
	cmp	r3, #10
	bne	.L1701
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
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r7, r2
	movs	r5, r0
	movs	r0, r2
	movs	r2, #20
	rsbs	r2, r2, #0
	mov	ip, r2
	movs	r6, r1
	movs	r3, #30
	sub	sp, sp, #28
	subs	r0, r0, #30
	add	ip, ip, r7
.L1706:
	ldrh	r4, [r5, r3]
	ldrh	r1, [r0, r3]
	cmp	r4, r1
	bne	.L1705
	mov	r2, ip
	ldrh	r1, [r6, r3]
	ldrh	r2, [r2, r3]
	cmp	r1, r2
	bne	.L1705
	adds	r3, r3, #2
	cmp	r3, #40
	bne	.L1706
.L1704:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1705:
	movs	r3, #30
	add	r4, sp, #4
.L1708:
	ldrh	r2, [r5, r3]
	strh	r2, [r4]
	ldrh	r2, [r6, r3]
	adds	r3, r3, #2
	strh	r2, [r4, #10]
	adds	r4, r4, #2
	cmp	r3, #40
	bne	.L1708
	movs	r0, #8
	bl	REW_mallocNewRewindEntry
	subs	r4, r0, #0
	beq	.L1704
	movs	r3, #75
	strb	r3, [r0]
	ldrb	r2, [r5, #17]
	ldrb	r3, [r5, #16]
	ldrb	r1, [r6, #16]
	lsls	r2, r2, #8
	orrs	r3, r2
	ldrb	r2, [r6, #17]
	lsls	r1, r1, #16
	lsls	r2, r2, #24
	orrs	r3, r1
	orrs	r3, r2
	str	r3, [r0, #4]
	add	r1, sp, #4
	movs	r0, r7
	bl	REW_createTradePositions
	ldr	r3, .L1721
	str	r0, [r4, #8]
	ldr	r5, [r3]
	ldr	r2, .L1721+4
	ldrh	r3, [r5, #2]
	cmp	r3, r2
	beq	.L1704
	movs	r4, #3
	movs	r6, #0
	ldr	r1, .L1721+8
	ands	r4, r3
	subs	r0, r3, r4
	adds	r0, r0, #4
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
	lsrs	r2, r0, #31
	cmp	r1, r0
	adcs	r2, r2, r6
	lsls	r2, r2, #24
	beq	.L1704
	cmp	r4, #0
	beq	.L1704
	adds	r3, r3, #4
	subs	r3, r3, r4
	strh	r3, [r5, #2]
	b	.L1704
.L1722:
	.align	2
.L1721:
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
	ldr	r3, .L1729
	movs	r5, r0
	bl	.L7
	movs	r1, r0
	lsls	r2, r5, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1726
.L1724:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1728
.L1726:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1724
	movs	r0, r5
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	movs	r0, #0
	strh	r3, [r4]
.L1723:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r1}
	bx	r1
.L1728:
	movs	r0, #1
	rsbs	r0, r0, #0
	b	.L1723
.L1730:
	.align	2
.L1729:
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
	ldr	r3, .L1741
	bl	.L7
	movs	r4, r0
	movs	r3, r0
	movs	r1, #0
	adds	r4, r4, #200
.L1733:
	ldrh	r2, [r3]
	cmp	r2, #0
	beq	.L1732
	lsls	r5, r1, #1
	strh	r2, [r5, r0]
	adds	r1, r1, #1
.L1732:
	adds	r3, r3, #2
	cmp	r3, r4
	bne	.L1733
	cmp	r1, #99
	bgt	.L1731
	movs	r3, #0
	lsls	r1, r1, #1
	adds	r0, r0, r1
.L1735:
	strh	r3, [r0]
	adds	r0, r0, #2
	cmp	r0, r4
	bne	.L1735
.L1731:
	@ sp needed
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L1742:
	.align	2
.L1741:
	.word	GetConvoyItemArray
	.size	REW_refactorSupply, .-REW_refactorSupply
	.section	.rodata.str1.4
	.align	2
.LC640:
	.ascii	"Could not find item in supply\000"
	.text
	.align	1
	.p2align 2,,3
	.global	REW_undoItemObtainedSupply
	.syntax unified
	.code	16
	.thumb_func
	.type	REW_undoItemObtainedSupply, %function
REW_undoItemObtainedSupply:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrh	r4, [r0, #4]
	sub	sp, sp, #12
	movs	r0, r4
	ldr	r3, .L1761
	bl	.L7
	adds	r0, r0, #1
	beq	.L1760
	ldr	r3, .L1761+4
	bl	.L7
	movs	r5, #128
	movs	r1, r0
	lsls	r5, r5, #24
	orrs	r5, r4
	lsls	r2, r5, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1751
.L1749:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1750
.L1751:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1749
	movs	r0, r5
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
.L1750:
	bl	REW_refactorSupply
.L1743:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5}
	pop	{r0}
	bx	r0
.L1760:
	movs	r3, #0
	ldr	r4, .L1761+8
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1743
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1761+12
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1761+16
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1761+20
	ldr	r1, .L1761+24
	ldr	r0, .L1761+28
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1761+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1746
.L1759:
	movs	r2, #0
	movs	r3, #16
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L1743
	ldr	r3, .L1761+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1761+40
	lsls	r0, r0, #16
	ldr	r3, .L1761+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L1761+48
	bl	.L7
	b	.L1743
.L1746:
	movs	r0, #100
	ldr	r3, .L1761+52
	bl	.L7
	b	.L1759
.L1762:
	.align	2
.L1761:
	.word	GetConvoyItemSlot
	.word	GetConvoyItemArray
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC640
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
	.size	REW_undoItemObtainedSupply, .-REW_undoItemObtainedSupply
	.section	.rodata.str1.4
	.align	2
.LC661:
	.ascii	"Could not find item in supply.\000"
	.text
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
	ldr	r5, .L1827
	add	r0, sp, #16
	bl	.L11
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #28
	bl	.L11
	movs	r3, #5
	ldr	r2, .L1827+4
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r7, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r7, r2]
	ldr	r3, [r3, r1]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1827+8
	bl	.L7
	subs	r2, r0, #0
	beq	.L1763
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1763
	movs	r1, #16
	add	r6, sp, #16
	mov	r8, r1
	add	r5, sp, #28
	movs	r4, r5
	movs	r1, r6
	adds	r3, r7, #6
	adds	r2, r2, #30
	add	r8, r8, r7
.L1766:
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
	bne	.L1766
	movs	r2, #10
	mov	ip, r2
	add	r3, sp, #28
	add	r3, r3, ip
	mov	r9, r3
	add	r3, sp, #28
.L1770:
	ldrh	r0, [r3]
	cmp	r0, #0
	beq	.LCB10547
	b	.L1821	@long jump
.LCB10547:
.L1767:
	adds	r3, r3, #2
	cmp	r3, r9
	bne	.L1770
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
	ldr	r3, .L1827+12
	str	r3, [sp, #4]
.L1778:
	ldrh	r7, [r6]
	cmp	r7, #0
	bne	.L1822
.L1773:
	adds	r6, r6, #2
	cmp	r6, r8
	bne	.L1778
	mov	r3, r10
	cmp	r3, #0
	beq	.LCB10577
	b	.L1823	@long jump
.LCB10577:
.L1779:
	movs	r3, #0
	movs	r6, #128
	str	r3, [sp, #12]
	ldr	r1, .L1827+16
	ldr	r2, .L1827+20
	ldr	r3, .L1827+24
	add	r0, sp, #12
	bl	.L7
	ldr	r3, .L1827+28
	bl	.L7
	ldr	r4, .L1827+32
	lsls	r6, r6, #24
.L1786:
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L1824
.L1781:
	adds	r5, r5, #2
	cmp	r5, r9
	bne	.L1786
.L1763:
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
.L1822:
	mov	r3, fp
	orrs	r7, r3
	ldr	r3, [sp, #4]
	bl	.L7
	movs	r1, r0
	lsls	r2, r7, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1774
.L1772:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1825
.L1774:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1772
	movs	r0, r7
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
	adds	r3, r3, #1
	mov	r10, r3
	b	.L1773
.L1824:
	orrs	r0, r6
	bl	.L331
	adds	r0, r0, #1
	bne	.L1781
	movs	r3, #0
	ldr	r7, .L1827+36
	ldrsb	r3, [r7, r3]
	cmp	r3, #0
	beq	.L1781
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1827+40
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1827+44
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1827+48
	ldr	r1, .L1827+52
	ldr	r0, .L1827+56
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1827+60
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1784
.L1819:
	movs	r2, #0
	movs	r3, #20
	ldrsb	r2, [r7, r2]
	add	r1, sp, #8
	strh	r3, [r1, #2]
	cmp	r2, #0
	beq	.L1781
	ldr	r3, .L1827+64
	ldrh	r7, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1827+68
	lsls	r0, r0, #16
	ldr	r3, .L1827+72
	lsrs	r0, r0, #16
	add	r7, r7, ip
	bl	.L7
	ldrh	r1, [r0]
	add	r3, sp, #8
	movs	r2, #2
	adds	r1, r7, r1
	adds	r0, r3, #2
	ldr	r3, .L1827+76
	bl	.L7
	b	.L1781
.L1821:
	add	r1, sp, #16
	ldrh	r4, [r1]
	movs	r2, #0
	cmp	r4, r0
	beq	.L1826
.L1768:
	adds	r2, r2, #1
	adds	r1, r1, #2
	cmp	r2, #5
	bne	.LCB10722
	b	.L1767	@long jump
.LCB10722:
	ldrh	r4, [r1]
	cmp	r4, r0
	bne	.L1768
.L1826:
	movs	r4, #8
	movs	r1, #0
	add	r0, sp, #8
	lsls	r2, r2, #1
	adds	r0, r0, r4
	strh	r1, [r3]
	strh	r1, [r0, r2]
	b	.L1767
.L1823:
	bl	REW_refactorSupply
	b	.L1779
.L1825:
	movs	r3, #0
	ldr	r4, .L1827+36
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	bne	.LCB10747
	b	.L1773	@long jump
.LCB10747:
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1827+40
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1827+44
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1827+48
	ldr	r1, .L1827+80
	ldr	r0, .L1827+56
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1827+60
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1776
.L1818:
	movs	r2, #0
	movs	r3, #19
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #12]
	cmp	r2, #0
	bne	.LCB10778
	b	.L1773	@long jump
.LCB10778:
	ldr	r3, .L1827+64
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1827+68
	lsls	r0, r0, #16
	ldr	r3, .L1827+72
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #2
	ldr	r3, .L1827+76
	adds	r1, r4, r1
	add	r0, sp, #12
	bl	.L7
	b	.L1773
.L1776:
	movs	r0, #100
	ldr	r3, .L1827+84
	bl	.L7
	b	.L1818
.L1784:
	movs	r0, #100
	ldr	r3, .L1827+84
	bl	.L7
	b	.L1819
.L1828:
	.align	2
.L1827:
	.word	memset
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetConvoyItemArray
	.word	gGenericBuffer
	.word	83886130
	.word	CpuSet
	.word	ShrinkConvoyItemList
	.word	AddItemToConvoy
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC508
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	.LC661
	.word	m4aSongNumStart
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
	ldr	r5, .L1893
	add	r0, sp, #8
	bl	.L11
	movs	r2, #10
	movs	r1, #0
	add	r0, sp, #20
	bl	.L11
	movs	r3, #5
	ldr	r2, .L1893+4
	ldr	r1, [r2]
	movs	r2, #4
	ldrsb	r3, [r7, r3]
	lsls	r3, r3, #2
	ldrsb	r2, [r7, r2]
	ldr	r3, [r3, r1]
	ldrsb	r0, [r3, r2]
	ldr	r3, .L1893+8
	bl	.L7
	subs	r2, r0, #0
	beq	.L1829
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1829
	add	r5, sp, #8
	add	r6, sp, #20
	movs	r4, r6
	movs	r1, r5
	adds	r3, r7, #6
	adds	r2, r2, #30
	adds	r7, r7, #16
.L1832:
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
	bne	.L1832
	movs	r2, #10
	mov	ip, r2
	add	r3, sp, #20
	add	r3, r3, ip
	mov	r8, r3
	add	r3, sp, #20
.L1836:
	ldrh	r0, [r3]
	cmp	r0, #0
	beq	.LCB10911
	b	.L1887	@long jump
.LCB10911:
.L1833:
	adds	r3, r3, #2
	cmp	r3, r8
	bne	.L1836
	movs	r3, #0
	mov	r9, r3
	movs	r3, #128
	lsls	r3, r3, #24
	mov	fp, r3
	ldr	r3, .L1893+12
	mov	r10, r3
.L1844:
	ldrh	r7, [r6]
	cmp	r7, #0
	bne	.L1888
.L1839:
	adds	r6, r6, #2
	cmp	r6, r8
	bne	.L1844
	mov	r3, r9
	cmp	r3, #0
	beq	.LCB10936
	b	.L1889	@long jump
.LCB10936:
.L1845:
	movs	r3, #0
	movs	r7, #128
	str	r3, [sp, #4]
	ldr	r1, .L1893+16
	ldr	r2, .L1893+20
	ldr	r3, .L1893+24
	add	r0, sp, #4
	bl	.L7
	ldr	r3, .L1893+28
	bl	.L7
	add	r4, sp, #8
	ldr	r6, .L1893+32
	adds	r4, r4, #10
	lsls	r7, r7, #24
.L1852:
	ldrh	r0, [r5]
	cmp	r0, #0
	bne	.L1890
.L1847:
	adds	r5, r5, #2
	cmp	r4, r5
	bne	.L1852
.L1829:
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
.L1888:
	mov	r3, fp
	orrs	r7, r3
	bl	.L13
	movs	r1, r0
	lsls	r2, r7, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1840
.L1838:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1891
.L1840:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1838
	movs	r0, r7
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
	adds	r3, r3, #1
	mov	r9, r3
	b	.L1839
.L1890:
	orrs	r0, r7
	bl	.L16
	adds	r0, r0, #1
	bne	.L1847
	ldr	r3, .L1893+36
	mov	r8, r3
	ldrb	r3, [r3]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	beq	.L1847
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1893+40
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1893+44
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1893+48
	ldr	r1, .L1893+52
	ldr	r0, .L1893+56
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1893+60
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1850
.L1885:
	mov	r3, r8
	movs	r2, #0
	mov	r1, sp
	ldrsb	r2, [r3, r2]
	movs	r3, #22
	strh	r3, [r1, #2]
	cmp	r2, #0
	beq	.L1847
	ldr	r3, .L1893+64
	ldrh	r1, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	r8, r3
	ldr	r0, .L1893+68
	lsls	r0, r0, #16
	ldr	r3, .L1893+72
	lsrs	r0, r0, #16
	add	r8, r8, r1
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	add	r1, r1, r8
	adds	r0, r3, #2
	ldr	r3, .L1893+76
	bl	.L7
	b	.L1847
.L1887:
	add	r1, sp, #8
	ldrh	r4, [r1]
	movs	r2, #0
	cmp	r4, r0
	beq	.L1892
.L1834:
	adds	r2, r2, #1
	adds	r1, r1, #2
	cmp	r2, #5
	bne	.LCB11085
	b	.L1833	@long jump
.LCB11085:
	ldrh	r4, [r1]
	cmp	r4, r0
	bne	.L1834
.L1892:
	mov	r0, sp
	movs	r4, #8
	movs	r1, #0
	lsls	r2, r2, #1
	adds	r0, r0, r4
	strh	r1, [r3]
	strh	r1, [r0, r2]
	b	.L1833
.L1889:
	bl	REW_refactorSupply
	b	.L1845
.L1891:
	movs	r3, #0
	ldr	r4, .L1893+36
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	bne	.LCB11110
	b	.L1839	@long jump
.LCB11110:
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1893+40
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1893+44
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1893+48
	ldr	r1, .L1893+80
	ldr	r0, .L1893+56
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1893+60
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1842
.L1884:
	movs	r2, #0
	movs	r3, #21
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #4]
	cmp	r2, #0
	bne	.LCB11141
	b	.L1839	@long jump
.LCB11141:
	ldr	r3, .L1893+64
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1893+68
	lsls	r0, r0, #16
	ldr	r3, .L1893+72
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #2
	ldr	r3, .L1893+76
	adds	r1, r4, r1
	add	r0, sp, #4
	bl	.L7
	b	.L1839
.L1842:
	movs	r0, #100
	ldr	r3, .L1893+84
	bl	.L7
	b	.L1884
.L1850:
	movs	r0, #100
	ldr	r3, .L1893+84
	bl	.L7
	b	.L1885
.L1894:
	.align	2
.L1893:
	.word	memset
	.word	gBmMapUnit
	.word	GetUnit
	.word	GetConvoyItemArray
	.word	gGenericBuffer
	.word	83886130
	.word	CpuSet
	.word	ShrinkConvoyItemList
	.word	AddItemToConvoy
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC508
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	.LC661
	.word	m4aSongNumStart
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrh	r4, [r0, #4]
	sub	sp, sp, #12
	movs	r0, r4
	ldr	r3, .L1913
	bl	.L7
	adds	r0, r0, #1
	beq	.L1912
	ldr	r3, .L1913+4
	bl	.L7
	movs	r5, #128
	movs	r1, r0
	lsls	r5, r5, #24
	orrs	r5, r4
	lsls	r2, r5, #16
	movs	r4, r0
	lsrs	r2, r2, #16
	adds	r1, r1, #200
	b	.L1903
.L1901:
	adds	r4, r4, #2
	cmp	r1, r4
	beq	.L1902
.L1903:
	ldrh	r3, [r4]
	cmp	r3, r2
	bne	.L1901
	movs	r0, r5
	bl	REW_conseqItemRemovedSupply
	movs	r3, #0
	strh	r3, [r4]
.L1902:
	bl	REW_refactorSupply
.L1895:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5}
	pop	{r0}
	bx	r0
.L1912:
	movs	r3, #0
	ldr	r4, .L1913+8
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1895
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1913+12
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1913+16
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1913+20
	ldr	r1, .L1913+24
	ldr	r0, .L1913+28
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1913+32
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1898
.L1911:
	movs	r2, #0
	movs	r3, #16
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #6]
	cmp	r2, #0
	beq	.L1895
	ldr	r3, .L1913+36
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1913+40
	lsls	r0, r0, #16
	ldr	r3, .L1913+44
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L1913+48
	bl	.L7
	b	.L1895
.L1898:
	movs	r0, #100
	ldr	r3, .L1913+52
	bl	.L7
	b	.L1911
.L1914:
	.align	2
.L1913:
	.word	GetConvoyItemSlot
	.word	GetConvoyItemArray
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC640
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
	.size	REW_redoItemRemovedSupply, .-REW_redoItemRemovedSupply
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
	ldr	r3, .L1918
	push	{r4, r5, lr}
	ldr	r5, [r3]
	ldr	r3, .L1918+4
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1918+8
	lsls	r0, r0, #16
	sub	sp, sp, #12
	ldr	r3, .L1918+12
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
.L1919:
	.align	2
.L1918:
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
	ldr	r3, .L1921
	@ sp needed
	bl	.L7
	ldr	r3, .L1921+4
	movs	r1, #3
	ldr	r0, .L1921+8
	bl	.L7
	movs	r3, #0
	str	r3, [r0, #80]
	str	r3, [r0, #84]
	movs	r0, #23
	pop	{r4}
	pop	{r1}
	bx	r1
.L1922:
	.align	2
.L1921:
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
	mov	lr, r10
	mov	r6, r8
	mov	r7, r9
	push	{r6, r7, lr}
	ldrb	r3, [r1]
	movs	r6, r0
	movs	r5, r1
	mov	r10, r2
	sub	sp, sp, #80
	cmp	r3, #2
	bne	.L1924
	ldrb	r4, [r1, #1]
	adds	r3, r3, #1
	ands	r3, r4
	cmp	r3, #1
	bne	.LCB11446
	b	.L1985	@long jump
.LCB11446:
	cmp	r3, #2
	beq	.LCB11448
	b	.L1927	@long jump
.LCB11448:
	adds	r3, r3, #61
	bics	r4, r3
	movs	r3, r4
	adds	r3, r3, #63
	lsls	r3, r3, #24
	lsrs	r3, r3, #24
	cmp	r4, r3
	bgt	.L1933
	ldr	r3, .L1986
	mov	r8, r3
	movs	r3, #63
	mov	r9, r3
	b	.L1928
.L1931:
	mov	r2, r9
	ldrb	r3, [r5, #1]
	bics	r3, r2
	adds	r3, r3, #63
	lsls	r3, r3, #24
	adds	r4, r4, #1
	lsrs	r3, r3, #24
	cmp	r3, r4
	blt	.L1933
.L1928:
	movs	r0, r4
	bl	.L15
	subs	r7, r0, #0
	beq	.L1931
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1931
	movs	r1, #16
	ldrb	r2, [r5, #4]
	ldrsb	r1, [r0, r1]
	cmp	r1, r2
	bne	.L1931
	movs	r1, #17
	ldrb	r2, [r5, #5]
	ldrsb	r1, [r0, r1]
	cmp	r1, r2
	bne	.L1931
	movs	r1, #63
	ldrb	r2, [r5, #1]
	bics	r2, r1
	adds	r2, r2, #63
	lsls	r2, r2, #24
	lsrs	r2, r2, #24
	cmp	r2, r4
	bge	.L1926
.L1933:
	movs	r3, #0
	ldr	r4, .L1986+4
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1923
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1986+8
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1986+12
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1986+16
	ldr	r1, .L1986+20
	ldr	r0, .L1986+24
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1986+28
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bmi	.LCB11531
	b	.L1935	@long jump
.LCB11531:
.L1981:
	movs	r3, #0
	movs	r2, #32
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #8]
	cmp	r3, #0
	beq	.LCB11540
	b	.L1984	@long jump
.LCB11540:
	b	.L1923
.L1924:
	ldr	r2, .L1986+32
	ldrb	r3, [r1, #5]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrb	r2, [r5, #4]
	ldrb	r0, [r3, r2]
	ldr	r3, .L1986
	bl	.L7
	subs	r7, r0, #0
	bne	.LCB11556
	b	.L1942	@long jump
.LCB11556:
	ldr	r3, [r0]
	cmp	r3, #0
	bne	.LCB11559
	b	.L1942	@long jump
.LCB11559:
.L1926:
	ldr	r2, [r7, #4]
	ldrh	r0, [r3]
	ldr	r3, .L1986+36
	ldrb	r4, [r2, #4]
	bl	.L7
	ldr	r3, .L1986+40
	movs	r1, r0
	mov	r0, r10
	bl	.L7
	ldr	r3, .L1986+44
	movs	r0, r7
	bl	.L7
	movs	r3, #1
	movs	r2, r4
	movs	r1, #0
	str	r0, [sp]
	ldr	r4, .L1986+48
	rsbs	r3, r3, #0
	movs	r0, #0
	bl	.L331
	movs	r3, #128
	movs	r2, #70
	lsls	r3, r3, #3
	str	r0, [r6, #80]
	ldr	r1, [r0, #48]
	strh	r3, [r0, r2]
	ldr	r4, .L1986+52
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
	ldr	r3, .L1986+56
	bl	.L7
.L1923:
	add	sp, sp, #80
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L1985:
	movs	r3, #0
	movs	r2, #0
	adds	r1, r1, #6
	add	r0, sp, #8
	bl	REW_loadUnit
	add	r7, sp, #8
	ldr	r3, [sp, #8]
	b	.L1926
.L1927:
	ldr	r2, .L1986+32
	ldrb	r3, [r1, #5]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrb	r2, [r5, #4]
	ldrb	r0, [r3, r2]
	ldr	r3, .L1986
	bl	.L7
	subs	r7, r0, #0
	beq	.L1938
	ldr	r3, [r0]
	cmp	r3, #0
	bne	.L1926
.L1938:
	movs	r3, #0
	ldr	r4, .L1986+4
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1923
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1986+8
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1986+12
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1986+16
	ldr	r1, .L1986+20
	ldr	r0, .L1986+24
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1986+28
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1940
.L1982:
	movs	r2, #0
	movs	r3, #33
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #8]
	cmp	r2, #0
	bne	.L1984
	b	.L1923
.L1942:
	movs	r3, #0
	ldr	r4, .L1986+4
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1923
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L1986+8
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L1986+12
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L1986+16
	ldr	r1, .L1986+20
	ldr	r0, .L1986+24
	bl	.L7
	movs	r2, #65
	ldr	r3, .L1986+28
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L1944
.L1983:
	movs	r2, #0
	movs	r3, #34
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #8]
	cmp	r2, #0
	beq	.L1923
.L1984:
	ldr	r3, .L1986+60
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L1986+64
	lsls	r0, r0, #16
	ldr	r3, .L1986+68
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #2
	ldr	r3, .L1986+72
	adds	r1, r4, r1
	add	r0, sp, #8
	bl	.L7
	b	.L1923
.L1944:
	movs	r0, #100
	ldr	r3, .L1986+76
	bl	.L7
	b	.L1983
.L1940:
	movs	r0, #100
	ldr	r3, .L1986+76
	bl	.L7
	b	.L1982
.L1935:
	movs	r0, #100
	ldr	r3, .L1986+76
	bl	.L7
	b	.L1981
.L1987:
	.align	2
.L1986:
	.word	GetUnit
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gBmMapUnit
	.word	GetStringFromIndex
	.word	Text_DrawString
	.word	GetUnitSpritePalette
	.word	StartMuInternal
	.word	-3073
	.word	SetMuFacing
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	mov	lr, r10
	mov	r6, r8
	mov	r7, r9
	push	{r6, r7, lr}
	ldrb	r3, [r1]
	mov	r10, r0
	movs	r5, r1
	movs	r6, r2
	sub	sp, sp, #80
	cmp	r3, #2
	beq	.L2037
	cmp	r3, #65
	beq	.L2038
.L1988:
	add	sp, sp, #80
	@ sp needed
	pop	{r5, r6, r7}
	mov	r10, r7
	mov	r9, r6
	mov	r8, r5
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L2038:
	ldrb	r3, [r1, #1]
	lsls	r3, r3, #31
	bpl	.LCB11837
	b	.L2039	@long jump
.LCB11837:
	movs	r0, #27
	ldr	r3, .L2041
	bl	.L7
	movs	r1, r0
.L2008:
	movs	r0, r6
	ldr	r3, .L2041+4
	bl	.L7
	b	.L1988
.L2037:
	ldrb	r4, [r1, #1]
	adds	r3, r3, #1
	ands	r3, r4
	cmp	r3, #1
	bne	.LCB11857
	b	.L2040	@long jump
.LCB11857:
	cmp	r3, #2
	bne	.L1992
	adds	r3, r3, #61
	bics	r4, r3
	movs	r3, r4
	adds	r3, r3, #63
	lsls	r3, r3, #24
	lsrs	r3, r3, #24
	cmp	r4, r3
	bgt	.L1998
	ldr	r3, .L2041+8
	mov	r8, r3
	movs	r3, #63
	mov	r9, r3
	b	.L1993
.L1996:
	mov	r2, r9
	ldrb	r3, [r5, #1]
	bics	r3, r2
	adds	r3, r3, #63
	lsls	r3, r3, #24
	adds	r4, r4, #1
	lsrs	r3, r3, #24
	cmp	r3, r4
	blt	.L1998
.L1993:
	movs	r0, r4
	bl	.L15
	subs	r7, r0, #0
	beq	.L1996
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L1996
	movs	r1, #16
	ldrb	r2, [r5, #4]
	ldrsb	r1, [r0, r1]
	cmp	r1, r2
	bne	.L1996
	movs	r1, #17
	ldrb	r2, [r5, #5]
	ldrsb	r1, [r0, r1]
	cmp	r1, r2
	bne	.L1996
	movs	r1, #63
	ldrb	r2, [r5, #1]
	bics	r2, r1
	adds	r2, r2, #63
	lsls	r2, r2, #24
	lsrs	r2, r2, #24
	cmp	r4, r2
	ble	.L1991
.L1998:
	movs	r3, #0
	ldr	r4, .L2041+12
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L1988
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L2041+16
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L2041+20
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L2041+24
	ldr	r1, .L2041+28
	ldr	r0, .L2041+32
	bl	.L7
	movs	r2, #65
	ldr	r3, .L2041+36
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bmi	.LCB11942
	b	.L2000	@long jump
.LCB11942:
.L2034:
	movs	r3, #0
	movs	r2, #35
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #8]
	cmp	r3, #0
	beq	.LCB11951
	b	.L2036	@long jump
.LCB11951:
	b	.L1988
.L1992:
	ldr	r2, .L2041+40
	ldrb	r3, [r1, #5]
	ldr	r1, [r2]
	lsls	r3, r3, #2
	ldr	r3, [r3, r1]
	ldrb	r2, [r5, #4]
	ldrb	r0, [r3, r2]
	ldr	r3, .L2041+8
	bl	.L7
	subs	r7, r0, #0
	beq	.L2003
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L2003
.L1991:
	ldr	r2, [r7, #4]
	ldrh	r0, [r3]
	ldr	r3, .L2041+44
	ldrb	r5, [r2, #4]
	bl	.L7
	ldr	r3, .L2041+4
	movs	r1, r0
	movs	r0, r6
	bl	.L7
	movs	r0, r6
	ldr	r3, .L2041+48
	bl	.L7
	ldr	r3, .L2041+52
	movs	r4, r0
	movs	r0, r7
	bl	.L7
	movs	r3, #1
	movs	r2, r5
	str	r0, [sp]
	movs	r1, #0
	ldr	r5, .L2041+56
	rsbs	r3, r3, #0
	movs	r0, #0
	bl	.L11
	mov	r3, r10
	str	r0, [r3, #84]
	movs	r3, #128
	movs	r2, #70
	lsls	r3, r3, #3
	strh	r3, [r0, r2]
	ldr	r1, [r0, #48]
	ldr	r5, .L2041+60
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
	ldr	r3, .L2041+64
	bl	.L7
	b	.L1988
.L2039:
	movs	r0, #51
	ldr	r3, .L2041
	bl	.L7
	movs	r1, r0
	b	.L2008
.L2040:
	movs	r3, #0
	movs	r2, #0
	adds	r1, r1, #6
	add	r0, sp, #8
	bl	REW_loadUnit
	add	r7, sp, #8
	ldr	r3, [sp, #8]
	b	.L1991
.L2003:
	movs	r3, #0
	ldr	r4, .L2041+12
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	bne	.LCB12052
	b	.L1988	@long jump
.LCB12052:
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L2041+16
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L2041+20
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L2041+24
	ldr	r1, .L2041+28
	ldr	r0, .L2041+32
	bl	.L7
	movs	r2, #65
	ldr	r3, .L2041+36
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L2005
.L2035:
	movs	r2, #0
	movs	r3, #36
	mov	r1, sp
	ldrsb	r2, [r4, r2]
	strh	r3, [r1, #8]
	cmp	r2, #0
	bne	.LCB12084
	b	.L1988	@long jump
.LCB12084:
.L2036:
	ldr	r3, .L2041+68
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L2041+72
	lsls	r0, r0, #16
	ldr	r3, .L2041+76
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	ldrh	r1, [r0]
	movs	r2, #2
	ldr	r3, .L2041+80
	adds	r1, r4, r1
	add	r0, sp, #8
	bl	.L7
	b	.L1988
.L2005:
	movs	r0, #100
	ldr	r3, .L2041+84
	bl	.L7
	b	.L2035
.L2000:
	movs	r0, #100
	ldr	r3, .L2041+84
	bl	.L7
	b	.L2034
.L2042:
	.align	2
.L2041:
	.word	GetTerrainName
	.word	Text_DrawString
	.word	GetUnit
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC173
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gBmMapUnit
	.word	GetStringFromIndex
	.word	Text_GetCursor
	.word	GetUnitSpritePalette
	.word	StartMuInternal
	.word	-3073
	.word	SetMuFacing
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	ldr	r4, .L2054
	ldrh	r3, [r1, #2]
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	ands	r6, r3
	tst	r2, r3
	beq	.L2044
	adds	r3, r3, #4
	subs	r3, r3, r6
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L2044:
	ldrh	r2, [r0, #2]
	adds	r3, r1, r3
	adds	r0, r0, r2
	cmp	r3, r0
	bcs	.L2045
	ldrb	r2, [r3]
	cmp	r2, #65
	beq	.L2053
.L2048:
	@ sp needed
	movs	r0, r4
	ldr	r3, .L2054+4
	bl	.L7
	ldr	r3, .L2054+8
	movs	r1, r0
	movs	r0, r5
	bl	.L7
	pop	{r4, r5, r6}
	pop	{r0}
	bx	r0
.L2053:
	ldrb	r2, [r3, #6]
	ldrb	r1, [r3, #5]
	ldrb	r0, [r3, #4]
	ldr	r3, .L2054+12
	bl	.L7
	cmp	r0, #0
	bne	.L2048
	ldr	r4, .L2054+16
	lsls	r4, r4, #16
	lsrs	r4, r4, #16
	b	.L2048
.L2045:
	movs	r3, #0
	ldrb	r3, [r3]
	.inst	0xdeff
.L2055:
	.align	2
.L2054:
	.word	REW_txtCombat
	.word	GetStringFromIndex
	.word	Text_DrawString
	.word	GetTypedTrapAt
	.word	REW_txtObstacleDestroyed
	.size	REW_displayCombatVerb, .-REW_displayCombatVerb
	.section	.rodata.str1.4
	.align	2
.LC786:
	.ascii	".\000"
	.align	2
.LC804:
	.ascii	"Could not recognise action\000"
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	ldr	r3, .L2104
	movs	r4, r0
	movs	r0, #166
	mov	r8, r3
	movs	r2, r3
	movs	r1, #0
	push	{lr}
	lsls	r0, r0, #3
	sub	sp, sp, #8
	adds	r2, r2, #48
	add	r0, r0, r8
.L2057:
	movs	r3, r2
	subs	r3, r3, #48
.L2058:
	strh	r1, [r3]
	adds	r3, r3, #2
	cmp	r3, r2
	bne	.L2058
	adds	r3, r3, #64
	movs	r2, r3
	cmp	r3, r0
	bne	.L2057
	movs	r3, #41
	movs	r7, r4
	ldrb	r3, [r4, r3]
	adds	r7, r7, #48
	lsls	r2, r3, #27
	bpl	.L2061
	adds	r7, r7, #8
.L2061:
	movs	r2, #16
	eors	r3, r2
	movs	r2, #41
	movs	r0, r7
	strb	r3, [r4, r2]
	ldr	r3, .L2104+4
	bl	.L7
	movs	r1, #2
	movs	r0, r7
	ldr	r3, .L2104+8
	bl	.L7
	movs	r1, #3
	ldr	r2, [r4, #44]
	ldr	r0, .L2104+12
	adds	r5, r2, #4
.L2062:
	subs	r6, r5, #0
	beq	.L2072
.L2081:
	ldrb	r3, [r6]
	ldrsb	r5, [r0, r3]
	cmp	r5, #0
	bne	.L2103
	movs	r5, r1
	ldrh	r3, [r6, #2]
	ands	r5, r3
	tst	r1, r3
	beq	.L2079
	adds	r3, r3, #4
	subs	r3, r3, r5
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L2079:
	adds	r6, r6, r3
	ldrh	r3, [r2, #2]
	adds	r3, r2, r3
	movs	r5, #0
	cmp	r6, r3
	bcs	.L2062
	cmp	r6, #0
	bne	.L2081
.L2072:
	movs	r0, #0
	ldr	r3, .L2104+16
	bl	.L7
	add	sp, sp, #8
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L2103:
	cmp	r3, #20
	bne	.LCB12338
	b	.L2064	@long jump
.LCB12338:
	bhi	.L2065
	cmp	r3, #1
	beq	.L2066
	cmp	r3, #2
	bne	.L2068
	movs	r2, r7
	movs	r1, r6
	movs	r0, r4
	bl	REW_displayActor
	movs	r2, r7
	movs	r1, r6
	ldr	r0, [r4, #44]
	bl	REW_displayCombatVerb
	movs	r2, #3
	movs	r0, r2
	ldrh	r1, [r6, #2]
	ldr	r3, [r4, #44]
	ands	r0, r1
	tst	r2, r1
	beq	.L2070
	adds	r1, r1, #4
	subs	r1, r1, r0
	lsls	r1, r1, #16
	lsrs	r1, r1, #16
.L2070:
	ldrh	r2, [r3, #2]
	adds	r1, r6, r1
	adds	r3, r3, r2
	cmp	r1, r3
	sbcs	r3, r3, r3
	movs	r2, r7
	movs	r0, r4
	ands	r1, r3
	bl	REW_displayTarget
	movs	r0, r7
	ldr	r1, .L2104+20
	ldr	r3, .L2104+24
	bl	.L7
	movs	r0, r7
	ldr	r1, .L2104+28
	ldr	r3, .L2104+32
	bl	.L7
	b	.L2072
.L2066:
	movs	r0, r4
	movs	r2, r7
	movs	r1, r6
	bl	REW_displayActor
	ldr	r0, .L2104+36
.L2101:
	lsls	r0, r0, #16
	ldr	r3, .L2104+40
	lsrs	r0, r0, #16
	bl	.L7
	ldr	r3, .L2104+44
	movs	r1, r0
	movs	r0, r7
	bl	.L7
	movs	r0, r7
	ldr	r1, .L2104+48
	ldr	r3, .L2104+32
	bl	.L7
	b	.L2072
.L2065:
	cmp	r3, #64
	bne	.L2068
	ldr	r3, .L2104+52
	ldrb	r3, [r3, #15]
	cmp	r3, #0
	beq	.L2073
	cmp	r3, #128
	beq	.L2074
	movs	r0, r7
	movs	r1, #4
	ldr	r3, .L2104+56
	bl	.L7
	ldr	r0, .L2104+60
	b	.L2101
.L2068:
	movs	r3, #0
	ldr	r4, .L2104+64
	ldrsb	r3, [r4, r3]
	cmp	r3, #0
	beq	.L2072
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L2104+68
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L2104+72
	lsls	r1, r1, #6
	bl	.L7
	movs	r3, #166
	lsls	r3, r3, #5
	mov	ip, r3
	mov	r0, r8
	ldr	r3, .L2104+76
	ldr	r1, .L2104+80
	add	r0, r0, ip
	bl	.L7
	movs	r2, #65
	ldr	r3, .L2104+52
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L2077
.L2100:
	movs	r3, #0
	movs	r2, #8
	mov	r1, sp
	ldrsb	r3, [r4, r3]
	strh	r2, [r1, #6]
	cmp	r3, #0
	bne	.LCB12470
	b	.L2072	@long jump
.LCB12470:
	ldr	r3, .L2104+84
	ldrh	r4, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L2104+88
	lsls	r0, r0, #16
	ldr	r3, .L2104+92
	lsrs	r0, r0, #16
	add	r4, r4, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r4, r1
	adds	r0, r3, #6
	ldr	r3, .L2104+96
	bl	.L7
	b	.L2072
.L2064:
	movs	r0, r4
	movs	r2, r7
	movs	r1, r6
	bl	REW_displayActor
	ldr	r0, .L2104+100
	b	.L2101
.L2074:
	movs	r0, r7
	movs	r1, #1
	ldr	r3, .L2104+56
	bl	.L7
	ldr	r0, .L2104+104
	b	.L2101
.L2073:
	ldr	r0, .L2104+108
	b	.L2101
.L2077:
	movs	r0, #100
	ldr	r3, .L2104+112
	bl	.L7
	b	.L2100
.L2105:
	.align	2
.L2104:
	.word	gBG0TilemapBuffer
	.word	ClearText
	.word	Text_SetCursor
	.word	actionDiffTypes
	.word	BG_EnableSync
	.word	.LC786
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
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC804
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	REW_txtOpenedChest
	.word	REW_txtPhaseRed
	.word	REW_txtPhaseBlue
	.word	m4aSongNumStart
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
	bpl	.L2107
	movs	r5, r0
	ldr	r3, .L2140
	ldrh	r6, [r3, #16]
	adds	r5, r5, #64
	lsls	r3, r6, #31
	bpl	.L2109
	adds	r5, r5, #8
.L2109:
	movs	r0, r5
	ldr	r3, .L2140+4
	bl	.L7
	movs	r1, #2
	movs	r0, r5
	ldr	r3, .L2140+8
	bl	.L7
	cmp	r6, #9
	ble	.L2135
	cmp	r6, #99
	bgt	.LCB12595
	b	.L2136	@long jump
.LCB12595:
.L2111:
	ldr	r1, .L2140+12
	ldr	r3, .L2140+16
	movs	r0, r5
	bl	.L7
	movs	r2, #41
	movs	r1, #2
	ldrb	r3, [r4, r2]
	bics	r3, r1
	strb	r3, [r4, r2]
.L2107:
	lsls	r2, r3, #31
	bpl	.L2112
	ldr	r2, .L2140
	ldrb	r2, [r2, #15]
	cmp	r2, #64
	beq	.L2118
	subs	r2, r2, #128
	rsbs	r1, r2, #0
	adcs	r2, r2, r1
	lsls	r2, r2, #12
.L2113:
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
.L2112:
	movs	r2, #4
	movs	r5, r2
	ldr	r0, [r4, #92]
	ands	r5, r3
	tst	r2, r3
	beq	.L2114
	cmp	r0, #0
	beq	.L2137
.L2115:
	movs	r2, #8
	movs	r5, r2
	ldr	r0, [r4, #96]
	ands	r5, r3
	tst	r2, r3
	beq	.L2116
.L2139:
	cmp	r0, #0
	beq	.L2138
.L2117:
	ldr	r3, .L2140+20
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
.L2114:
	cmp	r0, #0
	beq	.L2115
	ldr	r3, .L2140+24
	bl	.L7
	movs	r2, #8
	movs	r3, #41
	str	r5, [r4, #92]
	movs	r5, r2
	ldrb	r3, [r4, r3]
	ldr	r0, [r4, #96]
	ands	r5, r3
	tst	r2, r3
	bne	.L2139
.L2116:
	cmp	r0, #0
	beq	.L2117
	ldr	r3, .L2140+24
	bl	.L7
	str	r5, [r4, #96]
	b	.L2117
.L2118:
	movs	r2, #128
	lsls	r2, r2, #6
	b	.L2113
.L2135:
	movs	r0, r5
	movs	r1, #6
	ldr	r3, .L2140+28
	bl	.L7
	movs	r1, r6
	movs	r0, r5
	ldr	r3, .L2140+32
	bl	.L7
	b	.L2111
.L2138:
	ldr	r5, .L2140+36
	str	r0, [sp, #4]
	str	r0, [sp]
	movs	r3, #0
	movs	r0, r5
	movs	r2, #0
	movs	r1, #0
	ldr	r5, .L2140+40
	bl	.L11
	str	r0, [r4, #96]
	b	.L2117
.L2137:
	ldr	r5, .L2140+44
	movs	r3, #0
	str	r0, [sp, #4]
	str	r0, [sp]
	movs	r2, #0
	movs	r0, r5
	movs	r1, #0
	ldr	r5, .L2140+40
	bl	.L11
	movs	r3, #41
	str	r0, [r4, #92]
	ldrb	r3, [r4, r3]
	b	.L2115
.L2136:
	ldr	r3, .L2140+48
	movs	r1, #10
	movs	r0, r6
	bl	.L7
	ldr	r7, .L2140+32
	movs	r1, r0
	movs	r0, r5
	bl	.L12
	movs	r0, r5
	movs	r1, #16
	ldr	r3, .L2140+28
	bl	.L7
	movs	r0, r6
	ldr	r3, .L2140+52
	movs	r1, #10
	bl	.L7
	movs	r0, r5
	bl	.L12
	b	.L2111
.L2141:
	.align	2
.L2140:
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrh	r3, [r0, #2]
	movs	r5, r0
	adds	r4, r0, #4
	movs	r2, #3
	sub	sp, sp, #12
	adds	r0, r0, r3
	cmp	r3, #0
	beq	.L2142
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	beq	.L2144
.L2188:
	adds	r3, r3, #4
	subs	r3, r3, r1
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L2144:
	adds	r3, r4, r3
	cmp	r3, r0
	bcs	.L2145
.L2189:
	cmp	r3, #0
	beq	.L2145
	movs	r4, r3
	movs	r1, r2
	ldrh	r3, [r4, #2]
	ands	r1, r3
	tst	r2, r3
	bne	.L2188
	adds	r3, r4, r3
	cmp	r3, r0
	bcc	.L2189
.L2145:
	ldr	r6, .L2190
.L2168:
	ldrb	r3, [r4]
	cmp	r3, #76
	bhi	.L2147
	lsls	r3, r3, #2
	ldr	r3, [r6, r3]
	mov	pc, r3
	.section	.rodata
	.align	2
.L2149:
	.word	.L2147
	.word	.L2162
	.word	.L2158
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2161
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2147
	.word	.L2160
	.word	.L2159
	.word	.L2158
	.word	.L2157
	.word	.L2157
	.word	.L2156
	.word	.L2155
	.word	.L2154
	.word	.L2153
	.word	.L2152
	.word	.L2151
	.word	.L2150
	.word	.L2148
	.text
.L2160:
	movs	r0, r4
	bl	REW_undoPhaseChange
.L2147:
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L2168
.L2142:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L2157:
	ldrb	r0, [r4, #1]
	ldr	r3, .L2190+4
	bl	.L7
	cmp	r0, #0
	beq	.L2147
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L2147
	ldr	r3, .L2190+8
	bl	.L7
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L2168
	b	.L2142
.L2158:
	movs	r0, r4
	bl	REW_undoCombat
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L2168
	b	.L2142
.L2151:
	movs	r0, r4
	bl	REW_undoUnitSupplyExchange
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	bne	.L2168
	b	.L2142
.L2152:
	movs	r0, #128
	ldrh	r3, [r4, #4]
	lsls	r0, r0, #24
	orrs	r0, r3
	ldr	r3, .L2190+12
	bl	.L7
	adds	r0, r0, #1
	bne	.L2147
	movs	r3, #0
	ldr	r7, .L2190+16
	ldrsb	r3, [r7, r3]
	cmp	r3, #0
	beq	.L2147
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L2190+20
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L2190+24
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L2190+28
	ldr	r1, .L2190+32
	ldr	r0, .L2190+36
	bl	.L7
	movs	r2, #65
	ldr	r3, .L2190+40
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bmi	.LCB12960
	b	.L2166	@long jump
.LCB12960:
.L2186:
	movs	r3, #0
	movs	r2, #18
	mov	r1, sp
	ldrsb	r3, [r7, r3]
	strh	r2, [r1, #6]
	cmp	r3, #0
	beq	.L2147
	ldr	r3, .L2190+44
	ldrh	r7, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	ip, r3
	ldr	r0, .L2190+48
	lsls	r0, r0, #16
	ldr	r3, .L2190+52
	lsrs	r0, r0, #16
	add	r7, r7, ip
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	adds	r1, r7, r1
	adds	r0, r3, #6
	ldr	r3, .L2190+56
	bl	.L7
	b	.L2147
.L2153:
	movs	r0, r4
	bl	REW_undoItemObtainedSupply
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB13000
	b	.L2168	@long jump
.LCB13000:
	b	.L2142
.L2154:
	movs	r0, r4
	bl	REW_redoItemObtainedUnit
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB13012
	b	.L2168	@long jump
.LCB13012:
	b	.L2142
.L2159:
	movs	r0, r4
	bl	REW_undoObstacleCombat
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB13024
	b	.L2168	@long jump
.LCB13024:
	b	.L2142
.L2162:
	movs	r0, r4
	bl	REW_undoWait
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB13036
	b	.L2168	@long jump
.LCB13036:
	b	.L2142
.L2161:
	movs	r0, r4
	bl	REW_undoChestOpened
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB13048
	b	.L2168	@long jump
.LCB13048:
	b	.L2142
.L2148:
	movs	r0, r4
	bl	REW_undoUnitMove
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB13060
	b	.L2168	@long jump
.LCB13060:
	b	.L2142
.L2150:
	movs	r0, r4
	movs	r1, #1
	bl	REW_doTrade
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB13073
	b	.L2168	@long jump
.LCB13073:
	b	.L2142
.L2155:
	movs	r0, r4
	bl	REW_undoItemObtainedUnit
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB13085
	b	.L2168	@long jump
.LCB13085:
	b	.L2142
.L2156:
	movs	r0, r4
	movs	r1, #1
	bl	REW_doInventoryReorder
	movs	r1, r4
	movs	r0, r5
	bl	REW_prevEntry
	subs	r4, r0, #0
	beq	.LCB13098
	b	.L2168	@long jump
.LCB13098:
	b	.L2142
.L2166:
	movs	r0, #100
	ldr	r3, .L2190+60
	bl	.L7
	b	.L2186
.L2191:
	.align	2
.L2190:
	.word	.L2149
	.word	GetUnit
	.word	ClearUnit
	.word	AddItemToConvoy
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC508
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, r8
	movs	r5, r0
	movs	r6, #3
	push	{lr}
	ldr	r7, .L2227
	sub	sp, sp, #8
	adds	r4, r0, #4
.L2214:
	ldrb	r3, [r4]
	cmp	r3, #76
	bhi	.L2193
	lsls	r3, r3, #2
	ldr	r3, [r7, r3]
	mov	pc, r3
	.section	.rodata
	.align	2
.L2195:
	.word	.L2193
	.word	.L2208
	.word	.L2204
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2207
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2193
	.word	.L2206
	.word	.L2205
	.word	.L2204
	.word	.L2203
	.word	.L2203
	.word	.L2202
	.word	.L2201
	.word	.L2200
	.word	.L2199
	.word	.L2198
	.word	.L2197
	.word	.L2196
	.word	.L2194
	.text
.L2206:
	movs	r0, r4
	bl	REW_redoPhaseChange
.L2193:
	movs	r2, r6
	ldrh	r3, [r4, #2]
	ands	r2, r3
	tst	r6, r3
	beq	.L2212
	adds	r3, r3, #4
	subs	r3, r3, r2
	lsls	r3, r3, #16
	lsrs	r3, r3, #16
.L2212:
	adds	r4, r4, r3
	ldrh	r3, [r5, #2]
	adds	r3, r5, r3
	cmp	r4, r3
	bcs	.L2192
	cmp	r4, #0
	bne	.L2214
.L2192:
	add	sp, sp, #8
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L2203:
	ldr	r3, .L2227+4
	adds	r0, r4, #4
	bl	.L7
	b	.L2193
.L2204:
	movs	r0, r4
	bl	REW_redoCombat
	b	.L2193
.L2197:
	movs	r0, r4
	bl	REW_redoUnitSupplyExchange
	b	.L2193
.L2198:
	movs	r0, r4
	bl	REW_undoItemObtainedSupply
	b	.L2193
.L2199:
	movs	r0, #128
	ldrh	r3, [r4, #4]
	lsls	r0, r0, #24
	orrs	r0, r3
	ldr	r3, .L2227+8
	bl	.L7
	adds	r0, r0, #1
	bne	.L2193
	ldr	r3, .L2227+12
	mov	r8, r3
	ldrb	r3, [r3]
	lsls	r3, r3, #24
	asrs	r3, r3, #24
	beq	.L2193
	movs	r1, #0
	movs	r0, #2
	ldr	r3, .L2227+16
	bl	.L7
	movs	r1, #224
	movs	r0, #2
	ldr	r3, .L2227+20
	lsls	r1, r1, #6
	bl	.L7
	ldr	r3, .L2227+24
	ldr	r1, .L2227+28
	ldr	r0, .L2227+32
	bl	.L7
	movs	r2, #65
	ldr	r3, .L2227+36
	ldrb	r3, [r3, r2]
	lsls	r3, r3, #30
	bpl	.L2210
.L2226:
	mov	r3, r8
	movs	r2, #18
	mov	r1, sp
	ldrb	r3, [r3]
	lsls	r3, r3, #24
	strh	r2, [r1, #6]
	asrs	r3, r3, #24
	beq	.L2193
	ldr	r3, .L2227+40
	ldrh	r1, [r3, #12]
	movs	r3, #224
	lsls	r3, r3, #20
	mov	r8, r3
	ldr	r0, .L2227+44
	lsls	r0, r0, #16
	ldr	r3, .L2227+48
	lsrs	r0, r0, #16
	add	r8, r8, r1
	bl	.L7
	mov	r3, sp
	ldrh	r1, [r0]
	movs	r2, #2
	add	r1, r1, r8
	adds	r0, r3, #6
	ldr	r3, .L2227+52
	bl	.L7
	b	.L2193
.L2200:
	movs	r0, r4
	bl	REW_undoItemObtainedUnit
	b	.L2193
.L2205:
	movs	r0, r4
	bl	REW_redoObstacleCombat
	b	.L2193
.L2208:
	movs	r0, r4
	bl	REW_redoWait
	b	.L2193
.L2207:
	movs	r0, r4
	bl	REW_redoChestOpened
	b	.L2193
.L2194:
	movs	r0, r4
	bl	REW_redoUnitMove
	b	.L2193
.L2196:
	movs	r1, #0
	movs	r0, r4
	bl	REW_doTrade
	b	.L2193
.L2201:
	movs	r0, r4
	bl	REW_redoItemObtainedUnit
	b	.L2193
.L2202:
	movs	r1, #0
	movs	r0, r4
	bl	REW_doInventoryReorder
	b	.L2193
.L2210:
	movs	r0, #100
	ldr	r3, .L2227+56
	bl	.L7
	b	.L2226
.L2228:
	.align	2
.L2227:
	.word	.L2195
	.word	LoadUnit
	.word	AddItemToConvoy
	.word	REW_debugActive
	.word	BG_SetPriority
	.word	SetupDebugFontForBG
	.word	PrintDebugStringToBG
	.word	.LC508
	.word	gBG0TilemapBuffer+5312
	.word	gPlaySt
	.word	gSaveBlockDecl
	.word	EMS_CHUNK_REWIND_DBG
	.word	MS_FindSuspendSaveChunk
	.word	WriteAndVerifySramFast
	.word	m4aSongNumStart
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
	ldr	r5, .L2301
	ldrh	r3, [r5, #16]
	mov	r8, r3
	ldr	r3, .L2301+4
	ldr	r3, [r3]
	ldrh	r3, [r3, #6]
	movs	r4, r0
	ldrb	r7, [r5, #15]
	lsls	r2, r3, #25
	bpl	.L2230
	movs	r2, #41
	ldrb	r2, [r0, r2]
	lsls	r2, r2, #29
	bpl	.L2230
	movs	r3, #65
	ldrb	r3, [r5, r3]
	lsls	r3, r3, #30
	bmi	.LCB13407
	b	.L2293	@long jump
.LCB13407:
.L2231:
	ldr	r3, .L2301+8
	ldr	r3, [r3]
	ldrh	r2, [r3, #2]
	ldr	r0, [r4, #44]
	ldr	r6, .L2301+12
	cmp	r2, #0
	beq	.L2232
	ldr	r2, [r6]
	ldr	r2, [r2, #4]
	cmp	r2, r0
	bne	.LCB13419
	b	.L2294	@long jump
.LCB13419:
.L2232:
	bl	REW_undo
	ldrb	r3, [r5, #15]
	cmp	r3, r7
	beq	.L2233
	movs	r2, #41
	movs	r1, #1
	ldrb	r3, [r4, r2]
	orrs	r3, r1
	strb	r3, [r4, r2]
.L2233:
	ldrh	r3, [r5, #16]
	cmp	r3, r8
	beq	.L2234
	movs	r2, #41
	movs	r1, #2
	ldrb	r3, [r4, r2]
	orrs	r3, r1
	strb	r3, [r4, r2]
.L2234:
	ldr	r2, [r6]
	ldr	r3, [r4, #44]
	adds	r2, r2, #8
	cmp	r3, r2
	bne	.LCB13446
	b	.L2235	@long jump
.LCB13446:
	ldrh	r2, [r3]
	cmp	r2, #0
	bne	.LCB13449
	b	.L2235	@long jump
.LCB13449:
	subs	r3, r3, r2
	movs	r2, #41
	str	r3, [r4, #44]
	ldrh	r3, [r3]
	ldrb	r2, [r4, r2]
	cmp	r3, #0
	bne	.LCB13456
	b	.L2295	@long jump
.LCB13456:
.L2236:
	movs	r3, #8
	orrs	r2, r3
	movs	r3, #41
	strb	r2, [r4, r3]
.L2292:
	movs	r0, r4
	bl	REW_uiRefresh
	ldr	r3, .L2301+16
	bl	.L7
	ldr	r3, .L2301+20
	bl	.L7
.L2229:
	@ sp needed
	pop	{r7}
	mov	r8, r7
	pop	{r4, r5, r6, r7}
	pop	{r0}
	bx	r0
.L2230:
	lsls	r2, r3, #24
	bpl	.L2238
	movs	r2, #41
	ldrb	r2, [r4, r2]
	lsls	r2, r2, #28
	bpl	.L2238
	movs	r3, #65
	ldrb	r3, [r5, r3]
	lsls	r3, r3, #30
	bmi	.LCB13504
	b	.L2296	@long jump
.LCB13504:
.L2239:
	ldr	r6, .L2301+12
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bne	.LCB13511
	b	.L2257	@long jump
.LCB13511:
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
.L2240:
	str	r0, [r4, #44]
	bl	REW_redo
	ldr	r3, .L2301+8
	ldr	r0, [r3]
	ldr	r3, [r6]
	ldr	r1, [r3, #4]
	ldrh	r3, [r0, #2]
	ldr	r2, [r4, #44]
	cmp	r3, #0
	beq	.L2241
	cmp	r2, r1
	bcs	.L2242
	movs	r3, #41
	ldrb	r0, [r5, #15]
	ldrb	r3, [r4, r3]
	cmp	r0, r7
	bne	.LCB13532
	b	.L2297	@long jump
.LCB13532:
.L2243:
	movs	r0, #1
	orrs	r3, r0
.L2246:
	ldrh	r0, [r5, #16]
	cmp	r0, r8
	beq	.L2247
.L2244:
	movs	r0, #2
	orrs	r3, r0
.L2247:
	cmp	r1, r2
	bhi	.L2245
	movs	r2, #8
	bics	r3, r2
.L2245:
	movs	r2, #4
	orrs	r3, r2
	movs	r2, #41
	strb	r3, [r4, r2]
	b	.L2292
.L2238:
	movs	r2, #2
	tst	r2, r3
	beq	.L2248
	movs	r3, #65
	ldrb	r3, [r5, r3]
	tst	r2, r3
	beq	.L2298
.L2249:
	ldr	r6, .L2301+12
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	ldr	r5, .L2301+16
	cmp	r0, r3
	bcs	.L2251
.L2250:
	ldrh	r3, [r0, #2]
	adds	r0, r0, r3
	str	r0, [r4, #44]
	bl	REW_redo
	bl	.L11
	ldr	r3, [r6]
	ldr	r0, [r4, #44]
	ldr	r3, [r3, #4]
	cmp	r0, r3
	bcc	.L2250
	ldr	r3, .L2301+8
	ldr	r0, [r3]
	ldrh	r3, [r0, #2]
	cmp	r3, #0
	beq	.L2251
	bl	REW_redo
.L2251:
	bl	.L11
	ldr	r3, .L2301+20
	bl	.L7
	movs	r1, #3
	movs	r0, r4
	ldr	r3, .L2301+24
	bl	.L7
	b	.L2229
.L2248:
	lsls	r3, r3, #31
	bmi	.LCB13622
	b	.L2229	@long jump
.LCB13622:
	movs	r3, #65
	ldrb	r3, [r5, r3]
	ands	r2, r3
	cmp	r7, #0
	bne	.L2299
	cmp	r2, #0
	beq	.L2300
.L2256:
	movs	r1, #3
	ldr	r3, .L2301+24
	movs	r0, r4
	bl	.L7
	ldr	r2, .L2301+12
	ldr	r2, [r2]
	ldr	r3, [r4, #44]
	ldr	r1, [r2, #4]
	cmp	r3, r1
	bcc	.LCB13642
	b	.L2229	@long jump
.LCB13642:
	movs	r0, #2
	ldr	r1, .L2301+8
	ldr	r1, [r1]
	rsbs	r0, r0, #0
	strh	r0, [r1]
	str	r3, [r2, #4]
	ldrh	r1, [r3, #2]
	subs	r3, r3, r2
	adds	r3, r1, r3
	str	r3, [r2]
	ldr	r3, .L2301+28
	bl	.L7
	b	.L2229
.L2298:
	movs	r0, #107
	ldr	r3, .L2301+32
	bl	.L7
	b	.L2249
.L2293:
	movs	r0, #102
	ldr	r3, .L2301+32
	bl	.L7
	b	.L2231
.L2295:
	adds	r3, r3, #4
	bics	r2, r3
	b	.L2236
.L2242:
	bl	REW_redo
	ldr	r3, [r6]
	ldr	r2, [r4, #44]
	ldr	r1, [r3, #4]
.L2241:
	movs	r3, #41
	ldrb	r0, [r5, #15]
	ldrb	r3, [r4, r3]
	cmp	r0, r7
	bne	.L2243
	b	.L2246
.L2296:
	movs	r0, #102
	ldr	r3, .L2301+32
	bl	.L7
	b	.L2239
.L2294:
	movs	r0, r3
	bl	REW_undo
	ldr	r0, [r4, #44]
	b	.L2232
.L2297:
	ldrh	r0, [r5, #16]
	cmp	r0, r8
	beq	.LCB13712
	b	.L2244	@long jump
.LCB13712:
	b	.L2245
.L2299:
	cmp	r2, #0
	beq	.LCB13718
	b	.L2229	@long jump
.LCB13718:
	movs	r0, #107
	ldr	r3, .L2301+32
	bl	.L7
	b	.L2229
.L2257:
	movs	r0, #0
	b	.L2240
.L2300:
	movs	r0, #106
	ldr	r3, .L2301+32
	bl	.L7
	b	.L2256
.L2235:
	movs	r3, #0
	str	r3, [r4, #44]
	ldrh	r3, [r3]
	.inst	0xdeff
.L2302:
	.align	2
.L2301:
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
.LC885:
	.ascii	"REW_proc\000"
	.global	actionDiffTypes
	.global	DBG_objProcScr
	.align	2
.LC886:
	.ascii	"DBG_objProc\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	DBG_objProcScr, %object
	.size	DBG_objProcScr, 40
DBG_objProcScr:
	.short	1
	.short	0
	.word	.LC886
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
	.word	.LC885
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
.L855:
	bx	r2
.L7:
	bx	r3
.L331:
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
.L419:
	bx	fp
