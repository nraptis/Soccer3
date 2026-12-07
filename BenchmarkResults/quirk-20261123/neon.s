	.build_version macos, 26, 0	sdk_version 27, 2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_QuirkNEONProbe                 ; -- Begin function QuirkNEONProbe
	.p2align	2
_QuirkNEONProbe:                        ; @QuirkNEONProbe
	.cfi_startproc
; %bb.0:
	b	__ZN17TESTQuirkHighNEON8SealDataERK13TESTQuirkHighPKhPhm
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON8SealDataERK13TESTQuirkHighPKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON8SealDataERK13TESTQuirkHighPKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON8SealDataERK13TESTQuirkHighPKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON8SealDataERK13TESTQuirkHighPKhPhm: ; @_ZN17TESTQuirkHighNEON8SealDataERK13TESTQuirkHighPKhPhm
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB1_7
; %bb.1:
	mov	w8, #0                          ; =0x0
	cbz	x2, LBB1_8
; %bb.2:
	cbz	x1, LBB1_8
; %bb.3:
	and	x9, x3, #0xff
	cbnz	x9, LBB1_8
; %bb.4:
	cmp	x1, x2
	b.eq	LBB1_9
; %bb.5:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB1_9
; %bb.6:
	mov	w0, #0                          ; =0x0
	ret
LBB1_7:
	mov	w8, #1                          ; =0x1
LBB1_8:
	mov	x0, x8
	ret
