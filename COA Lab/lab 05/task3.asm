
#Arrays Programs


.data
array:  .space 20         # reserve space for 5 integers (5 * 4 = 20 bytes)
msg:    .asciiz "\nArray Elements:\n"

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
    li   $t1, 10          # number 10
    sw   $t1, 0($t0)      # array[0] = 10

    li   $t1, 20
    sw   $t1, 4($t0)      # array[1] = 20

    li   $t1, 30
    sw   $t1, 8($t0)      # array[2] = 30

    li   $t1, 40
    sw   $t1, 12($t0)     # array[3] = 40

    li   $t1, 50
    sw   $t1, 16($t0)     # array[4] = 50

    # Print array elements one by one
    li   $v0, 1           # syscall: print integer

    lw   $a0, 0($t0)      # load array[0]
    syscall
    lw   $a0, 4($t0)      # load array[1]
    syscall
    lw   $a0, 8($t0)      # load array[2]
    syscall
    lw   $a0, 12($t0)     # load array[3]
    syscall
    lw   $a0, 16($t0)     # load array[4]
    syscall

    # Exit
    li   $v0, 10
    syscall