main:

  # iniciando vetor
  
  addi $sp, $sp, -28
  addi $s0, $sp, 0
  
  addi $t0, $zero, 38
  sw $t0, 0($s0)
  
  addi $t0, $zero, 27
  sw $t0, 4($s0)
  
  addi $t0, $zero, 43
  sw $t0, 8($s0)
  
  addi $t0, $zero, 3
  sw $t0, 12($s0)
  
  addi $t0, $zero, 9
  sw $t0, 16($s0)
  
  addi $t0, $zero, 82
  sw $t0, 20($s0)
  
  addi $t0, $zero, 10
  sw $t0, 24($s0)
  
  # fim do inicio de vetor
  
  # abrindo vetor auxiliar
  addi $sp, $sp, -28
  addi $s1, $sp, 0 
  # fim do vetor auxiliar
  
  # parametros do mergesort
  addi $a0, $zero, 0 # indice inicial
  addi $a1, $zero, 6 # indice fim
  
  # chama a funcao mergesort
  jal mergesort
  j fim

mergesort:

  # reservar espaço de aloca 20 bytes de espaço na pilha
  addi $sp, $sp, -20 # guarda o ra, vetor, inicio, fim, fp
  
  # RESERVA COISAS DA CHAMADA ANTERIOR (salva ra e fp)
  sw $ra, 12($sp)
  sw $fp, 8($sp)
  # inidice do inicio e do fim
  sw $a0, 0($sp)
  sw $a1, 4($sp)

  # RESERVA FRAME POINTER NOVO (faz fp apontar para o mesmo valor de sp)
  addi $fp, $sp, 0

  # coloca os indices iniciais e finais em t0 e t1
  lw $t0, 0($fp) # início (o $a0 salvo)
  lw $t1, 4($fp) # fim    (o $a1 salvo)
  
  # Realiza a comparação
  # (inicio >= fim)
  slt $t2, $t0, $t1       # ($t0 < $t1), se $t0 < $t1, vai dar 1, caso contrário, vira 0 
  beq $t2, $zero, retorno # se $t2 == 0, pula para retorno

  # Realiza o calculo do meio

  add $t3, $t0, $t1 # inicio + fim
  srl $t3, $t3, 1   # (inicio + fim) / 2
  sw $t3, 16($fp)   # guarda o valor na memoria

  # COLOCAR AQUI AS CHAMADAS RECURSIVAS
   
  # chamada inicio, meio
  # mergeSort(vetor, inicio, meio)
  lw $a0, 0($fp)  # indice inicial
  lw $a1, 16($fp) # indice meio
  jal mergesort

  # chamada meio+1, fim
  # mergeSort(vetor, meio + 1, fim)
  lw $t0, 16($fp)  # passa meio pra t0, não poluindo
  addi $a0, $t0, 1 # meio + 1
  lw $a1, 4($fp)   # indice fim
  jal mergesort    
   
  lw $a0, 0($fp)  # indice inicial
  lw $a1, 16($fp) # indice meio
  lw $a2, 4($fp)  # indice fim
  jal intercala
  
# retorno da função
retorno:

  lw $ra, 12($fp) # aqui ele recupera o endereço pra voltar
  lw $t0, 8($fp)  # recupera o indice da linha 54, não em fp pq fp a gente vai usar pro sp
  
  addi $sp, $fp, 20 # liberar espaço do -20
  addi $fp, $t0, 0  # restaurar o ultimo fp
  jr $ra            # retornar

# INTERCALA
intercala:

  addi $t0, $a0, 0   # i = inicio
  addi  $t1, $a1, 1  # j = meio + 1
  addi $t2, $a2, 0   # ultimo indice
  sub $t3, $t2, $t0  # ultimo - inicio
  addi $t3, $t3, 1   # ultimo - inicio + 1
  addi $t4, $zero, 0 # k = 0

