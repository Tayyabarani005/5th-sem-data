.data
array : .word 2, 3, 1, 4, 5, 6, 8, 7  #array of 8 integers
msg : .asciiz "Sum of array : \n"

.text
.globl main
main:

la $t0 , array
li $t1 , 8 #number of elements
li $t2 , 0 #sum
li $t3 , 0 #index
loop:
beq $t3,$t1,done
lw $t4,0($t0)
add $t2,$t2,$t4
addi $t0,$t0,4
addi $t3,$t3,1
j loop

done:
 # Print result
    li   $v0, 4
    la   $a0, msg
    syscall

    li   $v0, 1
    move $a0, $t2
    syscall

    # Exit
    li   $v0, 10
    syscall

