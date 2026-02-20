# Name of the programmer -- Tayyaba
# R_type.asm-- A program that uses an R type Instruction
# Registers used:
# $t0 -used to hold the number.
# $t1 -used to hold the number.
# $t2 -used to hold the result of and instruction.
# $v0 -syscall parameter and return value.

.text
main:
li $t0,1 #load $t0 with 1
li $t1,3 #load $t1 with 3
and $t2,$t1,$t0 #performing and operation

li $v0,10
syscall
