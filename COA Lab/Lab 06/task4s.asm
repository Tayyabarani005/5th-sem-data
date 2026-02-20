# Name of the programmer -- Tayyaba
# R_type.asm-- A program that uses an R type Instruction
# Registers used:
# $f0 -used to hold the number.
# $f1 -used to hold the number.
# $f2 -used to hold the result of and instruction.
# $v0 -syscall parameter and return value.

.text
main:
li.s $f0,1 #load $t0 with 1
li.s $f1,3 #load $t1 with 3
and.s $f2,$f1,$f0 #performing and operation

li $v0,10
syscall
