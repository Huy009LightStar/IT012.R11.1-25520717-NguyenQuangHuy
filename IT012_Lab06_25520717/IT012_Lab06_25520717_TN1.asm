# Ho va ten: Nguyen Quang Huy - MSSV: 25520717
# Ma nguon 1 -- phan loai mot chi so AQI
.data
prompt: .asciiz "Nhap chi so AQI (0-500): "
err:    .asciiz "Chi so khong hop le\n"
msg:    .asciiz "Muc "
dash:   .asciiz " - "
nl:     .asciiz "\n"
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
.align 2
names:  .word n1, n2, n3, n4, n5, n6   # bang dia chi ten muc
.text
.globl main
main:
input:
    li   $v0, 4
    la   $a0, prompt
    syscall
    li   $v0, 5             # doc chi so AQI
    syscall
    add  $s0, $v0, $zero    # $s0 = chi so AQI
    # >>> Buoc 1.2: neu $s0 < 0 hoac $s0 > 500 thi in err, quay lai input
    slt  $t0, $s0, $zero    # $t0 = 1 neu $s0 < 0
    bne  $t0, $zero, bad
    slti $t0, $s0, 501      # $t0 = 1 neu $s0 <= 500
    bne  $t0, $zero, valid
bad:
    li   $v0, 4
    la   $a0, err
    syscall
    j    input
valid:
    add  $a0, $s0, $zero
    jal  aqi_level
    add  $s1, $v0, $zero    # $s1 = muc (1..6)
    li   $v0, 4
    la   $a0, msg
    syscall
    li   $v0, 1
    add  $a0, $s1, $zero
    syscall
    li   $v0, 4
    la   $a0, dash
    syscall
    # >>> Buoc 1.2: lay dia chi ten muc tu bang names roi in
    addi $t0, $s1, -1       # k = muc - 1
    sll  $t0, $t0, 2        # offset = 4 * (muc - 1)
    la   $t1, names
    add  $t1, $t1, $t0      # dia chi names[muc-1]
    lw   $a0, 0($t1)        # $a0 = dia chi chuoi ten muc
    li   $v0, 4
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall
    li   $v0, 10
    syscall


# Thu tuc aqi_level: xac dinh muc chat luong khong khi (Bang 1)
# Tham so: $a0 = chi so AQI (0..500)
# Tra ve: $v0 = muc (1..6)
# Thanh ghi: $a0 (chi doc), $v0 (ket qua), $t0 (ket qua so sanh); Thu tuc la, khong dung ngan xep

aqi_level:
    # >>> Buoc 1.1: xac dinh muc theo Bang 1
    li   $v0, 1             # gia dinh muc 1
    slti $t0, $a0, 51       # AQI <= 50 ?
    bne  $t0, $zero, al_done
    li   $v0, 2
    slti $t0, $a0, 101      # AQI <= 100 ?
    bne  $t0, $zero, al_done
    li   $v0, 3
    slti $t0, $a0, 151      # AQI <= 150 ?
    bne  $t0, $zero, al_done
    li   $v0, 4
    slti $t0, $a0, 201      # AQI <= 200 ?
    bne  $t0, $zero, al_done
    li   $v0, 5
    slti $t0, $a0, 301      # AQI <= 300 ?
    bne  $t0, $zero, al_done
    li   $v0, 6             # con lai: 301..500
al_done:
    jr   $ra
