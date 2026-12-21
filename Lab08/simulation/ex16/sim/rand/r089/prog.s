addi x1, x0, -40
addi x2, x0, 48
addi x3, x0, 27
addi x4, x0, 40
addi x5, x0, -17
addi x6, x0, -33
sw x3, 0(x0)
sw x1, 4(x0)
sw x2, 8(x0)
sw x4, 12(x0)
sw x3, 16(x0)
sw x2, 20(x0)
sw x3, 24(x0)
sw x6, 28(x0)
lw x1, 28(x0)
lw x2, 28(x0)
beq x5, x3, L0
addi x1, x1, 4
addi x4, x1, 3
L0:
sw x2, 0(x0)
add x2, x5, x2
slt x1, x6, x3
andi x6, x6, 60
slt x6, x4, x3
beq x6, x2, L1
addi x5, x3, 7
addi x6, x5, -2
L1:
lw x5, 24(x0)
sub x5, x3, x6
sub x5, x1, x4
beq x5, x5, L2
addi x1, x5, 4
L2:
jal x4, L3
addi x6, x0, 111
L3:
lw x6, 12(x0)
jal x1, L4
addi x4, x0, 111
L4:
and x3, x4, x6
add x6, x3, x5
slti x5, x1, -52
add x2, x3, x5
lw x4, 12(x0)
add x5, x1, x1
or x4, x4, x3
beq x2, x3, L5
addi x1, x6, 1
L5:
beq x6, x1, L6
addi x4, x4, 7
L6:
sub x2, x5, x2
lw x2, 12(x0)
and x5, x3, x6
beq x4, x2, L7
addi x1, x3, -3
L7:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
