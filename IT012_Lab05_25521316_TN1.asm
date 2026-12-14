# Ho ten  : Nguyen Le Quoc Nhat
# MSSV    : 25521316
# Buoc 1.2: thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
    li   $v0, 4
    la   $a0, prompt
    syscall
    li   $v0, 5           # doc kWh, ket qua o $v0
    syscall
    add  $a0, $v0, $zero  # dat tham so: $a0 = kWh
    jal  tier             # goi tier, $v0 = bac gia
    add  $s0, $v0, $zero  # cat ket qua vao $s0 (vi li $v0, 4 se ghi de $v0)
    li   $v0, 4
    la   $a0, msg
    syscall
    li   $v0, 1
    add  $a0, $s0, $zero
    syscall
    li   $v0, 10
    syscall

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
# thanh ghi su dung: $t0, $v0 (khong dung $s, khong goi thu tuc khac)
tier:
    addi $v0, $zero, 1        # gia su bac 1
    slti $t0, $a0, 101        # kWh <= 100 ?
    bne  $t0, $zero, tier_end
    addi $v0, $zero, 2        # bac 2
    slti $t0, $a0, 151        # kWh <= 150 ?
    bne  $t0, $zero, tier_end
    addi $v0, $zero, 3        # bac 3
    slti $t0, $a0, 201        # kWh <= 200 ?
    bne  $t0, $zero, tier_end
    addi $v0, $zero, 4        # kWh >= 201 -> bac 4
tier_end:
    jr   $ra
