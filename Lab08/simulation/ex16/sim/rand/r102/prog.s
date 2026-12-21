addi x1, x0, -32
addi x2, x0, 36
addi x3, x0, 28
addi x4, x0, -5
addi x5, x0, -29
addi x6, x0, 20
sw x6, 0(x0)
sw x6, 4(x0)
sw x5, 8(x0)
sw x2, 12(x0)
sw x4, 16(x0)
sw x3, 20(x0)
sw x5, 24(x0)
sw x4, 28(x0)
andi x1, x6, 32
addi x5, x2, -17
lw x4, 8(x0)
addi x4, x6, -1
lw x3, 12(x0)
slti x6, x5, -30
beq x3, x2, L0
L0:
andi x6, x3, 48
jal x6, L1
addi x4, x0, 111
L1:
lw x5, 12(x0)
slt x6, x2, x5
beq x2, x5, L2
addi x5, x1, 3
L2:
add x4, x2, x3
sw x6, 16(x0)
slti x2, x2, -16
lw x2, 8(x0)
add x4, x5, x2
add x4, x3, x2
and x2, x1, x4
sub x6, x4, x4
andi x6, x3, -59
andi x4, x5, 2
or x2, x6, x4
sub x3, x3, x4
sub x4, x6, x2
jal x1, L3
addi x2, x0, 111
L3:
add x2, x6, x2
lw x6, 28(x0)
lw x4, 4(x0)
jal x4, L4
addi x4, x0, 111
L4:
lw x2, 16(x0)
slti x3, x5, -14
add x5, x2, x4
slt x4, x5, x5
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
