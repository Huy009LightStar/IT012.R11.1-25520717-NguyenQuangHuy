# Ho va ten: Nguyen Quang Huy - MSSV: 25520717
# Ma nguon 3 -- bao cao cuoi ngay (du lieu va main)
# D = 7: aqi[15] doi tu 95 thanh 165 + 15*7 = 270
.data
# chi so AQI cua 24 gio: dong 1 la gio 0 den 11, dong 2 la gio 12 den 23
aqi:    .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
        .word  85,  80,  83,  270, 118, 152, 168, 155, 131, 108,  88,  70
cnt:    .word  0, 0, 0, 0, 0, 0      # so gio cua muc 1, 2, 3, 4, 5, 6
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
colon:  .asciiz ": "
hrs:    .asciiz " gio\n"
mbad:   .asciiz "Tu muc Kem tro len: "
m1:     .asciiz "Cao nhat: "
m2:     .asciiz " luc "
.align 2                             # can le 4 byte cho mang dia chi
names:  .word  n1, n2, n3, n4, n5, n6    # bang dia chi ten muc
.text
.globl main
main:
    li   $s0, 111           # hai gia tri dung de kiem tra
    li   $s1, 222           # viec bao toan thanh ghi

    # dem so gio theo tung muc
    la   $a0, aqi           # $a0 = dia chi mang aqi
    li   $a1, 24            # $a1 = so gio
    la   $a2, cnt           # $a2 = dia chi mang cnt
    jal  day_report
    add  $s2, $v0, $zero    # so gio tu muc Kem tro len

    # in so gio cua tung muc
    la   $a0, cnt
    jal  print_counts

    # in so gio tu muc Kem tro len
    li   $v0, 4
    la   $a0, mbad
    syscall
    li   $v0, 1
    add  $a0, $s2, $zero
    syscall
    li   $v0, 4
    la   $a0, hrs
    syscall

    # tim gio co AQI cao nhat
    la   $a0, aqi
    li   $a1, 24
    jal  max_hour
    add  $s3, $v0, $zero    # AQI cao nhat
    add  $s4, $v1, $zero    # gio cao nhat

    # in AQI cao nhat va gio tuong ung
    li   $v0, 4
    la   $a0, m1
    syscall
    li   $v0, 1
    add  $a0, $s3, $zero
    syscall
    li   $v0, 4
    la   $a0, m2
    syscall
    li   $v0, 1
    add  $a0, $s4, $zero
    syscall
    li   $v0, 4
    la   $a0, hrs
    syscall

    li   $v0, 10            # ket thuc chuong trinh
    syscall

# Ma nguon 4 -- cac thu tuc (dat sau Ma nguon 3)
# Thu tuc day_report: dem so gio theo tung muc trong ngay
# Tham so  : $a0 = dia chi mang aqi
#            $a1 = so gio
#            $a2 = dia chi mang cnt (6 phan tu, ban dau bang 0)
# Tra ve   : $v0 = so gio co muc >= 3
#            (voi moi gio co muc k thi cnt[k-1] tang 1)
# Thanh ghi: $s0 = dia chi aqi
#            $s1 = so gio
#            $s2 = dia chi cnt
#            $s3 = chi so gio i
#            $s4 = bien dem so gio co muc >= 3
#            $t0 = dia chi aqi[i]
#            $t1 = dia chi cnt[muc-1]
#            $t2 = gia tri cnt[muc-1]
#            $t3 = ket qua so sanh muc < 3
#            $a0 = tham so truyen cho aqi_level
#            $v0 = muc do aqi_level tra ve
#            $ra = dia chi tro ve, $sp = con tro ngan xep
# Ngan xep : khung 24 byte, cat $ra, $s0, $s1, $s2, $s3, $s4
day_report:
    # >>> mo dau: cap phat khung, cat $ra va cac $s se dung
    addi $sp, $sp, -24
    sw   $ra, 20($sp)
    sw   $s0, 16($sp)
    sw   $s1, 12($sp)
    sw   $s2, 8($sp)
    sw   $s3, 4($sp)
    sw   $s4, 0($sp)
    # >>> chep tham so sang $s; i = 0; dem = 0
    add  $s0, $a0, $zero    # $s0 = dia chi aqi
    add  $s1, $a1, $zero    # $s1 = so gio n
    add  $s2, $a2, $zero    # $s2 = dia chi cnt
    li   $s3, 0             # i = 0
    li   $s4, 0             # dem = 0
dr_loop:
    # >>> thoat neu i == so gio
    beq  $s3, $s1, dr_done
    # >>> $a0 = aqi[i]; goi aqi_level
    sll  $t0, $s3, 2        # 4 * i
    add  $t0, $t0, $s0      # dia chi aqi[i]
    lw   $a0, 0($t0)        # $a0 = aqi[i]
    jal  aqi_level          # $v0 = muc cua gio i
    # >>> cnt[muc - 1] = cnt[muc - 1] + 1  (lw, addi, sw)
    addi $t1, $v0, -1       # muc - 1
    sll  $t1, $t1, 2        # 4 * (muc - 1)
    add  $t1, $t1, $s2      # dia chi cnt[muc-1]
    lw   $t2, 0($t1)        # doc
    addi $t2, $t2, 1        # sua
    sw   $t2, 0($t1)        # ghi
    # >>> neu muc >= 3 thi dem = dem + 1
    slti $t3, $v0, 3        # $t3 = 1 neu muc < 3
    bne  $t3, $zero, dr_skip
    addi $s4, $s4, 1        # dem = dem + 1
