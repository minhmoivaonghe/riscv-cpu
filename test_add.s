.globl _start
_start:
addi x1, x0, 5
addi x2, x0, -3
addi x3, x0, 3
addi x4, x0, 0
addi x5, x0, 0
addi x6, x0, 0
addi x7, x0, 0
addi x8, x0, 0
addi x9, x0, 0
addi x10, x0, 0
addi x11, x0, 0
addi x12, x0, 0
addi x13, x0, 0
addi x14, x0, 0
addi x15, x0, 0
addi x16, x0, 0
addi x17, x0, 0
addi x18, x0, 0
addi x19, x0, 0
addi x20, x0, 0
addi x21, x0, 0
addi x22, x0, 0
addi x23, x0, 0
addi x24, x0, 0
addi x25, x0, 0
addi x26, x0, 0
addi x27, x0, 0
addi x28, x0, 0
addi x29, x0, 0
addi x30, x0, 0
jal x31, 4
addi x31, x31, 2047
addi x31, x31, 2047
addi x31, x31, 2
sw x0, 0(x31)
sw x0, 4(x31)
sw x0, 8(x31)
sw x0, 12(x31)
sw x0, 16(x31)
sw x0, 20(x31)
sw x0, 24(x31)
sw x0, 28(x31)
sw x0, 32(x31)
sw x0, 36(x31)
sw x0, 40(x31)
sw x0, 44(x31)
sw x0, 48(x31)
sw x0, 52(x31)
sw x0, 56(x31)
sw x0, 60(x31)
sw x0, 64(x31)
sw x0, 68(x31)
sw x0, 72(x31)
sw x0, 76(x31)
sw x0, 80(x31)
sw x0, 84(x31)
sw x0, 88(x31)
sw x0, 92(x31)
sw x0, 96(x31)
sw x0, 100(x31)
sw x0, 104(x31)
sw x0, 108(x31)
sw x0, 112(x31)
sw x0, 116(x31)
sw x0, 120(x31)
sw x0, 124(x31)
sw x0, 128(x31)
sw x0, 132(x31)
sw x0, 136(x31)
sw x0, 140(x31)
sw x0, 144(x31)
sw x0, 148(x31)
sw x0, 152(x31)
sw x0, 156(x31)
sw x0, 160(x31)
sw x0, 164(x31)
sw x0, 168(x31)
sw x0, 172(x31)
sw x0, 176(x31)
sw x0, 180(x31)
sw x0, 184(x31)
sw x0, 188(x31)
sw x0, 192(x31)
sw x0, 196(x31)
sw x0, 200(x31)
sw x0, 204(x31)
sw x0, 208(x31)
sw x0, 212(x31)
sw x0, 216(x31)
sw x0, 220(x31)
sw x0, 224(x31)
sw x0, 228(x31)
sw x0, 232(x31)
sw x0, 236(x31)
sw x0, 240(x31)
sw x0, 244(x31)
sw x0, 248(x31)
sw x0, 252(x31)
addi x1, x0, 5
addi x2, x0, -3
addi x3, x0, 3
slt x4, x1, x2
sltu x5, x1, x2
sll x6, x1, x3
srl x7, x1, x3
sra x8, x2, x3
lui x9, 0x12345
auipc x10, 0x1
auipc x11, 0
addi x11, x11, 16
jalr x12, x11, 0
addi x13, x0, 99
addi x13, x0, 1
addi x14, x0, 5
addi x15, x0, 3
beq x14, x15, skip_beq
addi x16, x0, 1
skip_beq:
bne x14, x15, skip_bne
addi x16, x0, 99
skip_bne:
addi x17, x0, 1
blt x15, x14, skip_blt
addi x17, x0, 99
skip_blt:
addi x18, x0, 1
bltu x14, x15, skip_bltu
addi x19, x0, 1
skip_bltu:
bge x14, x15, skip_bge
addi x19, x0, 99
skip_bge:
addi x20, x0, 1
bgeu x15, x14, skip_bgeu
addi x21, x0, 1
skip_bgeu:
jal x22, skip_jal
addi x22, x0, 99
addi x22, x0, 98
skip_jal:
addi x23, x0, 1
sw x14, 0(x0)
lw x24, 0(x0)
sb x15, 4(x0)
lb x25, 4(x0)
sh x15, 8(x0)
lh x26, 8(x0)
lbu x27, 4(x0)
lhu x28, 8(x0)
end: jal x0, end