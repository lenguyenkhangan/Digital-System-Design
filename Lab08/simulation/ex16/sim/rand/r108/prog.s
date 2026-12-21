addi x1, x0, -34
addi x2, x0, 41
addi x3, x0, -40
addi x4, x0, 34
addi x5, x0, -1
addi x6, x0, 43
sw x3, 0(x0)
sw x4, 4(x0)
sw x2, 8(x0)
sw x1, 12(x0)
sw x3, 16(x0)
sw x2, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
lw x3, 12(x0)
slt x5, x4, x1
slt x4, x2, x6
lw x1, 28(x0)
sub x6, x3, x6
add x4, x2, x1
andi x5, x1, 22
add x4, x6, x6
and x2, x2, x5
slti x1, x2, 61
add x5, x6, x2
lw x5, 8(x0)
and x1, x1, x6
or x6, x1, x4
or x3, x6, x5
or x5, x4, x1
andi x2, x2, 39
or x3, x1, x3
sub x1, x5, x2
jal x5, L0
addi x6, x0, 111
L0:
sw x3, 28(x0)
addi x4, x6, -23
sw x4, 0(x0)
jal x4, L1
addi x5, x0, 111
L1:
jal x1, L2
addi x1, x0, 111
L2:
lw x4, 4(x0)
addi x5, x6, 39
slti x5, x2, -36
add x4, x6, x1
addi x6, x4, -46
slt x6, x6, x1
sub x4, x1, x5
ori x5, x6, 52
and x1, x2, x4
beq x5, x4, L3
addi x3, x5, -8
L3:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
