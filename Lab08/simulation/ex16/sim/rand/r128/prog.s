addi x1, x0, -20
addi x2, x0, 1
addi x3, x0, 15
addi x4, x0, -4
addi x5, x0, -33
addi x6, x0, 11
sw x1, 0(x0)
sw x2, 4(x0)
sw x3, 8(x0)
sw x6, 12(x0)
sw x5, 16(x0)
sw x3, 20(x0)
sw x6, 24(x0)
sw x6, 28(x0)
addi x5, x3, -57
or x3, x1, x6
beq x5, x3, L0
addi x3, x4, 1
L0:
ori x4, x6, -14
beq x2, x5, L1
L1:
or x5, x4, x3
sw x6, 24(x0)
or x4, x6, x2
and x4, x5, x3
andi x4, x5, -7
addi x6, x1, 2
sub x3, x1, x5
beq x6, x5, L2
L2:
sw x5, 4(x0)
beq x3, x4, L3
addi x2, x1, -9
L3:
sw x2, 20(x0)
slt x6, x4, x6
ori x5, x4, -52
add x4, x1, x5
slti x6, x2, -42
sw x4, 28(x0)
slti x1, x6, 17
add x5, x2, x5
or x3, x4, x2
lw x2, 0(x0)
and x3, x5, x2
sub x1, x4, x3
slt x2, x2, x6
slti x1, x3, 25
beq x4, x6, L4
addi x6, x5, -5
L4:
lw x1, 12(x0)
lw x5, 4(x0)
add x6, x2, x5
jal x1, L5
addi x3, x0, 111
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
