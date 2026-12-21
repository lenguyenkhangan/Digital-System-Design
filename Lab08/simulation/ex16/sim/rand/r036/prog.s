addi x1, x0, -8
addi x2, x0, -43
addi x3, x0, -48
addi x4, x0, -14
addi x5, x0, -40
addi x6, x0, -50
sw x5, 0(x0)
sw x6, 4(x0)
sw x2, 8(x0)
sw x2, 12(x0)
sw x3, 16(x0)
sw x6, 20(x0)
sw x6, 24(x0)
sw x4, 28(x0)
slt x3, x5, x1
slti x4, x4, -2
sub x1, x5, x4
ori x2, x4, -21
sub x4, x4, x2
ori x3, x2, -55
slt x5, x4, x6
and x6, x1, x2
sub x2, x2, x1
jal x1, L0
addi x5, x0, 111
L0:
slt x4, x2, x5
beq x1, x1, L1
addi x4, x2, -2
addi x6, x6, 2
L1:
jal x6, L2
addi x1, x0, 111
L2:
addi x3, x3, 12
lw x1, 28(x0)
lw x4, 16(x0)
andi x2, x3, -29
sub x4, x1, x6
beq x4, x6, L3
addi x3, x5, 5
L3:
add x2, x4, x1
add x4, x2, x3
ori x2, x3, -36
slti x4, x4, 38
beq x5, x5, L4
addi x6, x5, 2
addi x2, x6, -9
L4:
and x5, x6, x5
beq x6, x6, L5
L5:
lw x6, 4(x0)
addi x5, x5, 44
sub x4, x5, x6
or x5, x4, x2
lw x6, 8(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
