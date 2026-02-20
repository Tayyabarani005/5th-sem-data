.data
prompt_a:     .asciiz "Enter first number: "
prompt_b:     .asciiz "Enter second number: "
prompt_op:    .asciiz "Enter operation (+, -, *, /, s, r, e, l, n, c, t, f, b, i, o, a, k): "
result_msg:   .asciiz "Result: "
newline:      .asciiz "\n"
table_msg:    .asciiz "Table: "
opbuf:        .space 8

.text
.globl main

main:
    li $v0, 4
    la $a0, prompt_a
    syscall

    li $v0, 6
    syscall
    mov.s $f2, $f0

    li $v0, 4
    la $a0, prompt_op
    syscall

    li $v0, 8
    la $a0, opbuf
    li $a1, 8
    syscall
    la $t2, opbuf
    lb $t0, 0($t2)

    # single operand ops
    li $t3, 115   # s
    beq $t0, $t3, do_square
    li $t3, 114   # r
    beq $t0, $t3, do_sqrt
    li $t3, 101   # e
    beq $t0, $t3, do_exp
    li $t3, 108   # l
    beq $t0, $t3, do_ln
    li $t3, 110   # n
    beq $t0, $t3, do_sin
    li $t3, 99    # c
    beq $t0, $t3, do_cos
    li $t3, 116   # t
    beq $t0, $t3, do_tan
    li $t3, 102   # f
    beq $t0, $t3, do_fact
    li $t3, 98    # b
    beq $t0, $t3, do_table
    li $t3, 105   # i = asin
    beq $t0, $t3, do_asin
    li $t3, 111   # o = acos
    beq $t0, $t3, do_acos
    li $t3, 97    # a = atan
    beq $t0, $t3, do_atan
    li $t3, 107   # k = cot
    beq $t0, $t3, do_cot

    # two operand ops
    li $v0, 4
    la $a0, prompt_b
    syscall

    li $v0, 6
    syscall
    mov.s $f4, $f0

    li $t3, 43
    beq $t0, $t3, do_add
    li $t3, 45
    beq $t0, $t3, do_sub
    li $t3, 42
    beq $t0, $t3, do_mul
    li $t3, 47
    beq $t0, $t3, do_div
    j end_prog

# ============ Operations ============

do_add:
    add.s $f12, $f2, $f4
    j print_result
do_sub:
    sub.s $f12, $f2, $f4
    j print_result
do_mul:
    mul.s $f12, $f2, $f4
    j print_result
do_div:
    div.s $f12, $f2, $f4
    j print_result
do_square:
    mul.s $f12, $f2, $f2
    j print_result
do_sqrt:
    sqrt.s $f12, $f2
    j print_result

# factorial
do_fact:
    cvt.w.s $f4, $f2
    mfc1 $t1, $f4
    blez $t1, fact_zero_or_neg
    li $t2, 1
fact_loop:
    mul $t2, $t2, $t1
    addi $t1, $t1, -1
    bgtz $t1, fact_loop
    mtc1 $t2, $f12
    cvt.s.w $f12, $f12
    j print_result

fact_zero_or_neg:
    li $t3, 0
    beq $t1, $t3, fact_is_zero
    li $t2, -1
    mtc1 $t2, $f12
    cvt.s.w $f12, $f12
    j print_result
fact_is_zero:
    li $t2, 1
    mtc1 $t2, $f12
    cvt.s.w $f12, $f12
    j print_result

# multiplication table
do_table:
    li $v0, 4
    la $a0, table_msg
    syscall
    li $t1, 1
table_loop:
    li $t2, 11
    bge $t1, $t2, end_prog
    cvt.w.s $f6, $f2
    mfc1 $t3, $f6
    mul $t4, $t3, $t1
    mtc1 $t4, $f12
    cvt.s.w $f12, $f12
    li $v0, 4
    la $a0, result_msg
    syscall
    li $v0, 2
    syscall
    li $v0, 4
    la $a0, newline
    syscall
    addi $t1, $t1, 1
    j table_loop

