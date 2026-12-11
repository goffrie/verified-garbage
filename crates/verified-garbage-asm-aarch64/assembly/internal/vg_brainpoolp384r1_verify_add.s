// The functions of `src/internal/vg_brainpoolp384r1_verify_add.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_brainpoolp384r1_verify_add:
	.cfi_startproc
	.cfi_same_value x0
	mov v31.d[1], x30
	mov v31.d[0], x21
	mov v30.d[0], x22
	mov v30.d[1], x23
	mov v27.d[0], x24
	mov v27.d[1], x25
	add x21, x0, #1168
	.cfi_undefined x21
	add x22, x0, #736
	.cfi_undefined x22
	add x23, x0, #1024
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x30
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #1216
	add x22, x0, #784
	add x23, x0, #1072
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #1264
	add x22, x0, #832
	add x23, x0, #1120
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #1312
	add x22, x0, #736
	add x23, x0, #784
	bl {vg_add6_mod}
	add x21, x0, #1360
	add x22, x0, #1024
	add x23, x0, #1072
	bl {vg_add6_mod}
	add x21, x0, #1312
	add x22, x0, #1312
	add x23, x0, #1360
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #1360
	add x22, x0, #1168
	add x23, x0, #1216
	bl {vg_add6_mod}
	add x21, x0, #1312
	add x22, x0, #1312
	add x23, x0, #1360
	bl {vg_sub6_mod}
	add x21, x0, #1360
	add x22, x0, #736
	add x23, x0, #832
	bl {vg_add6_mod}
	add x21, x0, #1408
	add x22, x0, #1024
	add x23, x0, #1120
	bl {vg_add6_mod}
	add x21, x0, #1360
	add x22, x0, #1360
	add x23, x0, #1408
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #1408
	add x22, x0, #1168
	add x23, x0, #1264
	bl {vg_add6_mod}
	add x21, x0, #1360
	add x22, x0, #1360
	add x23, x0, #1408
	bl {vg_sub6_mod}
	add x21, x0, #1408
	add x22, x0, #784
	add x23, x0, #832
	bl {vg_add6_mod}
	add x21, x0, #880
	add x22, x0, #1072
	add x23, x0, #1120
	bl {vg_add6_mod}
	add x21, x0, #1408
	add x22, x0, #1408
	add x23, x0, #880
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #880
	add x22, x0, #1216
	add x23, x0, #1264
	bl {vg_add6_mod}
	add x21, x0, #1408
	add x22, x0, #1408
	add x23, x0, #880
	bl {vg_sub6_mod}
	add x21, x0, #976
	add x22, x0, #352
	add x23, x0, #1360
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #880
	add x22, x0, #640
	add x23, x0, #1264
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #976
	add x22, x0, #880
	add x23, x0, #976
	bl {vg_add6_mod}
	add x21, x0, #880
	add x22, x0, #1216
	add x23, x0, #976
	bl {vg_sub6_mod}
	add x21, x0, #976
	add x22, x0, #1216
	add x23, x0, #976
	bl {vg_add6_mod}
	add x21, x0, #928
	add x22, x0, #880
	add x23, x0, #976
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #1216
	add x22, x0, #1168
	add x23, x0, #1168
	bl {vg_add6_mod}
	add x21, x0, #1216
	add x22, x0, #1216
	add x23, x0, #1168
	bl {vg_add6_mod}
	add x21, x0, #1264
	add x22, x0, #352
	add x23, x0, #1264
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #1360
	add x22, x0, #640
	add x23, x0, #1360
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #1216
	add x22, x0, #1216
	add x23, x0, #1264
	bl {vg_add6_mod}
	add x21, x0, #1264
	add x22, x0, #1168
	add x23, x0, #1264
	bl {vg_sub6_mod}
	add x21, x0, #1264
	add x22, x0, #352
	add x23, x0, #1264
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #1360
	add x22, x0, #1360
	add x23, x0, #1264
	bl {vg_add6_mod}
	add x21, x0, #1168
	add x22, x0, #1216
	add x23, x0, #1360
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #928
	add x22, x0, #928
	add x23, x0, #1168
	bl {vg_add6_mod}
	add x21, x0, #1168
	add x22, x0, #1408
	add x23, x0, #1360
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #880
	add x22, x0, #1312
	add x23, x0, #880
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #880
	add x22, x0, #880
	add x23, x0, #1168
	bl {vg_sub6_mod}
	add x21, x0, #1168
	add x22, x0, #1312
	add x23, x0, #1216
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #976
	add x22, x0, #1408
	add x23, x0, #976
	bl {vg_brainpoolp384r1_prod}
	add x21, x0, #976
	add x22, x0, #976
	add x23, x0, #1168
	bl {vg_add6_mod}
	umov x30, v31.d[1]
	.cfi_restore x30
	umov x21, v31.d[0]
	.cfi_restore x21
	umov x22, v30.d[0]
	.cfi_restore x22
	umov x23, v30.d[1]
	.cfi_restore x23
	umov x24, v27.d[0]
	.cfi_restore x24
	umov x25, v27.d[1]
	.cfi_restore x25
	ldr x1, [x0, #880]
	str x1, [x0, #736]
	ldr x1, [x0, #888]
	str x1, [x0, #744]
	ldr x1, [x0, #896]
	str x1, [x0, #752]
	ldr x1, [x0, #904]
	str x1, [x0, #760]
	ldr x1, [x0, #912]
	str x1, [x0, #768]
	ldr x1, [x0, #920]
	str x1, [x0, #776]
	ldr x1, [x0, #928]
	str x1, [x0, #784]
	ldr x1, [x0, #936]
	str x1, [x0, #792]
	ldr x1, [x0, #944]
	str x1, [x0, #800]
	ldr x1, [x0, #952]
	str x1, [x0, #808]
	ldr x1, [x0, #960]
	str x1, [x0, #816]
	ldr x1, [x0, #968]
	str x1, [x0, #824]
	ldr x1, [x0, #976]
	str x1, [x0, #832]
	ldr x1, [x0, #984]
	str x1, [x0, #840]
	ldr x1, [x0, #992]
	str x1, [x0, #848]
	ldr x1, [x0, #1000]
	str x1, [x0, #856]
	ldr x1, [x0, #1008]
	str x1, [x0, #864]
	ldr x1, [x0, #1016]
	str x1, [x0, #872]
	ret
	.cfi_endproc
	.p2align 6
