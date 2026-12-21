addi x1, x0, -27
addi x2, x0, -45
addi x3, x0, -48
addi x4, x0, -22
addi x5, x0, -32
addi x6, x0, -19
sw x1, 0(x0)
sw x6, 4(x0)
sw x4, 8(x0)
sw x4, 12(x0)
sw x2, 16(x0)
sw x5, 20(x0)
sw x2, 24(x0)
sw x1, 28(x0)
slti x4, x1, 34
lw x1, 16(x0)
add x2, x4, x3
slt x3, x6, x2
lw x2, 12(x0)
lw x5, 20(x0)
or x6, x5, x6
slt x2, x5, x5
add x1, x2, x4
slt x4, x2, x3
add x3, x6, x1
andi x1, x5, -18
slti x2, x5, 60
jal x1, L0
addi x3, x0, 111
L0:
add x1, x2, x3
slti x2, x5, -20
add x6, x3, x5
andi x6, x3, 21
beq x3, x1, L1
addi x6, x3, 0
addi x5, x1, -4
L1:
jal x5, L2
addi x5, x0, 111
L2:
slt x3, x2, x4
slti x3, x3, 20
sub x6, x5, x2
lw x1, 12(x0)
andi x6, x3, 27
or x3, x1, x2
slt x4, x3, x2
lw x3, 16(x0)
addi x2, x4, 25
lw x1, 16(x0)
jal x4, L3
addi x1, x0, 111
L3:
beq x4, x4, L4
addi x6, x5, 8
addi x5, x6, -5
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
