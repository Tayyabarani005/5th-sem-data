#Name of the Programer-- Tayyaba Rani
#Task 1--> Adding the numbers
main:
    li $t0,1          # load $t0 register with 1
    li $t1,2          # load $t1 register with 2
    add $t2,$t0,$t1   # add $t0 and $t1, store result in $t2

    li $v0,10
    syscall           # end of program
