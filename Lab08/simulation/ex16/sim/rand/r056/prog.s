addi x1, x0, 21
addi x2, x0, -49
addi x3, x0, 10
addi x4, x0, 33
addi x5, x0, 16
addi x6, x0, -12
sw x5, 0(x0)
sw x4, 4(x0)
sw x6, 8(x0)
sw x2, 12(x0)
sw x1, 16(x0)
sw x3, 20(x0)
sw x5, 24(x0)
sw x1, 28(x0)
add x3, x5, x2
sw x5, 8(x0)
sub x1, x2, x4
sub x5, x2, x5
addi x6, x4, -10
andi x2, x2, 63
lw x3, 0(x0)
addi x1, x5, -39
lw x4, 28(x0)
sw x4, 28(x0)
lw x6, 20(x0)
sw x1, 12(x0)
add x5, x3, x4
beq x5, x3, L0
addi x2, x5, -7
addi x1, x5, 0
L0:
lw x4, 0(x0)
ori x6, x6, -9
sub x6, x6, x4
beq x5, x5, L1
addi x2, x5, -9
addi x1, x1, 6
L1:
and x5, x2, x1
sw x5, 4(x0)
jal x2, L2
addi x5, x0, 111
L2:
sub x3, x2, x5
jal x2, L3
addi x4, x0, 111
L3:
lw x4, 12(x0)
sw x5, 4(x0)
beq x1, x1, L4
addi x4, x5, 0
addi x5, x2, 9
L4:
lw x6, 24(x0)
sw x5, 28(x0)
or x4, x1, x3
slti x1, x4, 28
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
