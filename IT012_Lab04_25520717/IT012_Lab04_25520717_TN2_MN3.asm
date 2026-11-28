# Nguyen Quang Huy - MSSV:25520717 - Muc dich: Cai dat cau truc re nhanh if-else trong MIPS
# Ma nguon 3 – if / else
# Ke hoach thanh ghi:
# $s0 = i
# $s1 = j
# $s2 = g
# $s3 = h
# $s4 = f (ket qua: g + h neu i == j, nguoc lai g - h)
# $v0 = ma dich vu syscall (10 = thoat chuong trinh)
.text
.globl main
main:
  addi $s0, $zero, 4    # i = 4
  addi $s1, $zero, 4    # j = 4
  addi $s2, $zero, 10   # g = 10
  addi $s3, $zero, 3    # h = 3
  bne  $s0, $s1, Else   # neu i != j thi nhay den Else
  add  $s4, $s2, $s3    # f = g + h
  j    Exit
Else:
  sub  $s4, $s2, $s3    # f = g – h
Exit:
  li   $v0, 10
  syscall
