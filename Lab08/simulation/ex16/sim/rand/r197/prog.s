addi x1, x0, 19
addi x2, x0, -49
addi x3, x0, -34
addi x4, x0, -30
addi x5, x0, -48
addi x6, x0, 38
sw x2, 0(x0)
sw x5, 4(x0)
sw x1, 8(x0)
sw x1, 12(x0)
sw x5, 16(x0)
sw x4, 20(x0)
sw x4, 24(x0)
sw x1, 28(x0)
beq x4, x2, L0
addi x5, x2, -5
addi x5, x6, 6
L0:
slti x5, x5, 12
lw x2, 28(x0)
sw x2, 16(x0)
sw x3, 16(x0)
slt x5, x4, x6
sw x3, 16(x0)
beq x3, x3, L1
addi x4, x5, 9
L1:
and x1, x2, x6
sw x4, 24(x0)
jal x2, L2
addi x4, x0, 111
L2:
slti x6, x4, -50
sub x2, x3, x2
slti x6, x6, 60
slti x1, x6, -10
and x5, x2, x6
sub x5, x5, x2
addi x5, x1, -20
add x5, x5, x5
sub x4, x2, x1
beq x3, x3, L3
addi x5, x2, -5
addi x6, x3, 7
L3:
ori x4, x3, 20
add x5, x4, x5
sw x2, 8(x0)
sw x1, 24(x0)
sub x5, x6, x1
or x3, x1, x3
addi x2, x6, -32
sw x4, 0(x0)
lw x1, 24(x0)
and x2, x1, x6
slt x6, x2, x4
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
