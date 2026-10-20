# Teste separado: leia a, b e c, um por linha. Nao incluir em all.asm.

.text
.globl main
main:

MAIN:
	.include "MACROSv24.s"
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
	li a0, 0
	li a1, 0
	li a7, 148
	ecall
	# ========================================
	
	# Grafico ================================
	fmv.s fa1, fs0	# a
	fmv.s fa2, fs1	# b
	fmv.s fa3, fs2	# c
	jal PLOT
	# ========================================
	
	li a7, 10
	ecall
# Dependencias ===============================
.include "rotinas/plot.asm"
.include "quadratic_function.asm"
.include "SYSTEMv24.s"
# ============================================
