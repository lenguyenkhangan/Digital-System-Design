addi x1, x0, -33
addi x2, x0, 22
addi x3, x0, 47
addi x4, x0, -42
addi x5, x0, -18
addi x6, x0, -35
sw x4, 0(x0)
sw x4, 4(x0)
sw x4, 8(x0)
sw x6, 12(x0)
sw x4, 16(x0)
sw x2, 20(x0)
sw x1, 24(x0)
sw x4, 28(x0)
add x4, x4, x5
lw x3, 4(x0)
beq x1, x1, L0
addi x5, x1, 3
addi x6, x2, 4
L0:
lw x5, 28(x0)
andi x3, x2, 53
jal x6, L1
addi x1, x0, 111
L1:
and x6, x3, x1
beq x5, x4, L2
addi x6, x2, 0
addi x3, x5, 6
L2:
sw x5, 0(x0)
andi x6, x4, 29
ori x6, x6, -42
slti x5, x1, 30
ori x1, x4, 36
lw x2, 0(x0)
sw x2, 24(x0)
ori x5, x3, -63
slt x6, x5, x2
sw x1, 28(x0)
beq x5, x2, L3
addi x4, x4, 2
addi x4, x3, -9
L3:
slti x5, x5, -57
sw x5, 8(x0)
beq x3, x1, L4
addi x1, x1, -9
addi x4, x1, -1
L4:
and x1, x5, x2
slt x2, x2, x3
jal x6, L5
addi x3, x0, 111
L5:
addi x3, x4, -58
and x3, x4, x2
slt x6, x5, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
