# Nguyen Quang Huy - MSSV:25520717 - Muc dich: Khai bao mang trong bo nho
# Ma nguon 1 – mang trong bo nho
# Ke hoach thanh ghi:
# $v0 = ma dich vu syscall (10 = thoat chuong trinh)
# (Chuong trinh chi khai bao mang reading va usage trong .data, khong dung thanh ghi khac)
.data
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
 
.text
.globl main
main:
  li  $v0, 10
  syscall
