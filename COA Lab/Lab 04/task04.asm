# Name of the programmer -- Tayyaba

# Registers used:
# $t0 -used to hold the number.
# $t1 -used to hold the result.
# $v0 -syscall parameter and return value.

.text
main:

li $t0,4  #load $t0 with 2
sll $t1,$t0,2 

li $v0,10
syscall