# Ho ten: Nguyen Quang Huy   MSSV: 25520717
# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  # >>> dat tham so va goi tier
  add  $a0, $v0, $zero  # tham so: dien nang vua doc
  jal  tier             # tra ve $v0 = bac gia
  # >>> in "Bac: " roi in ket qua cua tier
  add  $t0, $v0, $zero  # cat bac vao $t0 vi syscall se ghi de $v0
  li   $v0, 4
  la   $a0, msg
  syscall               # in "Bac: "
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall               # in bac gia
  li   $v0, 10
  syscall
# tier: xac dinh bac gia dien theo Bang 2
# Tham so: $a0 = dien nang (kWh)
# Gia tri tra ve: $v0 = bac gia (1..4)
# Thanh ghi su dung: $a0 (doc), $t1 (tam), $v0 (ghi); thu tuc la, khong dung ngan xep
tier:
  # >>> xac dinh bac theo Bang 2
  li   $v0, 1           # gia su bac 1
  slti $t1, $a0, 101    # $t1 = 1 neu kWh <= 100
  bne  $t1, $zero, tier_end
  li   $v0, 2           # gia su bac 2
  slti $t1, $a0, 151    # $t1 = 1 neu kWh <= 150
  bne  $t1, $zero, tier_end
  li   $v0, 3           # gia su bac 3
  slti $t1, $a0, 201    # $t1 = 1 neu kWh <= 200
  bne  $t1, $zero, tier_end
  li   $v0, 4           # con lai: tu 201 tro len la bac 4
tier_end:
  jr   $ra
