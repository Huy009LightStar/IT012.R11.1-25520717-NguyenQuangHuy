# Nguyen Quang Huy - MSSV:25520717 - Muc dich: Tinh dien nang tung thang, luu usage, tinh tong va tim thang tieu thu cao nhat
# Ma nguon 7 + 8 - dien nang tung thang, tong, thang cao nhat
# Ke hoach thanh ghi:
# $s0 = dia chi nen cua mang reading
# $s1 = dia chi nen cua mang usage
# $s2 = i (chi so vong lap, thang i+1)
# $s3 = n = 12 (so thang)
# $s4 = tong dien nang ca nam
# $s5 = dien nang lon nhat
# $s6 = thang co dien nang lon nhat
# $t1 = 4 * i (do doi)
# $t2 = dia chi reading[i]
# $t3 = reading[i]
# $t4 = reading[i+1]
# $t5 = dien nang thang i+1 (reading[i+1] - reading[i])
# $t6 = dia chi usage[i]
# $t7 = ket qua slt (1 neu max < dien nang thang hien tai)
# $v0 = ma dich vu syscall (4 = in chuoi, 1 = in so nguyen, 10 = thoat)
# $a0 = tham so cho syscall (dia chi chuoi hoac so can in)
# Cac doan danh dau "[3.3] MO RONG" la phan mo rong them o buoc 3.3
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang
  # ===== [3.3] MO RONG: khoi tao tong, max, thang max =====
  addi $s4, $zero, 0    # [3.3] tong = 0
  addi $s5, $zero, 0    # [3.3] dien nang lon nhat = 0
  addi $s6, $zero, 0    # [3.3] thang lon nhat = 0
Loop:
  # >>> thoat neu i == n
  beq  $s2, $s3, Done
  # >>> tinh dia chi reading[i]
  sll  $t1, $s2, 2          # $t1 = i * 4
  add  $t2, $s0, $t1        # $t2 = &reading[i]
  # >>> $t3 = reading[i], $t4 = reading[i+1]
  lw   $t3, 0($t2)
  lw   $t4, 4($t2)
  # >>> $t5 = $t4 - $t3 (dien nang thang i+1)
  sub  $t5, $t4, $t3
  # >>> tinh dia chi usage[i], luu $t5 vao usage[i]
  add  $t6, $s1, $t1        # $t6 = &usage[i]
  sw   $t5, 0($t6)
  # ===== [3.3] MO RONG: cong don tong va cap nhat max =====
  add  $s4, $s4, $t5        # [3.3] tong += dien nang
  slt  $t7, $s5, $t5        # [3.3] $t7 = 1 neu max < dien nang
  beq  $t7, $zero, NoMax    # [3.3] khong lon hon thi bo qua
  add  $s5, $t5, $zero      # [3.3] max = dien nang
  addi $s6, $s2, 1          # [3.3] thang cua max = i+1
NoMax:
  # >>> in "Thang ", i+1, ": ", $t5, xuong dong
  li   $v0, 4
  la   $a0, m1
  syscall                   # in "Thang "
  li   $v0, 1
  addi $a0, $s2, 1
  syscall                   # in i+1
  li   $v0, 4
  la   $a0, m2
  syscall                   # in ": "
  li   $v0, 1
  add  $a0, $t5, $zero
  syscall                   # in dien nang
  li   $v0, 4
  la   $a0, nl
  syscall                   # xuong dong
  # >>> i = i + 1, quay lai Loop
  addi $s2, $s2, 1
  j    Loop
Done:
  # ===== [3.3] MO RONG: in "Tong: <tong>" =====
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $s4, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  # ===== [3.3] MO RONG: in "Thang cao nhat: <thang> (<dien nang>)" =====
  li   $v0, 4
  la   $a0, mm
  syscall
  li   $v0, 1
  add  $a0, $s6, $zero
  syscall
  li   $v0, 4
  la   $a0, lp
  syscall
  li   $v0, 1
  add  $a0, $s5, $zero
  syscall
  li   $v0, 4
  la   $a0, rp
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall
