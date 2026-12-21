addi x1, x0, 23
addi x2, x0, -40
addi x3, x0, 12
addi x4, x0, 47
addi x5, x0, -17
addi x6, x0, -46
sw x1, 0(x0)
sw x2, 4(x0)
sw x6, 8(x0)
sw x5, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x3, 24(x0)
sw x3, 28(x0)
sw x2, 24(x0)
beq x6, x1, L0
L0:
addi x6, x6, 44
and x1, x3, x4
ori x1, x2, -40
jal x3, L1
addi x4, x0, 111
L1:
beq x5, x5, L2
addi x6, x5, -9
addi x6, x3, -2
L2:
lw x3, 4(x0)
add x6, x5, x2
lw x3, 12(x0)
sub x2, x2, x5
sw x1, 12(x0)
sw x3, 16(x0)
sub x5, x4, x3
lw x4, 24(x0)
andi x4, x1, -42
beq x4, x4, L3
addi x1, x5, 4
L3:
andi x6, x4, 4
addi x6, x2, -33
slt x3, x2, x3
slti x5, x3, 60
or x4, x6, x4
or x4, x4, x3
or x6, x2, x5
lw x3, 24(x0)
jal x5, L4
addi x1, x0, 111
L4:
lw x1, 4(x0)
lw x3, 0(x0)
beq x3, x5, L5
L5:
slti x5, x4, -5
sub x3, x2, x6
lw x2, 4(x0)
lw x1, 28(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
