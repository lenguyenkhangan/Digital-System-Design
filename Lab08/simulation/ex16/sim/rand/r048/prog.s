addi x1, x0, 20
addi x2, x0, -10
addi x3, x0, -34
addi x4, x0, 21
addi x5, x0, 41
addi x6, x0, 18
sw x3, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x6, 12(x0)
sw x4, 16(x0)
sw x2, 20(x0)
sw x2, 24(x0)
sw x6, 28(x0)
slt x6, x2, x2
andi x5, x2, -57
sub x1, x2, x4
jal x3, L0
addi x3, x0, 111
L0:
lw x1, 16(x0)
lw x5, 8(x0)
or x4, x2, x2
sw x1, 20(x0)
or x5, x3, x5
lw x1, 20(x0)
addi x6, x3, -62
sw x3, 0(x0)
sw x4, 28(x0)
andi x3, x2, 55
andi x6, x2, -7
or x3, x6, x5
slti x5, x4, -61
beq x3, x1, L1
addi x1, x1, -9
addi x6, x1, 1
L1:
or x1, x6, x5
addi x4, x1, 59
sub x1, x6, x5
beq x1, x4, L2
addi x4, x1, -1
addi x5, x1, 1
L2:
beq x6, x4, L3
L3:
lw x4, 0(x0)
add x2, x2, x5
sub x3, x3, x2
addi x4, x1, 35
sw x3, 8(x0)
sw x1, 4(x0)
sw x4, 20(x0)
slti x6, x3, -16
sub x6, x4, x4
andi x1, x2, 39
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
