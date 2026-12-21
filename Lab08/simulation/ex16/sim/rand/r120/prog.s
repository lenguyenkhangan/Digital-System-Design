addi x1, x0, 15
addi x2, x0, -19
addi x3, x0, -26
addi x4, x0, 31
addi x5, x0, 43
addi x6, x0, 25
sw x6, 0(x0)
sw x4, 4(x0)
sw x1, 8(x0)
sw x3, 12(x0)
sw x2, 16(x0)
sw x2, 20(x0)
sw x3, 24(x0)
sw x6, 28(x0)
and x6, x2, x1
sub x3, x3, x3
or x5, x6, x1
add x2, x6, x1
slt x4, x4, x4
slti x4, x5, -42
and x4, x3, x6
lw x6, 8(x0)
and x5, x3, x4
or x4, x3, x3
and x5, x3, x1
ori x5, x2, 11
and x5, x1, x1
or x1, x2, x2
lw x1, 28(x0)
jal x5, L0
addi x2, x0, 111
L0:
or x3, x3, x2
sw x5, 8(x0)
add x2, x6, x4
ori x2, x4, 50
sw x6, 0(x0)
addi x4, x2, -64
ori x1, x4, 55
lw x6, 16(x0)
lw x2, 0(x0)
slt x1, x2, x5
lw x5, 4(x0)
sw x4, 4(x0)
and x3, x6, x4
sw x3, 16(x0)
lw x3, 20(x0)
slt x1, x4, x3
and x3, x2, x5
sub x3, x1, x4
sw x5, 0(x0)
sw x6, 0(x0)
sw x1, 16(x0)
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
