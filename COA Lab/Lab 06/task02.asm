# Name of the programmer -- Tayyaba
# ADD-- A program that adds two numbers.
# Registers used:
# $f0 -used to hold the number.
# $f2 -used to hold the number.
# $f4 -used to hold the result of add instruction.
# $v0 -syscall parameter and return value.

.text
main:
li.d $f0,3.2
li.d $f2,4.2
add.d $f4,$f2,$f0
li $v0 ,10
syscall