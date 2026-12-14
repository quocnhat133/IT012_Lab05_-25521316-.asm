# Ho ten  : Nguyen Le Quoc Nhat
# MSSV    : 25521316
# Mo rong: tinh tong mang bang de quy
.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
msg:       .asciiz "Tong: "
.text
.globl main
main:
    la   $a0, usage_arr
    li   $a1, 12
    jal  sum_rec
    add  $t0, $v0, $zero      # tong
    li   $v0, 4
    la   $a0, msg
    syscall
    li   $v0, 1
    add  $a0, $t0, $zero
    syscall
    li   $v0, 10
    syscall

# sum_rec: $a0 = dia chi phan tu dau, $a1 = so phan tu, tra ve $v0 = tong
#   sum_rec(a, 0) = 0 ; sum_rec(a, n) = a[0] + sum_rec(a + 4, n - 1)
#   khung ngan xep 8 byte: $ra (4), $a0 (0)
sum_rec:
    bne  $a1, $zero, sum_rec_go   # n != 0 -> de quy
    addi $v0, $zero, 0            # truong hop co so: tong = 0 (khong can khung)
    jr   $ra
sum_rec_go:
    addi $sp, $sp, -8
    sw   $ra, 4($sp)
    sw   $a0, 0($sp)              # cat dia chi phan tu dau
    addi $a0, $a0, 4              # a + 4
    addi $a1, $a1, -1             # n - 1
    jal  sum_rec                  # $v0 = tong cac phan tu con lai
    lw   $a0, 0($sp)              # khoi phuc dia chi phan tu dau
    lw   $t0, 0($a0)              # t0 = a[0]
    add  $v0, $v0, $t0            # a[0] + tong con lai
    lw   $ra, 4($sp)
    addi $sp, $sp, 8
    jr   $ra
