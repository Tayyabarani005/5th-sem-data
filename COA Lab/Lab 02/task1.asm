#Name of the programmer --> Tayyaba Rani
#Adding numbers by taking them from console

.text
main:
li $v0,5 #taking value from console
syscall
move $t0,$v0 #putting value into $t0 register

li $v0,5 #taking value from console
syscall
move $t1,$v0 #putting value into $t1 register

add $t2,$t1,$t0 #Adding $t1 and $t0 into $t2 register
move $a0,$t2

li $v0,10
syscall