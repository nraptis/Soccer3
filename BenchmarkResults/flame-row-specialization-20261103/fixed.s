	.build_version macos, 26, 0	sdk_version 26, 5
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_MakeFixed                      ; -- Begin function MakeFixed
	.p2align	2
_MakeFixed:                             ; @MakeFixed
	.cfi_startproc
; %bb.0:
	mov	x8, x0
	mov	x0, #0                          ; =0x0
	add	w8, w1, w8, lsl #3
	sub	w8, w8, #2
	cmp	w8, #45
	b.hi	LBB0_3
; %bb.1:
	mov	x9, #15903                      ; =0x3e1f
	movk	x9, #14396, lsl #16
	movk	x9, #8240, lsl #32
	lsr	x9, x9, x8
	tbz	w9, #0, LBB0_3
; %bb.2:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x2
Lloh0:
	adrp	x9, l_switch.table.MakeFixed@PAGE
Lloh1:
	add	x9, x9, l_switch.table.MakeFixed@PAGEOFF
	ldr	x20, [x9, w8, uxtw #3]
	mov	w0, #48                         ; =0x30
	bl	__Znwm
	mov	w8, #63                         ; =0x3f
	movk	w8, #8, lsl #16
	str	w8, [x0, #8]
	str	x20, [x0]
	ldp	q0, q1, [x19]
	stp	q0, q1, [x0, #16]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
LBB0_3:
	ret
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm2EED1Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm2EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm2EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm2EED1Ev:     ; @_ZN14FlameToadFixedILm0ELm2EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm2EED0Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm2EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm2EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm2EED0Ev:     ; @_ZN14FlameToadFixedILm0ELm2EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm2EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm2EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm2EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm2EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm2EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm2EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm2EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm2EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm2EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm2EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm2EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm2EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm2EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm0ELm2EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm2EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm0ELm2EE4ZeroEv:  ; @_ZN14FlameToadFixedILm0ELm2EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm2EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI6_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI6_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI6_2:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI6_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm2EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm2EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm2EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm2EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB6_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB6_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB6_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB6_18
LBB6_4:
	cbz	x1, LBB6_9
; %bb.5:
	cbz	x2, LBB6_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB6_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB6_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB6_18
LBB6_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB6_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB6_18
LBB6_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh2:
	adrp	x13, lCPI6_0@PAGE
Lloh3:
	ldr	q0, [x13, lCPI6_0@PAGEOFF]
Lloh4:
	adrp	x13, lCPI6_1@PAGE
Lloh5:
	ldr	q1, [x13, lCPI6_1@PAGEOFF]
Lloh6:
	adrp	x13, lCPI6_2@PAGE
Lloh7:
	ldr	q2, [x13, lCPI6_2@PAGEOFF]
Lloh8:
	adrp	x13, lCPI6_3@PAGE
Lloh9:
	ldr	q3, [x13, lCPI6_3@PAGEOFF]
	movi.16b	v4, #5
	movi.16b	v5, #2
	movi.16b	v6, #250
	movi.16b	v7, #4
	b	LBB6_13
LBB6_12:                                ;   in Loop: Header=BB6_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB6_16
LBB6_13:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB6_12
; %bb.14:                               ;   in Loop: Header=BB6_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB6_15:                                ;   Parent Loop BB6_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	eor.16b	v20, v21, v20
	and.16b	v20, v20, v6
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB6_15
	b	LBB6_12
LBB6_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB6_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB6_18:
	str	w8, [x4]
LBB6_19:
	ret
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdrp	Lloh6, Lloh8
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdrp	Lloh4, Lloh6
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpAdrp	Lloh2, Lloh4
	.loh AdrpLdr	Lloh2, Lloh3
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm2EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI7_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI7_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI7_2:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI7_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm2EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm2EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm2EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm2EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB7_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB7_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB7_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB7_18
LBB7_4:
	cbz	x1, LBB7_9
; %bb.5:
	cbz	x2, LBB7_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB7_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB7_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB7_18
LBB7_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB7_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB7_18
LBB7_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh10:
	adrp	x13, lCPI7_0@PAGE
Lloh11:
	ldr	q0, [x13, lCPI7_0@PAGEOFF]
Lloh12:
	adrp	x13, lCPI7_1@PAGE
Lloh13:
	ldr	q1, [x13, lCPI7_1@PAGEOFF]
Lloh14:
	adrp	x13, lCPI7_2@PAGE
Lloh15:
	ldr	q2, [x13, lCPI7_2@PAGEOFF]
Lloh16:
	adrp	x13, lCPI7_3@PAGE
Lloh17:
	ldr	q3, [x13, lCPI7_3@PAGEOFF]
	movi.16b	v4, #5
	movi.16b	v5, #2
	movi.16b	v6, #250
	b	LBB7_13
LBB7_12:                                ;   in Loop: Header=BB7_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB7_16
LBB7_13:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB7_12
; %bb.14:                               ;   in Loop: Header=BB7_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB7_15:                                ;   Parent Loop BB7_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	eor.16b	v7, v20, v7
	and.16b	v7, v7, v6
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB7_15
	b	LBB7_12
LBB7_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB7_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB7_18:
	str	w8, [x4]
LBB7_19:
	ret
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpAdrp	Lloh14, Lloh16
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpAdrp	Lloh12, Lloh14
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpAdrp	Lloh10, Lloh12
	.loh AdrpLdr	Lloh10, Lloh11
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm3EED1Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm3EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm3EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm3EED1Ev:     ; @_ZN14FlameToadFixedILm0ELm3EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm3EED0Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm3EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm3EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm3EED0Ev:     ; @_ZN14FlameToadFixedILm0ELm3EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm3EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm0ELm3EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm3EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm0ELm3EE4ZeroEv:  ; @_ZN14FlameToadFixedILm0ELm3EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI13_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI13_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI13_2:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI13_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB13_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB13_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB13_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB13_18
LBB13_4:
	cbz	x1, LBB13_9
; %bb.5:
	cbz	x2, LBB13_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB13_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB13_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB13_18
LBB13_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB13_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB13_18
LBB13_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh18:
	adrp	x13, lCPI13_0@PAGE
Lloh19:
	ldr	q0, [x13, lCPI13_0@PAGEOFF]
Lloh20:
	adrp	x13, lCPI13_1@PAGE
Lloh21:
	ldr	q1, [x13, lCPI13_1@PAGEOFF]
Lloh22:
	adrp	x13, lCPI13_2@PAGE
Lloh23:
	ldr	q2, [x13, lCPI13_2@PAGEOFF]
Lloh24:
	adrp	x13, lCPI13_3@PAGE
Lloh25:
	ldr	q3, [x13, lCPI13_3@PAGEOFF]
	movi.16b	v4, #9
	movi.16b	v5, #2
	movi.16b	v6, #246
	movi.16b	v7, #8
	b	LBB13_13
LBB13_12:                               ;   in Loop: Header=BB13_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB13_16
LBB13_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB13_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB13_12
; %bb.14:                               ;   in Loop: Header=BB13_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB13_15:                               ;   Parent Loop BB13_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	eor.16b	v20, v21, v20
	and.16b	v20, v20, v6
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB13_15
	b	LBB13_12
LBB13_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB13_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB13_18:
	str	w8, [x4]
LBB13_19:
	ret
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpAdrp	Lloh22, Lloh24
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpAdrp	Lloh20, Lloh22
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdrp	Lloh18, Lloh20
	.loh AdrpLdr	Lloh18, Lloh19
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI14_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI14_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI14_2:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI14_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB14_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB14_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB14_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB14_18
LBB14_4:
	cbz	x1, LBB14_9
; %bb.5:
	cbz	x2, LBB14_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB14_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB14_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB14_18
LBB14_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB14_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB14_18
LBB14_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh26:
	adrp	x13, lCPI14_0@PAGE
Lloh27:
	ldr	q0, [x13, lCPI14_0@PAGEOFF]
Lloh28:
	adrp	x13, lCPI14_1@PAGE
Lloh29:
	ldr	q1, [x13, lCPI14_1@PAGEOFF]
Lloh30:
	adrp	x13, lCPI14_2@PAGE
Lloh31:
	ldr	q2, [x13, lCPI14_2@PAGEOFF]
Lloh32:
	adrp	x13, lCPI14_3@PAGE
Lloh33:
	ldr	q3, [x13, lCPI14_3@PAGEOFF]
	movi.16b	v4, #9
	movi.16b	v5, #2
	movi.16b	v6, #246
	b	LBB14_13
LBB14_12:                               ;   in Loop: Header=BB14_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB14_16
LBB14_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB14_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB14_12
; %bb.14:                               ;   in Loop: Header=BB14_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB14_15:                               ;   Parent Loop BB14_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	eor.16b	v7, v20, v7
	and.16b	v7, v7, v6
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB14_15
	b	LBB14_12
LBB14_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB14_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB14_18:
	str	w8, [x4]
LBB14_19:
	ret
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpAdrp	Lloh30, Lloh32
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpAdrp	Lloh28, Lloh30
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpAdrp	Lloh26, Lloh28
	.loh AdrpLdr	Lloh26, Lloh27
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm4EED1Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm4EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm4EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm4EED1Ev:     ; @_ZN14FlameToadFixedILm0ELm4EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm4EED0Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm4EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm4EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm4EED0Ev:     ; @_ZN14FlameToadFixedILm0ELm4EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm4EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm0ELm4EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm4EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm0ELm4EE4ZeroEv:  ; @_ZN14FlameToadFixedILm0ELm4EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI20_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI20_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI20_2:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI20_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB20_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB20_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB20_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB20_18
LBB20_4:
	cbz	x1, LBB20_9
; %bb.5:
	cbz	x2, LBB20_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB20_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB20_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB20_18
LBB20_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB20_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB20_18
LBB20_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh34:
	adrp	x13, lCPI20_0@PAGE
Lloh35:
	ldr	q0, [x13, lCPI20_0@PAGEOFF]
Lloh36:
	adrp	x13, lCPI20_1@PAGE
Lloh37:
	ldr	q1, [x13, lCPI20_1@PAGEOFF]
Lloh38:
	adrp	x13, lCPI20_2@PAGE
Lloh39:
	ldr	q2, [x13, lCPI20_2@PAGEOFF]
Lloh40:
	adrp	x13, lCPI20_3@PAGE
Lloh41:
	ldr	q3, [x13, lCPI20_3@PAGEOFF]
	movi.16b	v4, #17
	movi.16b	v5, #2
	movi.16b	v6, #238
	movi.16b	v7, #16
	b	LBB20_13
LBB20_12:                               ;   in Loop: Header=BB20_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB20_16
LBB20_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB20_12
; %bb.14:                               ;   in Loop: Header=BB20_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB20_15:                               ;   Parent Loop BB20_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	eor.16b	v20, v21, v20
	and.16b	v20, v20, v6
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB20_15
	b	LBB20_12
LBB20_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB20_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB20_18:
	str	w8, [x4]
LBB20_19:
	ret
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpAdrp	Lloh38, Lloh40
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpAdrp	Lloh36, Lloh38
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpAdrp	Lloh34, Lloh36
	.loh AdrpLdr	Lloh34, Lloh35
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI21_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI21_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI21_2:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI21_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB21_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB21_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB21_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB21_18
LBB21_4:
	cbz	x1, LBB21_9
; %bb.5:
	cbz	x2, LBB21_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB21_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB21_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB21_18
LBB21_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB21_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB21_18
LBB21_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh42:
	adrp	x13, lCPI21_0@PAGE
Lloh43:
	ldr	q0, [x13, lCPI21_0@PAGEOFF]
Lloh44:
	adrp	x13, lCPI21_1@PAGE
Lloh45:
	ldr	q1, [x13, lCPI21_1@PAGEOFF]
Lloh46:
	adrp	x13, lCPI21_2@PAGE
Lloh47:
	ldr	q2, [x13, lCPI21_2@PAGEOFF]
Lloh48:
	adrp	x13, lCPI21_3@PAGE
Lloh49:
	ldr	q3, [x13, lCPI21_3@PAGEOFF]
	movi.16b	v4, #17
	movi.16b	v5, #2
	movi.16b	v6, #238
	b	LBB21_13
LBB21_12:                               ;   in Loop: Header=BB21_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB21_16
LBB21_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB21_12
; %bb.14:                               ;   in Loop: Header=BB21_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB21_15:                               ;   Parent Loop BB21_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	eor.16b	v7, v20, v7
	and.16b	v7, v7, v6
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB21_15
	b	LBB21_12
LBB21_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB21_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB21_18:
	str	w8, [x4]
LBB21_19:
	ret
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpAdrp	Lloh46, Lloh48
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpAdrp	Lloh44, Lloh46
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpAdrp	Lloh42, Lloh44
	.loh AdrpLdr	Lloh42, Lloh43
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm5EED1Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm5EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm5EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm5EED1Ev:     ; @_ZN14FlameToadFixedILm0ELm5EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm5EED0Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm5EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm5EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm5EED0Ev:     ; @_ZN14FlameToadFixedILm0ELm5EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm5EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm0ELm5EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm5EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm0ELm5EE4ZeroEv:  ; @_ZN14FlameToadFixedILm0ELm5EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI27_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI27_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI27_2:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI27_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB27_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB27_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB27_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB27_18
LBB27_4:
	cbz	x1, LBB27_9
; %bb.5:
	cbz	x2, LBB27_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB27_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB27_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB27_18
LBB27_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB27_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB27_18
LBB27_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh50:
	adrp	x13, lCPI27_0@PAGE
Lloh51:
	ldr	q0, [x13, lCPI27_0@PAGEOFF]
Lloh52:
	adrp	x13, lCPI27_1@PAGE
Lloh53:
	ldr	q1, [x13, lCPI27_1@PAGEOFF]
Lloh54:
	adrp	x13, lCPI27_2@PAGE
Lloh55:
	ldr	q2, [x13, lCPI27_2@PAGEOFF]
Lloh56:
	adrp	x13, lCPI27_3@PAGE
Lloh57:
	ldr	q3, [x13, lCPI27_3@PAGEOFF]
	movi.16b	v4, #33
	movi.16b	v5, #2
	movi.16b	v6, #222
	movi.16b	v7, #32
	b	LBB27_13
LBB27_12:                               ;   in Loop: Header=BB27_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB27_16
LBB27_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB27_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB27_12
; %bb.14:                               ;   in Loop: Header=BB27_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB27_15:                               ;   Parent Loop BB27_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	eor.16b	v20, v21, v20
	and.16b	v20, v20, v6
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB27_15
	b	LBB27_12
LBB27_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB27_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB27_18:
	str	w8, [x4]
LBB27_19:
	ret
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpAdrp	Lloh54, Lloh56
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpAdrp	Lloh52, Lloh54
	.loh AdrpLdr	Lloh52, Lloh53
	.loh AdrpAdrp	Lloh50, Lloh52
	.loh AdrpLdr	Lloh50, Lloh51
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI28_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI28_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI28_2:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI28_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB28_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB28_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB28_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB28_18
LBB28_4:
	cbz	x1, LBB28_9
; %bb.5:
	cbz	x2, LBB28_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB28_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB28_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB28_18
LBB28_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB28_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB28_18
LBB28_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh58:
	adrp	x13, lCPI28_0@PAGE
Lloh59:
	ldr	q0, [x13, lCPI28_0@PAGEOFF]
Lloh60:
	adrp	x13, lCPI28_1@PAGE
Lloh61:
	ldr	q1, [x13, lCPI28_1@PAGEOFF]
Lloh62:
	adrp	x13, lCPI28_2@PAGE
Lloh63:
	ldr	q2, [x13, lCPI28_2@PAGEOFF]
Lloh64:
	adrp	x13, lCPI28_3@PAGE
Lloh65:
	ldr	q3, [x13, lCPI28_3@PAGEOFF]
	movi.16b	v4, #33
	movi.16b	v5, #2
	movi.16b	v6, #222
	b	LBB28_13
LBB28_12:                               ;   in Loop: Header=BB28_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB28_16
LBB28_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB28_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB28_12
; %bb.14:                               ;   in Loop: Header=BB28_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB28_15:                               ;   Parent Loop BB28_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	eor.16b	v7, v20, v7
	and.16b	v7, v7, v6
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB28_15
	b	LBB28_12
LBB28_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB28_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB28_18:
	str	w8, [x4]
LBB28_19:
	ret
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpAdrp	Lloh62, Lloh64
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpAdrp	Lloh60, Lloh62
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpAdrp	Lloh58, Lloh60
	.loh AdrpLdr	Lloh58, Lloh59
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm6EED1Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm6EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm6EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm6EED1Ev:     ; @_ZN14FlameToadFixedILm0ELm6EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm6EED0Ev ; -- Begin function _ZN14FlameToadFixedILm0ELm6EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm6EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm0ELm6EED0Ev:     ; @_ZN14FlameToadFixedILm0ELm6EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm0ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm0ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm0ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm0ELm6EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm0ELm6EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm0ELm6EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm0ELm6EE4ZeroEv:  ; @_ZN14FlameToadFixedILm0ELm6EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI34_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI34_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI34_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI34_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB34_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB34_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB34_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB34_18
LBB34_4:
	cbz	x1, LBB34_9
; %bb.5:
	cbz	x2, LBB34_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB34_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB34_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB34_18
LBB34_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB34_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB34_18
LBB34_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh66:
	adrp	x13, lCPI34_0@PAGE
Lloh67:
	ldr	q0, [x13, lCPI34_0@PAGEOFF]
Lloh68:
	adrp	x13, lCPI34_1@PAGE
Lloh69:
	ldr	q1, [x13, lCPI34_1@PAGEOFF]
Lloh70:
	adrp	x13, lCPI34_2@PAGE
Lloh71:
	ldr	q2, [x13, lCPI34_2@PAGEOFF]
Lloh72:
	adrp	x13, lCPI34_3@PAGE
Lloh73:
	ldr	q3, [x13, lCPI34_3@PAGEOFF]
	movi.16b	v4, #65
	movi.16b	v5, #2
	movi.16b	v6, #190
	movi.16b	v7, #64
	b	LBB34_13
LBB34_12:                               ;   in Loop: Header=BB34_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB34_16
LBB34_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB34_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB34_12
; %bb.14:                               ;   in Loop: Header=BB34_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB34_15:                               ;   Parent Loop BB34_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	eor.16b	v20, v21, v20
	and.16b	v20, v20, v6
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	eor.16b	v24, v25, v24
	and.16b	v24, v24, v6
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB34_15
	b	LBB34_12
LBB34_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB34_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB34_18:
	str	w8, [x4]
LBB34_19:
	ret
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpAdrp	Lloh70, Lloh72
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdrp	Lloh68, Lloh70
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpAdrp	Lloh66, Lloh68
	.loh AdrpLdr	Lloh66, Lloh67
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm0ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI35_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI35_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI35_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI35_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm0ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm0ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm0ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm0ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB35_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB35_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB35_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB35_18
LBB35_4:
	cbz	x1, LBB35_9
; %bb.5:
	cbz	x2, LBB35_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB35_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB35_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB35_18
LBB35_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB35_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB35_18
LBB35_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh74:
	adrp	x13, lCPI35_0@PAGE
Lloh75:
	ldr	q0, [x13, lCPI35_0@PAGEOFF]
Lloh76:
	adrp	x13, lCPI35_1@PAGE
Lloh77:
	ldr	q1, [x13, lCPI35_1@PAGEOFF]
Lloh78:
	adrp	x13, lCPI35_2@PAGE
Lloh79:
	ldr	q2, [x13, lCPI35_2@PAGEOFF]
Lloh80:
	adrp	x13, lCPI35_3@PAGE
Lloh81:
	ldr	q3, [x13, lCPI35_3@PAGEOFF]
	movi.16b	v4, #65
	movi.16b	v5, #2
	movi.16b	v6, #190
	b	LBB35_13
LBB35_12:                               ;   in Loop: Header=BB35_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB35_16
LBB35_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB35_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB35_12
; %bb.14:                               ;   in Loop: Header=BB35_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB35_15:                               ;   Parent Loop BB35_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	eor.16b	v7, v20, v7
	and.16b	v7, v7, v6
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v6
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB35_15
	b	LBB35_12
LBB35_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB35_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB35_18:
	str	w8, [x4]
LBB35_19:
	ret
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpAdrp	Lloh78, Lloh80
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpAdrp	Lloh76, Lloh78
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpAdrp	Lloh74, Lloh76
	.loh AdrpLdr	Lloh74, Lloh75
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm3EED1Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm3EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm3EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm3EED1Ev:     ; @_ZN14FlameToadFixedILm1ELm3EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm3EED0Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm3EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm3EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm3EED0Ev:     ; @_ZN14FlameToadFixedILm1ELm3EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm3EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm1ELm3EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm3EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm1ELm3EE4ZeroEv:  ; @_ZN14FlameToadFixedILm1ELm3EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI41_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI41_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI41_2:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI41_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm3EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB41_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB41_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB41_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB41_18
LBB41_4:
	cbz	x1, LBB41_9
; %bb.5:
	cbz	x2, LBB41_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB41_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB41_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB41_18
LBB41_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB41_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB41_18
LBB41_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh82:
	adrp	x13, lCPI41_0@PAGE
Lloh83:
	ldr	q0, [x13, lCPI41_0@PAGEOFF]
Lloh84:
	adrp	x13, lCPI41_1@PAGE
Lloh85:
	ldr	q1, [x13, lCPI41_1@PAGEOFF]
Lloh86:
	adrp	x13, lCPI41_2@PAGE
Lloh87:
	ldr	q2, [x13, lCPI41_2@PAGEOFF]
Lloh88:
	adrp	x13, lCPI41_3@PAGE
Lloh89:
	ldr	q3, [x13, lCPI41_3@PAGEOFF]
	movi.16b	v4, #10
	movi.16b	v5, #1
	movi.16b	v6, #245
	b	LBB41_13
LBB41_12:                               ;   in Loop: Header=BB41_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB41_16
LBB41_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB41_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB41_12
; %bb.14:                               ;   in Loop: Header=BB41_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB41_15:                               ;   Parent Loop BB41_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB41_15
	b	LBB41_12
LBB41_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB41_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB41_18:
	str	w8, [x4]
LBB41_19:
	ret
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpAdrp	Lloh86, Lloh88
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpAdrp	Lloh84, Lloh86
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpAdrp	Lloh82, Lloh84
	.loh AdrpLdr	Lloh82, Lloh83
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI42_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI42_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI42_2:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI42_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm3EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB42_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB42_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB42_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB42_18
LBB42_4:
	cbz	x1, LBB42_9
; %bb.5:
	cbz	x2, LBB42_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB42_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB42_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB42_18
LBB42_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB42_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB42_18
LBB42_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh90:
	adrp	x13, lCPI42_0@PAGE
Lloh91:
	ldr	q0, [x13, lCPI42_0@PAGEOFF]
Lloh92:
	adrp	x13, lCPI42_1@PAGE
Lloh93:
	ldr	q1, [x13, lCPI42_1@PAGEOFF]
Lloh94:
	adrp	x13, lCPI42_2@PAGE
Lloh95:
	ldr	q2, [x13, lCPI42_2@PAGEOFF]
Lloh96:
	adrp	x13, lCPI42_3@PAGE
Lloh97:
	ldr	q3, [x13, lCPI42_3@PAGEOFF]
	movi.16b	v4, #10
	movi.16b	v5, #1
	movi.16b	v6, #245
	b	LBB42_13
LBB42_12:                               ;   in Loop: Header=BB42_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB42_16
LBB42_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB42_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB42_12
; %bb.14:                               ;   in Loop: Header=BB42_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB42_15:                               ;   Parent Loop BB42_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB42_15
	b	LBB42_12
LBB42_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB42_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB42_18:
	str	w8, [x4]
LBB42_19:
	ret
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpAdrp	Lloh94, Lloh96
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpAdrp	Lloh92, Lloh94
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpAdrp	Lloh90, Lloh92
	.loh AdrpLdr	Lloh90, Lloh91
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm4EED1Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm4EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm4EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm4EED1Ev:     ; @_ZN14FlameToadFixedILm1ELm4EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm4EED0Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm4EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm4EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm4EED0Ev:     ; @_ZN14FlameToadFixedILm1ELm4EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm4EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm1ELm4EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm4EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm1ELm4EE4ZeroEv:  ; @_ZN14FlameToadFixedILm1ELm4EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI48_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI48_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI48_2:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI48_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB48_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB48_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB48_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB48_18
LBB48_4:
	cbz	x1, LBB48_9
; %bb.5:
	cbz	x2, LBB48_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB48_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB48_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB48_18
LBB48_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB48_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB48_18
LBB48_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh98:
	adrp	x13, lCPI48_0@PAGE
Lloh99:
	ldr	q0, [x13, lCPI48_0@PAGEOFF]
Lloh100:
	adrp	x13, lCPI48_1@PAGE
Lloh101:
	ldr	q1, [x13, lCPI48_1@PAGEOFF]
Lloh102:
	adrp	x13, lCPI48_2@PAGE
Lloh103:
	ldr	q2, [x13, lCPI48_2@PAGEOFF]
Lloh104:
	adrp	x13, lCPI48_3@PAGE
Lloh105:
	ldr	q3, [x13, lCPI48_3@PAGEOFF]
	movi.16b	v4, #18
	movi.16b	v5, #1
	movi.16b	v6, #237
	b	LBB48_13
LBB48_12:                               ;   in Loop: Header=BB48_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB48_16
LBB48_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB48_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB48_12
; %bb.14:                               ;   in Loop: Header=BB48_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB48_15:                               ;   Parent Loop BB48_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB48_15
	b	LBB48_12
LBB48_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB48_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB48_18:
	str	w8, [x4]
LBB48_19:
	ret
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpAdrp	Lloh102, Lloh104
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpAdrp	Lloh100, Lloh102
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpAdrp	Lloh98, Lloh100
	.loh AdrpLdr	Lloh98, Lloh99
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI49_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI49_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI49_2:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI49_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB49_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB49_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB49_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB49_18
LBB49_4:
	cbz	x1, LBB49_9
; %bb.5:
	cbz	x2, LBB49_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB49_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB49_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB49_18
LBB49_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB49_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB49_18
LBB49_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh106:
	adrp	x13, lCPI49_0@PAGE
Lloh107:
	ldr	q0, [x13, lCPI49_0@PAGEOFF]
Lloh108:
	adrp	x13, lCPI49_1@PAGE
Lloh109:
	ldr	q1, [x13, lCPI49_1@PAGEOFF]
Lloh110:
	adrp	x13, lCPI49_2@PAGE
Lloh111:
	ldr	q2, [x13, lCPI49_2@PAGEOFF]
Lloh112:
	adrp	x13, lCPI49_3@PAGE
Lloh113:
	ldr	q3, [x13, lCPI49_3@PAGEOFF]
	movi.16b	v4, #18
	movi.16b	v5, #1
	movi.16b	v6, #237
	b	LBB49_13
LBB49_12:                               ;   in Loop: Header=BB49_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB49_16
LBB49_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB49_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB49_12
; %bb.14:                               ;   in Loop: Header=BB49_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB49_15:                               ;   Parent Loop BB49_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB49_15
	b	LBB49_12
LBB49_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB49_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB49_18:
	str	w8, [x4]
LBB49_19:
	ret
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpAdrp	Lloh110, Lloh112
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpAdrp	Lloh108, Lloh110
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpAdrp	Lloh106, Lloh108
	.loh AdrpLdr	Lloh106, Lloh107
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm5EED1Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm5EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm5EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm5EED1Ev:     ; @_ZN14FlameToadFixedILm1ELm5EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm5EED0Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm5EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm5EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm5EED0Ev:     ; @_ZN14FlameToadFixedILm1ELm5EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm5EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm1ELm5EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm5EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm1ELm5EE4ZeroEv:  ; @_ZN14FlameToadFixedILm1ELm5EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI55_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI55_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI55_2:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI55_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB55_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB55_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB55_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB55_18
LBB55_4:
	cbz	x1, LBB55_9
; %bb.5:
	cbz	x2, LBB55_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB55_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB55_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB55_18
LBB55_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB55_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB55_18
LBB55_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh114:
	adrp	x13, lCPI55_0@PAGE
Lloh115:
	ldr	q0, [x13, lCPI55_0@PAGEOFF]
Lloh116:
	adrp	x13, lCPI55_1@PAGE
Lloh117:
	ldr	q1, [x13, lCPI55_1@PAGEOFF]
Lloh118:
	adrp	x13, lCPI55_2@PAGE
Lloh119:
	ldr	q2, [x13, lCPI55_2@PAGEOFF]
Lloh120:
	adrp	x13, lCPI55_3@PAGE
Lloh121:
	ldr	q3, [x13, lCPI55_3@PAGEOFF]
	movi.16b	v4, #34
	movi.16b	v5, #1
	movi.16b	v6, #221
	b	LBB55_13
LBB55_12:                               ;   in Loop: Header=BB55_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB55_16
LBB55_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB55_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB55_12
; %bb.14:                               ;   in Loop: Header=BB55_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB55_15:                               ;   Parent Loop BB55_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB55_15
	b	LBB55_12
LBB55_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB55_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB55_18:
	str	w8, [x4]
LBB55_19:
	ret
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpAdrp	Lloh118, Lloh120
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpAdrp	Lloh116, Lloh118
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpAdrp	Lloh114, Lloh116
	.loh AdrpLdr	Lloh114, Lloh115
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI56_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI56_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI56_2:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI56_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB56_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB56_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB56_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB56_18
LBB56_4:
	cbz	x1, LBB56_9
; %bb.5:
	cbz	x2, LBB56_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB56_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB56_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB56_18
LBB56_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB56_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB56_18
LBB56_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh122:
	adrp	x13, lCPI56_0@PAGE
Lloh123:
	ldr	q0, [x13, lCPI56_0@PAGEOFF]
Lloh124:
	adrp	x13, lCPI56_1@PAGE
Lloh125:
	ldr	q1, [x13, lCPI56_1@PAGEOFF]
Lloh126:
	adrp	x13, lCPI56_2@PAGE
Lloh127:
	ldr	q2, [x13, lCPI56_2@PAGEOFF]
Lloh128:
	adrp	x13, lCPI56_3@PAGE
Lloh129:
	ldr	q3, [x13, lCPI56_3@PAGEOFF]
	movi.16b	v4, #34
	movi.16b	v5, #1
	movi.16b	v6, #221
	b	LBB56_13
LBB56_12:                               ;   in Loop: Header=BB56_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB56_16
LBB56_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB56_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB56_12
; %bb.14:                               ;   in Loop: Header=BB56_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB56_15:                               ;   Parent Loop BB56_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB56_15
	b	LBB56_12
LBB56_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB56_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB56_18:
	str	w8, [x4]
LBB56_19:
	ret
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpAdrp	Lloh126, Lloh128
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpAdrp	Lloh124, Lloh126
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpAdrp	Lloh122, Lloh124
	.loh AdrpLdr	Lloh122, Lloh123
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm6EED1Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm6EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm6EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm6EED1Ev:     ; @_ZN14FlameToadFixedILm1ELm6EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm6EED0Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm6EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm6EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm6EED0Ev:     ; @_ZN14FlameToadFixedILm1ELm6EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm6EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm1ELm6EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm6EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm1ELm6EE4ZeroEv:  ; @_ZN14FlameToadFixedILm1ELm6EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI62_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI62_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI62_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI62_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB62_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB62_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB62_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB62_18
LBB62_4:
	cbz	x1, LBB62_9
; %bb.5:
	cbz	x2, LBB62_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB62_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB62_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB62_18
LBB62_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB62_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB62_18
LBB62_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh130:
	adrp	x13, lCPI62_0@PAGE
Lloh131:
	ldr	q0, [x13, lCPI62_0@PAGEOFF]
Lloh132:
	adrp	x13, lCPI62_1@PAGE
Lloh133:
	ldr	q1, [x13, lCPI62_1@PAGEOFF]
Lloh134:
	adrp	x13, lCPI62_2@PAGE
Lloh135:
	ldr	q2, [x13, lCPI62_2@PAGEOFF]
Lloh136:
	adrp	x13, lCPI62_3@PAGE
Lloh137:
	ldr	q3, [x13, lCPI62_3@PAGEOFF]
	movi.16b	v4, #66
	movi.16b	v5, #1
	movi.16b	v6, #189
	b	LBB62_13
LBB62_12:                               ;   in Loop: Header=BB62_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB62_16
LBB62_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB62_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB62_12
; %bb.14:                               ;   in Loop: Header=BB62_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB62_15:                               ;   Parent Loop BB62_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB62_15
	b	LBB62_12
LBB62_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB62_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB62_18:
	str	w8, [x4]
LBB62_19:
	ret
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpAdrp	Lloh134, Lloh136
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpAdrp	Lloh132, Lloh134
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpAdrp	Lloh130, Lloh132
	.loh AdrpLdr	Lloh130, Lloh131
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI63_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI63_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI63_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI63_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB63_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB63_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB63_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB63_18
LBB63_4:
	cbz	x1, LBB63_9
; %bb.5:
	cbz	x2, LBB63_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB63_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB63_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB63_18
LBB63_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB63_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB63_18
LBB63_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh138:
	adrp	x13, lCPI63_0@PAGE
Lloh139:
	ldr	q0, [x13, lCPI63_0@PAGEOFF]
Lloh140:
	adrp	x13, lCPI63_1@PAGE
Lloh141:
	ldr	q1, [x13, lCPI63_1@PAGEOFF]
Lloh142:
	adrp	x13, lCPI63_2@PAGE
Lloh143:
	ldr	q2, [x13, lCPI63_2@PAGEOFF]
Lloh144:
	adrp	x13, lCPI63_3@PAGE
Lloh145:
	ldr	q3, [x13, lCPI63_3@PAGEOFF]
	movi.16b	v4, #66
	movi.16b	v5, #1
	movi.16b	v6, #189
	b	LBB63_13
LBB63_12:                               ;   in Loop: Header=BB63_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB63_16
LBB63_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB63_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB63_12
; %bb.14:                               ;   in Loop: Header=BB63_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB63_15:                               ;   Parent Loop BB63_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB63_15
	b	LBB63_12
LBB63_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB63_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB63_18:
	str	w8, [x4]
LBB63_19:
	ret
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpAdrp	Lloh142, Lloh144
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpAdrp	Lloh140, Lloh142
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpAdrp	Lloh138, Lloh140
	.loh AdrpLdr	Lloh138, Lloh139
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm7EED1Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm7EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm7EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm7EED1Ev:     ; @_ZN14FlameToadFixedILm1ELm7EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm7EED0Ev ; -- Begin function _ZN14FlameToadFixedILm1ELm7EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm7EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm1ELm7EED0Ev:     ; @_ZN14FlameToadFixedILm1ELm7EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm1ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm1ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm1ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm1ELm7EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm1ELm7EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm1ELm7EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm1ELm7EE4ZeroEv:  ; @_ZN14FlameToadFixedILm1ELm7EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI69_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI69_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI69_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI69_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB69_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB69_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB69_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB69_18
LBB69_4:
	cbz	x1, LBB69_9
; %bb.5:
	cbz	x2, LBB69_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB69_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB69_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB69_18
LBB69_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB69_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB69_18
LBB69_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh146:
	adrp	x13, lCPI69_0@PAGE
Lloh147:
	ldr	q0, [x13, lCPI69_0@PAGEOFF]
Lloh148:
	adrp	x13, lCPI69_1@PAGE
Lloh149:
	ldr	q1, [x13, lCPI69_1@PAGEOFF]
Lloh150:
	adrp	x13, lCPI69_2@PAGE
Lloh151:
	ldr	q2, [x13, lCPI69_2@PAGEOFF]
Lloh152:
	adrp	x13, lCPI69_3@PAGE
Lloh153:
	ldr	q3, [x13, lCPI69_3@PAGEOFF]
	movi.16b	v4, #130
	movi.16b	v5, #1
	movi.16b	v6, #125
	movi.16b	v7, #2
	b	LBB69_13
LBB69_12:                               ;   in Loop: Header=BB69_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB69_16
LBB69_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB69_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB69_12
; %bb.14:                               ;   in Loop: Header=BB69_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB69_15:                               ;   Parent Loop BB69_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	and.16b	v20, v20, v6
	eor.16b	v20, v20, v21
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB69_15
	b	LBB69_12
LBB69_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB69_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB69_18:
	str	w8, [x4]
LBB69_19:
	ret
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpAdrp	Lloh150, Lloh152
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpAdrp	Lloh148, Lloh150
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpAdrp	Lloh146, Lloh148
	.loh AdrpLdr	Lloh146, Lloh147
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm1ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI70_0:
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
lCPI70_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI70_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI70_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm1ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm1ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm1ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm1ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB70_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB70_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB70_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB70_18
LBB70_4:
	cbz	x1, LBB70_9
; %bb.5:
	cbz	x2, LBB70_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB70_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB70_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB70_18
LBB70_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB70_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB70_18
LBB70_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh154:
	adrp	x13, lCPI70_0@PAGE
Lloh155:
	ldr	q0, [x13, lCPI70_0@PAGEOFF]
Lloh156:
	adrp	x13, lCPI70_1@PAGE
Lloh157:
	ldr	q1, [x13, lCPI70_1@PAGEOFF]
Lloh158:
	adrp	x13, lCPI70_2@PAGE
Lloh159:
	ldr	q2, [x13, lCPI70_2@PAGEOFF]
Lloh160:
	adrp	x13, lCPI70_3@PAGE
Lloh161:
	ldr	q3, [x13, lCPI70_3@PAGEOFF]
	movi.16b	v4, #130
	movi.16b	v5, #1
	movi.16b	v6, #125
	b	LBB70_13
LBB70_12:                               ;   in Loop: Header=BB70_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB70_16
LBB70_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB70_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB70_12
; %bb.14:                               ;   in Loop: Header=BB70_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB70_15:                               ;   Parent Loop BB70_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB70_15
	b	LBB70_12
LBB70_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB70_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB70_18:
	str	w8, [x4]
LBB70_19:
	ret
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpAdrp	Lloh158, Lloh160
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpAdrp	Lloh156, Lloh158
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpAdrp	Lloh154, Lloh156
	.loh AdrpLdr	Lloh154, Lloh155
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm4EED1Ev ; -- Begin function _ZN14FlameToadFixedILm2ELm4EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm4EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm2ELm4EED1Ev:     ; @_ZN14FlameToadFixedILm2ELm4EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm4EED0Ev ; -- Begin function _ZN14FlameToadFixedILm2ELm4EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm4EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm2ELm4EED0Ev:     ; @_ZN14FlameToadFixedILm2ELm4EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm2ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm2ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm2ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm2ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm2ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm2ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm4EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm2ELm4EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm4EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm2ELm4EE4ZeroEv:  ; @_ZN14FlameToadFixedILm2ELm4EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm2ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI76_0:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI76_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI76_2:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI76_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm2ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm4EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB76_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB76_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB76_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB76_18
LBB76_4:
	cbz	x1, LBB76_9
; %bb.5:
	cbz	x2, LBB76_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB76_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB76_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB76_18
LBB76_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB76_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB76_18
LBB76_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh162:
	adrp	x13, lCPI76_0@PAGE
Lloh163:
	ldr	q0, [x13, lCPI76_0@PAGEOFF]
Lloh164:
	adrp	x13, lCPI76_1@PAGE
Lloh165:
	ldr	q1, [x13, lCPI76_1@PAGEOFF]
Lloh166:
	adrp	x13, lCPI76_2@PAGE
Lloh167:
	ldr	q2, [x13, lCPI76_2@PAGEOFF]
Lloh168:
	adrp	x13, lCPI76_3@PAGE
Lloh169:
	ldr	q3, [x13, lCPI76_3@PAGEOFF]
	movi.16b	v4, #20
	movi.16b	v5, #1
	movi.16b	v6, #235
	b	LBB76_13
LBB76_12:                               ;   in Loop: Header=BB76_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB76_16
LBB76_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB76_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB76_12
; %bb.14:                               ;   in Loop: Header=BB76_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB76_15:                               ;   Parent Loop BB76_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB76_15
	b	LBB76_12
LBB76_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB76_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB76_18:
	str	w8, [x4]
LBB76_19:
	ret
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpAdrp	Lloh166, Lloh168
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpAdrp	Lloh164, Lloh166
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpAdrp	Lloh162, Lloh164
	.loh AdrpLdr	Lloh162, Lloh163
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm2ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI77_0:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI77_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI77_2:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI77_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm2ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm4EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB77_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB77_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB77_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB77_18
LBB77_4:
	cbz	x1, LBB77_9
; %bb.5:
	cbz	x2, LBB77_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB77_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB77_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB77_18
LBB77_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB77_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB77_18
LBB77_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh170:
	adrp	x13, lCPI77_0@PAGE
Lloh171:
	ldr	q0, [x13, lCPI77_0@PAGEOFF]
Lloh172:
	adrp	x13, lCPI77_1@PAGE
Lloh173:
	ldr	q1, [x13, lCPI77_1@PAGEOFF]
Lloh174:
	adrp	x13, lCPI77_2@PAGE
Lloh175:
	ldr	q2, [x13, lCPI77_2@PAGEOFF]
Lloh176:
	adrp	x13, lCPI77_3@PAGE
Lloh177:
	ldr	q3, [x13, lCPI77_3@PAGEOFF]
	movi.16b	v4, #20
	movi.16b	v5, #1
	movi.16b	v6, #235
	b	LBB77_13
LBB77_12:                               ;   in Loop: Header=BB77_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB77_16
LBB77_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB77_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB77_12
; %bb.14:                               ;   in Loop: Header=BB77_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB77_15:                               ;   Parent Loop BB77_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB77_15
	b	LBB77_12
LBB77_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB77_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB77_18:
	str	w8, [x4]
LBB77_19:
	ret
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpAdrp	Lloh174, Lloh176
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpAdrp	Lloh172, Lloh174
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpAdrp	Lloh170, Lloh172
	.loh AdrpLdr	Lloh170, Lloh171
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm5EED1Ev ; -- Begin function _ZN14FlameToadFixedILm2ELm5EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm5EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm2ELm5EED1Ev:     ; @_ZN14FlameToadFixedILm2ELm5EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm5EED0Ev ; -- Begin function _ZN14FlameToadFixedILm2ELm5EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm5EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm2ELm5EED0Ev:     ; @_ZN14FlameToadFixedILm2ELm5EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm2ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm2ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm2ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm2ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm2ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm2ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm5EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm2ELm5EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm5EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm2ELm5EE4ZeroEv:  ; @_ZN14FlameToadFixedILm2ELm5EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm2ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI83_0:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI83_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI83_2:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI83_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm2ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB83_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB83_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB83_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB83_18
LBB83_4:
	cbz	x1, LBB83_9
; %bb.5:
	cbz	x2, LBB83_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB83_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB83_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB83_18
LBB83_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB83_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB83_18
LBB83_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh178:
	adrp	x13, lCPI83_0@PAGE
Lloh179:
	ldr	q0, [x13, lCPI83_0@PAGEOFF]
Lloh180:
	adrp	x13, lCPI83_1@PAGE
Lloh181:
	ldr	q1, [x13, lCPI83_1@PAGEOFF]
Lloh182:
	adrp	x13, lCPI83_2@PAGE
Lloh183:
	ldr	q2, [x13, lCPI83_2@PAGEOFF]
Lloh184:
	adrp	x13, lCPI83_3@PAGE
Lloh185:
	ldr	q3, [x13, lCPI83_3@PAGEOFF]
	movi.16b	v4, #36
	movi.16b	v5, #1
	movi.16b	v6, #219
	b	LBB83_13
LBB83_12:                               ;   in Loop: Header=BB83_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB83_16
LBB83_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB83_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB83_12
; %bb.14:                               ;   in Loop: Header=BB83_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB83_15:                               ;   Parent Loop BB83_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB83_15
	b	LBB83_12
LBB83_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB83_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB83_18:
	str	w8, [x4]
LBB83_19:
	ret
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpAdrp	Lloh182, Lloh184
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdrp	Lloh180, Lloh182
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpAdrp	Lloh178, Lloh180
	.loh AdrpLdr	Lloh178, Lloh179
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm2ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI84_0:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI84_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI84_2:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI84_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm2ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB84_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB84_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB84_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB84_18
LBB84_4:
	cbz	x1, LBB84_9
; %bb.5:
	cbz	x2, LBB84_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB84_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB84_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB84_18
LBB84_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB84_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB84_18
LBB84_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh186:
	adrp	x13, lCPI84_0@PAGE
Lloh187:
	ldr	q0, [x13, lCPI84_0@PAGEOFF]
Lloh188:
	adrp	x13, lCPI84_1@PAGE
Lloh189:
	ldr	q1, [x13, lCPI84_1@PAGEOFF]
Lloh190:
	adrp	x13, lCPI84_2@PAGE
Lloh191:
	ldr	q2, [x13, lCPI84_2@PAGEOFF]
Lloh192:
	adrp	x13, lCPI84_3@PAGE
Lloh193:
	ldr	q3, [x13, lCPI84_3@PAGEOFF]
	movi.16b	v4, #36
	movi.16b	v5, #1
	movi.16b	v6, #219
	b	LBB84_13
LBB84_12:                               ;   in Loop: Header=BB84_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB84_16
LBB84_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB84_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB84_12
; %bb.14:                               ;   in Loop: Header=BB84_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB84_15:                               ;   Parent Loop BB84_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB84_15
	b	LBB84_12
LBB84_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB84_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB84_18:
	str	w8, [x4]
LBB84_19:
	ret
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpAdrp	Lloh190, Lloh192
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpAdrp	Lloh188, Lloh190
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpAdrp	Lloh186, Lloh188
	.loh AdrpLdr	Lloh186, Lloh187
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm6EED1Ev ; -- Begin function _ZN14FlameToadFixedILm2ELm6EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm6EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm2ELm6EED1Ev:     ; @_ZN14FlameToadFixedILm2ELm6EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm6EED0Ev ; -- Begin function _ZN14FlameToadFixedILm2ELm6EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm6EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm2ELm6EED0Ev:     ; @_ZN14FlameToadFixedILm2ELm6EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm2ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm2ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm2ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm2ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm2ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm2ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm6EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm2ELm6EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm6EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm2ELm6EE4ZeroEv:  ; @_ZN14FlameToadFixedILm2ELm6EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm2ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI90_0:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI90_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI90_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI90_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm2ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB90_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB90_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB90_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB90_18
LBB90_4:
	cbz	x1, LBB90_9
; %bb.5:
	cbz	x2, LBB90_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB90_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB90_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB90_18
LBB90_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB90_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB90_18
LBB90_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh194:
	adrp	x13, lCPI90_0@PAGE
Lloh195:
	ldr	q0, [x13, lCPI90_0@PAGEOFF]
Lloh196:
	adrp	x13, lCPI90_1@PAGE
Lloh197:
	ldr	q1, [x13, lCPI90_1@PAGEOFF]
Lloh198:
	adrp	x13, lCPI90_2@PAGE
Lloh199:
	ldr	q2, [x13, lCPI90_2@PAGEOFF]
Lloh200:
	adrp	x13, lCPI90_3@PAGE
Lloh201:
	ldr	q3, [x13, lCPI90_3@PAGEOFF]
	movi.16b	v4, #68
	movi.16b	v5, #1
	movi.16b	v6, #187
	b	LBB90_13
LBB90_12:                               ;   in Loop: Header=BB90_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB90_16
LBB90_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB90_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB90_12
; %bb.14:                               ;   in Loop: Header=BB90_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB90_15:                               ;   Parent Loop BB90_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB90_15
	b	LBB90_12
LBB90_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB90_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB90_18:
	str	w8, [x4]
LBB90_19:
	ret
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpAdrp	Lloh198, Lloh200
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpAdrp	Lloh196, Lloh198
	.loh AdrpLdr	Lloh196, Lloh197
	.loh AdrpAdrp	Lloh194, Lloh196
	.loh AdrpLdr	Lloh194, Lloh195
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm2ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI91_0:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI91_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI91_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI91_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm2ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB91_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB91_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB91_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB91_18
LBB91_4:
	cbz	x1, LBB91_9
; %bb.5:
	cbz	x2, LBB91_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB91_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB91_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB91_18
LBB91_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB91_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB91_18
LBB91_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh202:
	adrp	x13, lCPI91_0@PAGE
Lloh203:
	ldr	q0, [x13, lCPI91_0@PAGEOFF]
Lloh204:
	adrp	x13, lCPI91_1@PAGE
Lloh205:
	ldr	q1, [x13, lCPI91_1@PAGEOFF]
Lloh206:
	adrp	x13, lCPI91_2@PAGE
Lloh207:
	ldr	q2, [x13, lCPI91_2@PAGEOFF]
Lloh208:
	adrp	x13, lCPI91_3@PAGE
Lloh209:
	ldr	q3, [x13, lCPI91_3@PAGEOFF]
	movi.16b	v4, #68
	movi.16b	v5, #1
	movi.16b	v6, #187
	b	LBB91_13
LBB91_12:                               ;   in Loop: Header=BB91_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB91_16
LBB91_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB91_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB91_12
; %bb.14:                               ;   in Loop: Header=BB91_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB91_15:                               ;   Parent Loop BB91_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB91_15
	b	LBB91_12
LBB91_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB91_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB91_18:
	str	w8, [x4]
LBB91_19:
	ret
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpAdrp	Lloh206, Lloh208
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpAdrp	Lloh204, Lloh206
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpAdrp	Lloh202, Lloh204
	.loh AdrpLdr	Lloh202, Lloh203
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm7EED1Ev ; -- Begin function _ZN14FlameToadFixedILm2ELm7EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm7EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm2ELm7EED1Ev:     ; @_ZN14FlameToadFixedILm2ELm7EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm7EED0Ev ; -- Begin function _ZN14FlameToadFixedILm2ELm7EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm7EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm2ELm7EED0Ev:     ; @_ZN14FlameToadFixedILm2ELm7EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm2ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm2ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm2ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm2ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm2ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm2ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm2ELm7EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm2ELm7EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm2ELm7EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm2ELm7EE4ZeroEv:  ; @_ZN14FlameToadFixedILm2ELm7EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm2ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI97_0:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI97_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI97_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI97_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm2ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB97_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB97_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB97_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB97_18
LBB97_4:
	cbz	x1, LBB97_9
; %bb.5:
	cbz	x2, LBB97_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB97_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB97_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB97_18
LBB97_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB97_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB97_18
LBB97_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh210:
	adrp	x13, lCPI97_0@PAGE
Lloh211:
	ldr	q0, [x13, lCPI97_0@PAGEOFF]
Lloh212:
	adrp	x13, lCPI97_1@PAGE
Lloh213:
	ldr	q1, [x13, lCPI97_1@PAGEOFF]
Lloh214:
	adrp	x13, lCPI97_2@PAGE
Lloh215:
	ldr	q2, [x13, lCPI97_2@PAGEOFF]
Lloh216:
	adrp	x13, lCPI97_3@PAGE
Lloh217:
	ldr	q3, [x13, lCPI97_3@PAGEOFF]
	movi.16b	v4, #132
	movi.16b	v5, #1
	movi.16b	v6, #123
	movi.16b	v7, #4
	b	LBB97_13
LBB97_12:                               ;   in Loop: Header=BB97_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB97_16
LBB97_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB97_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB97_12
; %bb.14:                               ;   in Loop: Header=BB97_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB97_15:                               ;   Parent Loop BB97_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	and.16b	v20, v20, v6
	eor.16b	v20, v20, v21
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB97_15
	b	LBB97_12
LBB97_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB97_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB97_18:
	str	w8, [x4]
LBB97_19:
	ret
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpAdrp	Lloh214, Lloh216
	.loh AdrpLdr	Lloh214, Lloh215
	.loh AdrpAdrp	Lloh212, Lloh214
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpAdrp	Lloh210, Lloh212
	.loh AdrpLdr	Lloh210, Lloh211
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm2ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI98_0:
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
lCPI98_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI98_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI98_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm2ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm2ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm2ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm2ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB98_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB98_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB98_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB98_18
LBB98_4:
	cbz	x1, LBB98_9
; %bb.5:
	cbz	x2, LBB98_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB98_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB98_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB98_18
LBB98_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB98_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB98_18
LBB98_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh218:
	adrp	x13, lCPI98_0@PAGE
Lloh219:
	ldr	q0, [x13, lCPI98_0@PAGEOFF]
Lloh220:
	adrp	x13, lCPI98_1@PAGE
Lloh221:
	ldr	q1, [x13, lCPI98_1@PAGEOFF]
Lloh222:
	adrp	x13, lCPI98_2@PAGE
Lloh223:
	ldr	q2, [x13, lCPI98_2@PAGEOFF]
Lloh224:
	adrp	x13, lCPI98_3@PAGE
Lloh225:
	ldr	q3, [x13, lCPI98_3@PAGEOFF]
	movi.16b	v4, #132
	movi.16b	v5, #1
	movi.16b	v6, #123
	b	LBB98_13
LBB98_12:                               ;   in Loop: Header=BB98_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB98_16
LBB98_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB98_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB98_12
; %bb.14:                               ;   in Loop: Header=BB98_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB98_15:                               ;   Parent Loop BB98_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB98_15
	b	LBB98_12
LBB98_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB98_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB98_18:
	str	w8, [x4]
LBB98_19:
	ret
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpAdrp	Lloh222, Lloh224
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpAdrp	Lloh220, Lloh222
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpAdrp	Lloh218, Lloh220
	.loh AdrpLdr	Lloh218, Lloh219
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm3ELm5EED1Ev ; -- Begin function _ZN14FlameToadFixedILm3ELm5EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm3ELm5EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm3ELm5EED1Ev:     ; @_ZN14FlameToadFixedILm3ELm5EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm3ELm5EED0Ev ; -- Begin function _ZN14FlameToadFixedILm3ELm5EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm3ELm5EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm3ELm5EED0Ev:     ; @_ZN14FlameToadFixedILm3ELm5EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm3ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm3ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm3ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm3ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm3ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm3ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm3ELm5EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm3ELm5EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm3ELm5EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm3ELm5EE4ZeroEv:  ; @_ZN14FlameToadFixedILm3ELm5EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm3ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI104_0:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI104_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI104_2:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI104_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm3ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm5EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB104_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB104_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB104_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB104_18
LBB104_4:
	cbz	x1, LBB104_9
; %bb.5:
	cbz	x2, LBB104_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB104_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB104_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB104_18
LBB104_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB104_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB104_18
LBB104_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh226:
	adrp	x13, lCPI104_0@PAGE
Lloh227:
	ldr	q0, [x13, lCPI104_0@PAGEOFF]
Lloh228:
	adrp	x13, lCPI104_1@PAGE
Lloh229:
	ldr	q1, [x13, lCPI104_1@PAGEOFF]
Lloh230:
	adrp	x13, lCPI104_2@PAGE
Lloh231:
	ldr	q2, [x13, lCPI104_2@PAGEOFF]
Lloh232:
	adrp	x13, lCPI104_3@PAGE
Lloh233:
	ldr	q3, [x13, lCPI104_3@PAGEOFF]
	movi.16b	v4, #40
	movi.16b	v5, #1
	movi.16b	v6, #215
	b	LBB104_13
LBB104_12:                              ;   in Loop: Header=BB104_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB104_16
LBB104_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB104_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB104_12
; %bb.14:                               ;   in Loop: Header=BB104_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB104_15:                              ;   Parent Loop BB104_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB104_15
	b	LBB104_12
LBB104_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB104_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB104_18:
	str	w8, [x4]
LBB104_19:
	ret
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpAdrp	Lloh230, Lloh232
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpAdrp	Lloh228, Lloh230
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpAdrp	Lloh226, Lloh228
	.loh AdrpLdr	Lloh226, Lloh227
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm3ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI105_0:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI105_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI105_2:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI105_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm3ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm5EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB105_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB105_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB105_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB105_18
LBB105_4:
	cbz	x1, LBB105_9
; %bb.5:
	cbz	x2, LBB105_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB105_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB105_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB105_18
LBB105_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB105_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB105_18
LBB105_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh234:
	adrp	x13, lCPI105_0@PAGE
Lloh235:
	ldr	q0, [x13, lCPI105_0@PAGEOFF]
Lloh236:
	adrp	x13, lCPI105_1@PAGE
Lloh237:
	ldr	q1, [x13, lCPI105_1@PAGEOFF]
Lloh238:
	adrp	x13, lCPI105_2@PAGE
Lloh239:
	ldr	q2, [x13, lCPI105_2@PAGEOFF]
Lloh240:
	adrp	x13, lCPI105_3@PAGE
Lloh241:
	ldr	q3, [x13, lCPI105_3@PAGEOFF]
	movi.16b	v4, #40
	movi.16b	v5, #1
	movi.16b	v6, #215
	b	LBB105_13
LBB105_12:                              ;   in Loop: Header=BB105_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB105_16
LBB105_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB105_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB105_12
; %bb.14:                               ;   in Loop: Header=BB105_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB105_15:                              ;   Parent Loop BB105_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB105_15
	b	LBB105_12
LBB105_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB105_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB105_18:
	str	w8, [x4]
LBB105_19:
	ret
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpAdrp	Lloh238, Lloh240
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpAdrp	Lloh236, Lloh238
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpAdrp	Lloh234, Lloh236
	.loh AdrpLdr	Lloh234, Lloh235
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm3ELm6EED1Ev ; -- Begin function _ZN14FlameToadFixedILm3ELm6EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm3ELm6EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm3ELm6EED1Ev:     ; @_ZN14FlameToadFixedILm3ELm6EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm3ELm6EED0Ev ; -- Begin function _ZN14FlameToadFixedILm3ELm6EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm3ELm6EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm3ELm6EED0Ev:     ; @_ZN14FlameToadFixedILm3ELm6EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm3ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm3ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm3ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm3ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm3ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm3ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm3ELm6EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm3ELm6EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm3ELm6EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm3ELm6EE4ZeroEv:  ; @_ZN14FlameToadFixedILm3ELm6EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm3ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI111_0:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI111_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI111_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI111_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm3ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB111_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB111_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB111_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB111_18
LBB111_4:
	cbz	x1, LBB111_9
; %bb.5:
	cbz	x2, LBB111_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB111_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB111_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB111_18
LBB111_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB111_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB111_18
LBB111_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh242:
	adrp	x13, lCPI111_0@PAGE
Lloh243:
	ldr	q0, [x13, lCPI111_0@PAGEOFF]
Lloh244:
	adrp	x13, lCPI111_1@PAGE
Lloh245:
	ldr	q1, [x13, lCPI111_1@PAGEOFF]
Lloh246:
	adrp	x13, lCPI111_2@PAGE
Lloh247:
	ldr	q2, [x13, lCPI111_2@PAGEOFF]
Lloh248:
	adrp	x13, lCPI111_3@PAGE
Lloh249:
	ldr	q3, [x13, lCPI111_3@PAGEOFF]
	movi.16b	v4, #72
	movi.16b	v5, #1
	movi.16b	v6, #183
	b	LBB111_13
LBB111_12:                              ;   in Loop: Header=BB111_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB111_16
LBB111_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB111_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB111_12
; %bb.14:                               ;   in Loop: Header=BB111_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB111_15:                              ;   Parent Loop BB111_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB111_15
	b	LBB111_12
LBB111_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB111_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB111_18:
	str	w8, [x4]
LBB111_19:
	ret
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpAdrp	Lloh246, Lloh248
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpAdrp	Lloh244, Lloh246
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpAdrp	Lloh242, Lloh244
	.loh AdrpLdr	Lloh242, Lloh243
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm3ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI112_0:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI112_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI112_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI112_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm3ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB112_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB112_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB112_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB112_18
LBB112_4:
	cbz	x1, LBB112_9
; %bb.5:
	cbz	x2, LBB112_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB112_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB112_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB112_18
LBB112_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB112_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB112_18
LBB112_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh250:
	adrp	x13, lCPI112_0@PAGE
Lloh251:
	ldr	q0, [x13, lCPI112_0@PAGEOFF]
Lloh252:
	adrp	x13, lCPI112_1@PAGE
Lloh253:
	ldr	q1, [x13, lCPI112_1@PAGEOFF]
Lloh254:
	adrp	x13, lCPI112_2@PAGE
Lloh255:
	ldr	q2, [x13, lCPI112_2@PAGEOFF]
Lloh256:
	adrp	x13, lCPI112_3@PAGE
Lloh257:
	ldr	q3, [x13, lCPI112_3@PAGEOFF]
	movi.16b	v4, #72
	movi.16b	v5, #1
	movi.16b	v6, #183
	b	LBB112_13
LBB112_12:                              ;   in Loop: Header=BB112_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB112_16
LBB112_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB112_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB112_12
; %bb.14:                               ;   in Loop: Header=BB112_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB112_15:                              ;   Parent Loop BB112_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB112_15
	b	LBB112_12
LBB112_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB112_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB112_18:
	str	w8, [x4]
LBB112_19:
	ret
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpAdrp	Lloh254, Lloh256
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpAdrp	Lloh252, Lloh254
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpAdrp	Lloh250, Lloh252
	.loh AdrpLdr	Lloh250, Lloh251
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm3ELm7EED1Ev ; -- Begin function _ZN14FlameToadFixedILm3ELm7EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm3ELm7EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm3ELm7EED1Ev:     ; @_ZN14FlameToadFixedILm3ELm7EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm3ELm7EED0Ev ; -- Begin function _ZN14FlameToadFixedILm3ELm7EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm3ELm7EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm3ELm7EED0Ev:     ; @_ZN14FlameToadFixedILm3ELm7EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm3ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm3ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm3ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm3ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm3ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm3ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm3ELm7EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm3ELm7EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm3ELm7EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm3ELm7EE4ZeroEv:  ; @_ZN14FlameToadFixedILm3ELm7EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm3ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI118_0:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI118_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI118_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI118_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm3ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB118_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB118_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB118_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB118_18
LBB118_4:
	cbz	x1, LBB118_9
; %bb.5:
	cbz	x2, LBB118_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB118_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB118_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB118_18
LBB118_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB118_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB118_18
LBB118_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh258:
	adrp	x13, lCPI118_0@PAGE
Lloh259:
	ldr	q0, [x13, lCPI118_0@PAGEOFF]
Lloh260:
	adrp	x13, lCPI118_1@PAGE
Lloh261:
	ldr	q1, [x13, lCPI118_1@PAGEOFF]
Lloh262:
	adrp	x13, lCPI118_2@PAGE
Lloh263:
	ldr	q2, [x13, lCPI118_2@PAGEOFF]
Lloh264:
	adrp	x13, lCPI118_3@PAGE
Lloh265:
	ldr	q3, [x13, lCPI118_3@PAGEOFF]
	movi.16b	v4, #136
	movi.16b	v5, #1
	movi.16b	v6, #119
	movi.16b	v7, #8
	b	LBB118_13
LBB118_12:                              ;   in Loop: Header=BB118_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB118_16
LBB118_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB118_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB118_12
; %bb.14:                               ;   in Loop: Header=BB118_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB118_15:                              ;   Parent Loop BB118_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	and.16b	v20, v20, v6
	eor.16b	v20, v20, v21
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB118_15
	b	LBB118_12
LBB118_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB118_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB118_18:
	str	w8, [x4]
LBB118_19:
	ret
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpAdrp	Lloh262, Lloh264
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpAdrp	Lloh260, Lloh262
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpAdrp	Lloh258, Lloh260
	.loh AdrpLdr	Lloh258, Lloh259
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm3ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI119_0:
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
lCPI119_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI119_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI119_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm3ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm3ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm3ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm3ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB119_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB119_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB119_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB119_18
LBB119_4:
	cbz	x1, LBB119_9
; %bb.5:
	cbz	x2, LBB119_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB119_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB119_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB119_18
LBB119_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB119_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB119_18
LBB119_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh266:
	adrp	x13, lCPI119_0@PAGE
Lloh267:
	ldr	q0, [x13, lCPI119_0@PAGEOFF]
Lloh268:
	adrp	x13, lCPI119_1@PAGE
Lloh269:
	ldr	q1, [x13, lCPI119_1@PAGEOFF]
Lloh270:
	adrp	x13, lCPI119_2@PAGE
Lloh271:
	ldr	q2, [x13, lCPI119_2@PAGEOFF]
Lloh272:
	adrp	x13, lCPI119_3@PAGE
Lloh273:
	ldr	q3, [x13, lCPI119_3@PAGEOFF]
	movi.16b	v4, #136
	movi.16b	v5, #1
	movi.16b	v6, #119
	b	LBB119_13
LBB119_12:                              ;   in Loop: Header=BB119_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB119_16
LBB119_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB119_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB119_12
; %bb.14:                               ;   in Loop: Header=BB119_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB119_15:                              ;   Parent Loop BB119_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB119_15
	b	LBB119_12
LBB119_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB119_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB119_18:
	str	w8, [x4]
LBB119_19:
	ret
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpAdrp	Lloh270, Lloh272
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpAdrp	Lloh268, Lloh270
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpAdrp	Lloh266, Lloh268
	.loh AdrpLdr	Lloh266, Lloh267
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm4ELm6EED1Ev ; -- Begin function _ZN14FlameToadFixedILm4ELm6EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm4ELm6EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm4ELm6EED1Ev:     ; @_ZN14FlameToadFixedILm4ELm6EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm4ELm6EED0Ev ; -- Begin function _ZN14FlameToadFixedILm4ELm6EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm4ELm6EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm4ELm6EED0Ev:     ; @_ZN14FlameToadFixedILm4ELm6EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm4ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm4ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm4ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm4ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm4ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm4ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm4ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm4ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm4ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm4ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm4ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm4ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm4ELm6EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm4ELm6EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm4ELm6EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm4ELm6EE4ZeroEv:  ; @_ZN14FlameToadFixedILm4ELm6EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm4ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI125_0:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI125_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI125_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI125_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm4ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm4ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm4ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm4ELm6EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB125_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB125_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB125_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB125_18
LBB125_4:
	cbz	x1, LBB125_9
; %bb.5:
	cbz	x2, LBB125_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB125_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB125_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB125_18
LBB125_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB125_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB125_18
LBB125_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh274:
	adrp	x13, lCPI125_0@PAGE
Lloh275:
	ldr	q0, [x13, lCPI125_0@PAGEOFF]
Lloh276:
	adrp	x13, lCPI125_1@PAGE
Lloh277:
	ldr	q1, [x13, lCPI125_1@PAGEOFF]
Lloh278:
	adrp	x13, lCPI125_2@PAGE
Lloh279:
	ldr	q2, [x13, lCPI125_2@PAGEOFF]
Lloh280:
	adrp	x13, lCPI125_3@PAGE
Lloh281:
	ldr	q3, [x13, lCPI125_3@PAGEOFF]
	movi.16b	v4, #80
	movi.16b	v5, #1
	movi.16b	v6, #175
	b	LBB125_13
LBB125_12:                              ;   in Loop: Header=BB125_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB125_16
LBB125_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB125_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB125_12
; %bb.14:                               ;   in Loop: Header=BB125_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB125_15:                              ;   Parent Loop BB125_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	orr.16b	v20, v16, v4
	add.16b	v7, v7, v20
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v17, v4
	add.16b	v7, v7, v24
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v18, v4
	add.16b	v7, v7, v24
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	orr.16b	v24, v19, v4
	add.16b	v7, v7, v24
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB125_15
	b	LBB125_12
LBB125_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB125_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB125_18:
	str	w8, [x4]
LBB125_19:
	ret
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpAdrp	Lloh278, Lloh280
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpAdrp	Lloh276, Lloh278
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpAdrp	Lloh274, Lloh276
	.loh AdrpLdr	Lloh274, Lloh275
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm4ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI126_0:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI126_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI126_2:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI126_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm4ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm4ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm4ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm4ELm6EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB126_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB126_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB126_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB126_18
LBB126_4:
	cbz	x1, LBB126_9
; %bb.5:
	cbz	x2, LBB126_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB126_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB126_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB126_18
LBB126_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB126_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB126_18
LBB126_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh282:
	adrp	x13, lCPI126_0@PAGE
Lloh283:
	ldr	q0, [x13, lCPI126_0@PAGEOFF]
Lloh284:
	adrp	x13, lCPI126_1@PAGE
Lloh285:
	ldr	q1, [x13, lCPI126_1@PAGEOFF]
Lloh286:
	adrp	x13, lCPI126_2@PAGE
Lloh287:
	ldr	q2, [x13, lCPI126_2@PAGEOFF]
Lloh288:
	adrp	x13, lCPI126_3@PAGE
Lloh289:
	ldr	q3, [x13, lCPI126_3@PAGEOFF]
	movi.16b	v4, #80
	movi.16b	v5, #1
	movi.16b	v6, #175
	b	LBB126_13
LBB126_12:                              ;   in Loop: Header=BB126_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB126_16
LBB126_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB126_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB126_12
; %bb.14:                               ;   in Loop: Header=BB126_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB126_15:                              ;   Parent Loop BB126_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB126_15
	b	LBB126_12
LBB126_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB126_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB126_18:
	str	w8, [x4]
LBB126_19:
	ret
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpAdrp	Lloh286, Lloh288
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpAdrp	Lloh284, Lloh286
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdrp	Lloh282, Lloh284
	.loh AdrpLdr	Lloh282, Lloh283
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm4ELm7EED1Ev ; -- Begin function _ZN14FlameToadFixedILm4ELm7EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm4ELm7EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm4ELm7EED1Ev:     ; @_ZN14FlameToadFixedILm4ELm7EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm4ELm7EED0Ev ; -- Begin function _ZN14FlameToadFixedILm4ELm7EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm4ELm7EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm4ELm7EED0Ev:     ; @_ZN14FlameToadFixedILm4ELm7EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm4ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm4ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm4ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm4ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm4ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm4ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm4ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm4ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm4ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm4ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm4ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm4ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm4ELm7EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm4ELm7EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm4ELm7EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm4ELm7EE4ZeroEv:  ; @_ZN14FlameToadFixedILm4ELm7EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm4ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI132_0:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI132_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI132_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI132_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm4ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm4ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm4ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm4ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB132_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB132_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB132_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB132_18
LBB132_4:
	cbz	x1, LBB132_9
; %bb.5:
	cbz	x2, LBB132_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB132_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB132_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB132_18
LBB132_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB132_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB132_18
LBB132_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh290:
	adrp	x13, lCPI132_0@PAGE
Lloh291:
	ldr	q0, [x13, lCPI132_0@PAGEOFF]
Lloh292:
	adrp	x13, lCPI132_1@PAGE
Lloh293:
	ldr	q1, [x13, lCPI132_1@PAGEOFF]
Lloh294:
	adrp	x13, lCPI132_2@PAGE
Lloh295:
	ldr	q2, [x13, lCPI132_2@PAGEOFF]
Lloh296:
	adrp	x13, lCPI132_3@PAGE
Lloh297:
	ldr	q3, [x13, lCPI132_3@PAGEOFF]
	movi.16b	v4, #144
	movi.16b	v5, #1
	movi.16b	v6, #111
	movi.16b	v7, #16
	b	LBB132_13
LBB132_12:                              ;   in Loop: Header=BB132_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB132_16
LBB132_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB132_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB132_12
; %bb.14:                               ;   in Loop: Header=BB132_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB132_15:                              ;   Parent Loop BB132_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	and.16b	v20, v20, v6
	eor.16b	v20, v20, v21
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB132_15
	b	LBB132_12
LBB132_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB132_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB132_18:
	str	w8, [x4]
LBB132_19:
	ret
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpAdrp	Lloh294, Lloh296
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpAdrp	Lloh292, Lloh294
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpAdrp	Lloh290, Lloh292
	.loh AdrpLdr	Lloh290, Lloh291
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm4ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI133_0:
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
lCPI133_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI133_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI133_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm4ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm4ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm4ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm4ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB133_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB133_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB133_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB133_18
LBB133_4:
	cbz	x1, LBB133_9
; %bb.5:
	cbz	x2, LBB133_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB133_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB133_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB133_18
LBB133_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB133_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB133_18
LBB133_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh298:
	adrp	x13, lCPI133_0@PAGE
Lloh299:
	ldr	q0, [x13, lCPI133_0@PAGEOFF]
Lloh300:
	adrp	x13, lCPI133_1@PAGE
Lloh301:
	ldr	q1, [x13, lCPI133_1@PAGEOFF]
Lloh302:
	adrp	x13, lCPI133_2@PAGE
Lloh303:
	ldr	q2, [x13, lCPI133_2@PAGEOFF]
Lloh304:
	adrp	x13, lCPI133_3@PAGE
Lloh305:
	ldr	q3, [x13, lCPI133_3@PAGEOFF]
	movi.16b	v4, #144
	movi.16b	v5, #1
	movi.16b	v6, #111
	b	LBB133_13
LBB133_12:                              ;   in Loop: Header=BB133_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB133_16
LBB133_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB133_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB133_12
; %bb.14:                               ;   in Loop: Header=BB133_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB133_15:                              ;   Parent Loop BB133_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB133_15
	b	LBB133_12
LBB133_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB133_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB133_18:
	str	w8, [x4]
LBB133_19:
	ret
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpAdrp	Lloh302, Lloh304
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpAdrp	Lloh300, Lloh302
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdrp	Lloh298, Lloh300
	.loh AdrpLdr	Lloh298, Lloh299
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm5ELm7EED1Ev ; -- Begin function _ZN14FlameToadFixedILm5ELm7EED1Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm5ELm7EED1Ev
	.p2align	2
__ZN14FlameToadFixedILm5ELm7EED1Ev:     ; @_ZN14FlameToadFixedILm5ELm7EED1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm5ELm7EED0Ev ; -- Begin function _ZN14FlameToadFixedILm5ELm7EED0Ev
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm5ELm7EED0Ev
	.p2align	2
__ZN14FlameToadFixedILm5ELm7EED0Ev:     ; @_ZN14FlameToadFixedILm5ELm7EED0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm5ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm5ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm5ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm5ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm5ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm5ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FlameToadFixedILm5ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode ; -- Begin function _ZNK14FlameToadFixedILm5ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm5ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm5ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm5ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK14FlameToadFixedILm5ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FlameToadFixedILm5ELm7EE4ZeroEv ; -- Begin function _ZN14FlameToadFixedILm5ELm7EE4ZeroEv
	.weak_def_can_be_hidden	__ZN14FlameToadFixedILm5ELm7EE4ZeroEv
	.p2align	2
__ZN14FlameToadFixedILm5ELm7EE4ZeroEv:  ; @_ZN14FlameToadFixedILm5ELm7EE4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm5ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI139_0:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI139_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI139_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI139_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm5ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm5ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm5ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm5ELm7EE5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB139_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB139_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB139_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB139_18
LBB139_4:
	cbz	x1, LBB139_9
; %bb.5:
	cbz	x2, LBB139_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB139_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB139_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB139_18
LBB139_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB139_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB139_18
LBB139_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh306:
	adrp	x13, lCPI139_0@PAGE
Lloh307:
	ldr	q0, [x13, lCPI139_0@PAGEOFF]
Lloh308:
	adrp	x13, lCPI139_1@PAGE
Lloh309:
	ldr	q1, [x13, lCPI139_1@PAGEOFF]
Lloh310:
	adrp	x13, lCPI139_2@PAGE
Lloh311:
	ldr	q2, [x13, lCPI139_2@PAGEOFF]
Lloh312:
	adrp	x13, lCPI139_3@PAGE
Lloh313:
	ldr	q3, [x13, lCPI139_3@PAGEOFF]
	movi.16b	v4, #160
	movi.16b	v5, #1
	movi.16b	v6, #95
	movi.16b	v7, #32
	b	LBB139_13
LBB139_12:                              ;   in Loop: Header=BB139_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB139_16
LBB139_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB139_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB139_12
; %bb.14:                               ;   in Loop: Header=BB139_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB139_15:                              ;   Parent Loop BB139_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q20, q21, [x7]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	ldp	q21, q22, [x7, #32]
	ushl.16b	v23, v21, v0
	and.16b	v23, v23, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v23
	ushl.16b	v23, v22, v0
	and.16b	v23, v23, v1
	ushl.16b	v22, v22, v2
	and.16b	v22, v22, v3
	orr.16b	v22, v22, v23
	addp.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	and.16b	v21, v20, v4
	cmeq.16b	v21, v21, v4
	and.16b	v21, v21, v5
	and.16b	v20, v20, v6
	eor.16b	v20, v20, v21
	orr.16b	v21, v16, v7
	add.16b	v20, v20, v21
	bif.16b	v20, v16, v6
	add	x7, x0, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v17, v7
	add.16b	v24, v24, v25
	mov.16b	v21, v6
	bsl.16b	v21, v24, v17
	add	x7, x6, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v18, v7
	add.16b	v24, v24, v25
	mov.16b	v22, v6
	bsl.16b	v22, v24, v18
	add	x7, x5, x14
	ldp	q24, q25, [x7]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	ldp	q25, q26, [x7, #32]
	ushl.16b	v27, v25, v0
	and.16b	v27, v27, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v27
	ushl.16b	v27, v26, v0
	and.16b	v27, v27, v1
	ushl.16b	v26, v26, v2
	and.16b	v26, v26, v3
	orr.16b	v26, v26, v27
	addp.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	and.16b	v25, v24, v4
	cmeq.16b	v25, v25, v4
	and.16b	v25, v25, v5
	and.16b	v24, v24, v6
	eor.16b	v24, v24, v25
	orr.16b	v25, v19, v7
	add.16b	v24, v24, v25
	mov.16b	v23, v6
	bsl.16b	v23, v24, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB139_15
	b	LBB139_12
LBB139_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB139_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB139_18:
	str	w8, [x4]
LBB139_19:
	ret
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpAdrp	Lloh310, Lloh312
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpAdrp	Lloh308, Lloh310
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpAdrp	Lloh306, Lloh308
	.loh AdrpLdr	Lloh306, Lloh307
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK14FlameToadFixedILm5ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI140_0:
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	251                             ; 0xfb
	.byte	253                             ; 0xfd
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
lCPI140_1:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI140_2:
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
	.byte	250                             ; 0xfa
	.byte	252                             ; 0xfc
	.byte	254                             ; 0xfe
	.byte	0                               ; 0x0
lCPI140_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FlameToadFixedILm5ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK14FlameToadFixedILm5ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK14FlameToadFixedILm5ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK14FlameToadFixedILm5ELm7EE5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB140_16
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB140_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB140_19
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB140_18
LBB140_4:
	cbz	x1, LBB140_9
; %bb.5:
	cbz	x2, LBB140_9
; %bb.6:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB140_11
; %bb.7:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB140_19
; %bb.8:
	mov	w8, #3                          ; =0x3
	b	LBB140_18
LBB140_9:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB140_19
; %bb.10:
	mov	w8, #2                          ; =0x2
	b	LBB140_18
LBB140_11:
	mov	x8, #0                          ; =0x0
	lsr	x9, x3, #6
	ldp	x10, x11, [x0, #16]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	ldp	x12, x13, [x0, #32]
	udiv	x14, x12, x9
	msub	x12, x14, x9, x12
	udiv	x14, x13, x9
	msub	x13, x14, x9, x13
	lsl	x9, x10, #6
	lsl	x10, x11, #6
	lsl	x11, x12, #6
	lsl	x12, x13, #6
Lloh314:
	adrp	x13, lCPI140_0@PAGE
Lloh315:
	ldr	q0, [x13, lCPI140_0@PAGEOFF]
Lloh316:
	adrp	x13, lCPI140_1@PAGE
Lloh317:
	ldr	q1, [x13, lCPI140_1@PAGEOFF]
Lloh318:
	adrp	x13, lCPI140_2@PAGE
Lloh319:
	ldr	q2, [x13, lCPI140_2@PAGEOFF]
Lloh320:
	adrp	x13, lCPI140_3@PAGE
Lloh321:
	ldr	q3, [x13, lCPI140_3@PAGEOFF]
	movi.16b	v4, #160
	movi.16b	v5, #1
	movi.16b	v6, #95
	b	LBB140_13
LBB140_12:                              ;   in Loop: Header=BB140_13 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB140_16
LBB140_13:                              ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB140_15 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB140_12
; %bb.14:                               ;   in Loop: Header=BB140_13 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB140_15:                              ;   Parent Loop BB140_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v1
	ushl.16b	v20, v20, v2
	and.16b	v20, v20, v3
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v1
	ushl.16b	v21, v21, v2
	and.16b	v21, v21, v3
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v4
	cmeq.16b	v20, v20, v4
	and.16b	v20, v20, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v20
	and.16b	v20, v16, v6
	sub.16b	v7, v20, v7
	mov.16b	v20, v6
	bsl.16b	v20, v7, v16
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v17, v6
	sub.16b	v7, v24, v7
	mov.16b	v21, v6
	bsl.16b	v21, v7, v17
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v18, v6
	sub.16b	v7, v24, v7
	mov.16b	v22, v6
	bsl.16b	v22, v7, v18
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v1
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v3
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v1
	ushl.16b	v24, v24, v2
	and.16b	v24, v24, v3
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v1
	ushl.16b	v25, v25, v2
	and.16b	v25, v25, v3
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v4
	cmeq.16b	v24, v24, v4
	and.16b	v24, v24, v5
	and.16b	v7, v7, v6
	eor.16b	v7, v7, v24
	and.16b	v24, v19, v6
	sub.16b	v7, v24, v7
	mov.16b	v23, v6
	bsl.16b	v23, v7, v19
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB140_15
	b	LBB140_12
LBB140_16:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB140_19
; %bb.17:
	mov	w8, #0                          ; =0x0
LBB140_18:
	str	w8, [x4]
LBB140_19:
	ret
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpAdrp	Lloh318, Lloh320
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdrp	Lloh316, Lloh318
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpAdrp	Lloh314, Lloh316
	.loh AdrpLdr	Lloh314, Lloh315
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm0ELm2EE ; @_ZTV14FlameToadFixedILm0ELm2EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm0ELm2EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm0ELm2EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm0ELm2EE
	.quad	__ZN14FlameToadFixedILm0ELm2EED1Ev
	.quad	__ZN14FlameToadFixedILm0ELm2EED0Ev
	.quad	__ZNK14FlameToadFixedILm0ELm2EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm0ELm2EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm0ELm2EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm0ELm2EE ; @_ZTI14FlameToadFixedILm0ELm2EE
	.globl	__ZTI14FlameToadFixedILm0ELm2EE
	.weak_definition	__ZTI14FlameToadFixedILm0ELm2EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm0ELm2EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm0ELm2EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm0ELm2EE ; @_ZTS14FlameToadFixedILm0ELm2EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm0ELm2EE
	.weak_definition	__ZTS14FlameToadFixedILm0ELm2EE
__ZTS14FlameToadFixedILm0ELm2EE:
	.asciz	"14FlameToadFixedILm0ELm2EE"

	.private_extern	__ZTI6Cipher            ; @_ZTI6Cipher
	.section	__DATA,__const
	.globl	__ZTI6Cipher
	.weak_definition	__ZTI6Cipher
	.p2align	3, 0x0
__ZTI6Cipher:
	.quad	__ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	__ZTS6Cipher-9223372036854775808

	.private_extern	__ZTS6Cipher            ; @_ZTS6Cipher
	.section	__TEXT,__const
	.globl	__ZTS6Cipher
	.weak_definition	__ZTS6Cipher
__ZTS6Cipher:
	.asciz	"6Cipher"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm0ELm3EE ; @_ZTV14FlameToadFixedILm0ELm3EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm0ELm3EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm0ELm3EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm0ELm3EE
	.quad	__ZN14FlameToadFixedILm0ELm3EED1Ev
	.quad	__ZN14FlameToadFixedILm0ELm3EED0Ev
	.quad	__ZNK14FlameToadFixedILm0ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm0ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm0ELm3EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm0ELm3EE ; @_ZTI14FlameToadFixedILm0ELm3EE
	.globl	__ZTI14FlameToadFixedILm0ELm3EE
	.weak_definition	__ZTI14FlameToadFixedILm0ELm3EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm0ELm3EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm0ELm3EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm0ELm3EE ; @_ZTS14FlameToadFixedILm0ELm3EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm0ELm3EE
	.weak_definition	__ZTS14FlameToadFixedILm0ELm3EE
__ZTS14FlameToadFixedILm0ELm3EE:
	.asciz	"14FlameToadFixedILm0ELm3EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm0ELm4EE ; @_ZTV14FlameToadFixedILm0ELm4EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm0ELm4EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm0ELm4EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm0ELm4EE
	.quad	__ZN14FlameToadFixedILm0ELm4EED1Ev
	.quad	__ZN14FlameToadFixedILm0ELm4EED0Ev
	.quad	__ZNK14FlameToadFixedILm0ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm0ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm0ELm4EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm0ELm4EE ; @_ZTI14FlameToadFixedILm0ELm4EE
	.globl	__ZTI14FlameToadFixedILm0ELm4EE
	.weak_definition	__ZTI14FlameToadFixedILm0ELm4EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm0ELm4EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm0ELm4EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm0ELm4EE ; @_ZTS14FlameToadFixedILm0ELm4EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm0ELm4EE
	.weak_definition	__ZTS14FlameToadFixedILm0ELm4EE
__ZTS14FlameToadFixedILm0ELm4EE:
	.asciz	"14FlameToadFixedILm0ELm4EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm0ELm5EE ; @_ZTV14FlameToadFixedILm0ELm5EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm0ELm5EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm0ELm5EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm0ELm5EE
	.quad	__ZN14FlameToadFixedILm0ELm5EED1Ev
	.quad	__ZN14FlameToadFixedILm0ELm5EED0Ev
	.quad	__ZNK14FlameToadFixedILm0ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm0ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm0ELm5EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm0ELm5EE ; @_ZTI14FlameToadFixedILm0ELm5EE
	.globl	__ZTI14FlameToadFixedILm0ELm5EE
	.weak_definition	__ZTI14FlameToadFixedILm0ELm5EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm0ELm5EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm0ELm5EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm0ELm5EE ; @_ZTS14FlameToadFixedILm0ELm5EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm0ELm5EE
	.weak_definition	__ZTS14FlameToadFixedILm0ELm5EE
__ZTS14FlameToadFixedILm0ELm5EE:
	.asciz	"14FlameToadFixedILm0ELm5EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm0ELm6EE ; @_ZTV14FlameToadFixedILm0ELm6EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm0ELm6EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm0ELm6EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm0ELm6EE
	.quad	__ZN14FlameToadFixedILm0ELm6EED1Ev
	.quad	__ZN14FlameToadFixedILm0ELm6EED0Ev
	.quad	__ZNK14FlameToadFixedILm0ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm0ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm0ELm6EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm0ELm6EE ; @_ZTI14FlameToadFixedILm0ELm6EE
	.globl	__ZTI14FlameToadFixedILm0ELm6EE
	.weak_definition	__ZTI14FlameToadFixedILm0ELm6EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm0ELm6EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm0ELm6EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm0ELm6EE ; @_ZTS14FlameToadFixedILm0ELm6EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm0ELm6EE
	.weak_definition	__ZTS14FlameToadFixedILm0ELm6EE
__ZTS14FlameToadFixedILm0ELm6EE:
	.asciz	"14FlameToadFixedILm0ELm6EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm1ELm3EE ; @_ZTV14FlameToadFixedILm1ELm3EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm1ELm3EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm1ELm3EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm1ELm3EE
	.quad	__ZN14FlameToadFixedILm1ELm3EED1Ev
	.quad	__ZN14FlameToadFixedILm1ELm3EED0Ev
	.quad	__ZNK14FlameToadFixedILm1ELm3EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm1ELm3EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm1ELm3EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm1ELm3EE ; @_ZTI14FlameToadFixedILm1ELm3EE
	.globl	__ZTI14FlameToadFixedILm1ELm3EE
	.weak_definition	__ZTI14FlameToadFixedILm1ELm3EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm1ELm3EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm1ELm3EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm1ELm3EE ; @_ZTS14FlameToadFixedILm1ELm3EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm1ELm3EE
	.weak_definition	__ZTS14FlameToadFixedILm1ELm3EE
__ZTS14FlameToadFixedILm1ELm3EE:
	.asciz	"14FlameToadFixedILm1ELm3EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm1ELm4EE ; @_ZTV14FlameToadFixedILm1ELm4EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm1ELm4EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm1ELm4EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm1ELm4EE
	.quad	__ZN14FlameToadFixedILm1ELm4EED1Ev
	.quad	__ZN14FlameToadFixedILm1ELm4EED0Ev
	.quad	__ZNK14FlameToadFixedILm1ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm1ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm1ELm4EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm1ELm4EE ; @_ZTI14FlameToadFixedILm1ELm4EE
	.globl	__ZTI14FlameToadFixedILm1ELm4EE
	.weak_definition	__ZTI14FlameToadFixedILm1ELm4EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm1ELm4EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm1ELm4EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm1ELm4EE ; @_ZTS14FlameToadFixedILm1ELm4EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm1ELm4EE
	.weak_definition	__ZTS14FlameToadFixedILm1ELm4EE
__ZTS14FlameToadFixedILm1ELm4EE:
	.asciz	"14FlameToadFixedILm1ELm4EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm1ELm5EE ; @_ZTV14FlameToadFixedILm1ELm5EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm1ELm5EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm1ELm5EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm1ELm5EE
	.quad	__ZN14FlameToadFixedILm1ELm5EED1Ev
	.quad	__ZN14FlameToadFixedILm1ELm5EED0Ev
	.quad	__ZNK14FlameToadFixedILm1ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm1ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm1ELm5EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm1ELm5EE ; @_ZTI14FlameToadFixedILm1ELm5EE
	.globl	__ZTI14FlameToadFixedILm1ELm5EE
	.weak_definition	__ZTI14FlameToadFixedILm1ELm5EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm1ELm5EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm1ELm5EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm1ELm5EE ; @_ZTS14FlameToadFixedILm1ELm5EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm1ELm5EE
	.weak_definition	__ZTS14FlameToadFixedILm1ELm5EE
__ZTS14FlameToadFixedILm1ELm5EE:
	.asciz	"14FlameToadFixedILm1ELm5EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm1ELm6EE ; @_ZTV14FlameToadFixedILm1ELm6EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm1ELm6EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm1ELm6EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm1ELm6EE
	.quad	__ZN14FlameToadFixedILm1ELm6EED1Ev
	.quad	__ZN14FlameToadFixedILm1ELm6EED0Ev
	.quad	__ZNK14FlameToadFixedILm1ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm1ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm1ELm6EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm1ELm6EE ; @_ZTI14FlameToadFixedILm1ELm6EE
	.globl	__ZTI14FlameToadFixedILm1ELm6EE
	.weak_definition	__ZTI14FlameToadFixedILm1ELm6EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm1ELm6EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm1ELm6EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm1ELm6EE ; @_ZTS14FlameToadFixedILm1ELm6EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm1ELm6EE
	.weak_definition	__ZTS14FlameToadFixedILm1ELm6EE
__ZTS14FlameToadFixedILm1ELm6EE:
	.asciz	"14FlameToadFixedILm1ELm6EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm1ELm7EE ; @_ZTV14FlameToadFixedILm1ELm7EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm1ELm7EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm1ELm7EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm1ELm7EE
	.quad	__ZN14FlameToadFixedILm1ELm7EED1Ev
	.quad	__ZN14FlameToadFixedILm1ELm7EED0Ev
	.quad	__ZNK14FlameToadFixedILm1ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm1ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm1ELm7EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm1ELm7EE ; @_ZTI14FlameToadFixedILm1ELm7EE
	.globl	__ZTI14FlameToadFixedILm1ELm7EE
	.weak_definition	__ZTI14FlameToadFixedILm1ELm7EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm1ELm7EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm1ELm7EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm1ELm7EE ; @_ZTS14FlameToadFixedILm1ELm7EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm1ELm7EE
	.weak_definition	__ZTS14FlameToadFixedILm1ELm7EE
__ZTS14FlameToadFixedILm1ELm7EE:
	.asciz	"14FlameToadFixedILm1ELm7EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm2ELm4EE ; @_ZTV14FlameToadFixedILm2ELm4EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm2ELm4EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm2ELm4EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm2ELm4EE
	.quad	__ZN14FlameToadFixedILm2ELm4EED1Ev
	.quad	__ZN14FlameToadFixedILm2ELm4EED0Ev
	.quad	__ZNK14FlameToadFixedILm2ELm4EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm2ELm4EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm2ELm4EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm2ELm4EE ; @_ZTI14FlameToadFixedILm2ELm4EE
	.globl	__ZTI14FlameToadFixedILm2ELm4EE
	.weak_definition	__ZTI14FlameToadFixedILm2ELm4EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm2ELm4EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm2ELm4EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm2ELm4EE ; @_ZTS14FlameToadFixedILm2ELm4EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm2ELm4EE
	.weak_definition	__ZTS14FlameToadFixedILm2ELm4EE
__ZTS14FlameToadFixedILm2ELm4EE:
	.asciz	"14FlameToadFixedILm2ELm4EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm2ELm5EE ; @_ZTV14FlameToadFixedILm2ELm5EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm2ELm5EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm2ELm5EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm2ELm5EE
	.quad	__ZN14FlameToadFixedILm2ELm5EED1Ev
	.quad	__ZN14FlameToadFixedILm2ELm5EED0Ev
	.quad	__ZNK14FlameToadFixedILm2ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm2ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm2ELm5EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm2ELm5EE ; @_ZTI14FlameToadFixedILm2ELm5EE
	.globl	__ZTI14FlameToadFixedILm2ELm5EE
	.weak_definition	__ZTI14FlameToadFixedILm2ELm5EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm2ELm5EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm2ELm5EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm2ELm5EE ; @_ZTS14FlameToadFixedILm2ELm5EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm2ELm5EE
	.weak_definition	__ZTS14FlameToadFixedILm2ELm5EE
__ZTS14FlameToadFixedILm2ELm5EE:
	.asciz	"14FlameToadFixedILm2ELm5EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm2ELm6EE ; @_ZTV14FlameToadFixedILm2ELm6EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm2ELm6EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm2ELm6EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm2ELm6EE
	.quad	__ZN14FlameToadFixedILm2ELm6EED1Ev
	.quad	__ZN14FlameToadFixedILm2ELm6EED0Ev
	.quad	__ZNK14FlameToadFixedILm2ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm2ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm2ELm6EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm2ELm6EE ; @_ZTI14FlameToadFixedILm2ELm6EE
	.globl	__ZTI14FlameToadFixedILm2ELm6EE
	.weak_definition	__ZTI14FlameToadFixedILm2ELm6EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm2ELm6EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm2ELm6EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm2ELm6EE ; @_ZTS14FlameToadFixedILm2ELm6EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm2ELm6EE
	.weak_definition	__ZTS14FlameToadFixedILm2ELm6EE
__ZTS14FlameToadFixedILm2ELm6EE:
	.asciz	"14FlameToadFixedILm2ELm6EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm2ELm7EE ; @_ZTV14FlameToadFixedILm2ELm7EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm2ELm7EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm2ELm7EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm2ELm7EE
	.quad	__ZN14FlameToadFixedILm2ELm7EED1Ev
	.quad	__ZN14FlameToadFixedILm2ELm7EED0Ev
	.quad	__ZNK14FlameToadFixedILm2ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm2ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm2ELm7EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm2ELm7EE ; @_ZTI14FlameToadFixedILm2ELm7EE
	.globl	__ZTI14FlameToadFixedILm2ELm7EE
	.weak_definition	__ZTI14FlameToadFixedILm2ELm7EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm2ELm7EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm2ELm7EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm2ELm7EE ; @_ZTS14FlameToadFixedILm2ELm7EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm2ELm7EE
	.weak_definition	__ZTS14FlameToadFixedILm2ELm7EE
__ZTS14FlameToadFixedILm2ELm7EE:
	.asciz	"14FlameToadFixedILm2ELm7EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm3ELm5EE ; @_ZTV14FlameToadFixedILm3ELm5EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm3ELm5EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm3ELm5EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm3ELm5EE
	.quad	__ZN14FlameToadFixedILm3ELm5EED1Ev
	.quad	__ZN14FlameToadFixedILm3ELm5EED0Ev
	.quad	__ZNK14FlameToadFixedILm3ELm5EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm3ELm5EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm3ELm5EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm3ELm5EE ; @_ZTI14FlameToadFixedILm3ELm5EE
	.globl	__ZTI14FlameToadFixedILm3ELm5EE
	.weak_definition	__ZTI14FlameToadFixedILm3ELm5EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm3ELm5EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm3ELm5EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm3ELm5EE ; @_ZTS14FlameToadFixedILm3ELm5EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm3ELm5EE
	.weak_definition	__ZTS14FlameToadFixedILm3ELm5EE
__ZTS14FlameToadFixedILm3ELm5EE:
	.asciz	"14FlameToadFixedILm3ELm5EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm3ELm6EE ; @_ZTV14FlameToadFixedILm3ELm6EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm3ELm6EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm3ELm6EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm3ELm6EE
	.quad	__ZN14FlameToadFixedILm3ELm6EED1Ev
	.quad	__ZN14FlameToadFixedILm3ELm6EED0Ev
	.quad	__ZNK14FlameToadFixedILm3ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm3ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm3ELm6EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm3ELm6EE ; @_ZTI14FlameToadFixedILm3ELm6EE
	.globl	__ZTI14FlameToadFixedILm3ELm6EE
	.weak_definition	__ZTI14FlameToadFixedILm3ELm6EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm3ELm6EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm3ELm6EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm3ELm6EE ; @_ZTS14FlameToadFixedILm3ELm6EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm3ELm6EE
	.weak_definition	__ZTS14FlameToadFixedILm3ELm6EE
__ZTS14FlameToadFixedILm3ELm6EE:
	.asciz	"14FlameToadFixedILm3ELm6EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm3ELm7EE ; @_ZTV14FlameToadFixedILm3ELm7EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm3ELm7EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm3ELm7EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm3ELm7EE
	.quad	__ZN14FlameToadFixedILm3ELm7EED1Ev
	.quad	__ZN14FlameToadFixedILm3ELm7EED0Ev
	.quad	__ZNK14FlameToadFixedILm3ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm3ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm3ELm7EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm3ELm7EE ; @_ZTI14FlameToadFixedILm3ELm7EE
	.globl	__ZTI14FlameToadFixedILm3ELm7EE
	.weak_definition	__ZTI14FlameToadFixedILm3ELm7EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm3ELm7EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm3ELm7EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm3ELm7EE ; @_ZTS14FlameToadFixedILm3ELm7EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm3ELm7EE
	.weak_definition	__ZTS14FlameToadFixedILm3ELm7EE
__ZTS14FlameToadFixedILm3ELm7EE:
	.asciz	"14FlameToadFixedILm3ELm7EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm4ELm6EE ; @_ZTV14FlameToadFixedILm4ELm6EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm4ELm6EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm4ELm6EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm4ELm6EE
	.quad	__ZN14FlameToadFixedILm4ELm6EED1Ev
	.quad	__ZN14FlameToadFixedILm4ELm6EED0Ev
	.quad	__ZNK14FlameToadFixedILm4ELm6EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm4ELm6EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm4ELm6EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm4ELm6EE ; @_ZTI14FlameToadFixedILm4ELm6EE
	.globl	__ZTI14FlameToadFixedILm4ELm6EE
	.weak_definition	__ZTI14FlameToadFixedILm4ELm6EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm4ELm6EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm4ELm6EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm4ELm6EE ; @_ZTS14FlameToadFixedILm4ELm6EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm4ELm6EE
	.weak_definition	__ZTS14FlameToadFixedILm4ELm6EE
__ZTS14FlameToadFixedILm4ELm6EE:
	.asciz	"14FlameToadFixedILm4ELm6EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm4ELm7EE ; @_ZTV14FlameToadFixedILm4ELm7EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm4ELm7EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm4ELm7EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm4ELm7EE
	.quad	__ZN14FlameToadFixedILm4ELm7EED1Ev
	.quad	__ZN14FlameToadFixedILm4ELm7EED0Ev
	.quad	__ZNK14FlameToadFixedILm4ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm4ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm4ELm7EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm4ELm7EE ; @_ZTI14FlameToadFixedILm4ELm7EE
	.globl	__ZTI14FlameToadFixedILm4ELm7EE
	.weak_definition	__ZTI14FlameToadFixedILm4ELm7EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm4ELm7EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm4ELm7EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm4ELm7EE ; @_ZTS14FlameToadFixedILm4ELm7EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm4ELm7EE
	.weak_definition	__ZTS14FlameToadFixedILm4ELm7EE
__ZTS14FlameToadFixedILm4ELm7EE:
	.asciz	"14FlameToadFixedILm4ELm7EE"

	.section	__DATA,__const
	.globl	__ZTV14FlameToadFixedILm5ELm7EE ; @_ZTV14FlameToadFixedILm5ELm7EE
	.weak_def_can_be_hidden	__ZTV14FlameToadFixedILm5ELm7EE
	.p2align	3, 0x0
__ZTV14FlameToadFixedILm5ELm7EE:
	.quad	0
	.quad	__ZTI14FlameToadFixedILm5ELm7EE
	.quad	__ZN14FlameToadFixedILm5ELm7EED1Ev
	.quad	__ZN14FlameToadFixedILm5ELm7EED0Ev
	.quad	__ZNK14FlameToadFixedILm5ELm7EE8SealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZNK14FlameToadFixedILm5ELm7EE10UnsealDataEPKhPhS3_mP15CipherErrorCode
	.quad	__ZN14FlameToadFixedILm5ELm7EE4ZeroEv

	.private_extern	__ZTI14FlameToadFixedILm5ELm7EE ; @_ZTI14FlameToadFixedILm5ELm7EE
	.globl	__ZTI14FlameToadFixedILm5ELm7EE
	.weak_definition	__ZTI14FlameToadFixedILm5ELm7EE
	.p2align	3, 0x0
__ZTI14FlameToadFixedILm5ELm7EE:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FlameToadFixedILm5ELm7EE-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS14FlameToadFixedILm5ELm7EE ; @_ZTS14FlameToadFixedILm5ELm7EE
	.section	__TEXT,__const
	.globl	__ZTS14FlameToadFixedILm5ELm7EE
	.weak_definition	__ZTS14FlameToadFixedILm5ELm7EE
__ZTS14FlameToadFixedILm5ELm7EE:
	.asciz	"14FlameToadFixedILm5ELm7EE"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.MakeFixed
l_switch.table.MakeFixed:
	.quad	__ZTV14FlameToadFixedILm0ELm2EE+16
	.quad	__ZTV14FlameToadFixedILm0ELm3EE+16
	.quad	__ZTV14FlameToadFixedILm0ELm4EE+16
	.quad	__ZTV14FlameToadFixedILm0ELm5EE+16
	.quad	__ZTV14FlameToadFixedILm0ELm6EE+16
	.space	8
	.space	8
	.space	8
	.space	8
	.quad	__ZTV14FlameToadFixedILm1ELm3EE+16
	.quad	__ZTV14FlameToadFixedILm1ELm4EE+16
	.quad	__ZTV14FlameToadFixedILm1ELm5EE+16
	.quad	__ZTV14FlameToadFixedILm1ELm6EE+16
	.quad	__ZTV14FlameToadFixedILm1ELm7EE+16
	.space	8
	.space	8
	.space	8
	.space	8
	.quad	__ZTV14FlameToadFixedILm2ELm4EE+16
	.quad	__ZTV14FlameToadFixedILm2ELm5EE+16
	.quad	__ZTV14FlameToadFixedILm2ELm6EE+16
	.quad	__ZTV14FlameToadFixedILm2ELm7EE+16
	.space	8
	.space	8
	.space	8
	.space	8
	.space	8
	.quad	__ZTV14FlameToadFixedILm3ELm5EE+16
	.quad	__ZTV14FlameToadFixedILm3ELm6EE+16
	.quad	__ZTV14FlameToadFixedILm3ELm7EE+16
	.space	8
	.space	8
	.space	8
	.space	8
	.space	8
	.space	8
	.quad	__ZTV14FlameToadFixedILm4ELm6EE+16
	.quad	__ZTV14FlameToadFixedILm4ELm7EE+16
	.space	8
	.space	8
	.space	8
	.space	8
	.space	8
	.space	8
	.space	8
	.quad	__ZTV14FlameToadFixedILm5ELm7EE+16

.subsections_via_symbols
