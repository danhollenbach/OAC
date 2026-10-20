.data
	arr: .space 40
.text
	# ============Array and lenght=============
	la t0, arr	# Carrega o endereço do vetor em t0
	li t1, 10	# Carrega o tamanho do vetor em t1
	
	# ===============Inputs====================
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 0(t0)
	
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 4(t0)
	
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 8(t0)
	
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 12(t0)
	
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 16(t0)
	
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 20(t0)
	
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 24(t0)
	
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 28(t0)
	
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 32(t0)
	 
	# Lê um número do teclado e guarda o número
	li a7, 5
	ecall
	sw a0, 36(t0)
	
	# ========= Sorting the array ==============
	# lenght = 10
	# for i = 0, i < l, i++
	# 	for j = 0, j < l - i - 1, j++
	# 		if arr[j] > arr[j++]
	# 			tmp = arr[j]
	# 			arr[j] = arr{j++}
	# 			arr[j++] = tmp
	# -----------------------------------------
	# i = 0
	mv t2, zero	# t2 como contador i
	
OUTER_LOOP: 
	bge t2, t1, PRINT_ARR	# Saí do OUTER_LOOP
	mv t3, zero	# j = 0
	
	# Cálculo de limite (l - i - 1)
	sub t4, t1, t2
	addi t4, t4, -1
	
	# Cria um ponteiro temporário para operarmos sem mudar o endreço original do vetor
	mv t5, t0
	
INNER_LOOP:
	bge t3, t4, INNER_END # Saí do Loop se a condiçao não for mais válida
	
	# Carrega arr[j] e arr[j++]
	lw s0, 0(t5)
	lw s1, 4(t5)
	
	bge s0, s1, SWAP
	j CONTINUE

SWAP:
	sw s1, 0(t5)
	sw s0, 4(t5)
	
CONTINUE:
	addi t5, t5, 4	# Avança um endereço de memória (4 bytes)
	addi t3, t3, 1	# incrementa o j (j++)
	
	j INNER_LOOP
	
INNER_END:
	addi t2, t2, 1	# Incrementa i (i++)
	j OUTER_LOOP
	
PRINT_ARR: 	
	
	# ============ Print Array =================
	# Carrega e imprime o elemento 1
	lw a0, 0(t0)
	li a7, 1
	ecall
	
	li a0, 32       # 32 é o código ASCII para o espaço (' ')
	li a7, 11       # 11 é o código ecall para imprimir um caractere
	ecall
	
	
	# Carrega e imprime o elemento 2
	lw a0, 4(t0)
	li a7, 1
	ecall
	
	li a0, 32       # 32 é o código ASCII para o espaço (' ')
	li a7, 11       # 11 é o código ecall para imprimir um caractere
	ecall
	
	# Carrega e imprime o elemento 3
	lw a0, 8(t0)
	li a7, 1
	ecall
	
	li a0, 32       # 32 é o código ASCII para o espaço (' ')
	li a7, 11       # 11 é o código ecall para imprimir um caractere
	ecall
	
	# Carrega e imprime o elemento 4
	lw a0, 12(t0)
	li a7, 1
	ecall
	
	li a0, 32       # 32 é o código ASCII para o espaço (' ')
	li a7, 11       # 11 é o código ecall para imprimir um caractere
	ecall
	
	# Carrega e imprime o elemento 5
	lw a0, 16(t0)
	li a7, 1
	ecall
	
	li a0, 32       # 32 é o código ASCII para o espaço (' ')
	li a7, 11       # 11 é o código ecall para imprimir um caractere
	ecall
	
	# Carrega e imprime o elemento 6
	lw a0, 20(t0)
	li a7, 1
	ecall
	
	li a0, 32       # 32 é o código ASCII para o espaço (' ')
	li a7, 11       # 11 é o código ecall para imprimir um caractere
	ecall
	
	# Carrega e imprime o elemento 7
	lw a0, 24(t0)
	li a7, 1
	ecall
	
	li a0, 32       # 32 é o código ASCII para o espaço (' ')
	li a7, 11       # 11 é o código ecall para imprimir um caractere
	ecall
	
	# Carrega e imprime o elemento 8
	lw a0, 28(t0)
	li a7, 1
	ecall
	
	li a0, 32       # 32 é o código ASCII para o espaço (' ')
	li a7, 11       # 11 é o código ecall para imprimir um caractere
	ecall
	
	# Carrega e imprime o elemento 9
	lw a0, 32(t0)
	li a7, 1
	ecall
	
	li a0, 32       # 32 é o código ASCII para o espaço (' ')
	li a7, 11       # 11 é o código ecall para imprimir um caractere
	ecall
	 
	# Carrega e imprime o elemento 10
	lw a0, 36(t0)
	li a7, 1
	ecall
	
	# ==================Exit====================
	# Encerra o programa devidamente
	li a7, 10
	ecall
	
