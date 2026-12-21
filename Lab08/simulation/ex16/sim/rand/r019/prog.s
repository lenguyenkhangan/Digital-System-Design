addi x1, x0, 36
addi x2, x0, -45
addi x3, x0, 50
addi x4, x0, 16
addi x5, x0, -35
addi x6, x0, 15
sw x2, 0(x0)
sw x4, 4(x0)
sw x3, 8(x0)
sw x5, 12(x0)
sw x3, 16(x0)
sw x5, 20(x0)
sw x2, 24(x0)
sw x5, 28(x0)
and x3, x4, x3
sw x1, 12(x0)
beq x1, x5, L0
addi x4, x6, -7
L0:
sw x1, 24(x0)
sw x6, 16(x0)
slti x5, x2, -5
sw x1, 12(x0)
or x2, x2, x6
or x6, x4, x1
beq x1, x5, L1
addi x5, x4, 2
L1:
andi x5, x2, -41
and x4, x4, x1
beq x3, x4, L2
addi x3, x6, -4
L2:
addi x3, x3, -45
or x6, x4, x1
add x5, x4, x6
add x6, x3, x1
add x4, x3, x4
or x4, x6, x1
lw x6, 24(x0)
lw x3, 20(x0)
jal x3, L3
addi x1, x0, 111
L3:
add x3, x6, x2
sub x5, x4, x5
jal x6, L4
addi x6, x0, 111
L4:
lw x3, 16(x0)
lw x5, 0(x0)
beq x2, x1, L5
addi x1, x5, 9
L5:
beq x6, x4, L6
addi x4, x6, 1
addi x3, x3, -4
L6:
slti x3, x6, 41
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
