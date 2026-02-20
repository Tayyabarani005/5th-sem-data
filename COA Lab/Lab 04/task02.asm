# Name of the programmer -- Tayyaba

# Registers used:
# $t1 -used to hold the number.
# $t1 -used to hold the number.
# $v0 -syscall parameter and return value.

.text
main:

li $t0,2  #load $t0 with 2
li $t1,4  #load $t0 with 4
mult $t1,$t0 

mflo $a0

li $v0,1
syscall

li $v0,10
syscall