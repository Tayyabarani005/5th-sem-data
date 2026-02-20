#Name of the Programmer --> Tayyaba Rani
# A program that computes and prints the sum 
# of two numbers specified at runtime by the user. 
#Registers used :
#  $t0   -used to hold the first number. 
#  $t1   -used to hold the second number. 
#  $t2   -used to hold the sum of the $t1 and $t2. 
#  $v0   -syscall parameter and return value. 
#  $a0   -syscall parameter. 
.text
main:
li $v0 , 5
syscall
move $t0,$v0

li $v0,5
syscall
move $t1,$v0

add $t2,$t1,$t0

li $v0,1
move $a0,$t2
syscall

li $v0,10
syscall
#end of program