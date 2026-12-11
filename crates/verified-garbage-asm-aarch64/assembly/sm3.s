// The functions of `src/sm3.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_sm3_init:
	.cfi_startproc
	.cfi_same_value x0
	.cfi_same_value x1
	.cfi_same_value x2
	.cfi_same_value x3
	.cfi_same_value x4
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x10
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	movz w9, #5743, lsl #0
	movk w9, #29568, lsl #16
	str w9, [x0, #0]
	movz w9, #45753, lsl #0
	movk w9, #18708, lsl #16
	str w9, [x0, #4]
	movz w9, #17111, lsl #0
	movk w9, #5924, lsl #16
	str w9, [x0, #8]
	movz w9, #1536, lsl #0
	movk w9, #55946, lsl #16
	str w9, [x0, #12]
	movz w9, #12476, lsl #0
	movk w9, #43375, lsl #16
	str w9, [x0, #16]
	movz w9, #14506, lsl #0
	movk w9, #5681, lsl #16
	str w9, [x0, #20]
	movz w9, #61005, lsl #0
	movk w9, #58253, lsl #16
	str w9, [x0, #24]
	movz w9, #3662, lsl #0
	movk w9, #45307, lsl #16
	str w9, [x0, #28]
	ret
	.cfi_endproc
	.p2align 6

vg_sm3_update_sm3:
	.cfi_startproc
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x14
	.cfi_same_value x15
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	add x4, sp, #0
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 128
	str x19, [x4, #64]
	str x20, [x4, #72]
	str x21, [x4, #80]
	str x22, [x4, #88]
	str x23, [x4, #96]
	str x24, [x4, #104]
	add x19, x0, #0
	.cfi_offset x19, -48
	add x20, x4, #0
	.cfi_offset x20, -40
	add x21, x2, #0
	.cfi_offset x21, -32
	add x22, x3, #0
	.cfi_offset x22, -24
	movz x9, #63, lsl #0
	and x23, x1, x9
	.cfi_offset x23, -16
	cbz x22, 20f
	.cfi_offset x30, -128
21:
	movz x10, #0, lsl #0
	cbz x23, 22f
	movz x11, #64, lsl #0
	sub x11, x11, x23
	lsr x9, x22, #6
	cbz x9, 24f
	b 25f
24:
	add x9, x22, x23
	lsr x9, x9, #6
	cbz x9, 26f
	b 27f
26:
	add x11, x22, #0
27:
25:
	sub x22, x22, x11
	lsr x13, x11, #3
	cbz x13, 28f
29:
	ldr x9, [x21, #0]
	add x12, x19, x23
	str x9, [x12, #32]
	add x21, x21, #8
	add x23, x23, #8
	sub x11, x11, #8
	lsr x13, x11, #3
	cbnz x13, 29b
28:
	cbz x11, 210f
211:
	ldrb w9, [x21, #0]
	add x12, x19, x23
	strb w9, [x12, #32]
	add x21, x21, #1
	add x23, x23, #1
	sub x11, x11, #1
	cbnz x11, 211b
210:
	sub x9, x23, #64
	cbz x9, 212f
	b 213f
212:
	add x1, x19, #32
	movz x23, #0, lsl #0
	movz x10, #1, lsl #0
213:
	b 23f
22:
	lsr x9, x22, #6
	cbz x9, 214f
	add x1, x21, #0
	lsr x10, x22, #6
	lsl x9, x10, #6
	add x21, x21, x9
	sub x22, x22, x9
	b 215f
214:
	movz x11, #64, lsl #0
	sub x11, x11, x23
	lsr x9, x22, #6
	cbz x9, 216f
	b 217f
216:
	add x9, x22, x23
	lsr x9, x9, #6
	cbz x9, 218f
	b 219f
218:
	add x11, x22, #0
219:
217:
	sub x22, x22, x11
	lsr x13, x11, #3
	cbz x13, 220f
221:
	ldr x9, [x21, #0]
	add x12, x19, x23
	str x9, [x12, #32]
	add x21, x21, #8
	add x23, x23, #8
	sub x11, x11, #8
	lsr x13, x11, #3
	cbnz x13, 221b
220:
	cbz x11, 222f
223:
	ldrb w9, [x21, #0]
	add x12, x19, x23
	strb w9, [x12, #32]
	add x21, x21, #1
	add x23, x23, #1
	sub x11, x11, #1
	cbnz x11, 223b
222:
	sub x9, x23, #64
	cbz x9, 224f
	b 225f
224:
	add x1, x19, #32
	movz x23, #0, lsl #0
	movz x10, #1, lsl #0
225:
215:
23:
	cbz x10, 226f
	add x0, x19, #0
	add x2, x10, #0
	add x3, x20, #0
	bl {vg_sm3_compress_sm3}
226:
	cbnz x22, 21b
20:
	ldr x19, [x20, #64]
	.cfi_restore x19
	ldr x21, [x20, #80]
	.cfi_restore x21
	ldr x22, [x20, #88]
	.cfi_restore x22
	ldr x23, [x20, #96]
	.cfi_restore x23
	ldr x24, [x20, #104]
	ldr x20, [x20, #72]
	.cfi_restore x20
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 112
	.cfi_restore x30
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x13, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	movi v0.2d, #0
	movi v1.2d, #0
	movi v2.2d, #0
	movi v3.2d, #0
	movi v4.2d, #0
	movi v5.2d, #0
	movi v6.2d, #0
	movi v7.2d, #0
	movi v16.2d, #0
	movi v17.2d, #0
	movi v18.2d, #0
	movi v19.2d, #0
	movi v20.2d, #0
	movi v21.2d, #0
	movi v22.2d, #0
	tst x1, x1
	movz x0, #0, lsl #0
	sub sp, sp, #128
	.cfi_def_cfa_offset 128
	movi v31.2d, #0
	add x9, sp, #0
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	str q31, [x9, #64]
	str q31, [x9, #80]
	str q31, [x9, #96]
	str q31, [x9, #112]
	add sp, sp, #128
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_sm3_finalize_sm3:
	.cfi_startproc
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x10
	.cfi_same_value x14
	.cfi_same_value x15
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	add x3, sp, #0
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 128
	str x19, [x3, #64]
	str x20, [x3, #72]
	str x21, [x3, #80]
	str x22, [x3, #88]
	str x23, [x3, #96]
	str x24, [x3, #104]
	add x19, x0, #0
	.cfi_offset x19, -48
	add x20, x3, #0
	.cfi_offset x20, -40
	add x21, x2, #0
	.cfi_offset x21, -32
	add x22, x1, #0
	.cfi_offset x22, -24
	movz x9, #63, lsl #0
	and x23, x22, x9
	.cfi_offset x23, -16
	movz x9, #128, lsl #0
	add x12, x19, x23
	strb w9, [x12, #32]
	add x23, x23, #1
	add x24, x23, #7
	.cfi_offset x24, -8
	lsr x24, x24, #6
	.cfi_offset x30, -128
20:
	movz x11, #64, lsl #0
	cbz x24, 21f
	b 22f
21:
	movz x11, #56, lsl #0
22:
	movz x9, #0, lsl #0
	sub x11, x11, x23
	lsr x13, x11, #3
	cbz x13, 23f
24:
	add x12, x19, x23
	str x9, [x12, #32]
	add x23, x23, #8
	sub x11, x11, #8
	lsr x13, x11, #3
	cbnz x13, 24b
23:
	cbz x11, 25f
26:
	add x12, x19, x23
	strb w9, [x12, #32]
	add x23, x23, #1
	sub x11, x11, #1
	cbnz x11, 26b
25:
	cbz x24, 27f
	b 28f
27:
	add x9, x22, x22
	add x9, x9, x9
	add x9, x9, x9
	rev x9, x9
	str x9, [x19, #88]
28:
	add x1, x19, #32
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
	bl {vg_sm3_compress_sm3}
	movz x23, #0, lsl #0
	sub x24, x24, #1
	cbz x24, 20b
	ldr w9, [x19, #0]
	rev w9, w9
	str w9, [x21, #0]
	ldr w9, [x19, #4]
	rev w9, w9
	str w9, [x21, #4]
	ldr w9, [x19, #8]
	rev w9, w9
	str w9, [x21, #8]
	ldr w9, [x19, #12]
	rev w9, w9
	str w9, [x21, #12]
	ldr w9, [x19, #16]
	rev w9, w9
	str w9, [x21, #16]
	ldr w9, [x19, #20]
	rev w9, w9
	str w9, [x21, #20]
	ldr w9, [x19, #24]
	rev w9, w9
	str w9, [x21, #24]
	ldr w9, [x19, #28]
	rev w9, w9
	str w9, [x21, #28]
	ldr x19, [x20, #64]
	.cfi_restore x19
	ldr x21, [x20, #80]
	.cfi_restore x21
	ldr x22, [x20, #88]
	.cfi_restore x22
	ldr x23, [x20, #96]
	.cfi_restore x23
	ldr x24, [x20, #104]
	.cfi_restore x24
	ldr x20, [x20, #72]
	.cfi_restore x20
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 112
	.cfi_restore x30
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x9, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x13, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	movi v0.2d, #0
	movi v1.2d, #0
	movi v2.2d, #0
	movi v3.2d, #0
	movi v4.2d, #0
	movi v5.2d, #0
	movi v6.2d, #0
	movi v7.2d, #0
	movi v16.2d, #0
	movi v17.2d, #0
	movi v18.2d, #0
	movi v19.2d, #0
	movi v20.2d, #0
	movi v21.2d, #0
	movi v22.2d, #0
	tst x1, x1
	movz x0, #0, lsl #0
	sub sp, sp, #128
	.cfi_def_cfa_offset 128
	movi v31.2d, #0
	add x9, sp, #0
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	str q31, [x9, #64]
	str q31, [x9, #80]
	str q31, [x9, #96]
	str q31, [x9, #112]
	add sp, sp, #128
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_sm3_update:
	.cfi_startproc
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	add x4, sp, #0
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 128
	str x19, [x4, #64]
	str x20, [x4, #72]
	str x21, [x4, #80]
	str x22, [x4, #88]
	str x23, [x4, #96]
	str x24, [x4, #104]
	add x19, x0, #0
	.cfi_offset x19, -48
	add x20, x4, #0
	.cfi_offset x20, -40
	add x21, x2, #0
	.cfi_offset x21, -32
	add x22, x3, #0
	.cfi_offset x22, -24
	movz x9, #63, lsl #0
	and x23, x1, x9
	.cfi_offset x23, -16
	cbz x22, 20f
	.cfi_offset x30, -128
21:
	movz x10, #0, lsl #0
	cbz x23, 22f
	movz x11, #64, lsl #0
	sub x11, x11, x23
	lsr x9, x22, #6
	cbz x9, 24f
	b 25f
24:
	add x9, x22, x23
	lsr x9, x9, #6
	cbz x9, 26f
	b 27f
26:
	add x11, x22, #0
27:
25:
	sub x22, x22, x11
	lsr x13, x11, #3
	cbz x13, 28f
29:
	ldr x9, [x21, #0]
	add x12, x19, x23
	str x9, [x12, #32]
	add x21, x21, #8
	add x23, x23, #8
	sub x11, x11, #8
	lsr x13, x11, #3
	cbnz x13, 29b
28:
	cbz x11, 210f
211:
	ldrb w9, [x21, #0]
	add x12, x19, x23
	strb w9, [x12, #32]
	add x21, x21, #1
	add x23, x23, #1
	sub x11, x11, #1
	cbnz x11, 211b
210:
	sub x9, x23, #64
	cbz x9, 212f
	b 213f
212:
	add x1, x19, #32
	movz x23, #0, lsl #0
	movz x10, #1, lsl #0
213:
	b 23f
22:
	lsr x9, x22, #6
	cbz x9, 214f
	add x1, x21, #0
	lsr x10, x22, #6
	lsl x9, x10, #6
	add x21, x21, x9
	sub x22, x22, x9
	b 215f
214:
	movz x11, #64, lsl #0
	sub x11, x11, x23
	lsr x9, x22, #6
	cbz x9, 216f
	b 217f
216:
	add x9, x22, x23
	lsr x9, x9, #6
	cbz x9, 218f
	b 219f
218:
	add x11, x22, #0
219:
217:
	sub x22, x22, x11
	lsr x13, x11, #3
	cbz x13, 220f
221:
	ldr x9, [x21, #0]
	add x12, x19, x23
	str x9, [x12, #32]
	add x21, x21, #8
	add x23, x23, #8
	sub x11, x11, #8
	lsr x13, x11, #3
	cbnz x13, 221b
220:
	cbz x11, 222f
223:
	ldrb w9, [x21, #0]
	add x12, x19, x23
	strb w9, [x12, #32]
	add x21, x21, #1
	add x23, x23, #1
	sub x11, x11, #1
	cbnz x11, 223b
222:
	sub x9, x23, #64
	cbz x9, 224f
	b 225f
224:
	add x1, x19, #32
	movz x23, #0, lsl #0
	movz x10, #1, lsl #0
225:
215:
23:
	cbz x10, 226f
	add x0, x19, #0
	add x2, x10, #0
	add x3, x20, #0
	bl {vg_sm3_compress}
226:
	cbnz x22, 21b
20:
	ldr x19, [x20, #64]
	.cfi_restore x19
	ldr x21, [x20, #80]
	.cfi_restore x21
	ldr x22, [x20, #88]
	.cfi_restore x22
	ldr x23, [x20, #96]
	.cfi_restore x23
	ldr x24, [x20, #104]
	ldr x20, [x20, #72]
	.cfi_restore x20
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 112
	.cfi_restore x30
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x5, #0, lsl #0
	movz x6, #0, lsl #0
	movz x7, #0, lsl #0
	movz x8, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x13, #0, lsl #0
	movz x14, #0, lsl #0
	movz x15, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	tst x1, x1
	movz x0, #0, lsl #0
	sub sp, sp, #128
	.cfi_def_cfa_offset 128
	movi v31.2d, #0
	add x9, sp, #0
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	str q31, [x9, #64]
	str q31, [x9, #80]
	str q31, [x9, #96]
	str q31, [x9, #112]
	add sp, sp, #128
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_sm3_finalize:
	.cfi_startproc
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	add x3, sp, #0
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 128
	str x19, [x3, #64]
	str x20, [x3, #72]
	str x21, [x3, #80]
	str x22, [x3, #88]
	str x23, [x3, #96]
	str x24, [x3, #104]
	add x19, x0, #0
	.cfi_offset x19, -48
	add x20, x3, #0
	.cfi_offset x20, -40
	add x21, x2, #0
	.cfi_offset x21, -32
	add x22, x1, #0
	.cfi_offset x22, -24
	movz x9, #63, lsl #0
	and x23, x22, x9
	.cfi_offset x23, -16
	movz x9, #128, lsl #0
	add x12, x19, x23
	strb w9, [x12, #32]
	add x23, x23, #1
	add x24, x23, #7
	.cfi_offset x24, -8
	lsr x24, x24, #6
	.cfi_offset x30, -128
20:
	movz x11, #64, lsl #0
	cbz x24, 21f
	b 22f
21:
	movz x11, #56, lsl #0
22:
	movz x9, #0, lsl #0
	sub x11, x11, x23
	lsr x13, x11, #3
	cbz x13, 23f
24:
	add x12, x19, x23
	str x9, [x12, #32]
	add x23, x23, #8
	sub x11, x11, #8
	lsr x13, x11, #3
	cbnz x13, 24b
23:
	cbz x11, 25f
26:
	add x12, x19, x23
	strb w9, [x12, #32]
	add x23, x23, #1
	sub x11, x11, #1
	cbnz x11, 26b
25:
	cbz x24, 27f
	b 28f
27:
	add x9, x22, x22
	add x9, x9, x9
	add x9, x9, x9
	rev x9, x9
	str x9, [x19, #88]
28:
	add x1, x19, #32
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
	bl {vg_sm3_compress}
	movz x23, #0, lsl #0
	sub x24, x24, #1
	cbz x24, 20b
	ldr w9, [x19, #0]
	rev w9, w9
	str w9, [x21, #0]
	ldr w9, [x19, #4]
	rev w9, w9
	str w9, [x21, #4]
	ldr w9, [x19, #8]
	rev w9, w9
	str w9, [x21, #8]
	ldr w9, [x19, #12]
	rev w9, w9
	str w9, [x21, #12]
	ldr w9, [x19, #16]
	rev w9, w9
	str w9, [x21, #16]
	ldr w9, [x19, #20]
	rev w9, w9
	str w9, [x21, #20]
	ldr w9, [x19, #24]
	rev w9, w9
	str w9, [x21, #24]
	ldr w9, [x19, #28]
	rev w9, w9
	str w9, [x21, #28]
	ldr x19, [x20, #64]
	.cfi_restore x19
	ldr x21, [x20, #80]
	.cfi_restore x21
	ldr x22, [x20, #88]
	.cfi_restore x22
	ldr x23, [x20, #96]
	.cfi_restore x23
	ldr x24, [x20, #104]
	.cfi_restore x24
	ldr x20, [x20, #72]
	.cfi_restore x20
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 112
	.cfi_restore x30
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x5, #0, lsl #0
	movz x6, #0, lsl #0
	movz x7, #0, lsl #0
	movz x8, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x13, #0, lsl #0
	movz x14, #0, lsl #0
	movz x15, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	tst x1, x1
	movz x0, #0, lsl #0
	sub sp, sp, #128
	.cfi_def_cfa_offset 128
	movi v31.2d, #0
	add x9, sp, #0
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	str q31, [x9, #64]
	str q31, [x9, #80]
	str q31, [x9, #96]
	str q31, [x9, #112]
	add sp, sp, #128
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
