# Ho ten  : Nguyen Le Quoc Nhat
# MSSV    : 25521316
# Buoc 2.2: bao toan $s0 bang ngan xep
.data
msg: .asciiz "Tong ca nam: "
nl:  .asciiz "\n"
.text
.globl main
main:
li   $s0, 1995
li   $a0, 95
jal  triple
add  $a0, $v0, $zero
li   $v0, 1
syscall
li   $v0, 4
la   $a0, nl
syscall
la   $a0, msg
syscall
li   $v0, 1
add  $a0, $s0, $zero
syscall
li   $v0, 10
syscall
# triple: $a0 = x, tra ve $v0 = 3x ; thanh ghi dung: $s0 (cat/khoi phuc), $v0
triple:
    addi $sp, $sp, -4
    sw   $s0, 0($sp)
    add  $s0, $a0, $a0
    add  $v0, $s0, $a0
    lw   $s0, 0($sp)
    addi $sp, $sp, 4
    jr   $ra
