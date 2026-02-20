# Name of the programmer -- Tayyaba
# Comparing floating point numbers
.data 

str1 : .asciiz "Equal"
str2 : .asciiz "Less"
str3 : .asciiz "Greater" 

.text
main:

    li $v0, 6        # syscall 6 = read float
    syscall
    mov.s $f0, $f0   # value now in $f0

    li $v0, 6        # syscall 6 again
    syscall
    mov.s $f1, $f0   # move the new input into $f1

    c.eq.s $f0,$f1
    bct1 equal
    
    c.lt.s $f0,$f1
    bct1 less
    
   equal:
   li $v0,4
   la $a0,str1
   syscall

   j exit

   less:
    li $v0,4
   la $a0,str2
   syscall
   j exit


  greater:
   li $v0,4
   la $a0,str3
   syscall


  j exit


exit:
 
li $v0,10
syscall



