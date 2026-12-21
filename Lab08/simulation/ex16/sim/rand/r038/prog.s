addi x1, x0, 31
addi x2, x0, 3
addi x3, x0, 4
addi x4, x0, 46
addi x5, x0, 42
addi x6, x0, -37
sw x1, 0(x0)
sw x3, 4(x0)
sw x6, 8(x0)
sw x4, 12(x0)
sw x3, 16(x0)
sw x1, 20(x0)
sw x5, 24(x0)
sw x6, 28(x0)
and x3, x3, x3
lw x3, 24(x0)
or x5, x1, x5
or x5, x2, x1
slt x5, x6, x5
add x4, x1, x3
lw x4, 24(x0)
or x2, x3, x4
slti x6, x3, 3
lw x2, 4(x0)
and x6, x5, x2
lw x1, 12(x0)
sw x6, 20(x0)
beq x1, x2, L0
addi x2, x6, 5
L0:
beq x2, x5, L1
addi x1, x5, 5
addi x1, x2, 3
L1:
and x5, x5, x6
add x3, x6, x3
sw x5, 12(x0)
add x2, x4, x2
addi x6, x2, -40
slti x1, x5, 34
and x6, x1, x4
jal x3, L2
addi x2, x0, 111
L2:
slt x5, x6, x1
lw x5, 0(x0)
lw x2, 16(x0)
and x2, x5, x1
or x4, x1, x5
andi x2, x6, 26
and x2, x5, x5
add x1, x6, x1
beq x4, x3, L3
addi x3, x3, 4
L3:
slt x4, x4, x6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
