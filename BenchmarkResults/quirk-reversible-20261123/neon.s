	.build_version macos, 26, 0	sdk_version 27, 2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_QuirkNEONProbe                 ; -- Begin function QuirkNEONProbe
	.p2align	2
_QuirkNEONProbe:                        ; @QuirkNEONProbe
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	cbz	x3, LBB0_11
; %bb.1:
	mov	w8, #0                          ; =0x0
	cbz	x2, LBB0_7
; %bb.2:
	cbz	x1, LBB0_7
; %bb.3:
	and	x9, x3, #0xff
	cbnz	x9, LBB0_7
; %bb.4:
	cmp	x1, x2
	b.eq	LBB0_8
; %bb.5:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB0_8
; %bb.6:
	mov	w8, #0                          ; =0x0
LBB0_7:
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB0_8:
	ldrb	w8, [x0, #27]
	cmp	w8, #1
	b.eq	LBB0_12
; %bb.9:
	cbnz	w8, LBB0_13
; %bb.10:
	bl	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE0ELb0EEEvRKS1_PKhPhm
LBB0_11:
	mov	w8, #1                          ; =0x1
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB0_12:
	bl	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb0EEEvRKS1_PKhPhm
	mov	w8, #1                          ; =0x1
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB0_13:
	mov	w8, #0                          ; =0x0
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_QuirkNEONInverseProbe          ; -- Begin function QuirkNEONInverseProbe
	.p2align	2
_QuirkNEONInverseProbe:                 ; @QuirkNEONInverseProbe
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	cbz	x3, LBB1_11
; %bb.1:
	mov	w8, #0                          ; =0x0
	cbz	x2, LBB1_7
; %bb.2:
	cbz	x1, LBB1_7
; %bb.3:
	and	x9, x3, #0xff
	cbnz	x9, LBB1_7
; %bb.4:
	cmp	x1, x2
	b.eq	LBB1_8
; %bb.5:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB1_8
; %bb.6:
	mov	w8, #0                          ; =0x0
LBB1_7:
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_8:
	ldrb	w8, [x0, #27]
	cmp	w8, #1
	b.eq	LBB1_12
; %bb.9:
	cbnz	w8, LBB1_13
; %bb.10:
	bl	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE0ELb0EEEvRKS1_PKhPhm
LBB1_11:
	mov	w8, #1                          ; =0x1
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_12:
	bl	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb1EEEvRKS1_PKhPhm
	mov	w8, #1                          ; =0x1
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_13:
	mov	w8, #0                          ; =0x0
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE0ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE0ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE0ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE0ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE0ELb0EEEvRKS1_PKhPhm
	.cfi_startproc
; %bb.0:
	ldrb	w8, [x0, #24]
	lsl	w8, w8, #2
	ldrb	w9, [x0, #25]
	orr	w8, w8, w9, lsl #1
	ldrb	w9, [x0, #26]
	orr	w8, w8, w9
	cmp	w8, #3
	b.gt	LBB2_4
; %bb.1:
	cmp	w8, #1
	b.gt	LBB2_7
; %bb.2:
	cbnz	w8, LBB2_11
; %bb.3:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm
LBB2_4:
	cmp	w8, #5
	b.gt	LBB2_9
; %bb.5:
	cmp	w8, #4
	b.ne	LBB2_12
; %bb.6:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm
LBB2_7:
	cmp	w8, #2
	b.ne	LBB2_13
; %bb.8:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm
LBB2_9:
	cmp	w8, #6
	b.ne	LBB2_14
; %bb.10:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm
LBB2_11:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm
LBB2_12:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm
LBB2_13:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm
LBB2_14:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb1EEEvRKS1_PKhPhm
	.cfi_startproc
; %bb.0:
	ldrb	w8, [x0, #24]
	lsl	w8, w8, #2
	ldrb	w9, [x0, #25]
	orr	w8, w8, w9, lsl #1
	ldrb	w9, [x0, #26]
	orr	w8, w8, w9
	cmp	w8, #3
	b.gt	LBB3_4
; %bb.1:
	cmp	w8, #1
	b.gt	LBB3_7
; %bb.2:
	cbnz	w8, LBB3_11
; %bb.3:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb0EEEvRKS1_PKhPhm
LBB3_4:
	cmp	w8, #5
	b.gt	LBB3_9
; %bb.5:
	cmp	w8, #4
	b.ne	LBB3_12
; %bb.6:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb0EEEvRKS1_PKhPhm
LBB3_7:
	cmp	w8, #2
	b.ne	LBB3_13
; %bb.8:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb0EEEvRKS1_PKhPhm
LBB3_9:
	cmp	w8, #6
	b.ne	LBB3_14
; %bb.10:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb0EEEvRKS1_PKhPhm
LBB3_11:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb1EEEvRKS1_PKhPhm
LBB3_12:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb1EEEvRKS1_PKhPhm
LBB3_13:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb1EEEvRKS1_PKhPhm
LBB3_14:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb1EEEvRKS1_PKhPhm
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON8DispatchILN13TESTQuirkHigh6UpdateE1ELb0EEEvRKS1_PKhPhm
	.cfi_startproc
; %bb.0:
	ldrb	w8, [x0, #24]
	lsl	w8, w8, #2
	ldrb	w9, [x0, #25]
	orr	w8, w8, w9, lsl #1
	ldrb	w9, [x0, #26]
	orr	w8, w8, w9
	cmp	w8, #3
	b.gt	LBB4_4
; %bb.1:
	cmp	w8, #1
	b.gt	LBB4_7
; %bb.2:
	cbnz	w8, LBB4_11
; %bb.3:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm
LBB4_4:
	cmp	w8, #5
	b.gt	LBB4_9
; %bb.5:
	cmp	w8, #4
	b.ne	LBB4_12
; %bb.6:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm
LBB4_7:
	cmp	w8, #2
	b.ne	LBB4_13
; %bb.8:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm
LBB4_9:
	cmp	w8, #6
	b.ne	LBB4_14
; %bb.10:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm
LBB4_11:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm
LBB4_12:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm
LBB4_13:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm
LBB4_14:
	b	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm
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
LBB5_2:                                 ; =>This Inner Loop Header: Depth=1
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
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #80]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #176]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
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
	b.lo	LBB5_2
LBB5_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm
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
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #80]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #176]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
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
	b.lo	LBB6_2
LBB6_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm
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
LBB7_2:                                 ; =>This Inner Loop Header: Depth=1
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
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #80]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #176]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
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
	b.lo	LBB7_2
LBB7_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm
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
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #16]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #80]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #112]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #176]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #208]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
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
	b.lo	LBB8_2
LBB8_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm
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
LBB9_2:                                 ; =>This Inner Loop Header: Depth=1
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
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #80]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #176]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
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
	b.lo	LBB9_2
LBB9_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm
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
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #80]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #176]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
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
	b.lo	LBB10_2
LBB10_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm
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
LBB11_2:                                ; =>This Inner Loop Header: Depth=1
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
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #80]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #176]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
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
	b.lo	LBB11_2
LBB11_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE0ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm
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
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #16]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #32]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #32]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #64]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #64]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #80]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #96]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #96]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #112]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #128]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #128]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #160]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #160]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #176]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #192]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #192]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
	str	q0, [x13, #208]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	and.16b	v1, v2, v1
	ldr	q2, [x17, #224]
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v2
	str	q0, [x13, #224]
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	ushr.16b	v0, v0, #4
	eor.16b	v0, v0, v3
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
	b.lo	LBB12_2
LBB12_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb0EEEvRKS1_PKhPhm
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
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q1, [x13]
	ldr	q2, [x16]
	ldr	q3, [x17]
	ldr	q4, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x14, x2, x8
	str	q1, [x14]
	ldr	q1, [x13, #16]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #32]
	ldr	q4, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #32]
	ldr	q1, [x16, #48]
	ldr	q2, [x17, #48]
	ldr	q3, [x13, #48]
	ldr	q4, [x15, #48]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #64]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #80]
	ldr	q4, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #80]
	ldr	q1, [x16, #96]
	ldr	q2, [x17, #96]
	ldr	q3, [x13, #96]
	ldr	q4, [x15, #96]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #128]
	ldr	q4, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #128]
	ldr	q1, [x16, #144]
	ldr	q2, [x17, #144]
	ldr	q3, [x13, #144]
	ldr	q4, [x15, #144]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #160]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #176]
	ldr	q4, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #176]
	ldr	q1, [x16, #192]
	ldr	q2, [x17, #192]
	ldr	q3, [x13, #192]
	ldr	q4, [x15, #192]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #224]
	ldr	q4, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #224]
	ldr	q1, [x16, #240]
	ldr	q2, [x17, #240]
	ldr	q3, [x13, #240]
	ldr	q4, [x15, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb0ELb1EEEvRKS1_PKhPhm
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
	movi.16b	v0, #15
LBB14_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q1, [x13]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	ldr	q4, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x14, x2, x8
	str	q1, [x14]
	ldr	q1, [x13, #16]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #224]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	ldr	q4, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #32]
	ldr	q1, [x16, #48]
	ldr	q2, [x17, #192]
	ldr	q3, [x13, #48]
	ldr	q4, [x15, #48]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #176]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #160]
	ldr	q4, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #80]
	ldr	q1, [x16, #96]
	ldr	q2, [x17, #144]
	ldr	q3, [x13, #96]
	ldr	q4, [x15, #96]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #128]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	ldr	q4, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #128]
	ldr	q1, [x16, #144]
	ldr	q2, [x17, #96]
	ldr	q3, [x13, #144]
	ldr	q4, [x15, #144]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #80]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #64]
	ldr	q4, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #176]
	ldr	q1, [x16, #192]
	ldr	q2, [x17, #48]
	ldr	q3, [x13, #192]
	ldr	q4, [x15, #192]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #32]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	ldr	q4, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #224]
	ldr	q1, [x16, #240]
	ldr	q2, [x17]
	ldr	q3, [x13, #240]
	ldr	q4, [x15, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb0EEEvRKS1_PKhPhm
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
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q1, [x13]
	ldr	q2, [x16, #240]
	ldr	q3, [x17]
	ldr	q4, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x14, x2, x8
	str	q1, [x14]
	ldr	q1, [x13, #16]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #32]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #32]
	ldr	q4, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #32]
	ldr	q1, [x16, #192]
	ldr	q2, [x17, #48]
	ldr	q3, [x13, #48]
	ldr	q4, [x15, #48]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #64]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #80]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #80]
	ldr	q4, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #80]
	ldr	q1, [x16, #144]
	ldr	q2, [x17, #96]
	ldr	q3, [x13, #96]
	ldr	q4, [x15, #96]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #128]
	ldr	q4, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #128]
	ldr	q1, [x16, #96]
	ldr	q2, [x17, #144]
	ldr	q3, [x13, #144]
	ldr	q4, [x15, #144]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #160]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #176]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #176]
	ldr	q4, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #176]
	ldr	q1, [x16, #48]
	ldr	q2, [x17, #192]
	ldr	q3, [x13, #192]
	ldr	q4, [x15, #192]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #224]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #224]
	ldr	q4, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #224]
	ldr	q1, [x16]
	ldr	q2, [x17, #240]
	ldr	q3, [x13, #240]
	ldr	q4, [x15, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb0ELb1ELb1EEEvRKS1_PKhPhm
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
	movi.16b	v0, #15
LBB16_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q1, [x13]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	ldr	q4, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x14, x2, x8
	str	q1, [x14]
	ldr	q1, [x13, #16]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #224]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #32]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	ldr	q4, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #32]
	ldr	q1, [x16, #192]
	ldr	q2, [x17, #192]
	ldr	q3, [x13, #48]
	ldr	q4, [x15, #48]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #48]
	ldr	q1, [x13, #64]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #176]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #80]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #160]
	ldr	q4, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #80]
	ldr	q1, [x16, #144]
	ldr	q2, [x17, #144]
	ldr	q3, [x13, #96]
	ldr	q4, [x15, #96]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #96]
	ldr	q1, [x13, #112]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #128]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #128]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	ldr	q4, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #128]
	ldr	q1, [x16, #96]
	ldr	q2, [x17, #96]
	ldr	q3, [x13, #144]
	ldr	q4, [x15, #144]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #144]
	ldr	q1, [x13, #160]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #80]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #176]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #64]
	ldr	q4, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #176]
	ldr	q1, [x16, #48]
	ldr	q2, [x17, #48]
	ldr	q3, [x13, #192]
	ldr	q4, [x15, #192]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #192]
	ldr	q1, [x13, #208]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #32]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #224]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	ldr	q4, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #224]
	ldr	q1, [x16]
	ldr	q2, [x17]
	ldr	q3, [x13, #240]
	ldr	q4, [x15, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb0EEEvRKS1_PKhPhm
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
	movi.16b	v0, #15
LBB17_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q1, [x13, #240]
	ldr	q2, [x16]
	ldr	q3, [x17]
	ldr	q4, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x14, x2, x8
	str	q1, [x14]
	ldr	q1, [x13, #224]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #208]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #32]
	ldr	q4, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #32]
	ldr	q1, [x16, #48]
	ldr	q2, [x17, #48]
	ldr	q3, [x13, #192]
	ldr	q4, [x15, #48]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #48]
	ldr	q1, [x13, #176]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #64]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #160]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #80]
	ldr	q4, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #80]
	ldr	q1, [x16, #96]
	ldr	q2, [x17, #96]
	ldr	q3, [x13, #144]
	ldr	q4, [x15, #96]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #96]
	ldr	q1, [x13, #128]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #112]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #128]
	ldr	q4, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #128]
	ldr	q1, [x16, #144]
	ldr	q2, [x17, #144]
	ldr	q3, [x13, #96]
	ldr	q4, [x15, #144]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #144]
	ldr	q1, [x13, #80]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #160]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #64]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #176]
	ldr	q4, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #176]
	ldr	q1, [x16, #192]
	ldr	q2, [x17, #192]
	ldr	q3, [x13, #48]
	ldr	q4, [x15, #192]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #192]
	ldr	q1, [x13, #32]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #16]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #224]
	ldr	q4, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #224]
	ldr	q1, [x16, #240]
	ldr	q2, [x17, #240]
	ldr	q3, [x13]
	ldr	q4, [x15, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb0ELb1EEEvRKS1_PKhPhm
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
	movi.16b	v0, #15
LBB18_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q1, [x13, #240]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	ldr	q4, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x14, x2, x8
	str	q1, [x14]
	ldr	q1, [x13, #224]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #224]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #208]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	ldr	q4, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #32]
	ldr	q1, [x16, #48]
	ldr	q2, [x17, #192]
	ldr	q3, [x13, #192]
	ldr	q4, [x15, #48]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #48]
	ldr	q1, [x13, #176]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #176]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #160]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #160]
	ldr	q4, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #80]
	ldr	q1, [x16, #96]
	ldr	q2, [x17, #144]
	ldr	q3, [x13, #144]
	ldr	q4, [x15, #96]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #96]
	ldr	q1, [x13, #128]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #128]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #112]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	ldr	q4, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #128]
	ldr	q1, [x16, #144]
	ldr	q2, [x17, #96]
	ldr	q3, [x13, #96]
	ldr	q4, [x15, #144]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #144]
	ldr	q1, [x13, #80]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #80]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #64]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #64]
	ldr	q4, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #176]
	ldr	q1, [x16, #192]
	ldr	q2, [x17, #48]
	ldr	q3, [x13, #48]
	ldr	q4, [x15, #192]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #192]
	ldr	q1, [x13, #32]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #32]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #16]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	ldr	q4, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #224]
	ldr	q1, [x16, #240]
	ldr	q2, [x17]
	ldr	q3, [x13]
	ldr	q4, [x15, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb0EEEvRKS1_PKhPhm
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
	movi.16b	v0, #15
LBB19_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q1, [x13, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x17]
	ldr	q4, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x14, x2, x8
	str	q1, [x14]
	ldr	q1, [x13, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #208]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #32]
	ldr	q4, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #32]
	ldr	q1, [x16, #192]
	ldr	q2, [x17, #48]
	ldr	q3, [x13, #192]
	ldr	q4, [x15, #48]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #48]
	ldr	q1, [x13, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #64]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #160]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #80]
	ldr	q4, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #80]
	ldr	q1, [x16, #144]
	ldr	q2, [x17, #96]
	ldr	q3, [x13, #144]
	ldr	q4, [x15, #96]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #96]
	ldr	q1, [x13, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #112]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #128]
	ldr	q4, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #128]
	ldr	q1, [x16, #96]
	ldr	q2, [x17, #144]
	ldr	q3, [x13, #96]
	ldr	q4, [x15, #144]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #144]
	ldr	q1, [x13, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #160]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #64]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #176]
	ldr	q4, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #176]
	ldr	q1, [x16, #48]
	ldr	q2, [x17, #192]
	ldr	q3, [x13, #48]
	ldr	q4, [x15, #192]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #192]
	ldr	q1, [x13, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #16]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #224]
	ldr	q4, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #224]
	ldr	q1, [x16]
	ldr	q2, [x17, #240]
	ldr	q3, [x13]
	ldr	q4, [x15, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb1ELb1ELb1ELb1EEEvRKS1_PKhPhm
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
	movi.16b	v0, #15
LBB20_2:                                ; =>This Inner Loop Header: Depth=1
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q1, [x13, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	ldr	q4, [x15]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x14, x2, x8
	str	q1, [x14]
	ldr	q1, [x13, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #224]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #16]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #16]
	ldr	q1, [x13, #208]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	ldr	q4, [x15, #32]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #32]
	ldr	q1, [x16, #192]
	ldr	q2, [x17, #192]
	ldr	q3, [x13, #192]
	ldr	q4, [x15, #48]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #48]
	ldr	q1, [x13, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #176]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #64]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #64]
	ldr	q1, [x13, #160]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #160]
	ldr	q4, [x15, #80]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #80]
	ldr	q1, [x16, #144]
	ldr	q2, [x17, #144]
	ldr	q3, [x13, #144]
	ldr	q4, [x15, #96]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #96]
	ldr	q1, [x13, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #128]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #112]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #112]
	ldr	q1, [x13, #112]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	ldr	q4, [x15, #128]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #128]
	ldr	q1, [x16, #96]
	ldr	q2, [x17, #96]
	ldr	q3, [x13, #96]
	ldr	q4, [x15, #144]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #144]
	ldr	q1, [x13, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #80]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #160]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #160]
	ldr	q1, [x13, #64]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #64]
	ldr	q4, [x15, #176]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #176]
	ldr	q1, [x16, #48]
	ldr	q2, [x17, #48]
	ldr	q3, [x13, #48]
	ldr	q4, [x15, #192]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #192]
	ldr	q1, [x13, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #32]
	and.16b	v2, v3, v2
	ldr	q3, [x15, #208]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v3, v1
	bif.16b	v1, v3, v0
	str	q1, [x14, #208]
	ldr	q1, [x13, #16]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	ldr	q4, [x15, #224]
	and.16b	v2, v3, v2
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	str	q1, [x14, #224]
	ldr	q1, [x16]
	ldr	q2, [x17]
	ldr	q3, [x13]
	ldr	q4, [x15, #240]
	and.16b	v1, v2, v1
	eor.16b	v1, v1, v3
	ushr.16b	v1, v1, #4
	sub.16b	v1, v4, v1
	bif.16b	v1, v4, v0
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q1, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb0EEEvRKS1_PKhPhm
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
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q0, [x16]
	ldr	q1, [x17]
	ldr	q2, [x15]
	ldr	q3, [x13]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v3
	shl.16b	v1, v2, #4
	add.16b	v0, v1, v0
	sri.16b	v2, v0, #4
	add	x14, x2, x8
	str	q2, [x14]
	ldr	q0, [x13, #16]
	ldr	q1, [x16, #16]
	ldr	q2, [x17, #16]
	ldr	q3, [x15, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #16]
	ldr	q0, [x13, #32]
	ldr	q1, [x16, #32]
	ldr	q2, [x17, #32]
	ldr	q3, [x15, #32]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #32]
	ldr	q0, [x16, #48]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #48]
	ldr	q3, [x15, #48]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #48]
	ldr	q0, [x13, #64]
	ldr	q1, [x16, #64]
	ldr	q2, [x17, #64]
	ldr	q3, [x15, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #64]
	ldr	q0, [x13, #80]
	ldr	q1, [x16, #80]
	ldr	q2, [x17, #80]
	ldr	q3, [x15, #80]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #80]
	ldr	q0, [x16, #96]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #96]
	ldr	q3, [x15, #96]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #96]
	ldr	q0, [x13, #112]
	ldr	q1, [x16, #112]
	ldr	q2, [x17, #112]
	ldr	q3, [x15, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #112]
	ldr	q0, [x13, #128]
	ldr	q1, [x16, #128]
	ldr	q2, [x17, #128]
	ldr	q3, [x15, #128]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #128]
	ldr	q0, [x16, #144]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #144]
	ldr	q3, [x15, #144]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #144]
	ldr	q0, [x13, #160]
	ldr	q1, [x16, #160]
	ldr	q2, [x17, #160]
	ldr	q3, [x15, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #160]
	ldr	q0, [x13, #176]
	ldr	q1, [x16, #176]
	ldr	q2, [x17, #176]
	ldr	q3, [x15, #176]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #176]
	ldr	q0, [x16, #192]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #192]
	ldr	q3, [x15, #192]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #192]
	ldr	q0, [x13, #208]
	ldr	q1, [x16, #208]
	ldr	q2, [x17, #208]
	ldr	q3, [x15, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #208]
	ldr	q0, [x13, #224]
	ldr	q1, [x16, #224]
	ldr	q2, [x17, #224]
	ldr	q3, [x15, #224]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #224]
	ldr	q0, [x16, #240]
	ldr	q1, [x17, #240]
	ldr	q2, [x13, #240]
	ldr	q3, [x15, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q3, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb0ELb1EEEvRKS1_PKhPhm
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
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q0, [x16]
	ldr	q1, [x17, #240]
	ldr	q2, [x15]
	ldr	q3, [x13]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v3
	shl.16b	v1, v2, #4
	add.16b	v0, v1, v0
	sri.16b	v2, v0, #4
	add	x14, x2, x8
	str	q2, [x14]
	ldr	q0, [x13, #16]
	ldr	q1, [x16, #16]
	ldr	q2, [x17, #224]
	ldr	q3, [x15, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #16]
	ldr	q0, [x13, #32]
	ldr	q1, [x16, #32]
	ldr	q2, [x17, #208]
	ldr	q3, [x15, #32]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #32]
	ldr	q0, [x16, #48]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #48]
	ldr	q3, [x15, #48]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #48]
	ldr	q0, [x13, #64]
	ldr	q1, [x16, #64]
	ldr	q2, [x17, #176]
	ldr	q3, [x15, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #64]
	ldr	q0, [x13, #80]
	ldr	q1, [x16, #80]
	ldr	q2, [x17, #160]
	ldr	q3, [x15, #80]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #80]
	ldr	q0, [x16, #96]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #96]
	ldr	q3, [x15, #96]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #96]
	ldr	q0, [x13, #112]
	ldr	q1, [x16, #112]
	ldr	q2, [x17, #128]
	ldr	q3, [x15, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #112]
	ldr	q0, [x13, #128]
	ldr	q1, [x16, #128]
	ldr	q2, [x17, #112]
	ldr	q3, [x15, #128]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #128]
	ldr	q0, [x16, #144]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #144]
	ldr	q3, [x15, #144]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #144]
	ldr	q0, [x13, #160]
	ldr	q1, [x16, #160]
	ldr	q2, [x17, #80]
	ldr	q3, [x15, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #160]
	ldr	q0, [x13, #176]
	ldr	q1, [x16, #176]
	ldr	q2, [x17, #64]
	ldr	q3, [x15, #176]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #176]
	ldr	q0, [x16, #192]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #192]
	ldr	q3, [x15, #192]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #192]
	ldr	q0, [x13, #208]
	ldr	q1, [x16, #208]
	ldr	q2, [x17, #32]
	ldr	q3, [x15, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #208]
	ldr	q0, [x13, #224]
	ldr	q1, [x16, #224]
	ldr	q2, [x17, #16]
	ldr	q3, [x15, #224]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #224]
	ldr	q0, [x16, #240]
	ldr	q1, [x17]
	ldr	q2, [x13, #240]
	ldr	q3, [x15, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q3, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb0EEEvRKS1_PKhPhm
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
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q0, [x16, #240]
	ldr	q1, [x17]
	ldr	q2, [x15]
	ldr	q3, [x13]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v3
	shl.16b	v1, v2, #4
	add.16b	v0, v1, v0
	sri.16b	v2, v0, #4
	add	x14, x2, x8
	str	q2, [x14]
	ldr	q0, [x13, #16]
	ldr	q1, [x16, #224]
	ldr	q2, [x17, #16]
	ldr	q3, [x15, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #16]
	ldr	q0, [x13, #32]
	ldr	q1, [x16, #208]
	ldr	q2, [x17, #32]
	ldr	q3, [x15, #32]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #32]
	ldr	q0, [x16, #192]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #48]
	ldr	q3, [x15, #48]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #48]
	ldr	q0, [x13, #64]
	ldr	q1, [x16, #176]
	ldr	q2, [x17, #64]
	ldr	q3, [x15, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #64]
	ldr	q0, [x13, #80]
	ldr	q1, [x16, #160]
	ldr	q2, [x17, #80]
	ldr	q3, [x15, #80]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #80]
	ldr	q0, [x16, #144]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #96]
	ldr	q3, [x15, #96]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #96]
	ldr	q0, [x13, #112]
	ldr	q1, [x16, #128]
	ldr	q2, [x17, #112]
	ldr	q3, [x15, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #112]
	ldr	q0, [x13, #128]
	ldr	q1, [x16, #112]
	ldr	q2, [x17, #128]
	ldr	q3, [x15, #128]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #128]
	ldr	q0, [x16, #96]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #144]
	ldr	q3, [x15, #144]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #144]
	ldr	q0, [x13, #160]
	ldr	q1, [x16, #80]
	ldr	q2, [x17, #160]
	ldr	q3, [x15, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #160]
	ldr	q0, [x13, #176]
	ldr	q1, [x16, #64]
	ldr	q2, [x17, #176]
	ldr	q3, [x15, #176]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #176]
	ldr	q0, [x16, #48]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #192]
	ldr	q3, [x15, #192]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #192]
	ldr	q0, [x13, #208]
	ldr	q1, [x16, #32]
	ldr	q2, [x17, #208]
	ldr	q3, [x15, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #208]
	ldr	q0, [x13, #224]
	ldr	q1, [x16, #16]
	ldr	q2, [x17, #224]
	ldr	q3, [x15, #224]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #224]
	ldr	q0, [x16]
	ldr	q1, [x17, #240]
	ldr	q2, [x13, #240]
	ldr	q3, [x15, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q3, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb0ELb1ELb1EEEvRKS1_PKhPhm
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
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q0, [x16, #240]
	ldr	q1, [x17, #240]
	ldr	q2, [x15]
	ldr	q3, [x13]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v3
	shl.16b	v1, v2, #4
	add.16b	v0, v1, v0
	sri.16b	v2, v0, #4
	add	x14, x2, x8
	str	q2, [x14]
	ldr	q0, [x13, #16]
	ldr	q1, [x16, #224]
	ldr	q2, [x17, #224]
	ldr	q3, [x15, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #16]
	ldr	q0, [x13, #32]
	ldr	q1, [x16, #208]
	ldr	q2, [x17, #208]
	ldr	q3, [x15, #32]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #32]
	ldr	q0, [x16, #192]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #48]
	ldr	q3, [x15, #48]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #48]
	ldr	q0, [x13, #64]
	ldr	q1, [x16, #176]
	ldr	q2, [x17, #176]
	ldr	q3, [x15, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #64]
	ldr	q0, [x13, #80]
	ldr	q1, [x16, #160]
	ldr	q2, [x17, #160]
	ldr	q3, [x15, #80]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #80]
	ldr	q0, [x16, #144]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #96]
	ldr	q3, [x15, #96]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #96]
	ldr	q0, [x13, #112]
	ldr	q1, [x16, #128]
	ldr	q2, [x17, #128]
	ldr	q3, [x15, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #112]
	ldr	q0, [x13, #128]
	ldr	q1, [x16, #112]
	ldr	q2, [x17, #112]
	ldr	q3, [x15, #128]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #128]
	ldr	q0, [x16, #96]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #144]
	ldr	q3, [x15, #144]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #144]
	ldr	q0, [x13, #160]
	ldr	q1, [x16, #80]
	ldr	q2, [x17, #80]
	ldr	q3, [x15, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #160]
	ldr	q0, [x13, #176]
	ldr	q1, [x16, #64]
	ldr	q2, [x17, #64]
	ldr	q3, [x15, #176]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #176]
	ldr	q0, [x16, #48]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #192]
	ldr	q3, [x15, #192]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #192]
	ldr	q0, [x13, #208]
	ldr	q1, [x16, #32]
	ldr	q2, [x17, #32]
	ldr	q3, [x15, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #208]
	ldr	q0, [x13, #224]
	ldr	q1, [x16, #16]
	ldr	q2, [x17, #16]
	ldr	q3, [x15, #224]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #224]
	ldr	q0, [x16]
	ldr	q1, [x17]
	ldr	q2, [x13, #240]
	ldr	q3, [x15, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q3, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb0EEEvRKS1_PKhPhm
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
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q0, [x16]
	ldr	q1, [x17]
	ldr	q2, [x15]
	ldr	q3, [x13, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v3
	shl.16b	v1, v2, #4
	add.16b	v0, v1, v0
	sri.16b	v2, v0, #4
	add	x14, x2, x8
	str	q2, [x14]
	ldr	q0, [x13, #224]
	ldr	q1, [x16, #16]
	ldr	q2, [x17, #16]
	ldr	q3, [x15, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #16]
	ldr	q0, [x13, #208]
	ldr	q1, [x16, #32]
	ldr	q2, [x17, #32]
	ldr	q3, [x15, #32]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #32]
	ldr	q0, [x16, #48]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #192]
	ldr	q3, [x15, #48]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #48]
	ldr	q0, [x13, #176]
	ldr	q1, [x16, #64]
	ldr	q2, [x17, #64]
	ldr	q3, [x15, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #64]
	ldr	q0, [x13, #160]
	ldr	q1, [x16, #80]
	ldr	q2, [x17, #80]
	ldr	q3, [x15, #80]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #80]
	ldr	q0, [x16, #96]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #144]
	ldr	q3, [x15, #96]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #96]
	ldr	q0, [x13, #128]
	ldr	q1, [x16, #112]
	ldr	q2, [x17, #112]
	ldr	q3, [x15, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #112]
	ldr	q0, [x13, #112]
	ldr	q1, [x16, #128]
	ldr	q2, [x17, #128]
	ldr	q3, [x15, #128]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #128]
	ldr	q0, [x16, #144]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #96]
	ldr	q3, [x15, #144]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #144]
	ldr	q0, [x13, #80]
	ldr	q1, [x16, #160]
	ldr	q2, [x17, #160]
	ldr	q3, [x15, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #160]
	ldr	q0, [x13, #64]
	ldr	q1, [x16, #176]
	ldr	q2, [x17, #176]
	ldr	q3, [x15, #176]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #176]
	ldr	q0, [x16, #192]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #48]
	ldr	q3, [x15, #192]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #192]
	ldr	q0, [x13, #32]
	ldr	q1, [x16, #208]
	ldr	q2, [x17, #208]
	ldr	q3, [x15, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #208]
	ldr	q0, [x13, #16]
	ldr	q1, [x16, #224]
	ldr	q2, [x17, #224]
	ldr	q3, [x15, #224]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #224]
	ldr	q0, [x16, #240]
	ldr	q1, [x17, #240]
	ldr	q2, [x13]
	ldr	q3, [x15, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q3, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb0ELb1EEEvRKS1_PKhPhm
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
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q0, [x16]
	ldr	q1, [x17, #240]
	ldr	q2, [x15]
	ldr	q3, [x13, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v3
	shl.16b	v1, v2, #4
	add.16b	v0, v1, v0
	sri.16b	v2, v0, #4
	add	x14, x2, x8
	str	q2, [x14]
	ldr	q0, [x13, #224]
	ldr	q1, [x16, #16]
	ldr	q2, [x17, #224]
	ldr	q3, [x15, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #16]
	ldr	q0, [x13, #208]
	ldr	q1, [x16, #32]
	ldr	q2, [x17, #208]
	ldr	q3, [x15, #32]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #32]
	ldr	q0, [x16, #48]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #192]
	ldr	q3, [x15, #48]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #48]
	ldr	q0, [x13, #176]
	ldr	q1, [x16, #64]
	ldr	q2, [x17, #176]
	ldr	q3, [x15, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #64]
	ldr	q0, [x13, #160]
	ldr	q1, [x16, #80]
	ldr	q2, [x17, #160]
	ldr	q3, [x15, #80]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #80]
	ldr	q0, [x16, #96]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #144]
	ldr	q3, [x15, #96]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #96]
	ldr	q0, [x13, #128]
	ldr	q1, [x16, #112]
	ldr	q2, [x17, #128]
	ldr	q3, [x15, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #112]
	ldr	q0, [x13, #112]
	ldr	q1, [x16, #128]
	ldr	q2, [x17, #112]
	ldr	q3, [x15, #128]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #128]
	ldr	q0, [x16, #144]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #96]
	ldr	q3, [x15, #144]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #144]
	ldr	q0, [x13, #80]
	ldr	q1, [x16, #160]
	ldr	q2, [x17, #80]
	ldr	q3, [x15, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #160]
	ldr	q0, [x13, #64]
	ldr	q1, [x16, #176]
	ldr	q2, [x17, #64]
	ldr	q3, [x15, #176]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #176]
	ldr	q0, [x16, #192]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #48]
	ldr	q3, [x15, #192]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #192]
	ldr	q0, [x13, #32]
	ldr	q1, [x16, #208]
	ldr	q2, [x17, #32]
	ldr	q3, [x15, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #208]
	ldr	q0, [x13, #16]
	ldr	q1, [x16, #224]
	ldr	q2, [x17, #16]
	ldr	q3, [x15, #224]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #224]
	ldr	q0, [x16, #240]
	ldr	q1, [x17]
	ldr	q2, [x13]
	ldr	q3, [x15, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q3, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb0EEEvRKS1_PKhPhm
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
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q0, [x16, #240]
	ldr	q1, [x17]
	ldr	q2, [x15]
	ldr	q3, [x13, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v3
	shl.16b	v1, v2, #4
	add.16b	v0, v1, v0
	sri.16b	v2, v0, #4
	add	x14, x2, x8
	str	q2, [x14]
	ldr	q0, [x13, #224]
	ldr	q1, [x16, #224]
	ldr	q2, [x17, #16]
	ldr	q3, [x15, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #16]
	ldr	q0, [x13, #208]
	ldr	q1, [x16, #208]
	ldr	q2, [x17, #32]
	ldr	q3, [x15, #32]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #32]
	ldr	q0, [x16, #192]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #192]
	ldr	q3, [x15, #48]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #48]
	ldr	q0, [x13, #176]
	ldr	q1, [x16, #176]
	ldr	q2, [x17, #64]
	ldr	q3, [x15, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #64]
	ldr	q0, [x13, #160]
	ldr	q1, [x16, #160]
	ldr	q2, [x17, #80]
	ldr	q3, [x15, #80]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #80]
	ldr	q0, [x16, #144]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #144]
	ldr	q3, [x15, #96]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #96]
	ldr	q0, [x13, #128]
	ldr	q1, [x16, #128]
	ldr	q2, [x17, #112]
	ldr	q3, [x15, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #112]
	ldr	q0, [x13, #112]
	ldr	q1, [x16, #112]
	ldr	q2, [x17, #128]
	ldr	q3, [x15, #128]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #128]
	ldr	q0, [x16, #96]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #96]
	ldr	q3, [x15, #144]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #144]
	ldr	q0, [x13, #80]
	ldr	q1, [x16, #80]
	ldr	q2, [x17, #160]
	ldr	q3, [x15, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #160]
	ldr	q0, [x13, #64]
	ldr	q1, [x16, #64]
	ldr	q2, [x17, #176]
	ldr	q3, [x15, #176]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #176]
	ldr	q0, [x16, #48]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #48]
	ldr	q3, [x15, #192]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #192]
	ldr	q0, [x13, #32]
	ldr	q1, [x16, #32]
	ldr	q2, [x17, #208]
	ldr	q3, [x15, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #208]
	ldr	q0, [x13, #16]
	ldr	q1, [x16, #16]
	ldr	q2, [x17, #224]
	ldr	q3, [x15, #224]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #224]
	ldr	q0, [x16]
	ldr	q1, [x17, #240]
	ldr	q2, [x13]
	ldr	q3, [x15, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q3, [x14, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILN13TESTQuirkHigh6UpdateE1ELb0ELb1ELb1ELb1EEEvRKS1_PKhPhm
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
	add	x13, x1, x12, lsl #8
	add	x16, x1, x11, lsl #8
	add	x17, x1, x10, lsl #8
	add	x15, x1, x8
	ldr	q0, [x16, #240]
	ldr	q1, [x17, #240]
	ldr	q2, [x15]
	ldr	q3, [x13, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v3
	shl.16b	v1, v2, #4
	add.16b	v0, v1, v0
	sri.16b	v2, v0, #4
	add	x14, x2, x8
	str	q2, [x14]
	ldr	q0, [x13, #224]
	ldr	q1, [x16, #224]
	ldr	q2, [x17, #224]
	ldr	q3, [x15, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #16]
	ldr	q0, [x13, #208]
	ldr	q1, [x16, #208]
	ldr	q2, [x17, #208]
	ldr	q3, [x15, #32]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #32]
	ldr	q0, [x16, #192]
	ldr	q1, [x17, #192]
	ldr	q2, [x13, #192]
	ldr	q3, [x15, #48]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #48]
	ldr	q0, [x13, #176]
	ldr	q1, [x16, #176]
	ldr	q2, [x17, #176]
	ldr	q3, [x15, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #64]
	ldr	q0, [x13, #160]
	ldr	q1, [x16, #160]
	ldr	q2, [x17, #160]
	ldr	q3, [x15, #80]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #80]
	ldr	q0, [x16, #144]
	ldr	q1, [x17, #144]
	ldr	q2, [x13, #144]
	ldr	q3, [x15, #96]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #96]
	ldr	q0, [x13, #128]
	ldr	q1, [x16, #128]
	ldr	q2, [x17, #128]
	ldr	q3, [x15, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #112]
	ldr	q0, [x13, #112]
	ldr	q1, [x16, #112]
	ldr	q2, [x17, #112]
	ldr	q3, [x15, #128]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #128]
	ldr	q0, [x16, #96]
	ldr	q1, [x17, #96]
	ldr	q2, [x13, #96]
	ldr	q3, [x15, #144]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #144]
	ldr	q0, [x13, #80]
	ldr	q1, [x16, #80]
	ldr	q2, [x17, #80]
	ldr	q3, [x15, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #160]
	ldr	q0, [x13, #64]
	ldr	q1, [x16, #64]
	ldr	q2, [x17, #64]
	ldr	q3, [x15, #176]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #176]
	ldr	q0, [x16, #48]
	ldr	q1, [x17, #48]
	ldr	q2, [x13, #48]
	ldr	q3, [x15, #192]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #192]
	ldr	q0, [x13, #32]
	ldr	q1, [x16, #32]
	ldr	q2, [x17, #32]
	ldr	q3, [x15, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #208]
	ldr	q0, [x13, #16]
	ldr	q1, [x16, #16]
	ldr	q2, [x17, #16]
	ldr	q3, [x15, #224]
	and.16b	v1, v2, v1
	shl.16b	v2, v3, #4
	eor.16b	v0, v1, v0
	add.16b	v0, v2, v0
	sri.16b	v3, v0, #4
	str	q3, [x14, #224]
	ldr	q0, [x16]
	ldr	q1, [x17]
	ldr	q2, [x13]
	ldr	q3, [x15, #240]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	shl.16b	v1, v3, #4
	add.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x12, #1
	cmp	x13, x9
	csinc	x12, xzr, x12, eq
	add	x13, x11, #1
	cmp	x13, x9
	str	q3, [x14, #240]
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
.subsections_via_symbols
