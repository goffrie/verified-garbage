// The functions of `src/internal/vg_mlkem1024_encaps_h_body.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_mlkem1024_encaps_h_body:
	.cfi_startproc
	add x1, x2, #0
	add x2, x3, #0
	add x3, x4, #0
	add x4, x5, #0
	sub sp, sp, #32
	.cfi_def_cfa_offset 32
	str x30, [sp, #16]
	umov x16, v8.d[0]
	str x16, [sp, #24]
	adrp x16, {vg_keccak_f1600}
	add x16, x16, {vg_keccak_f1600}
	mov v8.d[0], x16
	adrp x16, {vg_keccak_f1600_x2}
	add x16, x16, {vg_keccak_f1600_x2}
	str x16, [sp, #0]
	adrp x16, {vg_keccak_f1600_x3}
	add x16, x16, {vg_keccak_f1600_x3}
	str x16, [sp, #8]
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x21
	.cfi_undefined x22
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mlkem1024_encaps_core}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	ldr x16, [sp, #24]
	mov v8.d[0], x16
	ldr x30, [sp, #16]
	.cfi_restore x30
	add sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
