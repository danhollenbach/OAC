.text
	# Lê um número do teclado
	li a7, 5
	ecall
	
	# Bota o primeiro número em um registrador
	mv t0, a0
	
	# Lê um número do teclado
	li a7, 5
	ecall
	
	# Bota o primeiro número em um registrador
	mv t1, a0
	
	# Multiplica os dois números digitados
	mul a0, t0, t1
	
	# Imprime o número no console
	li a7, 1
	ecall
	
	# Encerra o programa devidamente
	li a7, 10
	ecall
	
