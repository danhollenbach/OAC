.text
BHASKARA:
#	======== Fórmula =======
# 	- b +/- raiz de delta
# 	---------------------
#		  2a 
#	========================

	# Parâmetros ===============================
	fmv.s fs0, fa0	# a
	fmv.s fs1, fa1	# b
	fmv.s fs2,fa2	# c
	# ==========================================
	
	li t0, -1	# (-1)
	fcvt.s.w ft0, t0	# float(-1)
	
	# (- b) ====================================
	fmul.s ft1, fs1, ft0	# (b) * (-1) = (- b)
	# ==========================================
	
	# Delta===================================
	# --------------- Fórmula ----------------
	# 	    bˆ2 - 4 . a . c
	# ----------------------------------------
	fmul.s ft2, fs1, fs1	# (b) * (b) = b^2
	# 4 . a . c = 4 . (a . c)
	fmul.s ft3, fs0, fs2	# (a . c)
	li t4, 4
	fcvt.s.w ft4, t4
	fmul.s ft3, ft3, ft4  	# 4 . (a . c)
	# (4 . (a . c)) . (-1)/
	fmul.s ft3, ft3, ft0	# - (4 . a . c)
	# bˆ2 - 4 . a . c
	fadd.s fs3, ft2, ft3	# delta
	# =======================================
	
	# 2a ====================================
	li t4, 2 
  	fcvt.s.w ft4, t4
  	fmul.s fs4, fs0, ft4
	# =======================================	
	
	# Real ou Complexo? =====================
	j REAL_OR_COMPLEX

REAL:
	li a0, 1
	j ROOTS
	
REAL_OR_COMPLEX:
	li t4, 0
	fcvt.s.w ft4,t4
	flt.s t4, fs3, ft4
	beqz t4, REAL
	li a0, 2
	j COMPLEX_ROOTS
	# =======================================
	
	# Raízes ================================
ROOTS:
	fsqrt.s ft4, fs3	# raiz de delta
	
	# Dividir os dois casos (- b + raiz de delta) / 2a) e (- b - raiz de delta) / 2a)
	
	# 1. (- b + raiz de delta) / 2a) 
	fadd.s ft5, ft1, ft4	# (- b) + raiz de delta
	fdiv.s ft6, ft5, fs4	# (- b + raiz de delta) / 2a
	addi sp, sp, -16	# Pilha
	fsw ft6, 12(sp)	# Primeira raíz na pilha
	
	# 2. (- b - raiz de delta) / 2a)
	fmul.s ft4, ft4, ft0	# (- raiz de delta)
	fadd.s ft5, ft1, ft4	# (- b) + (- raiz de delta) = (- b - raiz de delta)
	fdiv.s ft6, ft5, fs4	# (- b - raiz de delta) / 2a
	fsw ft6, 8(sp)	# Segunda raiz na pilha
	
	ret

COMPLEX_ROOTS:
	# ==================== Manipulação Algébrica ===========================
	# (-b +/- raiz de delta) / 2a = 
	# -b / 2a (parte real) 
	# +/- 
	# raiz de delta / 2a (parte imaginária)
	# ======================================================================
	 
	# ======================== Parte Real ==================================
	fdiv.s fs5, ft1, fs4	# -b / 2a
	# ======================================================================
	
	# ======================= Parte Imaginária ===============================
	# Raiz de numero negativo vai ser igual a raiz do número natural vezes i
	fmul.s ft4, fs3, ft0
	fsqrt.s ft4, ft4	# raiz de delta
	fdiv.s fs6, ft4, fs4
	# ======================================================================
	
	# Dividir os dois casos (+/-)
	# 1. (+) 
	# (- b / 2a) + (raiz de delta / 2a)
	addi sp, sp, -16	# Pilha
	fsw fs5, 12(sp)		# Parte real da raíz na pilha
	fsw fs6, 8(sp)		# Parte imaginária da raiz na pilha
	# 2. (-) 
	# (- b / 2a) - (raiz de delta / 2a)
	fsw fs5, 4(sp)
	fmul.s ft6, fs6, ft0
	fsw ft6, 0(sp)
	
	ret