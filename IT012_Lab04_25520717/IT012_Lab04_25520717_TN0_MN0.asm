# Nguyen Quang Huy - MSSV:25520717 - Muc dich: Kiem tra nhanh truy cap phan tu arr[2] va in ket qua
# Ma nguon 0 – kiem tra nhanh
# Ke hoach thanh ghi:
# $s0 = dia chi nen cua mang arr
# $t0 = arr[2]
# $v0 = ma dich vu syscall
# $a0 = tham so cho syscall
.data
arr: .word 7, 5, 12
msg: .asciiz "Phan tu arr[2] = "
 
.text
.globl main
main:
  la  $s0, arr
  lw  $t0, 8($s0)
  li  $v0, 4
  la  $a0, msg
  syscall
  li  $v0, 1
  add $a0, $t0, $zero
  syscall
  li  $v0, 10
  syscall
