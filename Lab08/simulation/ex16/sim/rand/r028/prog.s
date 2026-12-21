addi x1, x0, -36
addi x2, x0, 45
addi x3, x0, -34
addi x4, x0, 19
addi x5, x0, 26
addi x6, x0, 41
sw x2, 0(x0)
sw x2, 4(x0)
sw x2, 8(x0)
sw x6, 12(x0)
sw x4, 16(x0)
sw x4, 20(x0)
sw x2, 24(x0)
sw x2, 28(x0)
sub x2, x2, x5
add x4, x2, x1
andi x3, x6, 5
lw x6, 12(x0)
and x3, x6, x6
add x5, x3, x6
addi x2, x2, -56
slti x4, x3, 1
sw x6, 8(x0)
slt x3, x5, x2
addi x1, x2, 18
or x6, x4, x1
sw x4, 12(x0)
andi x4, x5, 42
sub x3, x4, x2
jal x6, L0
addi x5, x0, 111
L0:
slt x2, x6, x5
beq x4, x3, L1
addi x3, x1, -2
addi x4, x2, 8
L1:
and x2, x1, x6
beq x6, x4, L2
L2:
add x2, x2, x5
slti x3, x5, 38
sw x3, 12(x0)
sw x5, 20(x0)
slti x3, x1, 10
add x4, x2, x6
slti x1, x2, -13
or x2, x5, x5
jal x1, L3
addi x1, x0, 111
L3:
beq x1, x1, L4
addi x3, x4, 1
addi x3, x4, 2
L4:
slt x1, x3, x6
sw x3, 4(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
