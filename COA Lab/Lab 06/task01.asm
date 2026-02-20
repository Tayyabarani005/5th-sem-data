# Name of the programmer -- Tayyaba
# ADD-- A program that adds two numbers.
# Registers used:
# $f0 -used to hold the number.
# $f1 -used to hold the number.
# $f2 -used to hold the result of and instruction.
# $v0 -syscall parameter add return value.

.text
main:
li.s $f0,3.2
li.s $f1,6.2
add.s $f2,$f0,$f1
li $v0 ,10
syscall