// The functions of `src/internal/vg_rsa_load_be.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_rsa_load_be:
	.cfi_startproc
	.cfi_same_value x0
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x9
	.cfi_same_value x10
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	movz x3, #0, lsl #0
	movz x6, #7, lsl #0
20:
	sub x2, x2, #1
	lsl x3, x3, #8
	ldrb w4, [x1, #0]
	add x3, x3, x4
	add x1, x1, #1
	and x5, x2, x6
	cbz x5, 21f
	b 22f
21:
	add x5, x8, x2
	str x3, [x5, #0]
	movz x3, #0, lsl #0
22:
	cbnz x2, 20b
	ret
	.cfi_endproc
	.p2align 6
