	.build_version macos, 26, 0	sdk_version 27, 2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN12TESTQuarkLowC2Emm         ; -- Begin function _ZN12TESTQuarkLowC2Emm
	.p2align	2
__ZN12TESTQuarkLowC2Emm:                ; @_ZN12TESTQuarkLowC2Emm
	.cfi_startproc
; %bb.0:
	stp	x1, x2, [x0]
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN12TESTQuarkLowC1Emm         ; -- Begin function _ZN12TESTQuarkLowC1Emm
	.p2align	2
__ZN12TESTQuarkLowC1Emm:                ; @_ZN12TESTQuarkLowC1Emm
	.cfi_startproc
; %bb.0:
	stp	x1, x2, [x0]
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m ; -- Begin function _ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
	.p2align	2
__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m: ; @_ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
	.cfi_startproc
; %bb.0:
	mov	x2, x1
	mov	w1, #0                          ; =0x0
	b	__ZNK12TESTQuarkLow5ApplyEbPKhPhm
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK12TESTQuarkLow5ApplyEbPKhPhm ; -- Begin function _ZNK12TESTQuarkLow5ApplyEbPKhPhm
	.p2align	2
__ZNK12TESTQuarkLow5ApplyEbPKhPhm:      ; @_ZNK12TESTQuarkLow5ApplyEbPKhPhm
	.cfi_startproc
; %bb.0:
	cbz	x4, LBB3_10
; %bb.1:
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	cbz	x3, LBB3_11
; %bb.2:
	cbz	x2, LBB3_11
; %bb.3:
	and	x9, x4, #0x1f
	cbnz	x9, LBB3_11
; %bb.4:
	sub	x9, x3, x2
	subs	x10, x2, x3
	csel	x9, x10, x9, hi
	b.eq	LBB3_7
; %bb.5:
	cmp	x9, x4
	b.hs	LBB3_7
; %bb.6:
	mov	w0, #0                          ; =0x0
	ret
LBB3_7:
	lsr	x9, x4, #5
	ldp	x10, x11, [x8]
	udiv	x8, x10, x9
	msub	x8, x8, x9, x10
	udiv	x10, x11, x9
	msub	x10, x10, x9, x11
	add	x11, x2, #15
	add	x12, x3, #15
	mov	w13, #15                        ; =0xf
	tbz	w1, #0, LBB3_9
