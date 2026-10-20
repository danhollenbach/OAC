.data                     # Abre a seção de memória para variáveis
msg: .string "hello world!\n\n" # Salva o texto (com 2 quebras de linha)

.text                     # Abre a seção de código executável
.globl main               # Indica ao Venus onde o programa começa

main:                     # Ponto de partida
  la a1, msg              # a1 recebe o endereço de memória do texto
  li a0, 4                # a0 recebe 4 (Comando: Imprimir texto)
  ecall                   # Executa o comando e imprime na tela

  li a0, 10               # a0 recebe 10 (Comando: Encerrar programa)
  ecall                   # Executa o encerramento