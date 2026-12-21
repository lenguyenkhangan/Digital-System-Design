addi x1, x0, -4
addi x2, x0, 10
addi x3, x0, 11
addi x4, x0, -14
addi x5, x0, 3
addi x6, x0, -21
sw x4, 0(x0)
sw x1, 4(x0)
sw x4, 8(x0)
sw x6, 12(x0)
sw x6, 16(x0)
sw x3, 20(x0)
sw x2, 24(x0)
sw x6, 28(x0)
sub x3, x3, x3
jal x0, L0
addi x2, x0, 111
L0:
jal x0, L1
addi x5, x0, 111
L1:
lw x1, 16(x0)
jal x4, L2
addi x1, x0, 111
L2:
sub x4, x5, x6
beq x5, x1, L3
addi x1, x1, 7
L3:
and x4, x2, x3
or x4, x1, x2
lw x1, 0(x0)
beq x6, x1, L4
addi x5, x1, 6
L4:
lw x2, 24(x0)
beq x5, x1, L5
addi x6, x4, 1
addi x4, x5, -7
L5:
slt x1, x6, x1
add x1, x4, x6
beq x6, x6, L6
L6:
beq x2, x6, L7
addi x3, x2, -4
addi x5, x1, -2
L7:
andi x1, x1, 4
or x1, x4, x4
andi x1, x1, 45
lw x5, 12(x0)
add x6, x1, x3
andi x2, x4, -31
beq x5, x2, L8
addi x2, x3, 6
L8:
sw x6, 24(x0)
sw x5, 16(x0)
jal x4, L9
addi x2, x0, 111
L9:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
