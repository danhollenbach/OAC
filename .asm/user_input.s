.data
prompt: .string "Digite algo: "
output: .string "Voce digitou: "
buffer: .space 64

.text
.globl main
main:
  li a0, 4
  la a1, prompt
  ecall

  li a0,8
  la a1, buffer
  li a2, 64
  ecall

  li a0, 4
  la a1, saida
  ecall

  li a0, 4
  la a1, buffer
  ecall

  li a0, 10
  ecall