// The functions of `src/internal/vg_brainpoolp384r1_sqr_mul_mod_p.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_brainpoolp384r1_sqr_mul_mod_p:
	.cfi_startproc
	.cfi_same_value x0
	mov v16.d[0], x19
	mov v16.d[1], x30
	mov v17.d[0], x21
	mov v17.d[1], x22
	mov v18.d[0], x23
	mov v18.d[1], x24
	mov v19.d[0], x25
	lsl x19, x2, #16
	.cfi_undefined x19
	add x19, x19, x1
	.cfi_undefined x21
	.cfi_undefined x22
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x30
20:
	sub x1, x1, #2
	lsr x1, x1, #63
	lsr x2, x19, #16
	sub x2, x2, #1456
	mul x1, x1, x2
	add x23, x0, #1456
	add x23, x23, x1
	add x21, x0, #1456
	add x22, x0, #1456
	bl {vg_brainpoolp384r1_prod}
	sub x19, x19, #1
	movz x1, #65535, lsl #0
	and x1, x1, x19
	cbnz x1, 20b
	umov x19, v16.d[0]
	.cfi_restore x19
	umov x30, v16.d[1]
	.cfi_restore x30
	umov x21, v17.d[0]
	.cfi_restore x21
	umov x22, v17.d[1]
	.cfi_restore x22
	umov x23, v18.d[0]
	.cfi_restore x23
	umov x24, v18.d[1]
	.cfi_restore x24
	umov x25, v19.d[0]
	.cfi_restore x25
	ret
	.cfi_endproc
	.p2align 6
