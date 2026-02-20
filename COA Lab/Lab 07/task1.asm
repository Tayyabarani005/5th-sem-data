# Name of the programmer -- Tayyaba
# Convert Capital letter to small letter


.text
main:

li $v0, 12
syscall

move $t0,$v0

addi $t1,$t0,32

move $a0,$t1

li $v0,11
syscall

li $v0,10
syscall



