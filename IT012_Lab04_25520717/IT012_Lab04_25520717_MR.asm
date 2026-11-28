# Nguyen Quang Huy - MSSV:25520717 - Muc dich: dem so thang theo bac gia dien (Bang 6), in ket qua 4 bac
# Ke hoach thanh ghi:
# $s0 = dia chi nen reading   
# $s1 = dia chi nen usage
# $s2 = i  
# $s3 = so lan lap (12, sau do 4)
# $s4 = dia chi nen cnt
# $t0-$t7 = thanh ghi tam
.data
m1:      .asciiz "Bac "
m2:      .asciiz ": "
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0          # cnt[0..3] = so thang cua bac 1..4

.text
.globl main
main:
  la   $s0, reading
  la   $s1, usage
  la   $s4, cnt
  addi $s2, $zero, 0     # i = 0
  addi $s3, $zero, 12    # n = 12 thang

# usage[i] = reading[i+1] - reading[i]
Loop:
  beq  $s2, $s3, End     # i == n thi thoat
  sll  $t1, $s2, 2       # $t1 = 4 * i
  add  $t2, $t1, $s0     # dia chi reading[i]
  lw   $t3, 0($t2)       # reading[i]
  lw   $t4, 4($t2)       # reading[i+1]
  sub  $t5, $t4, $t3     # dien nang thang i+1
  add  $t6, $t1, $s1     # dia chi usage[i]
  sw   $t5, 0($t6)       # usage[i] = $t5
  addi $s2, $s2, 1       # i = i + 1
  j    Loop
End:

# duyet usage, phan bac, tang cnt 
  addi $s2, $zero, 0     # i = 0
Loop2:
  beq  $s2, $s3, End2
  sll  $t1, $s2, 2
  add  $t1, $t1, $s1     # dia chi usage[i]
  lw   $t0, 0($t1)       # $t0 = usage[i]
  slti $t2, $t0, 101     # kWh <= 100 ?
  bne  $t2, $zero, Bac1
  slti $t2, $t0, 151     # kWh <= 150 ?
  bne  $t2, $zero, Bac2
  slti $t2, $t0, 201     # kWh <= 200 ?
  bne  $t2, $zero, Bac3
  addi $t7, $zero, 3     # bac 4 -> cnt[3]
  j    Tang
Bac1:
  addi $t7, $zero, 0     # bac 1 -> cnt[0]
  j    Tang
Bac2:
  addi $t7, $zero, 1     # bac 2 -> cnt[1]
  j    Tang
Bac3:
  addi $t7, $zero, 2     # bac 3 -> cnt[2]
Tang:
  sll  $t1, $t7, 2
  add  $t1, $t1, $s4     # dia chi cnt[$t7]
  lw   $t2, 0($t1)
  addi $t2, $t2, 1       # cnt[$t7] += 1
  sw   $t2, 0($t1)
  addi $s2, $s2, 1       # i = i + 1
  j    Loop2
End2:

# in 4 dong "Bac k: so thang" 
  addi $s2, $zero, 0
  addi $s3, $zero, 4
Loop3:
  beq  $s2, $s3, End3
  li   $v0, 4
  la   $a0, m1
  syscall                # "Bac "
  li   $v0, 1
  addi $a0, $s2, 1
  syscall                # k = i + 1
  li   $v0, 4
  la   $a0, m2
  syscall                # ": "
  sll  $t1, $s2, 2
  add  $t1, $t1, $s4
  lw   $a0, 0($t1)       # cnt[i]
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  addi $s2, $s2, 1
  j    Loop3
End3:
  li   $v0, 10
  syscall
