addi x1, x0, -22
addi x2, x0, -40
addi x3, x0, 33
addi x4, x0, 8
addi x5, x0, -48
addi x6, x0, -33
sw x3, 0(x0)
sw x6, 4(x0)
sw x1, 8(x0)
sw x6, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x4, 24(x0)
sw x4, 28(x0)
ori x5, x3, -19
jal x3, L0
addi x6, x0, 111
L0:
add x3, x3, x1
add x1, x5, x5
slt x1, x6, x5
or x3, x5, x2
slt x1, x4, x3
slti x3, x5, 14
slti x2, x1, 51
ori x6, x6, 26
sub x2, x4, x5
slt x4, x2, x5
ori x6, x6, -52
and x1, x3, x6
slti x6, x1, -45
or x4, x1, x4
and x6, x3, x5
add x6, x1, x3
or x6, x6, x1
slt x2, x2, x4
or x1, x6, x3
lw x3, 4(x0)
jal x1, L1
addi x3, x0, 111
L1:
sw x3, 24(x0)
sub x5, x6, x6
sub x1, x1, x3
add x2, x2, x2
sw x5, 16(x0)
or x2, x2, x6
lw x6, 8(x0)
add x6, x4, x6
andi x2, x2, 47
or x6, x2, x3
andi x5, x4, -23
andi x5, x5, -61
lw x3, 28(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
