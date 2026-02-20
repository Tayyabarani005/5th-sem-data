# Name of the programmer -- Tayyaba

# Registers used:
# $t1 -used to hold the number.
# $t1 -used to hold the number.
# $t2 -used to hold the result of mul instruction.
# $v0 -syscall parameter and return value.

.text
main:
li $t0,2  #load $t0 with 2
li $t1,4  #load $t0 with 4
mul $t2,$t1,$t0 #storing result in $t2

li $v0,10
syscall