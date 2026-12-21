addi x1, x0, 23
addi x2, x0, -28
addi x3, x0, -42
addi x4, x0, -20
addi x5, x0, 9
addi x6, x0, -11
sw x6, 0(x0)
sw x3, 4(x0)
sw x2, 8(x0)
sw x5, 12(x0)
sw x2, 16(x0)
sw x2, 20(x0)
sw x1, 24(x0)
sw x3, 28(x0)
jal x4, L0
addi x4, x0, 111
L0:
andi x3, x5, -10
lw x3, 0(x0)
lw x3, 28(x0)
beq x3, x3, L1
addi x4, x2, -1
addi x2, x2, -9
L1:
andi x5, x2, -1
or x6, x3, x4
jal x0, L2
addi x2, x0, 111
L2:
or x4, x5, x6
slt x4, x1, x3
sw x1, 0(x0)
lw x4, 12(x0)
lw x3, 8(x0)
jal x3, L3
addi x1, x0, 111
L3:
jal x3, L4
addi x1, x0, 111
L4:
ori x1, x4, 39
sub x2, x5, x6
or x6, x1, x6
sub x4, x4, x3
add x2, x6, x3
sw x3, 0(x0)
and x6, x6, x5
and x4, x6, x5
lw x4, 16(x0)
and x6, x4, x5
addi x3, x4, -4
lw x3, 8(x0)
andi x6, x3, 40
lw x3, 24(x0)
addi x5, x3, 29
lw x6, 16(x0)
and x6, x1, x4
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
