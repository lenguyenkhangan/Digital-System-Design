addi x1, x0, -48
addi x2, x0, -43
addi x3, x0, 41
addi x4, x0, 5
addi x5, x0, -41
addi x6, x0, 13
sw x2, 0(x0)
sw x2, 4(x0)
sw x4, 8(x0)
sw x6, 12(x0)
sw x3, 16(x0)
sw x5, 20(x0)
sw x4, 24(x0)
sw x1, 28(x0)
sub x6, x4, x6
lw x4, 24(x0)
jal x1, L0
addi x4, x0, 111
L0:
lw x4, 16(x0)
lw x5, 8(x0)
add x5, x5, x2
and x2, x6, x4
add x5, x6, x3
sw x5, 12(x0)
sw x5, 8(x0)
andi x6, x6, -11
slt x1, x4, x2
and x2, x4, x2
or x1, x1, x4
jal x1, L1
addi x3, x0, 111
L1:
sw x3, 12(x0)
add x4, x6, x5
and x3, x2, x3
sw x2, 8(x0)
add x1, x5, x3
and x4, x6, x4
sub x5, x6, x6
slt x4, x1, x6
beq x1, x4, L2
addi x6, x2, -6
addi x5, x1, -8
L2:
sub x2, x6, x1
jal x5, L3
addi x2, x0, 111
L3:
or x2, x1, x6
or x5, x5, x6
or x2, x4, x1
jal x6, L4
addi x4, x0, 111
L4:
sw x6, 16(x0)
addi x2, x4, 46
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
