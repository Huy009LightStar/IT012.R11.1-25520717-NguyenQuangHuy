# Nguyen Quang Huy - MSSV:25520717 - Muc dich: Duyet vong lap va in tung phan tu cua mang reading ra man hinh
# Ma nguon 6 – duyet va in mang reading
# Ke hoach thanh ghi:
# $s0 = dia chi nen cua mang reading
# $s2 = i (chi so vong lap)
# $s3 = n = 13 (so phan tu)
# $t1 = 4 * i, sau do la dia chi cua reading[i]
# $v0 = ma dich vu syscall (1 = in so nguyen, 4 = in chuoi, 10 = thoat)
# $a0 = tham so cho syscall (reading[i] hoac dia chi chuoi nl)
.data
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
 
.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 13   # n = 13
Loop:
  beq  $s2, $s3, Done   # i == n thi thoat
  sll  $t1, $s2, 2      # $t1 = 4 * i
  add  $t1, $t1, $s0    # $t1 = dia chi reading[i]
  lw   $a0, 0($t1)      # $a0 = reading[i]
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  addi $s2, $s2, 1      # i = i + 1
  j    Loop
Done:
  li   $v0, 10
  syscall
