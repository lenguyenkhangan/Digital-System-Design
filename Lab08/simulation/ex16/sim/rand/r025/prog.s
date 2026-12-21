addi x1, x0, -2
addi x2, x0, 48
addi x3, x0, -49
addi x4, x0, -23
addi x5, x0, -11
addi x6, x0, 31
sw x4, 0(x0)
sw x1, 4(x0)
sw x3, 8(x0)
sw x1, 12(x0)
sw x3, 16(x0)
sw x5, 20(x0)
sw x4, 24(x0)
sw x1, 28(x0)
andi x1, x5, 16
sw x3, 28(x0)
ori x6, x6, 42
or x6, x2, x5
slt x4, x5, x1
lw x6, 8(x0)
slt x5, x2, x4
slti x4, x5, 49
add x4, x3, x2
jal x1, L0
addi x4, x0, 111
L0:
beq x5, x5, L1
addi x1, x2, -6
L1:
sub x6, x2, x6
sub x2, x3, x2
lw x5, 28(x0)
or x3, x4, x4
ori x4, x4, -36
beq x4, x3, L2
L2:
lw x5, 0(x0)
add x5, x3, x5
lw x3, 0(x0)
ori x2, x6, -20
lw x1, 8(x0)
addi x2, x3, -9
jal x1, L3
addi x1, x0, 111
L3:
lw x1, 8(x0)
addi x2, x3, -33
and x4, x5, x3
and x3, x1, x2
beq x5, x3, L4
L4:
beq x6, x5, L5
L5:
or x4, x1, x2
slti x5, x1, 16
add x2, x3, x4
slt x6, x1, x2
add x1, x2, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
