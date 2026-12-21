addi x1, x0, -20
addi x2, x0, -12
addi x3, x0, -37
addi x4, x0, 42
addi x5, x0, 0
addi x6, x0, 11
sw x2, 0(x0)
sw x1, 4(x0)
sw x1, 8(x0)
sw x1, 12(x0)
sw x4, 16(x0)
sw x5, 20(x0)
sw x3, 24(x0)
sw x1, 28(x0)
sub x5, x3, x3
sw x1, 16(x0)
sw x3, 16(x0)
lw x6, 20(x0)
lw x5, 12(x0)
addi x1, x5, 10
slti x3, x5, 44
andi x4, x4, 14
or x1, x1, x1
lw x3, 28(x0)
lw x2, 4(x0)
slti x2, x6, 6
and x4, x6, x5
lw x2, 0(x0)
lw x3, 12(x0)
add x2, x3, x4
and x6, x1, x3
or x3, x3, x2
beq x6, x1, L0
addi x5, x2, 5
L0:
sub x3, x4, x5
or x1, x3, x1
add x3, x3, x5
addi x2, x4, -49
sub x6, x2, x5
lw x5, 12(x0)
and x1, x1, x5
sw x2, 28(x0)
add x4, x4, x4
or x4, x2, x6
sw x1, 0(x0)
sub x2, x5, x2
addi x3, x2, 16
addi x5, x4, 62
sub x4, x2, x5
and x6, x4, x6
sw x6, 16(x0)
and x4, x4, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
