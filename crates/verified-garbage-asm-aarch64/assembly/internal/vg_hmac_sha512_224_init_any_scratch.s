// The functions of `src/internal/vg_hmac_sha512_224_init_any_scratch.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_hmac_sha512_224_init_any_scratch:
	.cfi_startproc
	str x19, [x4, #1872]
	str x20, [x4, #1880]
	str x21, [x4, #1888]
	str x22, [x4, #1896]
	str x24, [x4, #1904]
	str x30, [x4, #1912]
	str x23, [x4, #1920]
	add x23, x4, #0
	.cfi_escape 0x10, 23, 3, 135, 128, 15
	add x19, x2, #0
	.cfi_escape 0x10, 19, 3, 135, 208, 14
	add x20, x3, #0
	.cfi_escape 0x10, 20, 3, 135, 216, 14
	add x21, x0, #0
	.cfi_escape 0x10, 21, 3, 135, 224, 14
	add x22, x1, #0
	.cfi_escape 0x10, 22, 3, 135, 232, 14
	lsr x9, x20, #7
	cbz x9, 20f
	sub x9, x20, #128
	cbz x9, 22f
	add x0, x23, #2528
	.cfi_escape 0x10, 30, 3, 135, 248, 14
	bl {vg_sha512_224_init}
	add x0, x23, #2528
	movz x1, #0, lsl #0
	add x2, x19, #0
	add x3, x20, #0
	add x4, x23, #0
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
	bl {vg_sha512_update_scratch}
	.cfi_escape 0x10, 19, 3, 135, 208, 14
	.cfi_escape 0x10, 20, 3, 135, 216, 14
	.cfi_escape 0x10, 21, 3, 135, 224, 14
	.cfi_escape 0x10, 22, 3, 135, 232, 14
	.cfi_escape 0x10, 23, 3, 135, 128, 15
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 248, 14
	add x0, x23, #2528
	add x1, x20, #0
	add x2, x23, #2776
	add x3, x23, #0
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
	bl {vg_sha512_finalize_scratch}
	.cfi_escape 0x10, 19, 3, 135, 208, 14
	.cfi_escape 0x10, 20, 3, 135, 216, 14
	.cfi_escape 0x10, 21, 3, 135, 224, 14
	.cfi_escape 0x10, 22, 3, 135, 232, 14
	.cfi_escape 0x10, 23, 3, 135, 128, 15
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 248, 14
	add x2, x23, #2776
	movz x3, #28, lsl #0
	b 23f
	.cfi_restore x30
22:
	add x2, x19, #0
	add x3, x20, #0
	.cfi_escape 0x10, 30, 3, 135, 248, 14
23:
	b 21f
	.cfi_restore x30
20:
	add x2, x19, #0
	add x3, x20, #0
	.cfi_escape 0x10, 30, 3, 135, 248, 14
21:
	add x0, x21, #0
	add x1, x22, #0
	add x4, x23, #0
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
	bl {vg_hmac_sha512_224_init_scratch}
	.cfi_escape 0x10, 19, 3, 135, 208, 14
	.cfi_escape 0x10, 20, 3, 135, 216, 14
	.cfi_escape 0x10, 21, 3, 135, 224, 14
	.cfi_escape 0x10, 22, 3, 135, 232, 14
	.cfi_escape 0x10, 23, 3, 135, 128, 15
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 248, 14
	ldr x19, [x23, #1872]
	.cfi_restore x19
	ldr x20, [x23, #1880]
	.cfi_restore x20
	ldr x21, [x23, #1888]
	.cfi_restore x21
	ldr x22, [x23, #1896]
	.cfi_restore x22
	ldr x24, [x23, #1904]
	ldr x30, [x23, #1912]
	.cfi_restore x30
	ldr x23, [x23, #1920]
	.cfi_restore x23
	ret
	.cfi_endproc
	.p2align 6