# abrindo for (int k = 0; k < tamanho; k++)
intercala_for:

  slt $t5, $t4, $t3
  beq $t5, $zero, intercala_fim_for

  # intercala if1
  # verifica j > fim, slt faz  1 se a < b
  slt $t5, $t2, $t1
  bne $t5, $zero, escolhe_esquerda

verifica_if_dois:

  # verifica i <= meio, a1 ainda guarda o meio, ent da pra usar ele aq
  slt $t5, $a1, $t0
  bne $t5, $zero, escolhe_direita
  
  # verifica vetor[i] <= vetor[j]
  # recuperando valor de v[i]
  sll $t5, $t0, 2
  add $t5, $s0, $t5 # soma o endereço inicial do vetor, q ta em s0
  lw $t6, 0($t5)    # t6 recebe valor no endereço de i vezes 4
  
  # recuperando valor de v[j]
  sll $t7, $t1, 2
  add $t7, $s0, $t7
  lw $t8, 0($t7) # t8 recebe valor de j
  
  # vetor[j] < vetor[i]
  slt $t9, $t8, $t6
  bne $t9, $zero, escolhe_direita # if
  j escolhe_esquerda # else


escolhe_esquerda:  #vetorAux[k] = vetor[i]; i++;

  # carrega vetor[i]
  sll $t5, $t0, 2
  add $t5, $s0, $t5
  lw  $t6, 0($t5)

  # acessa auxiliar
  sll $t5, $t4, 2
  add $t5, $s1, $t5
  # copiar vetor pro auxiliar
  sw $t6, 0($t5)
  # incrementar i
  addi $t0, $t0, 1
  j incrementa_k

escolhe_direita: #vetorAux[k] = vetor[j]; j++;

  # carrega vetor[j]
  sll $t5, $t1, 2
  add $t5, $s0, $t5
  lw  $t8, 0($t5)

  # mesma coisa mas mas usando j ao inves de i
  # acessa auxiliar[k]
  sll $t5, $t4, 2
  add $t5, $s1, $t5
  # copia vetor[j] para auxiliar[k]
  sw $t8, 0($t5)
  #avança j
  addi $t1, $t1, 1
  
incrementa_k:

    addi $t4, $t4, 1
    j intercala_for

intercala_fim_for:

    addi $t4, $zero, 0  # k = 0 novamente
    j intercala_for_2

# abrindo for_2 (int k = 0; k < tamanho; k++)
intercala_for_2:

  slt $t5, $t4, $t3
  beq $t5, $zero, intercala_fim_for2
  
  lw  $t9, 0($fp)      # recupera inicio
  add $t9, $t9, $t4    # índice inicio + k
  sll $t9, $t9, 2      # deslocamento em bytes
  add $t9, $s0, $t9    # endereço de vetor[inicio + k]
  
  # endereço de vetorAux[k]
  sll $t5, $t4, 2
  add $t5, $s1, $t5
  
  # copia vetorAux[k] para vetor[inicio + k]
  lw  $t6, 0($t5)      
  sw  $t6, 0($t9)   
  
  addi $t4, $t4, 1
  j intercala_for_2

intercala_fim_for2:

  jr $ra

fim:

  addi $t0, $zero, 0     # i = 0
  addi $t1, $zero, 7     # tamanho do vetor

imprime_for:

  slt $t2, $t0, $t1      # i < 7 
  beq $t2, $zero, imprime_fim #if sim imprimiu todos valores e acaba o programa

  sll $t3, $t0, 2        # multiplica por 4
  add $t3, $s0, $t3      # endereco de vetor[i]
  lw  $a0, 0($t3)        # a0 = vetor[i]

  addi $v0, $zero, 1     # syscall 1: imprimir numero
  syscall

  addi $a0, $zero, 32    # colocar espaço como parametro
  addi $v0, $zero, 11    # syscall 11: imprime espaço
  syscall

  addi $t0, $t0, 1       # i++
  j imprime_for

imprime_fim:

  syscall
