addi x1, x0, -35
addi x2, x0, 14
addi x3, x0, -7
addi x4, x0, 1
addi x5, x0, -28
addi x6, x0, 25
sw x3, 0(x0)
sw x6, 4(x0)
sw x5, 8(x0)
sw x4, 12(x0)
sw x5, 16(x0)
sw x2, 20(x0)
sw x6, 24(x0)
sw x4, 28(x0)
addi x3, x1, -6
or x4, x5, x3
sub x3, x3, x6
sub x5, x6, x3
andi x6, x6, -26
add x4, x3, x6
slt x3, x3, x1
lw x1, 12(x0)
lw x5, 24(x0)
add x5, x3, x5
sw x4, 0(x0)
lw x5, 8(x0)
sub x1, x5, x2
add x6, x4, x1
add x1, x4, x6
beq x5, x1, L0
L0:
beq x1, x2, L1
addi x6, x6, 9
addi x5, x2, 0
L1:
jal x6, L2
addi x4, x0, 111
L2:
or x3, x2, x3
lw x6, 12(x0)
andi x3, x6, -47
sw x2, 16(x0)
sub x1, x4, x5
add x1, x5, x3
or x2, x4, x5
lw x2, 12(x0)
sub x4, x4, x1
or x6, x4, x6
beq x2, x6, L3
addi x4, x5, -5
L3:
sub x1, x2, x6
or x1, x3, x6
slti x2, x3, -50
or x4, x6, x6
beq x1, x1, L4
addi x2, x6, 8
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
