.data
show_label1: .asciz "R(1) = "
show_label2: .asciz "R(2) = "
show_plus:   .asciz " + "
show_minus:  .asciz " - "
show_i:     .asciz " i"
show_nan:   .asciz "NaN"
show_inf:   .asciz "Inf"
show_line1: .space 64
show_line2: .space 64

.text

show:
    # Guarda registradores abaixo das raizes; s0 aponta para a pilha original.
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a0
    li s3, 0                  # indice da linha: 0 ou 1

    # A tela ja foi limpa antes de PLOT. Preserva o grafico.

show_row:
    la s2, show_line1
    la a1, show_label1
    beqz s3, show_prefix
    la s2, show_line2
    la a1, show_label2
show_prefix:
    mv a0, s2
    jal ra, show_append

    # Caso real: 12(s0) e 8(s0). Caso complexo: 12(s0) e 4(s0).
    flw fa0, 12(s0)
    beqz s3, show_real_part
    flw fa0, 8(s0)
    li t0, 1
    beq s1, t0, show_real_part
    flw fa0, 4(s0)
show_real_part:
    jal ra, show_sci4
    li t0, 1
    beq s1, t0, show_draw

    # Carrega a parte imaginaria correspondente, incluindo seu sinal.
    flw fa0, 8(s0)
    beqz s3, show_imag_part
    flw fa0, 0(s0)
show_imag_part:
    fmv.x.w t0, fa0
    la a1, show_plus
    bgez t0, show_imag_sign
    la a1, show_minus
show_imag_sign:
    jal ra, show_append
    fabs.s fa0, fa0            # sinal ja foi escrito como operador
    jal ra, show_sci4
    la a1, show_i
    jal ra, show_append

show_draw:
    mv a0, s2                 # endereco da string completa
    li a1, 8                  # x, em pixels
    slli a2, s3, 4
    addi a2, a2, 24            # y = 24 ou 40
    li a3, 0xff00             # fundo branco (ff), letras pretas (00)
    li a4, 0                  # frame 0
    li a7, 104                # print string GRAFICO do SYSTEMv24
    ecall
    addi s3, s3, 1
    li t0, 2
    blt s3, t0, show_row

    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32            # libera o frame de show
    addi sp, sp, 16            # retira as raizes, conforme o enunciado
    ret

# Copia a string a1 para a0. Retorna a0 apontando para o '\0'.
# Nao altera fa0 nem os registradores s*.
show_append:
    lbu t0, 0(a1)
    sb t0, 0(a0)
    beqz t0, show_append_end
    addi a0, a0, 1
    addi a1, a1, 1
    j show_append
show_append_end:
    ret

# float fa0 -> texto [-]d.ddddE[-]e, terminado em zero.
# a0 = destino; retorno a0 = endereco do terminador.
# Arredonda para quatro casas da mantissa; suporta zero, subnormais,
# negativos, Inf e NaN. Double e usado apenas no calculo da formatacao
# para reduzir erro acumulado ao normalizar; as raizes continuam float.
# Altera t0-t5, ft0-ft3, a1. Nao chama outras rotinas (salto final apenas).
show_sci4:
    fclass.s t5, fa0
    andi t2, t5, 768
    bnez t2, show_sci_nan
    fmv.x.w t2, fa0
    bgez t2, show_sci_positive
    li t3, '-'
    sb t3, 0(a0)
    addi a0, a0, 1
show_sci_positive:
    andi t2, t5, 129
    bnez t2, show_sci_inf
    fcvt.d.s ft0, fa0
    fabs.d ft0, ft0
    li t2, 10
    fcvt.d.w ft1, t2
    li t2, 1
    fcvt.d.w ft2, t2
    li t0, 0                  # expoente decimal
    andi t2, t5, 24            # +0 ou -0
    bnez t2, show_sci_scale
show_sci_big:
    flt.d t2, ft0, ft1
    bnez t2, show_sci_small
    fdiv.d ft0, ft0, ft1
    addi t0, t0, 1
    j show_sci_big
show_sci_small:
    flt.d t2, ft0, ft2
    beqz t2, show_sci_scale
    fmul.d ft0, ft0, ft1
    addi t0, t0, -1
    j show_sci_small
show_sci_scale:
    li t2, 10000
    fcvt.d.w ft3, t2
    fmul.d ft0, ft0, ft3
    fcvt.w.d t1, ft0, rne
    li t2, 100000
    blt t1, t2, show_sci_digits
    li t1, 10000               # 9.99996 arredonda para 1.0000E(e+1)
    addi t0, t0, 1
show_sci_digits:
    li t3, 10000
    divu t4, t1, t3
    remu t1, t1, t3
    addi t4, t4, '0'
    sb t4, 0(a0)
    li t4, '.'
    sb t4, 1(a0)
    addi a0, a0, 2
    li t3, 1000
    li t2, 10
show_sci_fraction:
    divu t4, t1, t3
    remu t1, t1, t3
    addi t4, t4, '0'
    sb t4, 0(a0)
    addi a0, a0, 1
    divu t3, t3, t2
    bnez t3, show_sci_fraction
    li t4, 'E'
    sb t4, 0(a0)
    addi a0, a0, 1
    bgez t0, show_sci_exp
    li t4, '-'
    sb t4, 0(a0)
    addi a0, a0, 1
    neg t0, t0
show_sci_exp:
    li t2, 10
    blt t0, t2, show_sci_exp_units
    divu t4, t0, t2
    addi t4, t4, '0'
    sb t4, 0(a0)
    addi a0, a0, 1
show_sci_exp_units:
    remu t4, t0, t2
    addi t4, t4, '0'
    sb t4, 0(a0)
    sb zero, 1(a0)
    addi a0, a0, 1
    ret
show_sci_nan:
    la a1, show_nan
    j show_append
show_sci_inf:
    la a1, show_inf
    j show_append