# trig
do_exp:
    li.s $f0, 1.0
    li.s $f12, 1.0
    li $t1, 1
exp_loop:
    li $t2, 5
    bgt $t1, $t2, exp_done
    mov.s $f4, $f2
    li $t3, 1
pow_loop:
    beq $t3, $t1, pow_done
    mul.s $f4, $f4, $f2
    addi $t3, $t3, 1
    j pow_loop
pow_done:
    li.s $f6, 1.0
    li $t4, 1
fact_loop_exp:
    bgt $t4, $t1, fact_done_exp
    mtc1 $t4, $f8
    cvt.s.w $f8, $f8
    div.s $f6, $f6, $f8
    addi $t4, $t4, 1
    j fact_loop_exp
fact_done_exp:
    mul.s $f4, $f4, $f6
    add.s $f12, $f12, $f4
    addi $t1, $t1, 1
    j exp_loop
exp_done:
    j print_result

do_ln:
    li.s $f1, 1.0
    sub.s $f4, $f2, $f1
    mov.s $f12, $f4
    mul.s $f6, $f4, $f4
    li.s $f8, 0.5
    div.s $f6, $f6, $f8
    sub.s $f12, $f12, $f6
    mul.s $f6, $f6, $f4
    li.s $f10, 0.3333333
    div.s $f6, $f6, $f10
    add.s $f12, $f12, $f6
    j print_result

do_sin:
    li.s $f4, 3.14159265
    li.s $f6, 180.0
    div.s $f4, $f4, $f6
    mul.s $f2, $f2, $f4
    mov.s $f12, $f2
    mul.s $f4, $f2, $f2
    mul.s $f6, $f4, $f2
    li.s $f8, 6.0
    div.s $f6, $f6, $f8
    sub.s $f12, $f12, $f6
    mul.s $f6, $f4, $f4
    mul.s $f6, $f6, $f2
    li.s $f8, 120.0
    div.s $f6, $f6, $f8
    add.s $f12, $f12, $f6
    j print_result

do_cos:
    li.s $f4, 3.14159265
    li.s $f6, 180.0
    div.s $f4, $f4, $f6
    mul.s $f2, $f2, $f4
    li.s $f12, 1.0
    mul.s $f4, $f2, $f2
    li.s $f8, 2.0
    div.s $f6, $f4, $f8
    sub.s $f12, $f12, $f6
    mul.s $f6, $f4, $f4
    li.s $f8, 24.0
    div.s $f6, $f6, $f8
    add.s $f12, $f12, $f6
    j print_result

do_tan:
    mov.s $f20, $f2
    jal do_sin
    mov.s $f22, $f12
    mov.s $f2, $f20
    jal do_cos
    div.s $f12, $f22, $f12
    j print_result

# ---------- NEW FUNCTIONS ----------
# asin(x) ≈ x + (x^3 / 6)
do_asin:
    mul.s $f4, $f2, $f2
    mul.s $f6, $f4, $f2
    li.s $f8, 6.0
    div.s $f6, $f6, $f8
    add.s $f12, $f2, $f6
    j print_result

# acos(x) ≈ (π/2) - asin(x)
do_acos:
    jal do_asin
    li.s $f4, 1.5707963   # π/2
    sub.s $f12, $f4, $f12
    j print_result

# atan(x) ≈ x - (x^3 / 3)
do_atan:
    mul.s $f4, $f2, $f2
    mul.s $f6, $f4, $f2
    li.s $f8, 3.0
    div.s $f6, $f6, $f8
    sub.s $f12, $f2, $f6
    j print_result

# cot(x) = 1 / tan(x)
do_cot:
    jal do_tan
    li.s $f4, 1.0
    div.s $f12, $f4, $f12
    j print_result

print_result:
    li $v0, 4
    la $a0, result_msg
    syscall
    li $v0, 2
    syscall
    li $v0, 4
    la $a0, newline
    syscall
    j end_prog

end_prog:
    li $v0, 10
    syscall
