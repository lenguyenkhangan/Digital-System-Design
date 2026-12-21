addi x1, x0, -32
addi x2, x0, -40
addi x3, x0, 36
addi x4, x0, -49
addi x5, x0, 29
addi x6, x0, -17
sw x1, 0(x0)
sw x5, 4(x0)
sw x5, 8(x0)
sw x4, 12(x0)
sw x2, 16(x0)
sw x5, 20(x0)
sw x1, 24(x0)
sw x2, 28(x0)
sub x6, x1, x2
or x2, x4, x5
lw x6, 20(x0)
or x2, x1, x1
lw x6, 24(x0)
addi x3, x5, 28
sw x1, 24(x0)
or x2, x1, x2
beq x2, x4, L0
addi x4, x3, 1
L0:
ori x1, x5, 13
sub x1, x4, x4
jal x0, L1
addi x3, x0, 111
L1:
sw x6, 4(x0)
slt x6, x3, x6
lw x3, 4(x0)
slti x5, x2, 42
add x4, x1, x2
beq x5, x1, L2
addi x1, x3, -9
L2:
ori x4, x2, -38
and x3, x6, x3
andi x3, x3, 25
add x3, x3, x3
or x4, x5, x4
addi x1, x4, -61
slt x5, x5, x1
or x6, x4, x4
sw x1, 0(x0)
sub x2, x2, x4
andi x1, x3, 47
beq x1, x6, L3
addi x4, x5, 3
addi x1, x1, 3
L3:
beq x2, x5, L4
addi x3, x1, 1
L4:
add x1, x3, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