LBB3_8:                                 ; =>This Inner Loop Header: Depth=1
	add	x14, x2, x8, lsl #5
	add	x15, x2, x10, lsl #5
	ldurb	w16, [x11, #-15]
	ldrb	w17, [x14]
	ldrb	w0, [x15]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-15]
	ldurb	w16, [x11, #-14]
	ldrb	w17, [x14, #1]
	ldrb	w0, [x15, #1]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-14]
	ldurb	w16, [x11, #-13]
	ldrb	w17, [x14, #2]
	ldrb	w0, [x15, #2]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-13]
	ldurb	w16, [x11, #-12]
	ldrb	w17, [x14, #3]
	ldrb	w0, [x15, #3]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-12]
	ldurb	w16, [x11, #-11]
	ldrb	w17, [x14, #4]
	ldrb	w0, [x15, #4]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-11]
	ldurb	w16, [x11, #-10]
	ldrb	w17, [x14, #5]
	ldrb	w0, [x15, #5]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-10]
	ldurb	w16, [x11, #-9]
	ldrb	w17, [x14, #6]
	ldrb	w0, [x15, #6]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-9]
	ldurb	w16, [x11, #-8]
	ldrb	w17, [x14, #7]
	ldrb	w0, [x15, #7]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-8]
	ldurb	w16, [x11, #-7]
	ldrb	w17, [x14, #8]
	ldrb	w0, [x15, #8]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-7]
	ldurb	w16, [x11, #-6]
	ldrb	w17, [x14, #9]
	ldrb	w0, [x15, #9]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-6]
	ldurb	w16, [x11, #-5]
	ldrb	w17, [x14, #10]
	ldrb	w0, [x15, #10]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-5]
	ldurb	w16, [x11, #-4]
	ldrb	w17, [x14, #11]
	ldrb	w0, [x15, #11]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-4]
	ldurb	w16, [x11, #-3]
	ldrb	w17, [x14, #12]
	ldrb	w0, [x15, #12]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-3]
	ldurb	w16, [x11, #-2]
	ldrb	w17, [x14, #13]
	ldrb	w0, [x15, #13]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-2]
	ldurb	w16, [x11, #-1]
	ldrb	w17, [x14, #14]
	ldrb	w0, [x15, #14]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-1]
	ldrb	w16, [x11]
	ldrb	w17, [x14, #15]
	ldrb	w0, [x15, #15]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12]
	ldrb	w16, [x11, #1]
	ldrb	w17, [x14, #16]
	ldrb	w0, [x15, #16]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #1]
	ldrb	w16, [x11, #2]
	ldrb	w17, [x14, #17]
	ldrb	w0, [x15, #17]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #2]
	ldrb	w16, [x11, #3]
	ldrb	w17, [x14, #18]
	ldrb	w0, [x15, #18]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #3]
	ldrb	w16, [x11, #4]
	ldrb	w17, [x14, #19]
	ldrb	w0, [x15, #19]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #4]
	ldrb	w16, [x11, #5]
	ldrb	w17, [x14, #20]
	ldrb	w0, [x15, #20]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #5]
	ldrb	w16, [x11, #6]
	ldrb	w17, [x14, #21]
	ldrb	w0, [x15, #21]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #6]
	ldrb	w16, [x11, #7]
	ldrb	w17, [x14, #22]
	ldrb	w0, [x15, #22]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #7]
	ldrb	w16, [x11, #8]
	ldrb	w17, [x14, #23]
	ldrb	w0, [x15, #23]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #8]
	ldrb	w16, [x11, #9]
	ldrb	w17, [x14, #24]
	ldrb	w0, [x15, #24]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #9]
	ldrb	w16, [x11, #10]
	ldrb	w17, [x14, #25]
	ldrb	w0, [x15, #25]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #10]
	ldrb	w16, [x11, #11]
	ldrb	w17, [x14, #26]
	ldrb	w0, [x15, #26]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #11]
	ldrb	w16, [x11, #12]
	ldrb	w17, [x14, #27]
	ldrb	w0, [x15, #27]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #12]
	ldrb	w16, [x11, #13]
	ldrb	w17, [x14, #28]
	ldrb	w0, [x15, #28]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #13]
	ldrb	w16, [x11, #14]
	ldrb	w17, [x14, #29]
	ldrb	w0, [x15, #29]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #14]
	ldrb	w16, [x11, #15]
	ldrb	w17, [x14, #30]
	ldrb	w0, [x15, #30]
	eor	w17, w0, w17
	sub	w16, w16, w17, lsl #4
	strb	w16, [x12, #15]
	ldrb	w14, [x14, #31]
	ldrb	w15, [x15, #31]
	eor	w14, w15, w14
	add	x15, x8, #1
	ldrb	w16, [x11, #16]
	sub	w14, w16, w14, lsl #4
	cmp	x15, x9
	csinc	x8, xzr, x8, eq
	add	x15, x10, #1
	cmp	x15, x9
	add	x15, x13, #17
	csinc	x10, xzr, x10, eq
	add	x13, x13, #32
	strb	w14, [x12, #16]
	add	x11, x11, #32
	add	x12, x12, #32
	cmp	x15, x4
	b.lo	LBB3_8
	b	LBB3_10
LBB3_9:                                 ; =>This Inner Loop Header: Depth=1
	add	x14, x2, x8, lsl #5
	add	x15, x2, x10, lsl #5
	ldurb	w16, [x11, #-15]
	ldrb	w17, [x14]
	ldrb	w0, [x15]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-15]
	ldurb	w16, [x11, #-14]
	ldrb	w17, [x14, #1]
	ldrb	w0, [x15, #1]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-14]
	ldurb	w16, [x11, #-13]
	ldrb	w17, [x14, #2]
	ldrb	w0, [x15, #2]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-13]
	ldurb	w16, [x11, #-12]
	ldrb	w17, [x14, #3]
	ldrb	w0, [x15, #3]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-12]
	ldurb	w16, [x11, #-11]
	ldrb	w17, [x14, #4]
	ldrb	w0, [x15, #4]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-11]
	ldurb	w16, [x11, #-10]
	ldrb	w17, [x14, #5]
	ldrb	w0, [x15, #5]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-10]
	ldurb	w16, [x11, #-9]
	ldrb	w17, [x14, #6]
	ldrb	w0, [x15, #6]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-9]
	ldurb	w16, [x11, #-8]
	ldrb	w17, [x14, #7]
	ldrb	w0, [x15, #7]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-8]
	ldurb	w16, [x11, #-7]
	ldrb	w17, [x14, #8]
	ldrb	w0, [x15, #8]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-7]
	ldurb	w16, [x11, #-6]
	ldrb	w17, [x14, #9]
	ldrb	w0, [x15, #9]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-6]
	ldurb	w16, [x11, #-5]
	ldrb	w17, [x14, #10]
	ldrb	w0, [x15, #10]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-5]
	ldurb	w16, [x11, #-4]
	ldrb	w17, [x14, #11]
	ldrb	w0, [x15, #11]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-4]
	ldurb	w16, [x11, #-3]
	ldrb	w17, [x14, #12]
	ldrb	w0, [x15, #12]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-3]
	ldurb	w16, [x11, #-2]
	ldrb	w17, [x14, #13]
	ldrb	w0, [x15, #13]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-2]
	ldurb	w16, [x11, #-1]
	ldrb	w17, [x14, #14]
	ldrb	w0, [x15, #14]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	sturb	w16, [x12, #-1]
	ldrb	w16, [x11]
	ldrb	w17, [x14, #15]
	ldrb	w0, [x15, #15]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12]
	ldrb	w16, [x11, #1]
	ldrb	w17, [x14, #16]
	ldrb	w0, [x15, #16]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #1]
	ldrb	w16, [x11, #2]
	ldrb	w17, [x14, #17]
	ldrb	w0, [x15, #17]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #2]
	ldrb	w16, [x11, #3]
	ldrb	w17, [x14, #18]
	ldrb	w0, [x15, #18]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #3]
	ldrb	w16, [x11, #4]
	ldrb	w17, [x14, #19]
	ldrb	w0, [x15, #19]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #4]
	ldrb	w16, [x11, #5]
	ldrb	w17, [x14, #20]
	ldrb	w0, [x15, #20]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #5]
	ldrb	w16, [x11, #6]
	ldrb	w17, [x14, #21]
	ldrb	w0, [x15, #21]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #6]
	ldrb	w16, [x11, #7]
	ldrb	w17, [x14, #22]
	ldrb	w0, [x15, #22]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #7]
	ldrb	w16, [x11, #8]
	ldrb	w17, [x14, #23]
	ldrb	w0, [x15, #23]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #8]
	ldrb	w16, [x11, #9]
	ldrb	w17, [x14, #24]
	ldrb	w0, [x15, #24]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #9]
	ldrb	w16, [x11, #10]
	ldrb	w17, [x14, #25]
	ldrb	w0, [x15, #25]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #10]
	ldrb	w16, [x11, #11]
	ldrb	w17, [x14, #26]
	ldrb	w0, [x15, #26]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #11]
	ldrb	w16, [x11, #12]
	ldrb	w17, [x14, #27]
	ldrb	w0, [x15, #27]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #12]
	ldrb	w16, [x11, #13]
	ldrb	w17, [x14, #28]
	ldrb	w0, [x15, #28]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #13]
	ldrb	w16, [x11, #14]
	ldrb	w17, [x14, #29]
	ldrb	w0, [x15, #29]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #14]
	ldrb	w16, [x11, #15]
	ldrb	w17, [x14, #30]
	ldrb	w0, [x15, #30]
	eor	w17, w0, w17
	add	w16, w16, w17, lsl #4
	strb	w16, [x12, #15]
	ldrb	w14, [x14, #31]
	ldrb	w15, [x15, #31]
	eor	w14, w15, w14
	add	x15, x8, #1
	ldrb	w16, [x11, #16]
	add	w14, w16, w14, lsl #4
	cmp	x15, x9
	csinc	x8, xzr, x8, eq
	add	x15, x10, #1
	cmp	x15, x9
	add	x15, x13, #17
	csinc	x10, xzr, x10, eq
	add	x13, x13, #32
	strb	w14, [x12, #16]
	add	x11, x11, #32
	add	x12, x12, #32
	cmp	x15, x4
	b.lo	LBB3_9
LBB3_10:
	mov	w0, #1                          ; =0x1
LBB3_11:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m ; -- Begin function _ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
	.p2align	2
__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m: ; @_ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
	.cfi_startproc
; %bb.0:
	mov	x2, x1
	mov	w1, #1                          ; =0x1
	b	__ZNK12TESTQuarkLow5ApplyEbPKhPhm
	.cfi_endproc
                                        ; -- End function
.subsections_via_symbols
