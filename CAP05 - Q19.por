programa {
  /*
  Faça um programa que receba o tipo da ação, ou seja, uma letra a ser comercializada na bolsa de valores, o preço de compra e o preço de venda de cada ação e 
  que calcule e mostre: 
 ■ o lucro de cada ação comercializada; 
 ■ a quantidade de ações com lucro superior a R$ 1.000,00; 
 ■ a quantidade de ações com lucro inferior a R$ 200,00; 
 ■ o lucro total da empresa. 
Finalize com o tipo de ação ‘F’.
*/
  funcao inicio() {
    caractere tipoAcao
    real precoCompra, precoVenda, lucro, lucroTotal
    inteiro qtdLucroMaior1000, qtdLucroMenor200

    // Inicialização
    lucroTotal = 0
    qtdLucroMaior1000 = 0
    qtdLucroMenor200 = 0

    // Entrada de dados
    enquanto(verdadeiro){
      escreva("\nDigite o tipo da ação (F para finalizar): ")
      leia(tipoAcao)
      
      se(tipoAcao == "F" ou tipoAcao == "f"){
        pare
      }

      escreva("Digite o preço de compra: R$ ")
      leia(precoCompra)
      escreva("Digite o preço de venda: R$ ")
      leia(precoVenda)

      // Cálculo do lucro
      lucro = precoVenda - precoCompra
      lucroTotal = lucroTotal + lucro

      // Contagem de lucros superiores e inferiores
      se(lucro > 1000){
        qtdLucroMaior1000 = qtdLucroMaior1000 + 1
      }
      se(lucro < 200){
        qtdLucroMenor200 = qtdLucroMenor200 + 1
      }

      // Exibindo lucro da ação
      escreva("Lucro da ação ", tipoAcao, ": R$ ", lucro:6:2, "\n")
    }

    // Saída final
    escreva("\n===== RESULTADOS =====\n")
    escreva("Quantidade de ações com lucro > R$ 1000,00: ", qtdLucroMaior1000, "\n")
    escreva("Quantidade de ações com lucro < R$ 200,00: ", qtdLucroMenor200, "\n")
    escreva("Lucro total da empresa: R$ ", lucroTotal:6:2, "\n")
  }
}
