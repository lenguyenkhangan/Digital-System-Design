addi x1, x0, 40
addi x2, x0, 2
addi x3, x0, 41
addi x4, x0, 30
addi x5, x0, 42
addi x6, x0, -24
sw x3, 0(x0)
sw x3, 4(x0)
sw x3, 8(x0)
sw x5, 12(x0)
sw x1, 16(x0)
sw x4, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
and x1, x4, x6
lw x5, 4(x0)
sub x3, x2, x6
slt x4, x1, x3
andi x3, x6, 55
slt x1, x3, x5
slti x4, x6, 41
add x5, x6, x2
lw x6, 0(x0)
sub x6, x4, x2
or x6, x5, x1
or x6, x4, x1
lw x3, 4(x0)
beq x5, x3, L0
addi x5, x1, -6
addi x1, x5, 6
L0:
jal x4, L1
addi x3, x0, 111
L1:
slt x3, x1, x6
slti x1, x6, 12
ori x1, x2, 32
lw x4, 28(x0)
add x6, x4, x6
add x1, x5, x1
jal x6, L2
addi x2, x0, 111
L2:
lw x2, 4(x0)
andi x2, x5, -1
lw x1, 8(x0)
sub x2, x1, x2
ori x2, x5, 27
addi x2, x1, -6
sub x3, x4, x2
ori x4, x3, 1
add x4, x4, x2
and x5, x3, x2
add x3, x4, x2
lw x6, 0(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
