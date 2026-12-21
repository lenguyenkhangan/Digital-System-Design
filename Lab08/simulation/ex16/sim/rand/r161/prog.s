addi x1, x0, 16
addi x2, x0, -24
addi x3, x0, 20
addi x4, x0, -29
addi x5, x0, -21
addi x6, x0, 31
sw x5, 0(x0)
sw x4, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x6, 16(x0)
sw x4, 20(x0)
sw x4, 24(x0)
sw x6, 28(x0)
slt x6, x1, x4
jal x0, L0
addi x1, x0, 111
L0:
beq x5, x3, L1
addi x6, x4, 6
addi x2, x6, 2
L1:
beq x5, x3, L2
addi x2, x4, -8
L2:
sw x4, 16(x0)
sw x1, 0(x0)
sub x4, x5, x6
addi x1, x3, 27
or x3, x2, x2
addi x1, x5, -19
add x3, x6, x5
ori x1, x4, -8
slti x3, x5, -32
or x1, x1, x2
ori x3, x4, 31
sub x5, x2, x3
or x4, x1, x6
lw x4, 24(x0)
sw x4, 20(x0)
addi x5, x6, 17
lw x6, 24(x0)
beq x4, x2, L3
L3:
or x2, x4, x1
sw x5, 0(x0)
beq x1, x4, L4
L4:
or x4, x4, x5
slt x4, x1, x3
and x4, x6, x3
beq x4, x4, L5
addi x2, x6, -9
addi x5, x1, -4
L5:
lw x5, 12(x0)
add x5, x4, x5
and x1, x4, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
