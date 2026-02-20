# Name of the programmer -- Tayyaba
# MUL -- A program that adds two numbers taken from the user.
# Registers used:
# $f0 -used to hold the first number (user input).
# $f1 -used to hold the second number (user input).
# $f2 -used to hold the result of mul instruction.
# $v0 -syscall parameter sub return value.

.text
main:

    li $v0, 6        # syscall 6 = read float
    syscall
    mov.s $f0, $f0   # value now in $f0
    mov.s $f4, $f0

    li $v0, 6        # syscall 6 again
    syscall
    mov.s $f1, $f0   # move the new input into $f1
    mov.s $f0, $f4
   
    mul.s $f2, $f0, $f1

    li $v0, 10
    syscall
