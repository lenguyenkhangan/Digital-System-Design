addi x1, x0, -7
addi x2, x0, 34
addi x3, x0, 3
addi x4, x0, 20
addi x5, x0, 48
addi x6, x0, 7
sw x1, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x1, 12(x0)
sw x1, 16(x0)
sw x2, 20(x0)
sw x3, 24(x0)
sw x5, 28(x0)
or x3, x1, x4
addi x4, x2, 27
lw x3, 4(x0)
jal x2, L0
addi x2, x0, 111
L0:
ori x6, x6, -49
sw x4, 16(x0)
jal x3, L1
addi x2, x0, 111
L1:
andi x4, x5, -33
sub x4, x5, x2
and x4, x2, x1
sub x3, x4, x5
sw x1, 24(x0)
sub x3, x1, x1
add x6, x4, x4
andi x5, x5, -19
sw x6, 0(x0)
add x6, x6, x1
or x5, x5, x5
beq x2, x2, L2
addi x5, x3, -7
addi x1, x2, 6
L2:
slt x5, x4, x2
or x4, x5, x5
sw x5, 20(x0)
ori x2, x2, -47
slt x4, x1, x5
add x4, x2, x6
and x1, x3, x6
beq x6, x4, L3
L3:
slt x5, x5, x3
or x5, x5, x6
jal x0, L4
addi x5, x0, 111
L4:
lw x6, 16(x0)
lw x6, 16(x0)
add x3, x1, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
