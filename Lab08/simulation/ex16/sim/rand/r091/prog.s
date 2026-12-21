addi x1, x0, -40
addi x2, x0, 25
addi x3, x0, -28
addi x4, x0, 37
addi x5, x0, 36
addi x6, x0, -30
sw x4, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x4, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x3, 24(x0)
sw x2, 28(x0)
sub x3, x4, x2
or x1, x1, x6
lw x6, 20(x0)
or x6, x6, x5
and x2, x4, x6
lw x5, 0(x0)
andi x1, x4, -14
and x5, x4, x4
slti x3, x2, 23
ori x5, x2, 49
sw x4, 8(x0)
lw x6, 16(x0)
slt x5, x5, x2
slt x1, x1, x3
add x6, x5, x4
beq x3, x2, L0
addi x3, x1, 4
L0:
sw x2, 24(x0)
ori x2, x4, 14
add x2, x1, x2
lw x5, 4(x0)
ori x3, x4, 59
jal x6, L1
addi x3, x0, 111
L1:
lw x2, 0(x0)
lw x6, 8(x0)
beq x5, x4, L2
addi x3, x4, 8
L2:
jal x1, L3
addi x2, x0, 111
L3:
beq x1, x5, L4
addi x2, x2, 1
L4:
add x5, x6, x5
ori x5, x3, 7
and x6, x4, x1
sub x3, x2, x6
add x5, x5, x2
add x2, x4, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
