# Nguyen Quang Huy - MSSV:25520717 - Muc dich: Su dung lenh gia re nhanh trong MIPS
# Ma nguon 4 – gia lenh nhanh
# Ke hoach thanh ghi:
# $t0 = 90
# $t1 = 100
# $t2 = 1 neu khong nhay (chi duoc gan khi $t0 < $t1)
# $at ($1) = thanh ghi trung gian do assembler tu dung khi mo rong lenh gia bge
# $v0 = ma dich vu syscall (10 = thoat chuong trinh)
.text
.globl main
main:
  addi $t0, $zero, 90
  addi $t1, $zero, 100
  bge  $t0, $t1, Nho
  addi $t2, $zero, 1
Nho:
  li   $v0, 10
  syscall
