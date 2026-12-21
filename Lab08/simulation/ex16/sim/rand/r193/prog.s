addi x1, x0, 21
addi x2, x0, 9
addi x3, x0, 47
addi x4, x0, -28
addi x5, x0, -12
addi x6, x0, 21
sw x3, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x1, 12(x0)
sw x3, 16(x0)
sw x2, 20(x0)
sw x4, 24(x0)
sw x5, 28(x0)
lw x6, 12(x0)
sw x5, 16(x0)
lw x5, 12(x0)
jal x2, L0
addi x3, x0, 111
L0:
beq x6, x3, L1
L1:
ori x5, x6, 34
sw x6, 12(x0)
and x1, x3, x1
or x6, x6, x3
slti x4, x2, -59
sw x4, 8(x0)
slt x5, x4, x6
sw x3, 12(x0)
andi x1, x6, -21
addi x4, x2, -10
add x4, x5, x1
slt x4, x6, x4
lw x5, 8(x0)
slt x3, x5, x3
jal x6, L2
addi x6, x0, 111
L2:
ori x1, x1, -50
slti x6, x1, -14
add x4, x3, x3
slti x5, x1, 5
sw x3, 16(x0)
or x4, x4, x5
slt x2, x5, x6
sub x2, x4, x5
beq x4, x3, L3
addi x2, x6, -4
L3:
slti x5, x1, -33
addi x3, x2, -27
add x1, x6, x3
lw x1, 24(x0)
lw x6, 20(x0)
beq x6, x5, L4
addi x3, x2, 1
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
