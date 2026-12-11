// The functions of `src/internal/vg_hmac_sha512_224_init_scratch.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_hmac_sha512_224_init_scratch:
	.cfi_startproc
	str x19, [x4, #688]
	str x20, [x4, #696]
	str x21, [x4, #704]
	str x22, [x4, #712]
	str x24, [x4, #720]
	str x30, [x4, #728]
	str x23, [x4, #736]
	add x19, x0, #0
	.cfi_escape 0x10, 19, 3, 116, 176, 5
	add x20, x4, #0
	.cfi_escape 0x10, 20, 3, 132, 184, 5
	add x21, x1, #0
	.cfi_escape 0x10, 21, 3, 132, 192, 5
	add x22, x2, #0
	.cfi_escape 0x10, 22, 3, 132, 200, 5
	add x23, x4, #0
	.cfi_escape 0x10, 23, 3, 132, 224, 5
	add x24, x3, #0
	.cfi_escape 0x10, 24, 3, 132, 208, 5
	add x0, x19, #0
	.cfi_escape 0x10, 30, 3, 132, 216, 5
	bl {vg_sha512_224_init}
	add x0, x21, #0
	bl {vg_sha512_224_init}
	bl {vg_hmac_keys_64_128}
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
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
	.cfi_undefined x30
	bl {vg_sha512_compress}
	.cfi_escape 0x10, 19, 3, 132, 176, 5
	.cfi_escape 0x10, 20, 3, 132, 184, 5
	.cfi_escape 0x10, 21, 3, 132, 192, 5
	.cfi_escape 0x10, 22, 3, 132, 200, 5
	.cfi_escape 0x10, 23, 3, 132, 224, 5
	.cfi_escape 0x10, 24, 3, 132, 208, 5
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 132, 216, 5
	add x19, x21, #0
	add x1, x21, #64
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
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
	.cfi_undefined x30
	bl {vg_sha512_compress}
	.cfi_escape 0x10, 19, 3, 132, 176, 5
	.cfi_escape 0x10, 20, 3, 132, 184, 5
	.cfi_escape 0x10, 21, 3, 132, 192, 5
	.cfi_escape 0x10, 22, 3, 132, 200, 5
	.cfi_escape 0x10, 23, 3, 132, 224, 5
	.cfi_escape 0x10, 24, 3, 132, 208, 5
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 132, 216, 5
	ldr x19, [x23, #688]
	.cfi_restore x19
	ldr x20, [x23, #696]
	.cfi_restore x20
	.cfi_escape 0x10, 21, 3, 135, 192, 5
	.cfi_escape 0x10, 22, 3, 135, 200, 5
	.cfi_escape 0x10, 23, 3, 135, 224, 5
	.cfi_escape 0x10, 24, 3, 135, 208, 5
	.cfi_escape 0x10, 30, 3, 135, 216, 5
	ldr x21, [x23, #704]
	.cfi_restore x21
	ldr x22, [x23, #712]
	.cfi_restore x22
	ldr x24, [x23, #720]
	.cfi_restore x24
	ldr x30, [x23, #728]
	.cfi_restore x30
	ldr x23, [x23, #736]
	.cfi_restore x23
	ret
	.cfi_endproc
	.p2align 6
