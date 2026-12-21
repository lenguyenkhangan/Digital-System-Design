addi x1, x0, -33
addi x2, x0, 6
addi x3, x0, 21
addi x4, x0, -12
addi x5, x0, 11
addi x6, x0, 12
sw x4, 0(x0)
sw x2, 4(x0)
sw x4, 8(x0)
sw x3, 12(x0)
sw x5, 16(x0)
sw x6, 20(x0)
sw x4, 24(x0)
sw x2, 28(x0)
lw x1, 28(x0)
ori x5, x3, 42
and x2, x1, x6
beq x5, x1, L0
addi x6, x1, 2
L0:
sub x2, x6, x1
beq x2, x4, L1
L1:
beq x6, x2, L2
addi x4, x5, -4
L2:
jal x5, L3
addi x1, x0, 111
L3:
lw x5, 24(x0)
addi x4, x3, 57
beq x3, x2, L4
addi x4, x3, -7
L4:
beq x5, x4, L5
L5:
ori x2, x4, 14
and x1, x1, x5
or x4, x4, x2
slt x4, x4, x6
sw x5, 20(x0)
andi x3, x5, 43
slt x6, x2, x5
lw x3, 4(x0)
addi x1, x2, -25
and x6, x2, x5
and x2, x6, x6
and x2, x2, x4
addi x5, x6, -59
lw x2, 28(x0)
beq x3, x1, L6
L6:
sub x5, x4, x4
add x4, x4, x5
and x5, x2, x3
add x6, x2, x4
addi x4, x5, -43
add x2, x4, x3
jal x4, L7
addi x6, x0, 111
L7:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