LBB1_9:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	ldrb	w8, [x0, #24]
	lsl	w8, w8, #2
	ldrb	w9, [x0, #25]
	orr	w8, w8, w9, lsl #1
	ldrb	w9, [x0, #26]
	orr	w8, w8, w9
	cmp	w8, #3
	b.gt	LBB1_13
; %bb.10:
	cmp	w8, #1
	b.gt	LBB1_16
; %bb.11:
	cbnz	w8, LBB1_20
; %bb.12:
	bl	__ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_13:
	cmp	w8, #5
	b.gt	LBB1_18
; %bb.14:
	cmp	w8, #4
	b.ne	LBB1_21
; %bb.15:
	bl	__ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_16:
	cmp	w8, #2
	b.ne	LBB1_22
; %bb.17:
	bl	__ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_18:
	cmp	w8, #6
	b.ne	LBB1_23
; %bb.19:
	bl	__ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_20:
	bl	__ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_21:
	bl	__ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_22:
	bl	__ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
LBB1_23:
	bl	__ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm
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
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	ldr	q3, [x17]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x2, x8
	str	q3, [x13]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #16]
	ldr	q0, [x15, #32]
	ldr	q1, [x16, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x17, #32]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #64]
	ldr	q0, [x15, #80]
	ldr	q1, [x16, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x17, #80]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #96]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #112]
	ldr	q0, [x15, #128]
	ldr	q1, [x16, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x17, #128]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #160]
	ldr	q0, [x15, #176]
	ldr	q1, [x16, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x17, #176]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #192]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #208]
	ldr	q0, [x15, #224]
	ldr	q1, [x16, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x17, #224]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q3, [x13, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILb0ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm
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
LBB3_2:                                 ; =>This Inner Loop Header: Depth=1
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	ldr	q3, [x17]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x2, x8
	str	q3, [x13]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #16]
	ldr	q0, [x15, #32]
	ldr	q1, [x16, #208]
	ldr	q2, [x14, #32]
	ldr	q3, [x17, #32]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #64]
	ldr	q0, [x15, #80]
	ldr	q1, [x16, #160]
	ldr	q2, [x14, #80]
	ldr	q3, [x17, #80]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #96]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #112]
	ldr	q0, [x15, #128]
	ldr	q1, [x16, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x17, #128]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #160]
	ldr	q0, [x15, #176]
	ldr	q1, [x16, #64]
	ldr	q2, [x14, #176]
	ldr	q3, [x17, #176]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #192]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #208]
	ldr	q0, [x15, #224]
	ldr	q1, [x16, #16]
	ldr	q2, [x14, #224]
	ldr	q3, [x17, #224]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q3, [x13, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm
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
	add	x14, x1, x12, lsl #8
	add	x15, x1, x11, lsl #8
	add	x16, x1, x10, lsl #8
	add	x17, x1, x8
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	ldr	q3, [x17]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x2, x8
	str	q3, [x13]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #16]
	ldr	q0, [x15, #208]
	ldr	q1, [x16, #32]
	ldr	q2, [x14, #32]
	ldr	q3, [x17, #32]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #64]
	ldr	q0, [x15, #160]
	ldr	q1, [x16, #80]
	ldr	q2, [x14, #80]
	ldr	q3, [x17, #80]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #96]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #112]
	ldr	q0, [x15, #112]
	ldr	q1, [x16, #128]
	ldr	q2, [x14, #128]
	ldr	q3, [x17, #128]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #160]
	ldr	q0, [x15, #64]
	ldr	q1, [x16, #176]
	ldr	q2, [x14, #176]
	ldr	q3, [x17, #176]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #192]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #208]
	ldr	q0, [x15, #16]
	ldr	q1, [x16, #224]
	ldr	q2, [x14, #224]
	ldr	q3, [x17, #224]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q3, [x13, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILb0ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm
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
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x17]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x2, x8
	str	q3, [x13]
	ldr	q0, [x14, #16]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #16]
	ldr	q0, [x15, #208]
	ldr	q1, [x16, #208]
	ldr	q2, [x14, #32]
	ldr	q3, [x17, #32]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #32]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #48]
	ldr	q0, [x14, #64]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #64]
	ldr	q0, [x15, #160]
	ldr	q1, [x16, #160]
	ldr	q2, [x14, #80]
	ldr	q3, [x17, #80]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #80]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #96]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #96]
	ldr	q0, [x14, #112]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #112]
	ldr	q0, [x15, #112]
	ldr	q1, [x16, #112]
	ldr	q2, [x14, #128]
	ldr	q3, [x17, #128]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #128]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #144]
	ldr	q0, [x14, #160]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #160]
	ldr	q0, [x15, #64]
	ldr	q1, [x16, #64]
	ldr	q2, [x14, #176]
	ldr	q3, [x17, #176]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #176]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #192]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #192]
	ldr	q0, [x14, #208]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #208]
	ldr	q0, [x15, #16]
	ldr	q1, [x16, #16]
	ldr	q2, [x14, #224]
	ldr	q3, [x17, #224]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #224]
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q3, [x13, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb0EEEvRK13TESTQuirkHighPKhPhm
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
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16]
	ldr	q3, [x17]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x2, x8
	str	q3, [x13]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #16]
	ldr	q0, [x15, #32]
	ldr	q1, [x16, #32]
	ldr	q2, [x14, #208]
	ldr	q3, [x17, #32]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #32]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #64]
	ldr	q0, [x15, #80]
	ldr	q1, [x16, #80]
	ldr	q2, [x14, #160]
	ldr	q3, [x17, #80]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #96]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #96]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #112]
	ldr	q0, [x15, #128]
	ldr	q1, [x16, #128]
	ldr	q2, [x14, #112]
	ldr	q3, [x17, #128]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #128]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #160]
	ldr	q0, [x15, #176]
	ldr	q1, [x16, #176]
	ldr	q2, [x14, #64]
	ldr	q3, [x17, #176]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #192]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #192]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #208]
	ldr	q0, [x15, #224]
	ldr	q1, [x16, #224]
	ldr	q2, [x14, #16]
	ldr	q3, [x17, #224]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #224]
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q3, [x13, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILb1ELb0ELb1EEEvRK13TESTQuirkHighPKhPhm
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
	ldr	q0, [x14, #240]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	ldr	q3, [x17]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x2, x8
	str	q3, [x13]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #16]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #16]
	ldr	q0, [x15, #32]
	ldr	q1, [x16, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x17, #32]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #32]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #64]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #64]
	ldr	q0, [x15, #80]
	ldr	q1, [x16, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x17, #80]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #96]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #96]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #112]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #112]
	ldr	q0, [x15, #128]
	ldr	q1, [x16, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x17, #128]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #128]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #160]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #160]
	ldr	q0, [x15, #176]
	ldr	q1, [x16, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x17, #176]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #192]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #192]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #208]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #208]
	ldr	q0, [x15, #224]
	ldr	q1, [x16, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x17, #224]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #224]
	ldr	q0, [x14]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q3, [x13, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb0EEEvRK13TESTQuirkHighPKhPhm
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
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16]
	ldr	q3, [x17]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x2, x8
	str	q3, [x13]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #16]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #16]
	ldr	q0, [x15, #208]
	ldr	q1, [x16, #32]
	ldr	q2, [x14, #208]
	ldr	q3, [x17, #32]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #32]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #64]
	ldr	q3, [x17, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #64]
	ldr	q0, [x15, #160]
	ldr	q1, [x16, #80]
	ldr	q2, [x14, #160]
	ldr	q3, [x17, #80]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #96]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #96]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #112]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #112]
	ldr	q0, [x15, #112]
	ldr	q1, [x16, #128]
	ldr	q2, [x14, #112]
	ldr	q3, [x17, #128]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #128]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #160]
	ldr	q3, [x17, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #160]
	ldr	q0, [x15, #64]
	ldr	q1, [x16, #176]
	ldr	q2, [x14, #64]
	ldr	q3, [x17, #176]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #192]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #192]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #208]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #208]
	ldr	q0, [x15, #16]
	ldr	q1, [x16, #224]
	ldr	q2, [x14, #16]
	ldr	q3, [x17, #224]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #224]
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16, #240]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q3, [x13, #240]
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
	.globl	__ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm ; -- Begin function _ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm
	.weak_def_can_be_hidden	__ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm
	.p2align	2
__ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm: ; @_ZN17TESTQuirkHighNEON5ApplyILb1ELb1ELb1EEEvRK13TESTQuirkHighPKhPhm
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
	ldr	q0, [x14, #240]
	ldr	q1, [x15, #240]
	ldr	q2, [x16, #240]
	ldr	q3, [x17]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x13, x2, x8
	str	q3, [x13]
	ldr	q0, [x14, #224]
	ldr	q1, [x15, #224]
	ldr	q2, [x16, #224]
	ldr	q3, [x17, #16]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #16]
	ldr	q0, [x15, #208]
	ldr	q1, [x16, #208]
	ldr	q2, [x14, #208]
	ldr	q3, [x17, #32]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #32]
	ldr	q0, [x14, #192]
	ldr	q1, [x15, #192]
	ldr	q2, [x16, #192]
	ldr	q3, [x17, #48]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #48]
	ldr	q0, [x14, #176]
	ldr	q1, [x15, #176]
	ldr	q2, [x16, #176]
	ldr	q3, [x17, #64]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #64]
	ldr	q0, [x15, #160]
	ldr	q1, [x16, #160]
	ldr	q2, [x14, #160]
	ldr	q3, [x17, #80]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #80]
	ldr	q0, [x14, #144]
	ldr	q1, [x15, #144]
	ldr	q2, [x16, #144]
	ldr	q3, [x17, #96]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #96]
	ldr	q0, [x14, #128]
	ldr	q1, [x15, #128]
	ldr	q2, [x16, #128]
	ldr	q3, [x17, #112]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #112]
	ldr	q0, [x15, #112]
	ldr	q1, [x16, #112]
	ldr	q2, [x14, #112]
	ldr	q3, [x17, #128]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #128]
	ldr	q0, [x14, #96]
	ldr	q1, [x15, #96]
	ldr	q2, [x16, #96]
	ldr	q3, [x17, #144]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #144]
	ldr	q0, [x14, #80]
	ldr	q1, [x15, #80]
	ldr	q2, [x16, #80]
	ldr	q3, [x17, #160]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #160]
	ldr	q0, [x15, #64]
	ldr	q1, [x16, #64]
	ldr	q2, [x14, #64]
	ldr	q3, [x17, #176]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #176]
	ldr	q0, [x14, #48]
	ldr	q1, [x15, #48]
	ldr	q2, [x16, #48]
	ldr	q3, [x17, #192]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #192]
	ldr	q0, [x14, #32]
	ldr	q1, [x15, #32]
	ldr	q2, [x16, #32]
	ldr	q3, [x17, #208]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	str	q3, [x13, #208]
	ldr	q0, [x15, #16]
	ldr	q1, [x16, #16]
	ldr	q2, [x14, #16]
	ldr	q3, [x17, #224]
	and.16b	v0, v1, v0
	eor.16b	v0, v0, v2
	sri.16b	v3, v0, #4
	str	q3, [x13, #224]
	ldr	q0, [x14]
	ldr	q1, [x15]
	ldr	q2, [x16]
	ldr	q3, [x17, #240]
	and.16b	v1, v2, v1
	eor.16b	v0, v1, v0
	sri.16b	v3, v0, #4
	add	x14, x12, #1
	cmp	x14, x9
	csinc	x12, xzr, x12, eq
	add	x14, x11, #1
	cmp	x14, x9
	str	q3, [x13, #240]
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
.subsections_via_symbols
