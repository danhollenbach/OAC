# As funcoes ficam em rotinas/; a biblioteca da UnB fica nesta pasta.
.text

MAIN:
	.include "MACROSv24.s"

LER:
	# Leitura de a, b e c =====================
	li a7, 6
	ecall
	fmv.s fs0, fa0	# a
	
	li a7, 6
	ecall
	fmv.s fs1, fa0	# b
	
	li a7, 6
	ecall
	fmv.s fs2, fa0	# c
	# ========================================
	
	# Limpar a tela ===========================
	li a0, 0	# Fundo preto
	li a1, 0	# Frame 0
	li a7, 148
	ecall
	# ========================================
	
	# Grafico ================================
	# FX recebe x em fa0 e a, b, c em fa1-fa3
	fmv.s fa1, fs0	# a
	fmv.s fa2, fs1	# b
	fmv.s fa3, fs2	# c
	jal PLOT
	# ========================================
	
	# Raizes =================================
	fmv.s fa0, fs0	# a
	fmv.s fa1, fs1	# b
	fmv.s fa2, fs2	# c
	jal BHASKARA
	# ========================================
	
	# Exibicao ===============================
	# a0 contem o tipo; show retira as raizes da pilha
	jal show
	# ========================================
	
	j LER

# Funcoes ====================================
.include "rotinas/plot.asm"
.include "quadratic_function.asm"
.include "bhaskara.asm"
.include "rotinas/show.asm"
.include "SYSTEMv24.s"
# ============================================
