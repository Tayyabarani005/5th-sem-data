
#Arrays Programs
.data
array:  .space 32         # reserve space for 5 integers (8 * 4 = 32 bytes)
msg:    .asciiz "\nArray Elements:\n"
task: .asciiz "\n"

.text
.globl main
main:
    # Print message
    li   $v0, 4
    la   $a0, msg
    syscall

    # Load base address of array
    la   $t0, array       # $t0 points to array[0]

    # Store 5 numbers into array
    li   $t1, 1           # number 10
    sw   $t1, 0($t0)      # array[0] = 1

    li   $t1, 2
    sw   $t1, 4($t0)      # array[1] = 2

    li   $t1, 3
    sw   $t1, 8($t0)      # array[2] = 3

    li   $t1, 4
    sw   $t1, 12($t0)     # array[3] = 4

    li   $t1, 5
    sw   $t1, 16($t0)     # array[4] = 5

    li $t1,6
    sw $t1,20($t0)        #array[5] = 6

    li $t1,7	          
    sw $t1,24($t0)        #array[6] = 7

    li $t1,8
    sw $t1,28($t0)        #array[7] = 8

    # Print array elements one by one
    li   $v0, 1           # syscall: print integer

    lw   $a0, 0($t0)      # load array[0]
    syscall
    li $v0,4
    la $a0,task
    syscall
    li   $v0, 1 
    lw   $a0, 4($t0)      # load array[1]
    syscall
    li $v0,4
    la $a0,task
    syscall
    li   $v0, 1  
    lw   $a0, 8($t0)      # load array[2]
    syscall
    li $v0,4
    la $a0,task
    syscall
    li   $v0, 1  
    lw   $a0, 12($t0)     # load array[3]
    syscall
    li $v0,4
    la $a0,task
    syscall
    li   $v0, 1  
    lw   $a0, 16($t0)     # load array[4]
    syscall
    li $v0,4
    la $a0,task
    syscall
    li   $v0, 1  
    lw $a0, 20($t0)
    syscall
    li $v0,4
    la $a0,task
    syscall
    li   $v0, 1  
    lw $a0,24($t0)
    syscall
    li $v0,4
    la $a0,task
    syscall
    li   $v0, 1  
    lw $a0,28($t0)
     syscall

    # Exit
    li   $v0, 10
    syscall