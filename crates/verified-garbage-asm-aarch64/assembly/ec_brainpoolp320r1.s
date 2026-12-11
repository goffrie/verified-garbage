// The functions of `src/ec_brainpoolp320r1.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_ec_brainpoolp320r1_public_key:
	.cfi_startproc
	add x4, x2, #0
	add x3, x1, #0
	add x2, x1, #0
	stp x19, x20, [x4, #0]
	stp x21, x22, [x4, #16]
	stp x23, x24, [x4, #32]
	stp x25, x30, [x4, #48]
	add x20, x0, #0
	.cfi_escape 0x10, 20, 2, 116, 8
	add x0, x4, #0
	.cfi_escape 0x10, 30, 2, 112, 56
	bl {vg_brainpoolp320r1_setup}
	ldr x30, [x0, #56]
	.cfi_restore x30
	movz x19, #40, lsl #0
	.cfi_escape 0x10, 19, 2, 112, 0
	movz x5, #1, lsl #0
20:
	sub x19, x19, #1
	add x16, x0, x19
	ldrb w1, [x16, #1304]
	lsl x17, x19, #3
	add x17, x0, x17
	and x2, x1, x5
	strb w2, [x17, #1864]
	lsr x2, x1, #1
	and x2, x2, x5
	strb w2, [x17, #1865]
	lsr x2, x1, #2
	and x2, x2, x5
	strb w2, [x17, #1866]
	lsr x2, x1, #3
	and x2, x2, x5
	strb w2, [x17, #1867]
	lsr x2, x1, #4
	and x2, x2, x5
	strb w2, [x17, #1868]
	lsr x2, x1, #5
	and x2, x2, x5
	strb w2, [x17, #1869]
	lsr x2, x1, #6
	and x2, x2, x5
	strb w2, [x17, #1870]
	lsr x2, x1, #7
	and x2, x2, x5
	strb w2, [x17, #1871]
	cbnz x19, 20b
	ldr x1, [x0, #384]
	str x1, [x0, #624]
	ldr x1, [x0, #392]
	str x1, [x0, #632]
	ldr x1, [x0, #400]
	str x1, [x0, #640]
	ldr x1, [x0, #408]
	str x1, [x0, #648]
	ldr x1, [x0, #416]
	str x1, [x0, #656]
	ldr x1, [x0, #424]
	str x1, [x0, #664]
	ldr x1, [x0, #432]
	str x1, [x0, #672]
	ldr x1, [x0, #440]
	str x1, [x0, #680]
	ldr x1, [x0, #448]
	str x1, [x0, #688]
	ldr x1, [x0, #456]
	str x1, [x0, #696]
	movz x1, #13568, lsl #0
	movk x1, #23663, lsl #16
	movk x1, #58758, lsl #32
	movk x1, #25058, lsl #48
	str x1, [x0, #544]
	movz x1, #39103, lsl #0
	movk x1, #28773, lsl #16
	movk x1, #49089, lsl #32
	movk x1, #40714, lsl #48
	str x1, [x0, #552]
	movz x1, #37132, lsl #0
	movk x1, #54576, lsl #16
	movk x1, #1601, lsl #32
	movk x1, #21989, lsl #48
	str x1, [x0, #560]
	movz x1, #16987, lsl #0
	movk x1, #50131, lsl #16
	movk x1, #58520, lsl #32
	movk x1, #61942, lsl #48
	str x1, [x0, #568]
	movz x1, #23241, lsl #0
	movk x1, #3872, lsl #16
	movk x1, #33054, lsl #32
	movk x1, #4839, lsl #48
	str x1, [x0, #576]
	mov v29.d[0], x30
	.cfi_escape 0x10, 20, 2, 112, 8
	.cfi_escape 0x10, 21, 2, 112, 16
	.cfi_escape 0x10, 22, 2, 112, 24
	.cfi_escape 0x10, 23, 2, 112, 32
	.cfi_escape 0x10, 24, 2, 112, 40
	.cfi_escape 0x10, 25, 2, 112, 48
	.cfi_escape 0x10, 30, 2, 112, 56
	bl {vg_brainpoolp320r1_mul}
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	umov x30, v29.d[0]
	.cfi_restore x30
	ldr x1, [x0, #64]
	str x1, [x0, #3192]
	ldr x1, [x0, #72]
	str x1, [x0, #3200]
	ldr x1, [x0, #80]
	str x1, [x0, #3208]
	ldr x1, [x0, #88]
	str x1, [x0, #3216]
	ldr x1, [x0, #96]
	str x1, [x0, #3224]
	ldr x1, [x0, #704]
	str x1, [x0, #3232]
	ldr x1, [x0, #712]
	str x1, [x0, #3240]
	ldr x1, [x0, #720]
	str x1, [x0, #3248]
	ldr x1, [x0, #728]
	str x1, [x0, #3256]
	ldr x1, [x0, #736]
	str x1, [x0, #3264]
	movz x1, #43482, lsl #0
	movk x1, #52636, lsl #16
	movk x1, #33134, lsl #32
	movk x1, #56023, lsl #48
	str x1, [x0, #3272]
	movz x1, #42234, lsl #0
	movk x1, #52789, lsl #16
	movk x1, #31921, lsl #32
	movk x1, #56833, lsl #48
	str x1, [x0, #3280]
	movz x1, #62979, lsl #0
	movk x1, #24798, lsl #16
	movk x1, #62424, lsl #32
	movk x1, #18097, lsl #48
	str x1, [x0, #3288]
	movz x1, #58742, lsl #0
	movk x1, #44381, lsl #16
	movk x1, #56404, lsl #32
	movk x1, #2965, lsl #48
	str x1, [x0, #3296]
	movz x1, #61114, lsl #0
	movk x1, #60453, lsl #16
	movk x1, #60115, lsl #32
	movk x1, #25388, lsl #48
	str x1, [x0, #3304]
	movz x1, #40553, lsl #0
	movk x1, #10890, lsl #16
	movk x1, #39842, lsl #32
	movk x1, #15646, lsl #48
	str x1, [x0, #3312]
	mov v29.d[0], x30
	.cfi_escape 0x10, 30, 2, 112, 56
	bl {vg_inv5}
	umov x30, v29.d[0]
	.cfi_restore x30
	mov v31.d[1], x30
	mov v31.d[0], x21
	mov v30.d[0], x22
	mov v30.d[1], x23
	mov v27.d[0], x24
	mov v27.d[1], x25
	add x21, x0, #1424
	.cfi_escape 0x10, 21, 3, 133, 128, 117
	add x22, x0, #624
	.cfi_escape 0x10, 22, 3, 133, 136, 117
	add x23, x0, #1224
	.cfi_escape 0x10, 23, 3, 133, 144, 117
	.cfi_escape 0x10, 24, 3, 133, 152, 117
	.cfi_escape 0x10, 25, 3, 133, 160, 117
	.cfi_escape 0x10, 30, 3, 133, 168, 117
	bl {vg_brainpoolp320r1_prod}
	umov x30, v31.d[1]
	.cfi_restore x30
	umov x21, v31.d[0]
	.cfi_restore x21
	.cfi_escape 0x10, 22, 3, 134, 168, 123
	.cfi_escape 0x10, 23, 3, 134, 176, 123
	.cfi_escape 0x10, 24, 3, 134, 184, 123
	.cfi_escape 0x10, 25, 3, 134, 192, 123
	umov x22, v30.d[0]
	.cfi_restore x22
	.cfi_escape 0x10, 23, 3, 135, 216, 118
	.cfi_escape 0x10, 24, 3, 135, 224, 118
	.cfi_escape 0x10, 25, 3, 135, 232, 118
	umov x23, v30.d[1]
	.cfi_restore x23
	.cfi_escape 0x10, 24, 2, 112, 40
	.cfi_escape 0x10, 25, 2, 112, 48
	umov x24, v27.d[0]
	.cfi_restore x24
	umov x25, v27.d[1]
	.cfi_restore x25
	mov v31.d[1], x30
	mov v31.d[0], x21
	mov v30.d[0], x22
	mov v30.d[1], x23
	mov v27.d[0], x24
	mov v27.d[1], x25
	add x21, x0, #1464
	.cfi_escape 0x10, 21, 3, 133, 216, 116
	add x22, x0, #1424
	.cfi_escape 0x10, 22, 3, 133, 224, 116
	add x23, x0, #224
	.cfi_escape 0x10, 23, 3, 133, 232, 116
	.cfi_escape 0x10, 24, 3, 133, 240, 116
	.cfi_escape 0x10, 25, 3, 133, 248, 116
	.cfi_escape 0x10, 30, 3, 133, 128, 117
	bl {vg_brainpoolp320r1_prod}
	umov x30, v31.d[1]
	.cfi_restore x30
	umov x21, v31.d[0]
	.cfi_restore x21
	.cfi_escape 0x10, 22, 3, 134, 136, 117
	.cfi_escape 0x10, 23, 3, 134, 144, 117
	.cfi_escape 0x10, 24, 3, 134, 152, 117
	.cfi_escape 0x10, 25, 3, 134, 160, 117
	umov x22, v30.d[0]
	.cfi_restore x22
	.cfi_escape 0x10, 23, 3, 135, 192, 126
	.cfi_escape 0x10, 24, 3, 135, 200, 126
	.cfi_escape 0x10, 25, 3, 135, 208, 126
	umov x23, v30.d[1]
	.cfi_restore x23
	.cfi_escape 0x10, 24, 2, 112, 40
	.cfi_escape 0x10, 25, 2, 112, 48
	umov x24, v27.d[0]
	.cfi_restore x24
	umov x25, v27.d[1]
	.cfi_restore x25
	mov v31.d[1], x30
	mov v31.d[0], x21
	mov v30.d[0], x22
	mov v30.d[1], x23
	mov v27.d[0], x24
	mov v27.d[1], x25
	add x21, x0, #1584
	.cfi_escape 0x10, 21, 3, 133, 224, 115
	add x22, x0, #664
	.cfi_escape 0x10, 22, 3, 133, 232, 115
	add x23, x0, #1224
	.cfi_escape 0x10, 23, 3, 133, 240, 115
	.cfi_escape 0x10, 24, 3, 133, 248, 115
	.cfi_escape 0x10, 25, 3, 133, 128, 116
	.cfi_escape 0x10, 30, 3, 133, 136, 116
	bl {vg_brainpoolp320r1_prod}
	umov x30, v31.d[1]
	.cfi_restore x30
	umov x21, v31.d[0]
	.cfi_restore x21
	.cfi_escape 0x10, 22, 3, 134, 128, 123
	.cfi_escape 0x10, 23, 3, 134, 136, 123
	.cfi_escape 0x10, 24, 3, 134, 144, 123
	.cfi_escape 0x10, 25, 3, 134, 152, 123
	umov x22, v30.d[0]
	.cfi_restore x22
	.cfi_escape 0x10, 23, 3, 135, 216, 118
	.cfi_escape 0x10, 24, 3, 135, 224, 118
	.cfi_escape 0x10, 25, 3, 135, 232, 118
	umov x23, v30.d[1]
	.cfi_restore x23
	.cfi_escape 0x10, 24, 2, 112, 40
	.cfi_escape 0x10, 25, 2, 112, 48
	umov x24, v27.d[0]
	.cfi_restore x24
	umov x25, v27.d[1]
	.cfi_restore x25
	mov v31.d[1], x30
	mov v31.d[0], x21
	mov v30.d[0], x22
	mov v30.d[1], x23
	mov v27.d[0], x24
	mov v27.d[1], x25
	add x21, x0, #1784
	.cfi_escape 0x10, 21, 3, 133, 152, 114
	add x22, x0, #1584
	.cfi_escape 0x10, 22, 3, 133, 160, 114
	add x23, x0, #224
	.cfi_escape 0x10, 23, 3, 133, 168, 114
	.cfi_escape 0x10, 24, 3, 133, 176, 114
	.cfi_escape 0x10, 25, 3, 133, 184, 114
	.cfi_escape 0x10, 30, 3, 133, 192, 114
	bl {vg_brainpoolp320r1_prod}
	umov x30, v31.d[1]
	.cfi_restore x30
	umov x21, v31.d[0]
	.cfi_restore x21
	.cfi_escape 0x10, 22, 3, 134, 232, 115
	.cfi_escape 0x10, 23, 3, 134, 240, 115
	.cfi_escape 0x10, 24, 3, 134, 248, 115
	.cfi_escape 0x10, 25, 3, 134, 128, 116
	umov x22, v30.d[0]
	.cfi_restore x22
	.cfi_escape 0x10, 23, 3, 135, 192, 126
	.cfi_escape 0x10, 24, 3, 135, 200, 126
	.cfi_escape 0x10, 25, 3, 135, 208, 126
	umov x23, v30.d[1]
	.cfi_restore x23
	.cfi_escape 0x10, 24, 2, 112, 40
	.cfi_escape 0x10, 25, 2, 112, 48
	umov x24, v27.d[0]
	.cfi_restore x24
	umov x25, v27.d[1]
	.cfi_restore x25
	movz x7, #0, lsl #0
	ldr x1, [x0, #1344]
	ldr x2, [x0, #104]
	subs x16, x1, x2
	ldr x1, [x0, #1352]
	ldr x2, [x0, #112]
	sbcs x16, x1, x2
	ldr x1, [x0, #1360]
	ldr x2, [x0, #120]
	sbcs x16, x1, x2
	ldr x1, [x0, #1368]
	ldr x2, [x0, #128]
	sbcs x16, x1, x2
	ldr x1, [x0, #1376]
	ldr x2, [x0, #136]
	sbcs x16, x1, x2
	sbc x2, x7, x7
	add x4, x2, #0
	movz x7, #0, lsl #0
	ldr x1, [x0, #1344]
	ldr x2, [x0, #1352]
	orr x1, x1, x2
	ldr x2, [x0, #1360]
	orr x1, x1, x2
	ldr x2, [x0, #1368]
	orr x1, x1, x2
	ldr x2, [x0, #1376]
	orr x1, x1, x2
	subs x16, x7, x1
	sbc x2, x7, x7
	and x2, x2, x4
	ldr x1, [x0, #1824]
	and x1, x1, x2
	str x1, [x0, #1824]
	movz x7, #0, lsl #0
	ldr x1, [x0, #704]
	ldr x2, [x0, #712]
	orr x1, x1, x2
	ldr x2, [x0, #720]
	orr x1, x1, x2
	ldr x2, [x0, #728]
	orr x1, x1, x2
	ldr x2, [x0, #736]
	orr x1, x1, x2
	subs x16, x7, x1
	sbc x2, x7, x7
	ldr x1, [x0, #1824]
	and x1, x1, x2
	str x1, [x0, #1824]
	ldr x3, [x0, #1824]
	movz x1, #4, lsl #0
	and x1, x1, x3
	strb w1, [x20, #0]
	add x6, x20, #1
	ldr x1, [x0, #1464]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #32]
	ldr x1, [x0, #1472]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #24]
	ldr x1, [x0, #1480]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #16]
	ldr x1, [x0, #1488]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #8]
	ldr x1, [x0, #1496]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #0]
	ldr x1, [x0, #1784]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #72]
	ldr x1, [x0, #1792]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #64]
	ldr x1, [x0, #1800]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #56]
	ldr x1, [x0, #1808]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #48]
	ldr x1, [x0, #1816]
	and x1, x1, x3
	rev x1, x1
	str x1, [x6, #40]
	ldp x19, x20, [x0, #0]
	.cfi_restore x19
	.cfi_restore x20
	ldp x21, x22, [x0, #16]
	ldp x23, x24, [x0, #32]
	ldp x25, x30, [x0, #48]
	movz x1, #1, lsl #0
	and x0, x3, x1
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x5, #0, lsl #0
	movz x6, #0, lsl #0
	movz x7, #0, lsl #0
	movz x8, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x13, #0, lsl #0
	movz x14, #0, lsl #0
	movz x15, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	movi v27.2d, #0
	movi v29.2d, #0
	movi v30.2d, #0
	movi v31.2d, #0
	tst x1, x1
	add w0, w0, #0
	ret
	.cfi_endproc
	.p2align 6
