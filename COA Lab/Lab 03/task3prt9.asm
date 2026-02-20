# Name of the programmer -- Tayyaba
# I_type.asm-- A program that uses an I type Instruction
# Registers used:
# $t0 -used to hold the input number.
# $t2 -used to hold the result of XOR with immediate.
# $v0 -syscall parameter and return value.
# $a0 -syscall parameter.

.data
str : .asciiz "I-Type Instruction xori:->\n"
str1: .asciiz "Enter a number: "
str2: .asciiz "The output after XOR with 3 is : "
.text
main:
   
    li $v0,4
    la $a0,str
    syscall
    
    li $v0,4
    la $a0,str1
    syscall

    li $v0,5       # read int
    syscall
    move $t0,$v0   # store in $t0

    xori $t2,$t0,3

    li $v0,4
    la $a0,str2
    syscall

    li $v0,1
    move $a0,$t2
    syscall

li $v0,10
syscall