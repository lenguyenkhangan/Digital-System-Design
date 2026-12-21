addi x1, x0, -32
addi x2, x0, 8
addi x3, x0, 8
addi x4, x0, 48
addi x5, x0, -28
addi x6, x0, 40
sw x4, 0(x0)
sw x6, 4(x0)
sw x3, 8(x0)
sw x4, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
sub x4, x3, x1
sub x3, x2, x2
or x3, x3, x6
jal x5, L0
addi x3, x0, 111
L0:
beq x2, x6, L1
addi x1, x2, -9
addi x5, x4, -5
L1:
sw x2, 8(x0)
sw x4, 24(x0)
sub x5, x1, x5
lw x5, 20(x0)
slti x3, x5, 38
sw x6, 24(x0)
slt x6, x6, x4
sw x2, 0(x0)
lw x3, 16(x0)
lw x1, 12(x0)
beq x5, x2, L2
addi x6, x6, 9
addi x3, x3, 5
L2:
slt x1, x4, x2
or x5, x2, x1
lw x1, 8(x0)
lw x6, 0(x0)
lw x2, 0(x0)
jal x1, L3
addi x2, x0, 111
L3:
add x1, x1, x3
lw x6, 24(x0)
andi x3, x6, 0
ori x2, x4, 38
sw x2, 12(x0)
jal x3, L4
addi x3, x0, 111
L4:
sub x1, x5, x3
ori x6, x1, -59
beq x3, x3, L5
addi x4, x1, -4
addi x1, x1, 2
L5:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
