#iniciando vetor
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
#fim do inicio de vetor

#abrindo vetor auxiliar
addi $sp, $sp, -28
addi $s1, $sp, 0 
#fim do vetor auxiliar

#parametros do mergesort
addi $a0, $zero, 0 # indice inicial
addi $a1, $zero, 6 #indice fim

jal mergesort
j fim

mergesort:

  #reservar espaço do recursivo
  addi $sp, $sp, -20
  #RESERVA COISAS DA CHAMADA ANTERIOR
  sw $ra, 12($sp)
  sw $fp, 8($sp)
  #inidice do começo e do fim
  sw $a1, 4($sp)
  sw $a0, 0($sp)
  #RESERVA FRAME POINTER NOVO
  addi $fp, $sp, 0


  #coloca os indices iniciais e finais em t0 e t1
  lw $t0, 0($fp)
  lw $t1, 4($fp)
  #compara eles
  slt $t2, $t0, $t1
  beq $t2, $zero, retorno

  #dividir meio (do outro jeito não funcionava, assim ta indo)
  add $t3, $t0, $t1
  srl $t3, $t3, 1
  sw $t3, 16($fp)#guardando valor do meio

   #COLOCAR AQUI AS CHAMADAS RECURSIVAS
   #chamada inicio, meio
   lw $a0, 0($fp) #indice inicial
   lw $a1, 16($fp) #indice meio
   jal mergesort

  #chamada meio+1, fim
   lw $t0, 16($fp) #passa meio pra t0, não poluindo
   addi $a0, $t0, 1 #meio+1
   lw $a1, 4($fp)#indice fim
   jal mergesort    
   
  lw $a0, 0($fp) #indice inicial
  lw $a1, 16($fp) #indice meio
  lw $a2, 4($fp)#indice fim
  jal intercala:
   
  
#retorno da função
retorno:
lw $ra, 12($fp) #aq ele recupera o endereço pra voltar
lw $t0, 8($fp) ##recupera o indice da linha 54, não em fp pq fp a gente vai usar pro sp

addi $sp, $fp, 20 ##liberar espaço do -20
addi $fp, $t0, 0 #restaurar o ultimo fp
jr $ra #retornar

#INTERCALA
intercala:

addi $t0, $a0, 0 #i = inicio
addi  $t1, $a1, 1 #j = meio
addi $t2, $a2, 0 #ultimo indice
sub $t3, $t2, $t0 #ultimo - inicio
addi $t3, $t3, 1 #ultimo-inicio+1
addi $t4, $zero, 0 #k=0

#abrindo for (int k = 0; k < tamanho; k++)
intercala_for:
slt $t5, $t3, $t4
beq $t5, $zero, intercala_fim_for

#intercala if1
#verifica j>fim, slt faz  1 se a<b
slt $t5, $t1, $t2
beq $t5, $zero, if_sim
j_verifica_dois
verifica_if_dois:
#verifica i<=meio
slt $t5, $t2, $t1
beq $t5, $zero, and
j fim_if
#verifica vetor[i] <= vetor[j]
sll $t5, $t0, 2
lw $t6, 0($t5) #t6 recebe valor no endereço de i vezes 4
sll $t5, $t1, 2
lw $t7, 0($t5) #t7 recebe valor de j

slt $t5, $t7, $t6 #verifica de vamo
beq $t5, $zero, dentro_if
j fim_if

dentro_if:

beq $t5, $zero, dentro_if:
dentro_if:

fim_if:

#intercala_for+1
addi $t4, $t4 1
j intercala_for

# $t2 = tamanho
sll  $t3, $t2, 2     # $t3 = tamanho * 4
add  $t3, $s1, $t3   # $t3 = endereço de vetorAux[tamanho]

# Para ler esse elemento:
lw   $t4, 0($t3)

# Para escrever nele, por exemplo, o valor de $t4:
sw   $t4, 0($t3)

#como a IA faz o primieiro if fo for

# if (j > fim)
slt  $t5, $t2, $t1       # $t5 = (fim < j)
beq  $t5, $zero, verifica_i

# j > fim: condição verdadeira
j    condicao_verdadeira

verifica_i:
# i <= meio equivale a !(meio < i)
slt  $t5, $t3, $t0       # $t5 = (meio < i)
beq  $t5, $zero, compara_valores

# i > meio: condição falsa
j    condicao_falsa

compara_valores:
# $t6 = vetor[i]
sll  $t6, $t0, 2
add  $t6, $s0, $t6
lw   $t6, 0($t6)

# $t7 = vetor[j]
sll  $t7, $t1, 2
add  $t7, $s0, $t7
lw   $t7, 0($t7)

# vetor[i] <= vetor[j] equivale a !(vetor[j] < vetor[i])
slt  $t5, $t7, $t6
beq  $t5, $zero, condicao_verdadeira

condicao_falsa:
    # código quando a condição é falsa
    j    fim_condicao

condicao_verdadeira:
    # código quando a condição é verdadeira

fim_condicao:



j fim

fim:
