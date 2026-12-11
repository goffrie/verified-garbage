// The functions of `src/internal/vg_mldsa_seed_indices.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_mldsa_seed_indices:
	.cfi_startproc
	.cfi_same_value x0
	.cfi_same_value x1
	.cfi_same_value x2
	.cfi_same_value x3
	.cfi_same_value x4
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x10
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	strb w9, [x28, #1440]
	lsr x9, x9, #8
	strb w9, [x28, #1441]
	lsr x9, x9, #8
	strb w9, [x28, #1474]
	lsr x9, x9, #8
	strb w9, [x28, #1475]
	lsr x9, x9, #8
	strb w9, [x28, #1508]
	lsr x9, x9, #8
	strb w9, [x28, #1509]
	lsr x9, x9, #8
	ret
	.cfi_endproc
	.p2align 6
