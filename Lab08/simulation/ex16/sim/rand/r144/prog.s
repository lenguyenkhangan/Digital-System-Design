addi x1, x0, 7
addi x2, x0, -46
addi x3, x0, 8
addi x4, x0, -40
addi x5, x0, 42
addi x6, x0, -29
sw x4, 0(x0)
sw x1, 4(x0)
sw x6, 8(x0)
sw x4, 12(x0)
sw x4, 16(x0)
sw x5, 20(x0)
sw x2, 24(x0)
sw x4, 28(x0)
lw x2, 28(x0)
sub x2, x5, x3
lw x3, 4(x0)
slti x2, x5, -42
andi x6, x5, 37
or x2, x3, x1
and x1, x3, x3
slti x2, x6, -64
or x4, x2, x2
sw x5, 28(x0)
slt x5, x2, x5
slti x5, x4, -33
lw x5, 28(x0)
ori x1, x6, -27
sw x3, 8(x0)
add x4, x4, x1
sw x5, 28(x0)
slti x1, x4, 10
sub x2, x2, x1
add x5, x5, x2
beq x1, x4, L0
addi x4, x2, -9
L0:
sw x2, 28(x0)
sw x2, 12(x0)
andi x3, x3, -6
lw x6, 28(x0)
or x6, x6, x1
lw x6, 0(x0)
andi x3, x4, -63
beq x5, x5, L1
L1:
sub x3, x5, x2
sub x2, x5, x5
beq x1, x2, L2
L2:
or x6, x4, x2
lw x1, 20(x0)
beq x6, x5, L3
L3:
and x6, x1, x2
andi x2, x6, -23
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
