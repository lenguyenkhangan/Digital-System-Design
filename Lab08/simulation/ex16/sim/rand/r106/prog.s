addi x1, x0, 40
addi x2, x0, 11
addi x3, x0, -48
addi x4, x0, 21
addi x5, x0, 17
addi x6, x0, 10
sw x1, 0(x0)
sw x3, 4(x0)
sw x1, 8(x0)
sw x2, 12(x0)
sw x4, 16(x0)
sw x3, 20(x0)
sw x4, 24(x0)
sw x4, 28(x0)
lw x3, 28(x0)
sub x4, x6, x2
and x4, x3, x1
add x2, x2, x4
sub x6, x3, x1
sw x6, 16(x0)
lw x4, 12(x0)
sub x2, x4, x2
sub x3, x5, x5
jal x5, L0
addi x6, x0, 111
L0:
jal x4, L1
addi x2, x0, 111
L1:
lw x2, 20(x0)
sub x6, x4, x6
slt x1, x6, x3
slti x6, x1, 62
andi x2, x5, -40
lw x1, 16(x0)
add x2, x6, x1
addi x3, x6, 20
sw x5, 12(x0)
add x3, x1, x3
addi x3, x6, 19
slt x2, x6, x6
and x3, x1, x1
ori x1, x1, 42
sw x2, 28(x0)
or x3, x5, x3
beq x4, x3, L2
addi x1, x5, 0
L2:
and x5, x4, x4
sw x6, 12(x0)
and x3, x5, x1
or x2, x1, x5
slti x5, x2, -33
slt x5, x6, x1
slti x5, x5, -42
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
