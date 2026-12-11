// The functions of `src/internal/vg_hmac_md5_init_scratch.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_hmac_md5_init_scratch:
	.cfi_startproc
	.cfi_same_value x8
	str x19, [x4, #112]
	str x20, [x4, #120]
	str x21, [x4, #128]
	str x22, [x4, #136]
	str x24, [x4, #144]
	str x30, [x4, #152]
	str x23, [x4, #160]
	add x19, x0, #0
	.cfi_escape 0x10, 19, 3, 116, 240, 0
	add x20, x4, #0
	.cfi_escape 0x10, 20, 3, 132, 248, 0
	add x21, x1, #0
	.cfi_escape 0x10, 21, 3, 132, 128, 1
	add x22, x2, #0
	.cfi_escape 0x10, 22, 3, 132, 136, 1
	add x23, x4, #0
	.cfi_escape 0x10, 23, 3, 132, 160, 1
	add x24, x3, #0
	.cfi_escape 0x10, 24, 3, 132, 144, 1
	add x0, x19, #0
	.cfi_escape 0x10, 30, 3, 132, 152, 1
	bl {vg_md5_init}
	add x0, x21, #0
	bl {vg_md5_init}
	bl {vg_hmac_keys_16_64}
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
	.cfi_escape 0x10, 19, 3, 132, 240, 0
	bl {vg_md5_compress}
	add x19, x21, #0
	add x1, x21, #16
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
	bl {vg_md5_compress}
	ldr x19, [x23, #112]
	.cfi_restore x19
	ldr x20, [x23, #120]
	.cfi_restore x20
	.cfi_escape 0x10, 21, 3, 135, 128, 1
	.cfi_escape 0x10, 22, 3, 135, 136, 1
	.cfi_escape 0x10, 23, 3, 135, 160, 1
	.cfi_escape 0x10, 24, 3, 135, 144, 1
	.cfi_escape 0x10, 30, 3, 135, 152, 1
	ldr x21, [x23, #128]
	.cfi_restore x21
	ldr x22, [x23, #136]
	.cfi_restore x22
	ldr x24, [x23, #144]
	.cfi_restore x24
	ldr x30, [x23, #152]
	.cfi_restore x30
	ldr x23, [x23, #160]
	.cfi_restore x23
	ret
	.cfi_endproc
	.p2align 6
