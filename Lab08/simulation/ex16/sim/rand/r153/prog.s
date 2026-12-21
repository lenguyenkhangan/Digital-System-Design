addi x1, x0, 12
addi x2, x0, -41
addi x3, x0, -46
addi x4, x0, -17
addi x5, x0, 40
addi x6, x0, 3
sw x5, 0(x0)
sw x5, 4(x0)
sw x5, 8(x0)
sw x5, 12(x0)
sw x3, 16(x0)
sw x4, 20(x0)
sw x2, 24(x0)
sw x5, 28(x0)
andi x6, x5, -7
addi x6, x5, 0
sw x3, 0(x0)
sub x4, x6, x4
or x2, x5, x2
andi x6, x1, 34
and x5, x3, x6
andi x5, x1, 54
andi x4, x5, 48
ori x4, x2, 34
ori x6, x5, -64
lw x1, 0(x0)
lw x5, 28(x0)
ori x5, x2, -33
beq x5, x2, L0
addi x5, x5, -7
addi x3, x6, -6
L0:
and x6, x4, x1
jal x2, L1
addi x3, x0, 111
L1:
sw x6, 0(x0)
and x5, x1, x2
ori x2, x2, -57
add x4, x6, x2
and x5, x5, x4
sw x4, 12(x0)
sw x1, 24(x0)
jal x6, L2
addi x2, x0, 111
L2:
lw x2, 8(x0)
andi x1, x4, -37
beq x5, x5, L3
addi x2, x3, 7
addi x4, x6, -4
L3:
lw x3, 0(x0)
sw x4, 8(x0)
add x4, x1, x2
beq x5, x5, L4
addi x1, x1, -2
addi x2, x5, 7
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
