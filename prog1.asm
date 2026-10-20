.data
    str_newline: .asciz "\n"
    str_primo:   .asciz "Primo("
    str_igual:   .asciz ")="

.text
    # 1. Lê o N do teclado
    li a7, 5            # Serviço 5: ReadInt[cite: 3]
    ecall
    mv s0, a0           # Guarda o N em s0
    
    # 4. Verifica a condição 0 < N < 10000
    blez s0, EXIT       # Se N <= 0, pula direto para o fim do programa
    li t0, 10000
    bge s0, t0, EXIT    # Se N >= 10000, pula direto para o fim do programa
    
    # 5. Inicializa as variáveis para a busca do primo
    li s1, 0            # s1 = contador_primos (quantos já achamos)
    li s2, 2            # s2 = num (o número atual testado, começa em 2)

MAIN_LOOP:
    # Prepara para testar se 's2' é primo
    li t0, 2            # t0 = divisor (i = 2)

CHECK_PRIME:
    # Condição de parada do teste: se (i * i > num), é primo
    mul t1, t0, t0      # t1 = i * i
    bgt t1, s2, IS_PRIME 
    
    # Verifica o resto da divisão: se (num % i == 0), não é primo
    rem t2, s2, t0      
    beqz t2, NOT_PRIME  
    
    # Incrementa o divisor (i++) e repete o teste
    addi t0, t0, 1
    j CHECK_PRIME

IS_PRIME:
    # Incrementa o contador e verifica se chegamos no N-ésimo
    addi s1, s1, 1      
    beq s1, s0, FOUND   

NOT_PRIME:
    # Passa para o próximo número
    addi s2, s2, 1      
    j MAIN_LOOP         

# =========================================================
# BLOCO DE IMPRESSÃO DO RESULTADO
# =========================================================
FOUND:
    # Imprime "Primo("
    la a0, str_primo
    li a7, 4
    ecall
    
    # Imprime o número N
    mv a0, s0
    li a7, 1
    ecall
    
    # Imprime ")="
    la a0, str_igual
    li a7, 4
    ecall
    
    # Imprime o N-ésimo primo encontrado (s2)
    mv a0, s2
    li a7, 1
    ecall
    
    # Imprime a quebra de linha final
    la a0, str_newline
    li a7, 4
    ecall

# =========================================================
# ENCERRAMENTO
# =========================================================
EXIT:
    # Encerra o programa devidamente com código 0
    li a7, 10           # Serviço 10: Exit[cite: 3]
    ecall