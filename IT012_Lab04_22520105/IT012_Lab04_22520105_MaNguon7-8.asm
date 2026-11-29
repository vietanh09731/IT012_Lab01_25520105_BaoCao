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

# Ma nguon 8 – dien nang tung thang
.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang
Loop:
  beq  $s2, $s3, Done   # thoat neu i == n
  sll  $t1, $s2, 2      # $t1 = 4 * i
  add  $t2, $t1, $s0    # $t2 = dia chi reading[i]
  lw   $t3, 0($t2)      # $t3 = reading[i]
  lw   $t4, 4($t2)      # $t4 = reading[i+1]
  sub  $t5, $t4, $t3    # $t5 = dien nang thang i+1
  add  $t6, $t1, $s1    # $t6 = dia chi usage[i]
  sw   $t5, 0($t6)      # usage[i] = $t5
  li   $v0, 4
  la   $a0, m1
  syscall               # in "Thang "
  li   $v0, 1
  addi $a0, $s2, 1
  syscall               # in i+1
  li   $v0, 4
  la   $a0, m2
  syscall               # in ": "
  li   $v0, 1
  add  $a0, $t5, $zero
  syscall               # in dien nang
  li   $v0, 4
  la   $a0, nl
  syscall               # xuong dong
  addi $s2, $s2, 1      # i = i + 1
  j    Loop             # quay lai Loop
Done:
  li   $v0, 10
  syscall