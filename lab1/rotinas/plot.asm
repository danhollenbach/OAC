# Depende de FX em quadratic_function.asm.
.eqv DISPLAY_BASE 0xFF000000
.eqv WIDTH        320
.eqv HEIGHT       240
.eqv ORIGIN_X     160
.eqv ORIGIN_Y     120
.eqv AXIS_COLOR   0xFF      # Branco

.text

PLOT:
    addi sp, sp, -32
    sw   ra, 0(sp)
    sw   s0, 4(sp)
    sw   s1, 8(sp)
    sw   s2, 12(sp)
    sw   s3, 16(sp)
    fsw  fs0, 20(sp)
    fsw  fs1, 24(sp)
    fsw  fs2, 28(sp)

    li   s0, DISPLAY_BASE

    # 1. Desenhar o Eixo X (Y = 120, de X = 0 a 319)
    li   t0, ORIGIN_Y
    li   t1, WIDTH
    mul  t0, t0, t1             # Offset da linha 120
    add  t0, s0, t0             # Endereço inicial da linha do eixo X
    li   t2, 0
    li   t3, AXIS_COLOR

DRAW_X_AXIS:
    sb   t3, 0(t0)
    addi t0, t0, 1
    addi t2, t2, 1
    blt  t2, t1, DRAW_X_AXIS

    # 2. Desenhar o Eixo Y (X = 160, de Y = 0 a 239)
    li   t0, ORIGIN_X
    add  t0, s0, t0             # Endereço inicial da coluna do eixo Y
    li   t2, 0
    li   t1, HEIGHT
    li   t4, WIDTH              # 320 pixels . 1 byte = proxima linha

DRAW_Y_AXIS:
    sb   t3, 0(t0)
    add  t0, t0, t4
    addi t2, t2, 1
    blt  t2, t1, DRAW_Y_AXIS

    # 3. Calcular Escala de Y
    # variar X de -160 a +159 e achar o maior valor absoluto de Y
    li   s1, -160               # X inicial
    li   s2, 160                # X limite
    fmv.w.x fs0, zero           # Maior Y absoluto encontrado (inicia em 0.0)

AUTO_SCALE_LOOP:
    fcvt.s.w fa0, s1            # Converte X inteiro para float
    jal  FX                     # Chama a função matemática (retorna em fa0)
    
    # Pega valor absoluto de Y
    fabs.s ft0, fa0
    flt.s  t0, fs0, ft0         # Se o novo Y for maior que o máximo atual
    beqz   t0, SKIP_MAX
    fmv.s  fs0, ft0             # Atualiza o máximo

SKIP_MAX:
    addi s1, s1, 1
    blt  s1, s2, AUTO_SCALE_LOOP

    # Calcula fator de escala: Escala = 119.0 / Max_Y
    li   t0, 119
    fcvt.s.w fs1, t0            # margem para Y ficar entre 1 e 239
    fdiv.s fs2, fs1, fs0        # fs2 = fator de escala para caber na tela

    # 4. Plotar a Curva com Cores Aleatórias
    li   s1, -160               # Reinicia X para o laço de desenho

PLOT_LOOP:
    # Calcula Y real = f(X)
    fcvt.s.w fa0, s1
    jal  FX
    
    # Aplica a escala: Y_tela = Y_real * fator_escala
    fmul.s ft0, fa0, fs2
    fcvt.w.s t0, ft0            # Converte Y de volta para inteiro
    
    # Inverte Y para o sistema de coordenadas da tela (Y cresce para baixo) e soma a origem
    li   t1, ORIGIN_Y
    sub  t0, t1, t0             # y_tela = 120 - y_calculado

    # Verifica se Y estourou os limites da tela (0 a 239)
    bltz t0, NEXT_PIXEL
    li   t1, HEIGHT
    bge  t0, t1, NEXT_PIXEL

    # Gera cor aleatória (Syscall 41)
    li   a0, 0                 # Usa o mesmo gerador a cada pixel
    li   a7, 41
    ecall                       # Retorna valor aleatório em a0
    andi s3, a0, 0xFF          # Cor de 8 bits do RARS da UnB

    # Calcula o endereco do pixel: BASE + Y_tela * 320 + (X + 160)
    li   t1, WIDTH
    mul  t2, t0, t1             # Y_tela * 320
    addi t3, s1, ORIGIN_X       # X_tela = X + 160
    add  t2, t2, t3             # (Y_tela * 320) + X_tela
    add  t2, s0, t2             # Soma com endereço base
    
    # Desenha o pixel
    sb   s3, 0(t2)

NEXT_PIXEL:
    addi s1, s1, 1
    blt  s1, s2, PLOT_LOOP

    # 5. Finalizar e Retornar
    lw   ra, 0(sp)
    lw   s0, 4(sp)
    lw   s1, 8(sp)
    lw   s2, 12(sp)
    lw   s3, 16(sp)
    flw  fs0, 20(sp)
    flw  fs1, 24(sp)
    flw  fs2, 28(sp)
    addi sp, sp, 32
    ret
