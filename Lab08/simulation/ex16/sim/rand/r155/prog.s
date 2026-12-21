addi x1, x0, 24
addi x2, x0, 14
addi x3, x0, 19
addi x4, x0, -14
addi x5, x0, 37
addi x6, x0, 49
sw x4, 0(x0)
sw x5, 4(x0)
sw x5, 8(x0)
sw x4, 12(x0)
sw x5, 16(x0)
sw x3, 20(x0)
sw x2, 24(x0)
sw x6, 28(x0)
jal x0, L0
addi x5, x0, 111
L0:
add x2, x2, x6
sw x5, 12(x0)
add x6, x4, x2
addi x6, x2, 46
sw x1, 16(x0)
addi x4, x4, 60
sw x6, 24(x0)
or x3, x1, x4
sub x4, x6, x5
and x4, x4, x6
add x6, x5, x5
andi x4, x6, -59
beq x1, x3, L1
addi x3, x5, 3
L1:
sw x3, 16(x0)
or x2, x3, x4
addi x2, x5, 22
slti x4, x3, 63
sw x2, 0(x0)
lw x3, 28(x0)
jal x3, L2
addi x3, x0, 111
L2:
or x4, x4, x5
andi x4, x4, 28
ori x6, x1, -11
sw x2, 24(x0)
sw x1, 16(x0)
beq x3, x4, L3
addi x4, x3, -1
L3:
and x4, x2, x2
add x1, x5, x6
sw x5, 4(x0)
sub x3, x1, x1
add x4, x1, x4
jal x4, L4
addi x6, x0, 111
L4:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
