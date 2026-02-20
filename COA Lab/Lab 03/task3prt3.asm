# Name of the programmer -- Tayyaba
# I_type.asm-- A program that uses an I type Instruction
# Registers used:
# $t1 -used to hold the number.
# $t2 -used to hold the result of andi with immediate.
# $v0 -syscall parameter and return value.

.text
main:
li $t1,55 #load $t1 with 55
andi $t2,$t1,24 #performing and operation

li $v0,10
syscall