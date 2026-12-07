	.build_version macos, 26, 0	sdk_version 27, 2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN13TESTQuarkHighC2Emm        ; -- Begin function _ZN13TESTQuarkHighC2Emm
	.p2align	2
__ZN13TESTQuarkHighC2Emm:               ; @_ZN13TESTQuarkHighC2Emm
	.cfi_startproc
; %bb.0:
	stp	x1, x2, [x0]
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN13TESTQuarkHighC1Emm        ; -- Begin function _ZN13TESTQuarkHighC1Emm
	.p2align	2
__ZN13TESTQuarkHighC1Emm:               ; @_ZN13TESTQuarkHighC1Emm
	.cfi_startproc
; %bb.0:
	stp	x1, x2, [x0]
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m ; -- Begin function _ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
	.p2align	2
__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m: ; @_ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
	.cfi_startproc
; %bb.0:
	cbz	x4, LBB2_12
; %bb.1:
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	cbz	x3, LBB2_13
; %bb.2:
	cbz	x1, LBB2_13
; %bb.3:
	and	x9, x4, #0x1f
	cbnz	x9, LBB2_13
; %bb.4:
	sub	x11, x3, x1
	subs	x9, x1, x3
	csel	x9, x9, x11, hi
	b.eq	LBB2_7
; %bb.5:
	cmp	x9, x4
	b.hs	LBB2_7
; %bb.6:
	mov	w0, #0                          ; =0x0
	ret
LBB2_7:
	lsr	x9, x4, #5
	ldp	x10, x12, [x8]
	udiv	x8, x10, x9
	msub	x8, x8, x9, x10
	udiv	x10, x12, x9
	msub	x10, x10, x9, x12
	cmp	x11, #32
	b.hs	LBB2_14
; %bb.8:
	mov	x11, #0                         ; =0x0
	mov	x12, x1
LBB2_9:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_10 Depth 2
	mov	x13, #0                         ; =0x0
	add	x14, x1, x8, lsl #5
	add	x15, x1, x10, lsl #5
LBB2_10:                                ;   Parent Loop BB2_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w16, [x12, x13]
	ldrb	w17, [x14, x13]
	ldrb	w0, [x15, x13]
	eor	w17, w0, w17
	add	w17, w16, w17, lsr #4
	and	w16, w16, #0xf0
	bfxil	w16, w17, #0, #4
	strb	w16, [x3, x13]
	add	x13, x13, #1
	cmp	x13, #32
	b.ne	LBB2_10
; %bb.11:                               ;   in Loop: Header=BB2_9 Depth=1
	add	x13, x8, #1
	cmp	x13, x9
	csinc	x8, xzr, x8, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x11, x11, #32
	add	x3, x3, #32
	add	x12, x12, #32
	cmp	x11, x4
	b.lo	LBB2_9
LBB2_12:
	mov	w0, #1                          ; =0x1
LBB2_13:
	ret
LBB2_14:
	mov	x12, #0                         ; =0x0
	movi.16b	v0, #15
	mov	x13, x1
	mov	x14, x3
	b	LBB2_17
LBB2_15:                                ;   in Loop: Header=BB2_17 Depth=1
	add	x17, x1, x12
	ldp	q1, q2, [x17]
	ldp	q3, q4, [x15]
	ldp	q5, q6, [x16]
	eor.16b	v3, v5, v3
	eor.16b	v4, v6, v4
	mov.16b	v5, v1
	usra.16b	v5, v3, #4
	mov.16b	v3, v2
	usra.16b	v3, v4, #4
	bit.16b	v1, v5, v0
	bit.16b	v2, v3, v0
	add	x15, x3, x12
	stp	q1, q2, [x15]
LBB2_16:                                ;   in Loop: Header=BB2_17 Depth=1
	add	x15, x8, #1
	cmp	x15, x9
	csinc	x8, xzr, x8, eq
	add	x15, x10, #1
	cmp	x15, x9
	csinc	x10, xzr, x10, eq
	add	x12, x12, #32
	add	x14, x14, #32
	add	x13, x13, #32
	cmp	x12, x4
	b.hs	LBB2_12
LBB2_17:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_20 Depth 2
	lsl	x17, x8, #5
	add	x15, x1, x17
	lsl	x2, x10, #5
	add	x16, x1, x2
	add	x0, x11, x12
	sub	x2, x0, x2
	cmp	x2, #32
	b.lo	LBB2_19