dr_skip:
    # >>> i = i + 1, quay lai dr_loop
    addi $s3, $s3, 1
    j    dr_loop
dr_done:
    # >>> $v0 = dem
    add  $v0, $s4, $zero
    # >>> ket thuc: khoi phuc thanh ghi, giai phong khung
    lw   $ra, 20($sp)
    lw   $s0, 16($sp)
    lw   $s1, 12($sp)
    lw   $s2, 8($sp)
    lw   $s3, 4($sp)
    lw   $s4, 0($sp)
    addi $sp, $sp, 24
    jr   $ra

# Thu tuc aqi_level: xac dinh muc chat luong khong khi (Bang 1)
# Tham so  : $a0 = chi so AQI (tu 0 den 500)
# Tra ve   : $v0 = muc (tu 1 den 6)
# Thanh ghi: $a0 = chi so AQI (chi doc)
#            $v0 = muc ket qua
#            $t0 = ket qua so sanh voi nguong
#            $ra = dia chi tro ve
# Ngan xep : khong dung (thu tuc la)
aqi_level:
    li   $v0, 1             # gia dinh muc 1
    slti $t0, $a0, 51       # AQI <= 50 ?
    bne  $t0, $zero, al_done
    li   $v0, 2
    slti $t0, $a0, 101      # AQI <= 100 ?
    bne  $t0, $zero, al_done
    li   $v0, 3
    slti $t0, $a0, 151      # AQI <= 150 ?
    bne  $t0, $zero, al_done
    li   $v0, 4
    slti $t0, $a0, 201      # AQI <= 200 ?
    bne  $t0, $zero, al_done
    li   $v0, 5
    slti $t0, $a0, 301      # AQI <= 300 ?
    bne  $t0, $zero, al_done
    li   $v0, 6             # con lai: muc 6
al_done:
    jr   $ra

# Thu tuc max_hour: tim gia tri lon nhat trong mang va chi so cua no
# Tham so  : $a0 = dia chi phan tu dau cua mang
#            $a1 = so phan tu (>= 1)
# Tra ve   : $v0 = gia tri lon nhat
#            $v1 = chi so cua no, tinh tu $a0 (neu co nhieu gia tri bang nhau, lay chi so nho nhat)
# Thanh ghi: $a0 = dia chi mang (chi doc)
#            $a1 = so phan tu (chi doc)
#            $v0 = max hien tai
#            $v1 = chi so cua max
#            $t0 = chi so i
#            $t1 = dia chi a[i]
#            $t2 = gia tri a[i]
#            $t3 = ket qua so sanh max < a[i]
#            $ra = dia chi tro ve
# Ngan xep : khong dung (thu tuc la)
max_hour:
    lw   $v0, 0($a0)        # max = a[0]
    li   $v1, 0             # chi so cua max = 0
    li   $t0, 1             # i = 1
mh_loop:
    beq  $t0, $a1, mh_done  # thoat khi i == n
    sll  $t1, $t0, 2        # 4 * i
    add  $t1, $t1, $a0      # dia chi a[i]
    lw   $t2, 0($t1)        # $t2 = a[i]
    slt  $t3, $v0, $t2      # 1 neu max < a[i]
    beq  $t3, $zero, mh_next
    add  $v0, $t2, $zero    # cap nhat max
    add  $v1, $t0, $zero    # cap nhat chi so
mh_next:
    addi $t0, $t0, 1        # i = i + 1
    j    mh_loop
mh_done:
    jr   $ra

# Thu tuc print_counts (cho san): in so gio cua tung muc
# Tham so  : $a0 = dia chi mang cnt
# Tra ve   : khong co
# Thanh ghi: $t0 = con tro vao cnt
#            $t1 = con tro vao names
#            $t2 = so muc con lai
#            $a0, $v0 = dung cho syscall
#            $ra = dia chi tro ve
# Ngan xep : khong dung (thu tuc la)
print_counts:
    add  $t0, $a0, $zero    # con tro vao cnt
    la   $t1, names         # con tro vao bang ten muc
    li   $t2, 6             # so muc con lai
pc_loop:
    beq  $t2, $zero, pc_done
    li   $v0, 4
    lw   $a0, 0($t1)        # ten muc
    syscall
    la   $a0, colon
    syscall
    li   $v0, 1
    lw   $a0, 0($t0)        # so gio cua muc
    syscall
    li   $v0, 4
    la   $a0, hrs
    syscall
    addi $t0, $t0, 4        # sang phan tu cnt tiep theo
    addi $t1, $t1, 4        # sang ten muc tiep theo
    addi $t2, $t2, -1
    j    pc_loop
pc_done:
    jr   $ra
