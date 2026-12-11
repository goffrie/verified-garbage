// The functions of `src/internal/vg_brainpoolp512r1_verify_add.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_brainpoolp512r1_verify_add:
	.cfi_startproc
	.cfi_same_value x0
	mov v31.d[1], x30
	mov v31.d[0], x23
	mov v30.d[0], x25
	mov v30.d[1], x24
	add x23, x0, #1536
	.cfi_undefined x23
	add x25, x0, #960
	.cfi_undefined x25
	add x24, x0, #1344
	.cfi_undefined x21
	.cfi_undefined x22
	.cfi_undefined x24
	.cfi_undefined x30
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1600
	add x25, x0, #1024
	add x24, x0, #1408
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1664
	add x25, x0, #1088
	add x24, x0, #1472
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1728
	add x25, x0, #960
	add x24, x0, #1024
	bl {vg_add8_mod}
	add x23, x0, #1792
	add x25, x0, #1344
	add x24, x0, #1408
	bl {vg_add8_mod}
	add x23, x0, #1728
	add x25, x0, #1728
	add x24, x0, #1792
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1792
	add x25, x0, #1536
	add x24, x0, #1600
	bl {vg_add8_mod}
	add x23, x0, #1728
	add x25, x0, #1728
	add x24, x0, #1792
	bl {vg_sub8_mod}
	add x23, x0, #1792
	add x25, x0, #960
	add x24, x0, #1088
	bl {vg_add8_mod}
	add x23, x0, #1856
	add x25, x0, #1344
	add x24, x0, #1472
	bl {vg_add8_mod}
	add x23, x0, #1792
	add x25, x0, #1792
	add x24, x0, #1856
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1856
	add x25, x0, #1536
	add x24, x0, #1664
	bl {vg_add8_mod}
	add x23, x0, #1792
	add x25, x0, #1792
	add x24, x0, #1856
	bl {vg_sub8_mod}
	add x23, x0, #1856
	add x25, x0, #1024
	add x24, x0, #1088
	bl {vg_add8_mod}
	add x23, x0, #1152
	add x25, x0, #1408
	add x24, x0, #1472
	bl {vg_add8_mod}
	add x23, x0, #1856
	add x25, x0, #1856
	add x24, x0, #1152
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1152
	add x25, x0, #1600
	add x24, x0, #1664
	bl {vg_add8_mod}
	add x23, x0, #1856
	add x25, x0, #1856
	add x24, x0, #1152
	bl {vg_sub8_mod}
	add x23, x0, #1280
	add x25, x0, #448
	add x24, x0, #1792
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1152
	add x25, x0, #832
	add x24, x0, #1664
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1280
	add x25, x0, #1152
	add x24, x0, #1280
	bl {vg_add8_mod}
	add x23, x0, #1152
	add x25, x0, #1600
	add x24, x0, #1280
	bl {vg_sub8_mod}
	add x23, x0, #1280
	add x25, x0, #1600
	add x24, x0, #1280
	bl {vg_add8_mod}
	add x23, x0, #1216
	add x25, x0, #1152
	add x24, x0, #1280
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1600
	add x25, x0, #1536
	add x24, x0, #1536
	bl {vg_add8_mod}
	add x23, x0, #1600
	add x25, x0, #1600
	add x24, x0, #1536
	bl {vg_add8_mod}
	add x23, x0, #1664
	add x25, x0, #448
	add x24, x0, #1664
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1792
	add x25, x0, #832
	add x24, x0, #1792
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1600
	add x25, x0, #1600
	add x24, x0, #1664
	bl {vg_add8_mod}
	add x23, x0, #1664
	add x25, x0, #1536
	add x24, x0, #1664
	bl {vg_sub8_mod}
	add x23, x0, #1664
	add x25, x0, #448
	add x24, x0, #1664
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1792
	add x25, x0, #1792
	add x24, x0, #1664
	bl {vg_add8_mod}
	add x23, x0, #1536
	add x25, x0, #1600
	add x24, x0, #1792
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1216
	add x25, x0, #1216
	add x24, x0, #1536
	bl {vg_add8_mod}
	add x23, x0, #1536
	add x25, x0, #1856
	add x24, x0, #1792
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1152
	add x25, x0, #1728
	add x24, x0, #1152
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1152
	add x25, x0, #1152
	add x24, x0, #1536
	bl {vg_sub8_mod}
	add x23, x0, #1536
	add x25, x0, #1728
	add x24, x0, #1600
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1280
	add x25, x0, #1856
	add x24, x0, #1280
	bl {vg_brainpoolp512r1_prod}
	add x23, x0, #1280
	add x25, x0, #1280
	add x24, x0, #1536
	bl {vg_add8_mod}
	umov x30, v31.d[1]
	.cfi_restore x30
	umov x23, v31.d[0]
	.cfi_restore x23
	umov x25, v30.d[0]
	.cfi_restore x25
	umov x24, v30.d[1]
	.cfi_restore x24
	ldr x1, [x0, #1152]
	str x1, [x0, #960]
	ldr x1, [x0, #1160]
	str x1, [x0, #968]
	ldr x1, [x0, #1168]
	str x1, [x0, #976]
	ldr x1, [x0, #1176]
	str x1, [x0, #984]
	ldr x1, [x0, #1184]
	str x1, [x0, #992]
	ldr x1, [x0, #1192]
	str x1, [x0, #1000]
	ldr x1, [x0, #1200]
	str x1, [x0, #1008]
	ldr x1, [x0, #1208]
	str x1, [x0, #1016]
	ldr x1, [x0, #1216]
	str x1, [x0, #1024]
	ldr x1, [x0, #1224]
	str x1, [x0, #1032]
	ldr x1, [x0, #1232]
	str x1, [x0, #1040]
	ldr x1, [x0, #1240]
	str x1, [x0, #1048]
	ldr x1, [x0, #1248]
	str x1, [x0, #1056]
	ldr x1, [x0, #1256]
	str x1, [x0, #1064]
	ldr x1, [x0, #1264]
	str x1, [x0, #1072]
	ldr x1, [x0, #1272]
	str x1, [x0, #1080]
	ldr x1, [x0, #1280]
	str x1, [x0, #1088]
	ldr x1, [x0, #1288]
	str x1, [x0, #1096]
	ldr x1, [x0, #1296]
	str x1, [x0, #1104]
	ldr x1, [x0, #1304]
	str x1, [x0, #1112]
	ldr x1, [x0, #1312]
	str x1, [x0, #1120]
	ldr x1, [x0, #1320]
	str x1, [x0, #1128]
	ldr x1, [x0, #1328]
	str x1, [x0, #1136]
	ldr x1, [x0, #1336]
	str x1, [x0, #1144]
	ret
	.cfi_endproc
	.p2align 6
