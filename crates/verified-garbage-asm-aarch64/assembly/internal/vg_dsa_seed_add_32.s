// The functions of `src/internal/vg_dsa_seed_add_32.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_dsa_seed_add_32:
	.cfi_startproc
	.cfi_same_value x1
	.cfi_same_value x2
	.cfi_same_value x4
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x9
	.cfi_same_value x10
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	ldrb w3, [x1, #31]
	add x0, x0, x3
	strb w0, [x2, #31]
	lsr x0, x0, #8
	ldrb w3, [x1, #30]
	add x0, x0, x3
	strb w0, [x2, #30]
	lsr x0, x0, #8
	ldrb w3, [x1, #29]
	add x0, x0, x3
	strb w0, [x2, #29]
	lsr x0, x0, #8
	ldrb w3, [x1, #28]
	add x0, x0, x3
	strb w0, [x2, #28]
	lsr x0, x0, #8
	ldrb w3, [x1, #27]
	add x0, x0, x3
	strb w0, [x2, #27]
	lsr x0, x0, #8
	ldrb w3, [x1, #26]
	add x0, x0, x3
	strb w0, [x2, #26]
	lsr x0, x0, #8
	ldrb w3, [x1, #25]
	add x0, x0, x3
	strb w0, [x2, #25]
	lsr x0, x0, #8
	ldrb w3, [x1, #24]
	add x0, x0, x3
	strb w0, [x2, #24]
	lsr x0, x0, #8
	ldrb w3, [x1, #23]
	add x0, x0, x3
	strb w0, [x2, #23]
	lsr x0, x0, #8
	ldrb w3, [x1, #22]
	add x0, x0, x3
	strb w0, [x2, #22]
	lsr x0, x0, #8
	ldrb w3, [x1, #21]
	add x0, x0, x3
	strb w0, [x2, #21]
	lsr x0, x0, #8
	ldrb w3, [x1, #20]
	add x0, x0, x3
	strb w0, [x2, #20]
	lsr x0, x0, #8
	ldrb w3, [x1, #19]
	add x0, x0, x3
	strb w0, [x2, #19]
	lsr x0, x0, #8
	ldrb w3, [x1, #18]
	add x0, x0, x3
	strb w0, [x2, #18]
	lsr x0, x0, #8
	ldrb w3, [x1, #17]
	add x0, x0, x3
	strb w0, [x2, #17]
	lsr x0, x0, #8
	ldrb w3, [x1, #16]
	add x0, x0, x3
	strb w0, [x2, #16]
	lsr x0, x0, #8
	ldrb w3, [x1, #15]
	add x0, x0, x3
	strb w0, [x2, #15]
	lsr x0, x0, #8
	ldrb w3, [x1, #14]
	add x0, x0, x3
	strb w0, [x2, #14]
	lsr x0, x0, #8
	ldrb w3, [x1, #13]
	add x0, x0, x3
	strb w0, [x2, #13]
	lsr x0, x0, #8
	ldrb w3, [x1, #12]
	add x0, x0, x3
	strb w0, [x2, #12]
	lsr x0, x0, #8
	ldrb w3, [x1, #11]
	add x0, x0, x3
	strb w0, [x2, #11]
	lsr x0, x0, #8
	ldrb w3, [x1, #10]
	add x0, x0, x3
	strb w0, [x2, #10]
	lsr x0, x0, #8
	ldrb w3, [x1, #9]
	add x0, x0, x3
	strb w0, [x2, #9]
	lsr x0, x0, #8
	ldrb w3, [x1, #8]
	add x0, x0, x3
	strb w0, [x2, #8]
	lsr x0, x0, #8
	ldrb w3, [x1, #7]
	add x0, x0, x3
	strb w0, [x2, #7]
	lsr x0, x0, #8
	ldrb w3, [x1, #6]
	add x0, x0, x3
	strb w0, [x2, #6]
	lsr x0, x0, #8
	ldrb w3, [x1, #5]
	add x0, x0, x3
	strb w0, [x2, #5]
	lsr x0, x0, #8
	ldrb w3, [x1, #4]
	add x0, x0, x3
	strb w0, [x2, #4]
	lsr x0, x0, #8
	ldrb w3, [x1, #3]
	add x0, x0, x3
	strb w0, [x2, #3]
	lsr x0, x0, #8
	ldrb w3, [x1, #2]
	add x0, x0, x3
	strb w0, [x2, #2]
	lsr x0, x0, #8
	ldrb w3, [x1, #1]
	add x0, x0, x3
	strb w0, [x2, #1]
	lsr x0, x0, #8
	ldrb w3, [x1, #0]
	add x0, x0, x3
	strb w0, [x2, #0]
	lsr x0, x0, #8
	ret
	.cfi_endproc
	.p2align 6
