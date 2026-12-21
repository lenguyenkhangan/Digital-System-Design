addi x1, x0, -41
addi x2, x0, -11
addi x3, x0, 5
addi x4, x0, -19
addi x5, x0, 50
addi x6, x0, 7
sw x3, 0(x0)
sw x3, 4(x0)
sw x5, 8(x0)
sw x1, 12(x0)
sw x6, 16(x0)
sw x4, 20(x0)
sw x2, 24(x0)
sw x4, 28(x0)
ori x6, x1, -22
addi x6, x4, -36
sw x1, 0(x0)
lw x6, 12(x0)
lw x5, 12(x0)
and x2, x3, x6
sw x3, 4(x0)
ori x1, x5, 57
lw x1, 4(x0)
lw x5, 28(x0)
sw x2, 8(x0)
and x3, x3, x1
slti x3, x5, 22
and x5, x6, x2
and x1, x3, x1
sw x1, 8(x0)
sw x6, 8(x0)
sw x4, 4(x0)
andi x3, x6, -47
jal x1, L0
addi x2, x0, 111
L0:
jal x5, L1
addi x1, x0, 111
L1:
sw x2, 16(x0)
andi x3, x2, -10
lw x5, 0(x0)
sw x1, 8(x0)
slti x3, x6, 42
sw x3, 20(x0)
add x3, x3, x1
ori x4, x5, -40
slt x2, x6, x4
or x5, x2, x5
and x1, x4, x1
lw x6, 8(x0)
beq x3, x6, L2
addi x2, x3, -5
addi x3, x3, -7
L2:
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
