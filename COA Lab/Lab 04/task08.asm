# Name of the programmer -- Tayyaba
#Program used to execute the bgt instruction
# Registers used:
# $t0 -used to hold the number.
# $t1 -used to hold the number.
# $v0 -syscall parameter and return value.
.data 

str1 : .asciiz "Enter the value 1 "
str2 : .asciiz "Enter the value 2 "
str3 : .asciiz "The value 1 is greater than 2"
str4 : .asciiz "The value 1 is less than 2"

.text
main:

li $v0,4
la $a0,str1
syscall

li $v0,5
syscall 
move $t0,$v0


li $v0,4
la $a0,str2
syscall

li $v0,5
syscall 
move $t1,$v0

bgt $t0,$t1,label

li $v0,4
la $a0,str4
syscall

j exit

label:
li $v0,4
la $a0,str3
syscall

exit:
li $v0,10
syscall