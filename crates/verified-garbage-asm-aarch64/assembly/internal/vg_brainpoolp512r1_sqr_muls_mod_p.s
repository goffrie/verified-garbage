// The functions of `src/internal/vg_brainpoolp512r1_sqr_muls_mod_p.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_brainpoolp512r1_sqr_muls_mod_p:
	.cfi_startproc
	.cfi_same_value x0
	mov v29.d[1], x30
	.cfi_undefined x19
	.cfi_undefined x30
20:
	movz x1, #31, lsl #0
	and x1, x1, x19
	lsr x2, x19, #5
	movz x3, #7, lsl #0
	and x2, x2, x3
	movz x3, #64, lsl #0
	mul x2, x2, x3
	movz x3, #960, lsl #0
	add x2, x2, x3
	.cfi_undefined x21
	.cfi_undefined x22
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	bl {vg_brainpoolp512r1_sqr_mul_mod_p}
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	lsr x19, x19, #8
	cbnz x19, 20b
	umov x30, v29.d[1]
	.cfi_restore x30
	ret
	.cfi_endproc
	.p2align 6
