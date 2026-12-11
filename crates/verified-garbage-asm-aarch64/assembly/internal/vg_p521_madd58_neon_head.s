// The functions of `src/internal/vg_p521_madd58_neon_head.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_p521_madd58_neon_head:
	.cfi_startproc
	.cfi_same_value x0
	mov v31.d[0], x30
	add x27, x0, #432
	.cfi_undefined x27
	ldp x1, x2, [x27, #0]
	ldp x3, x4, [x27, #16]
	ldp x5, x6, [x27, #32]
	ldp x7, x8, [x27, #48]
	ldr x9, [x27, #64]
	add x27, x0, #504
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x21
	.cfi_undefined x22
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x30
	bl {vg_p521_sqr58}
	umov x30, v31.d[0]
	.cfi_restore x30
	ret
	.cfi_endproc
	.p2align 6
