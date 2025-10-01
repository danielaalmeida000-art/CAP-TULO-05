programa {
  /*
  Foi feita uma pesquisa sobre a audiência de canal de TV em várias casas de uma cidade, em determinado dia. 
  Para cada casa consultada foi fornecido o número do canal (4, 5, 7, 12) e o número de pessoas que estavam assistindo àquele canal. 
  Se a televisão estivesse desligada, nada era anotado, ou seja, essa casa não entrava na pesquisa. Faça um programa que: 
 ■ leia um número indeterminado de dados (número do canal e número de pessoas que estavam as
sistindo); e
 ■ calcule e mostre a porcentagem de audiência de cada canal. 
Para encerrar a entrada de dados, digite o número do canal ZERO.
*/
  funcao inicio() {
    inteiro canal, pessoas
    inteiro totalPessoas
    inteiro canal4, canal5, canal7, canal12
    real perc4, perc5, perc7, perc12

    // Inicialização
    canal4 = 0
    canal5 = 0
    canal7 = 0
    canal12 = 0
    totalPessoas = 0

    // Entrada de dados
    enquanto(verdadeiro){
      escreva("Digite o número do canal (0 para encerrar): ")
      leia(canal)

      se(canal == 0){
        pare
      }

      escreva("Digite o número de pessoas assistindo: ")
      leia(pessoas)

      totalPessoas = totalPessoas + pessoas

      // Acumulando audiência por canal
      escolha(canal)
        caso 4:
          canal4 = canal4 + pessoas
        caso 5:
          canal5 = canal5 + pessoas
        caso 7:
          canal7 = canal7 + pessoas
        caso 12:
          canal12 = canal12 + pessoas
        caso contrario:
          escreva("Canal inválido, ignorado.\n")
      fimescolha
    }

    // Cálculo das porcentagens
    se(totalPessoas > 0){
      perc4 = (canal4 * 100.0) / totalPessoas
      perc5 = (canal5 * 100.0) / totalPessoas
      perc7 = (canal7 * 100.0) / totalPessoas
      perc12 = (canal12 * 100.0) / totalPessoas
    }senao{
      perc4 = 0
      perc5 = 0
      perc7 = 0
      perc12 = 0
    }

    // Saída de dados
    escreva("\n===== RESULTADO =====\n")
    escreva("Porcentagem de audiência do canal 4: ", perc4:4:2, "%\n")
    escreva("Porcentagem de audiência do canal 5: ", perc5:4:2, "%\n")
    escreva("Porcentagem de audiência do canal 7: ", perc7:4:2, "%\n")
    escreva("Porcentagem de audiência do canal 12: ", perc12:4:2, "%\n")
  }
}
