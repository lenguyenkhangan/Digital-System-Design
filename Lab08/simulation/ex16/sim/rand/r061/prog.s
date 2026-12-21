addi x1, x0, 13
addi x2, x0, -27
addi x3, x0, 21
addi x4, x0, -23
addi x5, x0, -9
addi x6, x0, -13
sw x3, 0(x0)
sw x6, 4(x0)
sw x1, 8(x0)
sw x4, 12(x0)
sw x3, 16(x0)
sw x3, 20(x0)
sw x1, 24(x0)
sw x4, 28(x0)
addi x2, x3, -41
lw x3, 8(x0)
and x4, x3, x3
andi x3, x5, 2
addi x2, x2, 30
ori x5, x4, -63
addi x1, x4, 36
and x5, x3, x5
or x4, x3, x4
add x1, x4, x4
beq x6, x4, L0
addi x4, x1, 2
addi x6, x2, 2
L0:
sw x4, 28(x0)
sub x1, x6, x2
sub x1, x6, x4
lw x3, 24(x0)
sub x1, x3, x2
and x4, x4, x2
beq x5, x3, L1
L1:
beq x2, x2, L2
addi x1, x2, -4
L2:
slti x1, x4, -5
slti x6, x6, -47
sw x6, 20(x0)
sw x5, 8(x0)
lw x5, 0(x0)
ori x4, x3, 56
lw x2, 8(x0)
lw x3, 8(x0)
sub x5, x4, x1
ori x2, x4, 50
add x6, x5, x3
lw x5, 12(x0)
and x6, x4, x2
lw x1, 8(x0)
lw x5, 4(x0)
ori x5, x1, -27
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
