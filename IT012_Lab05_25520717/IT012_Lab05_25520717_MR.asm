# Ho ten: Nguyen Quang Huy   MSSV: 25520717
# Mo Rong -- thu tuc de quy sum_rec
.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
mt:        .asciiz "Tong: "
nl:        .asciiz "\n"
.text
.globl main
main:
  la   $a0, usage_arr      # dia chi phan tu dau
  li   $a1, 12             # so phan tu
  jal  sum_rec
  add  $t0, $v0, $zero     # cat tong truoc khi syscall ghi de $v0
  li   $v0, 4
  la   $a0, mt
  syscall                  # in "Tong: "
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall                  # in tong
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# sum_rec: tinh tong cac phan tu cua mang bang de quy
# Tham so: $a0 = dia chi phan tu dau, $a1 = so phan tu (n)
# Gia tri tra ve: $v0 = tong cac phan tu
# Thanh ghi su dung (khung ngan xep 8 byte):
# $ra : dia chi tro ve, bi loi goi de quy jal sum_rec ghi de (cat o 4($sp))
# $s0 : giu gia tri phan tu dau qua loi goi de quy (cat o 0($sp))
# $a0, $a1 : truyen tham so (dia chi phan tu ke tiep va n - 1) cho loi goi de quy
# $v0 : nhan ket qua de quy va tra ve tong
# $sp : tru 8 de cap phat khung 2 tu, cuoi thu tuc cong 8 de tra ve gia tri ban dau
sum_rec:
  addi $sp, $sp, -8        # mo dau: cap phat khung 2 tu
  sw   $ra, 4($sp)         # cat dia chi tro ve
  sw   $s0, 0($sp)         # cat $s0 cua thu tuc goi
  beq  $a1, $zero, base    # n = 0 thi tong = 0
  lw   $s0, 0($a0)         # $s0 = phan tu dau
  addi $a0, $a0, 4         # tro sang phan tu ke tiep
  addi $a1, $a1, -1        # con n - 1 phan tu
  jal  sum_rec             # $v0 = tong n - 1 phan tu con lai
  add  $v0, $v0, $s0       # tong = phan tu dau + tong phan con lai
  j    done
base:
  li   $v0, 0
done:
  lw   $s0, 0($sp)         # ket thuc: khoi phuc
  lw   $ra, 4($sp)
  addi $sp, $sp, 8         # giai phong khung
  jr   $ra
