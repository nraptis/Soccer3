	.build_version macos, 26, 0	sdk_version 27, 2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_QuirkHighASeal                 ; -- Begin function QuirkHighASeal
	.p2align	2
_QuirkHighASeal:                        ; @QuirkHighASeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB0_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB0_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x17]
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x13]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x16, x2, x8
	str	q0, [x16]
	ldr	q0, [x17, #16]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #16]
	ldr	q0, [x17, #32]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #48]
	ldr	q0, [x17, #64]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #80]
	ldr	q0, [x17, #96]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #112]
	ldr	q0, [x17, #128]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #144]
	ldr	q0, [x17, #160]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #176]
	ldr	q0, [x17, #192]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #208]
	ldr	q0, [x17, #224]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x13, #240]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q0, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB0_2
LBB0_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighAUnseal               ; -- Begin function QuirkHighAUnseal
	.p2align	2
_QuirkHighAUnseal:                      ; @QuirkHighAUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB1_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
	movi.16b	v0, #15
LBB1_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q1, [x13]
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x17]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x16, x2, x8
	str	q1, [x16]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #16]
	ldr	q1, [x17, #32]
	ldr	q2, [x13, #32]
	ldr	q3, [x14, #32]
	ldr	q4, [x15, #32]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #32]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #48]
	ldr	q3, [x14, #48]
	ldr	q4, [x15, #48]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #64]
	ldr	q1, [x17, #80]
	ldr	q2, [x13, #80]
	ldr	q3, [x14, #80]
	ldr	q4, [x15, #80]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #80]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #96]
	ldr	q3, [x14, #96]
	ldr	q4, [x15, #96]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #112]
	ldr	q1, [x17, #128]
	ldr	q2, [x13, #128]
	ldr	q3, [x14, #128]
	ldr	q4, [x15, #128]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #128]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #144]
	ldr	q3, [x14, #144]
	ldr	q4, [x15, #144]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #160]
	ldr	q1, [x17, #176]
	ldr	q2, [x13, #176]
	ldr	q3, [x14, #176]
	ldr	q4, [x15, #176]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #176]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #192]
	ldr	q3, [x14, #192]
	ldr	q4, [x15, #192]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #208]
	ldr	q1, [x17, #224]
	ldr	q2, [x13, #224]
	ldr	q3, [x14, #224]
	ldr	q4, [x15, #224]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #224]
	ldr	q1, [x17, #240]
	ldr	q2, [x13, #240]
	ldr	q3, [x14, #240]
	ldr	q4, [x15, #240]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB1_2
LBB1_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighBSeal                 ; -- Begin function QuirkHighBSeal
	.p2align	2
_QuirkHighBSeal:                        ; @QuirkHighBSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB2_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB2_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x17]
	ldr	q1, [x14]
	ldr	q2, [x15, #240]
	ldr	q3, [x13]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x16, x2, x8
	str	q0, [x16]
	ldr	q0, [x17, #16]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #16]
	ldr	q0, [x17, #32]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #48]
	ldr	q0, [x17, #64]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #80]
	ldr	q0, [x17, #96]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #112]
	ldr	q0, [x17, #128]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #144]
	ldr	q0, [x17, #160]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #176]
	ldr	q0, [x17, #192]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #208]
	ldr	q0, [x17, #224]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x13, #240]
	ldr	q2, [x14, #240]
	ldr	q3, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q0, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB2_2
LBB2_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighBUnseal               ; -- Begin function QuirkHighBUnseal
	.p2align	2
_QuirkHighBUnseal:                      ; @QuirkHighBUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB3_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
	movi.16b	v0, #15
LBB3_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q1, [x13]
	ldr	q2, [x14]
	ldr	q3, [x15, #240]
	ldr	q4, [x17]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x16, x2, x8
	str	q1, [x16]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #16]
	ldr	q1, [x17, #32]
	ldr	q2, [x13, #32]
	ldr	q3, [x14, #32]
	ldr	q4, [x15, #208]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #32]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #48]
	ldr	q3, [x14, #48]
	ldr	q4, [x15, #192]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #64]
	ldr	q1, [x17, #80]
	ldr	q2, [x13, #80]
	ldr	q3, [x14, #80]
	ldr	q4, [x15, #160]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #80]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #96]
	ldr	q3, [x14, #96]
	ldr	q4, [x15, #144]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #112]
	ldr	q1, [x17, #128]
	ldr	q2, [x13, #128]
	ldr	q3, [x14, #128]
	ldr	q4, [x15, #112]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #128]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #144]
	ldr	q3, [x14, #144]
	ldr	q4, [x15, #96]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #160]
	ldr	q1, [x17, #176]
	ldr	q2, [x13, #176]
	ldr	q3, [x14, #176]
	ldr	q4, [x15, #64]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #176]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #192]
	ldr	q3, [x14, #192]
	ldr	q4, [x15, #48]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #208]
	ldr	q1, [x17, #224]
	ldr	q2, [x13, #224]
	ldr	q3, [x14, #224]
	ldr	q4, [x15, #16]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #224]
	ldr	q1, [x17, #240]
	ldr	q2, [x13, #240]
	ldr	q3, [x14, #240]
	ldr	q4, [x15]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB3_2
LBB3_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighCSeal                 ; -- Begin function QuirkHighCSeal
	.p2align	2
_QuirkHighCSeal:                        ; @QuirkHighCSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB4_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB4_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x17]
	ldr	q1, [x14, #240]
	ldr	q2, [x15]
	ldr	q3, [x13]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x16, x2, x8
	str	q0, [x16]
	ldr	q0, [x17, #16]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #16]
	ldr	q0, [x17, #32]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #48]
	ldr	q0, [x17, #64]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #80]
	ldr	q0, [x17, #96]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #112]
	ldr	q0, [x17, #128]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #144]
	ldr	q0, [x17, #160]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #176]
	ldr	q0, [x17, #192]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #208]
	ldr	q0, [x17, #224]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x13, #240]
	ldr	q2, [x14]
	ldr	q3, [x15, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q0, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB4_2
LBB4_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighCUnseal               ; -- Begin function QuirkHighCUnseal
	.p2align	2
_QuirkHighCUnseal:                      ; @QuirkHighCUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB5_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
	movi.16b	v0, #15
LBB5_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q1, [x13]
	ldr	q2, [x14, #240]
	ldr	q3, [x15]
	ldr	q4, [x17]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x16, x2, x8
	str	q1, [x16]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #16]
	ldr	q1, [x17, #32]
	ldr	q2, [x13, #32]
	ldr	q3, [x14, #208]
	ldr	q4, [x15, #32]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #32]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #48]
	ldr	q3, [x14, #192]
	ldr	q4, [x15, #48]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #64]
	ldr	q1, [x17, #80]
	ldr	q2, [x13, #80]
	ldr	q3, [x14, #160]
	ldr	q4, [x15, #80]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #80]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #96]
	ldr	q3, [x14, #144]
	ldr	q4, [x15, #96]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #112]
	ldr	q1, [x17, #128]
	ldr	q2, [x13, #128]
	ldr	q3, [x14, #112]
	ldr	q4, [x15, #128]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #128]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #144]
	ldr	q3, [x14, #96]
	ldr	q4, [x15, #144]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #160]
	ldr	q1, [x17, #176]
	ldr	q2, [x13, #176]
	ldr	q3, [x14, #64]
	ldr	q4, [x15, #176]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #176]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #192]
	ldr	q3, [x14, #48]
	ldr	q4, [x15, #192]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #208]
	ldr	q1, [x17, #224]
	ldr	q2, [x13, #224]
	ldr	q3, [x14, #16]
	ldr	q4, [x15, #224]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #224]
	ldr	q1, [x17, #240]
	ldr	q2, [x13, #240]
	ldr	q3, [x14]
	ldr	q4, [x15, #240]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB5_2
LBB5_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighDSeal                 ; -- Begin function QuirkHighDSeal
	.p2align	2
_QuirkHighDSeal:                        ; @QuirkHighDSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB6_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB6_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x17]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x13]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x16, x2, x8
	str	q0, [x16]
	ldr	q0, [x17, #16]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #16]
	ldr	q0, [x17, #32]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #48]
	ldr	q0, [x17, #64]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #80]
	ldr	q0, [x17, #96]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #112]
	ldr	q0, [x17, #128]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #144]
	ldr	q0, [x17, #160]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #176]
	ldr	q0, [x17, #192]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #208]
	ldr	q0, [x17, #224]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x13, #240]
	ldr	q2, [x14]
	ldr	q3, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q0, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB6_2
LBB6_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighDUnseal               ; -- Begin function QuirkHighDUnseal
	.p2align	2
_QuirkHighDUnseal:                      ; @QuirkHighDUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB7_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
	movi.16b	v0, #15
LBB7_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q1, [x13]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x17]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x16, x2, x8
	str	q1, [x16]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #16]
	ldr	q1, [x17, #32]
	ldr	q2, [x13, #32]
	ldr	q3, [x14, #208]
	ldr	q4, [x15, #208]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #32]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #48]
	ldr	q3, [x14, #192]
	ldr	q4, [x15, #192]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #64]
	ldr	q1, [x17, #80]
	ldr	q2, [x13, #80]
	ldr	q3, [x14, #160]
	ldr	q4, [x15, #160]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #80]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #96]
	ldr	q3, [x14, #144]
	ldr	q4, [x15, #144]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #112]
	ldr	q1, [x17, #128]
	ldr	q2, [x13, #128]
	ldr	q3, [x14, #112]
	ldr	q4, [x15, #112]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #128]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #144]
	ldr	q3, [x14, #96]
	ldr	q4, [x15, #96]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #160]
	ldr	q1, [x17, #176]
	ldr	q2, [x13, #176]
	ldr	q3, [x14, #64]
	ldr	q4, [x15, #64]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #176]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #192]
	ldr	q3, [x14, #48]
	ldr	q4, [x15, #48]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #208]
	ldr	q1, [x17, #224]
	ldr	q2, [x13, #224]
	ldr	q3, [x14, #16]
	ldr	q4, [x15, #16]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #224]
	ldr	q1, [x17, #240]
	ldr	q2, [x13, #240]
	ldr	q3, [x14]
	ldr	q4, [x15]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB7_2
LBB7_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighESeal                 ; -- Begin function QuirkHighESeal
	.p2align	2
_QuirkHighESeal:                        ; @QuirkHighESeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB8_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB8_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x17]
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x13, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x16, x2, x8
	str	q0, [x16]
	ldr	q0, [x17, #16]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #16]
	ldr	q0, [x17, #32]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #48]
	ldr	q0, [x17, #64]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #80]
	ldr	q0, [x17, #96]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #112]
	ldr	q0, [x17, #128]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #144]
	ldr	q0, [x17, #160]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #176]
	ldr	q0, [x17, #192]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #208]
	ldr	q0, [x17, #224]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x13]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q0, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB8_2
LBB8_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighEUnseal               ; -- Begin function QuirkHighEUnseal
	.p2align	2
_QuirkHighEUnseal:                      ; @QuirkHighEUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB9_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
	movi.16b	v0, #15
LBB9_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q1, [x13, #240]
	ldr	q2, [x14]
	ldr	q3, [x15]
	ldr	q4, [x17]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x16, x2, x8
	str	q1, [x16]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #16]
	ldr	q1, [x17, #32]
	ldr	q2, [x13, #208]
	ldr	q3, [x14, #32]
	ldr	q4, [x15, #32]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #32]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #192]
	ldr	q3, [x14, #48]
	ldr	q4, [x15, #48]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #48]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #64]
	ldr	q1, [x17, #80]
	ldr	q2, [x13, #160]
	ldr	q3, [x14, #80]
	ldr	q4, [x15, #80]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #80]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #144]
	ldr	q3, [x14, #96]
	ldr	q4, [x15, #96]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #96]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #112]
	ldr	q1, [x17, #128]
	ldr	q2, [x13, #112]
	ldr	q3, [x14, #128]
	ldr	q4, [x15, #128]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #128]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #96]
	ldr	q3, [x14, #144]
	ldr	q4, [x15, #144]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #144]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #160]
	ldr	q1, [x17, #176]
	ldr	q2, [x13, #64]
	ldr	q3, [x14, #176]
	ldr	q4, [x15, #176]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #176]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #48]
	ldr	q3, [x14, #192]
	ldr	q4, [x15, #192]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #192]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #208]
	ldr	q1, [x17, #224]
	ldr	q2, [x13, #16]
	ldr	q3, [x14, #224]
	ldr	q4, [x15, #224]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #224]
	ldr	q1, [x17, #240]
	ldr	q2, [x13]
	ldr	q3, [x14, #240]
	ldr	q4, [x15, #240]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB9_2
LBB9_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighFSeal                 ; -- Begin function QuirkHighFSeal
	.p2align	2
_QuirkHighFSeal:                        ; @QuirkHighFSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB10_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB10_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x17]
	ldr	q1, [x14]
	ldr	q2, [x15, #240]
	ldr	q3, [x13, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x16, x2, x8
	str	q0, [x16]
	ldr	q0, [x17, #16]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #16]
	ldr	q0, [x17, #32]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #48]
	ldr	q0, [x17, #64]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #80]
	ldr	q0, [x17, #96]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #112]
	ldr	q0, [x17, #128]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #144]
	ldr	q0, [x17, #160]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #176]
	ldr	q0, [x17, #192]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #208]
	ldr	q0, [x17, #224]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x13]
	ldr	q2, [x14, #240]
	ldr	q3, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q0, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB10_2
LBB10_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighFUnseal               ; -- Begin function QuirkHighFUnseal
	.p2align	2
_QuirkHighFUnseal:                      ; @QuirkHighFUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB11_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
	movi.16b	v0, #15
LBB11_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q1, [x13, #240]
	ldr	q2, [x14]
	ldr	q3, [x15, #240]
	ldr	q4, [x17]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x16, x2, x8
	str	q1, [x16]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #16]
	ldr	q1, [x17, #32]
	ldr	q2, [x13, #208]
	ldr	q3, [x14, #32]
	ldr	q4, [x15, #208]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #32]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #192]
	ldr	q3, [x14, #48]
	ldr	q4, [x15, #192]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #48]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #64]
	ldr	q1, [x17, #80]
	ldr	q2, [x13, #160]
	ldr	q3, [x14, #80]
	ldr	q4, [x15, #160]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #80]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #144]
	ldr	q3, [x14, #96]
	ldr	q4, [x15, #144]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #96]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #112]
	ldr	q1, [x17, #128]
	ldr	q2, [x13, #112]
	ldr	q3, [x14, #128]
	ldr	q4, [x15, #112]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #128]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #96]
	ldr	q3, [x14, #144]
	ldr	q4, [x15, #96]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #144]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #160]
	ldr	q1, [x17, #176]
	ldr	q2, [x13, #64]
	ldr	q3, [x14, #176]
	ldr	q4, [x15, #64]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #176]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #48]
	ldr	q3, [x14, #192]
	ldr	q4, [x15, #48]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #192]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #208]
	ldr	q1, [x17, #224]
	ldr	q2, [x13, #16]
	ldr	q3, [x14, #224]
	ldr	q4, [x15, #16]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #224]
	ldr	q1, [x17, #240]
	ldr	q2, [x13]
	ldr	q3, [x14, #240]
	ldr	q4, [x15]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB11_2
LBB11_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighGSeal                 ; -- Begin function QuirkHighGSeal
	.p2align	2
_QuirkHighGSeal:                        ; @QuirkHighGSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB12_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB12_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x17]
	ldr	q1, [x14, #240]
	ldr	q2, [x15]
	ldr	q3, [x13, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x16, x2, x8
	str	q0, [x16]
	ldr	q0, [x17, #16]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #16]
	ldr	q0, [x17, #32]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #48]
	ldr	q0, [x17, #64]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #80]
	ldr	q0, [x17, #96]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #112]
	ldr	q0, [x17, #128]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #144]
	ldr	q0, [x17, #160]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #176]
	ldr	q0, [x17, #192]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #208]
	ldr	q0, [x17, #224]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x13]
	ldr	q2, [x14]
	ldr	q3, [x15, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q0, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB12_2
LBB12_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighGUnseal               ; -- Begin function QuirkHighGUnseal
	.p2align	2
_QuirkHighGUnseal:                      ; @QuirkHighGUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB13_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
	movi.16b	v0, #15
LBB13_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q1, [x13, #240]
	ldr	q2, [x14, #240]
	ldr	q3, [x15]
	ldr	q4, [x17]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x16, x2, x8
	str	q1, [x16]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #16]
	ldr	q1, [x17, #32]
	ldr	q2, [x13, #208]
	ldr	q3, [x14, #208]
	ldr	q4, [x15, #32]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #32]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #192]
	ldr	q3, [x14, #192]
	ldr	q4, [x15, #48]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #48]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #64]
	ldr	q1, [x17, #80]
	ldr	q2, [x13, #160]
	ldr	q3, [x14, #160]
	ldr	q4, [x15, #80]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #80]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #144]
	ldr	q3, [x14, #144]
	ldr	q4, [x15, #96]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #96]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #112]
	ldr	q1, [x17, #128]
	ldr	q2, [x13, #112]
	ldr	q3, [x14, #112]
	ldr	q4, [x15, #128]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #128]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #96]
	ldr	q3, [x14, #96]
	ldr	q4, [x15, #144]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #144]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #160]
	ldr	q1, [x17, #176]
	ldr	q2, [x13, #64]
	ldr	q3, [x14, #64]
	ldr	q4, [x15, #176]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #176]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #48]
	ldr	q3, [x14, #48]
	ldr	q4, [x15, #192]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #192]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #208]
	ldr	q1, [x17, #224]
	ldr	q2, [x13, #16]
	ldr	q3, [x14, #16]
	ldr	q4, [x15, #224]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #224]
	ldr	q1, [x17, #240]
	ldr	q2, [x13]
	ldr	q3, [x14]
	ldr	q4, [x15, #240]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB13_2
LBB13_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighHSeal                 ; -- Begin function QuirkHighHSeal
	.p2align	2
_QuirkHighHSeal:                        ; @QuirkHighHSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB14_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB14_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x17]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x13, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x16, x2, x8
	str	q0, [x16]
	ldr	q0, [x17, #16]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #16]
	ldr	q0, [x17, #32]
	ldr	q1, [x13, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x15, #208]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x13, #192]
	ldr	q2, [x14, #192]
	ldr	q3, [x15, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #48]
	ldr	q0, [x17, #64]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x13, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x15, #160]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #80]
	ldr	q0, [x17, #96]
	ldr	q1, [x13, #144]
	ldr	q2, [x14, #144]
	ldr	q3, [x15, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #112]
	ldr	q0, [x17, #128]
	ldr	q1, [x13, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x15, #112]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x13, #96]
	ldr	q2, [x14, #96]
	ldr	q3, [x15, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #144]
	ldr	q0, [x17, #160]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x13, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x15, #64]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #176]
	ldr	q0, [x17, #192]
	ldr	q1, [x13, #48]
	ldr	q2, [x14, #48]
	ldr	q3, [x15, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	str	q0, [x16, #208]
	ldr	q0, [x17, #224]
	ldr	q1, [x13, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x15, #16]
	and.16b	v2, v3, v2
	shl.16b	v3, v0, #4
	eor.16b	v1, v2, v1
	add.16b	v1, v1, v3
	sri.16b	v0, v1, #4
	str	q0, [x16, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x13]
	ldr	q2, [x14]
	ldr	q3, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v2, v0, #4
	add.16b	v1, v1, v2
	sri.16b	v0, v1, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q0, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB14_2
LBB14_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkHighHUnseal               ; -- Begin function QuirkHighHUnseal
	.p2align	2
_QuirkHighHUnseal:                      ; @QuirkHighHUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB15_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
	movi.16b	v0, #15
LBB15_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x14, x1, x11, lsl #8
	add	x15, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q1, [x13, #240]
	ldr	q2, [x14, #240]
	ldr	q3, [x15, #240]
	ldr	q4, [x17]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x16, x2, x8
	str	q1, [x16]
	ldr	q1, [x13, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x15, #224]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #16]
	ldr	q1, [x17, #32]
	ldr	q2, [x13, #208]
	ldr	q3, [x14, #208]
	ldr	q4, [x15, #208]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #32]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #192]
	ldr	q3, [x14, #192]
	ldr	q4, [x15, #192]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #48]
	ldr	q1, [x13, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x15, #176]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #64]
	ldr	q1, [x17, #80]
	ldr	q2, [x13, #160]
	ldr	q3, [x14, #160]
	ldr	q4, [x15, #160]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #80]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #144]
	ldr	q3, [x14, #144]
	ldr	q4, [x15, #144]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #96]
	ldr	q1, [x13, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x15, #128]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #112]
	ldr	q1, [x17, #128]
	ldr	q2, [x13, #112]
	ldr	q3, [x14, #112]
	ldr	q4, [x15, #112]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #128]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #96]
	ldr	q3, [x14, #96]
	ldr	q4, [x15, #96]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #144]
	ldr	q1, [x13, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x15, #80]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #160]
	ldr	q1, [x17, #176]
	ldr	q2, [x13, #64]
	ldr	q3, [x14, #64]
	ldr	q4, [x15, #64]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #176]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #48]
	ldr	q3, [x14, #48]
	ldr	q4, [x15, #48]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #192]
	ldr	q1, [x13, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x15, #32]
	and.16b	v2, v3, v2
	ldr	q3, [x17, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x16, #208]
	ldr	q1, [x17, #224]
	ldr	q2, [x13, #16]
	ldr	q3, [x14, #16]
	ldr	q4, [x15, #16]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	str	q1, [x16, #224]
	ldr	q1, [x17, #240]
	ldr	q2, [x13]
	ldr	q3, [x14]
	ldr	q4, [x15]
	and.16b	v3, v4, v3
	eor.16b	v2, v3, v2
	ushr.16b	v2, v2, #4
	sub.16b	v2, v1, v2
	bit.16b	v1, v2, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x16, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB15_2
LBB15_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowASeal                  ; -- Begin function QuirkLowASeal
	.p2align	2
_QuirkLowASeal:                         ; @QuirkLowASeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB16_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB16_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB16_2
LBB16_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowAUnseal                ; -- Begin function QuirkLowAUnseal
	.p2align	2
_QuirkLowAUnseal:                       ; @QuirkLowAUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB17_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB17_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB17_2
LBB17_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowBSeal                  ; -- Begin function QuirkLowBSeal
	.p2align	2
_QuirkLowBSeal:                         ; @QuirkLowBSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB18_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB18_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB18_2
LBB18_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowBUnseal                ; -- Begin function QuirkLowBUnseal
	.p2align	2
_QuirkLowBUnseal:                       ; @QuirkLowBUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB19_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB19_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14, #240]
	ldr	q2, [x15, #240]
	ldr	q3, [x16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB19_2
LBB19_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowCSeal                  ; -- Begin function QuirkLowCSeal
	.p2align	2
_QuirkLowCSeal:                         ; @QuirkLowCSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB20_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB20_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14, #240]
	ldr	q2, [x15]
	ldr	q3, [x16, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB20_2
LBB20_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowCUnseal                ; -- Begin function QuirkLowCUnseal
	.p2align	2
_QuirkLowCUnseal:                       ; @QuirkLowCUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB21_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB21_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14, #240]
	ldr	q2, [x15]
	ldr	q3, [x16, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB21_2
LBB21_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowDSeal                  ; -- Begin function QuirkLowDSeal
	.p2align	2
_QuirkLowDSeal:                         ; @QuirkLowDSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB22_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB22_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14, #240]
	ldr	q2, [x15]
	ldr	q3, [x16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB22_2
LBB22_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowDUnseal                ; -- Begin function QuirkLowDUnseal
	.p2align	2
_QuirkLowDUnseal:                       ; @QuirkLowDUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB23_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB23_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #16]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #48]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #80]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #112]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #144]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #176]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #208]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14, #240]
	ldr	q2, [x15]
	ldr	q3, [x16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB23_2
LBB23_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowESeal                  ; -- Begin function QuirkLowESeal
	.p2align	2
_QuirkLowESeal:                         ; @QuirkLowESeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB24_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB24_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB24_2
LBB24_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowEUnseal                ; -- Begin function QuirkLowEUnseal
	.p2align	2
_QuirkLowEUnseal:                       ; @QuirkLowEUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB25_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB25_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14]
	ldr	q2, [x15, #240]
	ldr	q3, [x16, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB25_2
LBB25_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowFSeal                  ; -- Begin function QuirkLowFSeal
	.p2align	2
_QuirkLowFSeal:                         ; @QuirkLowFSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB26_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB26_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14]
	ldr	q2, [x15, #240]
	ldr	q3, [x16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB26_2
LBB26_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowFUnseal                ; -- Begin function QuirkLowFUnseal
	.p2align	2
_QuirkLowFUnseal:                       ; @QuirkLowFUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB27_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB27_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #16]
	ldr	q3, [x16, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #48]
	ldr	q3, [x16, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #80]
	ldr	q3, [x16, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #112]
	ldr	q3, [x16, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #144]
	ldr	q3, [x16, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #176]
	ldr	q3, [x16, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #208]
	ldr	q3, [x16, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14]
	ldr	q2, [x15, #240]
	ldr	q3, [x16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB27_2
LBB27_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowGSeal                  ; -- Begin function QuirkLowGSeal
	.p2align	2
_QuirkLowGSeal:                         ; @QuirkLowGSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB28_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB28_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB28_2
LBB28_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowGUnseal                ; -- Begin function QuirkLowGUnseal
	.p2align	2
_QuirkLowGUnseal:                       ; @QuirkLowGUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB29_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB29_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #48]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #112]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #144]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #208]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16, #240]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB29_2
LBB29_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowHSeal                  ; -- Begin function QuirkLowHSeal
	.p2align	2
_QuirkLowHSeal:                         ; @QuirkLowHSeal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB30_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB30_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	add.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB30_2
LBB30_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkLowHUnseal                ; -- Begin function QuirkLowHUnseal
	.p2align	2
_QuirkLowHUnseal:                       ; @QuirkLowHUnseal
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB31_3
; %bb.1:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #8
	ldr	x10, [x0, #16]
	udiv	x11, x10, x9
	msub	x10, x11, x9, x10
	ldp	x12, x11, [x0]
	udiv	x13, x11, x9
	msub	x11, x13, x9, x11
	udiv	x13, x12, x9
	msub	x12, x13, x9, x12
LBB31_2:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	add	x13, x2, x8
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	and.16b	v1, v2, v1
	ldr	q2, [x17]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13]
	ldr	q0, [x17, #16]
	ldr	q1, [x14, #224]
	ldr	q2, [x15, #224]
	ldr	q3, [x16, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #32]
	ldr	q0, [x17, #48]
	ldr	q1, [x14, #192]
	ldr	q2, [x15, #192]
	ldr	q3, [x16, #192]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #64]
	ldr	q0, [x17, #80]
	ldr	q1, [x14, #160]
	ldr	q2, [x15, #160]
	ldr	q3, [x16, #160]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #96]
	ldr	q0, [x17, #112]
	ldr	q1, [x14, #128]
	ldr	q2, [x15, #128]
	ldr	q3, [x16, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #128]
	ldr	q0, [x17, #144]
	ldr	q1, [x14, #96]
	ldr	q2, [x15, #96]
	ldr	q3, [x16, #96]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #160]
	ldr	q0, [x17, #176]
	ldr	q1, [x14, #64]
	ldr	q2, [x15, #64]
	ldr	q3, [x16, #64]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #192]
	ldr	q0, [x17, #208]
	ldr	q1, [x14, #32]
	ldr	q2, [x15, #32]
	ldr	q3, [x16, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	shl.16b	v0, v0, #4
	sub.16b	v0, v2, v0
	str	q0, [x13, #224]
	ldr	q0, [x17, #240]
	ldr	q1, [x14]
	ldr	q2, [x15]
	ldr	q3, [x16]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q0, [x13, #240]
	csinc	x11, xzr, x11, eq
	add	x13, x10, #1
	cmp	x13, x9
	csinc	x10, xzr, x10, eq
	add	x8, x8, #256
	cmp	x8, x3
	b.lo	LBB31_2
LBB31_3:
	ret
	.cfi_endproc
                                        ; -- End function
.subsections_via_symbols
