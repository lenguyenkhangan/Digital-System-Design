addi x1, x0, -5
addi x2, x0, 23
addi x3, x0, -45
addi x4, x0, -5
addi x5, x0, 3
addi x6, x0, -43
sw x4, 0(x0)
sw x3, 4(x0)
sw x6, 8(x0)
sw x6, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x4, 24(x0)
sw x2, 28(x0)
add x6, x6, x3
sw x3, 20(x0)
sub x6, x6, x4
sw x4, 8(x0)
andi x2, x3, -10
addi x6, x4, -24
sw x4, 8(x0)
lw x5, 0(x0)
beq x4, x5, L0
addi x6, x6, 8
L0:
and x1, x5, x2
add x2, x6, x3
or x1, x4, x4
sw x1, 24(x0)
lw x6, 16(x0)
add x1, x3, x5
beq x6, x1, L1
addi x6, x2, 4
L1:
or x1, x5, x1
beq x6, x4, L2
addi x2, x6, 6
addi x6, x4, 0
L2:
slti x4, x4, 33
sub x5, x6, x1
beq x2, x5, L3
addi x4, x6, 8
L3:
sub x5, x2, x5
jal x6, L4
addi x1, x0, 111
L4:
slt x6, x3, x3
lw x2, 20(x0)
ori x1, x6, -33
add x2, x3, x5
add x3, x1, x2
lw x2, 20(x0)
addi x1, x6, -39
andi x2, x4, -33
slti x1, x1, -33
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
