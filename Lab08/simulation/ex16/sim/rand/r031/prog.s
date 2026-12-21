addi x1, x0, -49
addi x2, x0, 10
addi x3, x0, -36
addi x4, x0, 47
addi x5, x0, 0
addi x6, x0, -32
sw x6, 0(x0)
sw x1, 4(x0)
sw x2, 8(x0)
sw x1, 12(x0)
sw x5, 16(x0)
sw x2, 20(x0)
sw x6, 24(x0)
sw x2, 28(x0)
add x6, x1, x6
slt x5, x6, x4
addi x5, x1, 39
and x2, x3, x4
andi x2, x2, 42
andi x5, x1, 27
add x2, x4, x1
lw x4, 12(x0)
sw x2, 20(x0)
lw x2, 16(x0)
or x3, x5, x4
lw x3, 4(x0)
sw x5, 16(x0)
and x2, x1, x5
lw x1, 16(x0)
beq x2, x1, L0
addi x2, x3, 5
L0:
addi x1, x5, 4
sub x6, x1, x2
add x6, x2, x4
slti x5, x3, -55
beq x2, x6, L1
addi x6, x4, -9
addi x3, x4, 6
L1:
slt x1, x1, x4
add x2, x1, x2
andi x5, x1, -15
beq x6, x2, L2
addi x4, x5, 7
addi x5, x6, 7
L2:
slti x5, x2, 14
lw x4, 20(x0)
and x3, x6, x2
lw x5, 4(x0)
lw x2, 24(x0)
beq x4, x6, L3
addi x5, x5, -2
L3:
beq x6, x1, L4
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
