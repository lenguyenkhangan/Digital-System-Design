addi x1, x0, 7
addi x2, x0, 21
addi x3, x0, 49
addi x4, x0, 9
addi x5, x0, 7
addi x6, x0, 15
sw x5, 0(x0)
sw x2, 4(x0)
sw x2, 8(x0)
sw x5, 12(x0)
sw x4, 16(x0)
sw x6, 20(x0)
sw x5, 24(x0)
sw x2, 28(x0)
slt x3, x2, x1
sw x1, 24(x0)
jal x6, L0
addi x2, x0, 111
L0:
lw x5, 0(x0)
or x2, x5, x1
sub x5, x2, x5
lw x4, 4(x0)
addi x3, x4, 1
add x2, x5, x3
and x1, x4, x1
sub x1, x6, x1
or x1, x4, x4
ori x5, x6, 22
add x3, x1, x4
add x6, x1, x1
andi x4, x2, 50
slti x6, x2, -35
slt x2, x1, x3
or x1, x2, x2
jal x1, L1
addi x1, x0, 111
L1:
jal x1, L2
addi x5, x0, 111
L2:
add x3, x4, x1
add x5, x6, x2
lw x3, 8(x0)
jal x0, L3
addi x4, x0, 111
L3:
slt x2, x3, x2
slt x2, x2, x6
add x4, x4, x5
ori x1, x1, -3
lw x4, 28(x0)
sub x2, x6, x1
slt x5, x6, x5
add x2, x2, x6
add x4, x4, x2
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
