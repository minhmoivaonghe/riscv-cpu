.globl _start
_start:
    addi x1,  x0, 5       # 5
    addi x2,  x0, 3       # 3
    add  x3,  x1, x2      # 8
    sub  x4,  x1, x2      # 2
    sub  x5,  x2, x1      # -2
    and  x6,  x1, x2      # 1
    or   x7,  x1, x2      # 7
    xor  x8,  x1, x2      # 6
    addi x9,  x0, -1      # -1
    andi x10, x9, 15      # 15
    ori  x11, x1, 8       # 13
    xori x12, x1, -1      # NOT 5
    addi x0,  x0, 7       # ghi vào x0 phải bị bỏ qua
    add  x13, x0, x0      # 0
end:
    jal  x0, end