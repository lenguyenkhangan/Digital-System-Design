addi x1, x0, 15
addi x2, x0, -23
addi x3, x0, 26
addi x4, x0, -12
addi x5, x0, -41
addi x6, x0, 43
sw x3, 0(x0)
sw x2, 4(x0)
sw x4, 8(x0)
sw x6, 12(x0)
sw x6, 16(x0)
sw x5, 20(x0)
sw x2, 24(x0)
sw x1, 28(x0)
or x6, x2, x5
and x6, x2, x3
sw x4, 4(x0)
slti x4, x5, 8
and x5, x1, x5
or x2, x6, x3
add x1, x5, x1
and x4, x4, x3
andi x2, x1, 28
addi x4, x3, -1
add x6, x1, x3
lw x3, 12(x0)
beq x5, x5, L0
L0:
or x6, x2, x6
or x4, x6, x2
sw x4, 4(x0)
andi x6, x4, -51
andi x2, x4, -36
lw x1, 8(x0)
or x4, x6, x5
sw x1, 16(x0)
addi x6, x6, 51
jal x0, L1
addi x1, x0, 111
L1:
add x5, x3, x1
slt x3, x6, x3
beq x5, x4, L2
addi x5, x6, 0
L2:
or x3, x2, x6
lw x2, 0(x0)
beq x1, x1, L3
addi x2, x3, 3
L3:
add x3, x1, x3
lw x4, 24(x0)
lw x6, 12(x0)
and x3, x2, x4
sub x3, x1, x5
and x3, x2, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
