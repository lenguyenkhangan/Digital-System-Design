addi x1, x0, -17
addi x2, x0, -13
addi x3, x0, 37
addi x4, x0, 37
addi x5, x0, -27
addi x6, x0, 33
sw x2, 0(x0)
sw x6, 4(x0)
sw x2, 8(x0)
sw x2, 12(x0)
sw x6, 16(x0)
sw x6, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
add x2, x6, x3
ori x6, x5, -27
or x3, x4, x6
beq x3, x2, L0
addi x5, x5, 4
L0:
lw x4, 4(x0)
or x5, x6, x3
slti x6, x2, -19
and x2, x5, x3
or x3, x5, x3
beq x4, x5, L1
L1:
andi x2, x6, -46
addi x6, x4, 44
beq x2, x2, L2
addi x6, x4, -1
L2:
and x4, x6, x3
sub x6, x3, x5
beq x5, x2, L3
addi x4, x2, -8
addi x5, x6, 9
L3:
and x5, x6, x5
slt x2, x2, x6
or x2, x2, x1
lw x5, 0(x0)
jal x5, L4
addi x1, x0, 111
L4:
and x3, x1, x4
beq x5, x6, L5
L5:
beq x3, x1, L6
L6:
slt x2, x4, x5
andi x4, x2, 11
sw x6, 8(x0)
lw x3, 12(x0)
sub x5, x2, x3
ori x4, x2, 44
add x4, x4, x1
sw x6, 16(x0)
and x4, x5, x4
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
