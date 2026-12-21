addi x1, x0, 28
addi x2, x0, 12
addi x3, x0, -22
addi x4, x0, -30
addi x5, x0, -48
addi x6, x0, -47
sw x3, 0(x0)
sw x3, 4(x0)
sw x2, 8(x0)
sw x3, 12(x0)
sw x2, 16(x0)
sw x1, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
lw x1, 24(x0)
addi x3, x6, 46
addi x2, x1, 20
sw x3, 12(x0)
add x1, x3, x3
beq x1, x5, L0
addi x1, x6, -5
addi x6, x6, 1
L0:
slt x6, x6, x3
beq x4, x5, L1
L1:
or x6, x5, x3
sw x6, 28(x0)
sw x6, 4(x0)
lw x2, 20(x0)
andi x4, x6, 30
slti x3, x2, 36
sw x3, 16(x0)
beq x5, x5, L2
addi x5, x1, -1
addi x6, x4, 4
L2:
and x2, x3, x5
lw x1, 4(x0)
beq x5, x2, L3
addi x3, x6, -8
addi x3, x1, -2
L3:
and x4, x2, x2
lw x4, 16(x0)
andi x4, x2, -63
slt x3, x5, x5
add x1, x2, x5
andi x6, x1, 11
sw x3, 28(x0)
lw x6, 28(x0)
and x5, x1, x3
or x5, x6, x2
jal x5, L4
addi x3, x0, 111
L4:
add x2, x6, x6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
