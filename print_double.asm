.text
	# Lê um número do teclado
	li a7, 5
	ecall
	
	# Dobra o número digitado
	slli a0, a0, 1
	
	# Imprime o número no console
	li a7, 1
	ecall
	
	# Encerra o programa devidamente
	li a7, 10
	ecall
	