; %bb.18:                               ;   in Loop: Header=BB2_17 Depth=1
	sub	x17, x0, x17
	cmp	x17, #31
	b.hi	LBB2_15
LBB2_19:                                ;   in Loop: Header=BB2_17 Depth=1
	mov	x17, #0                         ; =0x0
LBB2_20:                                ;   Parent Loop BB2_17 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w0, [x13, x17]
	ldrb	w2, [x15, x17]
	ldrb	w5, [x16, x17]
	eor	w2, w5, w2
	add	w2, w0, w2, lsr #4
	and	w0, w0, #0xf0
	bfxil	w0, w2, #0, #4
	strb	w0, [x14, x17]
	add	x17, x17, #1
	cmp	x17, #32
	b.ne	LBB2_20
	b	LBB2_16
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK13TESTQuarkHigh5ApplyEbPKhPhm ; -- Begin function _ZNK13TESTQuarkHigh5ApplyEbPKhPhm
	.p2align	2
__ZNK13TESTQuarkHigh5ApplyEbPKhPhm:     ; @_ZNK13TESTQuarkHigh5ApplyEbPKhPhm
	.cfi_startproc
; %bb.0:
	cbz	x4, LBB3_18
; %bb.1:
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	cbz	x3, LBB3_19
; %bb.2:
	cbz	x2, LBB3_19
; %bb.3:
	and	x9, x4, #0x1f
	cbnz	x9, LBB3_19
; %bb.4:
	sub	x11, x3, x2
	subs	x9, x2, x3
	csel	x9, x9, x11, hi
	b.eq	LBB3_7
; %bb.5:
	cmp	x9, x4
	b.hs	LBB3_7
; %bb.6:
	mov	w0, #0                          ; =0x0
	ret
LBB3_7:
	lsr	x9, x4, #5
	ldp	x10, x12, [x8]
	udiv	x8, x10, x9
	msub	x8, x8, x9, x10
	udiv	x10, x12, x9
	msub	x10, x10, x9, x12
	cmp	x11, #32
	tbz	w1, #0, LBB3_13
; %bb.8:
	b.hs	LBB3_20
; %bb.9:
	mov	x11, #0                         ; =0x0
	mov	x12, x2
LBB3_10:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_11 Depth 2
	mov	x13, #0                         ; =0x0
	add	x14, x2, x8, lsl #5
	add	x15, x2, x10, lsl #5
LBB3_11:                                ;   Parent Loop BB3_10 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w16, [x12, x13]
	ldrb	w17, [x14, x13]
	ldrb	w0, [x15, x13]
	eor	w17, w0, w17
	sub	w17, w16, w17, lsr #4
	and	w16, w16, #0xf0
	bfxil	w16, w17, #0, #4
	strb	w16, [x3, x13]
	add	x13, x13, #1
	cmp	x13, #32
	b.ne	LBB3_11
; %bb.12:                               ;   in Loop: Header=BB3_10 Depth=1
	add	x13, x8, #1
	cmp	x13, x9
	csinc	x8, xzr, x8, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x11, x11, #32
	add	x3, x3, #32
	add	x12, x12, #32
	cmp	x11, x4
	b.lo	LBB3_10
	b	LBB3_18
LBB3_13:
	b.hs	LBB3_27
; %bb.14:
	mov	x11, #0                         ; =0x0
	mov	x12, x2
LBB3_15:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_16 Depth 2
	mov	x13, #0                         ; =0x0
	add	x14, x2, x8, lsl #5
	add	x15, x2, x10, lsl #5
LBB3_16:                                ;   Parent Loop BB3_15 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w16, [x12, x13]
	ldrb	w17, [x14, x13]
	ldrb	w0, [x15, x13]
	eor	w17, w0, w17
	add	w17, w16, w17, lsr #4
	and	w16, w16, #0xf0
	bfxil	w16, w17, #0, #4
	strb	w16, [x3, x13]
	add	x13, x13, #1
	cmp	x13, #32
	b.ne	LBB3_16
; %bb.17:                               ;   in Loop: Header=BB3_15 Depth=1
	add	x13, x8, #1
	cmp	x13, x9
	csinc	x8, xzr, x8, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x11, x11, #32
	add	x3, x3, #32
	add	x12, x12, #32
	cmp	x11, x4
	b.lo	LBB3_15
LBB3_18:
	mov	w0, #1                          ; =0x1
LBB3_19:
	ret
LBB3_20:
	mov	x12, #0                         ; =0x0
	movi.16b	v0, #15
	mov	x13, x2
	mov	x14, x3
	b	LBB3_23
