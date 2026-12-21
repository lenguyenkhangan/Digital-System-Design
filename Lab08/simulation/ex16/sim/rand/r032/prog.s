addi x1, x0, -41
addi x2, x0, -23
addi x3, x0, -32
addi x4, x0, -12
addi x5, x0, 39
addi x6, x0, -20
sw x4, 0(x0)
sw x1, 4(x0)
sw x6, 8(x0)
sw x1, 12(x0)
sw x1, 16(x0)
sw x3, 20(x0)
sw x5, 24(x0)
sw x3, 28(x0)
sw x4, 20(x0)
lw x5, 0(x0)
slti x2, x3, -44
sub x1, x5, x1
ori x4, x1, -6
sub x3, x6, x4
addi x6, x3, -56
addi x2, x3, -2
lw x3, 4(x0)
sw x4, 8(x0)
lw x1, 16(x0)
add x3, x2, x4
slt x1, x4, x1
jal x4, L0
addi x4, x0, 111
L0:
jal x5, L1
addi x5, x0, 111
L1:
ori x2, x4, -15
sw x5, 20(x0)
lw x2, 0(x0)
andi x1, x1, 16
sw x4, 24(x0)
and x3, x4, x2
sub x6, x5, x2
sw x4, 20(x0)
add x1, x5, x2
slt x5, x6, x2
sw x1, 24(x0)
slt x6, x2, x2
addi x4, x6, 54
sw x5, 4(x0)
slt x1, x6, x1
add x6, x3, x6
add x2, x2, x5
and x1, x1, x2
sub x6, x5, x3
lw x1, 20(x0)
sub x5, x5, x1
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
