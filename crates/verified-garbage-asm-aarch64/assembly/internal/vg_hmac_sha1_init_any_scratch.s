// The functions of `src/internal/vg_hmac_sha1_init_any_scratch.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_hmac_sha1_init_any_scratch:
	.cfi_startproc
	str x19, [x4, #448]
	str x20, [x4, #456]
	str x21, [x4, #464]
	str x22, [x4, #472]
	str x24, [x4, #480]
	str x30, [x4, #488]
	str x23, [x4, #496]
	add x23, x4, #0
	.cfi_escape 0x10, 23, 3, 135, 240, 3
	add x19, x2, #0
	.cfi_escape 0x10, 19, 3, 135, 192, 3
	add x20, x3, #0
	.cfi_escape 0x10, 20, 3, 135, 200, 3
	add x21, x0, #0
	.cfi_escape 0x10, 21, 3, 135, 208, 3
	add x22, x1, #0
	.cfi_escape 0x10, 22, 3, 135, 216, 3
	lsr x9, x20, #6
	cbz x9, 20f
	sub x9, x20, #64
	cbz x9, 22f
	add x0, x23, #780
	.cfi_escape 0x10, 30, 3, 135, 232, 3
	bl {vg_sha1_init}
	add x0, x23, #780
	movz x1, #0, lsl #0
	add x2, x19, #0
	add x3, x20, #0
	add x4, x23, #0
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	bl {vg_sha1_update_scratch}
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	add x0, x23, #780
	add x1, x20, #0
	add x2, x23, #904
	add x3, x23, #0
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	bl {vg_sha1_finalize_scratch}
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	add x2, x23, #904
	movz x3, #20, lsl #0
	b 23f
	.cfi_restore x30
22:
	add x2, x19, #0
	add x3, x20, #0
	.cfi_escape 0x10, 30, 3, 135, 232, 3
23:
	b 21f
	.cfi_restore x30
20:
	add x2, x19, #0
	add x3, x20, #0
	.cfi_escape 0x10, 30, 3, 135, 232, 3
21:
	add x0, x21, #0
	add x1, x22, #0
	add x4, x23, #0
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	bl {vg_hmac_sha1_init_scratch}
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	ldr x19, [x23, #448]
	.cfi_restore x19
	ldr x20, [x23, #456]
	.cfi_restore x20
	ldr x21, [x23, #464]
	.cfi_restore x21
	ldr x22, [x23, #472]
	.cfi_restore x22
	ldr x24, [x23, #480]
	ldr x30, [x23, #488]
	.cfi_restore x30
	ldr x23, [x23, #496]
	.cfi_restore x23
	ret
	.cfi_endproc
	.p2align 6
