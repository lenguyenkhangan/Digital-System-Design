addi x1, x0, -20
addi x2, x0, -27
addi x3, x0, -29
addi x4, x0, -24
addi x5, x0, 1
addi x6, x0, -30
sw x5, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x1, 12(x0)
sw x6, 16(x0)
sw x5, 20(x0)
sw x5, 24(x0)
sw x3, 28(x0)
and x6, x1, x2
slti x2, x4, 42
sub x6, x4, x6
slti x6, x2, 35
beq x3, x1, L0
addi x1, x5, -9
addi x1, x2, 1
L0:
and x6, x3, x3
sub x3, x2, x6
beq x3, x3, L1
addi x1, x5, 5
addi x3, x1, -1
L1:
andi x1, x6, -52
ori x4, x6, 35
or x3, x2, x5
and x4, x6, x3
or x2, x3, x5
or x6, x6, x6
slt x5, x5, x6
or x3, x1, x3
lw x5, 20(x0)
jal x3, L2
addi x1, x0, 111
L2:
lw x5, 20(x0)
beq x5, x5, L3
addi x5, x3, -9
L3:
and x6, x3, x4
addi x1, x2, 46
andi x2, x1, 45
add x4, x5, x5
sub x3, x2, x2
andi x5, x1, 38
lw x2, 28(x0)
slt x2, x6, x6
addi x4, x5, 24
addi x1, x4, 63
beq x5, x3, L4
addi x1, x5, -9
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