LBB3_21:                                ;   in Loop: Header=BB3_23 Depth=1
	add	x17, x2, x12
	ldp	q1, q2, [x17]
	ldp	q3, q4, [x15]
	ldp	q5, q6, [x16]
	eor.16b	v3, v5, v3
	eor.16b	v4, v6, v4
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sub.16b	v3, v1, v3
	sub.16b	v4, v2, v4
	bit.16b	v1, v3, v0
	bit.16b	v2, v4, v0
	add	x15, x3, x12
	stp	q1, q2, [x15]
LBB3_22:                                ;   in Loop: Header=BB3_23 Depth=1
	add	x15, x8, #1
	cmp	x15, x9
	csinc	x8, xzr, x8, eq
	add	x15, x10, #1
	cmp	x15, x9
	csinc	x10, xzr, x10, eq
	add	x12, x12, #32
	add	x14, x14, #32
	add	x13, x13, #32
	cmp	x12, x4
	b.hs	LBB3_18
LBB3_23:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_26 Depth 2
	lsl	x17, x8, #5
	add	x15, x2, x17
	lsl	x1, x10, #5
	add	x16, x2, x1
	add	x0, x11, x12
	sub	x1, x0, x1
	cmp	x1, #32
	b.lo	LBB3_25
; %bb.24:                               ;   in Loop: Header=BB3_23 Depth=1
	sub	x17, x0, x17
	cmp	x17, #31
	b.hi	LBB3_21
LBB3_25:                                ;   in Loop: Header=BB3_23 Depth=1
	mov	x17, #0                         ; =0x0
LBB3_26:                                ;   Parent Loop BB3_23 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w0, [x13, x17]
	ldrb	w1, [x15, x17]
	ldrb	w5, [x16, x17]
	eor	w1, w5, w1
	sub	w1, w0, w1, lsr #4
	and	w0, w0, #0xf0
	bfxil	w0, w1, #0, #4
	strb	w0, [x14, x17]
	add	x17, x17, #1
	cmp	x17, #32
	b.ne	LBB3_26
	b	LBB3_22
LBB3_27:
	mov	x12, #0                         ; =0x0
	movi.16b	v0, #15
	mov	x13, x3
	mov	x14, x2
	b	LBB3_30
LBB3_28:                                ;   in Loop: Header=BB3_30 Depth=1
	add	x17, x2, x12
	ldp	q1, q2, [x17]
	ldp	q3, q4, [x15]
	ldp	q5, q6, [x16]
	eor.16b	v3, v5, v3
	eor.16b	v4, v6, v4
	mov.16b	v5, v1
	usra.16b	v5, v3, #4
	mov.16b	v3, v2
	usra.16b	v3, v4, #4
	bit.16b	v1, v5, v0
	bit.16b	v2, v3, v0
	add	x15, x3, x12
	stp	q1, q2, [x15]
LBB3_29:                                ;   in Loop: Header=BB3_30 Depth=1
	add	x15, x8, #1
	cmp	x15, x9
	csinc	x8, xzr, x8, eq
	add	x15, x10, #1
	cmp	x15, x9
	csinc	x10, xzr, x10, eq
	add	x12, x12, #32
	add	x14, x14, #32
	add	x13, x13, #32
	cmp	x12, x4
	b.hs	LBB3_18
LBB3_30:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_33 Depth 2
	lsl	x17, x8, #5
	add	x15, x2, x17
	lsl	x1, x10, #5
	add	x16, x2, x1
	add	x0, x11, x12
	sub	x1, x0, x1
	cmp	x1, #32
	b.lo	LBB3_32
; %bb.31:                               ;   in Loop: Header=BB3_30 Depth=1
	sub	x17, x0, x17
	cmp	x17, #31
	b.hi	LBB3_28
LBB3_32:                                ;   in Loop: Header=BB3_30 Depth=1
	mov	x17, #0                         ; =0x0
LBB3_33:                                ;   Parent Loop BB3_30 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w0, [x14, x17]
	ldrb	w1, [x15, x17]
	ldrb	w5, [x16, x17]
	eor	w1, w5, w1
	add	w1, w0, w1, lsr #4
	and	w0, w0, #0xf0
	bfxil	w0, w1, #0, #4
	strb	w0, [x13, x17]
	add	x17, x17, #1
	cmp	x17, #32
	b.ne	LBB3_33
	b	LBB3_29
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m ; -- Begin function _ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
	.p2align	2
