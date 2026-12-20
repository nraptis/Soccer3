	.build_version macos, 26, 0	sdk_version 27, 2
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function main
lCPI0_0:
	.long	0                               ; 0x0
	.long	7                               ; 0x7
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0
lCPI0_1:
	.long	4                               ; 0x4
	.long	5                               ; 0x5
	.long	6                               ; 0x6
	.long	7                               ; 0x7
lCPI0_2:
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.long	2                               ; 0x2
	.long	3                               ; 0x3
lCPI0_3:
	.byte	4                               ; 0x4
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	5                               ; 0x5
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	6                               ; 0x6
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	7                               ; 0x7
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
lCPI0_4:
	.byte	0                               ; 0x0
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	1                               ; 0x1
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	2                               ; 0x2
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	3                               ; 0x3
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main
	.p2align	2
_main:                                  ; @main
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	stp	d15, d14, [sp, #-160]!          ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	mov	w9, #4928                       ; =0x1340
Lloh0:
	adrp	x16, ___chkstk_darwin@GOTPAGE
Lloh1:
	ldr	x16, [x16, ___chkstk_darwin@GOTPAGEOFF]
	blr	x16
	sub	sp, sp, #1, lsl #12             ; =4096
	sub	sp, sp, #832
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	str	x1, [sp, #80]                   ; 8-byte Folded Spill
	mov	x19, x0
Lloh2:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh3:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh4:
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
Ltmp0:
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv
Ltmp1:
; %bb.1:
Ltmp2:
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv
Ltmp3:
; %bb.2:
Ltmp4:
	bl	__ZN15TESTQuarkChecks15CheckRoundTripsEv
Ltmp5:
; %bb.3:
Ltmp6:
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv
Ltmp7:
; %bb.4:
Ltmp8:
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv
Ltmp9:
; %bb.5:
	str	w19, [sp, #72]                  ; 4-byte Folded Spill
	mov	x19, #32557                     ; =0x7f2d
	movk	x19, #19605, lsl #16
	movk	x19, #62509, lsl #32
	movk	x19, #22609, lsl #48
	mov	w20, #10498                     ; =0x2902
	movk	w20, #309, lsl #16
Lloh5:
	adrp	x0, l_.str@PAGE
Lloh6:
	add	x0, x0, l_.str@PAGEOFF
	bl	_puts
	str	x20, [sp, #456]
	mov	w8, #1                          ; =0x1
	add	x9, sp, #456
	mov	w10, #10498                     ; =0x2902
	movk	w10, #309, lsl #16
LBB0_6:                                 ; =>This Inner Loop Header: Depth=1
	eor	x10, x10, x10, lsr #62
	madd	x10, x10, x19, x8
	str	x10, [x9, x8, lsl #3]
	add	x8, x8, #1
	cmp	x8, #312
	b.ne	LBB0_6
; %bb.7:
	mov	x19, #0                         ; =0x0
	mov	x27, #6633                      ; =0x19e9
	movk	x27, #43366, lsl #16
	movk	x27, #28506, lsl #32
	movk	x27, #46338, lsl #48
	mov	x28, #255086697644032           ; =0xe80000000000
	movk	x28, #7, lsl #48
	mov	x25, #131941395333120           ; =0x780000000000
	movk	x25, #6, lsl #48
	str	xzr, [sp, #2952]
	b	LBB0_9
LBB0_8:                                 ;   in Loop: Header=BB0_9 Depth=1
	add	x19, x19, #4
	cmp	x19, #24
	b.eq	LBB0_170
LBB0_9:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_16 Depth 2
                                        ;     Child Loop BB0_20 Depth 2
                                        ;       Child Loop BB0_27 Depth 3
                                        ;         Child Loop BB0_29 Depth 4
                                        ;       Child Loop BB0_35 Depth 3
                                        ;         Child Loop BB0_37 Depth 4
                                        ;       Child Loop BB0_51 Depth 3
                                        ;         Child Loop BB0_53 Depth 4
                                        ;       Child Loop BB0_59 Depth 3
                                        ;         Child Loop BB0_61 Depth 4
                                        ;       Child Loop BB0_69 Depth 3
                                        ;         Child Loop BB0_71 Depth 4
                                        ;       Child Loop BB0_75 Depth 3
                                        ;         Child Loop BB0_77 Depth 4
                                        ;       Child Loop BB0_147 Depth 3
                                        ;         Child Loop BB0_149 Depth 4
                                        ;       Child Loop BB0_153 Depth 3
                                        ;         Child Loop BB0_155 Depth 4
                                        ;       Child Loop BB0_95 Depth 3
                                        ;         Child Loop BB0_97 Depth 4
                                        ;       Child Loop BB0_100 Depth 3
                                        ;         Child Loop BB0_102 Depth 4
                                        ;       Child Loop BB0_106 Depth 3
                                        ;         Child Loop BB0_108 Depth 4
                                        ;       Child Loop BB0_112 Depth 3
                                        ;         Child Loop BB0_114 Depth 4
                                        ;       Child Loop BB0_117 Depth 3
                                        ;         Child Loop BB0_119 Depth 4
                                        ;       Child Loop BB0_123 Depth 3
                                        ;         Child Loop BB0_125 Depth 4
                                        ;       Child Loop BB0_128 Depth 3
                                        ;         Child Loop BB0_130 Depth 4
                                        ;       Child Loop BB0_132 Depth 3
                                        ;       Child Loop BB0_136 Depth 3
                                        ;         Child Loop BB0_138 Depth 4
                                        ;       Child Loop BB0_141 Depth 3
                                        ;         Child Loop BB0_143 Depth 4
Lloh7:
	adrp	x8, l_constinit.36@PAGE
Lloh8:
	add	x8, x8, l_constinit.36@PAGEOFF
	ldr	w26, [x8, x19]
	str	x19, [sp, #96]                  ; 8-byte Folded Spill
	cbz	w26, LBB0_18
; %bb.10:                               ;   in Loop: Header=BB0_9 Depth=1
Ltmp11:
	mov	x0, x26
	bl	__Znwm
Ltmp12:
; %bb.11:                               ;   in Loop: Header=BB0_9 Depth=1
	mov	x20, x0
	mov	x1, x26
	bl	_bzero
Ltmp14:
	mov	x0, x26
	bl	__Znwm
Ltmp15:
; %bb.12:                               ;   in Loop: Header=BB0_9 Depth=1
	mov	x21, x0
	mov	x1, x26
	bl	_bzero
Ltmp17:
	mov	x0, x26
	bl	__Znwm
Ltmp18:
; %bb.13:                               ;   in Loop: Header=BB0_9 Depth=1
	mov	x22, x0
	mov	x1, x26
	bl	_bzero
Ltmp20:
	mov	x0, x26
	bl	__Znwm
Ltmp21:
; %bb.14:                               ;   in Loop: Header=BB0_9 Depth=1
	mov	x24, x0
	mov	x1, x26
	bl	_bzero
Ltmp23:
	mov	x0, x26
	bl	__Znwm
Ltmp24:
; %bb.15:                               ;   in Loop: Header=BB0_9 Depth=1
	mov	x23, x0
	add	x19, x20, x26
	add	x8, x22, x26
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
	mov	x1, x26
	bl	_bzero
	mov	x9, #0                          ; =0x0
	ldr	x8, [sp, #2952]
	mov	x15, #6148914691236517205       ; =0x5555555555555555
	and	x15, x15, #0xfffffffff
	mov	x16, #3361                      ; =0xd21
	movk	x16, #8402, lsl #16
	movk	x16, #53773, lsl #32
	movk	x16, #3360, lsl #48
	mov	w17, #312                       ; =0x138
	add	x0, sp, #456
LBB0_16:                                ;   Parent Loop BB0_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x10, x8
	add	x8, x8, #1
	lsr	x11, x8, #3
	umulh	x11, x11, x16
	lsr	x11, x11, #1
	msub	x8, x11, x17, x8
	ldr	x11, [x0, x10, lsl #3]
	and	x11, x11, #0xffffffff80000000
	ldr	x12, [x0, x8, lsl #3]
	and	x13, x12, #0x7ffffffe
	orr	x11, x13, x11
	add	x13, x10, #156
	lsr	x14, x13, #3
	umulh	x14, x14, x16
	lsr	x14, x14, #1
	msub	x13, x14, x17, x13
	ldr	x13, [x0, x13, lsl #3]
	tst	w12, #0x1
	csel	x12, x27, xzr, ne
	eor	x12, x12, x13
	eor	x11, x12, x11, lsr #1
	str	x11, [x0, x10, lsl #3]
	and	x10, x15, x11, lsr #29
	eor	x10, x10, x11
	and	x12, x25, x10, lsl #17
	and	x13, x28, x10, lsl #37
	eor	x12, x12, x13
	eor	x11, x12, x11
	lsr	x11, x11, #43
	eor	w10, w11, w10
	strb	w10, [x20, x9]
	add	x9, x9, #1
	cmp	x26, x9
	b.ne	LBB0_16
; %bb.17:                               ;   in Loop: Header=BB0_9 Depth=1
	add	x28, x24, x26
	add	x9, x23, x26
	mov	x10, x20
	ldr	x13, [sp, #272]                 ; 8-byte Folded Reload
	b	LBB0_19
LBB0_18:                                ;   in Loop: Header=BB0_9 Depth=1
	mov	x19, #0                         ; =0x0
	mov	x10, #0                         ; =0x0
	mov	x9, #0                          ; =0x0
	mov	x23, #0                         ; =0x0
	mov	x13, #0                         ; =0x0
	mov	x22, #0                         ; =0x0
	mov	x20, #0                         ; =0x0
	mov	x21, #0                         ; =0x0
	mov	x24, #0                         ; =0x0
	mov	x28, #0                         ; =0x0
	ldr	x8, [sp, #2952]
LBB0_19:                                ;   in Loop: Header=BB0_9 Depth=1
	mov	x12, #0                         ; =0x0
	str	x8, [sp, #2952]
	lsr	x8, x26, #5
	str	x8, [sp, #256]                  ; 8-byte Folded Spill
	sub	x8, x9, x23
	str	x8, [sp, #144]                  ; 8-byte Folded Spill
	sub	x8, x19, x10
	str	x8, [sp, #192]                  ; 8-byte Folded Spill
	sub	x8, x13, x22
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
	add	x8, x20, x8
	str	x8, [sp, #128]                  ; 8-byte Folded Spill
	sub	x8, x19, x8
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
	str	x28, [sp, #208]                 ; 8-byte Folded Spill
	str	x24, [sp, #88]                  ; 8-byte Folded Spill
	str	x22, [sp, #160]                 ; 8-byte Folded Spill
LBB0_20:                                ;   Parent Loop BB0_9 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_27 Depth 3
                                        ;         Child Loop BB0_29 Depth 4
                                        ;       Child Loop BB0_35 Depth 3
                                        ;         Child Loop BB0_37 Depth 4
                                        ;       Child Loop BB0_51 Depth 3
                                        ;         Child Loop BB0_53 Depth 4
                                        ;       Child Loop BB0_59 Depth 3
                                        ;         Child Loop BB0_61 Depth 4
                                        ;       Child Loop BB0_69 Depth 3
                                        ;         Child Loop BB0_71 Depth 4
                                        ;       Child Loop BB0_75 Depth 3
                                        ;         Child Loop BB0_77 Depth 4
                                        ;       Child Loop BB0_147 Depth 3
                                        ;         Child Loop BB0_149 Depth 4
                                        ;       Child Loop BB0_153 Depth 3
                                        ;         Child Loop BB0_155 Depth 4
                                        ;       Child Loop BB0_95 Depth 3
                                        ;         Child Loop BB0_97 Depth 4
                                        ;       Child Loop BB0_100 Depth 3
                                        ;         Child Loop BB0_102 Depth 4
                                        ;       Child Loop BB0_106 Depth 3
                                        ;         Child Loop BB0_108 Depth 4
                                        ;       Child Loop BB0_112 Depth 3
                                        ;         Child Loop BB0_114 Depth 4
                                        ;       Child Loop BB0_117 Depth 3
                                        ;         Child Loop BB0_119 Depth 4
                                        ;       Child Loop BB0_123 Depth 3
                                        ;         Child Loop BB0_125 Depth 4
                                        ;       Child Loop BB0_128 Depth 3
                                        ;         Child Loop BB0_130 Depth 4
                                        ;       Child Loop BB0_132 Depth 3
                                        ;       Child Loop BB0_136 Depth 3
                                        ;         Child Loop BB0_138 Depth 4
                                        ;       Child Loop BB0_141 Depth 3
                                        ;         Child Loop BB0_143 Depth 4
Lloh9:
	adrp	x8, l_constinit.37@PAGE
Lloh10:
	add	x8, x8, l_constinit.37@PAGEOFF
	str	x12, [sp, #176]                 ; 8-byte Folded Spill
	add	x8, x8, x12
	ldp	x27, x25, [x8]
Ltmp26:
	add	x0, sp, #2960
	mov	x1, x27
	mov	x2, x25
	bl	__ZN13TESTQuarkHighC1Emm
Ltmp27:
; %bb.21:                               ;   in Loop: Header=BB0_20 Depth=2
Ltmp29:
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	mov	x1, x27
	mov	x2, x25
	bl	__ZN12TESTQuarkLowC1Emm
Ltmp30:
; %bb.22:                               ;   in Loop: Header=BB0_20 Depth=2
Ltmp31:
	add	x0, sp, #2960
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	x3, x22
	mov	x4, x26
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp32:
; %bb.23:                               ;   in Loop: Header=BB0_20 Depth=2
	tbz	w0, #0, LBB0_420
; %bb.24:                               ;   in Loop: Header=BB0_20 Depth=2
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	udiv	x9, x27, x8
	str	x9, [sp, #224]                  ; 8-byte Folded Spill
	udiv	x8, x25, x8
	str	x8, [sp, #240]                  ; 8-byte Folded Spill
	ldr	x19, [sp, #144]                 ; 8-byte Folded Reload
	cbz	w26, LBB0_30
; %bb.25:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	ldr	x10, [sp, #256]                 ; 8-byte Folded Reload
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	msub	x9, x9, x10, x27
	lsl	x9, x9, #5
	ldr	x11, [sp, #240]                 ; 8-byte Folded Reload
	msub	x10, x11, x10, x25
	lsl	x10, x10, #5
	b	LBB0_27
LBB0_26:                                ;   in Loop: Header=BB0_27 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_30
LBB0_27:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_29 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	movi.16b	v3, #15
	cbz	x11, LBB0_26
; %bb.28:                               ;   in Loop: Header=BB0_27 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x20, x8
	add	x14, x20, x9
	add	x15, x20, x10
	add	x16, x24, x8
LBB0_29:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_27 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	mov.16b	v2, v0
	usra.16b	v2, v1, #4
	bit.16b	v0, v2, v3
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_29
	b	LBB0_26
LBB0_30:                                ;   in Loop: Header=BB0_20 Depth=2
	sub	x8, x28, x24
	ldr	x2, [sp, #272]                  ; 8-byte Folded Reload
	cmp	x8, x2
	b.ne	LBB0_410
; %bb.31:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x22
	bl	_memcmp
	cbnz	w0, LBB0_410
; %bb.32:                               ;   in Loop: Header=BB0_20 Depth=2
	cbz	w26, LBB0_38
; %bb.33:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	ldr	x10, [sp, #256]                 ; 8-byte Folded Reload
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	msub	x9, x9, x10, x27
	lsl	x9, x9, #5
	ldr	x11, [sp, #240]                 ; 8-byte Folded Reload
	msub	x10, x11, x10, x25
	lsl	x10, x10, #5
	b	LBB0_35
LBB0_34:                                ;   in Loop: Header=BB0_35 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_38
LBB0_35:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_37 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	movi.16b	v3, #15
	cbz	x11, LBB0_34
; %bb.36:                               ;   in Loop: Header=BB0_35 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x24, x8
	add	x14, x24, x9
	add	x15, x24, x10
	add	x16, x23, x8
LBB0_37:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_35 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v0, v1
	bit.16b	v0, v1, v3
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_37
	b	LBB0_34
LBB0_38:                                ;   in Loop: Header=BB0_20 Depth=2
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	cmp	x19, x8
	b.ne	LBB0_417
; %bb.39:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x23
	mov	x1, x20
	mov	x2, x19
	bl	_memcmp
	cbnz	w0, LBB0_418
; %bb.40:                               ;   in Loop: Header=BB0_20 Depth=2
	ldr	x10, [sp, #208]                 ; 8-byte Folded Reload
	sub	x8, x10, x24
	cmp	x19, x8
	b.ls	LBB0_46
; %bb.41:                               ;   in Loop: Header=BB0_20 Depth=2
	cbz	x24, LBB0_43
; %bb.42:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	bl	__ZdlPv
	mov	x10, #0                         ; =0x0
LBB0_43:                                ;   in Loop: Header=BB0_20 Depth=2
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	tbnz	x8, #63, LBB0_422
; %bb.44:                               ;   in Loop: Header=BB0_20 Depth=2
	lsl	x8, x10, #1
	cmp	x8, x19
	csel	x8, x8, x19, hi
	mov	x9, #4611686018427387903        ; =0x3fffffffffffffff
	cmp	x10, x9
	mov	x9, #9223372036854775807        ; =0x7fffffffffffffff
	csel	x19, x8, x9, lo
Ltmp46:
	mov	x24, #0                         ; =0x0
	mov	x0, x19
	bl	__Znwm
Ltmp47:
; %bb.45:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x28, x0
	add	x8, x0, x19
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
	mov	x1, x20
	ldr	x19, [sp, #144]                 ; 8-byte Folded Reload
	mov	x2, x19
	bl	_memcpy
	add	x8, x28, x19
	mov	x24, x28
	ldr	x28, [sp, #272]                 ; 8-byte Folded Reload
	cbnz	w26, LBB0_49
	b	LBB0_54
LBB0_46:                                ;   in Loop: Header=BB0_20 Depth=2
	ldr	x2, [sp, #272]                  ; 8-byte Folded Reload
	mov	x0, x24
	mov	x1, x20
	cmp	x19, x2
	b.ls	LBB0_48
; %bb.47:                               ;   in Loop: Header=BB0_20 Depth=2
	bl	_memmove
	mov	x0, x28
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov	x22, x27
	mov	x27, x25
	ldr	x25, [sp, #112]                 ; 8-byte Folded Reload
	mov	x2, x25
	bl	_memmove
	add	x8, x28, x25
	mov	x25, x27
	mov	x27, x22
	ldr	x22, [sp, #160]                 ; 8-byte Folded Reload
	ldr	x28, [sp, #272]                 ; 8-byte Folded Reload
	cbnz	w26, LBB0_49
	b	LBB0_54
LBB0_48:                                ;   in Loop: Header=BB0_20 Depth=2
	mov	x2, x19
	bl	_memmove
	add	x8, x24, x19
	ldr	x28, [sp, #272]                 ; 8-byte Folded Reload
	cbz	w26, LBB0_54
LBB0_49:                                ;   in Loop: Header=BB0_20 Depth=2
	mov	x9, #0                          ; =0x0
	ldr	x11, [sp, #256]                 ; 8-byte Folded Reload
	ldr	x10, [sp, #224]                 ; 8-byte Folded Reload
	msub	x10, x10, x11, x27
	lsl	x10, x10, #5
	ldr	x12, [sp, #240]                 ; 8-byte Folded Reload
	msub	x11, x12, x11, x25
	lsl	x11, x11, #5
	b	LBB0_51
LBB0_50:                                ;   in Loop: Header=BB0_51 Depth=3
	add	x10, x12, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x11, x12, x11
	cmp	x11, x26
	csel	x11, xzr, x11, eq
	add	x9, x12, x9
	cmp	x9, x26
	b.hs	LBB0_54
LBB0_51:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_53 Depth 4
	sub	x12, x26, x9
	sub	x13, x26, x10
	cmp	x13, x12
	csel	x12, x13, x12, lo
	sub	x13, x26, x11
	cmp	x13, x12
	csel	x12, x13, x12, lo
	movi.16b	v3, #15
	cbz	x12, LBB0_50
; %bb.52:                               ;   in Loop: Header=BB0_51 Depth=3
	mov	x13, #0                         ; =0x0
	add	x14, x24, x9
	add	x15, x24, x10
	add	x16, x24, x11
LBB0_53:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_51 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x14, x13]
	ldr	q1, [x15, x13]
	ldr	q2, [x16, x13]
	eor.16b	v1, v2, v1
	mov.16b	v2, v0
	usra.16b	v2, v1, #4
	bit.16b	v0, v2, v3
	str	q0, [x14, x13]
	add	x13, x13, #16
	cmp	x13, x12
	b.lo	LBB0_53
	b	LBB0_50
LBB0_54:                                ;   in Loop: Header=BB0_20 Depth=2
	sub	x8, x8, x24
	cmp	x8, x28
	b.ne	LBB0_411
; %bb.55:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x22
	mov	x2, x28
	bl	_memcmp
	cbnz	w0, LBB0_411
; %bb.56:                               ;   in Loop: Header=BB0_20 Depth=2
	cbz	w26, LBB0_62
; %bb.57:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	ldr	x10, [sp, #256]                 ; 8-byte Folded Reload
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	msub	x9, x9, x10, x27
	lsl	x9, x9, #5
	ldr	x11, [sp, #240]                 ; 8-byte Folded Reload
	msub	x10, x11, x10, x25
	lsl	x10, x10, #5
	b	LBB0_59
LBB0_58:                                ;   in Loop: Header=BB0_59 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_62
LBB0_59:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_61 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	movi.16b	v3, #15
	cbz	x11, LBB0_58
; %bb.60:                               ;   in Loop: Header=BB0_59 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x24, x8
	add	x14, x24, x9
	add	x15, x24, x10
LBB0_61:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_59 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v0, v1
	bit.16b	v0, v1, v3
	str	q0, [x13, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_61
	b	LBB0_58
LBB0_62:                                ;   in Loop: Header=BB0_20 Depth=2
	cmp	x28, x19
	b.ne	LBB0_412
; %bb.63:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x20
	mov	x2, x28
	bl	_memcmp
	cbnz	w0, LBB0_412
; %bb.64:                               ;   in Loop: Header=BB0_20 Depth=2
Ltmp54:
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	x3, x22
	mov	x4, x26
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp55:
; %bb.65:                               ;   in Loop: Header=BB0_20 Depth=2
	tbz	w0, #0, LBB0_413
; %bb.66:                               ;   in Loop: Header=BB0_20 Depth=2
	cbz	w26, LBB0_78
; %bb.67:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	ldr	x10, [sp, #256]                 ; 8-byte Folded Reload
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	msub	x9, x9, x10, x27
	lsl	x19, x9, #5
	ldr	x9, [sp, #240]                  ; 8-byte Folded Reload
	msub	x9, x9, x10, x25
	lsl	x28, x9, #5
	mov	x9, x19
	mov	x10, x28
	b	LBB0_69
LBB0_68:                                ;   in Loop: Header=BB0_69 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_72
LBB0_69:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_71 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_68
; %bb.70:                               ;   in Loop: Header=BB0_69 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x20, x8
	add	x14, x20, x9
	add	x15, x20, x10
	add	x16, x24, x8
LBB0_71:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_69 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_71
	b	LBB0_68
LBB0_72:                                ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x22
	ldr	x2, [sp, #272]                  ; 8-byte Folded Reload
	bl	_memcmp
	cbnz	w0, LBB0_414
; %bb.73:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	b	LBB0_75
LBB0_74:                                ;   in Loop: Header=BB0_75 Depth=3
	add	x10, x9, x19
	cmp	x10, x26
	csel	x19, xzr, x10, eq
	add	x10, x9, x28
	cmp	x10, x26
	csel	x28, xzr, x10, eq
	add	x8, x9, x8
	cmp	x8, x26
	b.hs	LBB0_79
LBB0_75:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_77 Depth 4
	sub	x9, x26, x8
	sub	x10, x26, x19
	cmp	x10, x9
	csel	x9, x10, x9, lo
	sub	x10, x26, x28
	cmp	x10, x9
	csel	x9, x10, x9, lo
	cbz	x9, LBB0_74
; %bb.76:                               ;   in Loop: Header=BB0_75 Depth=3
	mov	x10, #0                         ; =0x0
	add	x11, x24, x8
	add	x12, x24, x19
	add	x13, x24, x28
	add	x14, x23, x8
LBB0_77:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_75 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x11, x10]
	ldr	q1, [x12, x10]
	ldr	q2, [x13, x10]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x14, x10]
	add	x10, x10, #16
	cmp	x10, x9
	b.lo	LBB0_77
	b	LBB0_74
LBB0_78:                                ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x22
	ldr	x2, [sp, #272]                  ; 8-byte Folded Reload
	bl	_memcmp
	cbnz	w0, LBB0_414
LBB0_79:                                ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x23
	mov	x1, x20
	ldr	x19, [sp, #272]                 ; 8-byte Folded Reload
	mov	x2, x19
	bl	_memcmp
	cbnz	w0, LBB0_415
; %bb.80:                               ;   in Loop: Header=BB0_20 Depth=2
	ldr	x10, [sp, #208]                 ; 8-byte Folded Reload
	sub	x8, x10, x24
	cmp	x19, x8
	b.ls	LBB0_144
; %bb.81:                               ;   in Loop: Header=BB0_20 Depth=2
	cbz	x24, LBB0_83
; %bb.82:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	bl	__ZdlPv
	mov	x10, #0                         ; =0x0
LBB0_83:                                ;   in Loop: Header=BB0_20 Depth=2
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	tbnz	x8, #63, LBB0_422
; %bb.84:                               ;   in Loop: Header=BB0_20 Depth=2
	lsl	x8, x10, #1
	cmp	x8, x19
	csel	x8, x8, x19, hi
	mov	x9, #4611686018427387903        ; =0x3fffffffffffffff
	cmp	x10, x9
	mov	x9, #9223372036854775807        ; =0x7fffffffffffffff
	csel	x19, x8, x9, lo
Ltmp67:
	mov	x24, #0                         ; =0x0
	mov	x0, x19
	bl	__Znwm
Ltmp68:
; %bb.85:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x28, x0
	add	x8, x0, x19
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
	mov	x1, x20
	ldr	x19, [sp, #272]                 ; 8-byte Folded Reload
	mov	x2, x19
	bl	_memcpy
	mov	x24, x28
	cbnz	w26, LBB0_145
LBB0_86:                                ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x22
	mov	x2, x19
	bl	_memcmp
	cbnz	w0, LBB0_425
LBB0_87:                                ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x20
	ldr	x2, [sp, #272]                  ; 8-byte Folded Reload
	bl	_memcmp
	cbnz	w0, LBB0_424
; %bb.88:                               ;   in Loop: Header=BB0_20 Depth=2
Ltmp75:
	add	x0, sp, #2960
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	x3, x21
	mov	x4, x26
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp76:
; %bb.89:                               ;   in Loop: Header=BB0_20 Depth=2
	tbz	w0, #0, LBB0_423
; %bb.90:                               ;   in Loop: Header=BB0_20 Depth=2
Ltmp80:
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	mov	x3, x22
	mov	x4, x26
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp81:
; %bb.91:                               ;   in Loop: Header=BB0_20 Depth=2
	tbz	w0, #0, LBB0_426
; %bb.92:                               ;   in Loop: Header=BB0_20 Depth=2
	cbz	w26, LBB0_156
; %bb.93:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	ldr	x9, [sp, #256]                  ; 8-byte Folded Reload
	ldr	x10, [sp, #224]                 ; 8-byte Folded Reload
	msub	x28, x10, x9, x27
	lsl	x27, x28, #5
	ldr	x10, [sp, #240]                 ; 8-byte Folded Reload
	msub	x22, x10, x9, x25
	lsl	x25, x22, #5
	mov	x9, x27
	mov	x10, x25
	b	LBB0_95
LBB0_94:                                ;   in Loop: Header=BB0_95 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_98
LBB0_95:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_97 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	movi.16b	v3, #15
	cbz	x11, LBB0_94
; %bb.96:                               ;   in Loop: Header=BB0_95 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x20, x8
	add	x14, x20, x9
	add	x15, x20, x10
	add	x16, x21, x8
LBB0_97:                                ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_95 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	mov.16b	v2, v0
	usra.16b	v2, v1, #4
	bit.16b	v0, v2, v3
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_97
	b	LBB0_94
LBB0_98:                                ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x9, x27
	mov	x10, x25
	b	LBB0_100
LBB0_99:                                ;   in Loop: Header=BB0_100 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_103
LBB0_100:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_102 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_99
; %bb.101:                              ;   in Loop: Header=BB0_100 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x21, x8
	add	x14, x21, x9
	add	x15, x21, x10
	add	x16, x24, x8
LBB0_102:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_100 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_102
	b	LBB0_99
LBB0_103:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	ldr	x19, [sp, #272]                 ; 8-byte Folded Reload
	mov	x2, x19
	bl	_memcmp
	cbnz	w0, LBB0_429
; %bb.104:                              ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	lsl	w9, w28, #1
	ldr	x13, [sp, #256]                 ; 8-byte Folded Reload
	udiv	w10, w9, w13
	msub	w9, w10, w13, w9
	add	w10, w22, w28
	udiv	w11, w10, w13
	msub	w10, w11, w13, w10
	lsl	w11, w22, #1
	udiv	w12, w11, w13
	msub	w11, w12, w13, w11
	lsl	w9, w9, #5
	lsl	w10, w10, #5
	lsl	w11, w11, #5
	mov	x12, x25
	mov	x13, x27
	ldr	x22, [sp, #160]                 ; 8-byte Folded Reload
	b	LBB0_106
LBB0_105:                               ;   in Loop: Header=BB0_106 Depth=3
	add	x13, x14, x13
	cmp	x13, x26
	csel	x13, xzr, x13, eq
	add	x12, x14, x12
	cmp	x12, x26
	csel	x12, xzr, x12, eq
	add	x9, x14, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x14, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x11, x14, x11
	cmp	x11, x26
	csel	x11, xzr, x11, eq
	add	x8, x14, x8
	cmp	x8, x26
	b.hs	LBB0_109
LBB0_106:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_108 Depth 4
	sub	x14, x26, x8
	sub	x15, x26, x13
	cmp	x15, x14
	csel	x14, x15, x14, lo
	sub	x15, x26, x12
	cmp	x15, x14
	csel	x14, x15, x14, lo
	sub	x15, x26, x9
	cmp	x15, x14
	csel	x14, x15, x14, lo
	sub	x15, x26, x10
	cmp	x15, x14
	csel	x14, x15, x14, lo
	sub	x15, x26, x11
	cmp	x15, x14
	csel	x14, x15, x14, lo
	movi.16b	v16, #15
	cbz	x14, LBB0_105
; %bb.107:                              ;   in Loop: Header=BB0_106 Depth=3
	mov	x15, #0                         ; =0x0
	add	x16, x20, x8
	add	x17, x20, x13
	add	x0, x20, x12
	add	x1, x20, x9
	add	x2, x20, x10
	add	x3, x20, x11
	add	x4, x24, x8
LBB0_108:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_106 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x16, x15]
	ldr	q1, [x17, x15]
	ldr	q2, [x0, x15]
	ldr	q3, [x1, x15]
	ldr	q4, [x2, x15]
	ldr	q5, [x3, x15]
	eor.16b	v6, v2, v1
	mov.16b	v7, v0
	usra.16b	v7, v6, #4
	bit.16b	v0, v7, v16
	eor.16b	v3, v4, v3
	usra.16b	v1, v3, #4
	eor.16b	v3, v5, v4
	usra.16b	v2, v3, #4
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v0, v1
	str	q0, [x4, x15]
	add	x15, x15, #16
	cmp	x15, x14
	b.lo	LBB0_108
	b	LBB0_105
LBB0_109:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x22
	mov	x2, x19
	bl	_memcmp
	cbnz	w0, LBB0_431
; %bb.110:                              ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x9, x27
	mov	x10, x25
	b	LBB0_112
LBB0_111:                               ;   in Loop: Header=BB0_112 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_115
LBB0_112:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_114 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_111
; %bb.113:                              ;   in Loop: Header=BB0_112 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x24, x8
	add	x14, x24, x9
	add	x15, x24, x10
	add	x16, x21, x8
LBB0_114:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_112 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_114
	b	LBB0_111
LBB0_115:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x9, x27
	mov	x10, x25
	b	LBB0_117
LBB0_116:                               ;   in Loop: Header=BB0_117 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_120
LBB0_117:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_119 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	movi.16b	v3, #15
	cbz	x11, LBB0_116
; %bb.118:                              ;   in Loop: Header=BB0_117 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x21, x8
	add	x14, x21, x9
	add	x15, x21, x10
	add	x16, x23, x8
LBB0_119:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_117 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v0, v1
	bit.16b	v0, v1, v3
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_119
	b	LBB0_116
LBB0_120:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x23
	mov	x1, x20
	mov	x2, x19
	bl	_memcmp
	cbnz	w0, LBB0_427
; %bb.121:                              ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x9, x27
	mov	x10, x25
	b	LBB0_123
LBB0_122:                               ;   in Loop: Header=BB0_123 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_126
LBB0_123:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_125 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	movi.16b	v3, #15
	cbz	x11, LBB0_122
; %bb.124:                              ;   in Loop: Header=BB0_123 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x20, x8
	add	x14, x20, x9
	add	x15, x20, x10
	add	x16, x21, x8
LBB0_125:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_123 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	mov.16b	v2, v0
	usra.16b	v2, v1, #4
	bit.16b	v0, v2, v3
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_125
	b	LBB0_122
LBB0_126:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x9, x27
	mov	x10, x25
	b	LBB0_128
LBB0_127:                               ;   in Loop: Header=BB0_128 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_131
LBB0_128:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_130 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_127
; %bb.129:                              ;   in Loop: Header=BB0_128 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x21, x8
	add	x14, x21, x9
	add	x15, x21, x10
	add	x16, x24, x8
LBB0_130:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_128 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	rbit.16b	v0, v0
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_130
	b	LBB0_127
LBB0_131:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
LBB0_132:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldrb	w9, [x24, x8]
	ldrb	w10, [x22, x8]
	rbit	w10, w10
	cmp	w9, w10, lsr #24
	b.ne	LBB0_408
; %bb.133:                              ;   in Loop: Header=BB0_132 Depth=3
	rbit	w9, w9
	lsr	w9, w9, #24
	strb	w9, [x23, x8]
	add	x8, x8, #1
	cmp	x26, x8
	b.ne	LBB0_132
; %bb.134:                              ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x9, x27
	mov	x10, x25
	b	LBB0_136
LBB0_135:                               ;   in Loop: Header=BB0_136 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_139
LBB0_136:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_138 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_135
; %bb.137:                              ;   in Loop: Header=BB0_136 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x23, x8
	add	x14, x23, x9
	add	x15, x23, x10
	add	x16, x21, x8
LBB0_138:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_136 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_138
	b	LBB0_135
LBB0_139:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	b	LBB0_141
LBB0_140:                               ;   in Loop: Header=BB0_141 Depth=3
	add	x10, x9, x27
	cmp	x10, x26
	csel	x27, xzr, x10, eq
	add	x10, x9, x25
	cmp	x10, x26
	csel	x25, xzr, x10, eq
	add	x8, x9, x8
	cmp	x8, x26
	b.hs	LBB0_158
LBB0_141:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_143 Depth 4
	sub	x9, x26, x8
	sub	x10, x26, x27
	cmp	x10, x9
	csel	x9, x10, x9, lo
	sub	x10, x26, x25
	cmp	x10, x9
	csel	x9, x10, x9, lo
	movi.16b	v3, #15
	cbz	x9, LBB0_140
; %bb.142:                              ;   in Loop: Header=BB0_141 Depth=3
	mov	x10, #0                         ; =0x0
	add	x11, x21, x8
	add	x12, x21, x27
	add	x13, x21, x25
	add	x14, x23, x8
LBB0_143:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_141 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x11, x10]
	ldr	q1, [x12, x10]
	ldr	q2, [x13, x10]
	eor.16b	v1, v2, v1
	ushr.16b	v1, v1, #4
	sub.16b	v1, v0, v1
	bit.16b	v0, v1, v3
	str	q0, [x14, x10]
	add	x10, x10, #16
	cmp	x10, x9
	b.lo	LBB0_143
	b	LBB0_140
LBB0_144:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x20
	mov	x2, x19
	bl	_memmove
	cbz	w26, LBB0_86
LBB0_145:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	ldr	x10, [sp, #256]                 ; 8-byte Folded Reload
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	msub	x9, x9, x10, x27
	lsl	x19, x9, #5
	ldr	x9, [sp, #240]                  ; 8-byte Folded Reload
	msub	x9, x9, x10, x25
	lsl	x28, x9, #5
	mov	x9, x19
	mov	x10, x28
	b	LBB0_147
LBB0_146:                               ;   in Loop: Header=BB0_147 Depth=3
	add	x9, x11, x9
	cmp	x9, x26
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, x26
	csel	x10, xzr, x10, eq
	add	x8, x11, x8
	cmp	x8, x26
	b.hs	LBB0_150
LBB0_147:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_149 Depth 4
	sub	x11, x26, x8
	sub	x12, x26, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x26, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_146
; %bb.148:                              ;   in Loop: Header=BB0_147 Depth=3
	mov	x12, #0                         ; =0x0
	add	x13, x24, x8
	add	x14, x24, x9
	add	x15, x24, x10
LBB0_149:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_147 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x13, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_149
	b	LBB0_146
LBB0_150:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x22
	ldr	x2, [sp, #272]                  ; 8-byte Folded Reload
	bl	_memcmp
	cbnz	w0, LBB0_425
; %bb.151:                              ;   in Loop: Header=BB0_20 Depth=2
	mov	x8, #0                          ; =0x0
	b	LBB0_153
LBB0_152:                               ;   in Loop: Header=BB0_153 Depth=3
	add	x10, x9, x19
	cmp	x10, x26
	csel	x19, xzr, x10, eq
	add	x10, x9, x28
	cmp	x10, x26
	csel	x28, xzr, x10, eq
	add	x8, x9, x8
	cmp	x8, x26
	b.hs	LBB0_87
LBB0_153:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_155 Depth 4
	sub	x9, x26, x8
	sub	x10, x26, x19
	cmp	x10, x9
	csel	x9, x10, x9, lo
	sub	x10, x26, x28
	cmp	x10, x9
	csel	x9, x10, x9, lo
	cbz	x9, LBB0_152
; %bb.154:                              ;   in Loop: Header=BB0_153 Depth=3
	mov	x10, #0                         ; =0x0
	add	x11, x24, x8
	add	x12, x24, x19
	add	x13, x24, x28
LBB0_155:                               ;   Parent Loop BB0_9 Depth=1
                                        ;     Parent Loop BB0_20 Depth=2
                                        ;       Parent Loop BB0_153 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	q0, [x11, x10]
	ldr	q1, [x12, x10]
	ldr	q2, [x13, x10]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	sub.16b	v0, v0, v1
	str	q0, [x11, x10]
	add	x10, x10, #16
	cmp	x10, x9
	b.lo	LBB0_155
	b	LBB0_152
LBB0_156:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x24
	mov	x1, x22
	ldr	x19, [sp, #272]                 ; 8-byte Folded Reload
	mov	x2, x19
	bl	_memcmp
	cbnz	w0, LBB0_429
; %bb.157:                              ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x23
	mov	x1, x20
	mov	x2, x19
	bl	_memcmp
	ldr	x22, [sp, #160]                 ; 8-byte Folded Reload
	cbnz	w0, LBB0_427
LBB0_158:                               ;   in Loop: Header=BB0_20 Depth=2
	mov	x0, x23
	mov	x1, x20
	mov	x2, x19
	bl	_memcmp
	cbnz	w0, LBB0_428
; %bb.159:                              ;   in Loop: Header=BB0_20 Depth=2
	add	x28, x24, x19
	ldr	x12, [sp, #176]                 ; 8-byte Folded Reload
	add	x12, x12, #16
	cmp	x12, #80
	b.ne	LBB0_20
; %bb.160:                              ;   in Loop: Header=BB0_9 Depth=1
	cbz	x23, LBB0_162
; %bb.161:                              ;   in Loop: Header=BB0_9 Depth=1
	mov	x0, x23
	bl	__ZdlPv
LBB0_162:                               ;   in Loop: Header=BB0_9 Depth=1
	add	x23, sp, #456
	mov	x27, #6633                      ; =0x19e9
	movk	x27, #43366, lsl #16
	movk	x27, #28506, lsl #32
	movk	x27, #46338, lsl #48
	mov	x28, #255086697644032           ; =0xe80000000000
	movk	x28, #7, lsl #48
	mov	x25, #131941395333120           ; =0x780000000000
	movk	x25, #6, lsl #48
	cbz	x24, LBB0_164
; %bb.163:                              ;   in Loop: Header=BB0_9 Depth=1
	mov	x0, x24
	bl	__ZdlPv
LBB0_164:                               ;   in Loop: Header=BB0_9 Depth=1
	cbz	x22, LBB0_166
; %bb.165:                              ;   in Loop: Header=BB0_9 Depth=1
	mov	x0, x22
	bl	__ZdlPv
LBB0_166:                               ;   in Loop: Header=BB0_9 Depth=1
	ldr	x19, [sp, #96]                  ; 8-byte Folded Reload
	cbz	x21, LBB0_168
; %bb.167:                              ;   in Loop: Header=BB0_9 Depth=1
	mov	x0, x21
	bl	__ZdlPv
LBB0_168:                               ;   in Loop: Header=BB0_9 Depth=1
	cbz	x20, LBB0_8
; %bb.169:                              ;   in Loop: Header=BB0_9 Depth=1
	mov	x0, x20
	bl	__ZdlPv
	b	LBB0_8
LBB0_170:
Lloh11:
	adrp	x0, l_.str.1@PAGE
Lloh12:
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_puts
	ldr	w8, [sp, #72]                   ; 4-byte Folded Reload
	cmp	w8, #3
	b.eq	LBB0_175
; %bb.171:
	cmp	w8, #2
	b.ne	LBB0_404
; %bb.172:
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x19, [x8, #8]
	mov	x0, x19
	bl	_strlen
	mov	x8, #-10                        ; =0xfffffffffffffff6
	movk	x8, #32767, lsl #48
	cmp	x0, x8
	b.hi	LBB0_436
; %bb.173:
	mov	x20, x0
	cmp	x0, #22
	b.hi	LBB0_178
; %bb.174:
	strb	w20, [sp, #479]
	add	x21, sp, #456
	b	LBB0_180
LBB0_175:
	mov	x25, #-10                       ; =0xfffffffffffffff6
	movk	x25, #32767, lsl #48
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x19, [x8, #8]
	mov	x0, x19
	bl	_strlen
	cmp	x0, x25
	b.hi	LBB0_437
; %bb.176:
	mov	x20, x0
	cmp	x0, #22
	mov	x23, #6148914691236517205       ; =0x5555555555555555
	and	x23, x23, #0xfffffffff
	b.hi	LBB0_183
; %bb.177:
	strb	w20, [sp, #335]
	add	x21, sp, #312
	b	LBB0_185
LBB0_178:
	and	x8, x20, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x22, x9, x8, eq
Ltmp404:
	mov	x0, x22
	bl	__Znwm
Ltmp405:
; %bb.179:
	mov	x21, x0
	orr	x8, x22, #0x8000000000000000
	stp	x0, x20, [sp, #456]
	str	x8, [sp, #472]
LBB0_180:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	bl	_memmove
	strb	wzr, [x21, x20]
	ldrsb	w8, [sp, #479]
	tbnz	w8, #31, LBB0_236
; %bb.181:
	cmp	w8, #7
	b.ne	LBB0_404
; %bb.182:
	ldr	w8, [sp, #456]
	ldur	w9, [x23, #3]
	mov	w10, #11565                     ; =0x2d2d
	movk	w10, #26723, lsl #16
	cmp	w8, w10
	mov	w8, #25960                      ; =0x6568
	movk	w8, #27491, lsl #16
	ccmp	w9, w8, #0, eq
	b.ne	LBB0_404
	b	LBB0_398
LBB0_183:
	and	x8, x20, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x22, x9, x8, eq
Ltmp106:
	mov	x0, x22
	bl	__Znwm
Ltmp107:
; %bb.184:
	mov	x21, x0
	orr	x8, x22, #0x8000000000000000
	stp	x0, x20, [sp, #312]
	str	x8, [sp, #328]
LBB0_185:
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	bl	_memmove
	strb	wzr, [x21, x20]
	stp	xzr, xzr, [sp, #288]
	str	xzr, [sp, #304]
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x19, [x8, #16]
	mov	x0, x19
	bl	_strlen
	mov	x8, x0
Ltmp108:
	add	x0, sp, #288
	add	x2, x19, x8
	mov	x1, x19
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendB9nqe220106IPKcLi0EEERS5_T_SA_
Ltmp109:
; %bb.186:
Ltmp111:
	mov	w0, #1048576                    ; =0x100000
	bl	__Znwm
Ltmp112:
; %bb.187:
	mov	x20, x0
	mov	w1, #1048576                    ; =0x100000
	bl	_bzero
Ltmp114:
	mov	w0, #1048576                    ; =0x100000
	bl	__Znwm
Ltmp115:
; %bb.188:
	mov	x21, x0
	mov	w1, #1048576                    ; =0x100000
	bl	_bzero
Ltmp117:
	mov	w0, #1048576                    ; =0x100000
	bl	__Znwm
Ltmp118:
; %bb.189:
	mov	x22, x0
	mov	w1, #1048576                    ; =0x100000
	bl	_bzero
	mov	w8, #10498                      ; =0x2902
	movk	w8, #309, lsl #16
	str	x8, [sp, #456]
	mov	w8, #1                          ; =0x1
	add	x9, sp, #456
	mov	w10, #10498                     ; =0x2902
	movk	w10, #309, lsl #16
	mov	x11, #32557                     ; =0x7f2d
	movk	x11, #19605, lsl #16
	movk	x11, #62509, lsl #32
	movk	x11, #22609, lsl #48
LBB0_190:                               ; =>This Inner Loop Header: Depth=1
	eor	x10, x10, x10, lsr #62
	madd	x10, x10, x11, x8
	str	x10, [x9, x8, lsl #3]
	add	x8, x8, #1
	cmp	x8, #312
	b.ne	LBB0_190
; %bb.191:
	mov	x8, #0                          ; =0x0
	mov	x9, #0                          ; =0x0
	add	x10, sp, #456
	mov	w11, #312                       ; =0x138
	mov	x17, #131941395333120           ; =0x780000000000
	movk	x17, #6, lsl #48
	mov	x0, #3361                       ; =0xd21
	movk	x0, #8402, lsl #16
	movk	x0, #53773, lsl #32
	movk	x0, #3360, lsl #48
LBB0_192:                               ; =>This Inner Loop Header: Depth=1
	mov	x12, x9
	add	x9, x9, #1
	cmp	x9, #312
	csinc	x9, xzr, x12, eq
	ldr	x13, [x10, x12, lsl #3]
	and	x13, x13, #0xffffffff80000000
	ldr	x14, [x10, x9, lsl #3]
	and	x15, x14, #0x7ffffffe
	orr	x13, x15, x13
	add	x15, x12, #156
	lsr	x16, x15, #3
	umulh	x16, x16, x0
	lsr	x16, x16, #1
	msub	x15, x16, x11, x15
	ldr	x15, [x10, x15, lsl #3]
	tst	w14, #0x1
	csel	x14, x27, xzr, ne
	eor	x14, x14, x15
	eor	x13, x14, x13, lsr #1
	str	x13, [x10, x12, lsl #3]
	and	x12, x23, x13, lsr #29
	eor	x12, x12, x13
	and	x14, x17, x12, lsl #17
	and	x15, x28, x12, lsl #37
	eor	x14, x14, x15
	eor	x13, x14, x13
	lsr	x13, x13, #43
	eor	w12, w13, w12
	strb	w12, [x20, x8]
	add	x8, x8, #1
	cmp	x8, #256, lsl #12               ; =1048576
	b.ne	LBB0_192
; %bb.193:
	str	x9, [sp, #2952]
Ltmp120:
	mov	w0, #0                          ; =0x0
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp121:
; %bb.194:
Ltmp122:
	mov	w0, #1                          ; =0x1
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp123:
; %bb.195:
Ltmp124:
	mov	w0, #2                          ; =0x2
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp125:
; %bb.196:
Ltmp126:
	mov	w0, #3                          ; =0x3
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp127:
; %bb.197:
Ltmp128:
	mov	w0, #4                          ; =0x4
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp129:
; %bb.198:
Ltmp130:
	mov	w0, #5                          ; =0x5
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp131:
; %bb.199:
Ltmp132:
	mov	w0, #6                          ; =0x6
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp133:
; %bb.200:
Ltmp134:
	mov	w0, #7                          ; =0x7
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp135:
; %bb.201:
Ltmp136:
	mov	w0, #8                          ; =0x8
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp137:
; %bb.202:
Ltmp138:
	mov	w0, #0                          ; =0x0
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp139:
; %bb.203:
Ltmp140:
	mov	w0, #1                          ; =0x1
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp141:
; %bb.204:
Ltmp142:
	mov	w0, #2                          ; =0x2
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp143:
; %bb.205:
Ltmp144:
	mov	w0, #3                          ; =0x3
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp145:
; %bb.206:
Ltmp146:
	mov	w0, #4                          ; =0x4
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp147:
; %bb.207:
Ltmp148:
	mov	w0, #5                          ; =0x5
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp149:
; %bb.208:
Ltmp150:
	mov	w0, #6                          ; =0x6
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp151:
; %bb.209:
Ltmp152:
	mov	w0, #7                          ; =0x7
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp153:
; %bb.210:
Ltmp154:
	mov	w0, #8                          ; =0x8
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp155:
; %bb.211:
Ltmp156:
	mov	w0, #0                          ; =0x0
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp157:
; %bb.212:
Ltmp158:
	mov	w0, #1                          ; =0x1
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp159:
; %bb.213:
Ltmp160:
	mov	w0, #2                          ; =0x2
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp161:
; %bb.214:
Ltmp162:
	mov	w0, #3                          ; =0x3
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp163:
; %bb.215:
Ltmp164:
	mov	w0, #4                          ; =0x4
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp165:
; %bb.216:
Ltmp166:
	mov	w0, #5                          ; =0x5
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp167:
; %bb.217:
Ltmp168:
	mov	w0, #6                          ; =0x6
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp169:
; %bb.218:
Ltmp170:
	mov	w0, #7                          ; =0x7
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp171:
; %bb.219:
Ltmp172:
	mov	w0, #8                          ; =0x8
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp173:
; %bb.220:
Ltmp174:
	mov	w0, #0                          ; =0x0
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp175:
; %bb.221:
Ltmp176:
	mov	w0, #1                          ; =0x1
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp177:
; %bb.222:
Ltmp178:
	mov	w0, #2                          ; =0x2
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp179:
; %bb.223:
Ltmp180:
	mov	w0, #3                          ; =0x3
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp181:
; %bb.224:
Ltmp182:
	mov	w0, #4                          ; =0x4
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp183:
; %bb.225:
Ltmp184:
	mov	w0, #5                          ; =0x5
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp185:
; %bb.226:
Ltmp186:
	mov	w0, #6                          ; =0x6
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp187:
; %bb.227:
Ltmp188:
	mov	w0, #7                          ; =0x7
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp189:
; %bb.228:
Ltmp190:
	mov	w0, #8                          ; =0x8
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp191:
; %bb.229:
	ldrb	w8, [sp, #335]
	sxtb	w26, w8
	ldr	x9, [sp, #320]
	cmp	w26, #0
	csel	x19, x9, x8, lt
	add	x28, x19, #12
	cmp	x28, x25
	b.hi	LBB0_438
; %bb.230:
	ldr	x27, [sp, #312]
	cmp	x28, #22
	b.ls	LBB0_233
; %bb.231:
	and	x8, x28, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x24, x9, x8, eq
Ltmp193:
	mov	x0, x24
	bl	__Znwm
Ltmp194:
; %bb.232:
	mov	x23, x0
	orr	x8, x24, #0x8000000000000000
	stp	x0, x28, [sp, #336]
	str	x8, [sp, #352]
	b	LBB0_234
LBB0_233:
	strb	w28, [sp, #359]
	add	x23, sp, #336
LBB0_234:
	cmp	w26, #0
	add	x8, sp, #312
	csel	x1, x27, x8, lt
	mov	x0, x23
	mov	x2, x19
	bl	_memmove
	add	x8, x23, x19
	mov	w9, #25390                      ; =0x632e
	movk	w9, #30323, lsl #16
	str	w9, [x8, #8]
Lloh13:
	adrp	x9, l_.str.56@PAGE
Lloh14:
	add	x9, x9, l_.str.56@PAGEOFF
Lloh15:
	ldr	x9, [x9]
	str	x9, [x8]
	strb	wzr, [x8, #12]
	ldr	q0, [sp, #336]
	str	q0, [sp, #3760]
	ldr	x8, [sp, #352]
	str	x8, [sp, #3776]
	ldrsb	w8, [sp, #311]
	tbnz	w8, #31, LBB0_238
; %bb.235:
	ldr	q0, [sp, #288]
	str	q0, [sp, #2960]
	ldr	x8, [sp, #304]
	str	x8, [sp, #2976]
	b	LBB0_239
LBB0_236:
	ldp	x0, x8, [sp, #456]
	cmp	x8, #7
	b.ne	LBB0_403
; %bb.237:
	ldr	w8, [x0]
	ldur	w9, [x0, #3]
	mov	w10, #11565                     ; =0x2d2d
	movk	w10, #26723, lsl #16
	cmp	w8, w10
	mov	w8, #25960                      ; =0x6568
	movk	w8, #27491, lsl #16
	ccmp	w9, w8, #0, eq
	cset	w19, ne
	bl	__ZdlPv
	cbnz	w19, LBB0_404
	b	LBB0_398
LBB0_238:
	ldp	x1, x2, [sp, #288]
Ltmp195:
	add	x0, sp, #2960
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm
Ltmp196:
LBB0_239:
Ltmp198:
	add	x19, sp, #2960
	add	x0, sp, #2960
	add	x1, sp, #3760
	bl	__ZNSt3__14__fs10filesystem4pathdVB9nqe220106ERKS2_
Ltmp199:
; %bb.240:
	ldrsb	w8, [sp, #2983]
	ldr	x9, [sp, #2960]
	cmp	w8, #0
	csel	x1, x9, x19, lt
Ltmp201:
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	mov	w2, #16                         ; =0x10
	bl	__ZNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEC1EPKcj
Ltmp202:
; %bb.241:
	ldrsb	w8, [sp, #2983]
	tbnz	w8, #31, LBB0_250
; %bb.242:
	ldrsb	w8, [sp, #3783]
	tbnz	w8, #31, LBB0_251
LBB0_243:
	ldr	x8, [sp, #320]
	ldrb	w9, [sp, #335]
	sxtb	w26, w9
	cmp	w26, #0
	csel	x19, x8, x9, lt
	add	x27, x19, #12
	cmp	x27, x25
	b.hi	LBB0_439
; %bb.244:
	ldr	x25, [sp, #312]
	cmp	x27, #22
	b.ls	LBB0_247
; %bb.245:
	and	x8, x27, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x24, x9, x8, eq
Ltmp204:
	mov	x0, x24
	bl	__Znwm
Ltmp205:
; %bb.246:
	mov	x23, x0
	orr	x8, x24, #0x8000000000000000
	stp	x0, x27, [sp, #432]
	str	x8, [sp, #448]
	b	LBB0_248
LBB0_247:
	strb	w27, [sp, #455]
	add	x23, sp, #432
LBB0_248:
	cmp	w26, #0
	add	x8, sp, #312
	csel	x1, x25, x8, lt
	mov	x0, x23
	mov	x2, x19
	bl	_memmove
	add	x8, x23, x19
	mov	w9, #25390                      ; =0x632e
	movk	w9, #30323, lsl #16
	str	w9, [x8, #8]
Lloh16:
	adrp	x9, l_.str.57@PAGE
Lloh17:
	add	x9, x9, l_.str.57@PAGEOFF
Lloh18:
	ldr	x9, [x9]
	str	x9, [x8]
	strb	wzr, [x8, #12]
	ldr	q0, [sp, #432]
	str	q0, [sp, #336]
	ldr	x8, [sp, #448]
	str	x8, [sp, #352]
	ldrsb	w8, [sp, #311]
	tbnz	w8, #31, LBB0_252
; %bb.249:
	ldr	q0, [sp, #288]
	str	q0, [sp, #2960]
	ldr	x8, [sp, #304]
	str	x8, [sp, #2976]
	b	LBB0_253
LBB0_250:
	ldr	x0, [sp, #2960]
	bl	__ZdlPv
	ldrsb	w8, [sp, #3783]
	tbz	w8, #31, LBB0_243
LBB0_251:
	ldr	x0, [sp, #3760]
	bl	__ZdlPv
	b	LBB0_243
LBB0_252:
	ldp	x1, x2, [sp, #288]
Ltmp206:
	add	x0, sp, #2960
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm
Ltmp207:
LBB0_253:
Ltmp209:
	add	x19, sp, #2960
	add	x0, sp, #2960
	add	x1, sp, #336
	bl	__ZNSt3__14__fs10filesystem4pathdVB9nqe220106ERKS2_
Ltmp210:
; %bb.254:
	ldrsb	w8, [sp, #2983]
	ldr	x9, [sp, #2960]
	cmp	w8, #0
	csel	x1, x9, x19, lt
Ltmp212:
	add	x0, sp, #3760
	mov	w2, #16                         ; =0x10
	bl	__ZNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEC1EPKcj
Ltmp213:
; %bb.255:
	ldrsb	w8, [sp, #2983]
	tbnz	w8, #31, LBB0_334
; %bb.256:
	ldrsb	w8, [sp, #359]
	tbnz	w8, #31, LBB0_335
LBB0_257:
	ldr	x8, [sp, #4336]
	ldur	x8, [x8, #-24]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #240
	add	x8, x9, x8
	ldr	w8, [x8, #32]
	cbnz	w8, LBB0_434
; %bb.258:
	ldr	x8, [sp, #3760]
	ldur	x8, [x8, #-24]
	add	x9, sp, #3760
	add	x8, x9, x8
	ldr	w8, [x8, #32]
	cbnz	w8, LBB0_434
; %bb.259:
Ltmp220:
Lloh19:
	adrp	x1, l_.str.59@PAGE
Lloh20:
	add	x1, x1, l_.str.59@PAGEOFF
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	mov	w2, #24                         ; =0x18
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp221:
; %bb.260:
Ltmp222:
Lloh21:
	adrp	x1, l_.str.60@PAGE
Lloh22:
	add	x1, x1, l_.str.60@PAGEOFF
	add	x0, sp, #3760
	mov	w2, #65                         ; =0x41
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp223:
; %bb.261:
	add	x0, sp, #2960
	mov	w1, #792                        ; =0x318
	bl	_bzero
	mov	x19, #0                         ; =0x0
	mov	x25, #0                         ; =0x0
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16527, lsl #48
	fmov	d9, x8
	mov	x8, #4584664420663164928        ; =0x3fa0000000000000
	fmov	d10, x8
	mov	w28, #4096                      ; =0x1000
LBB0_262:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_263 Depth 2
                                        ;       Child Loop BB0_302 Depth 3
	mov	w27, #0                         ; =0x0
	add	x8, sp, #2960
	add	x8, x8, x19, lsl #3
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
	add	w26, w19, w19, lsl #1
LBB0_263:                               ;   Parent Loop BB0_262 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_302 Depth 3
	add	w8, w27, w26
	mov	w9, #36409                      ; =0x8e39
	movk	w9, #14563, lsl #16
	umull	x9, w8, w9
	lsr	x9, x9, #33
	add	w9, w9, w9, lsl #3
	sub	w23, w8, w9
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x24, x0
Ltmp225:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp226:
; %bb.264:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp227:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp228:
; %bb.265:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp229:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp230:
; %bb.266:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp231:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp232:
; %bb.267:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp233:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp234:
; %bb.268:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp235:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp236:
; %bb.269:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp237:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp238:
; %bb.270:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp239:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp240:
; %bb.271:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp241:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp242:
; %bb.272:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp243:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp244:
; %bb.273:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp245:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp246:
; %bb.274:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp247:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp248:
; %bb.275:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp249:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp250:
; %bb.276:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp251:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp252:
; %bb.277:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp253:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp254:
; %bb.278:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp255:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp256:
; %bb.279:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp257:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp258:
; %bb.280:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp259:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp260:
; %bb.281:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp261:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp262:
; %bb.282:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp263:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp264:
; %bb.283:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp265:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp266:
; %bb.284:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp267:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp268:
; %bb.285:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp269:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp270:
; %bb.286:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp271:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp272:
; %bb.287:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp273:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp274:
; %bb.288:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp275:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp276:
; %bb.289:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp277:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp278:
; %bb.290:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp279:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp280:
; %bb.291:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp281:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp282:
; %bb.292:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp283:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp284:
; %bb.293:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp285:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp286:
; %bb.294:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
Ltmp287:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	x3, x22
	bl	__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
Ltmp288:
; %bb.295:                              ;   in Loop: Header=BB0_263 Depth=2
	; InlineAsm Start
	; InlineAsm End
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x24
	scvtf	d0, x8
	fdiv	d0, d0, d9
	fmul	d8, d0, d10
	mov	w8, #88                         ; =0x58
	umull	x8, w23, w8
	ldr	x9, [sp, #272]                  ; 8-byte Folded Reload
	str	d8, [x9, x8]
Lloh23:
	adrp	x8, __ZN12_GLOBAL__N_16kNamesE@PAGE
Lloh24:
	add	x8, x8, __ZN12_GLOBAL__N_16kNamesE@PAGEOFF
	ldr	x23, [x8, x23, lsl #3]
	mov	x0, x23
	bl	_strlen
	mov	x2, x0
Ltmp290:
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	mov	x1, x23
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp291:
	mov	w23, #44                        ; =0x2c
; %bb.296:                              ;   in Loop: Header=BB0_263 Depth=2
	strb	w23, [sp, #336]
Ltmp292:
	add	x1, sp, #336
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp293:
; %bb.297:                              ;   in Loop: Header=BB0_263 Depth=2
Ltmp294:
	mov	x1, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEj
Ltmp295:
; %bb.298:                              ;   in Loop: Header=BB0_263 Depth=2
	strb	w23, [sp, #336]
Ltmp296:
	add	x1, sp, #336
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp297:
; %bb.299:                              ;   in Loop: Header=BB0_263 Depth=2
Ltmp298:
	mov.16b	v0, v8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd
Ltmp299:
; %bb.300:                              ;   in Loop: Header=BB0_263 Depth=2
	mov	w8, #10                         ; =0xa
	strb	w8, [sp, #336]
Ltmp300:
	add	x1, sp, #336
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp301:
; %bb.301:                              ;   in Loop: Header=BB0_263 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x9, #0                          ; =0x0
LBB0_302:                               ;   Parent Loop BB0_262 Depth=1
                                        ;     Parent Loop BB0_263 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x10, x22, x8
	ldrb	w11, [x10]
	ldrb	w10, [x10, x28]
	add	x25, x25, x11
	add	x9, x9, x10
	add	x8, x8, #2, lsl #12             ; =8192
	cmp	x8, #256, lsl #12               ; =1048576
	b.ne	LBB0_302
; %bb.303:                              ;   in Loop: Header=BB0_263 Depth=2
	add	x25, x9, x25
	add	w27, w27, #1
	cmp	w27, #9
	b.ne	LBB0_263
; %bb.304:                              ;   in Loop: Header=BB0_262 Depth=1
	add	x19, x19, #1
	cmp	x19, #11
	b.ne	LBB0_262
; %bb.305:
	ldrsb	w8, [sp, #335]
	ldr	x9, [sp, #312]
	cmp	w8, #0
	add	x8, sp, #312
	csel	x8, x9, x8, lt
	mov	w9, #2671                       ; =0xa6f
	str	x9, [sp, #16]
	mov	w9, #127                        ; =0x7f
	stp	x8, x9, [sp]
Lloh25:
	adrp	x0, l_.str.61@PAGE
Lloh26:
	add	x0, x0, l_.str.61@PAGEOFF
	bl	_printf
	mov	w8, #32                         ; =0x20
	mov	w9, #11                         ; =0xb
	stp	x9, x8, [sp]
Lloh27:
	adrp	x0, l_.str.62@PAGE
Lloh28:
	add	x0, x0, l_.str.62@PAGEOFF
	bl	_printf
Lloh29:
	adrp	x0, l_.str.63@PAGE
Lloh30:
	add	x0, x0, l_.str.63@PAGEOFF
	bl	_puts
	mov	x24, #0                         ; =0x0
Lloh31:
	adrp	x27, __ZN12_GLOBAL__N_16kNamesE@PAGE
Lloh32:
	add	x27, x27, __ZN12_GLOBAL__N_16kNamesE@PAGEOFF
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16527, lsl #48
	fmov	d11, x8
	mov	x8, #4517110426252607488        ; =0x3eb0000000000000
	fmov	d12, x8
	mov	x8, #4652218415073722368        ; =0x4090000000000000
	fmov	d13, x8
	mov	x8, #225833675390976            ; =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d14, x8
	mov	w26, #44                        ; =0x2c
	mov	w28, #10                        ; =0xa
Lloh33:
	adrp	x19, l_.str.64@PAGE
Lloh34:
	add	x19, x19, l_.str.64@PAGEOFF
LBB0_306:                               ; =>This Inner Loop Header: Depth=1
	add	x8, sp, #2960
	add	x8, x8, x24
	ldp	q0, q1, [x8, #32]
	stp	q0, q1, [sp, #368]
	ldr	q0, [x8, #64]
	str	q0, [sp, #400]
	ldr	x9, [x8, #80]
	str	x9, [sp, #416]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #336]
Ltmp303:
	add	x0, sp, #336
	add	x8, sp, #336
	add	x1, x8, #88
	add	x2, sp, #432
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp304:
; %bb.307:                              ;   in Loop: Header=BB0_306 Depth=1
	ldr	d10, [sp, #376]
	ldr	d0, [sp, #336]
	fmul	d1, d10, d11
	fmul	d9, d1, d12
	fmul	d1, d9, d13
	fmul	d1, d1, d13
	fmul	d1, d1, d13
	fdiv	d8, d14, d1
	ldr	x23, [x27], #8
	ldr	d1, [sp, #416]
	stp	d10, d0, [sp, #8]
	str	x23, [sp]
	stp	d1, d9, [sp, #24]
	str	d8, [sp, #40]
	mov	x0, x19
	bl	_printf
	mov	x0, x23
	bl	_strlen
	mov	x2, x0
Ltmp306:
	add	x0, sp, #3760
	mov	x1, x23
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp307:
; %bb.308:                              ;   in Loop: Header=BB0_306 Depth=1
	strb	w26, [sp, #432]
Ltmp308:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp309:
; %bb.309:                              ;   in Loop: Header=BB0_306 Depth=1
Ltmp310:
	mov.16b	v0, v10
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd
Ltmp311:
; %bb.310:                              ;   in Loop: Header=BB0_306 Depth=1
	strb	w26, [sp, #432]
Ltmp312:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp313:
; %bb.311:                              ;   in Loop: Header=BB0_306 Depth=1
	ldr	d0, [sp, #336]
Ltmp314:
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd
Ltmp315:
; %bb.312:                              ;   in Loop: Header=BB0_306 Depth=1
	strb	w26, [sp, #432]
Ltmp316:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp317:
; %bb.313:                              ;   in Loop: Header=BB0_306 Depth=1
	ldr	d0, [sp, #416]
Ltmp318:
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd
Ltmp319:
; %bb.314:                              ;   in Loop: Header=BB0_306 Depth=1
	strb	w26, [sp, #432]
Ltmp320:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp321:
; %bb.315:                              ;   in Loop: Header=BB0_306 Depth=1
Ltmp322:
	mov.16b	v0, v9
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd
Ltmp323:
; %bb.316:                              ;   in Loop: Header=BB0_306 Depth=1
	strb	w26, [sp, #432]
Ltmp324:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp325:
; %bb.317:                              ;   in Loop: Header=BB0_306 Depth=1
Ltmp326:
	mov.16b	v0, v8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd
Ltmp327:
; %bb.318:                              ;   in Loop: Header=BB0_306 Depth=1
	strb	w28, [sp, #432]
Ltmp328:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp329:
; %bb.319:                              ;   in Loop: Header=BB0_306 Depth=1
	add	x24, x24, #88
	cmp	x24, #792
	b.ne	LBB0_306
; %bb.320:
	str	x25, [sp]
Lloh35:
	adrp	x0, l_.str.65@PAGE
Lloh36:
	add	x0, x0, l_.str.65@PAGEOFF
	bl	_printf
Lloh37:
	adrp	x23, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh38:
	ldr	x23, [x23, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	ldr	x25, [x23]
	str	x25, [sp, #3760]
	ldr	x24, [x23, #24]
	ldur	x8, [x25, #-24]
	add	x19, sp, #3760
	str	x24, [x19, x8]
	add	x0, x19, #8
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
	add	x0, sp, #3760
	add	x1, x23, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x19, #416
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	str	x25, [sp, #4336]
	stp	x25, x24, [sp, #56]             ; 16-byte Folded Spill
	ldur	x8, [x25, #-24]
	add	x19, sp, #1, lsl #12            ; =4096
	add	x19, x19, #240
	str	x24, [x19, x8]
	add	x0, x19, #8
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	add	x1, x23, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x19, #416
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	mov	x0, x22
	bl	__ZdlPv
	mov	x0, x21
	bl	__ZdlPv
	mov	x0, x20
	bl	__ZdlPv
	ldrsb	w8, [sp, #311]
	tbz	w8, #31, LBB0_322
; %bb.321:
	ldr	x0, [sp, #288]
	bl	__ZdlPv
LBB0_322:
	ldrsb	w8, [sp, #335]
	add	x21, sp, #456
	mov	x22, #6633                      ; =0x19e9
	movk	x22, #43366, lsl #16
	movk	x22, #28506, lsl #32
	movk	x22, #46338, lsl #48
	mov	x23, #255086697644032           ; =0xe80000000000
	movk	x23, #7, lsl #48
	mov	x24, #131941395333120           ; =0x780000000000
	movk	x24, #6, lsl #48
	mov	x25, #3361                      ; =0xd21
	movk	x25, #8402, lsl #16
	movk	x25, #53773, lsl #32
	movk	x25, #3360, lsl #48
	mov	x26, #32557                     ; =0x7f2d
	movk	x26, #19605, lsl #16
	movk	x26, #62509, lsl #32
	movk	x26, #22609, lsl #48
	tbz	w8, #31, LBB0_324
; %bb.323:
	ldr	x0, [sp, #312]
	bl	__ZdlPv
LBB0_324:
	stp	xzr, xzr, [sp, #336]
	str	xzr, [sp, #352]
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x19, [x8, #16]
	mov	x0, x19
	bl	_strlen
	mov	x8, x0
Ltmp331:
	add	x0, sp, #336
	add	x2, x19, x8
	mov	x1, x19
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendB9nqe220106IPKcLi0EEERS5_T_SA_
Ltmp332:
; %bb.325:
Ltmp334:
	mov	w0, #65536                      ; =0x10000
	bl	__Znwm
Ltmp335:
; %bb.326:
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	mov	w1, #65536                      ; =0x10000
	bl	_bzero
Ltmp337:
	mov	w0, #65536                      ; =0x10000
	bl	__Znwm
Ltmp338:
; %bb.327:
	mov	x20, x0
	mov	w1, #65536                      ; =0x10000
	bl	_bzero
	mov	w10, #10498                     ; =0x2902
	movk	w10, #309, lsl #16
	str	x10, [sp, #456]
	mov	w8, #1                          ; =0x1
	add	x9, sp, #456
LBB0_328:                               ; =>This Inner Loop Header: Depth=1
	eor	x10, x10, x10, lsr #62
	madd	x10, x10, x26, x8
	str	x10, [x9, x8, lsl #3]
	add	x8, x8, #1
	cmp	x8, #312
	b.ne	LBB0_328
; %bb.329:
	mov	x8, #0                          ; =0x0
	mov	x9, #0                          ; =0x0
	add	x10, sp, #456
	mov	w11, #312                       ; =0x138
	mov	x17, #6148914691236517205       ; =0x5555555555555555
	and	x17, x17, #0xfffffffff
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
LBB0_330:                               ; =>This Inner Loop Header: Depth=1
	mov	x12, x9
	add	x9, x9, #1
	cmp	x9, #312
	csinc	x9, xzr, x12, eq
	ldr	x13, [x10, x12, lsl #3]
	and	x13, x13, #0xffffffff80000000
	ldr	x14, [x10, x9, lsl #3]
	and	x15, x14, #0x7ffffffe
	orr	x13, x15, x13
	add	x15, x12, #156
	lsr	x16, x15, #3
	umulh	x16, x16, x25
	lsr	x16, x16, #1
	msub	x15, x16, x11, x15
	ldr	x15, [x10, x15, lsl #3]
	tst	w14, #0x1
	csel	x14, x22, xzr, ne
	eor	x14, x14, x15
	eor	x13, x14, x13, lsr #1
	str	x13, [x10, x12, lsl #3]
	and	x12, x17, x13, lsr #29
	eor	x12, x12, x13
	and	x14, x24, x12, lsl #17
	and	x15, x23, x12, lsl #37
	eor	x14, x14, x15
	eor	x13, x14, x13
	lsr	x13, x13, #43
	eor	w12, w13, w12
	strb	w12, [x0, x8]
	add	x8, x8, #1
	cmp	x8, #16, lsl #12                ; =65536
	b.ne	LBB0_330
; %bb.331:
	str	x9, [sp, #2952]
	str	xzr, [sp, #3768]
	str	xzr, [sp, #3760]
	str	xzr, [sp, #3776]
Ltmp340:
Lloh39:
	adrp	x1, l_.str.75@PAGE
Lloh40:
	add	x1, x1, l_.str.75@PAGEOFF
	add	x0, sp, #3760
	add	x2, x1, #13
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendB9nqe220106IPKcLi0EEERS5_T_SA_
Ltmp341:
; %bb.332:
	ldrsb	w8, [sp, #359]
	tbnz	w8, #31, LBB0_336
; %bb.333:
	ldr	q0, [sp, #336]
	str	q0, [sp, #4336]
	ldr	x8, [sp, #352]
	str	x8, [sp, #4352]
	b	LBB0_337
LBB0_334:
	ldr	x0, [sp, #2960]
	bl	__ZdlPv
	ldrsb	w8, [sp, #359]
	tbz	w8, #31, LBB0_257
LBB0_335:
	ldr	x0, [sp, #336]
	bl	__ZdlPv
	b	LBB0_257
LBB0_336:
	ldp	x1, x2, [sp, #336]
Ltmp343:
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm
Ltmp344:
LBB0_337:
Ltmp346:
	add	x19, sp, #1, lsl #12            ; =4096
	add	x19, x19, #240
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	add	x1, sp, #3760
	bl	__ZNSt3__14__fs10filesystem4pathdVB9nqe220106ERKS2_
Ltmp347:
; %bb.338:
	ldrsb	w8, [x21, #3903]
	ldr	x9, [sp, #4336]
	cmp	w8, #0
	csel	x1, x9, x19, lt
Ltmp349:
	add	x0, sp, #2960
	mov	w2, #16                         ; =0x10
	bl	__ZNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEC1EPKcj
Ltmp350:
; %bb.339:
	ldrsb	w8, [x21, #3903]
	tbnz	w8, #31, LBB0_399
; %bb.340:
	ldrsb	w8, [sp, #3783]
	tbnz	w8, #31, LBB0_400
LBB0_341:
	ldr	x8, [sp, #2960]
	ldur	x8, [x8, #-24]
	add	x9, sp, #2960
	add	x8, x9, x8
	ldr	w8, [x8, #32]
	cbnz	w8, LBB0_401
LBB0_342:
Ltmp357:
Lloh41:
	adrp	x1, l_.str.77@PAGE
Lloh42:
	add	x1, x1, l_.str.77@PAGEOFF
	add	x0, sp, #2960
	mov	w2, #97                         ; =0x61
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp358:
; %bb.343:
	mov	x9, #0                          ; =0x0
	mov	w8, #256                        ; =0x100
	strh	w8, [sp, #3760]
Lloh43:
	adrp	x8, lCPI0_0@PAGE
Lloh44:
	ldr	d8, [x8, lCPI0_0@PAGEOFF]
	mov	w28, #65536                     ; =0x10000
Lloh45:
	adrp	x8, lCPI0_1@PAGE
Lloh46:
	ldr	q0, [x8, lCPI0_1@PAGEOFF]
	str	q0, [sp, #144]                  ; 16-byte Folded Spill
Lloh47:
	adrp	x8, lCPI0_2@PAGE
Lloh48:
	ldr	q0, [x8, lCPI0_2@PAGEOFF]
	str	q0, [sp, #128]                  ; 16-byte Folded Spill
Lloh49:
	adrp	x8, lCPI0_3@PAGE
Lloh50:
	ldr	q0, [x8, lCPI0_3@PAGEOFF]
	str	q0, [sp, #112]                  ; 16-byte Folded Spill
Lloh51:
	adrp	x8, lCPI0_4@PAGE
Lloh52:
	ldr	q0, [x8, lCPI0_4@PAGEOFF]
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
	mov	w27, #44                        ; =0x2c
	b	LBB0_345
LBB0_344:                               ;   in Loop: Header=BB0_345 Depth=1
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	add	x9, x9, #1
	cmp	x9, #2
	b.eq	LBB0_396
LBB0_345:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_347 Depth 2
                                        ;       Child Loop BB0_352 Depth 3
                                        ;         Child Loop BB0_354 Depth 4
                                        ;           Child Loop BB0_356 Depth 5
                                        ;         Child Loop BB0_363 Depth 4
                                        ;           Child Loop BB0_365 Depth 5
                                        ;         Child Loop BB0_359 Depth 4
                                        ;           Child Loop BB0_361 Depth 5
                                        ;         Child Loop BB0_368 Depth 4
                                        ;           Child Loop BB0_370 Depth 5
                                        ;         Child Loop BB0_377 Depth 4
                                        ;           Child Loop BB0_379 Depth 5
                                        ;         Child Loop BB0_373 Depth 4
                                        ;           Child Loop BB0_375 Depth 5
                                        ;         Child Loop BB0_381 Depth 4
	mov	x25, #0                         ; =0x0
	str	x9, [sp, #72]                   ; 8-byte Folded Spill
	add	x8, sp, #3760
	ldrb	w19, [x8, x9]
	str	d8, [sp, #4336]
	cmp	w19, #0
Lloh53:
	adrp	x8, l_.str.79@PAGE
Lloh54:
	add	x8, x8, l_.str.79@PAGEOFF
Lloh55:
	adrp	x9, l_.str.78@PAGE
Lloh56:
	add	x9, x9, l_.str.78@PAGEOFF
	csel	x22, x9, x8, ne
	mov	w8, #4                          ; =0x4
	mov	w9, #9                          ; =0x9
	csel	x23, x9, x8, ne
	b	LBB0_347
LBB0_346:                               ;   in Loop: Header=BB0_347 Depth=2
	mov	x0, x26
	bl	__ZdlPv
	mov	x0, x21
	bl	__ZdlPv
	ldr	x25, [sp, #88]                  ; 8-byte Folded Reload
	add	x25, x25, #4
	cmp	x25, #8
	b.eq	LBB0_344
LBB0_347:                               ;   Parent Loop BB0_345 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_352 Depth 3
                                        ;         Child Loop BB0_354 Depth 4
                                        ;           Child Loop BB0_356 Depth 5
                                        ;         Child Loop BB0_363 Depth 4
                                        ;           Child Loop BB0_365 Depth 5
                                        ;         Child Loop BB0_359 Depth 4
                                        ;           Child Loop BB0_361 Depth 5
                                        ;         Child Loop BB0_368 Depth 4
                                        ;           Child Loop BB0_370 Depth 5
                                        ;         Child Loop BB0_377 Depth 4
                                        ;           Child Loop BB0_379 Depth 5
                                        ;         Child Loop BB0_373 Depth 4
                                        ;           Child Loop BB0_375 Depth 5
                                        ;         Child Loop BB0_381 Depth 4
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #240
	ldr	w24, [x8, x25]
Ltmp360:
	mov	w0, #65536                      ; =0x10000
	bl	__Znwm
Ltmp361:
; %bb.348:                              ;   in Loop: Header=BB0_347 Depth=2
	mov	x21, x0
	str	x25, [sp, #88]                  ; 8-byte Folded Spill
	ldr	x25, [sp, #80]                  ; 8-byte Folded Reload
	mov	x1, x25
	mov	w2, #65536                      ; =0x10000
	bl	_memcpy
Ltmp363:
	mov	w0, #65536                      ; =0x10000
	bl	__Znwm
Ltmp364:
; %bb.349:                              ;   in Loop: Header=BB0_347 Depth=2
	mov	x26, x0
	mov	x1, x25
	mov	w2, #65536                      ; =0x10000
	bl	_memcpy
	mov	w25, #1                         ; =0x1
	lsl	w8, w25, w24
	ldrb	w9, [x26]
	eor	w8, w9, w8
	strb	w8, [x26]
	b	LBB0_352
LBB0_350:                               ;   in Loop: Header=BB0_352 Depth=3
	sub	w8, w25, #1
	tst	w25, w8
	b.eq	LBB0_380
LBB0_351:                               ;   in Loop: Header=BB0_352 Depth=3
	add	w25, w25, #1
	cmp	w25, #65
	b.eq	LBB0_346
LBB0_352:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB0_354 Depth 4
                                        ;           Child Loop BB0_356 Depth 5
                                        ;         Child Loop BB0_363 Depth 4
                                        ;           Child Loop BB0_365 Depth 5
                                        ;         Child Loop BB0_359 Depth 4
                                        ;           Child Loop BB0_361 Depth 5
                                        ;         Child Loop BB0_368 Depth 4
                                        ;           Child Loop BB0_370 Depth 5
                                        ;         Child Loop BB0_377 Depth 4
                                        ;           Child Loop BB0_379 Depth 5
                                        ;         Child Loop BB0_373 Depth 4
                                        ;           Child Loop BB0_375 Depth 5
                                        ;         Child Loop BB0_381 Depth 4
	mov	x8, #0                          ; =0x0
	mov	w9, #4064                       ; =0xfe0
	mov	w10, #19936                     ; =0x4de0
	b	LBB0_354
LBB0_353:                               ;   in Loop: Header=BB0_354 Depth=4
	add	x8, x11, x8
	add	x9, x11, x9
	cmp	x9, #16, lsl #12                ; =65536
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, #16, lsl #12               ; =65536
	csel	x10, xzr, x10, eq
	cmp	x8, #16, lsl #12                ; =65536
	b.hs	LBB0_357
LBB0_354:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB0_356 Depth 5
	sub	x11, x28, x8
	sub	x12, x28, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x28, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	movi.16b	v3, #15
	cbz	x11, LBB0_353
; %bb.355:                              ;   in Loop: Header=BB0_354 Depth=4
	mov	x12, #0                         ; =0x0
	add	x13, x21, x8
	add	x14, x21, x9
	add	x15, x21, x10
	add	x16, x20, x8
LBB0_356:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ;         Parent Loop BB0_354 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	mov.16b	v2, v0
	usra.16b	v2, v1, #4
	bit.16b	v0, v2, v3
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_356
	b	LBB0_353
LBB0_357:                               ;   in Loop: Header=BB0_352 Depth=3
	mov	x8, #0                          ; =0x0
	mov	w9, #4064                       ; =0xfe0
	mov	w10, #19936                     ; =0x4de0
	tbnz	w19, #0, LBB0_359
	b	LBB0_363
LBB0_358:                               ;   in Loop: Header=BB0_359 Depth=4
	add	x8, x11, x8
	add	x9, x11, x9
	cmp	x9, #16, lsl #12                ; =65536
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, #16, lsl #12               ; =65536
	csel	x10, xzr, x10, eq
	cmp	x8, #16, lsl #12                ; =65536
	b.hs	LBB0_366
LBB0_359:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB0_361 Depth 5
	sub	x11, x28, x8
	sub	x12, x28, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x28, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_358
; %bb.360:                              ;   in Loop: Header=BB0_359 Depth=4
	mov	x12, #0                         ; =0x0
	add	x13, x20, x8
	add	x14, x20, x9
	add	x15, x20, x10
	add	x16, x21, x8
LBB0_361:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ;         Parent Loop BB0_359 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	rbit.16b	v0, v0
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_361
	b	LBB0_358
LBB0_362:                               ;   in Loop: Header=BB0_363 Depth=4
	add	x8, x11, x8
	add	x9, x11, x9
	cmp	x9, #16, lsl #12                ; =65536
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, #16, lsl #12               ; =65536
	csel	x10, xzr, x10, eq
	cmp	x8, #16, lsl #12                ; =65536
	b.hs	LBB0_366
LBB0_363:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB0_365 Depth 5
	sub	x11, x28, x8
	sub	x12, x28, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x28, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_362
; %bb.364:                              ;   in Loop: Header=BB0_363 Depth=4
	mov	x12, #0                         ; =0x0
	add	x13, x20, x8
	add	x14, x20, x9
	add	x15, x20, x10
	add	x16, x21, x8
LBB0_365:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ;         Parent Loop BB0_363 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_365
	b	LBB0_362
LBB0_366:                               ;   in Loop: Header=BB0_352 Depth=3
	mov	x8, #0                          ; =0x0
	mov	w9, #4064                       ; =0xfe0
	mov	w10, #19936                     ; =0x4de0
	b	LBB0_368
LBB0_367:                               ;   in Loop: Header=BB0_368 Depth=4
	add	x8, x11, x8
	add	x9, x11, x9
	cmp	x9, #16, lsl #12                ; =65536
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, #16, lsl #12               ; =65536
	csel	x10, xzr, x10, eq
	cmp	x8, #16, lsl #12                ; =65536
	b.hs	LBB0_371
LBB0_368:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB0_370 Depth 5
	sub	x11, x28, x8
	sub	x12, x28, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x28, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	movi.16b	v3, #15
	cbz	x11, LBB0_367
; %bb.369:                              ;   in Loop: Header=BB0_368 Depth=4
	mov	x12, #0                         ; =0x0
	add	x13, x26, x8
	add	x14, x26, x9
	add	x15, x26, x10
	add	x16, x20, x8
LBB0_370:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ;         Parent Loop BB0_368 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	mov.16b	v2, v0
	usra.16b	v2, v1, #4
	bit.16b	v0, v2, v3
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_370
	b	LBB0_367
LBB0_371:                               ;   in Loop: Header=BB0_352 Depth=3
	mov	x8, #0                          ; =0x0
	mov	w9, #4064                       ; =0xfe0
	mov	w10, #19936                     ; =0x4de0
	tbnz	w19, #0, LBB0_373
	b	LBB0_377
LBB0_372:                               ;   in Loop: Header=BB0_373 Depth=4
	add	x8, x11, x8
	add	x9, x11, x9
	cmp	x9, #16, lsl #12                ; =65536
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, #16, lsl #12               ; =65536
	csel	x10, xzr, x10, eq
	cmp	x8, #16, lsl #12                ; =65536
	b.hs	LBB0_350
LBB0_373:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB0_375 Depth 5
	sub	x11, x28, x8
	sub	x12, x28, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x28, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_372
; %bb.374:                              ;   in Loop: Header=BB0_373 Depth=4
	mov	x12, #0                         ; =0x0
	add	x13, x20, x8
	add	x14, x20, x9
	add	x15, x20, x10
	add	x16, x26, x8
LBB0_375:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ;         Parent Loop BB0_373 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	rbit.16b	v0, v0
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_375
	b	LBB0_372
LBB0_376:                               ;   in Loop: Header=BB0_377 Depth=4
	add	x8, x11, x8
	add	x9, x11, x9
	cmp	x9, #16, lsl #12                ; =65536
	csel	x9, xzr, x9, eq
	add	x10, x11, x10
	cmp	x10, #16, lsl #12               ; =65536
	csel	x10, xzr, x10, eq
	cmp	x8, #16, lsl #12                ; =65536
	b.hs	LBB0_350
LBB0_377:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB0_379 Depth 5
	sub	x11, x28, x8
	sub	x12, x28, x9
	cmp	x12, x11
	csel	x11, x12, x11, lo
	sub	x12, x28, x10
	cmp	x12, x11
	csel	x11, x12, x11, lo
	cbz	x11, LBB0_376
; %bb.378:                              ;   in Loop: Header=BB0_377 Depth=4
	mov	x12, #0                         ; =0x0
	add	x13, x20, x8
	add	x14, x20, x9
	add	x15, x20, x10
	add	x16, x26, x8
LBB0_379:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ;         Parent Loop BB0_377 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldr	q0, [x13, x12]
	ldr	q1, [x14, x12]
	ldr	q2, [x15, x12]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x16, x12]
	add	x12, x12, #16
	cmp	x12, x11
	b.lo	LBB0_379
	b	LBB0_376
LBB0_380:                               ;   in Loop: Header=BB0_352 Depth=3
	mov	x8, #0                          ; =0x0
	movi.2d	v28, #0000000000000000
	movi.2d	v29, #0000000000000000
	movi.2d	v26, #0000000000000000
	movi.2d	v27, #0000000000000000
	movi.2d	v30, #0000000000000000
	movi.2d	v31, #0000000000000000
	movi.2d	v9, #0000000000000000
	ldp	q0, q1, [sp, #128]              ; 32-byte Folded Reload
	movi.2d	v10, #0000000000000000
	ldp	q21, q20, [sp, #96]             ; 32-byte Folded Reload
	movi.4s	v22, #31
	movi.4s	v23, #1
	movi.16b	v24, #1
	movi.4s	v25, #8
LBB0_381:                               ;   Parent Loop BB0_345 Depth=1
                                        ;     Parent Loop BB0_347 Depth=2
                                        ;       Parent Loop BB0_352 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	d2, [x21, x8]
	ldr	d3, [x26, x8]
	eor.8b	v4, v3, v2
	tbl.16b	v5, { v4 }, v20
	tbl.16b	v4, { v4 }, v21
	and.16b	v6, v0, v22
	and.16b	v7, v1, v22
	ushl.4s	v7, v23, v7
	ushl.4s	v6, v23, v6
	cnt.16b	v16, v4
	cnt.16b	v17, v5
	ushll.8h	v18, v3, #0
	ushll.8h	v19, v2, #0
	cmeq.8h	v18, v19, v18
	mvn.16b	v18, v18
	sshll2.4s	v19, v18, #0
	sshll.4s	v18, v18, #0
	cmeq.8b	v2, v2, v3
	mvn.8b	v2, v2
	ushll.8h	v2, v2, #0
	ushll.4s	v3, v2, #0
	and.16b	v3, v3, v23
	ushll2.4s	v2, v2, #0
	and.16b	v2, v2, v23
	add.4s	v10, v10, v2
	add.4s	v9, v9, v3
	and.16b	v2, v18, v6
	and.16b	v3, v19, v7
	orr.16b	v29, v29, v3
	orr.16b	v28, v28, v2
	udot.4s	v31, v24, v17
	udot.4s	v30, v24, v16
	orr.16b	v27, v27, v5
	orr.16b	v26, v26, v4
	add	x8, x8, #8
	add.4s	v0, v0, v25
	add.4s	v1, v1, v25
	cmp	x8, #16, lsl #12                ; =65536
	b.ne	LBB0_381
; %bb.382:                              ;   in Loop: Header=BB0_352 Depth=3
Ltmp366:
	stp	q10, q9, [sp, #256]             ; 32-byte Folded Spill
	stp	q31, q30, [sp, #224]            ; 32-byte Folded Spill
	stp	q29, q28, [sp, #192]            ; 32-byte Folded Spill
	stp	q27, q26, [sp, #160]            ; 32-byte Folded Spill
	add	x0, sp, #2960
	mov	x1, x22
	mov	x2, x23
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp367:
; %bb.383:                              ;   in Loop: Header=BB0_352 Depth=3
	strb	w27, [sp, #432]
Ltmp368:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp369:
; %bb.384:                              ;   in Loop: Header=BB0_352 Depth=3
Ltmp370:
	mov	x1, x25
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEj
Ltmp371:
; %bb.385:                              ;   in Loop: Header=BB0_352 Depth=3
	strb	w27, [sp, #432]
Ltmp372:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp373:
; %bb.386:                              ;   in Loop: Header=BB0_352 Depth=3
Ltmp374:
	mov	x1, x24
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEj
Ltmp375:
; %bb.387:                              ;   in Loop: Header=BB0_352 Depth=3
	strb	w27, [sp, #432]
Ltmp376:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp377:
; %bb.388:                              ;   in Loop: Header=BB0_352 Depth=3
Ltmp378:
	ldp	q1, q0, [sp, #256]              ; 32-byte Folded Reload
	add.4s	v0, v0, v1
	addv.4s	s0, v0
	fmov	w1, s0
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEj
Ltmp379:
; %bb.389:                              ;   in Loop: Header=BB0_352 Depth=3
	strb	w27, [sp, #432]
Ltmp380:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp381:
; %bb.390:                              ;   in Loop: Header=BB0_352 Depth=3
Ltmp382:
	ldp	q1, q0, [sp, #224]              ; 32-byte Folded Reload
	add.4s	v0, v0, v1
	addv.4s	s0, v0
	fmov	w1, s0
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEj
Ltmp383:
; %bb.391:                              ;   in Loop: Header=BB0_352 Depth=3
	strb	w27, [sp, #432]
Ltmp384:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp385:
; %bb.392:                              ;   in Loop: Header=BB0_352 Depth=3
	ldp	q1, q0, [sp, #192]              ; 32-byte Folded Reload
	orr.16b	v0, v0, v1
	ext.16b	v1, v0, v0, #8
	orr.8b	v0, v0, v1
	fmov	x8, d0
	lsr	x9, x8, #32
	orr	w8, w8, w9
	fmov	s0, w8
	cnt.8b	v0, v0
	addv.8b	b0, v0
	fmov	w1, s0
Ltmp386:
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEi
Ltmp387:
; %bb.393:                              ;   in Loop: Header=BB0_352 Depth=3
	strb	w27, [sp, #432]
Ltmp388:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp389:
; %bb.394:                              ;   in Loop: Header=BB0_352 Depth=3
Ltmp390:
	ldp	q1, q0, [sp, #160]              ; 32-byte Folded Reload
	orr.16b	v0, v0, v1
	ext.16b	v1, v0, v0, #8
	orr.8b	v0, v0, v1
	fmov	x8, d0
	lsr	x9, x8, #32
	orr	w1, w8, w9
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEj
Ltmp391:
; %bb.395:                              ;   in Loop: Header=BB0_352 Depth=3
	mov	w8, #10                         ; =0xa
	strb	w8, [sp, #432]
Ltmp392:
	add	x1, sp, #432
	mov	w2, #1                          ; =0x1
	bl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp393:
	b	LBB0_351
LBB0_396:
	ldp	x8, x9, [sp, #56]               ; 16-byte Folded Reload
	str	x8, [sp, #2960]
	ldur	x8, [x8, #-24]
	add	x19, sp, #2960
	str	x9, [x19, x8]
	add	x0, x19, #8
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
	add	x0, sp, #2960
Lloh57:
	adrp	x8, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh58:
	ldr	x8, [x8, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	add	x1, x8, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x19, #416
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	mov	x0, x20
	bl	__ZdlPv
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	__ZdlPv
	ldrsb	w8, [sp, #359]
	tbz	w8, #31, LBB0_398
; %bb.397:
	ldr	x0, [sp, #336]
	bl	__ZdlPv
LBB0_398:
	mov	w0, #0                          ; =0x0
	b	LBB0_406
LBB0_399:
	ldr	x0, [sp, #4336]
	bl	__ZdlPv
	ldrsb	w8, [sp, #3783]
	tbz	w8, #31, LBB0_341
LBB0_400:
	ldr	x0, [sp, #3760]
	bl	__ZdlPv
	ldr	x8, [sp, #2960]
	ldur	x8, [x8, #-24]
	add	x9, sp, #2960
	add	x8, x9, x8
	ldr	w8, [x8, #32]
	cbz	w8, LBB0_342
LBB0_401:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x21, x0
Ltmp352:
Lloh59:
	adrp	x1, l_.str.76@PAGE
Lloh60:
	add	x1, x1, l_.str.76@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp353:
; %bb.402:
Ltmp355:
Lloh61:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh62:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh63:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh64:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x21
	bl	___cxa_throw
Ltmp356:
	b	LBB0_440
LBB0_403:
	bl	__ZdlPv
LBB0_404:
Lloh65:
	adrp	x8, ___stderrp@GOTPAGE
Lloh66:
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
Lloh67:
	ldr	x0, [x8]
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x8, [x8]
	str	x8, [sp]
Lloh68:
	adrp	x1, l_.str.3@PAGE
Lloh69:
	add	x1, x1, l_.str.3@PAGEOFF
	bl	_fprintf
LBB0_405:
	mov	w0, #1                          ; =0x1
LBB0_406:
	ldur	x8, [x29, #-168]
Lloh70:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh71:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh72:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_433
; %bb.407:
	add	sp, sp, #1, lsl #12             ; =4096
	add	sp, sp, #832
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #160            ; 16-byte Folded Reload
	ret
LBB0_408:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp89:
Lloh73:
	adrp	x1, l_.str.53@PAGE
Lloh74:
	add	x1, x1, l_.str.53@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp90:
; %bb.409:
Ltmp92:
Lloh75:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh76:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh77:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh78:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x26
	bl	___cxa_throw
Ltmp93:
	b	LBB0_440
LBB0_410:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp36:
Lloh79:
	adrp	x1, l_.str.39@PAGE
Lloh80:
	add	x1, x1, l_.str.39@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp37:
	b	LBB0_421
LBB0_411:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp48:
Lloh81:
	adrp	x1, l_.str.41@PAGE
Lloh82:
	add	x1, x1, l_.str.41@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp49:
	b	LBB0_416
LBB0_412:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp51:
Lloh83:
	adrp	x1, l_.str.42@PAGE
Lloh84:
	add	x1, x1, l_.str.42@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp52:
	b	LBB0_416
LBB0_413:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp56:
Lloh85:
	adrp	x1, l_.str.43@PAGE
Lloh86:
	add	x1, x1, l_.str.43@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp57:
	b	LBB0_416
LBB0_414:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp59:
Lloh87:
	adrp	x1, l_.str.44@PAGE
Lloh88:
	add	x1, x1, l_.str.44@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp60:
	b	LBB0_416
LBB0_415:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp62:
Lloh89:
	adrp	x1, l_.str.45@PAGE
Lloh90:
	add	x1, x1, l_.str.45@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp63:
LBB0_416:
Ltmp65:
Lloh91:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh92:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh93:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh94:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x26
	bl	___cxa_throw
Ltmp66:
	b	LBB0_440
LBB0_417:
	ldr	x24, [sp, #88]                  ; 8-byte Folded Reload
LBB0_418:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp41:
Lloh95:
	adrp	x1, l_.str.40@PAGE
Lloh96:
	add	x1, x1, l_.str.40@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp42:
; %bb.419:
Ltmp44:
Lloh97:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh98:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh99:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh100:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x26
	bl	___cxa_throw
Ltmp45:
	b	LBB0_440
LBB0_420:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp33:
Lloh101:
	adrp	x1, l_.str.38@PAGE
Lloh102:
	add	x1, x1, l_.str.38@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp34:
LBB0_421:
Ltmp39:
Lloh103:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh104:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh105:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh106:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x26
	bl	___cxa_throw
Ltmp40:
	b	LBB0_440
LBB0_422:
Ltmp409:
	mov	x24, #0                         ; =0x0
	bl	__ZNSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB9nqe220106Ev
Ltmp410:
	b	LBB0_440
LBB0_423:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp77:
Lloh107:
	adrp	x1, l_.str.48@PAGE
Lloh108:
	add	x1, x1, l_.str.48@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp78:
	b	LBB0_432
LBB0_424:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp72:
Lloh109:
	adrp	x1, l_.str.47@PAGE
Lloh110:
	add	x1, x1, l_.str.47@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp73:
	b	LBB0_432
LBB0_425:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp69:
Lloh111:
	adrp	x1, l_.str.46@PAGE
Lloh112:
	add	x1, x1, l_.str.46@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp70:
	b	LBB0_432
LBB0_426:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp83:
Lloh113:
	adrp	x1, l_.str.49@PAGE
Lloh114:
	add	x1, x1, l_.str.49@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp84:
	b	LBB0_432
LBB0_427:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp98:
Lloh115:
	adrp	x1, l_.str.52@PAGE
Lloh116:
	add	x1, x1, l_.str.52@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp99:
	b	LBB0_432
LBB0_428:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp101:
Lloh117:
	adrp	x1, l_.str.54@PAGE
Lloh118:
	add	x1, x1, l_.str.54@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp102:
	b	LBB0_432
LBB0_429:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp95:
Lloh119:
	adrp	x1, l_.str.50@PAGE
Lloh120:
	add	x1, x1, l_.str.50@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp96:
; %bb.430:
	ldr	x22, [sp, #160]                 ; 8-byte Folded Reload
	b	LBB0_432
LBB0_431:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x26, x0
Ltmp86:
Lloh121:
	adrp	x1, l_.str.51@PAGE
Lloh122:
	add	x1, x1, l_.str.51@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp87:
LBB0_432:
Ltmp104:
Lloh123:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh124:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh125:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh126:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x26
	bl	___cxa_throw
Ltmp105:
	b	LBB0_440
LBB0_433:
	bl	___stack_chk_fail
LBB0_434:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x23, x0
Ltmp215:
Lloh127:
	adrp	x1, l_.str.58@PAGE
Lloh128:
	add	x1, x1, l_.str.58@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp216:
; %bb.435:
Ltmp218:
Lloh129:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh130:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh131:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh132:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x23
	bl	___cxa_throw
Ltmp219:
	b	LBB0_440
LBB0_436:
Ltmp406:
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
Ltmp407:
	b	LBB0_440
LBB0_437:
Ltmp401:
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
Ltmp402:
	b	LBB0_440
LBB0_438:
Ltmp398:
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
Ltmp399:
	b	LBB0_440
LBB0_439:
Ltmp395:
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
Ltmp396:
LBB0_440:
	brk	#0x1
LBB0_441:
Ltmp345:
	b	LBB0_450
LBB0_442:
Ltmp208:
	mov	x19, x1
	mov	x25, x0
	b	LBB0_461
LBB0_443:
Ltmp197:
	mov	x19, x1
	mov	x25, x0
	b	LBB0_467
LBB0_444:
Ltmp354:
	mov	x22, x1
	mov	x25, x0
	mov	x0, x21
	bl	___cxa_free_exception
	b	LBB0_542
LBB0_445:
Ltmp351:
	b	LBB0_447
LBB0_446:
Ltmp348:
LBB0_447:
	mov	x22, x1
	mov	x25, x0
	ldrsb	w8, [x21, #3903]
	tbz	w8, #31, LBB0_451
; %bb.448:
	ldr	x0, [sp, #4336]
	bl	__ZdlPv
	b	LBB0_451
LBB0_449:
Ltmp342:
LBB0_450:
	mov	x22, x1
	mov	x25, x0
LBB0_451:
	ldrsb	w8, [sp, #3783]
	tbz	w8, #31, LBB0_543
; %bb.452:
	ldr	x0, [sp, #3760]
	bl	__ZdlPv
	b	LBB0_543
LBB0_453:
Ltmp339:
	mov	x22, x1
	mov	x25, x0
	b	LBB0_544
LBB0_454:
Ltmp336:
	mov	x25, x0
	mov	x19, x1
	b	LBB0_545
LBB0_455:
Ltmp333:
	mov	x25, x0
	ldrsb	w8, [sp, #359]
	mov	x19, x1
	tbz	w8, #31, LBB0_548
	b	LBB0_546
LBB0_456:
Ltmp217:
	mov	x19, x1
	mov	x25, x0
	mov	x0, x23
	bl	___cxa_free_exception
	b	LBB0_518
LBB0_457:
Ltmp214:
	b	LBB0_459
LBB0_458:
Ltmp211:
LBB0_459:
	mov	x19, x1
	mov	x25, x0
	ldrsb	w8, [sp, #2983]
	tbz	w8, #31, LBB0_461
; %bb.460:
	ldr	x0, [sp, #2960]
	bl	__ZdlPv
LBB0_461:
	ldrsb	w8, [sp, #359]
	tbz	w8, #31, LBB0_475
; %bb.462:
	ldr	x0, [sp, #336]
	bl	__ZdlPv
	b	LBB0_475
LBB0_463:
Ltmp203:
	b	LBB0_465
LBB0_464:
Ltmp200:
LBB0_465:
	mov	x19, x1
	mov	x25, x0
	ldrsb	w8, [sp, #2983]
	tbz	w8, #31, LBB0_467
; %bb.466:
	ldr	x0, [sp, #2960]
	bl	__ZdlPv
LBB0_467:
	ldrsb	w8, [sp, #3783]
	tbz	w8, #31, LBB0_520
; %bb.468:
	ldr	x0, [sp, #3760]
	bl	__ZdlPv
	b	LBB0_520
LBB0_469:
Ltmp119:
	mov	x19, x1
	mov	x25, x0
	b	LBB0_521
LBB0_470:
Ltmp116:
	mov	x19, x1
	mov	x25, x0
	b	LBB0_522
LBB0_471:
Ltmp113:
	mov	x25, x0
	mov	x19, x1
	b	LBB0_523
LBB0_472:
Ltmp110:
	mov	x25, x0
	ldrsb	w8, [sp, #311]
	mov	x19, x1
	tbz	w8, #31, LBB0_525
	b	LBB0_524
LBB0_473:
Ltmp359:
	b	LBB0_493
LBB0_474:
Ltmp397:
	mov	x19, x1
	mov	x25, x0
LBB0_475:
Lloh133:
	adrp	x27, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh134:
	ldr	x27, [x27, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	ldr	x23, [x27]
	ldr	x24, [x27, #24]
	b	LBB0_519
LBB0_476:
Ltmp400:
	b	LBB0_484
LBB0_477:
Ltmp403:
	b	LBB0_479
LBB0_478:
Ltmp408:
LBB0_479:
	mov	x25, x0
	mov	x19, x1
	b	LBB0_548
LBB0_480:
Ltmp224:
	b	LBB0_517
LBB0_481:
Ltmp10:
	mov	x19, x1
	mov	x25, x0
	cbnz	w19, LBB0_548
	b	LBB0_551
LBB0_482:
Ltmp305:
	b	LBB0_517
LBB0_483:
Ltmp192:
LBB0_484:
	mov	x19, x1
	mov	x25, x0
	b	LBB0_520
LBB0_485:
Ltmp22:
	mov	x19, x1
	mov	x25, x0
	b	LBB0_534
LBB0_486:
Ltmp19:
	mov	x19, x1
	mov	x25, x0
	b	LBB0_536
LBB0_487:
Ltmp25:
	mov	x19, x1
	mov	x25, x0
	b	LBB0_532
LBB0_488:
Ltmp16:
	mov	x19, x1
	mov	x25, x0
	b	LBB0_538
LBB0_489:
Ltmp13:
	mov	x25, x0
	mov	x19, x1
	cbnz	w1, LBB0_548
	b	LBB0_551
LBB0_490:
Ltmp330:
	b	LBB0_517
LBB0_491:
Ltmp365:
	mov	x22, x1
	mov	x25, x0
	b	LBB0_541
LBB0_492:
Ltmp362:
LBB0_493:
	mov	x22, x1
	mov	x25, x0
	b	LBB0_542
LBB0_494:
Ltmp88:
	b	LBB0_515
LBB0_495:
Ltmp97:
	mov	x19, x1
	mov	x25, x0
	mov	x0, x26
	bl	___cxa_free_exception
	ldr	x22, [sp, #160]                 ; 8-byte Folded Reload
	b	LBB0_529
LBB0_496:
Ltmp103:
	b	LBB0_515
LBB0_497:
Ltmp100:
	b	LBB0_515
LBB0_498:
Ltmp85:
	b	LBB0_515
LBB0_499:
Ltmp71:
	b	LBB0_515
LBB0_500:
Ltmp74:
	b	LBB0_515
LBB0_501:
Ltmp79:
	b	LBB0_515
LBB0_502:
Ltmp35:
	b	LBB0_515
LBB0_503:
Ltmp64:
	b	LBB0_515
LBB0_504:
Ltmp61:
	b	LBB0_515
LBB0_505:
Ltmp58:
	b	LBB0_515
LBB0_506:
Ltmp53:
	b	LBB0_515
LBB0_507:
Ltmp50:
	b	LBB0_515
LBB0_508:
Ltmp38:
	b	LBB0_515
LBB0_509:
Ltmp28:
	b	LBB0_528
LBB0_510:
Ltmp43:
	b	LBB0_515
LBB0_511:
Ltmp302:
	b	LBB0_517
LBB0_512:
Ltmp82:
	b	LBB0_528
LBB0_513:
Ltmp94:
	b	LBB0_528
LBB0_514:
Ltmp91:
LBB0_515:
	mov	x19, x1
	mov	x25, x0
	mov	x0, x26
	bl	___cxa_free_exception
	b	LBB0_529
LBB0_516:
Ltmp289:
LBB0_517:
	mov	x19, x1
	mov	x25, x0
LBB0_518:
Lloh135:
	adrp	x27, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh136:
	ldr	x27, [x27, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	ldr	x23, [x27]
	str	x23, [sp, #3760]
	ldr	x24, [x27, #24]
	ldur	x8, [x23, #-24]
	add	x26, sp, #3760
	str	x24, [x26, x8]
	add	x0, x26, #8
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
	add	x0, sp, #3760
	add	x1, x27, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x26, #416
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
LBB0_519:
	str	x23, [sp, #4336]
	ldur	x8, [x23, #-24]
	add	x23, sp, #1, lsl #12            ; =4096
	add	x23, x23, #240
	str	x24, [x23, x8]
	add	x0, x23, #8
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
	add	x0, sp, #1, lsl #12             ; =4096
	add	x0, x0, #240
	add	x1, x27, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x23, #416
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
LBB0_520:
	mov	x0, x22
	bl	__ZdlPv
LBB0_521:
	mov	x0, x21
	bl	__ZdlPv
LBB0_522:
	mov	x0, x20
	bl	__ZdlPv
                                        ; kill: def $w19 killed $w19 killed $x19 def $x19
LBB0_523:
	ldrsb	w8, [sp, #311]
	tbz	w8, #31, LBB0_525
LBB0_524:
	ldr	x0, [sp, #288]
	bl	__ZdlPv
LBB0_525:
	ldrsb	w8, [sp, #335]
	tbz	w8, #31, LBB0_548
; %bb.526:
	ldr	x0, [sp, #312]
	b	LBB0_547
LBB0_527:
Ltmp411:
LBB0_528:
	mov	x19, x1
	mov	x25, x0
LBB0_529:
	cbz	x23, LBB0_531
; %bb.530:
	mov	x0, x23
	bl	__ZdlPv
LBB0_531:
	cbz	x24, LBB0_533
LBB0_532:
	mov	x0, x24
	bl	__ZdlPv
LBB0_533:
	cbz	x22, LBB0_535
LBB0_534:
	mov	x0, x22
	bl	__ZdlPv
LBB0_535:
	cbz	x21, LBB0_537
LBB0_536:
	mov	x0, x21
	bl	__ZdlPv
LBB0_537:
	cbz	x20, LBB0_539
LBB0_538:
	mov	x0, x20
	bl	__ZdlPv
LBB0_539:
                                        ; kill: def $w19 killed $w19 killed $x19 def $x19
	b	LBB0_548
LBB0_540:
Ltmp394:
	mov	x22, x1
	mov	x25, x0
	mov	x0, x26
	bl	__ZdlPv
LBB0_541:
	mov	x0, x21
	bl	__ZdlPv
LBB0_542:
	ldp	x8, x9, [sp, #56]               ; 16-byte Folded Reload
	str	x8, [sp, #2960]
	ldur	x8, [x8, #-24]
	add	x19, sp, #2960
	str	x9, [x19, x8]
	add	x0, x19, #8
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
	add	x0, sp, #2960
Lloh137:
	adrp	x8, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh138:
	ldr	x8, [x8, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	add	x1, x8, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x19, #416
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
LBB0_543:
	mov	x0, x20
	bl	__ZdlPv
LBB0_544:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	__ZdlPv
	mov	x19, x22
LBB0_545:
	ldrsb	w8, [sp, #359]
	tbz	w8, #31, LBB0_548
LBB0_546:
	ldr	x0, [sp, #336]
LBB0_547:
	bl	__ZdlPv
LBB0_548:
	cmp	w19, #1
	b.ne	LBB0_551
; %bb.549:
	mov	x0, x25
	bl	___cxa_begin_catch
Lloh139:
	adrp	x8, ___stderrp@GOTPAGE
Lloh140:
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
Lloh141:
	ldr	x19, [x8]
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	str	x0, [sp]
Lloh142:
	adrp	x1, l_.str.4@PAGE
Lloh143:
	add	x1, x1, l_.str.4@PAGEOFF
	mov	x0, x19
	bl	_fprintf
Ltmp412:
	bl	___cxa_end_catch
Ltmp413:
	b	LBB0_405
LBB0_550:
Ltmp414:
	mov	x25, x0
LBB0_551:
	mov	x0, x25
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2, Lloh3, Lloh4
	.loh AdrpAdd	Lloh5, Lloh6
	.loh AdrpAdd	Lloh7, Lloh8
	.loh AdrpAdd	Lloh9, Lloh10
	.loh AdrpAdd	Lloh11, Lloh12
	.loh AdrpAddLdr	Lloh13, Lloh14, Lloh15
	.loh AdrpAddLdr	Lloh16, Lloh17, Lloh18
	.loh AdrpAdd	Lloh19, Lloh20
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpAdd	Lloh23, Lloh24
	.loh AdrpAdd	Lloh33, Lloh34
	.loh AdrpAdd	Lloh31, Lloh32
	.loh AdrpAdd	Lloh29, Lloh30
	.loh AdrpAdd	Lloh27, Lloh28
	.loh AdrpAdd	Lloh25, Lloh26
	.loh AdrpLdrGot	Lloh37, Lloh38
	.loh AdrpAdd	Lloh35, Lloh36
	.loh AdrpAdd	Lloh39, Lloh40
	.loh AdrpAdd	Lloh41, Lloh42
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpAdrp	Lloh49, Lloh51
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpAdrp	Lloh47, Lloh49
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpAdrp	Lloh45, Lloh47
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpAdrp	Lloh43, Lloh45
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpAdd	Lloh55, Lloh56
	.loh AdrpAdd	Lloh53, Lloh54
	.loh AdrpLdrGot	Lloh57, Lloh58
	.loh AdrpAdd	Lloh59, Lloh60
	.loh AdrpLdrGot	Lloh63, Lloh64
	.loh AdrpLdrGot	Lloh61, Lloh62
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpLdrGotLdr	Lloh65, Lloh66, Lloh67
	.loh AdrpLdrGotLdr	Lloh70, Lloh71, Lloh72
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpLdrGot	Lloh77, Lloh78
	.loh AdrpLdrGot	Lloh75, Lloh76
	.loh AdrpAdd	Lloh79, Lloh80
	.loh AdrpAdd	Lloh81, Lloh82
	.loh AdrpAdd	Lloh83, Lloh84
	.loh AdrpAdd	Lloh85, Lloh86
	.loh AdrpAdd	Lloh87, Lloh88
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpLdrGot	Lloh93, Lloh94
	.loh AdrpLdrGot	Lloh91, Lloh92
	.loh AdrpAdd	Lloh95, Lloh96
	.loh AdrpLdrGot	Lloh99, Lloh100
	.loh AdrpLdrGot	Lloh97, Lloh98
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpLdrGot	Lloh105, Lloh106
	.loh AdrpLdrGot	Lloh103, Lloh104
	.loh AdrpAdd	Lloh107, Lloh108
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpAdd	Lloh111, Lloh112
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpAdd	Lloh117, Lloh118
	.loh AdrpAdd	Lloh119, Lloh120
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpLdrGot	Lloh125, Lloh126
	.loh AdrpLdrGot	Lloh123, Lloh124
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpLdrGot	Lloh131, Lloh132
	.loh AdrpLdrGot	Lloh129, Lloh130
	.loh AdrpLdrGot	Lloh133, Lloh134
	.loh AdrpLdrGot	Lloh135, Lloh136
	.loh AdrpLdrGot	Lloh137, Lloh138
	.loh AdrpAdd	Lloh142, Lloh143
	.loh AdrpLdrGotLdr	Lloh139, Lloh140, Lloh141
	.loh AdrpLdrGot	Lloh0, Lloh1
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp9-Ltmp0                    ;   Call between Ltmp0 and Ltmp9
	.uleb128 Ltmp10-Lfunc_begin0            ;     jumps to Ltmp10
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp11-Lfunc_begin0            ; >> Call Site 3 <<
	.uleb128 Ltmp12-Ltmp11                  ;   Call between Ltmp11 and Ltmp12
	.uleb128 Ltmp13-Lfunc_begin0            ;     jumps to Ltmp13
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp12-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp14-Ltmp12                  ;   Call between Ltmp12 and Ltmp14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp14-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp15-Ltmp14                  ;   Call between Ltmp14 and Ltmp15
	.uleb128 Ltmp16-Lfunc_begin0            ;     jumps to Ltmp16
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp17-Ltmp15                  ;   Call between Ltmp15 and Ltmp17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp17-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp18-Ltmp17                  ;   Call between Ltmp17 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin0            ;     jumps to Ltmp19
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp18-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp20-Ltmp18                  ;   Call between Ltmp18 and Ltmp20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin0            ;     jumps to Ltmp22
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp21-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp23-Ltmp21                  ;   Call between Ltmp21 and Ltmp23
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp23-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp24-Ltmp23                  ;   Call between Ltmp23 and Ltmp24
	.uleb128 Ltmp25-Lfunc_begin0            ;     jumps to Ltmp25
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp24-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp26-Ltmp24                  ;   Call between Ltmp24 and Ltmp26
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp26-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp27-Ltmp26                  ;   Call between Ltmp26 and Ltmp27
	.uleb128 Ltmp28-Lfunc_begin0            ;     jumps to Ltmp28
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp29-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp47-Ltmp29                  ;   Call between Ltmp29 and Ltmp47
	.uleb128 Ltmp82-Lfunc_begin0            ;     jumps to Ltmp82
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp47-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp54-Ltmp47                  ;   Call between Ltmp47 and Ltmp54
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp54-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp68-Ltmp54                  ;   Call between Ltmp54 and Ltmp68
	.uleb128 Ltmp82-Lfunc_begin0            ;     jumps to Ltmp82
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp68-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp75-Ltmp68                  ;   Call between Ltmp68 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp81-Ltmp75                  ;   Call between Ltmp75 and Ltmp81
	.uleb128 Ltmp82-Lfunc_begin0            ;     jumps to Ltmp82
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp81-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp404-Ltmp81                 ;   Call between Ltmp81 and Ltmp404
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp404-Lfunc_begin0           ; >> Call Site 20 <<
	.uleb128 Ltmp405-Ltmp404                ;   Call between Ltmp404 and Ltmp405
	.uleb128 Ltmp408-Lfunc_begin0           ;     jumps to Ltmp408
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp405-Lfunc_begin0           ; >> Call Site 21 <<
	.uleb128 Ltmp106-Ltmp405                ;   Call between Ltmp405 and Ltmp106
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin0           ; >> Call Site 22 <<
	.uleb128 Ltmp107-Ltmp106                ;   Call between Ltmp106 and Ltmp107
	.uleb128 Ltmp403-Lfunc_begin0           ;     jumps to Ltmp403
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp107-Lfunc_begin0           ; >> Call Site 23 <<
	.uleb128 Ltmp108-Ltmp107                ;   Call between Ltmp107 and Ltmp108
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp108-Lfunc_begin0           ; >> Call Site 24 <<
	.uleb128 Ltmp109-Ltmp108                ;   Call between Ltmp108 and Ltmp109
	.uleb128 Ltmp110-Lfunc_begin0           ;     jumps to Ltmp110
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp111-Lfunc_begin0           ; >> Call Site 25 <<
	.uleb128 Ltmp112-Ltmp111                ;   Call between Ltmp111 and Ltmp112
	.uleb128 Ltmp113-Lfunc_begin0           ;     jumps to Ltmp113
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp112-Lfunc_begin0           ; >> Call Site 26 <<
	.uleb128 Ltmp114-Ltmp112                ;   Call between Ltmp112 and Ltmp114
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp114-Lfunc_begin0           ; >> Call Site 27 <<
	.uleb128 Ltmp115-Ltmp114                ;   Call between Ltmp114 and Ltmp115
	.uleb128 Ltmp116-Lfunc_begin0           ;     jumps to Ltmp116
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp115-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp117-Ltmp115                ;   Call between Ltmp115 and Ltmp117
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp117-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp118-Ltmp117                ;   Call between Ltmp117 and Ltmp118
	.uleb128 Ltmp119-Lfunc_begin0           ;     jumps to Ltmp119
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp118-Lfunc_begin0           ; >> Call Site 30 <<
	.uleb128 Ltmp120-Ltmp118                ;   Call between Ltmp118 and Ltmp120
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp120-Lfunc_begin0           ; >> Call Site 31 <<
	.uleb128 Ltmp191-Ltmp120                ;   Call between Ltmp120 and Ltmp191
	.uleb128 Ltmp192-Lfunc_begin0           ;     jumps to Ltmp192
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp193-Lfunc_begin0           ; >> Call Site 32 <<
	.uleb128 Ltmp194-Ltmp193                ;   Call between Ltmp193 and Ltmp194
	.uleb128 Ltmp400-Lfunc_begin0           ;     jumps to Ltmp400
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp194-Lfunc_begin0           ; >> Call Site 33 <<
	.uleb128 Ltmp195-Ltmp194                ;   Call between Ltmp194 and Ltmp195
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp195-Lfunc_begin0           ; >> Call Site 34 <<
	.uleb128 Ltmp196-Ltmp195                ;   Call between Ltmp195 and Ltmp196
	.uleb128 Ltmp197-Lfunc_begin0           ;     jumps to Ltmp197
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp198-Lfunc_begin0           ; >> Call Site 35 <<
	.uleb128 Ltmp199-Ltmp198                ;   Call between Ltmp198 and Ltmp199
	.uleb128 Ltmp200-Lfunc_begin0           ;     jumps to Ltmp200
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp201-Lfunc_begin0           ; >> Call Site 36 <<
	.uleb128 Ltmp202-Ltmp201                ;   Call between Ltmp201 and Ltmp202
	.uleb128 Ltmp203-Lfunc_begin0           ;     jumps to Ltmp203
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp204-Lfunc_begin0           ; >> Call Site 37 <<
	.uleb128 Ltmp205-Ltmp204                ;   Call between Ltmp204 and Ltmp205
	.uleb128 Ltmp397-Lfunc_begin0           ;     jumps to Ltmp397
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp205-Lfunc_begin0           ; >> Call Site 38 <<
	.uleb128 Ltmp206-Ltmp205                ;   Call between Ltmp205 and Ltmp206
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp206-Lfunc_begin0           ; >> Call Site 39 <<
	.uleb128 Ltmp207-Ltmp206                ;   Call between Ltmp206 and Ltmp207
	.uleb128 Ltmp208-Lfunc_begin0           ;     jumps to Ltmp208
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp209-Lfunc_begin0           ; >> Call Site 40 <<
	.uleb128 Ltmp210-Ltmp209                ;   Call between Ltmp209 and Ltmp210
	.uleb128 Ltmp211-Lfunc_begin0           ;     jumps to Ltmp211
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp212-Lfunc_begin0           ; >> Call Site 41 <<
	.uleb128 Ltmp213-Ltmp212                ;   Call between Ltmp212 and Ltmp213
	.uleb128 Ltmp214-Lfunc_begin0           ;     jumps to Ltmp214
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp220-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp223-Ltmp220                ;   Call between Ltmp220 and Ltmp223
	.uleb128 Ltmp224-Lfunc_begin0           ;     jumps to Ltmp224
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp223-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp225-Ltmp223                ;   Call between Ltmp223 and Ltmp225
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp225-Lfunc_begin0           ; >> Call Site 44 <<
	.uleb128 Ltmp288-Ltmp225                ;   Call between Ltmp225 and Ltmp288
	.uleb128 Ltmp289-Lfunc_begin0           ;     jumps to Ltmp289
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp290-Lfunc_begin0           ; >> Call Site 45 <<
	.uleb128 Ltmp301-Ltmp290                ;   Call between Ltmp290 and Ltmp301
	.uleb128 Ltmp302-Lfunc_begin0           ;     jumps to Ltmp302
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp303-Lfunc_begin0           ; >> Call Site 46 <<
	.uleb128 Ltmp304-Ltmp303                ;   Call between Ltmp303 and Ltmp304
	.uleb128 Ltmp305-Lfunc_begin0           ;     jumps to Ltmp305
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp306-Lfunc_begin0           ; >> Call Site 47 <<
	.uleb128 Ltmp329-Ltmp306                ;   Call between Ltmp306 and Ltmp329
	.uleb128 Ltmp330-Lfunc_begin0           ;     jumps to Ltmp330
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp331-Lfunc_begin0           ; >> Call Site 48 <<
	.uleb128 Ltmp332-Ltmp331                ;   Call between Ltmp331 and Ltmp332
	.uleb128 Ltmp333-Lfunc_begin0           ;     jumps to Ltmp333
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp334-Lfunc_begin0           ; >> Call Site 49 <<
	.uleb128 Ltmp335-Ltmp334                ;   Call between Ltmp334 and Ltmp335
	.uleb128 Ltmp336-Lfunc_begin0           ;     jumps to Ltmp336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp335-Lfunc_begin0           ; >> Call Site 50 <<
	.uleb128 Ltmp337-Ltmp335                ;   Call between Ltmp335 and Ltmp337
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp337-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp338-Ltmp337                ;   Call between Ltmp337 and Ltmp338
	.uleb128 Ltmp339-Lfunc_begin0           ;     jumps to Ltmp339
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp338-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp340-Ltmp338                ;   Call between Ltmp338 and Ltmp340
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp340-Lfunc_begin0           ; >> Call Site 53 <<
	.uleb128 Ltmp341-Ltmp340                ;   Call between Ltmp340 and Ltmp341
	.uleb128 Ltmp342-Lfunc_begin0           ;     jumps to Ltmp342
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp343-Lfunc_begin0           ; >> Call Site 54 <<
	.uleb128 Ltmp344-Ltmp343                ;   Call between Ltmp343 and Ltmp344
	.uleb128 Ltmp345-Lfunc_begin0           ;     jumps to Ltmp345
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp346-Lfunc_begin0           ; >> Call Site 55 <<
	.uleb128 Ltmp347-Ltmp346                ;   Call between Ltmp346 and Ltmp347
	.uleb128 Ltmp348-Lfunc_begin0           ;     jumps to Ltmp348
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp349-Lfunc_begin0           ; >> Call Site 56 <<
	.uleb128 Ltmp350-Ltmp349                ;   Call between Ltmp349 and Ltmp350
	.uleb128 Ltmp351-Lfunc_begin0           ;     jumps to Ltmp351
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp357-Lfunc_begin0           ; >> Call Site 57 <<
	.uleb128 Ltmp358-Ltmp357                ;   Call between Ltmp357 and Ltmp358
	.uleb128 Ltmp359-Lfunc_begin0           ;     jumps to Ltmp359
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp360-Lfunc_begin0           ; >> Call Site 58 <<
	.uleb128 Ltmp361-Ltmp360                ;   Call between Ltmp360 and Ltmp361
	.uleb128 Ltmp362-Lfunc_begin0           ;     jumps to Ltmp362
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp361-Lfunc_begin0           ; >> Call Site 59 <<
	.uleb128 Ltmp363-Ltmp361                ;   Call between Ltmp361 and Ltmp363
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp363-Lfunc_begin0           ; >> Call Site 60 <<
	.uleb128 Ltmp364-Ltmp363                ;   Call between Ltmp363 and Ltmp364
	.uleb128 Ltmp365-Lfunc_begin0           ;     jumps to Ltmp365
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp364-Lfunc_begin0           ; >> Call Site 61 <<
	.uleb128 Ltmp366-Ltmp364                ;   Call between Ltmp364 and Ltmp366
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp366-Lfunc_begin0           ; >> Call Site 62 <<
	.uleb128 Ltmp393-Ltmp366                ;   Call between Ltmp366 and Ltmp393
	.uleb128 Ltmp394-Lfunc_begin0           ;     jumps to Ltmp394
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp393-Lfunc_begin0           ; >> Call Site 63 <<
	.uleb128 Ltmp352-Ltmp393                ;   Call between Ltmp393 and Ltmp352
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp352-Lfunc_begin0           ; >> Call Site 64 <<
	.uleb128 Ltmp353-Ltmp352                ;   Call between Ltmp352 and Ltmp353
	.uleb128 Ltmp354-Lfunc_begin0           ;     jumps to Ltmp354
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp355-Lfunc_begin0           ; >> Call Site 65 <<
	.uleb128 Ltmp356-Ltmp355                ;   Call between Ltmp355 and Ltmp356
	.uleb128 Ltmp359-Lfunc_begin0           ;     jumps to Ltmp359
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp356-Lfunc_begin0           ; >> Call Site 66 <<
	.uleb128 Ltmp89-Ltmp356                 ;   Call between Ltmp356 and Ltmp89
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp89-Lfunc_begin0            ; >> Call Site 67 <<
	.uleb128 Ltmp90-Ltmp89                  ;   Call between Ltmp89 and Ltmp90
	.uleb128 Ltmp91-Lfunc_begin0            ;     jumps to Ltmp91
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp92-Lfunc_begin0            ; >> Call Site 68 <<
	.uleb128 Ltmp93-Ltmp92                  ;   Call between Ltmp92 and Ltmp93
	.uleb128 Ltmp94-Lfunc_begin0            ;     jumps to Ltmp94
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp93-Lfunc_begin0            ; >> Call Site 69 <<
	.uleb128 Ltmp36-Ltmp93                  ;   Call between Ltmp93 and Ltmp36
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 70 <<
	.uleb128 Ltmp37-Ltmp36                  ;   Call between Ltmp36 and Ltmp37
	.uleb128 Ltmp38-Lfunc_begin0            ;     jumps to Ltmp38
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp37-Lfunc_begin0            ; >> Call Site 71 <<
	.uleb128 Ltmp48-Ltmp37                  ;   Call between Ltmp37 and Ltmp48
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp48-Lfunc_begin0            ; >> Call Site 72 <<
	.uleb128 Ltmp49-Ltmp48                  ;   Call between Ltmp48 and Ltmp49
	.uleb128 Ltmp50-Lfunc_begin0            ;     jumps to Ltmp50
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp49-Lfunc_begin0            ; >> Call Site 73 <<
	.uleb128 Ltmp51-Ltmp49                  ;   Call between Ltmp49 and Ltmp51
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp51-Lfunc_begin0            ; >> Call Site 74 <<
	.uleb128 Ltmp52-Ltmp51                  ;   Call between Ltmp51 and Ltmp52
	.uleb128 Ltmp53-Lfunc_begin0            ;     jumps to Ltmp53
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp52-Lfunc_begin0            ; >> Call Site 75 <<
	.uleb128 Ltmp56-Ltmp52                  ;   Call between Ltmp52 and Ltmp56
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp56-Lfunc_begin0            ; >> Call Site 76 <<
	.uleb128 Ltmp57-Ltmp56                  ;   Call between Ltmp56 and Ltmp57
	.uleb128 Ltmp58-Lfunc_begin0            ;     jumps to Ltmp58
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp57-Lfunc_begin0            ; >> Call Site 77 <<
	.uleb128 Ltmp59-Ltmp57                  ;   Call between Ltmp57 and Ltmp59
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp59-Lfunc_begin0            ; >> Call Site 78 <<
	.uleb128 Ltmp60-Ltmp59                  ;   Call between Ltmp59 and Ltmp60
	.uleb128 Ltmp61-Lfunc_begin0            ;     jumps to Ltmp61
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp60-Lfunc_begin0            ; >> Call Site 79 <<
	.uleb128 Ltmp62-Ltmp60                  ;   Call between Ltmp60 and Ltmp62
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp62-Lfunc_begin0            ; >> Call Site 80 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin0            ;     jumps to Ltmp64
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp65-Lfunc_begin0            ; >> Call Site 81 <<
	.uleb128 Ltmp66-Ltmp65                  ;   Call between Ltmp65 and Ltmp66
	.uleb128 Ltmp411-Lfunc_begin0           ;     jumps to Ltmp411
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp66-Lfunc_begin0            ; >> Call Site 82 <<
	.uleb128 Ltmp41-Ltmp66                  ;   Call between Ltmp66 and Ltmp41
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp41-Lfunc_begin0            ; >> Call Site 83 <<
	.uleb128 Ltmp42-Ltmp41                  ;   Call between Ltmp41 and Ltmp42
	.uleb128 Ltmp43-Lfunc_begin0            ;     jumps to Ltmp43
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp44-Lfunc_begin0            ; >> Call Site 84 <<
	.uleb128 Ltmp45-Ltmp44                  ;   Call between Ltmp44 and Ltmp45
	.uleb128 Ltmp411-Lfunc_begin0           ;     jumps to Ltmp411
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp45-Lfunc_begin0            ; >> Call Site 85 <<
	.uleb128 Ltmp33-Ltmp45                  ;   Call between Ltmp45 and Ltmp33
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp33-Lfunc_begin0            ; >> Call Site 86 <<
	.uleb128 Ltmp34-Ltmp33                  ;   Call between Ltmp33 and Ltmp34
	.uleb128 Ltmp35-Lfunc_begin0            ;     jumps to Ltmp35
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp39-Lfunc_begin0            ; >> Call Site 87 <<
	.uleb128 Ltmp410-Ltmp39                 ;   Call between Ltmp39 and Ltmp410
	.uleb128 Ltmp411-Lfunc_begin0           ;     jumps to Ltmp411
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp410-Lfunc_begin0           ; >> Call Site 88 <<
	.uleb128 Ltmp77-Ltmp410                 ;   Call between Ltmp410 and Ltmp77
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp77-Lfunc_begin0            ; >> Call Site 89 <<
	.uleb128 Ltmp78-Ltmp77                  ;   Call between Ltmp77 and Ltmp78
	.uleb128 Ltmp79-Lfunc_begin0            ;     jumps to Ltmp79
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp78-Lfunc_begin0            ; >> Call Site 90 <<
	.uleb128 Ltmp72-Ltmp78                  ;   Call between Ltmp78 and Ltmp72
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin0            ; >> Call Site 91 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin0            ;     jumps to Ltmp74
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp73-Lfunc_begin0            ; >> Call Site 92 <<
	.uleb128 Ltmp69-Ltmp73                  ;   Call between Ltmp73 and Ltmp69
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp69-Lfunc_begin0            ; >> Call Site 93 <<
	.uleb128 Ltmp70-Ltmp69                  ;   Call between Ltmp69 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin0            ;     jumps to Ltmp71
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp70-Lfunc_begin0            ; >> Call Site 94 <<
	.uleb128 Ltmp83-Ltmp70                  ;   Call between Ltmp70 and Ltmp83
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp83-Lfunc_begin0            ; >> Call Site 95 <<
	.uleb128 Ltmp84-Ltmp83                  ;   Call between Ltmp83 and Ltmp84
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp84-Lfunc_begin0            ; >> Call Site 96 <<
	.uleb128 Ltmp98-Ltmp84                  ;   Call between Ltmp84 and Ltmp98
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp98-Lfunc_begin0            ; >> Call Site 97 <<
	.uleb128 Ltmp99-Ltmp98                  ;   Call between Ltmp98 and Ltmp99
	.uleb128 Ltmp100-Lfunc_begin0           ;     jumps to Ltmp100
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp99-Lfunc_begin0            ; >> Call Site 98 <<
	.uleb128 Ltmp101-Ltmp99                 ;   Call between Ltmp99 and Ltmp101
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp101-Lfunc_begin0           ; >> Call Site 99 <<
	.uleb128 Ltmp102-Ltmp101                ;   Call between Ltmp101 and Ltmp102
	.uleb128 Ltmp103-Lfunc_begin0           ;     jumps to Ltmp103
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp102-Lfunc_begin0           ; >> Call Site 100 <<
	.uleb128 Ltmp95-Ltmp102                 ;   Call between Ltmp102 and Ltmp95
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp95-Lfunc_begin0            ; >> Call Site 101 <<
	.uleb128 Ltmp96-Ltmp95                  ;   Call between Ltmp95 and Ltmp96
	.uleb128 Ltmp97-Lfunc_begin0            ;     jumps to Ltmp97
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp96-Lfunc_begin0            ; >> Call Site 102 <<
	.uleb128 Ltmp86-Ltmp96                  ;   Call between Ltmp96 and Ltmp86
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin0            ; >> Call Site 103 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.uleb128 Ltmp88-Lfunc_begin0            ;     jumps to Ltmp88
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp104-Lfunc_begin0           ; >> Call Site 104 <<
	.uleb128 Ltmp105-Ltmp104                ;   Call between Ltmp104 and Ltmp105
	.uleb128 Ltmp411-Lfunc_begin0           ;     jumps to Ltmp411
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp105-Lfunc_begin0           ; >> Call Site 105 <<
	.uleb128 Ltmp215-Ltmp105                ;   Call between Ltmp105 and Ltmp215
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp215-Lfunc_begin0           ; >> Call Site 106 <<
	.uleb128 Ltmp216-Ltmp215                ;   Call between Ltmp215 and Ltmp216
	.uleb128 Ltmp217-Lfunc_begin0           ;     jumps to Ltmp217
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp218-Lfunc_begin0           ; >> Call Site 107 <<
	.uleb128 Ltmp219-Ltmp218                ;   Call between Ltmp218 and Ltmp219
	.uleb128 Ltmp224-Lfunc_begin0           ;     jumps to Ltmp224
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp406-Lfunc_begin0           ; >> Call Site 108 <<
	.uleb128 Ltmp407-Ltmp406                ;   Call between Ltmp406 and Ltmp407
	.uleb128 Ltmp408-Lfunc_begin0           ;     jumps to Ltmp408
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp401-Lfunc_begin0           ; >> Call Site 109 <<
	.uleb128 Ltmp402-Ltmp401                ;   Call between Ltmp401 and Ltmp402
	.uleb128 Ltmp403-Lfunc_begin0           ;     jumps to Ltmp403
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp398-Lfunc_begin0           ; >> Call Site 110 <<
	.uleb128 Ltmp399-Ltmp398                ;   Call between Ltmp398 and Ltmp399
	.uleb128 Ltmp400-Lfunc_begin0           ;     jumps to Ltmp400
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp395-Lfunc_begin0           ; >> Call Site 111 <<
	.uleb128 Ltmp396-Ltmp395                ;   Call between Ltmp395 and Ltmp396
	.uleb128 Ltmp397-Lfunc_begin0           ;     jumps to Ltmp397
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp396-Lfunc_begin0           ; >> Call Site 112 <<
	.uleb128 Ltmp412-Ltmp396                ;   Call between Ltmp396 and Ltmp412
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp412-Lfunc_begin0           ; >> Call Site 113 <<
	.uleb128 Ltmp413-Ltmp412                ;   Call between Ltmp412 and Ltmp413
	.uleb128 Ltmp414-Lfunc_begin0           ;     jumps to Ltmp414
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp413-Lfunc_begin0           ; >> Call Site 114 <<
	.uleb128 Lfunc_end0-Ltmp413             ;   Call between Ltmp413 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp768:                                ; TypeInfo 1
	.long	__ZTISt9exception@GOT-Ltmp768
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv
	.weak_def_can_be_hidden	__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv
	.p2align	2
__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv: ; @_ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #336]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #352]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #368]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #384]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #400]            ; 16-byte Folded Spill
	add	x29, sp, #400
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh144:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh145:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh146:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
Ltmp415:
	mov	x0, sp
	mov	w1, #1                          ; =0x1
	mov	w2, #2                          ; =0x2
	bl	__ZN13TESTQuarkHighC1Emm
Ltmp416:
; %bb.1:
	mov	w19, #0                         ; =0x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	sub	x20, x29, #192
	add	x21, sp, #112
LBB1_2:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_3 Depth 2
                                        ;       Child Loop BB1_4 Depth 3
                                        ;         Child Loop BB1_8 Depth 4
	mov	w22, #0                         ; =0x0
	lsl	w23, w19, #4
LBB1_3:                                 ;   Parent Loop BB1_2 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB1_4 Depth 3
                                        ;         Child Loop BB1_8 Depth 4
	mov	w24, #0                         ; =0x0
	lsl	w25, w22, #4
	eor	w26, w22, w19
LBB1_4:                                 ;   Parent Loop BB1_2 Depth=1
                                        ;     Parent Loop BB1_3 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB1_8 Depth 4
	dup.16b	v0, w24
	stp	q0, q0, [x29, #-192]
	add	w8, w24, #3
	and	w8, w8, #0xf
	orr	w8, w8, w23
	dup.16b	v0, w8
	stp	q0, q0, [x20, #32]
	add	w8, w24, #9
	and	w8, w8, #0xf
	orr	w8, w8, w25
	dup.16b	v0, w8
	stp	q0, q0, [x20, #64]
	movi.16b	v0, #165
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
Ltmp417:
	mov	x0, sp
	sub	x1, x29, #192
	add	x3, sp, #112
	mov	x2, #0                          ; =0x0
	mov	w4, #96                         ; =0x60
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp418:
; %bb.5:                                ;   in Loop: Header=BB1_4 Depth=3
	tbz	w0, #0, LBB1_23
; %bb.6:                                ;   in Loop: Header=BB1_4 Depth=3
	mov	x8, #0                          ; =0x0
	add	w10, w24, w26
	and	w9, w24, #0xf0
	bfxil	w9, w10, #0, #4
	b	LBB1_8
LBB1_7:                                 ;   in Loop: Header=BB1_8 Depth=4
	add	x8, x8, #1
	cmp	x8, #96
	b.eq	LBB1_11
LBB1_8:                                 ;   Parent Loop BB1_2 Depth=1
                                        ;     Parent Loop BB1_3 Depth=2
                                        ;       Parent Loop BB1_4 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldrb	w10, [x21, x8]
	ldrb	w11, [x20, x8]
	eor	w11, w11, w10
	and	w11, w11, #0xff
	cmp	w11, #16
	b.hs	LBB1_21
; %bb.9:                                ;   in Loop: Header=BB1_8 Depth=4
	cmp	x8, #31
	b.hi	LBB1_7
; %bb.10:                               ;   in Loop: Header=BB1_8 Depth=4
	cmp	w9, w10
	b.eq	LBB1_7
	b	LBB1_19
LBB1_11:                                ;   in Loop: Header=BB1_4 Depth=3
Ltmp434:
	mov	x0, sp
	add	x1, sp, #112
	add	x3, sp, #16
	mov	x2, #0                          ; =0x0
	mov	w4, #96                         ; =0x60
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp435:
; %bb.12:                               ;   in Loop: Header=BB1_4 Depth=3
	tbz	w0, #0, LBB1_27
; %bb.13:                               ;   in Loop: Header=BB1_4 Depth=3
	sub	x0, x29, #192
	add	x1, sp, #16
	mov	w2, #96                         ; =0x60
	bl	_memcmp
	cbnz	w0, LBB1_25
; %bb.14:                               ;   in Loop: Header=BB1_4 Depth=3
	add	w24, w24, #1
	cmp	w24, #256
	b.ne	LBB1_4
; %bb.15:                               ;   in Loop: Header=BB1_3 Depth=2
	add	w22, w22, #1
	cmp	w22, #16
	b.ne	LBB1_3
; %bb.16:                               ;   in Loop: Header=BB1_2 Depth=1
	add	w19, w19, #1
	cmp	w19, #16
	b.ne	LBB1_2
; %bb.17:
	ldur	x8, [x29, #-88]
Lloh147:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh148:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh149:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB1_30
; %bb.18:
	ldp	x29, x30, [sp, #400]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #384]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #368]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #352]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #336]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #320]            ; 16-byte Folded Reload
	add	sp, sp, #416
	ret
LBB1_19:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp429:
Lloh150:
	adrp	x1, l_.str.7@PAGE
Lloh151:
	add	x1, x1, l_.str.7@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp430:
; %bb.20:
Ltmp432:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.3
Ltmp433:
	b	LBB1_29
LBB1_21:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp424:
Lloh152:
	adrp	x1, l_.str.6@PAGE
Lloh153:
	add	x1, x1, l_.str.6@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp425:
; %bb.22:
Ltmp427:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.2
Ltmp428:
	b	LBB1_29
LBB1_23:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp419:
Lloh154:
	adrp	x1, l_.str.5@PAGE
Lloh155:
	add	x1, x1, l_.str.5@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp420:
; %bb.24:
Ltmp422:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.1
Ltmp423:
	b	LBB1_29
LBB1_25:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp441:
Lloh156:
	adrp	x1, l_.str.9@PAGE
Lloh157:
	add	x1, x1, l_.str.9@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp442:
; %bb.26:
Ltmp444:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.5
Ltmp445:
	b	LBB1_29
LBB1_27:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp436:
Lloh158:
	adrp	x1, l_.str.8@PAGE
Lloh159:
	add	x1, x1, l_.str.8@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp437:
; %bb.28:
Ltmp439:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.4
Ltmp440:
LBB1_29:
	brk	#0x1
LBB1_30:
	bl	___stack_chk_fail
LBB1_31:
Ltmp438:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB1_32:
Ltmp443:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB1_33:
Ltmp421:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB1_34:
Ltmp426:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB1_35:
Ltmp431:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB1_36:
Ltmp446:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh144, Lloh145, Lloh146
	.loh AdrpLdrGotLdr	Lloh147, Lloh148, Lloh149
	.loh AdrpAdd	Lloh150, Lloh151
	.loh AdrpAdd	Lloh152, Lloh153
	.loh AdrpAdd	Lloh154, Lloh155
	.loh AdrpAdd	Lloh156, Lloh157
	.loh AdrpAdd	Lloh158, Lloh159
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table1:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp415-Lfunc_begin1           ; >> Call Site 1 <<
	.uleb128 Ltmp435-Ltmp415                ;   Call between Ltmp415 and Ltmp435
	.uleb128 Ltmp446-Lfunc_begin1           ;     jumps to Ltmp446
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp435-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Ltmp429-Ltmp435                ;   Call between Ltmp435 and Ltmp429
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp429-Lfunc_begin1           ; >> Call Site 3 <<
	.uleb128 Ltmp430-Ltmp429                ;   Call between Ltmp429 and Ltmp430
	.uleb128 Ltmp431-Lfunc_begin1           ;     jumps to Ltmp431
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp432-Lfunc_begin1           ; >> Call Site 4 <<
	.uleb128 Ltmp433-Ltmp432                ;   Call between Ltmp432 and Ltmp433
	.uleb128 Ltmp446-Lfunc_begin1           ;     jumps to Ltmp446
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp433-Lfunc_begin1           ; >> Call Site 5 <<
	.uleb128 Ltmp424-Ltmp433                ;   Call between Ltmp433 and Ltmp424
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp424-Lfunc_begin1           ; >> Call Site 6 <<
	.uleb128 Ltmp425-Ltmp424                ;   Call between Ltmp424 and Ltmp425
	.uleb128 Ltmp426-Lfunc_begin1           ;     jumps to Ltmp426
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp427-Lfunc_begin1           ; >> Call Site 7 <<
	.uleb128 Ltmp428-Ltmp427                ;   Call between Ltmp427 and Ltmp428
	.uleb128 Ltmp446-Lfunc_begin1           ;     jumps to Ltmp446
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp428-Lfunc_begin1           ; >> Call Site 8 <<
	.uleb128 Ltmp419-Ltmp428                ;   Call between Ltmp428 and Ltmp419
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp419-Lfunc_begin1           ; >> Call Site 9 <<
	.uleb128 Ltmp420-Ltmp419                ;   Call between Ltmp419 and Ltmp420
	.uleb128 Ltmp421-Lfunc_begin1           ;     jumps to Ltmp421
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp422-Lfunc_begin1           ; >> Call Site 10 <<
	.uleb128 Ltmp423-Ltmp422                ;   Call between Ltmp422 and Ltmp423
	.uleb128 Ltmp446-Lfunc_begin1           ;     jumps to Ltmp446
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp423-Lfunc_begin1           ; >> Call Site 11 <<
	.uleb128 Ltmp441-Ltmp423                ;   Call between Ltmp423 and Ltmp441
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp441-Lfunc_begin1           ; >> Call Site 12 <<
	.uleb128 Ltmp442-Ltmp441                ;   Call between Ltmp441 and Ltmp442
	.uleb128 Ltmp443-Lfunc_begin1           ;     jumps to Ltmp443
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp444-Lfunc_begin1           ; >> Call Site 13 <<
	.uleb128 Ltmp445-Ltmp444                ;   Call between Ltmp444 and Ltmp445
	.uleb128 Ltmp446-Lfunc_begin1           ;     jumps to Ltmp446
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp445-Lfunc_begin1           ; >> Call Site 14 <<
	.uleb128 Ltmp436-Ltmp445                ;   Call between Ltmp445 and Ltmp436
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp436-Lfunc_begin1           ; >> Call Site 15 <<
	.uleb128 Ltmp437-Ltmp436                ;   Call between Ltmp436 and Ltmp437
	.uleb128 Ltmp438-Lfunc_begin1           ;     jumps to Ltmp438
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp439-Lfunc_begin1           ; >> Call Site 16 <<
	.uleb128 Ltmp440-Ltmp439                ;   Call between Ltmp439 and Ltmp440
	.uleb128 Ltmp446-Lfunc_begin1           ;     jumps to Ltmp446
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp440-Lfunc_begin1           ; >> Call Site 17 <<
	.uleb128 Lfunc_end1-Ltmp440             ;   Call between Ltmp440 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv
	.weak_def_can_be_hidden	__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv
	.p2align	2
__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv: ; @_ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	sub	sp, sp, #400
	stp	x26, x25, [sp, #320]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #336]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #352]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #368]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #384]            ; 16-byte Folded Spill
	add	x29, sp, #384
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
Lloh160:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh161:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh162:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
Ltmp447:
	mov	x0, sp
	mov	w1, #1                          ; =0x1
	mov	w2, #2                          ; =0x2
	bl	__ZN12TESTQuarkLowC1Emm
Ltmp448:
; %bb.1:
	mov	w19, #0                         ; =0x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
	sub	x20, x29, #176
	add	x21, sp, #112
LBB2_2:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_3 Depth 2
                                        ;       Child Loop BB2_4 Depth 3
                                        ;         Child Loop BB2_8 Depth 4
	mov	w22, #0                         ; =0x0
LBB2_3:                                 ;   Parent Loop BB2_2 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB2_4 Depth 3
                                        ;         Child Loop BB2_8 Depth 4
	mov	w23, #0                         ; =0x0
	add	w24, w22, #112
	eor	w8, w22, w19
	lsl	w25, w8, #4
LBB2_4:                                 ;   Parent Loop BB2_2 Depth=1
                                        ;     Parent Loop BB2_3 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB2_8 Depth 4
	dup.16b	v0, w23
	stp	q0, q0, [x29, #-176]
	lsl	w8, w23, #4
	orr	w9, w8, w19
	dup.16b	v0, w9
	stp	q0, q0, [x20, #32]
	add	w8, w8, w24
	dup.16b	v0, w8
	stp	q0, q0, [x20, #64]
	movi.16b	v0, #165
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #176]
Ltmp449:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #112
	mov	x2, #0                          ; =0x0
	mov	w4, #96                         ; =0x60
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp450:
; %bb.5:                                ;   in Loop: Header=BB2_4 Depth=3
	tbz	w0, #0, LBB2_23
; %bb.6:                                ;   in Loop: Header=BB2_4 Depth=3
	mov	x8, #0                          ; =0x0
	add	w9, w23, w25
	and	w9, w9, #0xf0
	bfxil	w9, w23, #0, #4
	b	LBB2_8
LBB2_7:                                 ;   in Loop: Header=BB2_8 Depth=4
	add	x8, x8, #1
	cmp	x8, #96
	b.eq	LBB2_11
LBB2_8:                                 ;   Parent Loop BB2_2 Depth=1
                                        ;     Parent Loop BB2_3 Depth=2
                                        ;       Parent Loop BB2_4 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldrb	w10, [x21, x8]
	ldrb	w11, [x20, x8]
	eor	w11, w11, w10
	tst	w11, #0xf
	b.ne	LBB2_21
; %bb.9:                                ;   in Loop: Header=BB2_8 Depth=4
	cmp	x8, #31
	b.hi	LBB2_7
; %bb.10:                               ;   in Loop: Header=BB2_8 Depth=4
	cmp	w9, w10
	b.eq	LBB2_7
	b	LBB2_19
LBB2_11:                                ;   in Loop: Header=BB2_4 Depth=3
Ltmp466:
	mov	x0, sp
	add	x1, sp, #112
	add	x3, sp, #16
	mov	x2, #0                          ; =0x0
	mov	w4, #96                         ; =0x60
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp467:
; %bb.12:                               ;   in Loop: Header=BB2_4 Depth=3
	tbz	w0, #0, LBB2_27
; %bb.13:                               ;   in Loop: Header=BB2_4 Depth=3
	sub	x0, x29, #176
	add	x1, sp, #16
	mov	w2, #96                         ; =0x60
	bl	_memcmp
	cbnz	w0, LBB2_25
; %bb.14:                               ;   in Loop: Header=BB2_4 Depth=3
	add	w23, w23, #1
	cmp	w23, #256
	b.ne	LBB2_4
; %bb.15:                               ;   in Loop: Header=BB2_3 Depth=2
	add	w22, w22, #1
	cmp	w22, #16
	b.ne	LBB2_3
; %bb.16:                               ;   in Loop: Header=BB2_2 Depth=1
	add	w19, w19, #1
	cmp	w19, #16
	b.ne	LBB2_2
; %bb.17:
	ldur	x8, [x29, #-72]
Lloh163:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh164:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh165:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_30
; %bb.18:
	ldp	x29, x30, [sp, #384]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #368]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #352]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #336]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #320]            ; 16-byte Folded Reload
	add	sp, sp, #400
	ret
LBB2_19:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp461:
Lloh166:
	adrp	x1, l_.str.7@PAGE
Lloh167:
	add	x1, x1, l_.str.7@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp462:
; %bb.20:
Ltmp464:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.3
Ltmp465:
	b	LBB2_29
LBB2_21:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp456:
Lloh168:
	adrp	x1, l_.str.6@PAGE
Lloh169:
	add	x1, x1, l_.str.6@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp457:
; %bb.22:
Ltmp459:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.2
Ltmp460:
	b	LBB2_29
LBB2_23:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp451:
Lloh170:
	adrp	x1, l_.str.5@PAGE
Lloh171:
	add	x1, x1, l_.str.5@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp452:
; %bb.24:
Ltmp454:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.1
Ltmp455:
	b	LBB2_29
LBB2_25:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp473:
Lloh172:
	adrp	x1, l_.str.9@PAGE
Lloh173:
	add	x1, x1, l_.str.9@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp474:
; %bb.26:
Ltmp476:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.5
Ltmp477:
	b	LBB2_29
LBB2_27:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp468:
Lloh174:
	adrp	x1, l_.str.8@PAGE
Lloh175:
	add	x1, x1, l_.str.8@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp469:
; %bb.28:
Ltmp471:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.4
Ltmp472:
LBB2_29:
	brk	#0x1
LBB2_30:
	bl	___stack_chk_fail
LBB2_31:
Ltmp470:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB2_32:
Ltmp475:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB2_33:
Ltmp453:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB2_34:
Ltmp458:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB2_35:
Ltmp463:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB2_36:
Ltmp478:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh160, Lloh161, Lloh162
	.loh AdrpLdrGotLdr	Lloh163, Lloh164, Lloh165
	.loh AdrpAdd	Lloh166, Lloh167
	.loh AdrpAdd	Lloh168, Lloh169
	.loh AdrpAdd	Lloh170, Lloh171
	.loh AdrpAdd	Lloh172, Lloh173
	.loh AdrpAdd	Lloh174, Lloh175
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Ltmp447-Lfunc_begin2           ; >> Call Site 1 <<
	.uleb128 Ltmp467-Ltmp447                ;   Call between Ltmp447 and Ltmp467
	.uleb128 Ltmp478-Lfunc_begin2           ;     jumps to Ltmp478
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp467-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp461-Ltmp467                ;   Call between Ltmp467 and Ltmp461
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp461-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp462-Ltmp461                ;   Call between Ltmp461 and Ltmp462
	.uleb128 Ltmp463-Lfunc_begin2           ;     jumps to Ltmp463
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp464-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp465-Ltmp464                ;   Call between Ltmp464 and Ltmp465
	.uleb128 Ltmp478-Lfunc_begin2           ;     jumps to Ltmp478
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp465-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Ltmp456-Ltmp465                ;   Call between Ltmp465 and Ltmp456
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp456-Lfunc_begin2           ; >> Call Site 6 <<
	.uleb128 Ltmp457-Ltmp456                ;   Call between Ltmp456 and Ltmp457
	.uleb128 Ltmp458-Lfunc_begin2           ;     jumps to Ltmp458
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp459-Lfunc_begin2           ; >> Call Site 7 <<
	.uleb128 Ltmp460-Ltmp459                ;   Call between Ltmp459 and Ltmp460
	.uleb128 Ltmp478-Lfunc_begin2           ;     jumps to Ltmp478
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp460-Lfunc_begin2           ; >> Call Site 8 <<
	.uleb128 Ltmp451-Ltmp460                ;   Call between Ltmp460 and Ltmp451
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp451-Lfunc_begin2           ; >> Call Site 9 <<
	.uleb128 Ltmp452-Ltmp451                ;   Call between Ltmp451 and Ltmp452
	.uleb128 Ltmp453-Lfunc_begin2           ;     jumps to Ltmp453
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp454-Lfunc_begin2           ; >> Call Site 10 <<
	.uleb128 Ltmp455-Ltmp454                ;   Call between Ltmp454 and Ltmp455
	.uleb128 Ltmp478-Lfunc_begin2           ;     jumps to Ltmp478
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp455-Lfunc_begin2           ; >> Call Site 11 <<
	.uleb128 Ltmp473-Ltmp455                ;   Call between Ltmp455 and Ltmp473
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp473-Lfunc_begin2           ; >> Call Site 12 <<
	.uleb128 Ltmp474-Ltmp473                ;   Call between Ltmp473 and Ltmp474
	.uleb128 Ltmp475-Lfunc_begin2           ;     jumps to Ltmp475
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp476-Lfunc_begin2           ; >> Call Site 13 <<
	.uleb128 Ltmp477-Ltmp476                ;   Call between Ltmp476 and Ltmp477
	.uleb128 Ltmp478-Lfunc_begin2           ;     jumps to Ltmp478
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp477-Lfunc_begin2           ; >> Call Site 14 <<
	.uleb128 Ltmp468-Ltmp477                ;   Call between Ltmp477 and Ltmp468
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp468-Lfunc_begin2           ; >> Call Site 15 <<
	.uleb128 Ltmp469-Ltmp468                ;   Call between Ltmp468 and Ltmp469
	.uleb128 Ltmp470-Lfunc_begin2           ;     jumps to Ltmp470
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp471-Lfunc_begin2           ; >> Call Site 16 <<
	.uleb128 Ltmp472-Ltmp471                ;   Call between Ltmp471 and Ltmp472
	.uleb128 Ltmp478-Lfunc_begin2           ;     jumps to Ltmp478
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp472-Lfunc_begin2           ; >> Call Site 17 <<
	.uleb128 Lfunc_end2-Ltmp472             ;   Call between Ltmp472 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN15TESTQuarkChecks15CheckRoundTripsEv ; -- Begin function _ZN15TESTQuarkChecks15CheckRoundTripsEv
	.weak_def_can_be_hidden	__ZN15TESTQuarkChecks15CheckRoundTripsEv
	.p2align	2
__ZN15TESTQuarkChecks15CheckRoundTripsEv: ; @_ZN15TESTQuarkChecks15CheckRoundTripsEv
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #2592
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	w8, #10498                      ; =0x2902
	movk	w8, #309, lsl #16
	str	x8, [sp, #80]
	mov	w9, #1                          ; =0x1
	mov	x10, #32557                     ; =0x7f2d
	movk	x10, #19605, lsl #16
	movk	x10, #62509, lsl #32
	movk	x10, #22609, lsl #48
	add	x11, sp, #80
LBB3_1:                                 ; =>This Inner Loop Header: Depth=1
	eor	x8, x8, x8, lsr #62
	madd	x8, x8, x10, x9
	str	x8, [x11, x9, lsl #3]
	add	x9, x9, #1
	cmp	x9, #312
	b.ne	LBB3_1
; %bb.2:
	mov	x28, #0                         ; =0x0
	mov	x22, #0                         ; =0x0
	str	xzr, [sp, #2576]
	mov	x25, #3361                      ; =0xd21
	movk	x25, #8402, lsl #16
	movk	x25, #53773, lsl #32
	movk	x25, #3360, lsl #48
	b	LBB3_4
LBB3_3:                                 ;   in Loop: Header=BB3_4 Depth=1
	add	x22, x22, #4
	cmp	x22, #20
	b.eq	LBB3_54
LBB3_4:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_9 Depth 2
                                        ;     Child Loop BB3_14 Depth 2
Lloh176:
	adrp	x8, l_constinit@PAGE
Lloh177:
	add	x8, x8, l_constinit@PAGEOFF
	ldr	w24, [x8, x22]
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
	cbz	w24, LBB3_11
; %bb.5:                                ;   in Loop: Header=BB3_4 Depth=1
	mov	x0, x24
	bl	__Znwm
	mov	x19, x0
	mov	x1, x24
	bl	_bzero
Ltmp479:
	mov	x0, x24
	bl	__Znwm
Ltmp480:
; %bb.6:                                ;   in Loop: Header=BB3_4 Depth=1
	mov	x20, x0
	mov	x1, x24
	bl	_bzero
Ltmp482:
	mov	x0, x24
	bl	__Znwm
Ltmp483:
; %bb.7:                                ;   in Loop: Header=BB3_4 Depth=1
	mov	x21, x0
	mov	x1, x24
	bl	_bzero
Ltmp485:
	mov	x0, x24
	bl	__Znwm
Ltmp486:
; %bb.8:                                ;   in Loop: Header=BB3_4 Depth=1
	add	x22, x20, x24
	mov	x26, x21
	add	x23, x21, x24
	add	x21, x0, x24
	mov	x27, x0
	mov	x1, x24
	bl	_bzero
	mov	x8, #0                          ; =0x0
	mov	w14, #312                       ; =0x138
	add	x15, sp, #80
	mov	x16, #6633                      ; =0x19e9
	movk	x16, #43366, lsl #16
	movk	x16, #28506, lsl #32
	movk	x16, #46338, lsl #48
	mov	x17, #131941395333120           ; =0x780000000000
	movk	x17, #6, lsl #48
	mov	x0, #255086697644032            ; =0xe80000000000
	movk	x0, #7, lsl #48
LBB3_9:                                 ;   Parent Loop BB3_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x9, x28
	add	x10, x28, #1
	lsr	x11, x10, #3
	umulh	x11, x11, x25
	lsr	x11, x11, #1
	msub	x28, x11, x14, x10
	ldr	x10, [x15, x9, lsl #3]
	and	x10, x10, #0xffffffff80000000
	ldr	x11, [x15, x28, lsl #3]
	and	x12, x11, #0x7ffffffe
	orr	x10, x12, x10
	add	x12, x9, #156
	lsr	x13, x12, #3
	umulh	x13, x13, x25
	lsr	x13, x13, #1
	msub	x12, x13, x14, x12
	ldr	x12, [x15, x12, lsl #3]
	tst	w11, #0x1
	csel	x11, x16, xzr, ne
	eor	x11, x11, x12
	eor	x10, x11, x10, lsr #1
	str	x10, [x15, x9, lsl #3]
	lsr	x9, x10, #29
	and	x9, x9, #0x5555555555555555
	eor	x9, x9, x10
	and	x11, x17, x9, lsl #17
	and	x12, x0, x9, lsl #37
	eor	x11, x12, x11
	eor	x10, x11, x10
	lsr	x10, x10, #43
	eor	w9, w10, w9
	strb	w9, [x19, x8]
	add	x8, x8, #1
	cmp	x24, x8
	b.ne	LBB3_9
; %bb.10:                               ;   in Loop: Header=BB3_4 Depth=1
	mov	x25, x24
	mov	x8, x26
	b	LBB3_12
LBB3_11:                                ;   in Loop: Header=BB3_4 Depth=1
	mov	x21, #0                         ; =0x0
	mov	x27, #0                         ; =0x0
	mov	x20, #0                         ; =0x0
	mov	x22, #0                         ; =0x0
	mov	x19, #0                         ; =0x0
	mov	x8, #0                          ; =0x0
	mov	x23, #0                         ; =0x0
	mov	x25, #0                         ; =0x0
LBB3_12:                                ;   in Loop: Header=BB3_4 Depth=1
	sub	x26, x22, x20
	str	x28, [sp, #2576]
	stp	x27, x8, [sp, #32]              ; 16-byte Folded Spill
	sub	x8, x23, x8
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	sub	x8, x21, x27
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
Lloh178:
	adrp	x22, l_constinit.10@PAGE+8
Lloh179:
	add	x22, x22, l_constinit.10@PAGEOFF+8
	mov	w21, #64                        ; =0x40
	b	LBB3_14
LBB3_13:                                ;   in Loop: Header=BB3_14 Depth=2
	add	x22, x22, #16
	subs	x21, x21, #16
	b.eq	LBB3_46
LBB3_14:                                ;   Parent Loop BB3_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldp	x23, x27, [x22, #-8]
Ltmp488:
	add	x0, sp, #64
	mov	x1, x23
	mov	x2, x27
	bl	__ZN13TESTQuarkHighC1Emm
Ltmp489:
; %bb.15:                               ;   in Loop: Header=BB3_14 Depth=2
	cmn	x27, #1
	cinc	x1, x27, ne
Ltmp491:
	add	x0, sp, #48
	mov	x2, x23
	bl	__ZN12TESTQuarkLowC1Emm
Ltmp492:
; %bb.16:                               ;   in Loop: Header=BB3_14 Depth=2
Ltmp493:
	add	x0, sp, #64
	mov	x1, x19
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	mov	x4, x24
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp494:
; %bb.17:                               ;   in Loop: Header=BB3_14 Depth=2
	tbz	w0, #0, LBB3_63
; %bb.18:                               ;   in Loop: Header=BB3_14 Depth=2
	cbz	w24, LBB3_21
; %bb.19:                               ;   in Loop: Header=BB3_14 Depth=2
Ltmp502:
	mov	x0, x25
	bl	__Znwm
Ltmp503:
; %bb.20:                               ;   in Loop: Header=BB3_14 Depth=2
	mov	x23, x0
	add	x27, x0, x25
	mov	x1, x19
	mov	x2, x25
	bl	_memcpy
	b	LBB3_22
LBB3_21:                                ;   in Loop: Header=BB3_14 Depth=2
	mov	x23, #0                         ; =0x0
	mov	x27, #0                         ; =0x0
LBB3_22:                                ;   in Loop: Header=BB3_14 Depth=2
Ltmp505:
	add	x0, sp, #64
	mov	x1, x23
	mov	x2, #0                          ; =0x0
	mov	x3, x23
	mov	x4, x24
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp506:
; %bb.23:                               ;   in Loop: Header=BB3_14 Depth=2
	tbz	w0, #0, LBB3_62
; %bb.24:                               ;   in Loop: Header=BB3_14 Depth=2
	sub	x8, x27, x23
	cmp	x8, x26
	b.ne	LBB3_55
; %bb.25:                               ;   in Loop: Header=BB3_14 Depth=2
	mov	x0, x23
	mov	x1, x20
	mov	x2, x26
	bl	_memcmp
	cbnz	w0, LBB3_55
; %bb.26:                               ;   in Loop: Header=BB3_14 Depth=2
Ltmp513:
	add	x0, sp, #48
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	ldr	x3, [sp, #40]                   ; 8-byte Folded Reload
	mov	x4, x24
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp514:
; %bb.27:                               ;   in Loop: Header=BB3_14 Depth=2
	tbz	w0, #0, LBB3_60
; %bb.28:                               ;   in Loop: Header=BB3_14 Depth=2
Ltmp518:
	add	x0, sp, #48
	mov	x1, x23
	mov	x2, #0                          ; =0x0
	mov	x3, x23
	mov	x4, x24
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp519:
; %bb.29:                               ;   in Loop: Header=BB3_14 Depth=2
	tbz	w0, #0, LBB3_61
; %bb.30:                               ;   in Loop: Header=BB3_14 Depth=2
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	cmp	x26, x8
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
	b.ne	LBB3_57
; %bb.31:                               ;   in Loop: Header=BB3_14 Depth=2
	mov	x0, x23
	mov	x1, x27
	mov	x2, x26
	bl	_memcmp
	cbnz	w0, LBB3_57
; %bb.32:                               ;   in Loop: Header=BB3_14 Depth=2
Ltmp526:
	add	x0, sp, #48
	mov	x1, x27
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	mov	x4, x24
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp527:
; %bb.33:                               ;   in Loop: Header=BB3_14 Depth=2
	tbz	w0, #0, LBB3_59
; %bb.34:                               ;   in Loop: Header=BB3_14 Depth=2
Ltmp531:
	add	x0, sp, #64
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	ldr	x3, [sp, #32]                   ; 8-byte Folded Reload
	mov	x4, x24
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp532:
; %bb.35:                               ;   in Loop: Header=BB3_14 Depth=2
	tbz	w0, #0, LBB3_66
; %bb.36:                               ;   in Loop: Header=BB3_14 Depth=2
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	cmp	x25, x8
	b.ne	LBB3_56
; %bb.37:                               ;   in Loop: Header=BB3_14 Depth=2
	mov	x0, x19
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_memcmp
	cbnz	w0, LBB3_56
; %bb.38:                               ;   in Loop: Header=BB3_14 Depth=2
Ltmp539:
	add	x0, sp, #48
	mov	x1, x23
	mov	x2, #0                          ; =0x0
	mov	x3, x23
	mov	x4, x24
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp540:
; %bb.39:                               ;   in Loop: Header=BB3_14 Depth=2
	tbz	w0, #0, LBB3_65
; %bb.40:                               ;   in Loop: Header=BB3_14 Depth=2
Ltmp544:
	add	x0, sp, #64
	mov	x1, x23
	mov	x2, #0                          ; =0x0
	mov	x3, x23
	mov	x4, x24
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp545:
; %bb.41:                               ;   in Loop: Header=BB3_14 Depth=2
	tbz	w0, #0, LBB3_67
; %bb.42:                               ;   in Loop: Header=BB3_14 Depth=2
	cmp	x26, x25
	b.ne	LBB3_58
; %bb.43:                               ;   in Loop: Header=BB3_14 Depth=2
	mov	x0, x23
	mov	x1, x19
	mov	x2, x25
	bl	_memcmp
	cbnz	w0, LBB3_58
; %bb.44:                               ;   in Loop: Header=BB3_14 Depth=2
	cbz	x23, LBB3_13
; %bb.45:                               ;   in Loop: Header=BB3_14 Depth=2
	mov	x0, x23
	bl	__ZdlPv
	b	LBB3_13
LBB3_46:                                ;   in Loop: Header=BB3_4 Depth=1
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB3_48
; %bb.47:                               ;   in Loop: Header=BB3_4 Depth=1
	bl	__ZdlPv
LBB3_48:                                ;   in Loop: Header=BB3_4 Depth=1
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	mov	x25, #3361                      ; =0xd21
	movk	x25, #8402, lsl #16
	movk	x25, #53773, lsl #32
	movk	x25, #3360, lsl #48
	cbz	x0, LBB3_50
; %bb.49:                               ;   in Loop: Header=BB3_4 Depth=1
	bl	__ZdlPv
LBB3_50:                                ;   in Loop: Header=BB3_4 Depth=1
	cbz	x20, LBB3_52
; %bb.51:                               ;   in Loop: Header=BB3_4 Depth=1
	mov	x0, x20
	bl	__ZdlPv
LBB3_52:                                ;   in Loop: Header=BB3_4 Depth=1
	cbz	x19, LBB3_3
; %bb.53:                               ;   in Loop: Header=BB3_4 Depth=1
	mov	x0, x19
	bl	__ZdlPv
	b	LBB3_3
LBB3_54:
	add	sp, sp, #2592
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
LBB3_55:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp510:
Lloh180:
	adrp	x1, l_.str.13@PAGE
Lloh181:
	add	x1, x1, l_.str.13@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp511:
	b	LBB3_68
LBB3_56:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp536:
Lloh182:
	adrp	x1, l_.str.19@PAGE
Lloh183:
	add	x1, x1, l_.str.19@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp537:
	b	LBB3_68
LBB3_57:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp523:
Lloh184:
	adrp	x1, l_.str.16@PAGE
Lloh185:
	add	x1, x1, l_.str.16@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp524:
	b	LBB3_68
LBB3_58:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp550:
Lloh186:
	adrp	x1, l_.str.22@PAGE
Lloh187:
	add	x1, x1, l_.str.22@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp551:
	b	LBB3_68
LBB3_59:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp528:
Lloh188:
	adrp	x1, l_.str.17@PAGE
Lloh189:
	add	x1, x1, l_.str.17@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp529:
	b	LBB3_68
LBB3_60:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp515:
Lloh190:
	adrp	x1, l_.str.14@PAGE
Lloh191:
	add	x1, x1, l_.str.14@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp516:
	b	LBB3_68
LBB3_61:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp520:
Lloh192:
	adrp	x1, l_.str.15@PAGE
Lloh193:
	add	x1, x1, l_.str.15@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp521:
	b	LBB3_68
LBB3_62:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp507:
Lloh194:
	adrp	x1, l_.str.12@PAGE
Lloh195:
	add	x1, x1, l_.str.12@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp508:
	b	LBB3_68
LBB3_63:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x23, x0
Ltmp496:
Lloh196:
	adrp	x1, l_.str.11@PAGE
Lloh197:
	add	x1, x1, l_.str.11@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp497:
; %bb.64:
Ltmp499:
Lloh198:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh199:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh200:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh201:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x23
	bl	___cxa_throw
Ltmp500:
	b	LBB3_69
LBB3_65:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp541:
Lloh202:
	adrp	x1, l_.str.20@PAGE
Lloh203:
	add	x1, x1, l_.str.20@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp542:
	b	LBB3_68
LBB3_66:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp533:
Lloh204:
	adrp	x1, l_.str.18@PAGE
Lloh205:
	add	x1, x1, l_.str.18@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp534:
	b	LBB3_68
LBB3_67:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x25, x0
Ltmp547:
Lloh206:
	adrp	x1, l_.str.21@PAGE
Lloh207:
	add	x1, x1, l_.str.21@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp548:
LBB3_68:
Ltmp553:
Lloh208:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh209:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh210:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh211:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x25
	bl	___cxa_throw
Ltmp554:
LBB3_69:
	brk	#0x1
LBB3_70:
Ltmp481:
	mov	x24, x0
	mov	x0, x19
	bl	__ZdlPv
	mov	x0, x24
	bl	__Unwind_Resume
LBB3_71:
Ltmp484:
	mov	x24, x0
	b	LBB3_102
LBB3_72:
Ltmp487:
	mov	x24, x0
	b	LBB3_101
LBB3_73:
Ltmp549:
	b	LBB3_88
LBB3_74:
Ltmp535:
	b	LBB3_88
LBB3_75:
Ltmp543:
	b	LBB3_88
LBB3_76:
Ltmp501:
	mov	x24, x0
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB3_95
	b	LBB3_100
LBB3_77:
Ltmp498:
	mov	x24, x0
	mov	x0, x23
	bl	___cxa_free_exception
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB3_95
	b	LBB3_100
LBB3_78:
Ltmp509:
	b	LBB3_88
LBB3_79:
Ltmp522:
	b	LBB3_88
LBB3_80:
Ltmp517:
	b	LBB3_88
LBB3_81:
Ltmp530:
	b	LBB3_88
LBB3_82:
Ltmp504:
	mov	x24, x0
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB3_95
	b	LBB3_100
LBB3_83:
Ltmp552:
	b	LBB3_88
LBB3_84:
Ltmp525:
	b	LBB3_88
LBB3_85:
Ltmp538:
	b	LBB3_88
LBB3_86:
Ltmp490:
	mov	x24, x0
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB3_95
	b	LBB3_100
LBB3_87:
Ltmp512:
LBB3_88:
	mov	x24, x0
	mov	x0, x25
	bl	___cxa_free_exception
	b	LBB3_93
LBB3_89:
Ltmp495:
	mov	x24, x0
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB3_95
	b	LBB3_100
LBB3_90:
Ltmp546:
	b	LBB3_92
LBB3_91:
Ltmp555:
LBB3_92:
	mov	x24, x0
LBB3_93:
	cbnz	x23, LBB3_99
; %bb.94:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbnz	x0, LBB3_100
LBB3_95:
	ldr	x21, [sp, #40]                  ; 8-byte Folded Reload
	cbnz	x21, LBB3_101
LBB3_96:
	cbnz	x20, LBB3_102
LBB3_97:
	cbnz	x19, LBB3_103
LBB3_98:
	mov	x0, x24
	bl	__Unwind_Resume
LBB3_99:
	mov	x0, x23
	bl	__ZdlPv
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB3_95
LBB3_100:
	bl	__ZdlPv
	ldr	x21, [sp, #40]                  ; 8-byte Folded Reload
	cbz	x21, LBB3_96
LBB3_101:
	mov	x0, x21
	bl	__ZdlPv
	cbz	x20, LBB3_97
LBB3_102:
	mov	x0, x20
	bl	__ZdlPv
	cbz	x19, LBB3_98
LBB3_103:
	mov	x0, x19
	bl	__ZdlPv
	mov	x0, x24
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpAdd	Lloh182, Lloh183
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpAdd	Lloh186, Lloh187
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpAdd	Lloh190, Lloh191
	.loh AdrpAdd	Lloh192, Lloh193
	.loh AdrpAdd	Lloh194, Lloh195
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpLdrGot	Lloh200, Lloh201
	.loh AdrpLdrGot	Lloh198, Lloh199
	.loh AdrpAdd	Lloh202, Lloh203
	.loh AdrpAdd	Lloh204, Lloh205
	.loh AdrpAdd	Lloh206, Lloh207
	.loh AdrpLdrGot	Lloh210, Lloh211
	.loh AdrpLdrGot	Lloh208, Lloh209
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp479-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp479
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp479-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp480-Ltmp479                ;   Call between Ltmp479 and Ltmp480
	.uleb128 Ltmp481-Lfunc_begin3           ;     jumps to Ltmp481
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp480-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp482-Ltmp480                ;   Call between Ltmp480 and Ltmp482
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp482-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp483-Ltmp482                ;   Call between Ltmp482 and Ltmp483
	.uleb128 Ltmp484-Lfunc_begin3           ;     jumps to Ltmp484
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp483-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp485-Ltmp483                ;   Call between Ltmp483 and Ltmp485
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp485-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp486-Ltmp485                ;   Call between Ltmp485 and Ltmp486
	.uleb128 Ltmp487-Lfunc_begin3           ;     jumps to Ltmp487
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp486-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp488-Ltmp486                ;   Call between Ltmp486 and Ltmp488
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp488-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp489-Ltmp488                ;   Call between Ltmp488 and Ltmp489
	.uleb128 Ltmp490-Lfunc_begin3           ;     jumps to Ltmp490
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp491-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Ltmp494-Ltmp491                ;   Call between Ltmp491 and Ltmp494
	.uleb128 Ltmp495-Lfunc_begin3           ;     jumps to Ltmp495
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp502-Lfunc_begin3           ; >> Call Site 10 <<
	.uleb128 Ltmp503-Ltmp502                ;   Call between Ltmp502 and Ltmp503
	.uleb128 Ltmp504-Lfunc_begin3           ;     jumps to Ltmp504
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp503-Lfunc_begin3           ; >> Call Site 11 <<
	.uleb128 Ltmp505-Ltmp503                ;   Call between Ltmp503 and Ltmp505
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp505-Lfunc_begin3           ; >> Call Site 12 <<
	.uleb128 Ltmp545-Ltmp505                ;   Call between Ltmp505 and Ltmp545
	.uleb128 Ltmp546-Lfunc_begin3           ;     jumps to Ltmp546
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp545-Lfunc_begin3           ; >> Call Site 13 <<
	.uleb128 Ltmp510-Ltmp545                ;   Call between Ltmp545 and Ltmp510
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp510-Lfunc_begin3           ; >> Call Site 14 <<
	.uleb128 Ltmp511-Ltmp510                ;   Call between Ltmp510 and Ltmp511
	.uleb128 Ltmp512-Lfunc_begin3           ;     jumps to Ltmp512
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp511-Lfunc_begin3           ; >> Call Site 15 <<
	.uleb128 Ltmp536-Ltmp511                ;   Call between Ltmp511 and Ltmp536
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp536-Lfunc_begin3           ; >> Call Site 16 <<
	.uleb128 Ltmp537-Ltmp536                ;   Call between Ltmp536 and Ltmp537
	.uleb128 Ltmp538-Lfunc_begin3           ;     jumps to Ltmp538
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp537-Lfunc_begin3           ; >> Call Site 17 <<
	.uleb128 Ltmp523-Ltmp537                ;   Call between Ltmp537 and Ltmp523
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp523-Lfunc_begin3           ; >> Call Site 18 <<
	.uleb128 Ltmp524-Ltmp523                ;   Call between Ltmp523 and Ltmp524
	.uleb128 Ltmp525-Lfunc_begin3           ;     jumps to Ltmp525
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp524-Lfunc_begin3           ; >> Call Site 19 <<
	.uleb128 Ltmp550-Ltmp524                ;   Call between Ltmp524 and Ltmp550
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp550-Lfunc_begin3           ; >> Call Site 20 <<
	.uleb128 Ltmp551-Ltmp550                ;   Call between Ltmp550 and Ltmp551
	.uleb128 Ltmp552-Lfunc_begin3           ;     jumps to Ltmp552
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp551-Lfunc_begin3           ; >> Call Site 21 <<
	.uleb128 Ltmp528-Ltmp551                ;   Call between Ltmp551 and Ltmp528
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp528-Lfunc_begin3           ; >> Call Site 22 <<
	.uleb128 Ltmp529-Ltmp528                ;   Call between Ltmp528 and Ltmp529
	.uleb128 Ltmp530-Lfunc_begin3           ;     jumps to Ltmp530
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp529-Lfunc_begin3           ; >> Call Site 23 <<
	.uleb128 Ltmp515-Ltmp529                ;   Call between Ltmp529 and Ltmp515
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp515-Lfunc_begin3           ; >> Call Site 24 <<
	.uleb128 Ltmp516-Ltmp515                ;   Call between Ltmp515 and Ltmp516
	.uleb128 Ltmp517-Lfunc_begin3           ;     jumps to Ltmp517
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp516-Lfunc_begin3           ; >> Call Site 25 <<
	.uleb128 Ltmp520-Ltmp516                ;   Call between Ltmp516 and Ltmp520
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp520-Lfunc_begin3           ; >> Call Site 26 <<
	.uleb128 Ltmp521-Ltmp520                ;   Call between Ltmp520 and Ltmp521
	.uleb128 Ltmp522-Lfunc_begin3           ;     jumps to Ltmp522
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp521-Lfunc_begin3           ; >> Call Site 27 <<
	.uleb128 Ltmp507-Ltmp521                ;   Call between Ltmp521 and Ltmp507
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp507-Lfunc_begin3           ; >> Call Site 28 <<
	.uleb128 Ltmp508-Ltmp507                ;   Call between Ltmp507 and Ltmp508
	.uleb128 Ltmp509-Lfunc_begin3           ;     jumps to Ltmp509
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp508-Lfunc_begin3           ; >> Call Site 29 <<
	.uleb128 Ltmp496-Ltmp508                ;   Call between Ltmp508 and Ltmp496
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp496-Lfunc_begin3           ; >> Call Site 30 <<
	.uleb128 Ltmp497-Ltmp496                ;   Call between Ltmp496 and Ltmp497
	.uleb128 Ltmp498-Lfunc_begin3           ;     jumps to Ltmp498
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp499-Lfunc_begin3           ; >> Call Site 31 <<
	.uleb128 Ltmp500-Ltmp499                ;   Call between Ltmp499 and Ltmp500
	.uleb128 Ltmp501-Lfunc_begin3           ;     jumps to Ltmp501
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp500-Lfunc_begin3           ; >> Call Site 32 <<
	.uleb128 Ltmp541-Ltmp500                ;   Call between Ltmp500 and Ltmp541
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp541-Lfunc_begin3           ; >> Call Site 33 <<
	.uleb128 Ltmp542-Ltmp541                ;   Call between Ltmp541 and Ltmp542
	.uleb128 Ltmp543-Lfunc_begin3           ;     jumps to Ltmp543
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp542-Lfunc_begin3           ; >> Call Site 34 <<
	.uleb128 Ltmp533-Ltmp542                ;   Call between Ltmp542 and Ltmp533
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp533-Lfunc_begin3           ; >> Call Site 35 <<
	.uleb128 Ltmp534-Ltmp533                ;   Call between Ltmp533 and Ltmp534
	.uleb128 Ltmp535-Lfunc_begin3           ;     jumps to Ltmp535
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp534-Lfunc_begin3           ; >> Call Site 36 <<
	.uleb128 Ltmp547-Ltmp534                ;   Call between Ltmp534 and Ltmp547
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp547-Lfunc_begin3           ; >> Call Site 37 <<
	.uleb128 Ltmp548-Ltmp547                ;   Call between Ltmp547 and Ltmp548
	.uleb128 Ltmp549-Lfunc_begin3           ;     jumps to Ltmp549
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp553-Lfunc_begin3           ; >> Call Site 38 <<
	.uleb128 Ltmp554-Ltmp553                ;   Call between Ltmp553 and Ltmp554
	.uleb128 Ltmp555-Lfunc_begin3           ;     jumps to Ltmp555
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp554-Lfunc_begin3           ; >> Call Site 39 <<
	.uleb128 Lfunc_end3-Ltmp554             ;   Call between Ltmp554 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv
	.weak_def_can_be_hidden	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv
	.p2align	2
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	sub	sp, sp, #480
	stp	x28, x27, [sp, #432]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #448]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #464]            ; 16-byte Folded Spill
	add	x29, sp, #464
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w27, -40
	.cfi_offset w28, -48
Lloh212:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh213:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh214:
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
Ltmp556:
	mov	x0, sp
	mov	w1, #1                          ; =0x1
	mov	w2, #2                          ; =0x2
	bl	__ZN13TESTQuarkHighC1Emm
Ltmp557:
; %bb.1:
	sturb	wzr, [x29, #-48]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x29, #-80]
	stp	q0, q0, [x29, #-112]
	stp	q0, q0, [x29, #-144]
	stp	q0, q0, [x29, #-176]
	movi.16b	v0, #165
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
Ltmp558:
	mov	x0, sp
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp559:
; %bb.2:
	tbz	w0, #0, LBB4_41
; %bb.3:
Ltmp565:
	mov	x0, sp
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp566:
; %bb.4:
	cbz	w0, LBB4_43
; %bb.5:
Ltmp572:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp573:
; %bb.6:
	tbnz	w0, #0, LBB4_37
; %bb.7:
Ltmp574:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp575:
; %bb.8:
	cbnz	w0, LBB4_39
; %bb.9:
Ltmp576:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #16                         ; =0x10
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp577:
; %bb.10:
	tbnz	w0, #0, LBB4_37
; %bb.11:
Ltmp578:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #16                         ; =0x10
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp579:
; %bb.12:
	tbnz	w0, #0, LBB4_39
; %bb.13:
Ltmp580:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #31                         ; =0x1f
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp581:
; %bb.14:
	tbnz	w0, #0, LBB4_37
; %bb.15:
Ltmp582:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #31                         ; =0x1f
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp583:
; %bb.16:
	tbnz	w0, #0, LBB4_39
; %bb.17:
Ltmp584:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #33                         ; =0x21
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp585:
; %bb.18:
	tbnz	w0, #0, LBB4_37
; %bb.19:
Ltmp586:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #33                         ; =0x21
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp587:
; %bb.20:
	tbnz	w0, #0, LBB4_39
; %bb.21:
Ltmp588:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #63                         ; =0x3f
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp589:
; %bb.22:
	tbnz	w0, #0, LBB4_37
; %bb.23:
Ltmp590:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #63                         ; =0x3f
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp591:
; %bb.24:
	tbnz	w0, #0, LBB4_39
; %bb.25:
Ltmp592:
	mov	x0, sp
	add	x3, sp, #224
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	w4, #64                         ; =0x40
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp593:
; %bb.26:
	cbnz	w0, LBB4_45
; %bb.27:
Ltmp594:
	mov	x0, sp
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #64                         ; =0x40
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp595:
; %bb.28:
	cbnz	w0, LBB4_47
; %bb.29:
	ldp	x8, x9, [sp, #224]
	ldp	x10, x11, [sp, #160]
	ldp	x12, x13, [sp, #240]
	ldp	x14, x15, [sp, #176]
	ldp	x16, x17, [sp, #256]
	ldp	x0, x1, [sp, #192]
	ldp	x2, x3, [sp, #272]
	ldp	x4, x5, [sp, #208]
	cmp	x8, x10
	ccmp	x9, x11, #0, eq
	ccmp	x12, x14, #0, eq
	ccmp	x13, x15, #0, eq
	ccmp	x16, x0, #0, eq
	ccmp	x17, x1, #0, eq
	ccmp	x2, x4, #0, eq
	ccmp	x3, x5, #0, eq
	b.ne	LBB4_49
; %bb.30:
	ldp	q0, q1, [x29, #-80]
	stp	q0, q1, [sp, #112]
	ldurb	w8, [x29, #-48]
	strb	w8, [sp, #144]
	ldp	q0, q1, [x29, #-144]
	stp	q0, q1, [sp, #48]
	ldp	q1, q0, [x29, #-112]
	stp	q1, q0, [sp, #80]
	ldp	q1, q0, [x29, #-176]
	sub	x19, x29, #176
	stp	q1, q0, [sp, #16]
Ltmp601:
	mov	x0, sp
	sub	x1, x29, #176
	orr	x3, x19, #0x1
	mov	x2, #0                          ; =0x0
	mov	w4, #64                         ; =0x40
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
Ltmp602:
; %bb.31:
	cbnz	w0, LBB4_51
; %bb.32:
Ltmp603:
	mov	x0, sp
	orr	x1, x19, #0x1
	sub	x3, x29, #176
	mov	x2, #0                          ; =0x0
	mov	w4, #64                         ; =0x40
	bl	__ZNK13TESTQuarkHigh10UnsealDataEPKhPhS2_m
Ltmp604:
; %bb.33:
	cbnz	w0, LBB4_53
; %bb.34:
	sub	x0, x29, #176
	add	x1, sp, #16
	mov	w2, #129                        ; =0x81
	bl	_memcmp
	cbnz	w0, LBB4_55
; %bb.35:
	ldur	x8, [x29, #-40]
Lloh215:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh216:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh217:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB4_58
; %bb.36:
	ldp	x29, x30, [sp, #464]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #448]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #432]            ; 16-byte Folded Reload
	add	sp, sp, #480
	ret
LBB4_37:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp635:
Lloh218:
	adrp	x1, l_.str.27@PAGE
Lloh219:
	add	x1, x1, l_.str.27@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp636:
; %bb.38:
Ltmp638:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.10
Ltmp639:
	b	LBB4_57
LBB4_39:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp630:
Lloh220:
	adrp	x1, l_.str.28@PAGE
Lloh221:
	add	x1, x1, l_.str.28@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp631:
; %bb.40:
Ltmp633:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.9
Ltmp634:
	b	LBB4_57
LBB4_41:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp560:
Lloh222:
	adrp	x1, l_.str.24@PAGE
Lloh223:
	add	x1, x1, l_.str.24@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp561:
; %bb.42:
Ltmp563:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.1
Ltmp564:
	b	LBB4_57
LBB4_43:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp567:
Lloh224:
	adrp	x1, l_.str.25@PAGE
Lloh225:
	add	x1, x1, l_.str.25@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp568:
; %bb.44:
Ltmp570:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.2
Ltmp571:
	b	LBB4_57
LBB4_45:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp625:
Lloh226:
	adrp	x1, l_.str.29@PAGE
Lloh227:
	add	x1, x1, l_.str.29@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp626:
; %bb.46:
Ltmp628:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.8
Ltmp629:
	b	LBB4_57
LBB4_47:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp620:
Lloh228:
	adrp	x1, l_.str.30@PAGE
Lloh229:
	add	x1, x1, l_.str.30@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp621:
; %bb.48:
Ltmp623:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.7
Ltmp624:
	b	LBB4_57
LBB4_49:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp596:
Lloh230:
	adrp	x1, l_.str.31@PAGE
Lloh231:
	add	x1, x1, l_.str.31@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp597:
; %bb.50:
Ltmp599:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.3
Ltmp600:
	b	LBB4_57
LBB4_51:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp615:
Lloh232:
	adrp	x1, l_.str.32@PAGE
Lloh233:
	add	x1, x1, l_.str.32@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp616:
; %bb.52:
Ltmp618:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.6
Ltmp619:
	b	LBB4_57
LBB4_53:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp610:
Lloh234:
	adrp	x1, l_.str.33@PAGE
Lloh235:
	add	x1, x1, l_.str.33@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp611:
; %bb.54:
Ltmp613:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.5
Ltmp614:
	b	LBB4_57
LBB4_55:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp605:
Lloh236:
	adrp	x1, l_.str.34@PAGE
Lloh237:
	add	x1, x1, l_.str.34@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp606:
; %bb.56:
Ltmp608:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.4
Ltmp609:
LBB4_57:
	brk	#0x1
LBB4_58:
	bl	___stack_chk_fail
LBB4_59:
Ltmp607:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_60:
Ltmp612:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_61:
Ltmp617:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_62:
Ltmp598:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_63:
Ltmp622:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_64:
Ltmp627:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_65:
Ltmp569:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_66:
Ltmp562:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_67:
Ltmp632:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_68:
Ltmp637:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB4_69:
Ltmp640:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh212, Lloh213, Lloh214
	.loh AdrpLdrGotLdr	Lloh215, Lloh216, Lloh217
	.loh AdrpAdd	Lloh218, Lloh219
	.loh AdrpAdd	Lloh220, Lloh221
	.loh AdrpAdd	Lloh222, Lloh223
	.loh AdrpAdd	Lloh224, Lloh225
	.loh AdrpAdd	Lloh226, Lloh227
	.loh AdrpAdd	Lloh228, Lloh229
	.loh AdrpAdd	Lloh230, Lloh231
	.loh AdrpAdd	Lloh232, Lloh233
	.loh AdrpAdd	Lloh234, Lloh235
	.loh AdrpAdd	Lloh236, Lloh237
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Ltmp556-Lfunc_begin4           ; >> Call Site 1 <<
	.uleb128 Ltmp604-Ltmp556                ;   Call between Ltmp556 and Ltmp604
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp604-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp635-Ltmp604                ;   Call between Ltmp604 and Ltmp635
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp635-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp636-Ltmp635                ;   Call between Ltmp635 and Ltmp636
	.uleb128 Ltmp637-Lfunc_begin4           ;     jumps to Ltmp637
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp638-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp639-Ltmp638                ;   Call between Ltmp638 and Ltmp639
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp639-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp630-Ltmp639                ;   Call between Ltmp639 and Ltmp630
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp630-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp631-Ltmp630                ;   Call between Ltmp630 and Ltmp631
	.uleb128 Ltmp632-Lfunc_begin4           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp633-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp634-Ltmp633                ;   Call between Ltmp633 and Ltmp634
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp634-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp560-Ltmp634                ;   Call between Ltmp634 and Ltmp560
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp560-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp561-Ltmp560                ;   Call between Ltmp560 and Ltmp561
	.uleb128 Ltmp562-Lfunc_begin4           ;     jumps to Ltmp562
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp563-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp564-Ltmp563                ;   Call between Ltmp563 and Ltmp564
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp564-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp567-Ltmp564                ;   Call between Ltmp564 and Ltmp567
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp567-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp568-Ltmp567                ;   Call between Ltmp567 and Ltmp568
	.uleb128 Ltmp569-Lfunc_begin4           ;     jumps to Ltmp569
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp570-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp571-Ltmp570                ;   Call between Ltmp570 and Ltmp571
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp571-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp625-Ltmp571                ;   Call between Ltmp571 and Ltmp625
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp625-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp626-Ltmp625                ;   Call between Ltmp625 and Ltmp626
	.uleb128 Ltmp627-Lfunc_begin4           ;     jumps to Ltmp627
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp628-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp629-Ltmp628                ;   Call between Ltmp628 and Ltmp629
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp629-Lfunc_begin4           ; >> Call Site 17 <<
	.uleb128 Ltmp620-Ltmp629                ;   Call between Ltmp629 and Ltmp620
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp620-Lfunc_begin4           ; >> Call Site 18 <<
	.uleb128 Ltmp621-Ltmp620                ;   Call between Ltmp620 and Ltmp621
	.uleb128 Ltmp622-Lfunc_begin4           ;     jumps to Ltmp622
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp623-Lfunc_begin4           ; >> Call Site 19 <<
	.uleb128 Ltmp624-Ltmp623                ;   Call between Ltmp623 and Ltmp624
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp624-Lfunc_begin4           ; >> Call Site 20 <<
	.uleb128 Ltmp596-Ltmp624                ;   Call between Ltmp624 and Ltmp596
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp596-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp597-Ltmp596                ;   Call between Ltmp596 and Ltmp597
	.uleb128 Ltmp598-Lfunc_begin4           ;     jumps to Ltmp598
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp599-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Ltmp600-Ltmp599                ;   Call between Ltmp599 and Ltmp600
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp600-Lfunc_begin4           ; >> Call Site 23 <<
	.uleb128 Ltmp615-Ltmp600                ;   Call between Ltmp600 and Ltmp615
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp615-Lfunc_begin4           ; >> Call Site 24 <<
	.uleb128 Ltmp616-Ltmp615                ;   Call between Ltmp615 and Ltmp616
	.uleb128 Ltmp617-Lfunc_begin4           ;     jumps to Ltmp617
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp618-Lfunc_begin4           ; >> Call Site 25 <<
	.uleb128 Ltmp619-Ltmp618                ;   Call between Ltmp618 and Ltmp619
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp619-Lfunc_begin4           ; >> Call Site 26 <<
	.uleb128 Ltmp610-Ltmp619                ;   Call between Ltmp619 and Ltmp610
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp610-Lfunc_begin4           ; >> Call Site 27 <<
	.uleb128 Ltmp611-Ltmp610                ;   Call between Ltmp610 and Ltmp611
	.uleb128 Ltmp612-Lfunc_begin4           ;     jumps to Ltmp612
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp613-Lfunc_begin4           ; >> Call Site 28 <<
	.uleb128 Ltmp614-Ltmp613                ;   Call between Ltmp613 and Ltmp614
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp614-Lfunc_begin4           ; >> Call Site 29 <<
	.uleb128 Ltmp605-Ltmp614                ;   Call between Ltmp614 and Ltmp605
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp605-Lfunc_begin4           ; >> Call Site 30 <<
	.uleb128 Ltmp606-Ltmp605                ;   Call between Ltmp605 and Ltmp606
	.uleb128 Ltmp607-Lfunc_begin4           ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp608-Lfunc_begin4           ; >> Call Site 31 <<
	.uleb128 Ltmp609-Ltmp608                ;   Call between Ltmp608 and Ltmp609
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp609-Lfunc_begin4           ; >> Call Site 32 <<
	.uleb128 Lfunc_end4-Ltmp609             ;   Call between Ltmp609 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv
	.weak_def_can_be_hidden	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv
	.p2align	2
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	sub	sp, sp, #480
	stp	x28, x27, [sp, #432]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #448]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #464]            ; 16-byte Folded Spill
	add	x29, sp, #464
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w27, -40
	.cfi_offset w28, -48
Lloh238:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh239:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh240:
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
Ltmp641:
	mov	x0, sp
	mov	w1, #1                          ; =0x1
	mov	w2, #2                          ; =0x2
	bl	__ZN12TESTQuarkLowC1Emm
Ltmp642:
; %bb.1:
	sturb	wzr, [x29, #-48]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x29, #-80]
	stp	q0, q0, [x29, #-112]
	stp	q0, q0, [x29, #-144]
	stp	q0, q0, [x29, #-176]
	movi.16b	v0, #165
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
Ltmp643:
	mov	x0, sp
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp644:
; %bb.2:
	tbz	w0, #0, LBB5_41
; %bb.3:
Ltmp650:
	mov	x0, sp
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp651:
; %bb.4:
	cbz	w0, LBB5_43
; %bb.5:
Ltmp657:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp658:
; %bb.6:
	tbnz	w0, #0, LBB5_37
; %bb.7:
Ltmp659:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #1                          ; =0x1
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp660:
; %bb.8:
	cbnz	w0, LBB5_39
; %bb.9:
Ltmp661:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #16                         ; =0x10
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp662:
; %bb.10:
	tbnz	w0, #0, LBB5_37
; %bb.11:
Ltmp663:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #16                         ; =0x10
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp664:
; %bb.12:
	tbnz	w0, #0, LBB5_39
; %bb.13:
Ltmp665:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #31                         ; =0x1f
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp666:
; %bb.14:
	tbnz	w0, #0, LBB5_37
; %bb.15:
Ltmp667:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #31                         ; =0x1f
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp668:
; %bb.16:
	tbnz	w0, #0, LBB5_39
; %bb.17:
Ltmp669:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #33                         ; =0x21
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp670:
; %bb.18:
	tbnz	w0, #0, LBB5_37
; %bb.19:
Ltmp671:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #33                         ; =0x21
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp672:
; %bb.20:
	tbnz	w0, #0, LBB5_39
; %bb.21:
Ltmp673:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #63                         ; =0x3f
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp674:
; %bb.22:
	tbnz	w0, #0, LBB5_37
; %bb.23:
Ltmp675:
	mov	x0, sp
	sub	x1, x29, #176
	add	x3, sp, #224
	mov	x2, #0                          ; =0x0
	mov	w4, #63                         ; =0x3f
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp676:
; %bb.24:
	tbnz	w0, #0, LBB5_39
; %bb.25:
Ltmp677:
	mov	x0, sp
	add	x3, sp, #224
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	w4, #64                         ; =0x40
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp678:
; %bb.26:
	cbnz	w0, LBB5_45
; %bb.27:
Ltmp679:
	mov	x0, sp
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	mov	w4, #64                         ; =0x40
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp680:
; %bb.28:
	cbnz	w0, LBB5_47
; %bb.29:
	ldp	x8, x9, [sp, #224]
	ldp	x10, x11, [sp, #160]
	ldp	x12, x13, [sp, #240]
	ldp	x14, x15, [sp, #176]
	ldp	x16, x17, [sp, #256]
	ldp	x0, x1, [sp, #192]
	ldp	x2, x3, [sp, #272]
	ldp	x4, x5, [sp, #208]
	cmp	x8, x10
	ccmp	x9, x11, #0, eq
	ccmp	x12, x14, #0, eq
	ccmp	x13, x15, #0, eq
	ccmp	x16, x0, #0, eq
	ccmp	x17, x1, #0, eq
	ccmp	x2, x4, #0, eq
	ccmp	x3, x5, #0, eq
	b.ne	LBB5_49
; %bb.30:
	ldp	q0, q1, [x29, #-80]
	stp	q0, q1, [sp, #112]
	ldurb	w8, [x29, #-48]
	strb	w8, [sp, #144]
	ldp	q0, q1, [x29, #-144]
	stp	q0, q1, [sp, #48]
	ldp	q1, q0, [x29, #-112]
	stp	q1, q0, [sp, #80]
	ldp	q1, q0, [x29, #-176]
	sub	x19, x29, #176
	stp	q1, q0, [sp, #16]
Ltmp686:
	mov	x0, sp
	sub	x1, x29, #176
	orr	x3, x19, #0x1
	mov	x2, #0                          ; =0x0
	mov	w4, #64                         ; =0x40
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
Ltmp687:
; %bb.31:
	cbnz	w0, LBB5_51
; %bb.32:
Ltmp688:
	mov	x0, sp
	orr	x1, x19, #0x1
	sub	x3, x29, #176
	mov	x2, #0                          ; =0x0
	mov	w4, #64                         ; =0x40
	bl	__ZNK12TESTQuarkLow10UnsealDataEPKhPhS2_m
Ltmp689:
; %bb.33:
	cbnz	w0, LBB5_53
; %bb.34:
	sub	x0, x29, #176
	add	x1, sp, #16
	mov	w2, #129                        ; =0x81
	bl	_memcmp
	cbnz	w0, LBB5_55
; %bb.35:
	ldur	x8, [x29, #-40]
Lloh241:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh242:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh243:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_58
; %bb.36:
	ldp	x29, x30, [sp, #464]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #448]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #432]            ; 16-byte Folded Reload
	add	sp, sp, #480
	ret
LBB5_37:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp720:
Lloh244:
	adrp	x1, l_.str.27@PAGE
Lloh245:
	add	x1, x1, l_.str.27@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp721:
; %bb.38:
Ltmp723:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.10
Ltmp724:
	b	LBB5_57
LBB5_39:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp715:
Lloh246:
	adrp	x1, l_.str.28@PAGE
Lloh247:
	add	x1, x1, l_.str.28@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp716:
; %bb.40:
Ltmp718:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.9
Ltmp719:
	b	LBB5_57
LBB5_41:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp645:
Lloh248:
	adrp	x1, l_.str.24@PAGE
Lloh249:
	add	x1, x1, l_.str.24@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp646:
; %bb.42:
Ltmp648:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.1
Ltmp649:
	b	LBB5_57
LBB5_43:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp652:
Lloh250:
	adrp	x1, l_.str.25@PAGE
Lloh251:
	add	x1, x1, l_.str.25@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp653:
; %bb.44:
Ltmp655:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.2
Ltmp656:
	b	LBB5_57
LBB5_45:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp710:
Lloh252:
	adrp	x1, l_.str.29@PAGE
Lloh253:
	add	x1, x1, l_.str.29@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp711:
; %bb.46:
Ltmp713:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.8
Ltmp714:
	b	LBB5_57
LBB5_47:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp705:
Lloh254:
	adrp	x1, l_.str.30@PAGE
Lloh255:
	add	x1, x1, l_.str.30@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp706:
; %bb.48:
Ltmp708:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.7
Ltmp709:
	b	LBB5_57
LBB5_49:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp681:
Lloh256:
	adrp	x1, l_.str.31@PAGE
Lloh257:
	add	x1, x1, l_.str.31@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp682:
; %bb.50:
Ltmp684:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.3
Ltmp685:
	b	LBB5_57
LBB5_51:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp700:
Lloh258:
	adrp	x1, l_.str.32@PAGE
Lloh259:
	add	x1, x1, l_.str.32@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp701:
; %bb.52:
Ltmp703:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.6
Ltmp704:
	b	LBB5_57
LBB5_53:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp695:
Lloh260:
	adrp	x1, l_.str.33@PAGE
Lloh261:
	add	x1, x1, l_.str.33@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp696:
; %bb.54:
Ltmp698:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.5
Ltmp699:
	b	LBB5_57
LBB5_55:
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp690:
Lloh262:
	adrp	x1, l_.str.34@PAGE
Lloh263:
	add	x1, x1, l_.str.34@PAGEOFF
	bl	__ZNSt13runtime_errorC1EPKc
Ltmp691:
; %bb.56:
Ltmp693:
	mov	x0, x19
	bl	__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.4
Ltmp694:
LBB5_57:
	brk	#0x1
LBB5_58:
	bl	___stack_chk_fail
LBB5_59:
Ltmp692:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_60:
Ltmp697:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_61:
Ltmp702:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_62:
Ltmp683:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_63:
Ltmp707:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_64:
Ltmp712:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_65:
Ltmp654:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_66:
Ltmp647:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_67:
Ltmp717:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_68:
Ltmp722:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
LBB5_69:
Ltmp725:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh238, Lloh239, Lloh240
	.loh AdrpLdrGotLdr	Lloh241, Lloh242, Lloh243
	.loh AdrpAdd	Lloh244, Lloh245
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpAdd	Lloh250, Lloh251
	.loh AdrpAdd	Lloh252, Lloh253
	.loh AdrpAdd	Lloh254, Lloh255
	.loh AdrpAdd	Lloh256, Lloh257
	.loh AdrpAdd	Lloh258, Lloh259
	.loh AdrpAdd	Lloh260, Lloh261
	.loh AdrpAdd	Lloh262, Lloh263
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Ltmp641-Lfunc_begin5           ; >> Call Site 1 <<
	.uleb128 Ltmp689-Ltmp641                ;   Call between Ltmp641 and Ltmp689
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp689-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp720-Ltmp689                ;   Call between Ltmp689 and Ltmp720
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp720-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp721-Ltmp720                ;   Call between Ltmp720 and Ltmp721
	.uleb128 Ltmp722-Lfunc_begin5           ;     jumps to Ltmp722
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp723-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp724-Ltmp723                ;   Call between Ltmp723 and Ltmp724
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp724-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Ltmp715-Ltmp724                ;   Call between Ltmp724 and Ltmp715
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp715-Lfunc_begin5           ; >> Call Site 6 <<
	.uleb128 Ltmp716-Ltmp715                ;   Call between Ltmp715 and Ltmp716
	.uleb128 Ltmp717-Lfunc_begin5           ;     jumps to Ltmp717
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp718-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Ltmp719-Ltmp718                ;   Call between Ltmp718 and Ltmp719
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp719-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp645-Ltmp719                ;   Call between Ltmp719 and Ltmp645
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp645-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp646-Ltmp645                ;   Call between Ltmp645 and Ltmp646
	.uleb128 Ltmp647-Lfunc_begin5           ;     jumps to Ltmp647
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp648-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp649-Ltmp648                ;   Call between Ltmp648 and Ltmp649
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp649-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Ltmp652-Ltmp649                ;   Call between Ltmp649 and Ltmp652
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp652-Lfunc_begin5           ; >> Call Site 12 <<
	.uleb128 Ltmp653-Ltmp652                ;   Call between Ltmp652 and Ltmp653
	.uleb128 Ltmp654-Lfunc_begin5           ;     jumps to Ltmp654
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp655-Lfunc_begin5           ; >> Call Site 13 <<
	.uleb128 Ltmp656-Ltmp655                ;   Call between Ltmp655 and Ltmp656
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp656-Lfunc_begin5           ; >> Call Site 14 <<
	.uleb128 Ltmp710-Ltmp656                ;   Call between Ltmp656 and Ltmp710
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp710-Lfunc_begin5           ; >> Call Site 15 <<
	.uleb128 Ltmp711-Ltmp710                ;   Call between Ltmp710 and Ltmp711
	.uleb128 Ltmp712-Lfunc_begin5           ;     jumps to Ltmp712
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp713-Lfunc_begin5           ; >> Call Site 16 <<
	.uleb128 Ltmp714-Ltmp713                ;   Call between Ltmp713 and Ltmp714
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp714-Lfunc_begin5           ; >> Call Site 17 <<
	.uleb128 Ltmp705-Ltmp714                ;   Call between Ltmp714 and Ltmp705
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp705-Lfunc_begin5           ; >> Call Site 18 <<
	.uleb128 Ltmp706-Ltmp705                ;   Call between Ltmp705 and Ltmp706
	.uleb128 Ltmp707-Lfunc_begin5           ;     jumps to Ltmp707
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp708-Lfunc_begin5           ; >> Call Site 19 <<
	.uleb128 Ltmp709-Ltmp708                ;   Call between Ltmp708 and Ltmp709
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp709-Lfunc_begin5           ; >> Call Site 20 <<
	.uleb128 Ltmp681-Ltmp709                ;   Call between Ltmp709 and Ltmp681
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp681-Lfunc_begin5           ; >> Call Site 21 <<
	.uleb128 Ltmp682-Ltmp681                ;   Call between Ltmp681 and Ltmp682
	.uleb128 Ltmp683-Lfunc_begin5           ;     jumps to Ltmp683
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp684-Lfunc_begin5           ; >> Call Site 22 <<
	.uleb128 Ltmp685-Ltmp684                ;   Call between Ltmp684 and Ltmp685
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp685-Lfunc_begin5           ; >> Call Site 23 <<
	.uleb128 Ltmp700-Ltmp685                ;   Call between Ltmp685 and Ltmp700
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp700-Lfunc_begin5           ; >> Call Site 24 <<
	.uleb128 Ltmp701-Ltmp700                ;   Call between Ltmp700 and Ltmp701
	.uleb128 Ltmp702-Lfunc_begin5           ;     jumps to Ltmp702
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp703-Lfunc_begin5           ; >> Call Site 25 <<
	.uleb128 Ltmp704-Ltmp703                ;   Call between Ltmp703 and Ltmp704
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp704-Lfunc_begin5           ; >> Call Site 26 <<
	.uleb128 Ltmp695-Ltmp704                ;   Call between Ltmp704 and Ltmp695
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp695-Lfunc_begin5           ; >> Call Site 27 <<
	.uleb128 Ltmp696-Ltmp695                ;   Call between Ltmp695 and Ltmp696
	.uleb128 Ltmp697-Lfunc_begin5           ;     jumps to Ltmp697
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp698-Lfunc_begin5           ; >> Call Site 28 <<
	.uleb128 Ltmp699-Ltmp698                ;   Call between Ltmp698 and Ltmp699
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp699-Lfunc_begin5           ; >> Call Site 29 <<
	.uleb128 Ltmp690-Ltmp699                ;   Call between Ltmp699 and Ltmp690
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp690-Lfunc_begin5           ; >> Call Site 30 <<
	.uleb128 Ltmp691-Ltmp690                ;   Call between Ltmp690 and Ltmp691
	.uleb128 Ltmp692-Lfunc_begin5           ;     jumps to Ltmp692
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp693-Lfunc_begin5           ; >> Call Site 31 <<
	.uleb128 Ltmp694-Ltmp693                ;   Call between Ltmp693 and Ltmp694
	.uleb128 Ltmp725-Lfunc_begin5           ;     jumps to Ltmp725
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp694-Lfunc_begin5           ; >> Call Site 32 <<
	.uleb128 Lfunc_end5-Ltmp694             ;   Call between Ltmp694 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB9nqe220106Ev ; -- Begin function _ZNSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB9nqe220106Ev
	.globl	__ZNSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB9nqe220106Ev
	.weak_def_can_be_hidden	__ZNSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB9nqe220106Ev
	.p2align	2
__ZNSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB9nqe220106Ev: ; @_ZNSt3__16vectorIhNS_9allocatorIhEEE20__throw_length_errorB9nqe220106Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh264:
	adrp	x0, l_.str.23@PAGE
Lloh265:
	add	x0, x0, l_.str.23@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.loh AdrpAdd	Lloh264, Lloh265
	.cfi_endproc
                                        ; -- End function
	.private_extern	___clang_call_terminate ; -- Begin function __clang_call_terminate
	.globl	___clang_call_terminate
	.weak_def_can_be_hidden	___clang_call_terminate
	.p2align	2
___clang_call_terminate:                ; @__clang_call_terminate
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	___cxa_begin_catch
	bl	__ZSt9terminatev
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__120__throw_length_errorB9nqe220106EPKc ; -- Begin function _ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.globl	__ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.weak_def_can_be_hidden	__ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.p2align	2
__ZNSt3__120__throw_length_errorB9nqe220106EPKc: ; @_ZNSt3__120__throw_length_errorB9nqe220106EPKc
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x20, x0
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp726:
	mov	x1, x20
	bl	__ZNSt12length_errorC1B9nqe220106EPKc
Ltmp727:
; %bb.1:
Lloh266:
	adrp	x1, __ZTISt12length_error@GOTPAGE
Lloh267:
	ldr	x1, [x1, __ZTISt12length_error@GOTPAGEOFF]
Lloh268:
	adrp	x2, __ZNSt12length_errorD1Ev@GOTPAGE
Lloh269:
	ldr	x2, [x2, __ZNSt12length_errorD1Ev@GOTPAGEOFF]
	mov	x0, x19
	bl	___cxa_throw
LBB8_2:
Ltmp728:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh268, Lloh269
	.loh AdrpLdrGot	Lloh266, Lloh267
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp726-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp726
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp726-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp727-Ltmp726                ;   Call between Ltmp726 and Ltmp727
	.uleb128 Ltmp728-Lfunc_begin6           ;     jumps to Ltmp728
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp727-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Lfunc_end6-Ltmp727             ;   Call between Ltmp727 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt12length_errorC1B9nqe220106EPKc ; -- Begin function _ZNSt12length_errorC1B9nqe220106EPKc
	.globl	__ZNSt12length_errorC1B9nqe220106EPKc
	.weak_def_can_be_hidden	__ZNSt12length_errorC1B9nqe220106EPKc
	.p2align	2
__ZNSt12length_errorC1B9nqe220106EPKc:  ; @_ZNSt12length_errorC1B9nqe220106EPKc
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	__ZNSt11logic_errorC2EPKc
Lloh270:
	adrp	x8, __ZTVSt12length_error@GOTPAGE
Lloh271:
	ldr	x8, [x8, __ZTVSt12length_error@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh270, Lloh271
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev ; -- Begin function _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
	.globl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
	.weak_def_can_be_hidden	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
	.p2align	2
__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev: ; @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh272:
	adrp	x0, l_.str.55@PAGE
Lloh273:
	add	x0, x0, l_.str.55@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.loh AdrpAdd	Lloh272, Lloh273
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
__ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_:   ; @_ZN12_GLOBAL__N_17RunCaseEjPKhPhS2_
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x3
	mov	x21, x2
	mov	x20, x1
	mov	x22, x0
	add	x0, sp, #16
	mov	w1, #127                        ; =0x7f
	mov	w2, #2671                       ; =0xa6f
	bl	__ZN13TESTQuarkHighC1Emm
	mov	x0, sp
	mov	w1, #127                        ; =0x7f
	mov	w2, #2671                       ; =0xa6f
	bl	__ZN12TESTQuarkLowC1Emm
	cmp	w22, #3
	b.le	LBB11_10
; %bb.1:
	cmp	w22, #5
	b.le	LBB11_18
; %bb.2:
	cmp	w22, #6
	b.eq	LBB11_28
; %bb.3:
	cmp	w22, #7
	b.eq	LBB11_48
; %bb.4:
	cmp	w22, #8
	b.ne	LBB11_14
; %bb.5:
	mov	x9, #0                          ; =0x0
	mov	w10, #4064                      ; =0xfe0
	mov	w8, #19936                      ; =0x4de0
	movk	w8, #1, lsl #16
	mov	w11, #1048576                   ; =0x100000
	movi.16b	v0, #15
	mov	w12, #19936                     ; =0x4de0
	movk	w12, #1, lsl #16
	b	LBB11_7
LBB11_6:                                ;   in Loop: Header=BB11_7 Depth=1
	add	x9, x13, x9
	add	x10, x13, x10
	cmp	x10, #256, lsl #12              ; =1048576
	csel	x10, xzr, x10, eq
	add	x12, x13, x12
	cmp	x12, #256, lsl #12              ; =1048576
	csel	x12, xzr, x12, eq
	cmp	x9, #256, lsl #12               ; =1048576
	b.hs	LBB11_43
LBB11_7:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_9 Depth 2
	sub	x13, x11, x9
	sub	x14, x11, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x11, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB11_6
; %bb.8:                                ;   in Loop: Header=BB11_7 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x20, x9
	add	x16, x20, x10
	add	x17, x20, x12
	add	x0, x21, x9
LBB11_9:                                ;   Parent Loop BB11_7 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	q1, [x15, x14]
	ldr	q2, [x16, x14]
	ldr	q3, [x17, x14]
	eor.16b	v2, v3, v2
	mov.16b	v3, v1
	usra.16b	v3, v2, #4
	bit.16b	v1, v3, v0
	str	q1, [x0, x14]
	add	x14, x14, #16
	cmp	x14, x13
	b.lo	LBB11_9
	b	LBB11_6
LBB11_10:
	cmp	w22, #1
	b.gt	LBB11_15
; %bb.11:
	cbz	w22, LBB11_25
; %bb.12:
	cmp	w22, #1
	b.ne	LBB11_14
; %bb.13:
	add	x0, sp, #16
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	mov	w4, #1048576                    ; =0x100000
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
LBB11_14:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
LBB11_15:
	cmp	w22, #2
	b.eq	LBB11_26
; %bb.16:
	cmp	w22, #3
	b.ne	LBB11_14
; %bb.17:
	add	x0, sp, #16
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	x3, x21
	mov	w4, #1048576                    ; =0x100000
	bl	__ZNK13TESTQuarkHigh8SealDataEPKhPhS2_m
	mov	x0, sp
	mov	x1, x21
	b	LBB11_27
LBB11_18:
	cmp	w22, #4
	b.eq	LBB11_38
; %bb.19:
	cmp	w22, #5
	b.ne	LBB11_14
; %bb.20:
	mov	x8, #0                          ; =0x0
	mov	w9, #4064                       ; =0xfe0
	mov	w11, #19936                     ; =0x4de0
	movk	w11, #1, lsl #16
	mov	w10, #1048576                   ; =0x100000
	b	LBB11_22
LBB11_21:                               ;   in Loop: Header=BB11_22 Depth=1
	add	x8, x12, x8
	add	x9, x12, x9
	cmp	x9, #256, lsl #12               ; =1048576
	csel	x9, xzr, x9, eq
	add	x11, x12, x11
	cmp	x11, #256, lsl #12              ; =1048576
	csel	x11, xzr, x11, eq
	cmp	x8, #256, lsl #12               ; =1048576
	b.hs	LBB11_14
LBB11_22:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_24 Depth 2
	sub	x12, x10, x8
	sub	x13, x10, x9
	cmp	x13, x12
	csel	x12, x13, x12, lo
	sub	x13, x10, x11
	cmp	x13, x12
	csel	x12, x13, x12, lo
	cbz	x12, LBB11_21
; %bb.23:                               ;   in Loop: Header=BB11_22 Depth=1
	mov	x13, #0                         ; =0x0
	add	x14, x20, x8
	add	x15, x20, x9
	add	x16, x20, x11
	add	x17, x19, x8
LBB11_24:                               ;   Parent Loop BB11_22 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	q0, [x14, x13]
	ldr	q1, [x15, x13]
	ldr	q2, [x16, x13]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x17, x13]
	add	x13, x13, #16
	cmp	x13, x12
	b.lo	LBB11_24
	b	LBB11_21
LBB11_25:
	mov	x0, x19
	mov	x1, x20
	mov	w2, #1048576                    ; =0x100000
	bl	_memcpy
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
LBB11_26:
	mov	x0, sp
	mov	x1, x20
LBB11_27:
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	mov	w4, #1048576                    ; =0x100000
	bl	__ZNK12TESTQuarkLow8SealDataEPKhPhS2_m
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
LBB11_28:
	mov	x9, #0                          ; =0x0
	mov	w10, #4064                      ; =0xfe0
	mov	w8, #19936                      ; =0x4de0
	movk	w8, #1, lsl #16
	mov	w11, #1048576                   ; =0x100000
	movi.16b	v0, #15
	mov	w12, #19936                     ; =0x4de0
	movk	w12, #1, lsl #16
	b	LBB11_30
LBB11_29:                               ;   in Loop: Header=BB11_30 Depth=1
	add	x9, x13, x9
	add	x10, x13, x10
	cmp	x10, #256, lsl #12              ; =1048576
	csel	x10, xzr, x10, eq
	add	x12, x13, x12
	cmp	x12, #256, lsl #12              ; =1048576
	csel	x12, xzr, x12, eq
	cmp	x9, #256, lsl #12               ; =1048576
	b.hs	LBB11_33
LBB11_30:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_32 Depth 2
	sub	x13, x11, x9
	sub	x14, x11, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x11, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB11_29
; %bb.31:                               ;   in Loop: Header=BB11_30 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x20, x9
	add	x16, x20, x10
	add	x17, x20, x12
	add	x0, x21, x9
LBB11_32:                               ;   Parent Loop BB11_30 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	q1, [x15, x14]
	ldr	q2, [x16, x14]
	ldr	q3, [x17, x14]
	eor.16b	v2, v3, v2
	mov.16b	v3, v1
	usra.16b	v3, v2, #4
	bit.16b	v1, v3, v0
	str	q1, [x0, x14]
	add	x14, x14, #16
	cmp	x14, x13
	b.lo	LBB11_32
	b	LBB11_29
LBB11_33:
	mov	x9, #0                          ; =0x0
	mov	w11, #4064                      ; =0xfe0
	mov	w10, #1048576                   ; =0x100000
	b	LBB11_35
LBB11_34:                               ;   in Loop: Header=BB11_35 Depth=1
	add	x9, x12, x9
	add	x11, x12, x11
	cmp	x11, #256, lsl #12              ; =1048576
	csel	x11, xzr, x11, eq
	add	x8, x12, x8
	cmp	x8, #256, lsl #12               ; =1048576
	csel	x8, xzr, x8, eq
	cmp	x9, #256, lsl #12               ; =1048576
	b.hs	LBB11_14
LBB11_35:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_37 Depth 2
	sub	x12, x10, x9
	sub	x13, x10, x11
	cmp	x13, x12
	csel	x12, x13, x12, lo
	sub	x13, x10, x8
	cmp	x13, x12
	csel	x12, x13, x12, lo
	cbz	x12, LBB11_34
; %bb.36:                               ;   in Loop: Header=BB11_35 Depth=1
	mov	x13, #0                         ; =0x0
	add	x14, x21, x9
	add	x15, x21, x11
	add	x16, x21, x8
	add	x17, x19, x9
LBB11_37:                               ;   Parent Loop BB11_35 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	q0, [x14, x13]
	ldr	q1, [x15, x13]
	ldr	q2, [x16, x13]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	str	q0, [x17, x13]
	add	x13, x13, #16
	cmp	x13, x12
	b.lo	LBB11_37
	b	LBB11_34
LBB11_38:
	mov	x8, #0                          ; =0x0
	mov	w9, #4064                       ; =0xfe0
	mov	w11, #19936                     ; =0x4de0
	movk	w11, #1, lsl #16
	mov	w10, #1048576                   ; =0x100000
	movi.16b	v0, #15
	b	LBB11_40
LBB11_39:                               ;   in Loop: Header=BB11_40 Depth=1
	add	x8, x12, x8
	add	x9, x12, x9
	cmp	x9, #256, lsl #12               ; =1048576
	csel	x9, xzr, x9, eq
	add	x11, x12, x11
	cmp	x11, #256, lsl #12              ; =1048576
	csel	x11, xzr, x11, eq
	cmp	x8, #256, lsl #12               ; =1048576
	b.hs	LBB11_14
LBB11_40:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_42 Depth 2
	sub	x12, x10, x8
	sub	x13, x10, x9
	cmp	x13, x12
	csel	x12, x13, x12, lo
	sub	x13, x10, x11
	cmp	x13, x12
	csel	x12, x13, x12, lo
	cbz	x12, LBB11_39
; %bb.41:                               ;   in Loop: Header=BB11_40 Depth=1
	mov	x13, #0                         ; =0x0
	add	x14, x20, x8
	add	x15, x20, x9
	add	x16, x20, x11
	add	x17, x19, x8
LBB11_42:                               ;   Parent Loop BB11_40 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	q1, [x14, x13]
	ldr	q2, [x15, x13]
	ldr	q3, [x16, x13]
	eor.16b	v2, v3, v2
	mov.16b	v3, v1
	usra.16b	v3, v2, #4
	bit.16b	v1, v3, v0
	str	q1, [x17, x13]
	add	x13, x13, #16
	cmp	x13, x12
	b.lo	LBB11_42
	b	LBB11_39
LBB11_43:
	mov	x9, #0                          ; =0x0
	mov	w11, #4064                      ; =0xfe0
	mov	w10, #1048576                   ; =0x100000
	b	LBB11_45
LBB11_44:                               ;   in Loop: Header=BB11_45 Depth=1
	add	x9, x12, x9
	add	x11, x12, x11
	cmp	x11, #256, lsl #12              ; =1048576
	csel	x11, xzr, x11, eq
	add	x8, x12, x8
	cmp	x8, #256, lsl #12               ; =1048576
	csel	x8, xzr, x8, eq
	cmp	x9, #256, lsl #12               ; =1048576
	b.hs	LBB11_14
LBB11_45:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_47 Depth 2
	sub	x12, x10, x9
	sub	x13, x10, x11
	cmp	x13, x12
	csel	x12, x13, x12, lo
	sub	x13, x10, x8
	cmp	x13, x12
	csel	x12, x13, x12, lo
	cbz	x12, LBB11_44
; %bb.46:                               ;   in Loop: Header=BB11_45 Depth=1
	mov	x13, #0                         ; =0x0
	add	x14, x21, x9
	add	x15, x21, x11
	add	x16, x21, x8
	add	x17, x19, x9
LBB11_47:                               ;   Parent Loop BB11_45 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	q0, [x14, x13]
	ldr	q1, [x15, x13]
	ldr	q2, [x16, x13]
	eor.16b	v1, v2, v1
	shl.16b	v1, v1, #4
	add.16b	v0, v1, v0
	rbit.16b	v0, v0
	str	q0, [x17, x13]
	add	x13, x13, #16
	cmp	x13, x12
	b.lo	LBB11_47
	b	LBB11_44
LBB11_48:
	mov	x8, #0                          ; =0x0
	mov	w9, #19936                      ; =0x4de0
	movk	w9, #1, lsl #16
	add	x10, x9, #4064
	mov	w11, #4064                      ; =0xfe0
	mov	w12, #8128                      ; =0x1fc0
	mov	w13, #39872                     ; =0x9bc0
	movk	w13, #2, lsl #16
	mov	w14, #1048576                   ; =0x100000
	movi.16b	v0, #15
	b	LBB11_50
LBB11_49:                               ;   in Loop: Header=BB11_50 Depth=1
	add	x11, x15, x11
	cmp	x11, #256, lsl #12              ; =1048576
	csel	x11, xzr, x11, eq
	add	x9, x15, x9
	cmp	x9, #256, lsl #12               ; =1048576
	csel	x9, xzr, x9, eq
	add	x12, x15, x12
	cmp	x12, #256, lsl #12              ; =1048576
	csel	x12, xzr, x12, eq
	add	x10, x15, x10
	cmp	x10, #256, lsl #12              ; =1048576
	csel	x10, xzr, x10, eq
	add	x13, x15, x13
	cmp	x13, #256, lsl #12              ; =1048576
	csel	x13, xzr, x13, eq
	add	x8, x15, x8
	cmp	x8, #256, lsl #12               ; =1048576
	b.hs	LBB11_14
LBB11_50:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB11_52 Depth 2
	sub	x15, x14, x8
	sub	x16, x14, x11
	cmp	x16, x15
	csel	x15, x16, x15, lo
	sub	x16, x14, x9
	cmp	x16, x15
	csel	x15, x16, x15, lo
	sub	x16, x14, x12
	cmp	x16, x15
	csel	x15, x16, x15, lo
	sub	x16, x14, x10
	cmp	x16, x15
	csel	x15, x16, x15, lo
	sub	x16, x14, x13
	cmp	x16, x15
	csel	x15, x16, x15, lo
	cbz	x15, LBB11_49
; %bb.51:                               ;   in Loop: Header=BB11_50 Depth=1
	mov	x16, #0                         ; =0x0
	add	x17, x20, x8
	add	x0, x20, x11
	add	x1, x20, x9
	add	x2, x20, x12
	add	x3, x20, x10
	add	x4, x20, x13
	add	x5, x19, x8
LBB11_52:                               ;   Parent Loop BB11_50 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	q1, [x17, x16]
	ldr	q2, [x0, x16]
	ldr	q3, [x1, x16]
	ldr	q4, [x2, x16]
	ldr	q5, [x3, x16]
	ldr	q6, [x4, x16]
	eor.16b	v7, v3, v2
	mov.16b	v16, v1
	usra.16b	v16, v7, #4
	bit.16b	v1, v16, v0
	eor.16b	v4, v5, v4
	usra.16b	v2, v4, #4
	eor.16b	v4, v6, v5
	usra.16b	v3, v4, #4
	eor.16b	v2, v3, v2
	shl.16b	v2, v2, #4
	add.16b	v1, v1, v2
	str	q1, [x5, x16]
	add	x16, x16, #16
	cmp	x16, x15
	b.lo	LBB11_52
	b	LBB11_49
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__14__fs10filesystem4pathdVB9nqe220106ERKS2_ ; -- Begin function _ZNSt3__14__fs10filesystem4pathdVB9nqe220106ERKS2_
	.globl	__ZNSt3__14__fs10filesystem4pathdVB9nqe220106ERKS2_
	.weak_def_can_be_hidden	__ZNSt3__14__fs10filesystem4pathdVB9nqe220106ERKS2_
	.p2align	2
__ZNSt3__14__fs10filesystem4pathdVB9nqe220106ERKS2_: ; @_ZNSt3__14__fs10filesystem4pathdVB9nqe220106ERKS2_
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x20, x1
	mov	x19, x0
	mov	x0, x1
	bl	__ZNKSt3__14__fs10filesystem4path16__root_directoryEv
	cbz	x1, LBB12_6
; %bb.1:
	cmp	x19, x20
	b.eq	LBB12_5
; %bb.2:
	ldrsb	w9, [x19, #23]
	ldrb	w8, [x20, #23]
	tbnz	w9, #31, LBB12_11
; %bb.3:
	tbnz	w8, #7, LBB12_18
; %bb.4:
	ldr	q0, [x20]
	ldr	x8, [x20, #16]
	str	x8, [x19, #16]
	str	q0, [x19]
LBB12_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB12_6:
	mov	x0, x19
	bl	__ZNKSt3__14__fs10filesystem4path10__filenameEv
	cbz	x1, LBB12_8
; %bb.7:
	mov	x0, x19
	mov	w1, #47                         ; =0x2f
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc
LBB12_8:
	ldrb	w8, [x20, #23]
	sxtb	w9, w8
	ldp	x10, x11, [x20]
	cmp	w9, #0
	csel	x7, x10, x20, lt
	csel	x6, x11, x8, lt
	ldrsb	x8, [x19, #23]
	tbnz	x8, #63, LBB12_12
; %bb.9:
	mov	w1, #22                         ; =0x16
	mov	x20, x8
	sub	x9, x1, x8
	cmp	x9, x6
	b.hs	LBB12_13
LBB12_10:
	sub	x8, x6, x1
	add	x2, x8, x20
	mov	x0, x19
	mov	x3, x20
	mov	x4, x20
	mov	x5, #0                          ; =0x0
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE21__grow_by_and_replaceEmmmmmmPKc
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB12_11:
	sxtb	w9, w8
	ldp	x10, x11, [x20]
	cmp	w9, #0
	csel	x1, x10, x20, lt
	csel	x2, x11, x8, lt
	mov	x0, x19
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb0EEERS5_PKcm
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB12_12:
	ldp	x20, x9, [x19, #8]
	and	x9, x9, #0x7fffffffffffffff
	sub	x1, x9, #1
	sub	x9, x1, x20
	cmp	x9, x6
	b.lo	LBB12_10
LBB12_13:
	cbz	x6, LBB12_5
; %bb.14:
	mov	x21, x19
	tbz	w8, #31, LBB12_16
; %bb.15:
	ldr	x21, [x19]
LBB12_16:
	add	x0, x21, x20
	mov	x1, x7
	mov	x2, x6
	mov	x22, x6
	bl	_memmove
	add	x8, x20, x22
	ldrsb	w9, [x19, #23]
	tbnz	w9, #31, LBB12_19
; %bb.17:
	and	w9, w8, #0x7f
	strb	w9, [x19, #23]
	strb	wzr, [x21, x8]
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB12_18:
	ldp	x1, x2, [x20]
	mov	x0, x19
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb1EEERS5_PKcm
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB12_19:
	str	x8, [x19, #8]
	strb	wzr, [x21, x8]
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm ; -- Begin function _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm
	.weak_def_can_be_hidden	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm
	.p2align	2
__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm: ; @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_ctor_externalEPKcm
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x8, #-9                         ; =0xfffffffffffffff7
	movk	x8, #32767, lsl #48
	cmp	x2, x8
	b.hs	LBB13_4
; %bb.1:
	mov	x19, x2
	cmp	x2, #22
	b.hi	LBB13_3
; %bb.2:
	strb	w19, [x0, #23]
	add	x2, x19, #1
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	b	_memmove
LBB13_3:
	and	x8, x19, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x20, x9, x8, eq
	mov	x22, x0
	mov	x0, x20
	mov	x21, x1
	bl	__Znwm
	mov	x1, x21
	orr	x8, x20, #0x8000000000000000
	stp	x0, x19, [x22]
	str	x8, [x22, #16]
	add	x2, x19, #1
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	b	_memmove
LBB13_4:
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb0EEERS5_PKcm ; -- Begin function _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb0EEERS5_PKcm
	.weak_def_can_be_hidden	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb0EEERS5_PKcm
	.p2align	2
__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb0EEERS5_PKcm: ; @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb0EEERS5_PKcm
	.cfi_startproc
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x2
	mov	x19, x0
	ldr	x23, [x0, #16]
	and	x8, x23, #0x7fffffffffffffff
	cmp	x2, x8
	b.hs	LBB14_2
; %bb.1:
	ldr	x21, [x19]
	str	x20, [x19, #8]
	mov	x0, x21
	mov	x2, x20
	bl	_memmove
	strb	wzr, [x21, x20]
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB14_2:
	mov	x9, #-9                         ; =0xfffffffffffffff7
	movk	x9, #32767, lsl #48
	cmp	x20, x9
	b.hs	LBB14_12
; %bb.3:
	mov	x24, x1
	tbnz	x23, #63, LBB14_5
; %bb.4:
	mov	w8, #22                         ; =0x16
	b	LBB14_7
LBB14_5:
	sub	x8, x8, #1
	mov	x9, #-12                        ; =0xfffffffffffffff4
	movk	x9, #16383, lsl #48
	cmp	x8, x9
	b.lo	LBB14_7
; %bb.6:
	mov	x0, #9223372036854775800        ; =0x7ffffffffffffff8
	bl	__Znwm
	mov	x21, x0
	mov	x22, #-8                        ; =0xfffffffffffffff8
	cbnz	x20, LBB14_8
	b	LBB14_9
LBB14_7:
	lsl	x8, x8, #1
	cmp	x20, x8
	csel	x8, x20, x8, hi
	and	x8, x8, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x22, x9, x8, eq
	mov	x0, x22
	bl	__Znwm
	mov	x21, x0
	orr	x22, x22, #0x8000000000000000
	cbz	x20, LBB14_9
LBB14_8:
	mov	x1, x24
	mov	x0, x21
	mov	x2, x20
	bl	_memcpy
LBB14_9:
	strb	wzr, [x21, x20]
	tbz	x23, #63, LBB14_11
; %bb.10:
	ldr	x0, [x19]
	bl	__ZdlPv
LBB14_11:
	stp	x21, x20, [x19]
	str	x22, [x19, #16]
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB14_12:
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb1EEERS5_PKcm ; -- Begin function _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb1EEERS5_PKcm
	.weak_def_can_be_hidden	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb1EEERS5_PKcm
	.p2align	2
__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb1EEERS5_PKcm: ; @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE17__assign_no_aliasILb1EEERS5_PKcm
	.cfi_startproc
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x2
	mov	x19, x0
	cmp	x2, #23
	b.lo	LBB15_4
; %bb.1:
	mov	x8, #-9                         ; =0xfffffffffffffff7
	movk	x8, #32767, lsl #48
	cmp	x20, x8
	b.hs	LBB15_11
; %bb.2:
	ldrsb	w24, [x19, #23]
	tbnz	w24, #31, LBB15_5
; %bb.3:
	mov	x22, x1
	mov	w8, #22                         ; =0x16
	b	LBB15_7
LBB15_4:
	strb	w20, [x19, #23]
	mov	x0, x19
	mov	x2, x20
	bl	_memmove
	strb	wzr, [x19, x20]
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB15_5:
	mov	x22, x1
	ldr	x8, [x19, #16]
	and	x8, x8, #0x7fffffffffffffff
	sub	x8, x8, #1
	mov	x9, #-12                        ; =0xfffffffffffffff4
	movk	x9, #16383, lsl #48
	cmp	x8, x9
	b.lo	LBB15_7
; %bb.6:
	mov	x21, #9223372036854775800       ; =0x7ffffffffffffff8
	mov	x0, #9223372036854775800        ; =0x7ffffffffffffff8
	bl	__Znwm
	mov	x23, x0
	b	LBB15_9
LBB15_7:
	lsl	x8, x8, #1
	cmp	x20, x8
	csel	x8, x20, x8, hi
	and	x8, x8, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x21, x9, x8, eq
	mov	x0, x21
	bl	__Znwm
	mov	x23, x0
	tbnz	w24, #31, LBB15_9
; %bb.8:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x20
	bl	_memcpy
	strb	wzr, [x23, x20]
	b	LBB15_10
LBB15_9:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x20
	bl	_memcpy
	strb	wzr, [x23, x20]
	ldr	x0, [x19]
	bl	__ZdlPv
LBB15_10:
	orr	x8, x21, #0x8000000000000000
	stp	x23, x20, [x19]
	str	x8, [x19, #16]
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB15_11:
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEC1EPKcj ; -- Begin function _ZNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEC1EPKcj
	.globl	__ZNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEC1EPKcj
	.weak_def_can_be_hidden	__ZNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEC1EPKcj
	.p2align	2
__ZNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEC1EPKcj: ; @_ZNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEC1EPKcj
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception7
; %bb.0:
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x21, x2
	mov	x20, x1
	mov	x19, x0
	str	xzr, [x0, #464]
Lloh274:
	adrp	x25, __ZTVNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh275:
	ldr	x25, [x25, __ZTVNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	add	x24, x25, #64
	str	x24, [x0, #416]
Lloh276:
	adrp	x23, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh277:
	ldr	x23, [x23, __ZTTNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	ldp	x8, x9, [x23, #8]
	str	x8, [x0]
	ldur	x8, [x8, #-24]
	str	x9, [x0, x8]
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x22, x0, x8
Ltmp729:
	add	x1, x0, #8
	mov	x0, x22
	bl	__ZNSt3__18ios_base4initEPv
Ltmp730:
; %bb.1:
	str	xzr, [x22, #136]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x22, #144]
	add	x8, x25, #24
	str	x8, [x19]
	str	x24, [x19, #416]
Ltmp732:
	add	x0, x19, #8
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEEC1Ev
Ltmp733:
; %bb.2:
Ltmp735:
	add	x0, x19, #8
	orr	w2, w21, #0x10
	mov	x1, x20
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEE4openEPKcj
Ltmp736:
; %bb.3:
	cbnz	x0, LBB16_5
; %bb.4:
	ldr	x8, [x19]
	ldur	x8, [x8, #-24]
	add	x0, x19, x8
	ldr	w8, [x0, #32]
Ltmp737:
	orr	w1, w8, #0x4
	bl	__ZNSt3__18ios_base5clearEj
Ltmp738:
LBB16_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	ret
LBB16_6:
Ltmp734:
	mov	x20, x0
	b	LBB16_9
LBB16_7:
Ltmp731:
	mov	x20, x0
	add	x0, x19, #416
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	mov	x0, x20
	bl	__Unwind_Resume
LBB16_8:
Ltmp739:
	mov	x20, x0
	add	x0, x19, #8
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
LBB16_9:
	add	x1, x23, #8
	mov	x0, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x19, #416
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh276, Lloh277
	.loh AdrpLdrGot	Lloh274, Lloh275
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table16:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Ltmp729-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp730-Ltmp729                ;   Call between Ltmp729 and Ltmp730
	.uleb128 Ltmp731-Lfunc_begin7           ;     jumps to Ltmp731
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp732-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp733-Ltmp732                ;   Call between Ltmp732 and Ltmp733
	.uleb128 Ltmp734-Lfunc_begin7           ;     jumps to Ltmp734
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp735-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp738-Ltmp735                ;   Call between Ltmp735 and Ltmp738
	.uleb128 Ltmp739-Lfunc_begin7           ;     jumps to Ltmp739
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp738-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Lfunc_end7-Ltmp738             ;   Call between Ltmp738 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m ; -- Begin function _ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
	.globl	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
	.weak_def_can_be_hidden	__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
	.p2align	2
__ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m: ; @_ZNSt3__124__put_character_sequenceB9nqe220106IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception8
; %bb.0:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x21, x2
	mov	x20, x1
	mov	x19, x0
Ltmp740:
	add	x0, sp, #8
	mov	x1, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryC1ERS3_
Ltmp741:
; %bb.1:
	ldrb	w8, [sp, #8]
	cmp	w8, #1
	b.ne	LBB17_10
; %bb.2:
	ldr	x8, [x19]
	ldur	x8, [x8, #-24]
	add	x4, x19, x8
	ldr	x22, [x4, #40]
	ldr	w24, [x4, #8]
	ldr	w23, [x4, #144]
	cmn	w23, #1
	b.ne	LBB17_7
; %bb.3:
Ltmp743:
	add	x8, sp, #24
	mov	x25, x4
	mov	x0, x4
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp744:
; %bb.4:
Ltmp745:
Lloh278:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh279:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	add	x0, sp, #24
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp746:
; %bb.5:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp747:
	mov	w1, #32                         ; =0x20
	blr	x8
Ltmp748:
; %bb.6:
	mov	x23, x0
	add	x0, sp, #24
	bl	__ZNSt3__16localeD1Ev
	mov	x4, x25
	str	w23, [x25, #144]
LBB17_7:
	mov	w8, #176                        ; =0xb0
	and	w8, w24, w8
	add	x3, x20, x21
	cmp	w8, #32
	csel	x2, x3, x20, eq
Ltmp750:
	sxtb	w5, w23
	mov	x0, x22
	mov	x1, x20
	bl	__ZNSt3__116__pad_and_outputB9nqe220106IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
Ltmp751:
; %bb.8:
	cbnz	x0, LBB17_10
; %bb.9:
	ldr	x8, [x19]
	ldur	x8, [x8, #-24]
	add	x0, x19, x8
	ldr	w8, [x0, #32]
	mov	w9, #5                          ; =0x5
Ltmp753:
	orr	w1, w8, w9
	bl	__ZNSt3__18ios_base5clearEj
Ltmp754:
LBB17_10:
	add	x0, sp, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev
LBB17_11:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB17_12:
Ltmp755:
	b	LBB17_15
LBB17_13:
Ltmp749:
	mov	x20, x0
	add	x0, sp, #24
	bl	__ZNSt3__16localeD1Ev
	b	LBB17_16
LBB17_14:
Ltmp752:
LBB17_15:
	mov	x20, x0
LBB17_16:
	add	x0, sp, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev
	b	LBB17_18
LBB17_17:
Ltmp742:
	mov	x20, x0
LBB17_18:
	mov	x0, x20
	bl	___cxa_begin_catch
	ldr	x8, [x19]
	ldur	x8, [x8, #-24]
Ltmp756:
	add	x0, x19, x8
	bl	__ZNSt3__18ios_base33__set_badbit_and_consider_rethrowEv
Ltmp757:
; %bb.19:
	bl	___cxa_end_catch
	b	LBB17_11
LBB17_20:
Ltmp758:
	mov	x19, x0
Ltmp759:
	bl	___cxa_end_catch
Ltmp760:
; %bb.21:
	mov	x0, x19
	bl	__Unwind_Resume
LBB17_22:
Ltmp761:
	bl	___clang_call_terminate
	.loh AdrpLdrGot	Lloh278, Lloh279
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table17:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp740-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp741-Ltmp740                ;   Call between Ltmp740 and Ltmp741
	.uleb128 Ltmp742-Lfunc_begin8           ;     jumps to Ltmp742
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp743-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp744-Ltmp743                ;   Call between Ltmp743 and Ltmp744
	.uleb128 Ltmp752-Lfunc_begin8           ;     jumps to Ltmp752
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp745-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp748-Ltmp745                ;   Call between Ltmp745 and Ltmp748
	.uleb128 Ltmp749-Lfunc_begin8           ;     jumps to Ltmp749
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp750-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp751-Ltmp750                ;   Call between Ltmp750 and Ltmp751
	.uleb128 Ltmp752-Lfunc_begin8           ;     jumps to Ltmp752
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp753-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Ltmp754-Ltmp753                ;   Call between Ltmp753 and Ltmp754
	.uleb128 Ltmp755-Lfunc_begin8           ;     jumps to Ltmp755
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp754-Lfunc_begin8           ; >> Call Site 6 <<
	.uleb128 Ltmp756-Ltmp754                ;   Call between Ltmp754 and Ltmp756
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp756-Lfunc_begin8           ; >> Call Site 7 <<
	.uleb128 Ltmp757-Ltmp756                ;   Call between Ltmp756 and Ltmp757
	.uleb128 Ltmp758-Lfunc_begin8           ;     jumps to Ltmp758
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp757-Lfunc_begin8           ; >> Call Site 8 <<
	.uleb128 Ltmp759-Ltmp757                ;   Call between Ltmp757 and Ltmp759
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp759-Lfunc_begin8           ; >> Call Site 9 <<
	.uleb128 Ltmp760-Ltmp759                ;   Call between Ltmp759 and Ltmp760
	.uleb128 Ltmp761-Lfunc_begin8           ;     jumps to Ltmp761
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp760-Lfunc_begin8           ; >> Call Site 10 <<
	.uleb128 Lfunc_end8-Ltmp760             ;   Call between Ltmp760 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 1
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__116__pad_and_outputB9nqe220106IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_ ; -- Begin function _ZNSt3__116__pad_and_outputB9nqe220106IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
	.globl	__ZNSt3__116__pad_and_outputB9nqe220106IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
	.weak_def_can_be_hidden	__ZNSt3__116__pad_and_outputB9nqe220106IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
	.p2align	2
__ZNSt3__116__pad_and_outputB9nqe220106IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_: ; @_ZNSt3__116__pad_and_outputB9nqe220106IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception9
; %bb.0:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x19, x0
	cbz	x0, LBB18_16
; %bb.1:
	mov	x23, x5
	mov	x20, x4
	mov	x22, x3
	mov	x21, x2
	mov	x24, x1
	ldr	x26, [x4, #24]
	sub	x25, x2, x1
	cmp	x25, #1
	b.lt	LBB18_3
; %bb.2:
	ldr	x8, [x19]
	ldr	x8, [x8, #96]
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	blr	x8
	cmp	x0, x25
	b.ne	LBB18_15
LBB18_3:
	sub	x8, x22, x24
	cmp	x26, x8
	b.le	LBB18_12
; %bb.4:
	mov	x9, #-9                         ; =0xfffffffffffffff7
	movk	x9, #32767, lsl #48
	sub	x24, x26, x8
	cmp	x24, x9
	b.hs	LBB18_17
; %bb.5:
	cmp	x24, #23
	b.hs	LBB18_7
; %bb.6:
	strb	w24, [sp, #31]
	add	x25, sp, #8
	b	LBB18_8
LBB18_7:
	and	x8, x24, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x26, x9, x8, eq
	mov	x0, x26
	bl	__Znwm
	mov	x25, x0
	orr	x8, x26, #0x8000000000000000
	stp	x0, x24, [sp, #8]
	str	x8, [sp, #24]
LBB18_8:
	mov	x0, x25
	mov	x1, x23
	mov	x2, x24
	bl	_memset
	strb	wzr, [x25, x24]
	ldrsb	w8, [sp, #31]
	ldr	x9, [sp, #8]
	cmp	w8, #0
	add	x8, sp, #8
	csel	x1, x9, x8, lt
	ldr	x8, [x19]
	ldr	x8, [x8, #96]
Ltmp762:
	mov	x0, x19
	mov	x2, x24
	blr	x8
Ltmp763:
; %bb.9:
	ldrsb	w8, [sp, #31]
	tbnz	w8, #31, LBB18_11
; %bb.10:
	cmp	x0, x24
	b.ne	LBB18_15
	b	LBB18_12
LBB18_11:
	ldr	x8, [sp, #8]
	mov	x23, x0
	mov	x0, x8
	bl	__ZdlPv
	cmp	x23, x24
	b.ne	LBB18_15
LBB18_12:
	sub	x22, x22, x21
	cmp	x22, #1
	b.lt	LBB18_14
; %bb.13:
	ldr	x8, [x19]
	ldr	x8, [x8, #96]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	blr	x8
	cmp	x0, x22
	b.ne	LBB18_15
LBB18_14:
	str	xzr, [x20, #24]
	b	LBB18_16
LBB18_15:
	mov	x19, #0                         ; =0x0
LBB18_16:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB18_17:
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
LBB18_18:
Ltmp764:
	mov	x19, x0
	ldrsb	w8, [sp, #31]
	tbz	w8, #31, LBB18_20
; %bb.19:
	ldr	x0, [sp, #8]
	bl	__ZdlPv
LBB18_20:
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table18:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Lfunc_begin9-Lfunc_begin9      ; >> Call Site 1 <<
	.uleb128 Ltmp762-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp762
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp762-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp763-Ltmp762                ;   Call between Ltmp762 and Ltmp763
	.uleb128 Ltmp764-Lfunc_begin9           ;     jumps to Ltmp764
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp763-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Lfunc_end9-Ltmp763             ;   Call between Ltmp763 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendB9nqe220106IPKcLi0EEERS5_T_SA_ ; -- Begin function _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendB9nqe220106IPKcLi0EEERS5_T_SA_
	.weak_def_can_be_hidden	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendB9nqe220106IPKcLi0EEERS5_T_SA_
	.p2align	2
__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendB9nqe220106IPKcLi0EEERS5_T_SA_: ; @_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendB9nqe220106IPKcLi0EEERS5_T_SA_
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception10
; %bb.0:
	sub	sp, sp, #112
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x19, x0
	ldrsb	x24, [x0, #23]
	subs	x20, x2, x1
	tbnz	x24, #63, LBB19_3
; %bb.1:
	b.eq	LBB19_42
; %bb.2:
	mov	w8, #0                          ; =0x0
	mov	w9, #22                         ; =0x16
	mov	x21, x24
	mov	x10, x19
	cmp	x1, x19
	b.hs	LBB19_5
	b	LBB19_9
LBB19_3:
	b.eq	LBB19_42
; %bb.4:
	ldp	x21, x8, [x19, #8]
	and	x9, x8, #0x7fffffffffffffff
	sub	x9, x9, #1
	ldr	x10, [x19]
	lsr	x8, x8, #63
	cmp	x1, x10
	b.lo	LBB19_9
LBB19_5:
	add	x10, x10, x21
	add	x10, x10, #1
	cmp	x1, x10
	b.hs	LBB19_9
; %bb.6:
	mov	x8, #-10                        ; =0xfffffffffffffff6
	movk	x8, #32767, lsl #48
	cmp	x20, x8
	b.hi	LBB19_43
; %bb.7:
	cmp	x20, #22
	b.hi	LBB19_14
; %bb.8:
	strb	w20, [sp, #31]
	add	x21, sp, #8
	b	LBB19_15
LBB19_9:
	sub	x9, x9, x21
	cmp	x9, x20
	b.hs	LBB19_13
; %bb.10:
	mov	x9, #-10                        ; =0xfffffffffffffff6
	movk	x9, #32767, lsl #48
	add	x8, x20, x21
	cmp	x8, x9
	b.hi	LBB19_43
; %bb.11:
	mov	x25, x1
	tbnz	w24, #31, LBB19_25
; %bb.12:
	mov	w9, #22                         ; =0x16
	b	LBB19_27
LBB19_13:
	mov	x9, x19
	cbnz	w8, LBB19_34
	b	LBB19_35
LBB19_14:
	and	x8, x20, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x22, x9, x8, eq
	mov	x0, x22
	mov	x21, x1
	bl	__Znwm
	mov	x1, x21
	mov	x21, x0
	orr	x8, x22, #0x8000000000000000
	stp	x0, x20, [sp, #8]
	str	x8, [sp, #24]
LBB19_15:
	mov	x0, x21
	mov	x2, x20
	bl	_memcpy
	strb	wzr, [x21, x20]
	ldrb	w8, [sp, #31]
	sxtb	w21, w8
	ldp	x9, x10, [sp, #8]
	cmp	w21, #0
	add	x11, sp, #8
	csel	x7, x9, x11, lt
	csel	x6, x10, x8, lt
	tbnz	w24, #31, LBB19_19
; %bb.16:
	mov	w1, #22                         ; =0x16
	mov	x20, x24
	sub	x8, x1, x24
	cmp	x8, x6
	b.hs	LBB19_20
LBB19_17:
	sub	x8, x6, x1
Ltmp765:
	add	x2, x8, x20
	mov	x0, x19
	mov	x3, x20
	mov	x4, x20
	mov	x5, #0                          ; =0x0
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE21__grow_by_and_replaceEmmmmmmPKc
Ltmp766:
; %bb.18:
	ldrb	w21, [sp, #31]
	b	LBB19_40
LBB19_19:
	ldp	x20, x8, [x19, #8]
	and	x8, x8, #0x7fffffffffffffff
	sub	x1, x8, #1
	sub	x8, x1, x20
	cmp	x8, x6
	b.lo	LBB19_17
LBB19_20:
	cbz	x6, LBB19_40
; %bb.21:
	mov	x22, x19
	tbz	w24, #31, LBB19_23
; %bb.22:
	ldr	x22, [x19]
LBB19_23:
	add	x0, x22, x20
	mov	x1, x7
	mov	x2, x6
	mov	x23, x6
	bl	_memmove
	add	x8, x20, x23
	ldrsb	w9, [x19, #23]
	tbnz	w9, #31, LBB19_38
; %bb.24:
	and	w9, w8, #0x7f
	strb	w9, [x19, #23]
	b	LBB19_39
LBB19_25:
	ldr	x9, [x19, #16]
	and	x9, x9, #0x7fffffffffffffff
	sub	x9, x9, #1
	mov	x10, #-12                       ; =0xfffffffffffffff4
	movk	x10, #16383, lsl #48
	cmp	x9, x10
	b.lo	LBB19_27
; %bb.26:
	mov	x22, #9223372036854775800       ; =0x7ffffffffffffff8
	mov	x0, #9223372036854775800        ; =0x7ffffffffffffff8
	bl	__Znwm
	mov	x23, x0
	b	LBB19_28
LBB19_27:
	lsl	x9, x9, #1
	cmp	x8, x9
	csel	x8, x8, x9, hi
	and	x8, x8, #0x7ffffffffffffff8
	add	x8, x8, #8
	mov	w9, #25                         ; =0x19
	cmp	x8, #24
	csel	x22, x9, x8, eq
	mov	x0, x22
	bl	__Znwm
	mov	x23, x0
	mov	x1, x19
	tbz	w24, #31, LBB19_29
LBB19_28:
	ldr	x1, [x19]
LBB19_29:
	cbz	x21, LBB19_31
; %bb.30:
	mov	x0, x23
	mov	x2, x21
	bl	_memmove
LBB19_31:
	tbz	w24, #31, LBB19_33
; %bb.32:
	ldr	x0, [x19]
	bl	__ZdlPv
LBB19_33:
	orr	x8, x22, #0x8000000000000000
	stp	x21, x8, [x19, #8]
	str	x23, [x19]
	mov	x1, x25
LBB19_34:
	ldr	x9, [x19]
LBB19_35:
	add	x22, x9, x21
	mov	x0, x22
	mov	x2, x20
	bl	_memmove
	strb	wzr, [x22, x20]
	add	x8, x20, x21
	ldrsb	w9, [x19, #23]
	tbnz	w9, #31, LBB19_37
; %bb.36:
	and	w8, w8, #0x7f
	strb	w8, [x19, #23]
	b	LBB19_42
LBB19_37:
	str	x8, [x19, #8]
	b	LBB19_42
LBB19_38:
	str	x8, [x19, #8]
LBB19_39:
	strb	wzr, [x22, x8]
LBB19_40:
	tbz	w21, #7, LBB19_42
; %bb.41:
	ldr	x0, [sp, #8]
	bl	__ZdlPv
LBB19_42:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB19_43:
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB9nqe220106Ev
LBB19_44:
Ltmp767:
	mov	x19, x0
	ldrsb	w8, [sp, #31]
	tbz	w8, #31, LBB19_46
; %bb.45:
	ldr	x0, [sp, #8]
	bl	__ZdlPv
LBB19_46:
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Lfunc_begin10-Lfunc_begin10    ; >> Call Site 1 <<
	.uleb128 Ltmp765-Lfunc_begin10          ;   Call between Lfunc_begin10 and Ltmp765
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp765-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp766-Ltmp765                ;   Call between Ltmp765 and Ltmp766
	.uleb128 Ltmp767-Lfunc_begin10          ;     jumps to Ltmp767
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp766-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Lfunc_end10-Ltmp766            ;   Call between Ltmp766 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.1
__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.1: ; @_ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.1
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.2
__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.2: ; @_ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.2
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.3
__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.3: ; @_ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.3
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.4
__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.4: ; @_ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.4
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.5
__ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.5: ; @_ZN15TESTQuarkChecks15CheckArithmeticI13TESTQuarkHighLb1EEEvv.cold.5
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.1
__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.1: ; @_ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.1
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.2
__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.2: ; @_ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.2
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.3
__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.3: ; @_ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.3
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.4
__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.4: ; @_ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.4
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.5
__ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.5: ; @_ZN15TESTQuarkChecks15CheckArithmeticI12TESTQuarkLowLb0EEEvv.cold.5
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.1
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.1: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.1
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.2
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.2: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.2
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.3
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.3: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.3
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.4
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.4: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.4
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.5
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.5: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.5
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.6
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.6: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.6
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.7
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.7: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.7
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.8
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.8: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.8
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.9
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.9: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.9
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.10
__ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.10: ; @_ZN15TESTQuarkChecks15CheckValidationI13TESTQuarkHighEEvv.cold.10
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.1
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.1: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.1
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.2
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.2: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.2
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.3
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.3: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.3
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.4
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.4: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.4
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.5
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.5: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.5
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.6
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.6: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.6
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.7
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.7: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.7
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.8
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.8: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.8
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.9
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.9: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.9
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.10
__ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.10: ; @_ZN15TESTQuarkChecks15CheckValidationI12TESTQuarkLowEEvv.cold.10
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_0
_OUTLINED_FUNCTION_0:                   ; @OUTLINED_FUNCTION_0 Thunk
	.cfi_startproc
; %bb.0:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	b	___cxa_throw
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"PASS: scalar exhaustive arithmetic (131072 combinations), preserved nibbles, pair/in-place round trips, invalid inputs."

l_.str.1:                               ; @.str.1
	.asciz	"PASS: NEON encrypt/decrypt/in-place, sequential pair, exact fused pair, pair+RBIT; 30 length/offset cases."

l_.str.2:                               ; @.str.2
	.asciz	"--check"

l_.str.3:                               ; @.str.3
	.asciz	"Usage: %s LABEL EXISTING_OUTPUT_DIRECTORY | --check\n"

l_.str.4:                               ; @.str.4
	.asciz	"FAIL: %s\n"

l_.str.5:                               ; @.str.5
	.asciz	"Quark exhaustive seal rejected valid input"

l_.str.6:                               ; @.str.6
	.asciz	"Quark changed a protected sample nibble"

l_.str.7:                               ; @.str.7
	.asciz	"Quark nibble arithmetic mismatch"

l_.str.8:                               ; @.str.8
	.asciz	"Quark exhaustive unseal rejected valid input"

l_.str.9:                               ; @.str.9
	.asciz	"Quark exhaustive round trip failed"

	.section	__TEXT,__const
	.p2align	2, 0x0                          ; @constinit
l_constinit:
	.long	32                              ; 0x20
	.long	96                              ; 0x60
	.long	1024                            ; 0x400
	.long	65536                           ; 0x10000
	.long	1048576                         ; 0x100000

	.p2align	3, 0x0                          ; @constinit.10
l_constinit.10:
	.space	16
	.quad	0                               ; 0x0
	.quad	1                               ; 0x1
	.quad	127                             ; 0x7f
	.quad	2671                            ; 0xa6f
	.quad	-1                              ; 0xffffffffffffffff
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"High seal failed"

l_.str.12:                              ; @.str.12
	.asciz	"High in-place seal failed"

l_.str.13:                              ; @.str.13
	.asciz	"High in-place result mismatch"

l_.str.14:                              ; @.str.14
	.asciz	"Low seal failed"

l_.str.15:                              ; @.str.15
	.asciz	"Low in-place seal failed"

l_.str.16:                              ; @.str.16
	.asciz	"Pair in-place result mismatch"

l_.str.17:                              ; @.str.17
	.asciz	"Low unseal failed"

l_.str.18:                              ; @.str.18
	.asciz	"High unseal failed"

l_.str.19:                              ; @.str.19
	.asciz	"High/Low pair round trip failed"

l_.str.20:                              ; @.str.20
	.asciz	"Low in-place unseal failed"

l_.str.21:                              ; @.str.21
	.asciz	"High in-place unseal failed"

l_.str.22:                              ; @.str.22
	.asciz	"Pair in-place inverse mismatch"

l_.str.23:                              ; @.str.23
	.asciz	"vector"

l_.str.24:                              ; @.str.24
	.asciz	"Zero length should succeed"

l_.str.25:                              ; @.str.25
	.asciz	"Zero inverse length should succeed"

l_.str.27:                              ; @.str.27
	.asciz	"Invalid length accepted"

l_.str.28:                              ; @.str.28
	.asciz	"Invalid inverse length accepted"

l_.str.29:                              ; @.str.29
	.asciz	"Null input accepted"

l_.str.30:                              ; @.str.30
	.asciz	"Null output accepted"

l_.str.31:                              ; @.str.31
	.asciz	"Rejected call changed destination"

l_.str.32:                              ; @.str.32
	.asciz	"Partial overlap accepted"

l_.str.33:                              ; @.str.33
	.asciz	"Reverse partial overlap accepted"

l_.str.34:                              ; @.str.34
	.asciz	"Rejected overlap changed input"

	.section	__TEXT,__const
	.p2align	2, 0x0                          ; @constinit.36
l_constinit.36:
	.long	32                              ; 0x20
	.long	64                              ; 0x40
	.long	96                              ; 0x60
	.long	1024                            ; 0x400
	.long	65536                           ; 0x10000
	.long	1048576                         ; 0x100000

	.p2align	3, 0x0                          ; @constinit.37
l_constinit.37:
	.space	16
	.quad	0                               ; 0x0
	.quad	1                               ; 0x1
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	127                             ; 0x7f
	.quad	2671                            ; 0xa6f
	.quad	-1                              ; 0xffffffffffffffff
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"High reference failed"

l_.str.39:                              ; @.str.39
	.asciz	"High NEON/reference mismatch"

l_.str.40:                              ; @.str.40
	.asciz	"High NEON inverse mismatch"

l_.str.41:                              ; @.str.41
	.asciz	"High NEON in-place mismatch"

l_.str.42:                              ; @.str.42
	.asciz	"High NEON in-place inverse mismatch"

l_.str.43:                              ; @.str.43
	.asciz	"Low reference failed"

l_.str.44:                              ; @.str.44
	.asciz	"Low NEON/reference mismatch"

l_.str.45:                              ; @.str.45
	.asciz	"Low NEON inverse mismatch"

l_.str.46:                              ; @.str.46
	.asciz	"Low NEON in-place mismatch"

l_.str.47:                              ; @.str.47
	.asciz	"Low NEON in-place inverse mismatch"

l_.str.48:                              ; @.str.48
	.asciz	"Pair High reference failed"

l_.str.49:                              ; @.str.49
	.asciz	"Pair Low reference failed"

l_.str.50:                              ; @.str.50
	.asciz	"Two-pass NEON pair mismatch"

l_.str.51:                              ; @.str.51
	.asciz	"Fused NEON pair mismatch"

l_.str.52:                              ; @.str.52
	.asciz	"Fused pair inverse mismatch"

l_.str.53:                              ; @.str.53
	.asciz	"Pair plus RBIT mismatch"

l_.str.54:                              ; @.str.54
	.asciz	"Pair plus RBIT inverse mismatch"

l_.str.55:                              ; @.str.55
	.asciz	"basic_string"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @_ZN12_GLOBAL__N_16kNamesE
__ZN12_GLOBAL__N_16kNamesE:
	.quad	l_.str.66
	.quad	l_.str.67
	.quad	l_.str.68
	.quad	l_.str.69
	.quad	l_.str.70
	.quad	l_.str.71
	.quad	l_.str.72
	.quad	l_.str.73
	.quad	l_.str.74

	.section	__TEXT,__cstring,cstring_literals
l_.str.56:                              ; @.str.56
	.asciz	"-samples.csv"

l_.str.57:                              ; @.str.57
	.asciz	"-summary.csv"

l_.str.58:                              ; @.str.58
	.asciz	"Cannot write benchmark CSVs"

l_.str.59:                              ; @.str.59
	.asciz	"case,sample,us_per_1MiB\n"

l_.str.60:                              ; @.str.60
	.asciz	"case,median_us_per_1MiB,min_us,max_us,ns_per_byte,GiB_per_second\n"

l_.str.61:                              ; @.str.61
	.asciz	"%s: 1 MiB blocks; 32-byte windows; offsets %zu,%zu; single caller thread.\n"

l_.str.62:                              ; @.str.62
	.asciz	"%u samples x %u passes; warm buffers; median (min..max). Pair counts one complete High then Low.\n"

l_.str.63:                              ; @.str.63
	.asciz	"case                       us/1MiB                  ns/byte    GiB/s"

l_.str.64:                              ; @.str.64
	.asciz	"%-25s %8.3f (%8.3f..%8.3f)  %7.4f   %6.2f\n"

l_.str.65:                              ; @.str.65
	.asciz	"Checksum: %llu\n"

l_.str.66:                              ; @.str.66
	.asciz	"copy"

l_.str.67:                              ; @.str.67
	.asciz	"scalar High"

l_.str.68:                              ; @.str.68
	.asciz	"scalar Low"

l_.str.69:                              ; @.str.69
	.asciz	"scalar High+Low"

l_.str.70:                              ; @.str.70
	.asciz	"NEON High"

l_.str.71:                              ; @.str.71
	.asciz	"NEON Low"

l_.str.72:                              ; @.str.72
	.asciz	"NEON High+Low"

l_.str.73:                              ; @.str.73
	.asciz	"NEON fused High+Low"

l_.str.74:                              ; @.str.74
	.asciz	"NEON High+Low+RBIT"

l_.str.75:                              ; @.str.75
	.asciz	"diffusion.csv"

l_.str.76:                              ; @.str.76
	.asciz	"Cannot write diffusion CSV"

l_.str.77:                              ; @.str.77
	.asciz	"variant,pairs,flipped_input_bit,changed_bytes,changed_bits,changed_columns,changed_output_planes\n"

l_.str.78:                              ; @.str.78
	.asciz	"pair+RBIT"

l_.str.79:                              ; @.str.79
	.asciz	"pair"

.subsections_via_symbols
