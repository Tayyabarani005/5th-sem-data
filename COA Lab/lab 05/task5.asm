.data
array:  .word 5, 10, 15, 20, 25    # array of 5 integers
msg:    .asciiz "\nSum of Array = "

.text
.globl main
main:
    la   $t0, array       # base address of array
    li   $t1, 5           # number of elements
    li   $t2, 0           # sum = 0
    li   $t3, 0           # index i = 0

loop:
    beq  $t3, $t1, done   # if i == 5, exit loop
    lw   $t4, 0($t0)      # load array[i]
    add  $t2, $t2, $t4    # sum += array[i]
    addi $t0, $t0, 4      # move to next element
    addi $t3, $t3, 1      # i++
    j    loop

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