addi x1, x0, -41
addi x2, x0, 1
addi x3, x0, -45
addi x4, x0, 25
addi x5, x0, 25
addi x6, x0, -21
sw x6, 0(x0)
sw x5, 4(x0)
sw x2, 8(x0)
sw x5, 12(x0)
sw x5, 16(x0)
sw x1, 20(x0)
sw x1, 24(x0)
sw x1, 28(x0)
sw x1, 8(x0)
addi x3, x5, 37
jal x4, L0
addi x4, x0, 111
L0:
sw x6, 4(x0)
ori x3, x5, -25
and x3, x1, x5
ori x4, x2, 27
sw x5, 12(x0)
jal x6, L1
addi x3, x0, 111
L1:
slt x3, x1, x3
slt x5, x6, x5
sw x2, 4(x0)
slt x6, x3, x2
or x6, x2, x3
addi x1, x5, -14
sw x1, 24(x0)
ori x2, x2, 56
and x2, x4, x6
add x4, x1, x1
and x1, x4, x3
lw x6, 0(x0)
ori x3, x4, 11
ori x2, x1, 36
slt x1, x5, x6
ori x1, x6, 47
andi x1, x1, -60
add x3, x2, x6
or x5, x6, x6
slt x2, x5, x1
sub x6, x1, x4
or x3, x5, x2
jal x3, L2
addi x1, x0, 111
L2:
and x2, x3, x3
jal x6, L3
addi x6, x0, 111
L3:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
