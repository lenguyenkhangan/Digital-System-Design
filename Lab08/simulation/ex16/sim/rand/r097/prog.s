addi x1, x0, -26
addi x2, x0, 4
addi x3, x0, -3
addi x4, x0, -44
addi x5, x0, 23
addi x6, x0, -48
sw x5, 0(x0)
sw x1, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x3, 20(x0)
sw x1, 24(x0)
sw x1, 28(x0)
lw x4, 20(x0)
or x3, x2, x3
andi x2, x1, -48
sw x1, 16(x0)
beq x1, x6, L0
L0:
andi x2, x2, -14
add x6, x5, x2
add x1, x2, x4
addi x5, x4, 48
lw x1, 0(x0)
sw x6, 12(x0)
slti x4, x3, -33
lw x3, 20(x0)
beq x2, x2, L1
addi x3, x1, 7
L1:
addi x5, x6, -11
sw x5, 28(x0)
sub x3, x5, x1
ori x5, x1, 39
beq x6, x1, L2
addi x5, x2, 3
addi x5, x1, -5
L2:
addi x5, x6, -31
or x4, x2, x1
sw x2, 0(x0)
beq x3, x2, L3
addi x3, x5, -7
addi x5, x4, -1
L3:
and x1, x3, x5
lw x1, 8(x0)
andi x6, x3, 0
sub x6, x1, x2
or x1, x4, x4
slti x5, x4, 49
beq x4, x4, L4
addi x5, x5, -2
L4:
sw x2, 28(x0)
andi x4, x2, -11
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
