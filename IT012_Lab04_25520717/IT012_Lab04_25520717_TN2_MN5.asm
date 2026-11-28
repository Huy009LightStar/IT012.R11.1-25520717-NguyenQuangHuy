# Nguyen Quang Huy - MSSV:25520717 - Muc dich: Phan bac dien nang tieu thu (bac 1..4) theo san luong kWh
# Ma nguon 5 – phan bac dien nang
# Ke hoach thanh ghi:
# $s0 = dien nang (kWh) nhap tu ban phim
# $s1 = bac gia dien (1..4)
# $t0 = ket qua so sanh slti (1 neu kWh < nguong, nguoc lai 0)
# $v0 = ma dich vu syscall (4 = in chuoi, 5 = doc so nguyen, 1 = in so nguyen, 10 = thoat)
# $a0 = tham so cho syscall (dia chi chuoi hoac so can in)
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"
 
.text
.globl main
main:
  li  $v0, 4
  la  $a0, prompt
  syscall
  li  $v0, 5            # doc kWh, ket qua o $v0
  syscall
  add $s0, $v0, $zero   # $s0 = dien nang (kWh)
   # >>> xac dinh bac (1..4) theo Bang 6, dat vao $s1
  slti $t0, $s0, 101    # kWh < 101 (tuc <= 100) ?
  bne  $t0, $zero, Bac1
  slti $t0, $s0, 151    # kWh < 151 (tuc <= 150) ?
  bne  $t0, $zero, Bac2
  slti $t0, $s0, 201    # kWh < 201 (tuc <= 200) ?
  bne  $t0, $zero, Bac3
  li   $s1, 4           # con lai (>= 201): bac 4
  j    InKetQua
Bac1:
  li   $s1, 1
  j    InKetQua
Bac2:
  li   $s1, 2
  j    InKetQua
Bac3:
  li   $s1, 3
  j    InKetQua
InKetQua:
  # >>> in "Bac: ", roi $s1, roi xuong dong
  li  $v0, 4
  la  $a0, msg
  syscall               # in "Bac: "
  li  $v0, 1
  add $a0, $s1, $zero
  syscall               # in so bac
  li  $v0, 4
  la  $a0, nl
  syscall               # xuong dong
  li  $v0, 10
  syscall
