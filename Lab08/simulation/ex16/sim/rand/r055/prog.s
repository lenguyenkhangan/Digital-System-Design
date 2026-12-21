addi x1, x0, -39
addi x2, x0, -25
addi x3, x0, -31
addi x4, x0, 44
addi x5, x0, -12
addi x6, x0, -40
sw x6, 0(x0)
sw x2, 4(x0)
sw x3, 8(x0)
sw x1, 12(x0)
sw x3, 16(x0)
sw x6, 20(x0)
sw x6, 24(x0)
sw x4, 28(x0)
ori x4, x5, 45
jal x3, L0
addi x1, x0, 111
L0:
jal x5, L1
addi x4, x0, 111
L1:
sw x2, 4(x0)
andi x6, x4, -12
addi x3, x3, 41
sub x3, x5, x2
andi x2, x2, 48
or x6, x2, x6
sw x6, 4(x0)
add x6, x1, x3
sw x3, 20(x0)
or x1, x5, x4
ori x1, x4, -33
or x4, x5, x4
andi x6, x3, 26
sw x3, 0(x0)
or x6, x6, x2
or x5, x3, x5
sub x4, x2, x6
and x2, x6, x6
addi x6, x4, -39
andi x3, x2, 41
jal x0, L2
addi x2, x0, 111
L2:
sw x6, 12(x0)
andi x5, x4, 44
or x4, x3, x1
add x5, x4, x3
add x2, x4, x2
and x5, x6, x1
lw x6, 4(x0)
addi x6, x2, 50
add x3, x4, x6
sw x2, 16(x0)
and x5, x5, x6
sw x1, 32(x0)
sw x2, 36(x0)
sw x3, 40(x0)
sw x4, 44(x0)
sw x5, 48(x0)
sw x6, 52(x0)
done: beq x0, x0, done
