#Name of the Programmer --> Tayyaba Rani
#Substracting number from taking them as console

.text
main:
li $v0,5 #taking value from console
syscall
move $t0,$v0 #putting value into $t0 register

li $v0,5 #taking value from console
syscall
move $t1,$v0 #putting value into $t1 register

sub $t2,$t0,$t1 #Sub $t1 and $t0 into $t2 register
move $a0,$t2
li $v0,1 #displaying result in the console
syscall

li $v0,10
syscall