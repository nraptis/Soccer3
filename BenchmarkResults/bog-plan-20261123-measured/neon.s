	.build_version macos, 26, 0	sdk_version 27, 2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_BogAASeal                      ; -- Begin function BogAASeal
	.p2align	2
_BogAASeal:                             ; @BogAASeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB0_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB0_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #16]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #32]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #48]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #64]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #80]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #96]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #112]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #128]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #144]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #160]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #176]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #192]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #208]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #224]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #240]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB0_2
LBB0_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogAAUnseal                    ; -- Begin function BogAAUnseal
	.p2align	2
_BogAAUnseal:                           ; @BogAAUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB1_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB1_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x11, lsl #8
	add	x14, x1, x10, lsl #8
	add	x15, x1, x9, lsl #8
	ldr	q1, [x13]
	ldr	q2, [x14]
	ldr	q3, [x15]
	sri.16b	v1, v2, #2
	add	x16, x1, x4
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x12, x2, x4
	str	q1, [x12]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #16]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x16, #32]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #32]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #48]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #64]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #64]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x16, #80]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #80]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #96]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #112]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x16, #128]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #128]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #144]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #160]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #160]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x16, #176]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #176]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #192]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #208]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #208]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x16, #224]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #224]
	ldr	q1, [x13, #240]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #240]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q1, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB1_2
LBB1_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogABSeal                      ; -- Begin function BogABSeal
	.p2align	2
_BogABSeal:                             ; @BogABSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB2_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB2_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x15, x1, x11, lsl #8
	add	x14, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x15]
	ldr	q2, [x14]
	ldr	q3, [x16]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x15, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x16, #16]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #16]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #16]
	ldr	q1, [x15, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x16, #32]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #32]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #32]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x14, #48]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #48]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #48]
	ldr	q1, [x15, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x16, #64]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #64]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #64]
	ldr	q1, [x15, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x16, #80]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #80]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #80]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x14, #96]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #96]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #96]
	ldr	q1, [x15, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x16, #112]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #112]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x16, #128]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #128]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #128]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x14, #144]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #144]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #144]
	ldr	q1, [x15, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x16, #160]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #160]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #160]
	ldr	q1, [x15, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x16, #176]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #176]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #176]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x14, #192]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #192]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #192]
	ldr	q1, [x15, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x16, #208]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #208]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #208]
	ldr	q1, [x15, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x16, #224]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x12, #224]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x13, #224]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x14, #240]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #240]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB2_2
LBB2_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogABUnseal                    ; -- Begin function BogABUnseal
	.p2align	2
_BogABUnseal:                           ; @BogABUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB3_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB3_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x12, x1, x10, lsl #8
	add	x15, x1, x9, lsl #8
	ldr	q1, [x14]
	ldr	q2, [x12]
	ldr	q3, [x15]
	sri.16b	v1, v3, #2
	add	x16, x1, x4
	sri.16b	v1, v2, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x12, #16]
	ldr	q3, [x15, #16]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x12, #32]
	ldr	q3, [x15, #32]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x16, #32]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x12, #48]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #48]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x12, #64]
	ldr	q3, [x15, #64]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #64]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x12, #80]
	ldr	q3, [x15, #80]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x16, #80]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x12, #96]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #96]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x12, #112]
	ldr	q3, [x15, #112]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #112]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x12, #128]
	ldr	q3, [x15, #128]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x16, #128]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x12, #144]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #144]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x12, #160]
	ldr	q3, [x15, #160]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #160]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x12, #176]
	ldr	q3, [x15, #176]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x16, #176]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x12, #192]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #192]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x12, #208]
	ldr	q3, [x15, #208]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #208]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x12, #224]
	ldr	q3, [x15, #224]
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #4
	ldr	q2, [x16, #224]
	ushr.16b	v1, v1, #2
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x12, #240]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #240]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB3_2
LBB3_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogACSeal                      ; -- Begin function BogACSeal
	.p2align	2
_BogACSeal:                             ; @BogACSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB4_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB4_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #16]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #32]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #48]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #64]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #80]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #96]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #112]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #128]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #144]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #160]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #176]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #192]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #208]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #224]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #240]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB4_2
LBB4_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogACUnseal                    ; -- Begin function BogACUnseal
	.p2align	2
_BogACUnseal:                           ; @BogACUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB5_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB5_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x11, lsl #8
	add	x14, x1, x10, lsl #8
	add	x15, x1, x9, lsl #8
	ldr	q1, [x13]
	ldr	q2, [x14]
	ldr	q3, [x15]
	sri.16b	v2, v1, #2
	add	x16, x1, x4
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x12, x2, x4
	str	q1, [x12]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #16]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x16, #32]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x12, #32]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #48]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #64]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #64]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x16, #80]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x12, #80]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #96]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #112]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x16, #128]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x12, #128]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #144]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #160]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #160]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x16, #176]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x12, #176]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #192]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #208]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x12, #208]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x16, #224]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x12, #224]
	ldr	q1, [x13, #240]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #240]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q1, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB5_2
LBB5_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogADSeal                      ; -- Begin function BogADSeal
	.p2align	2
_BogADSeal:                             ; @BogADSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB6_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB6_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x13]
	ldr	q2, [x15]
	ldr	q3, [x16]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	add	x14, x2, x4
	str	q1, [x14]
	ldr	q1, [x13, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #16]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #32]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #32]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x13, #48]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #48]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x14, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #64]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #80]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #80]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x13, #96]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #96]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x14, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #112]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #128]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #128]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x13, #144]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #144]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x14, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #160]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #176]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #176]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x13, #192]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #192]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	str	q1, [x14, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #208]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x12, #224]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #224]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x13, #240]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ldr	q2, [x12, #240]
	mov.16b	v3, v2
	usra.16b	v3, v1, #2
	mov.16b	v1, v0
	bsl.16b	v1, v3, v2
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x14, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB6_2
LBB6_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogADUnseal                    ; -- Begin function BogADUnseal
	.p2align	2
_BogADUnseal:                           ; @BogADUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB7_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB7_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x12, x1, x11, lsl #8
	add	x14, x1, x10, lsl #8
	add	x15, x1, x9, lsl #8
	ldr	q1, [x12]
	ldr	q2, [x14]
	ldr	q3, [x15]
	sri.16b	v2, v3, #2
	add	x16, x1, x4
	sri.16b	v2, v1, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x12, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x12, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x16, #32]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x12, #48]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #48]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x12, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #64]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x12, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x16, #80]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x12, #96]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #96]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x12, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #112]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x12, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x16, #128]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x12, #144]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #144]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x12, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #160]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x12, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x16, #176]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x12, #192]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #192]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x12, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #208]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x12, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #4
	ldr	q1, [x16, #224]
	ushr.16b	v2, v2, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x12, #240]
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #4
	ushr.16b	v1, v1, #2
	ldr	q2, [x16, #240]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB7_2
LBB7_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogAESeal                      ; -- Begin function BogAESeal
	.p2align	2
_BogAESeal:                             ; @BogAESeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB8_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB8_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x15, x1, x11, lsl #8
	add	x14, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x15]
	ldr	q2, [x14]
	ldr	q3, [x16]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x15, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x16, #16]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #16]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x15, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x16, #32]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #32]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x14, #48]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #48]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #48]
	ldr	q1, [x15, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x16, #64]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #64]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x15, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x16, #80]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #80]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x14, #96]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #96]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #96]
	ldr	q1, [x15, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x16, #112]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #112]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x16, #128]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #128]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x14, #144]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #144]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #144]
	ldr	q1, [x15, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x16, #160]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #160]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x15, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x16, #176]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #176]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x14, #192]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #192]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x13, #192]
	ldr	q1, [x15, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x16, #208]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #208]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x15, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x16, #224]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x12, #224]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x14, #240]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #240]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB8_2
LBB8_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogAEUnseal                    ; -- Begin function BogAEUnseal
	.p2align	2
_BogAEUnseal:                           ; @BogAEUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB9_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB9_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x12, x1, x10, lsl #8
	add	x15, x1, x9, lsl #8
	ldr	q1, [x14]
	ldr	q2, [x12]
	ldr	q3, [x15]
	sri.16b	v3, v1, #2
	add	x16, x1, x4
	sri.16b	v3, v2, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x12, #16]
	ldr	q3, [x15, #16]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x12, #32]
	ldr	q3, [x15, #32]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x16, #32]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x12, #48]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #48]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x12, #64]
	ldr	q3, [x15, #64]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #64]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x12, #80]
	ldr	q3, [x15, #80]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x16, #80]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x12, #96]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #96]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x12, #112]
	ldr	q3, [x15, #112]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #112]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x12, #128]
	ldr	q3, [x15, #128]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x16, #128]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x12, #144]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #144]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x12, #160]
	ldr	q3, [x15, #160]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #160]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x12, #176]
	ldr	q3, [x15, #176]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x16, #176]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x12, #192]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #192]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x12, #208]
	ldr	q3, [x15, #208]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #208]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x12, #224]
	ldr	q3, [x15, #224]
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #4
	ldr	q1, [x16, #224]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x12, #240]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #240]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB9_2
LBB9_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogAFSeal                      ; -- Begin function BogAFSeal
	.p2align	2
_BogAFSeal:                             ; @BogAFSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB10_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB10_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x13]
	ldr	q2, [x15]
	ldr	q3, [x16]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	add	x14, x2, x4
	str	q1, [x14]
	ldr	q1, [x13, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #16]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #32]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #32]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x13, #48]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #48]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #64]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #80]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #80]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x13, #96]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #96]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #112]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #128]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #128]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x13, #144]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #144]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #160]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #176]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #176]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x13, #192]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #192]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	str	q1, [x14, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #208]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x12, #224]
	mov.16b	v2, v1
	usra.16b	v2, v3, #2
	bit.16b	v1, v2, v0
	str	q1, [x14, #224]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x13, #240]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ldr	q1, [x12, #240]
	mov.16b	v3, v1
	usra.16b	v3, v2, #2
	bit.16b	v1, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x14, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB10_2
LBB10_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogAFUnseal                    ; -- Begin function BogAFUnseal
	.p2align	2
_BogAFUnseal:                           ; @BogAFUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB11_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #63
LBB11_2:                                ; =>This Inner Loop Header: Depth=1
	add	x12, x1, x11, lsl #8
	add	x14, x1, x10, lsl #8
	add	x15, x1, x9, lsl #8
	ldr	q1, [x12]
	ldr	q2, [x14]
	ldr	q3, [x15]
	sri.16b	v3, v2, #2
	add	x16, x1, x4
	sri.16b	v3, v1, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x12, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #16]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x12, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x16, #32]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x12, #48]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #48]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x12, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #64]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x12, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x16, #80]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x12, #96]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #96]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x12, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #112]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x12, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x16, #128]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x12, #144]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #144]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x12, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #160]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x12, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x16, #176]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x12, #192]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #192]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x12, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ushr.16b	v1, v3, #2
	ldr	q2, [x16, #208]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x12, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #4
	ldr	q1, [x16, #224]
	ushr.16b	v2, v3, #2
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x12, #240]
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #4
	ushr.16b	v1, v2, #2
	ldr	q2, [x16, #240]
	sub.16b	v1, v2, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB11_2
LBB11_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBASeal                      ; -- Begin function BogBASeal
	.p2align	2
_BogBASeal:                             ; @BogBASeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB12_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
	movi.16b	v1, #48
LBB12_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x16]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #16]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	ldr	q4, [x14, #32]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v3, #2
	sli.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #64]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	ldr	q4, [x14, #80]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v3, #2
	sli.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #112]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	ldr	q4, [x14, #128]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v3, #2
	sli.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #160]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	ldr	q4, [x14, #176]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v3, #2
	sli.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #208]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	ldr	q4, [x14, #224]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v3, #2
	sli.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB12_2
LBB12_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBAUnseal                    ; -- Begin function BogBAUnseal
	.p2align	2
_BogBAUnseal:                           ; @BogBAUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB13_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
LBB13_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #16]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x14, #32]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #64]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x14, #80]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #112]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x14, #128]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #160]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x14, #176]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #208]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x14, #224]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB13_2
LBB13_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBBSeal                      ; -- Begin function BogBBSeal
	.p2align	2
_BogBBSeal:                             ; @BogBBSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB14_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
	movi.16b	v1, #48
LBB14_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x16]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v4, #2
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v4, #2
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #16]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	ldr	q4, [x14, #32]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v4, #2
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v4, #2
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #64]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	ldr	q4, [x14, #80]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v4, #2
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v4, #2
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #112]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	ldr	q4, [x14, #128]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v4, #2
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v4, #2
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #160]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	ldr	q4, [x14, #176]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v4, #2
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v4, #2
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #208]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	ldr	q4, [x14, #224]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v4, #2
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB14_2
LBB14_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBBUnseal                    ; -- Begin function BogBBUnseal
	.p2align	2
_BogBBUnseal:                           ; @BogBBUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB15_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
LBB15_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #16]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x14, #32]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #64]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x14, #80]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #112]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x14, #128]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #160]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x14, #176]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #208]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x14, #224]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB15_2
LBB15_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBCSeal                      ; -- Begin function BogBCSeal
	.p2align	2
_BogBCSeal:                             ; @BogBCSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB16_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
	movi.16b	v1, #48
LBB16_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x16]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #16]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x14, #32]
	ldr	q3, [x16, #32]
	ldr	q4, [x15, #32]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v2, #2
	sli.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #64]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x14, #80]
	ldr	q3, [x16, #80]
	ldr	q4, [x15, #80]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v2, #2
	sli.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #112]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x16, #128]
	ldr	q4, [x15, #128]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v2, #2
	sli.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #160]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x14, #176]
	ldr	q3, [x16, #176]
	ldr	q4, [x15, #176]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v2, #2
	sli.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	sli.16b	v4, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v4, v2, #6
	ldr	q2, [x12, #208]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x14, #224]
	ldr	q3, [x16, #224]
	ldr	q4, [x15, #224]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	ushr.16b	v4, v4, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v4, v2, #2
	sli.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB16_2
LBB16_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBCUnseal                    ; -- Begin function BogBCUnseal
	.p2align	2
_BogBCUnseal:                           ; @BogBCUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB17_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
LBB17_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #2
	ushr.16b	v1, v2, #4
	sli.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #2
	ushr.16b	v1, v2, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #16]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x15, #32]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v1, #2
	sli.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #2
	ushr.16b	v1, v2, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #64]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x15, #80]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v1, #2
	sli.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #2
	ushr.16b	v1, v2, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #112]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x15, #128]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v1, #2
	sli.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #2
	ushr.16b	v1, v2, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #160]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x15, #176]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v1, #2
	sli.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	sli.16b	v3, v1, #2
	ushr.16b	v1, v2, #4
	sli.16b	v3, v1, #6
	ldr	q1, [x12, #208]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x15, #224]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	ushr.16b	v3, v3, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v1, #2
	sli.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB17_2
LBB17_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBDSeal                      ; -- Begin function BogBDSeal
	.p2align	2
_BogBDSeal:                             ; @BogBDSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB18_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
	movi.16b	v1, #48
LBB18_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x16]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v4, #2
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v4, #2
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #16]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x14, #32]
	ldr	q3, [x16, #32]
	ldr	q4, [x15, #32]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v4, #2
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v4, #2
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #64]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x14, #80]
	ldr	q3, [x16, #80]
	ldr	q4, [x15, #80]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v4, #2
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v4, #2
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #112]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x16, #128]
	ldr	q4, [x15, #128]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v4, #2
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v4, #2
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #160]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x14, #176]
	ldr	q3, [x16, #176]
	ldr	q4, [x15, #176]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v4, #2
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v4, #2
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #208]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x14, #224]
	ldr	q3, [x16, #224]
	ldr	q4, [x15, #224]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v4, #2
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB18_2
LBB18_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBDUnseal                    ; -- Begin function BogBDUnseal
	.p2align	2
_BogBDUnseal:                           ; @BogBDUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB19_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
LBB19_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #16]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x15, #32]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v3, #2
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #64]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x15, #80]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v3, #2
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #112]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x15, #128]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v3, #2
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #160]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x15, #176]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v3, #2
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v3, #2
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #208]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x15, #224]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v3, #2
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB19_2
LBB19_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBESeal                      ; -- Begin function BogBESeal
	.p2align	2
_BogBESeal:                             ; @BogBESeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB20_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
	movi.16b	v1, #48
LBB20_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	ldr	q2, [x14]
	ldr	q3, [x15]
	add	x12, x1, x4
	ldr	q4, [x16]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #16]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	ldr	q4, [x16, #32]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #64]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	ldr	q4, [x16, #80]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #112]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	ldr	q4, [x16, #128]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #160]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	ldr	q4, [x16, #176]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	ldr	q2, [x12, #208]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	ldr	q4, [x16, #224]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	sli.16b	v3, v2, #2
	ushr.16b	v2, v4, #4
	sli.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	ushr.16b	v3, v3, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v4, v4, #4
	sli.16b	v3, v2, #2
	sli.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB20_2
LBB20_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBEUnseal                    ; -- Begin function BogBEUnseal
	.p2align	2
_BogBEUnseal:                           ; @BogBEUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB21_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
LBB21_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	ldr	q1, [x14]
	ldr	q2, [x15]
	add	x12, x1, x4
	ldr	q3, [x16]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #16]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v1, #2
	sli.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #64]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v1, #2
	sli.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #112]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v1, #2
	sli.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #160]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v1, #2
	sli.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	ldr	q1, [x12, #208]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	sli.16b	v2, v1, #2
	ushr.16b	v1, v3, #4
	sli.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	ushr.16b	v2, v2, #4
	ushr.16b	v1, v1, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v1, #2
	sli.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB21_2
LBB21_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBFSeal                      ; -- Begin function BogBFSeal
	.p2align	2
_BogBFSeal:                             ; @BogBFSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB22_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
	movi.16b	v1, #48
LBB22_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	ldr	q2, [x14]
	ldr	q3, [x15]
	add	x12, x1, x4
	ldr	q4, [x16]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #16]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	ldr	q4, [x16, #32]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #64]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	ldr	q4, [x16, #80]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #112]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	ldr	q4, [x16, #128]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #160]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	ldr	q4, [x16, #176]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	ldr	q3, [x12, #208]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	ldr	q4, [x16, #224]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v2, v3, #2
	ushr.16b	v3, v4, #4
	sli.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	ushr.16b	v4, v4, #4
	sli.16b	v2, v3, #2
	sli.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB22_2
LBB22_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogBFUnseal                    ; -- Begin function BogBFUnseal
	.p2align	2
_BogBFUnseal:                           ; @BogBFUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB23_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #207
LBB23_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	ldr	q1, [x14]
	ldr	q2, [x15]
	add	x12, x1, x4
	ldr	q3, [x16]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #16]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v2, #2
	sli.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #64]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v2, #2
	sli.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #112]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v2, #2
	sli.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #160]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v2, #2
	sli.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	ldr	q2, [x12, #208]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	sli.16b	v1, v2, #2
	ushr.16b	v2, v3, #4
	sli.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	ushr.16b	v1, v1, #4
	ushr.16b	v2, v2, #4
	ushr.16b	v3, v3, #4
	sli.16b	v1, v2, #2
	sli.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB23_2
LBB23_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCASeal                      ; -- Begin function BogCASeal
	.p2align	2
_BogCASeal:                             ; @BogCASeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB24_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
	movi.16b	v1, #12
LBB24_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	ldr	q2, [x14]
	ldr	q3, [x15]
	add	x12, x1, x4
	ldr	q4, [x16]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #16]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	ldr	q4, [x16, #32]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #64]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	ldr	q4, [x16, #80]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #112]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	ldr	q4, [x16, #128]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #160]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	ldr	q4, [x16, #176]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #208]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	ldr	q4, [x16, #224]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v4, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB24_2
LBB24_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCAUnseal                    ; -- Begin function BogCAUnseal
	.p2align	2
_BogCAUnseal:                           ; @BogCAUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB25_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
LBB25_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	ldr	q1, [x14]
	ldr	q2, [x15]
	add	x12, x1, x4
	ldr	q3, [x16]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #16]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #64]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #112]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #160]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #208]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v2, #2
	sri.16b	v1, v3, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB25_2
LBB25_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCBSeal                      ; -- Begin function BogCBSeal
	.p2align	2
_BogCBSeal:                             ; @BogCBSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB26_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
	movi.16b	v1, #12
LBB26_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x16]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v4, #2
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v4, #2
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #16]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x14, #32]
	ldr	q3, [x16, #32]
	ldr	q4, [x15, #32]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v4, #2
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v4, #2
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #64]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x14, #80]
	ldr	q3, [x16, #80]
	ldr	q4, [x15, #80]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v4, #2
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v4, #2
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #112]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x16, #128]
	ldr	q4, [x15, #128]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v4, #2
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v4, #2
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #160]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x14, #176]
	ldr	q3, [x16, #176]
	ldr	q4, [x15, #176]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v4, #2
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v2, v4, #2
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #6
	ldr	q3, [x12, #208]
	orr.16b	v4, v3, v1
	and.16b	v2, v2, v0
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x14, #224]
	ldr	q3, [x16, #224]
	ldr	q4, [x15, #224]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v4, #2
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB26_2
LBB26_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCBUnseal                    ; -- Begin function BogCBUnseal
	.p2align	2
_BogCBUnseal:                           ; @BogCBUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB27_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
LBB27_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #16]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x15, #32]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #64]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x15, #80]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #112]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x15, #128]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #160]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x15, #176]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v1, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #6
	ldr	q2, [x12, #208]
	and.16b	v3, v2, v0
	and.16b	v1, v1, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x15, #224]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v3, #2
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB27_2
LBB27_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCCSeal                      ; -- Begin function BogCCSeal
	.p2align	2
_BogCCSeal:                             ; @BogCCSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB28_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
	movi.16b	v1, #12
LBB28_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	ldr	q2, [x14]
	ldr	q3, [x15]
	add	x12, x1, x4
	ldr	q4, [x16]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #16]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	ldr	q4, [x16, #32]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #64]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	ldr	q4, [x16, #80]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #112]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	ldr	q4, [x16, #128]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #160]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	ldr	q4, [x16, #176]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #208]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	ldr	q4, [x16, #224]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v4, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB28_2
LBB28_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCCUnseal                    ; -- Begin function BogCCUnseal
	.p2align	2
_BogCCUnseal:                           ; @BogCCUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB29_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
LBB29_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	ldr	q1, [x14]
	ldr	q2, [x15]
	add	x12, x1, x4
	ldr	q3, [x16]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #16]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #64]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #112]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #160]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #208]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v1, #2
	sri.16b	v2, v3, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB29_2
LBB29_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCDSeal                      ; -- Begin function BogCDSeal
	.p2align	2
_BogCDSeal:                             ; @BogCDSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB30_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
	movi.16b	v1, #12
LBB30_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x16]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v4, #2
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v4, #2
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #16]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	ldr	q4, [x14, #32]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v4, #2
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v4, #2
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #64]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	ldr	q4, [x14, #80]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v4, #2
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v4, #2
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #112]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	ldr	q4, [x14, #128]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v4, #2
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v4, #2
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #160]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	ldr	q4, [x14, #176]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v4, #2
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	sri.16b	v3, v4, #2
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #6
	ldr	q2, [x12, #208]
	orr.16b	v4, v2, v1
	and.16b	v3, v3, v0
	add.16b	v3, v4, v3
	bit.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	ldr	q4, [x14, #224]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v3, v4, #4
	sri.16b	v2, v3, #6
	and.16b	v2, v2, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	shl.16b	v3, v3, #4
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v4, #2
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB30_2
LBB30_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCDUnseal                    ; -- Begin function BogCDUnseal
	.p2align	2
_BogCDUnseal:                           ; @BogCDUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB31_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
LBB31_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #16]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x14, #32]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #64]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x14, #80]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #112]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x14, #128]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #160]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x14, #176]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v2, v3, #2
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #6
	ldr	q1, [x12, #208]
	and.16b	v3, v1, v0
	and.16b	v2, v2, v0
	sub.16b	v2, v3, v2
	bit.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x14, #224]
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v1, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v1, v2, #6
	and.16b	v1, v1, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v3, #2
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB31_2
LBB31_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCESeal                      ; -- Begin function BogCESeal
	.p2align	2
_BogCESeal:                             ; @BogCESeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB32_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
	movi.16b	v1, #12
LBB32_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x16]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #16]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x14, #32]
	ldr	q3, [x16, #32]
	ldr	q4, [x15, #32]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v2, #2
	sri.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #64]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x14, #80]
	ldr	q3, [x16, #80]
	ldr	q4, [x15, #80]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v2, #2
	sri.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #112]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x16, #128]
	ldr	q4, [x15, #128]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v2, #2
	sri.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #160]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x14, #176]
	ldr	q3, [x16, #176]
	ldr	q4, [x15, #176]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v2, #2
	sri.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #2
	shl.16b	v2, v3, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #208]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x14, #224]
	ldr	q3, [x16, #224]
	ldr	q4, [x15, #224]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	shl.16b	v4, v4, #4
	shl.16b	v2, v2, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v2, #2
	sri.16b	v4, v3, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB32_2
LBB32_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCEUnseal                    ; -- Begin function BogCEUnseal
	.p2align	2
_BogCEUnseal:                           ; @BogCEUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB33_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
LBB33_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #2
	shl.16b	v1, v2, #4
	sri.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #2
	shl.16b	v1, v2, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #16]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x14, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x15, #32]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #2
	shl.16b	v1, v2, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #64]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x14, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x15, #80]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #2
	shl.16b	v1, v2, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #112]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x15, #128]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #2
	shl.16b	v1, v2, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #160]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x14, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x15, #176]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #2
	shl.16b	v1, v2, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #208]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x14, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x15, #224]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	shl.16b	v3, v3, #4
	shl.16b	v1, v1, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v1, #2
	sri.16b	v3, v2, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB33_2
LBB33_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCFSeal                      ; -- Begin function BogCFSeal
	.p2align	2
_BogCFSeal:                             ; @BogCFSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB34_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
	movi.16b	v1, #12
LBB34_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x16]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x13, x2, x4
	str	q2, [x13]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	ldr	q4, [x16, #16]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #16]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #16]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	ldr	q4, [x14, #32]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #32]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #32]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	ldr	q4, [x16, #48]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v3, #2
	sri.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #48]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #48]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	ldr	q4, [x16, #64]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #64]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #64]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	ldr	q4, [x14, #80]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #80]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #80]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	ldr	q4, [x16, #96]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v3, #2
	sri.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #96]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #96]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	ldr	q4, [x16, #112]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #112]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #112]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	ldr	q4, [x14, #128]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #128]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #128]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	ldr	q4, [x16, #144]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v3, #2
	sri.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #144]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #144]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	ldr	q4, [x16, #160]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #160]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #160]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	ldr	q4, [x14, #176]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #176]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #176]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	ldr	q4, [x16, #192]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v3, #2
	sri.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #192]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #192]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	ldr	q4, [x16, #208]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	sri.16b	v4, v3, #2
	shl.16b	v2, v2, #4
	sri.16b	v4, v2, #6
	ldr	q2, [x12, #208]
	orr.16b	v3, v2, v1
	and.16b	v4, v4, v0
	add.16b	v3, v3, v4
	bit.16b	v2, v3, v0
	str	q2, [x13, #208]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	ldr	q4, [x14, #224]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v2, v4, #4
	sri.16b	v3, v2, #6
	and.16b	v2, v3, v0
	ldr	q3, [x12, #224]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	str	q2, [x13, #224]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x16, #240]
	shl.16b	v4, v4, #4
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v4, v3, #2
	sri.16b	v4, v2, #6
	and.16b	v2, v4, v0
	ldr	q3, [x12, #240]
	orr.16b	v4, v3, v1
	add.16b	v2, v4, v2
	bif.16b	v2, v3, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q2, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB34_2
LBB34_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogCFUnseal                    ; -- Begin function BogCFUnseal
	.p2align	2
_BogCFUnseal:                           ; @BogCFUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB35_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
	movi.16b	v0, #243
LBB35_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x12, x1, x4
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x13, x2, x4
	str	q1, [x13]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #16]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #16]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x14, #32]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #32]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #32]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #48]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #48]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #64]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #64]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x14, #80]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #80]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #80]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #96]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #96]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #112]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x14, #128]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #128]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #128]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #144]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #144]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #160]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #160]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x14, #176]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #176]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #176]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #192]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #192]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	sri.16b	v3, v2, #2
	shl.16b	v1, v1, #4
	sri.16b	v3, v1, #6
	ldr	q1, [x12, #208]
	and.16b	v2, v1, v0
	and.16b	v3, v3, v0
	sub.16b	v2, v2, v3
	bit.16b	v1, v2, v0
	str	q1, [x13, #208]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x14, #224]
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v2, v1, #2
	shl.16b	v1, v3, #4
	sri.16b	v2, v1, #6
	and.16b	v1, v2, v0
	ldr	q2, [x12, #224]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	str	q1, [x13, #224]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	shl.16b	v3, v3, #4
	shl.16b	v2, v2, #4
	shl.16b	v1, v1, #4
	sri.16b	v3, v2, #2
	sri.16b	v3, v1, #6
	and.16b	v1, v3, v0
	ldr	q2, [x12, #240]
	and.16b	v3, v2, v0
	sub.16b	v1, v3, v1
	bif.16b	v1, v2, v0
	add	x12, x11, #1
	cmp	x12, x8
	csinc	x11, xzr, x11, eq
	add	x12, x10, #1
	cmp	x12, x8
	str	q1, [x13, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB35_2
LBB35_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDASeal                      ; -- Begin function BogDASeal
	.p2align	2
_BogDASeal:                             ; @BogDASeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB36_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB36_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13]
	add.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #16]
	add.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #32]
	add.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #48]
	add.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #64]
	add.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #80]
	add.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #96]
	add.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #112]
	add.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #128]
	add.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #144]
	add.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #160]
	add.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #176]
	add.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #192]
	add.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #208]
	add.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #224]
	add.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #240]
	add.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB36_2
LBB36_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDAUnseal                    ; -- Begin function BogDAUnseal
	.p2align	2
_BogDAUnseal:                           ; @BogDAUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB37_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB37_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13]
	sub.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #16]
	sub.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #32]
	sub.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #48]
	sub.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #64]
	sub.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #80]
	sub.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #96]
	sub.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #112]
	sub.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #128]
	sub.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #144]
	sub.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #160]
	sub.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #176]
	sub.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #192]
	sub.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #208]
	sub.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #224]
	sub.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v2, v1, #2
	sli.16b	v2, v0, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #240]
	sub.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB37_2
LBB37_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDBSeal                      ; -- Begin function BogDBSeal
	.p2align	2
_BogDBSeal:                             ; @BogDBSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB38_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB38_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13]
	add.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #16]
	add.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #32]
	add.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #48]
	add.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #64]
	add.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #80]
	add.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #96]
	add.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #112]
	add.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #128]
	add.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #144]
	add.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #160]
	add.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #176]
	add.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #192]
	add.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #208]
	add.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #224]
	add.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #240]
	add.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB38_2
LBB38_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDBUnseal                    ; -- Begin function BogDBUnseal
	.p2align	2
_BogDBUnseal:                           ; @BogDBUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB39_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB39_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13]
	sub.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #16]
	sub.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #32]
	sub.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #48]
	sub.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #64]
	sub.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #80]
	sub.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #96]
	sub.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #112]
	sub.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #128]
	sub.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #144]
	sub.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #160]
	sub.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #176]
	sub.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #192]
	sub.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #208]
	sub.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #224]
	sub.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v1, v2, #2
	sli.16b	v1, v0, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #240]
	sub.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB39_2
LBB39_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDCSeal                      ; -- Begin function BogDCSeal
	.p2align	2
_BogDCSeal:                             ; @BogDCSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB40_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB40_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13]
	add.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #16]
	add.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #32]
	add.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #48]
	add.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #64]
	add.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #80]
	add.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #96]
	add.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #112]
	add.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #128]
	add.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #144]
	add.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #160]
	add.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #176]
	add.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #192]
	add.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #208]
	add.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #224]
	add.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #240]
	add.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB40_2
LBB40_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDCUnseal                    ; -- Begin function BogDCUnseal
	.p2align	2
_BogDCUnseal:                           ; @BogDCUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB41_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB41_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13]
	sub.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #16]
	sub.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #32]
	sub.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #48]
	sub.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #64]
	sub.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #80]
	sub.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #96]
	sub.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #112]
	sub.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #128]
	sub.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #144]
	sub.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #160]
	sub.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #176]
	sub.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #192]
	sub.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #208]
	sub.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #224]
	sub.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v2, v0, #2
	sli.16b	v2, v1, #4
	shl.16b	v0, v2, #2
	ldr	q1, [x13, #240]
	sub.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB41_2
LBB41_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDDSeal                      ; -- Begin function BogDDSeal
	.p2align	2
_BogDDSeal:                             ; @BogDDSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB42_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB42_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13]
	add.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #16]
	add.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #32]
	add.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #48]
	add.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #64]
	add.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #80]
	add.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #96]
	add.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #112]
	add.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #128]
	add.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #144]
	add.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #160]
	add.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #176]
	add.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #192]
	add.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #208]
	add.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #224]
	add.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #240]
	add.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB42_2
LBB42_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDDUnseal                    ; -- Begin function BogDDUnseal
	.p2align	2
_BogDDUnseal:                           ; @BogDDUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB43_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB43_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13]
	sub.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #16]
	sub.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #32]
	sub.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #48]
	sub.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #64]
	sub.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #80]
	sub.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #96]
	sub.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #112]
	sub.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #128]
	sub.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #144]
	sub.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #160]
	sub.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #176]
	sub.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #192]
	sub.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #208]
	sub.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #224]
	sub.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v0, v2, #2
	sli.16b	v0, v1, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #240]
	sub.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB43_2
LBB43_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDESeal                      ; -- Begin function BogDESeal
	.p2align	2
_BogDESeal:                             ; @BogDESeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB44_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB44_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13]
	add.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #16]
	add.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #32]
	add.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #48]
	add.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #64]
	add.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #80]
	add.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #96]
	add.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #112]
	add.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #128]
	add.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #144]
	add.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #160]
	add.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #176]
	add.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #192]
	add.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #208]
	add.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #224]
	add.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #240]
	add.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB44_2
LBB44_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDEUnseal                    ; -- Begin function BogDEUnseal
	.p2align	2
_BogDEUnseal:                           ; @BogDEUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB45_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB45_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13]
	sub.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #16]
	sub.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #32]
	sub.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #48]
	sub.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #64]
	sub.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #80]
	sub.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #96]
	sub.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #112]
	sub.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #128]
	sub.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #144]
	sub.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #160]
	sub.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #176]
	sub.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #192]
	sub.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #208]
	sub.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #224]
	sub.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v1, v0, #2
	sli.16b	v1, v2, #4
	shl.16b	v0, v1, #2
	ldr	q1, [x13, #240]
	sub.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB45_2
LBB45_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDFSeal                      ; -- Begin function BogDFSeal
	.p2align	2
_BogDFSeal:                             ; @BogDFSeal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB46_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB46_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13]
	add.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #16]
	add.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #32]
	add.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #48]
	add.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #64]
	add.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #80]
	add.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #96]
	add.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #112]
	add.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #128]
	add.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #144]
	add.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #160]
	add.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #176]
	add.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #192]
	add.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #208]
	add.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #224]
	add.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #240]
	add.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB46_2
LBB46_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_BogDFUnseal                    ; -- Begin function BogDFUnseal
	.p2align	2
_BogDFUnseal:                           ; @BogDFUnseal
	.cfi_startproc
; %bb.0:
	cmp	x4, x5
	b.hs	LBB47_3
; %bb.1:
	lsr	x8, x3, #8
	ldr	x9, [x0, #16]
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	lsr	x11, x4, #8
	add	x9, x9, x11
	udiv	x10, x9, x8
	msub	x9, x10, x8, x9
	ldp	x12, x10, [x0]
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	add	x10, x10, x11
	udiv	x13, x10, x8
	msub	x10, x13, x8, x10
	udiv	x13, x12, x8
	msub	x12, x13, x8, x12
	add	x11, x12, x11
	udiv	x12, x11, x8
	msub	x11, x12, x8, x11
LBB47_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x16, x1, x9, lsl #8
	add	x13, x1, x4
	add	x12, x2, x4
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13]
	sub.16b	v0, v1, v0
	str	q0, [x12]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #16]
	sub.16b	v0, v1, v0
	str	q0, [x12, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #32]
	sub.16b	v0, v1, v0
	str	q0, [x12, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #48]
	sub.16b	v0, v1, v0
	str	q0, [x12, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #64]
	sub.16b	v0, v1, v0
	str	q0, [x12, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #80]
	sub.16b	v0, v1, v0
	str	q0, [x12, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #96]
	sub.16b	v0, v1, v0
	str	q0, [x12, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #112]
	sub.16b	v0, v1, v0
	str	q0, [x12, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #128]
	sub.16b	v0, v1, v0
	str	q0, [x12, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #144]
	sub.16b	v0, v1, v0
	str	q0, [x12, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #160]
	sub.16b	v0, v1, v0
	str	q0, [x12, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #176]
	sub.16b	v0, v1, v0
	str	q0, [x12, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #192]
	sub.16b	v0, v1, v0
	str	q0, [x12, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #208]
	sub.16b	v0, v1, v0
	str	q0, [x12, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #224]
	sub.16b	v0, v1, v0
	str	q0, [x12, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	sli.16b	v0, v1, #2
	sli.16b	v0, v2, #4
	shl.16b	v0, v0, #2
	ldr	q1, [x13, #240]
	sub.16b	v0, v1, v0
	add	x13, x11, #1
	cmp	x13, x8
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x8
	str	q0, [x12, #240]
	csinc	x10, xzr, x10, eq
	add	x12, x9, #1
	cmp	x12, x8
	csinc	x9, xzr, x9, eq
	add	x4, x4, #256
	cmp	x4, x5
	b.lo	LBB47_2
LBB47_3:
	ret
	.cfi_endproc
                                        ; -- End function
.subsections_via_symbols
