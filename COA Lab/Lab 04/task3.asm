# Name of the programmer -- Tayyaba
#Program used to execute the div instruction
# Registers used:
# $t0 -used to hold the number.
# $t1 -used to hold the number.
# $v0 -syscall parameter and return value.
.data 
str1 : .asciiz "The number 1 is : "
str2 : .asciiz "The number 2 is : "
str3 : .asciiz "The Quotient is : "
str4 : .asciiz "The Reminder is : "
newline: .asciiz "\n"

.text
main:
li $v0,4
la $a0,str1
syscall

li $t0,4  #load $t0 with 4

li $v0,1
move $a0,$t0
syscall

li $v0,4
la $a0,str2
syscall

li $t1,6  #load $t0 with 6

li $v0,1
move $a0,$t1
syscall

li $v0,4
la $a0,str3
syscall

div $t1,$t0 

mflo $a0

li $v0,1
syscall

li $v0,4
la $a0,str4
syscall

mfhi $a0

li $v0,1
syscall

li $v0,10
syscall