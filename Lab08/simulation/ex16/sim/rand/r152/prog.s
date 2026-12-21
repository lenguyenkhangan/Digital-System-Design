addi x1, x0, 46
addi x2, x0, 0
addi x3, x0, 30
addi x4, x0, -32
addi x5, x0, -2
addi x6, x0, -25
sw x1, 0(x0)
sw x5, 4(x0)
sw x1, 8(x0)
sw x1, 12(x0)
sw x6, 16(x0)
sw x1, 20(x0)
sw x1, 24(x0)
sw x3, 28(x0)
sw x4, 12(x0)
beq x6, x1, L0
addi x6, x5, -8
L0:
lw x5, 20(x0)
or x2, x5, x6
add x1, x1, x1
sw x4, 0(x0)
sub x2, x5, x1
beq x3, x6, L1
addi x4, x6, -9
addi x6, x1, 1
L1:
sub x5, x3, x5
jal x1, L2
addi x3, x0, 111
L2:
sw x4, 24(x0)
or x3, x1, x5
or x4, x6, x2
jal x2, L3
addi x1, x0, 111
L3:
or x2, x2, x5
or x5, x3, x5
or x5, x4, x4
sub x4, x6, x4
and x1, x6, x1
sub x4, x3, x5
slt x1, x1, x3
and x2, x1, x5
slti x5, x3, 56
slti x2, x3, 43
addi x3, x2, -25
lw x2, 4(x0)
beq x3, x3, L4
addi x3, x2, -5
addi x3, x5, 5
L4:
and x4, x2, x6
sw x2, 20(x0)
lw x6, 0(x0)
and x4, x5, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
