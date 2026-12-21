addi x1, x0, -21
addi x2, x0, -39
addi x3, x0, -8
addi x4, x0, 4
addi x5, x0, -9
addi x6, x0, 48
sw x6, 0(x0)
sw x6, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
sw x6, 4(x0)
slt x3, x4, x1
lw x2, 0(x0)
add x6, x4, x1
and x6, x3, x2
lw x1, 0(x0)
lw x2, 16(x0)
beq x5, x4, L0
addi x1, x2, -9
addi x6, x1, 4
L0:
slti x2, x4, -1
addi x4, x1, -12
addi x3, x5, -28
lw x5, 28(x0)
sub x5, x4, x6
and x2, x5, x4
lw x5, 24(x0)
sub x4, x2, x1
andi x6, x2, -36
jal x0, L1
addi x4, x0, 111
L1:
jal x3, L2
addi x3, x0, 111
L2:
andi x5, x2, -64
or x5, x1, x1
lw x3, 0(x0)
sub x3, x5, x6
addi x5, x6, -32
and x3, x3, x2
jal x3, L3
addi x1, x0, 111
L3:
or x3, x4, x2
beq x3, x5, L4
addi x4, x6, -7
L4:
add x2, x5, x4
slt x4, x5, x3
sw x3, 4(x0)
jal x0, L5
addi x3, x0, 111
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
