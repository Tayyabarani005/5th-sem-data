.data
buffer: .space 100     # allocate 100 bytes for string

.text
main:

# read string
la $a0, buffer         # address of string buffer
li $a1, 100            # max length
li $v0, 8              # syscall for read string
syscall

# print string
la $a0, buffer
li $v0, 4              # syscall for print string
syscall

# exit
li $v0, 10
syscall
