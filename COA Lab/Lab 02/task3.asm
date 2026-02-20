#Name of the Programmer --> Tayyaba Rani
#performing the task that is -> a+b+c+d-e-f

main:
li $t0,1 #load $t0 with 1
li $t1,2 #load $t0 with 2
li $t2,2 #load $t0 with 2
li $t3,4 #load $t0 with 4
li $t4,1 #load $t0 with 1
li $t5,2 #load $t0 with 2
add $t6,$t1,$t0 
add $t6,$t6,$t2
add $t6,$t6,$t3
sub $t6,$t6,$t4
sub $t6,$t6,$t5

li $v0,10
syscall