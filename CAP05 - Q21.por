programa {
  /*
  Em uma eleição presidencial existem quatro candidatos. Os votos são informados por meio de código. 
Os códigos utilizados são:
 Faça um programa que calcule e mostre:
 ■ o total de votos para cada candidato; 
 ■ o total de votos nulos; 
 ■ o total de votos em branco; 
 Voto em branco
 ■ a porcentagem de votos nulos sobre o total de votos; e
 ■ a porcentagem de votos em branco sobre o total de votos. 
Para finalizar o conjunto de votos, tem-se o valor zero e, para códigos inválidos, o programa deverá 
mostrar uma mensagem.
*/
  funcao inicio() {
    inteiro voto
    inteiro total1, total2, total3, total4
    inteiro totalNulos, totalBrancos, totalVotos
    real percNulos, percBrancos

    // Inicialização
    total1 = 0
    total2 = 0
    total3 = 0
    total4 = 0
    totalNulos = 0
    totalBrancos = 0
    totalVotos = 0

    // Entrada de votos
    enquanto(verdadeiro){
      escreva("\nDigite o voto (0 para encerrar): ")
      leia(voto)

      se(voto == 0){
        pare
      }

      escolha(voto)
        caso 1:
          total1 = total1 + 1
        caso 2:
          total2 = total2 + 1
        caso 3:
          total3 = total3 + 1
        caso 4:
          total4 = total4 + 1
        caso 5:
          totalNulos = totalNulos + 1
        caso 6:
          totalBrancos = totalBrancos + 1
        caso contrario:
          escreva("Voto inválido! Ignorado.\n")
      fimescolha
    }

    // Total de votos
    totalVotos = total1 + total2 + total3 + total4 + totalNulos + totalBrancos

    // Cálculo das porcentagens
    se(totalVotos > 0){
      percNulos = (totalNulos * 100.0) / totalVotos
      percBrancos = (totalBrancos * 100.0) / totalVotos
    }senao{
      percNulos = 0
      percBrancos = 0
    }

    // Saída de dados
    escreva("\n===== RESULTADOS DA ELEIÇÃO =====\n")
    escreva("Total de votos candidato 1: ", total1, "\n")
    escreva("Total de votos candidato 2: ", total2, "\n")
    escreva("Total de votos candidato 3: ", total3, "\n")
    escreva("Total de votos candidato 4: ", total4, "\n")
    escreva("Total de votos nulos: ", totalNulos, "\n")
    escreva("Total de votos em branco: ", totalBrancos, "\n")
    escreva("Porcentagem de votos nulos: ", percNulos:4:2, "%\n")
    escreva("Porcentagem de votos em branco: ", percBrancos:4:2, "%\n")
  }
}
