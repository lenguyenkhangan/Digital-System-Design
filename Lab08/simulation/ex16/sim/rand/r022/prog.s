addi x1, x0, -33
addi x2, x0, -19
addi x3, x0, -47
addi x4, x0, 28
addi x5, x0, 7
addi x6, x0, -27
sw x6, 0(x0)
sw x1, 4(x0)
sw x6, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x1, 20(x0)
sw x2, 24(x0)
sw x3, 28(x0)
jal x5, L0
addi x6, x0, 111
L0:
lw x4, 0(x0)
andi x3, x4, -36
ori x6, x5, 21
slt x4, x3, x6
sub x3, x6, x6
slti x3, x5, 0
andi x5, x4, 14
ori x4, x5, 46
sw x1, 4(x0)
jal x0, L1
addi x4, x0, 111
L1:
or x2, x5, x2
add x4, x2, x2
ori x3, x2, -16
andi x1, x5, -39
slt x4, x1, x2
andi x1, x4, 8
jal x6, L2
addi x1, x0, 111
L2:
lw x3, 16(x0)
beq x2, x5, L3
addi x6, x1, 1
L3:
or x6, x6, x5
lw x2, 12(x0)
and x1, x2, x5
ori x1, x2, -40
ori x5, x2, -34
lw x5, 12(x0)
sub x5, x1, x2
sw x1, 24(x0)
ori x2, x2, -48
beq x2, x2, L4
addi x3, x1, -9
addi x4, x2, -1
L4:
and x4, x6, x1
sw x6, 28(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
