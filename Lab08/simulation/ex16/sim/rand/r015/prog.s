addi x1, x0, -24
addi x2, x0, -49
addi x3, x0, 16
addi x4, x0, 44
addi x5, x0, -46
addi x6, x0, -30
sw x2, 0(x0)
sw x1, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x2, 16(x0)
sw x6, 20(x0)
sw x3, 24(x0)
sw x2, 28(x0)
and x4, x6, x3
and x3, x2, x2
sw x6, 24(x0)
add x4, x4, x4
ori x3, x4, 51
andi x1, x4, -29
addi x5, x6, 9
slti x2, x1, -52
or x6, x5, x3
beq x2, x5, L0
addi x3, x1, -2
addi x3, x3, -4
L0:
sw x4, 20(x0)
beq x3, x4, L1
L1:
add x4, x4, x4
sw x3, 4(x0)
or x1, x3, x2
addi x4, x1, 57
sw x2, 28(x0)
lw x3, 0(x0)
and x6, x4, x4
or x6, x3, x5
add x1, x4, x4
beq x5, x4, L2
addi x1, x2, -1
addi x2, x4, 7
L2:
and x2, x6, x5
andi x1, x5, 23
beq x6, x5, L3
addi x1, x6, 9
addi x4, x3, -5
L3:
slt x3, x3, x4
slti x4, x5, -63
or x2, x6, x6
sw x5, 20(x0)
slt x2, x5, x6
lw x5, 8(x0)
sw x4, 24(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
