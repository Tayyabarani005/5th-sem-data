#MIPS program that demonstrates how to use lw (load word) and sw (store word).


.data
value:  .word 25       # reserve a word in memory with initial value 25
result: .word 0        # reserve space for storing result

.text
main:
    # Load word from memory into a register
    lw   $t0, value    # $t0 = 25

    # Add 10 to the value
    addi $t0, $t0, 10  # $t0 = 35

    # Store word back into memory
    sw   $t0, result   # result = 35

    # Print the result (system call code 1 = print integer)
    li   $v0, 1
    lw   $a0, result
    syscall

    # Exit
    li   $v0, 10
    syscall
