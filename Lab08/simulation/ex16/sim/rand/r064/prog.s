addi x1, x0, 10
addi x2, x0, -35
addi x3, x0, 30
addi x4, x0, 28
addi x5, x0, 1
addi x6, x0, 18
sw x6, 0(x0)
sw x1, 4(x0)
sw x2, 8(x0)
sw x3, 12(x0)
sw x6, 16(x0)
sw x6, 20(x0)
sw x2, 24(x0)
sw x6, 28(x0)
sw x1, 24(x0)
slti x6, x1, -63
beq x1, x5, L0
L0:
jal x2, L1
addi x1, x0, 111
L1:
sw x2, 16(x0)
lw x5, 16(x0)
lw x6, 8(x0)
sub x2, x4, x2
sub x6, x3, x2
sw x3, 4(x0)
beq x2, x6, L2
addi x6, x2, -2
addi x2, x5, -1
L2:
ori x4, x3, -21
sub x2, x3, x1
sub x1, x5, x1
beq x3, x4, L3
addi x1, x6, 6
L3:
add x5, x6, x1
lw x5, 8(x0)
sw x5, 20(x0)
or x5, x2, x4
add x3, x4, x1
beq x6, x5, L4
L4:
sub x2, x5, x6
ori x5, x4, 12
add x4, x3, x6
sw x3, 28(x0)
add x5, x6, x5
slt x6, x5, x6
slti x4, x4, -23
addi x2, x3, -11
lw x3, 24(x0)
sub x2, x5, x4
beq x3, x4, L5
L5:
slti x3, x5, 52
jal x5, L6
addi x2, x0, 111
L6:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
