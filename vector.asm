.data
	out: .string "Modulo="
.text
	# V = (x,y)
	# x = ft0
	# y = ft1
	
	# Lê um float
	li a7, 6
	ecall
	
	# (x, 0)
	fmv.s ft0, fa0
	fmv.s fs0, fa0	# Guarda valor digital sem modificações
	
	# Lê um float
	li a7, 6
	ecall
	
	# (0, y)
	fmv.s ft1, fa0
	fmv.s fs1, fa0	# Guarda valor digital sem modificações
	
	# (x, 0) + (0, y) = (x, y)
	# ft0 + ft1 = V
	
	#====================================Fórmula=========================================
	# Módulo de um vetor é igual a raiz quadrada da soma dos quadrados de seus elementos
	#====================================================================================
	
	# x^2
	fmul.s ft0, ft0, ft0
	
	# y^2
	fmul.s ft1, ft1, ft1
	
	# x^2 + y^2
	fadd.s fs2, ft0, ft1
	
	# raiz de x^2 + y^2 (módulo do vetor)
	fsqrt.s fs3, fs2
	
	#================================Output=============================================
	
	# Imprime (x,0)
	fmv.s fa0, fs0
	li a7,2
	ecall
	
	# Quebra de linha
	li a0, 10
	li a7, 11
	ecall
	
	# Imprime (0,y)
	fmv.s fa0, fs1
	li a7,2
	ecall
	
	# Quebra de linha
	li a0, 10
	li a7, 11
	ecall
	
	# Imprime Modulo=
	la a0, out
	li a7, 4
	ecall
	
	# Imprime o módulo
	fmv.s fa0, fs3
	li a7,2
	ecall
	
	# Encerra o programa
	li a7, 10
	ecall
	