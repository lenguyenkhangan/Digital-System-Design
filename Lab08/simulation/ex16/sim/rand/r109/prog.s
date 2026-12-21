addi x1, x0, -15
addi x2, x0, -21
addi x3, x0, 8
addi x4, x0, 7
addi x5, x0, 20
addi x6, x0, -43
sw x1, 0(x0)
sw x2, 4(x0)
sw x5, 8(x0)
sw x4, 12(x0)
sw x3, 16(x0)
sw x5, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
sw x3, 24(x0)
sw x6, 20(x0)
and x2, x6, x1
lw x2, 8(x0)
jal x2, L0
addi x4, x0, 111
L0:
add x2, x1, x6
add x4, x6, x4
jal x0, L1
addi x4, x0, 111
L1:
addi x6, x1, 4
addi x5, x6, -49
ori x4, x3, 37
or x3, x4, x1
beq x3, x5, L2
L2:
addi x5, x6, 22
and x5, x2, x1
beq x5, x2, L3
addi x2, x3, -5
L3:
or x4, x4, x5
slti x1, x6, -47
sub x1, x2, x6
andi x6, x1, -62
lw x2, 8(x0)
or x2, x1, x4
lw x2, 16(x0)
add x1, x1, x3
slt x4, x2, x6
and x6, x6, x2
add x3, x3, x6
lw x6, 12(x0)
sw x1, 0(x0)
or x3, x6, x2
lw x1, 16(x0)
lw x5, 8(x0)
lw x3, 0(x0)
sw x5, 0(x0)
slt x3, x6, x5
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
