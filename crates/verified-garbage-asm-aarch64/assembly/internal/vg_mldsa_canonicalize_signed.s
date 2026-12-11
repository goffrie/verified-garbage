// The functions of `src/internal/vg_mldsa_canonicalize_signed.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_mldsa_canonicalize_signed:
	.cfi_startproc
	.cfi_same_value x1
	.cfi_same_value x2
	.cfi_same_value x3
	.cfi_same_value x4
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	movz w9, #57345, lsl #0
	movk w9, #127, lsl #16
	dup v16.4s, w9
	movz x10, #16, lsl #0
20:
	ldr q0, [x0, #0]
	sshr v7.4s, v0.4s, #31
	and v7.16b, v7.16b, v16.16b
	add v0.4s, v0.4s, v7.4s
	str q0, [x0, #0]
	ldr q0, [x0, #16]
	sshr v7.4s, v0.4s, #31
	and v7.16b, v7.16b, v16.16b
	add v0.4s, v0.4s, v7.4s
	str q0, [x0, #16]
	ldr q0, [x0, #32]
	sshr v7.4s, v0.4s, #31
	and v7.16b, v7.16b, v16.16b
	add v0.4s, v0.4s, v7.4s
	str q0, [x0, #32]
	ldr q0, [x0, #48]
	sshr v7.4s, v0.4s, #31
	and v7.16b, v7.16b, v16.16b
	add v0.4s, v0.4s, v7.4s
	str q0, [x0, #48]
	add x0, x0, #64
	sub x10, x10, #1
	cbnz x10, 20b
	ret
	.cfi_endproc
	.p2align 6
