// The functions of `src/internal/vg_dsa_generator_1024.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_dsa_generator_1024:
	.cfi_startproc
	sub sp, sp, #272
	.cfi_def_cfa_offset 272
	str x19, [x0, #27840]
	str x20, [x0, #27848]
	str x21, [x0, #27856]
	str x22, [x0, #27864]
	str x23, [x0, #27872]
	str x24, [x0, #27880]
	str x25, [x0, #27888]
	str x26, [x0, #27896]
	str x27, [x0, #27904]
	str x28, [x0, #27912]
	str x30, [x0, #27920]
	umov x9, v8.d[0]
	str x9, [x0, #27928]
	umov x9, v9.d[0]
	str x9, [x0, #27936]
	umov x9, v10.d[0]
	str x9, [x0, #27944]
	umov x9, v11.d[0]
	str x9, [x0, #27952]
	umov x9, v12.d[0]
	str x9, [x0, #27960]
	umov x9, v13.d[0]
	str x9, [x0, #27968]
	umov x9, v14.d[0]
	str x9, [x0, #27976]
	umov x9, v15.d[0]
	str x9, [x0, #27984]
	str x0, [sp, #40]
	str x2, [sp, #88]
	str x3, [sp, #104]
	movz x4, #16384, lsl #0
	add x4, x0, x4
	str x4, [sp, #96]
	movz x4, #128, lsl #0
	str x4, [sp, #112]
	movz x4, #0, lsl #0
	str x4, [sp, #8]
	str x4, [sp, #24]
	str x4, [sp, #32]
	str x4, [sp, #48]
	str x4, [sp, #56]
	str x4, [sp, #64]
	str x4, [sp, #72]
	str x4, [sp, #80]
	str x4, [sp, #120]
	str x4, [sp, #128]
	str x4, [sp, #136]
	str x4, [sp, #144]
	str x4, [sp, #208]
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
	bl {vg_dsa_generator_search}
	ldr x3, [sp, #152]
	sub x3, x3, #1
	cbz x3, 20f
	b 21f
20:
	ldr x12, [sp, #40]
	.cfi_escape 0x10, 19, 4, 124, 192, 217, 1
	.cfi_escape 0x10, 20, 4, 124, 200, 217, 1
	.cfi_escape 0x10, 21, 4, 124, 208, 217, 1
	.cfi_escape 0x10, 22, 4, 124, 216, 217, 1
	.cfi_escape 0x10, 23, 4, 124, 224, 217, 1
	.cfi_escape 0x10, 24, 4, 124, 232, 217, 1
	.cfi_escape 0x10, 25, 4, 124, 240, 217, 1
	.cfi_escape 0x10, 26, 4, 124, 248, 217, 1
	.cfi_escape 0x10, 27, 4, 124, 128, 218, 1
	.cfi_escape 0x10, 28, 4, 124, 136, 218, 1
	.cfi_escape 0x10, 30, 4, 124, 144, 218, 1
	add x2, x12, #0
	movz x3, #25472, lsl #0
	add x12, x12, x3
	.cfi_escape 0x10, 19, 4, 114, 192, 217, 1
	.cfi_escape 0x10, 20, 4, 114, 200, 217, 1
	.cfi_escape 0x10, 21, 4, 114, 208, 217, 1
	.cfi_escape 0x10, 22, 4, 114, 216, 217, 1
	.cfi_escape 0x10, 23, 4, 114, 224, 217, 1
	.cfi_escape 0x10, 24, 4, 114, 232, 217, 1
	.cfi_escape 0x10, 25, 4, 114, 240, 217, 1
	.cfi_escape 0x10, 26, 4, 114, 248, 217, 1
	.cfi_escape 0x10, 27, 4, 114, 128, 218, 1
	.cfi_escape 0x10, 28, 4, 114, 136, 218, 1
	.cfi_escape 0x10, 30, 4, 114, 144, 218, 1
	movz x3, #27008, lsl #0
	add x2, x2, x3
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
	movz x9, #128, lsl #0
	cbnz x9, 22f
	b 23f
22:
24:
	ldrb w0, [x12, #0]
	strb w0, [x2, #0]
	add x12, x12, #1
	add x2, x2, #1
	sub x9, x9, #1
	cbnz x9, 24b
23:
	ldr x12, [sp, #40]
	.cfi_escape 0x10, 19, 4, 124, 192, 217, 1
	.cfi_escape 0x10, 20, 4, 124, 200, 217, 1
	.cfi_escape 0x10, 21, 4, 124, 208, 217, 1
	.cfi_escape 0x10, 22, 4, 124, 216, 217, 1
	.cfi_escape 0x10, 23, 4, 124, 224, 217, 1
	.cfi_escape 0x10, 24, 4, 124, 232, 217, 1
	.cfi_escape 0x10, 25, 4, 124, 240, 217, 1
	.cfi_escape 0x10, 26, 4, 124, 248, 217, 1
	.cfi_escape 0x10, 27, 4, 124, 128, 218, 1
	.cfi_escape 0x10, 28, 4, 124, 136, 218, 1
	.cfi_escape 0x10, 30, 4, 124, 144, 218, 1
	add x2, x12, #0
	movz x3, #25408, lsl #0
	add x12, x12, x3
	.cfi_escape 0x10, 19, 4, 114, 192, 217, 1
	.cfi_escape 0x10, 20, 4, 114, 200, 217, 1
	.cfi_escape 0x10, 21, 4, 114, 208, 217, 1
	.cfi_escape 0x10, 22, 4, 114, 216, 217, 1
	.cfi_escape 0x10, 23, 4, 114, 224, 217, 1
	.cfi_escape 0x10, 24, 4, 114, 232, 217, 1
	.cfi_escape 0x10, 25, 4, 114, 240, 217, 1
	.cfi_escape 0x10, 26, 4, 114, 248, 217, 1
	.cfi_escape 0x10, 27, 4, 114, 128, 218, 1
	.cfi_escape 0x10, 28, 4, 114, 136, 218, 1
	.cfi_escape 0x10, 30, 4, 114, 144, 218, 1
	movz x3, #27136, lsl #0
	add x2, x2, x3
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
	movz x9, #20, lsl #0
	cbnz x9, 25f
	b 26f
25:
27:
	ldrb w0, [x12, #0]
	strb w0, [x2, #0]
	add x12, x12, #1
	add x2, x2, #1
	sub x9, x9, #1
	cbnz x9, 27b
26:
	ldr x12, [sp, #40]
	.cfi_escape 0x10, 19, 4, 124, 192, 217, 1
	.cfi_escape 0x10, 20, 4, 124, 200, 217, 1
	.cfi_escape 0x10, 21, 4, 124, 208, 217, 1
	.cfi_escape 0x10, 22, 4, 124, 216, 217, 1
	.cfi_escape 0x10, 23, 4, 124, 224, 217, 1
	.cfi_escape 0x10, 24, 4, 124, 232, 217, 1
	.cfi_escape 0x10, 25, 4, 124, 240, 217, 1
	.cfi_escape 0x10, 26, 4, 124, 248, 217, 1
	.cfi_escape 0x10, 27, 4, 124, 128, 218, 1
	.cfi_escape 0x10, 28, 4, 124, 136, 218, 1
	.cfi_escape 0x10, 30, 4, 124, 144, 218, 1
	add x2, x12, #0
	movz x3, #26240, lsl #0
	add x12, x12, x3
	.cfi_escape 0x10, 19, 4, 114, 192, 217, 1
	.cfi_escape 0x10, 20, 4, 114, 200, 217, 1
	.cfi_escape 0x10, 21, 4, 114, 208, 217, 1
	.cfi_escape 0x10, 22, 4, 114, 216, 217, 1
	.cfi_escape 0x10, 23, 4, 114, 224, 217, 1
	.cfi_escape 0x10, 24, 4, 114, 232, 217, 1
	.cfi_escape 0x10, 25, 4, 114, 240, 217, 1
	.cfi_escape 0x10, 26, 4, 114, 248, 217, 1
	.cfi_escape 0x10, 27, 4, 114, 128, 218, 1
	.cfi_escape 0x10, 28, 4, 114, 136, 218, 1
	.cfi_escape 0x10, 30, 4, 114, 144, 218, 1
	movz x3, #27156, lsl #0
	add x2, x2, x3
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
	movz x9, #128, lsl #0
	cbnz x9, 28f
	b 29f
28:
210:
	ldrb w0, [x12, #0]
	strb w0, [x2, #0]
	add x12, x12, #1
	add x2, x2, #1
	sub x9, x9, #1
	cbnz x9, 210b
29:
	ldr x0, [sp, #40]
	.cfi_escape 0x10, 19, 4, 112, 192, 217, 1
	.cfi_escape 0x10, 20, 4, 112, 200, 217, 1
	.cfi_escape 0x10, 21, 4, 112, 208, 217, 1
	.cfi_escape 0x10, 22, 4, 112, 216, 217, 1
	.cfi_escape 0x10, 23, 4, 112, 224, 217, 1
	.cfi_escape 0x10, 24, 4, 112, 232, 217, 1
	.cfi_escape 0x10, 25, 4, 112, 240, 217, 1
	.cfi_escape 0x10, 26, 4, 112, 248, 217, 1
	.cfi_escape 0x10, 27, 4, 112, 128, 218, 1
	.cfi_escape 0x10, 28, 4, 112, 136, 218, 1
	.cfi_escape 0x10, 30, 4, 112, 144, 218, 1
	add x4, x0, #0
	movz x3, #27008, lsl #0
	add x0, x0, x3
	.cfi_escape 0x10, 19, 4, 116, 192, 217, 1
	.cfi_escape 0x10, 20, 4, 116, 200, 217, 1
	.cfi_escape 0x10, 21, 4, 116, 208, 217, 1
	.cfi_escape 0x10, 22, 4, 116, 216, 217, 1
	.cfi_escape 0x10, 23, 4, 116, 224, 217, 1
	.cfi_escape 0x10, 24, 4, 116, 232, 217, 1
	.cfi_escape 0x10, 25, 4, 116, 240, 217, 1
	.cfi_escape 0x10, 26, 4, 116, 248, 217, 1
	.cfi_escape 0x10, 27, 4, 116, 128, 218, 1
	.cfi_escape 0x10, 28, 4, 116, 136, 218, 1
	.cfi_escape 0x10, 30, 4, 116, 144, 218, 1
	movz x3, #40960, lsl #0
	add x4, x4, x3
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
	movz x2, #128, lsl #0
	movz x3, #20, lsl #0
	bl {vg_dsa_check_parameters}
	cbz x0, 211f
	movz x3, #1, lsl #0
	str x3, [sp, #152]
	b 212f
211:
	movz x3, #2, lsl #0
	str x3, [sp, #152]
212:
21:
	ldr x3, [sp, #152]
	ldr x4, [sp, #160]
	lsl x4, x4, #2
	add x0, x3, x4
	ldr x9, [sp, #40]
	.cfi_escape 0x10, 19, 4, 121, 192, 217, 1
	.cfi_escape 0x10, 20, 4, 121, 200, 217, 1
	.cfi_escape 0x10, 21, 4, 121, 208, 217, 1
	.cfi_escape 0x10, 22, 4, 121, 216, 217, 1
	.cfi_escape 0x10, 23, 4, 121, 224, 217, 1
	.cfi_escape 0x10, 24, 4, 121, 232, 217, 1
	.cfi_escape 0x10, 25, 4, 121, 240, 217, 1
	.cfi_escape 0x10, 26, 4, 121, 248, 217, 1
	.cfi_escape 0x10, 27, 4, 121, 128, 218, 1
	.cfi_escape 0x10, 28, 4, 121, 136, 218, 1
	.cfi_escape 0x10, 30, 4, 121, 144, 218, 1
	ldr x10, [x9, #27928]
	mov v8.d[0], x10
	ldr x10, [x9, #27936]
	mov v9.d[0], x10
	ldr x10, [x9, #27944]
	mov v10.d[0], x10
	ldr x10, [x9, #27952]
	mov v11.d[0], x10
	ldr x10, [x9, #27960]
	mov v12.d[0], x10
	ldr x10, [x9, #27968]
	mov v13.d[0], x10
	ldr x10, [x9, #27976]
	mov v14.d[0], x10
	ldr x10, [x9, #27984]
	mov v15.d[0], x10
	ldr x19, [x9, #27840]
	.cfi_restore x19
	ldr x20, [x9, #27848]
	.cfi_restore x20
	ldr x21, [x9, #27856]
	.cfi_restore x21
	ldr x22, [x9, #27864]
	.cfi_restore x22
	ldr x23, [x9, #27872]
	.cfi_restore x23
	ldr x24, [x9, #27880]
	.cfi_restore x24
	ldr x25, [x9, #27888]
	.cfi_restore x25
	ldr x26, [x9, #27896]
	.cfi_restore x26
	ldr x27, [x9, #27904]
	.cfi_restore x27
	ldr x28, [x9, #27912]
	.cfi_restore x28
	ldr x30, [x9, #27920]
	.cfi_restore x30
	add sp, sp, #272
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