__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m: ; @_ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
	.cfi_startproc
; %bb.0:
	cbz	x4, LBB4_12
; %bb.1:
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	cbz	x3, LBB4_13
; %bb.2:
	cbz	x1, LBB4_13
; %bb.3:
	and	x9, x4, #0x1f
	cbnz	x9, LBB4_13
; %bb.4:
	sub	x11, x3, x1
	subs	x9, x1, x3
	csel	x9, x9, x11, hi
	b.eq	LBB4_7
; %bb.5:
	cmp	x9, x4
	b.hs	LBB4_7
; %bb.6:
	mov	w0, #0                          ; =0x0
	ret
LBB4_7:
	lsr	x9, x4, #5
	ldp	x10, x12, [x8]
	udiv	x8, x10, x9
	msub	x8, x8, x9, x10
	udiv	x10, x12, x9
	msub	x10, x10, x9, x12
	cmp	x11, #32
	b.hs	LBB4_14
; %bb.8:
	mov	x11, #0                         ; =0x0
	mov	x12, x1
LBB4_9:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB4_10 Depth 2
	mov	x13, #0                         ; =0x0
	add	x14, x1, x8, lsl #5
	add	x15, x1, x10, lsl #5
LBB4_10:                                ;   Parent Loop BB4_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w16, [x12, x13]
	ldrb	w17, [x14, x13]
	ldrb	w0, [x15, x13]
	eor	w17, w0, w17
	sub	w17, w16, w17, lsr #4
	and	w16, w16, #0xf0
	bfxil	w16, w17, #0, #4
	strb	w16, [x3, x13]
	add	x13, x13, #1
	cmp	x13, #32
	b.ne	LBB4_10
; %bb.11:                               ;   in Loop: Header=BB4_9 Depth=1
	add	x13, x8, #1
	cmp	x13, x9
	csinc	x8, xzr, x8, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x11, x11, #32
	add	x3, x3, #32
	add	x12, x12, #32
	cmp	x11, x4
	b.lo	LBB4_9
LBB4_12:
	mov	w0, #1                          ; =0x1
LBB4_13:
	ret
LBB4_14:
	mov	x12, #0                         ; =0x0
	movi.16b	v0, #15
	mov	x13, x1
	mov	x14, x3
	b	LBB4_17
LBB4_15:                                ;   in Loop: Header=BB4_17 Depth=1
	add	x17, x1, x12
	ldp	q1, q2, [x17]
	ldp	q3, q4, [x15]
	ldp	q5, q6, [x16]
	eor.16b	v3, v5, v3
	eor.16b	v4, v6, v4
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sub.16b	v3, v1, v3
	sub.16b	v4, v2, v4
	bit.16b	v1, v3, v0
	bit.16b	v2, v4, v0
	add	x15, x3, x12
	stp	q1, q2, [x15]
LBB4_16:                                ;   in Loop: Header=BB4_17 Depth=1
	add	x15, x8, #1
	cmp	x15, x9
	csinc	x8, xzr, x8, eq
	add	x15, x10, #1
	cmp	x15, x9
	csinc	x10, xzr, x10, eq
	add	x12, x12, #32
	add	x14, x14, #32
	add	x13, x13, #32
	cmp	x12, x4
	b.hs	LBB4_12
LBB4_17:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB4_20 Depth 2
	lsl	x17, x8, #5
	add	x15, x1, x17
	lsl	x2, x10, #5
	add	x16, x1, x2
	add	x0, x11, x12
	sub	x2, x0, x2
	cmp	x2, #32
	b.lo	LBB4_19
; %bb.18:                               ;   in Loop: Header=BB4_17 Depth=1
	sub	x17, x0, x17
	cmp	x17, #31
	b.hi	LBB4_15
LBB4_19:                                ;   in Loop: Header=BB4_17 Depth=1
	mov	x17, #0                         ; =0x0
LBB4_20:                                ;   Parent Loop BB4_17 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrb	w0, [x13, x17]
	ldrb	w2, [x15, x17]
	ldrb	w5, [x16, x17]
	eor	w2, w5, w2
	sub	w2, w0, w2, lsr #4
	and	w0, w0, #0xf0
	bfxil	w0, w2, #0, #4
	strb	w0, [x14, x17]
	add	x17, x17, #1
	cmp	x17, #32
	b.ne	LBB4_20
	b	LBB4_16
	.cfi_endproc
                                        ; -- End function
.subsections_via_symbols
