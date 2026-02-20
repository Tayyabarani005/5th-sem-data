# Name of the programmer -- Tayyaba
# R_type.asm-- A program that uses an R type Instruction
# Registers used:
# $t0 -used to hold the number.
# $t1 -used to hold the number.
# $t2 -used to hold the result of or instruction.
# $v0 -syscall parameter and return value.

.text
main:
li $t0,10 #load $t0 with 10
li $t1,55 #load $t1 with 55
or $t2,$t1,$t0 #performing or operation

li $v0,10
syscall