addi x1, x0, 13
addi x2, x0, 8
addi x3, x0, -39
addi x4, x0, -34
addi x5, x0, -2
addi x6, x0, -46
sw x1, 0(x0)
sw x6, 4(x0)
sw x2, 8(x0)
sw x2, 12(x0)
sw x2, 16(x0)
sw x3, 20(x0)
sw x1, 24(x0)
sw x1, 28(x0)
andi x3, x3, 57
sw x4, 8(x0)
and x1, x1, x4
and x6, x2, x5
andi x5, x3, -30
beq x4, x6, L0
addi x5, x2, 9
addi x2, x1, 2
L0:
addi x2, x6, -33
andi x5, x4, 5
jal x2, L1
addi x1, x0, 111
L1:
lw x5, 8(x0)
or x4, x3, x3
andi x5, x3, 12
slti x1, x5, 37
lw x1, 4(x0)
slti x4, x2, 4
addi x1, x5, 47
lw x5, 24(x0)
sub x4, x3, x4
add x1, x1, x6
jal x6, L2
addi x1, x0, 111
L2:
beq x4, x4, L3
L3:
lw x1, 12(x0)
beq x4, x6, L4
L4:
sw x5, 16(x0)
slti x5, x2, 45
andi x1, x3, 26
sw x5, 20(x0)
beq x6, x2, L5
addi x5, x6, 2
addi x5, x6, 6
L5:
ori x3, x4, -27
sub x2, x3, x6
or x4, x3, x2
andi x6, x6, 17
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
