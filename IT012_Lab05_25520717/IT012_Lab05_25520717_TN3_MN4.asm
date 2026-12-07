# Ho ten: Nguyen Quang Huy   MSSV: 25520717
# Ma nguon 4 -- thu tuc long nhau (co loi)
.data
m1: .asciiz "Dien nang: "
nl: .asciiz "\n"
.text
.globl main
main:
  li   $a0, 1000
  li   $a1, 1095
  jal  report
  li   $v0, 10
  syscall

# report: in dien nang cua mot thang
# Tham so: $a0 = chi so dau, $a1 = chi so cuoi
# Gia tri tra ve: khong co
# Thanh ghi su dung:
# $ra : bi lenh jal usage ghi de, nen cat len ngan xep o dau thu tuc va khoi phuc truoc khi jr $ra
# $t0 : giu tam dien nang cua thang
# $v0, $a0 : dat ma syscall va doi so khi in
# $sp : tru 4 de cap phat 1 tu, cuoi thu tuc cong 4 de tra ve gia tri ban dau
report:
  addi $sp, $sp, -4     # mo dau: cap phat khung 1 tu
  sw   $ra, 0($sp)      # cat dia chi tro ve main
  jal  usage            # $v0 = dien nang
  add  $t0, $v0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  lw   $ra, 0($sp)      # ket thuc: khoi phuc $ra
  addi $sp, $sp, 4      # giai phong khung
  jr   $ra

# usage: tinh dien nang tieu thu trong mot thang
# Tham so: $a0 = chi so dau, $a1 = chi so cuoi
# Gia tri tra ve: $v0 = dien nang (kWh) = $a1 - $a0
# Thanh ghi su dung: $a0, $a1 (doc), $v0 (ghi); thu tuc la nen khong can cat $ra
usage:
  sub  $v0, $a1, $a0
  jr   $ra
