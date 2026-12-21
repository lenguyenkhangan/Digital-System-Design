addi x1, x0, -26
addi x2, x0, -2
addi x3, x0, 7
addi x4, x0, 39
addi x5, x0, -12
addi x6, x0, -24
sw x5, 0(x0)
sw x3, 4(x0)
sw x2, 8(x0)
sw x2, 12(x0)
sw x2, 16(x0)
sw x4, 20(x0)
sw x2, 24(x0)
sw x3, 28(x0)
lw x2, 28(x0)
sw x2, 12(x0)
and x3, x1, x6
beq x2, x3, L0
addi x4, x6, -5
addi x6, x3, 3
L0:
lw x1, 0(x0)
addi x6, x4, -57
lw x5, 0(x0)
add x6, x5, x4
add x2, x2, x3
sub x3, x2, x2
and x3, x3, x3
or x3, x4, x5
or x3, x5, x5
or x4, x3, x4
addi x6, x4, 37
sub x2, x6, x6
lw x1, 28(x0)
jal x0, L1
addi x1, x0, 111
L1:
slt x2, x3, x2
slti x3, x4, 33
andi x6, x3, -63
beq x6, x4, L2
addi x1, x1, 2
addi x4, x5, 4
L2:
sw x4, 28(x0)
addi x5, x4, 55
sub x6, x4, x2
add x3, x1, x6
sw x3, 20(x0)
sub x4, x1, x3
jal x2, L3
addi x5, x0, 111
L3:
lw x1, 4(x0)
beq x4, x5, L4
addi x6, x6, -4
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
