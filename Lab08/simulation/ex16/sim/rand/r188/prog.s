addi x1, x0, 40
addi x2, x0, -22
addi x3, x0, -17
addi x4, x0, -50
addi x5, x0, -20
addi x6, x0, -41
sw x6, 0(x0)
sw x3, 4(x0)
sw x4, 8(x0)
sw x3, 12(x0)
sw x3, 16(x0)
sw x3, 20(x0)
sw x3, 24(x0)
sw x1, 28(x0)
or x6, x5, x6
addi x1, x2, 16
addi x5, x4, -14
and x2, x5, x2
add x3, x3, x6
ori x1, x5, -7
sw x6, 8(x0)
or x5, x1, x6
addi x2, x4, 59
lw x1, 16(x0)
add x1, x6, x5
or x1, x1, x4
beq x4, x2, L0
addi x5, x4, -7
L0:
slt x5, x5, x6
lw x4, 4(x0)
add x6, x2, x4
and x1, x3, x4
lw x1, 0(x0)
jal x3, L1
addi x1, x0, 111
L1:
beq x1, x2, L2
L2:
add x1, x6, x5
sw x4, 16(x0)
lw x2, 0(x0)
and x6, x4, x2
beq x3, x4, L3
addi x6, x3, 0
L3:
slti x2, x3, 40
or x6, x6, x3
ori x6, x3, 2
sw x2, 0(x0)
sub x3, x6, x1
or x4, x4, x1
beq x3, x6, L4
addi x2, x5, -9
addi x4, x4, 6
L4:
beq x4, x2, L5
addi x3, x5, 0
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
