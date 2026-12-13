.globl _start
_start:
addi x1, x0, 0
addi x2, x0, -1
addi x3, x0, -1
addi x4, x0, -2048
addi x5, x0, 0
addi x6, x0, -2048
addi x7, x0, 0
addi x8, x0, 2047
addi x9, x0, 1080
addi x10, x0, 1
addi x11, x0, 189
addi x12, x0, 2047
addi x13, x0, -1
addi x14, x0, -1459
addi x15, x0, -2048
addi x16, x0, 2047
addi x17, x0, 1
addi x18, x0, 0
addi x19, x0, 2047
addi x20, x0, -1
addi x21, x0, -2048
addi x22, x0, -1
addi x23, x0, 1
addi x24, x0, 2047
addi x25, x0, -2048
addi x26, x0, 0
addi x27, x0, 787
addi x28, x0, 1
addi x29, x0, -2048
addi x30, x0, 2047
jal x31, .+4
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
and x13, x9, x28
sh x9, 60(x31)
lw x26, 108(x31)
lhu x19, 6(x31)
lhu x8, 160(x31)
sb x14, 128(x31)
sb x16, 3(x31)
and x8, x28, x18
lb x0, 92(x31)
or x2, x28, x16
and x4, x5, x26
xori x0, x13, 1255
xor x19, x14, x11
sw x19, 172(x31)
lh x28, 108(x31)
lhu x23, 88(x31)
sw x23, 252(x31)
sw x25, 200(x31)
ori x10, x29, 0
andi x24, x21, 0
ori x27, x10, -2048
and x21, x26, x7
xori x24, x2, -2048
xor x29, x1, x15
or x12, x10, x27
addi x19, x6, 1
xor x2, x20, x7
lw x10, 124(x31)
sw x29, 160(x31)
or x1, x28, x13
lb x7, 87(x31)
add x28, x0, x2
lw x14, 216(x31)
ori x19, x25, 0
addi x14, x18, 0
sw x19, 156(x31)
and x2, x20, x23
andi x23, x11, 0
sub x27, x16, x18
addi x8, x14, -2048
lbu x2, 16(x31)
ori x28, x5, 0
sw x19, 196(x31)
sw x23, 112(x31)
sb x18, 24(x31)
lbu x20, 65(x31)
or x9, x4, x17
lb x6, 181(x31)
lhu x19, 172(x31)
lbu x11, 174(x31)
lh x20, 172(x31)
sh x16, 8(x31)
xor x26, x5, x25
lh x27, 62(x31)
lh x26, 232(x31)
or x7, x4, x9
addi x5, x21, -1
sub x7, x1, x25
lhu x6, 70(x31)
lbu x21, 156(x31)
andi x12, x16, -1
sb x21, 57(x31)
sw x18, 0(x31)
sb x2, 143(x31)
sb x12, 12(x31)
sb x6, 213(x31)
lb x6, 46(x31)
and x14, x12, x26
add x4, x10, x28
xori x24, x27, -1
xor x9, x0, x21
sh x5, 246(x31)
sub x6, x18, x9
or x18, x5, x5
sb x11, 127(x31)
lbu x12, 53(x31)
xor x11, x18, x18
lbu x3, 243(x31)
or x19, x20, x13
andi x11, x16, -724
sb x25, 120(x31)
xori x19, x25, 1021
xor x14, x13, x12
lb x25, 227(x31)
sub x12, x2, x13
andi x13, x27, 0
lh x17, 140(x31)
sw x20, 112(x31)
xori x27, x23, 2047
xori x19, x18, -1301
addi x7, x28, 1
xori x5, x6, 19
sh x1, 140(x31)
sw x0, 44(x31)
lh x5, 212(x31)
lb x18, 0(x31)
sh x1, 86(x31)
add x25, x7, x11
lw x13, 24(x31)
lbu x19, 74(x31)
ori x7, x10, 1
and x26, x23, x14
andi x16, x20, 1
sh x2, 20(x31)
sh x20, 36(x31)
or x18, x1, x22
lhu x3, 118(x31)
lbu x18, 254(x31)
xor x1, x24, x19
sub x26, x4, x4
xori x27, x10, 0
addi x11, x21, 2047
add x11, x11, x10
lh x21, 204(x31)
ori x4, x19, 2047
sub x8, x1, x29
sw x25, 212(x31)
add x11, x21, x6
andi x1, x21, 2047
xori x7, x15, 0
and x19, x29, x14
addi x23, x18, -1362
lb x10, 28(x31)
or x7, x5, x0
or x17, x21, x11
lhu x28, 112(x31)
and x5, x29, x27
sh x24, 84(x31)
xori x12, x17, 2047
lbu x5, 187(x31)
xori x15, x23, -2048
addi x15, x12, -1
lhu x5, 132(x31)
lb x22, 108(x31)
sb x11, 139(x31)
andi x13, x11, -1
xori x28, x16, 2047
sh x9, 158(x31)
lhu x18, 242(x31)
sw x24, 240(x31)
add x22, x3, x1
sh x12, 168(x31)
or x16, x25, x3
sh x25, 160(x31)
and x23, x24, x15
xori x16, x15, 2047
sub x8, x4, x7
and x22, x23, x24
xor x16, x3, x15
addi x3, x29, 0
sh x2, 84(x31)
lw x14, 112(x31)
lhu x25, 126(x31)
andi x1, x10, 0
sub x15, x14, x0
add x28, x6, x23
andi x21, x28, -1164
lhu x14, 208(x31)
add x19, x27, x8
and x17, x27, x1
lh x18, 96(x31)
sb x1, 18(x31)
lw x11, 216(x31)
lhu x17, 200(x31)
lw x24, 168(x31)
lb x7, 25(x31)
sh x15, 136(x31)
sb x14, 66(x31)
add x13, x7, x17
sw x23, 200(x31)
or x29, x7, x26
or x27, x3, x5
xori x25, x15, -1
lw x29, 140(x31)
sw x7, 48(x31)
sw x3, 188(x31)
sh x6, 238(x31)
sb x2, 135(x31)
lhu x24, 190(x31)
lw x27, 152(x31)
ori x8, x14, 1
sw x25, 228(x31)
sb x24, 33(x31)
xori x11, x14, -1
sw x14, 76(x31)
xor x25, x2, x4
lhu x15, 236(x31)
sb x24, 8(x31)
sw x4, 236(x31)
add x2, x21, x27
or x15, x2, x18
lbu x2, 229(x31)
and x18, x29, x20
sw x21, 80(x31)
sw x25, 100(x31)
addi x7, x20, 2047
xori x3, x28, 0
sub x8, x24, x26
xor x3, x4, x27
andi x26, x18, 256
sub x29, x5, x9
lh x16, 36(x31)
lw x8, 16(x31)
lb x12, 246(x31)
ori x16, x22, 0
lb x25, 40(x31)
sb x10, 201(x31)
and x18, x5, x16
add x22, x14, x9
lb x26, 137(x31)
sh x25, 136(x31)
lhu x18, 52(x31)
lhu x29, 200(x31)
sh x2, 134(x31)
addi x13, x29, -2048
ori x7, x3, 1
ori x24, x29, 1868
xori x7, x28, 0
xor x0, x0, x29
sb x23, 55(x31)
lbu x26, 70(x31)
sh x25, 14(x31)
addi x18, x17, -1332
sb x17, 206(x31)
sb x14, 142(x31)
lb x19, 110(x31)
sb x15, 234(x31)
sw x4, 88(x31)
xori x12, x16, 2047
or x17, x21, x8
lhu x22, 20(x31)
lh x3, 6(x31)
lhu x21, 86(x31)
and x17, x27, x10
sw x22, 216(x31)
xor x29, x13, x13
sw x10, 236(x31)
sh x14, 170(x31)
xor x7, x17, x1
lw x18, 136(x31)
sw x28, 148(x31)
ori x8, x23, -1
or x19, x27, x29
add x22, x27, x16
lh x4, 174(x31)
lhu x4, 52(x31)
lhu x7, 160(x31)
lw x6, 64(x31)
lbu x26, 18(x31)
lh x27, 14(x31)
sh x14, 216(x31)
lb x18, 246(x31)
sh x15, 154(x31)
xori x13, x22, 0
ori x1, x14, -250
lw x28, 20(x31)
sh x26, 74(x31)
andi x8, x16, -2048
andi x1, x18, -1
xori x8, x28, -1
sb x4, 197(x31)
sh x1, 214(x31)
andi x19, x8, 1419
and x25, x7, x5
lh x19, 76(x31)
sb x22, 52(x31)
xori x2, x20, -2048
sh x15, 2(x31)
addi x5, x22, 2047
sb x15, 37(x31)
xor x26, x27, x17
addi x24, x25, 0
or x19, x3, x28
lb x23, 187(x31)
sub x18, x14, x28
sw x29, 12(x31)
sw x4, 20(x31)
addi x14, x6, -2048
ori x3, x8, -2048
xori x0, x6, 755
sh x4, 192(x31)
sb x4, 31(x31)
lhu x22, 2(x31)
ori x29, x0, -2048
ori x8, x8, 2047
xori x8, x12, 2047
sb x4, 18(x31)
lw x8, 148(x31)
lbu x28, 100(x31)
sb x6, 250(x31)
lh x29, 70(x31)
sw x27, 192(x31)
addi x21, x10, 2047
lb x11, 63(x31)
add x20, x17, x27
or x22, x27, x14
xori x12, x20, 0
lb x16, 244(x31)
sb x7, 6(x31)
lh x8, 58(x31)
xori x14, x7, -1092
or x0, x20, x14
andi x22, x18, -2048
lb x26, 169(x31)
lh x13, 64(x31)
ori x29, x7, -1
addi x28, x12, 1
ori x6, x29, 1
sw x9, 92(x31)
addi x2, x28, 2047
lw x15, 56(x31)
sh x29, 226(x31)
addi x17, x7, 0
sub x19, x27, x16
xor x25, x16, x28
sh x1, 206(x31)
addi x9, x8, 2047
lw x19, 208(x31)
lh x19, 96(x31)
sub x10, x14, x19
addi x27, x7, 2047
sh x3, 12(x31)
and x6, x24, x20
add x24, x5, x5
lh x14, 208(x31)
xori x5, x22, -1
lb x28, 151(x31)
xori x21, x12, -2048
sub x19, x27, x2
lhu x16, 224(x31)
ori x21, x19, 1
sw x26, 108(x31)
sb x26, 186(x31)
lh x18, 194(x31)
or x20, x2, x11
addi x29, x29, -1
sh x20, 44(x31)
xor x22, x18, x1
sb x20, 81(x31)
xor x9, x10, x23
andi x21, x11, -1
sb x13, 171(x31)
lbu x7, 96(x31)
addi x10, x22, -1
and x24, x24, x17
sb x2, 63(x31)
lh x1, 198(x31)
sb x7, 249(x31)
sh x11, 208(x31)
lhu x8, 114(x31)
sb x0, 100(x31)
ori x13, x1, 1
lbu x27, 96(x31)
lw x29, 200(x31)
sw x27, 160(x31)
andi x3, x14, -1
xori x29, x23, 2047
and x11, x0, x28
or x13, x8, x21
add x1, x25, x12
lhu x20, 116(x31)
andi x4, x24, 1
xori x19, x10, 1164
lw x0, 44(x31)
lw x10, 36(x31)
lbu x10, 147(x31)
lh x14, 198(x31)
sw x9, 180(x31)
lh x26, 132(x31)
ori x26, x2, 1
and x15, x3, x14
ori x28, x20, -1
lbu x18, 71(x31)
xor x28, x13, x24
sb x13, 168(x31)
sw x23, 144(x31)
sh x25, 222(x31)
sub x24, x11, x22
andi x24, x4, 0
xor x4, x21, x24
andi x14, x1, 1
sb x28, 249(x31)
lb x17, 134(x31)
lbu x12, 89(x31)
sb x11, 189(x31)
sub x6, x14, x24
lhu x9, 162(x31)
sw x10, 76(x31)
lw x16, 140(x31)
sb x19, 78(x31)
andi x5, x27, -2048
addi x13, x7, -2048
sw x29, 204(x31)
sb x4, 9(x31)
sub x5, x28, x28
sb x2, 133(x31)
addi x0, x6, 1
lbu x2, 221(x31)
sb x7, 64(x31)
sw x8, 4(x31)
add x12, x25, x18
sw x19, 44(x31)
xori x18, x0, -201
addi x6, x11, -1
xor x1, x24, x16
add x29, x6, x26
xori x0, x23, 0
or x27, x16, x22
lbu x24, 95(x31)
sub x21, x13, x27
sh x16, 72(x31)
and x2, x2, x26
sh x25, 62(x31)
sh x20, 122(x31)
xori x21, x14, -2048
sub x10, x14, x6
lhu x23, 100(x31)
sw x13, 232(x31)
sw x23, 48(x31)
xori x3, x5, -2048
sub x25, x20, x9
xor x17, x15, x3
addi x8, x3, -2048
xor x2, x9, x7
lhu x10, 178(x31)
lh x4, 92(x31)
sb x23, 62(x31)
andi x14, x22, 2047
xori x18, x10, -2048
lw x26, 108(x31)
sub x7, x24, x20
andi x2, x6, -1016
xor x20, x1, x4
add x2, x6, x21
xori x3, x24, 0
sh x13, 10(x31)
lb x7, 188(x31)
sh x13, 244(x31)
addi x25, x12, 2047
xor x19, x27, x9
lb x20, 90(x31)
add x23, x17, x21
lh x28, 204(x31)
andi x14, x29, 404
lh x1, 20(x31)
sb x1, 111(x31)
or x29, x22, x4
lhu x18, 170(x31)
sh x22, 16(x31)
xor x10, x17, x21
xor x1, x28, x10
lhu x12, 214(x31)
lbu x22, 149(x31)
sub x15, x22, x19
sub x0, x2, x3
ori x7, x29, 0
lbu x7, 101(x31)
xor x5, x9, x22
ori x26, x15, -1
andi x23, x27, -1
sb x20, 111(x31)
sw x2, 196(x31)
andi x3, x5, 1
ori x1, x15, 0
sw x27, 232(x31)
lw x18, 124(x31)
lb x1, 187(x31)
or x18, x22, x0
lw x4, 112(x31)
lhu x10, 160(x31)
andi x24, x29, -2048
sh x9, 214(x31)
sh x18, 172(x31)
ori x5, x10, -619
sh x2, 250(x31)
lbu x12, 67(x31)
add x16, x20, x19
and x9, x8, x11
lhu x12, 186(x31)
sb x6, 136(x31)
addi x14, x7, 0
ori x23, x17, 0
addi x17, x18, 1
xor x20, x9, x12
ori x4, x21, 2047
sw x16, 128(x31)
lh x3, 148(x31)
xori x0, x27, 1
sw x15, 208(x31)
addi x27, x27, -1
xor x16, x26, x19
sw x20, 56(x31)
andi x12, x6, -1
lhu x4, 212(x31)
xori x24, x3, 1
sw x15, 44(x31)
xor x25, x13, x17
addi x6, x10, -2048
addi x0, x2, -1
ori x11, x0, 0
sw x25, 80(x31)
ori x24, x22, 1
addi x22, x18, 0
lb x5, 122(x31)
sh x9, 90(x31)
lb x15, 190(x31)
addi x6, x28, -2048
xori x21, x15, 0
andi x11, x8, 2047
sub x12, x27, x19
ori x16, x16, 1231
ori x14, x25, -2048
lhu x0, 166(x31)
lb x11, 74(x31)
sw x11, 92(x31)
addi x19, x29, 97
addi x26, x27, 2047
sw x6, 36(x31)
ori x2, x24, -92
sub x10, x12, x23
sub x12, x29, x7
sub x2, x29, x12
and x9, x29, x5
sb x8, 166(x31)
andi x21, x13, -2048
xori x9, x6, -1233
xori x10, x25, 2047
xori x27, x15, -1
and x6, x21, x11
xor x24, x2, x23
andi x18, x1, 2047
sw x9, 220(x31)
andi x29, x8, 0
lw x26, 220(x31)
sb x0, 62(x31)
sh x3, 66(x31)
addi x7, x18, 1
sb x1, 1(x31)
sw x17, 200(x31)
andi x8, x3, -1
xori x17, x14, -2048
lb x21, 23(x31)
lw x1, 52(x31)
sw x18, 160(x31)
lw x7, 28(x31)
sh x24, 132(x31)
xor x15, x12, x9
addi x4, x1, 1
or x22, x29, x8
ori x3, x26, 1
andi x6, x12, -668
ori x28, x23, 0
addi x21, x12, -1
sb x0, 7(x31)
sb x1, 0(x31)
addi x4, x12, 2047
and x4, x13, x26
andi x23, x8, 1099
xori x29, x9, 0
sb x17, 64(x31)
lbu x9, 59(x31)
sh x13, 204(x31)
lb x0, 124(x31)
sw x27, 64(x31)
sw x13, 212(x31)
sh x19, 84(x31)
ori x6, x15, 0
sh x0, 92(x31)
addi x23, x11, -1
lb x5, 47(x31)
lw x27, 152(x31)
and x25, x9, x24
xor x1, x26, x7
sb x15, 247(x31)
lh x3, 154(x31)
xor x2, x4, x16
andi x3, x13, 0
lbu x20, 30(x31)
ori x22, x21, -2048
ori x7, x0, -360
sh x17, 202(x31)
sub x18, x11, x11
lhu x15, 230(x31)
ori x13, x14, 1
sw x15, 16(x31)
andi x11, x8, 2047
andi x0, x9, -1973
lhu x9, 224(x31)
lw x7, 220(x31)
andi x7, x27, 2047
add x2, x10, x26
and x0, x26, x11
sw x24, 84(x31)
sb x16, 166(x31)
or x24, x7, x6
lbu x15, 249(x31)
andi x3, x7, -2048
lb x8, 57(x31)
sb x16, 71(x31)
sub x12, x20, x25
xori x0, x25, 2047
ori x21, x2, 0
xori x17, x22, 2047
sh x18, 186(x31)
add x12, x4, x0
sb x22, 96(x31)
sh x14, 70(x31)
sw x8, 96(x31)
lw x5, 84(x31)
sw x27, 228(x31)
xor x13, x26, x9
andi x6, x21, -1
ori x17, x17, -2048
lw x19, 184(x31)
add x2, x20, x11
andi x15, x5, -2048
lhu x14, 68(x31)
sh x6, 202(x31)
sw x25, 36(x31)
addi x22, x23, -2048
sw x1, 240(x31)
addi x3, x13, -227
sh x11, 164(x31)
xor x8, x17, x5
lb x29, 211(x31)
sw x0, 148(x31)
lhu x2, 232(x31)
sh x25, 56(x31)
addi x11, x28, 0
ori x6, x23, -1
lbu x10, 163(x31)
sub x28, x12, x11
xor x27, x14, x26
sb x9, 184(x31)
lw x1, 32(x31)
sub x16, x9, x25
andi x26, x17, -1
lbu x6, 103(x31)
sw x14, 140(x31)
sh x23, 146(x31)
sw x10, 48(x31)
lh x16, 134(x31)
lh x6, 242(x31)
ori x12, x5, -2048
or x9, x27, x16
ori x1, x5, 1179
sub x21, x16, x29
or x29, x20, x8
xori x9, x9, 0
xor x18, x27, x1
sb x15, 217(x31)
lw x10, 128(x31)
lhu x15, 210(x31)
andi x16, x24, -1
ori x12, x6, 1
and x24, x3, x8
addi x21, x22, -1782
sw x27, 128(x31)
lbu x4, 224(x31)
and x29, x25, x15
add x11, x13, x10
sh x18, 52(x31)
xor x27, x8, x27
add x10, x1, x10
sh x5, 132(x31)
xor x17, x16, x0
sub x15, x22, x23
lb x5, 127(x31)
sw x5, 148(x31)
sub x0, x15, x24
lb x24, 73(x31)
ori x2, x13, 2047
lbu x15, 74(x31)
ori x25, x5, -2048
ori x28, x15, 2047
sh x10, 210(x31)
addi x1, x29, 798
lb x2, 40(x31)
lbu x8, 197(x31)
sb x12, 180(x31)
sb x23, 35(x31)
add x22, x2, x19
sub x18, x25, x21
sub x17, x9, x25
sb x13, 205(x31)
lh x9, 80(x31)
add x20, x18, x14
xor x26, x12, x29
lh x20, 70(x31)
sw x19, 144(x31)
sh x28, 226(x31)
lb x25, 71(x31)
and x24, x1, x16
sh x16, 174(x31)
xor x1, x9, x3
lw x10, 92(x31)
xor x9, x24, x8
lbu x20, 80(x31)
sub x22, x15, x10
sw x10, 112(x31)
end: jal x0, end
