programa {
  /*
  Uma agência bancária possui vários clientes que podem fazer investimentos com rendimentos mensais, conforme a tabela a seguir:
 Faça um programa que leia o código do cliente, o tipo do investimento e o valor investido, e que calcule 
e mostre o rendimento mensal de acordo com o tipo do investimento. No final, o programa deverá mostrar o total investido e o total de juros pagos.
 A leitura terminará quando o código do cliente digitado for menor ou igual a 0.
*/
  funcao inicio() {
    inteiro codigo, tipo
    real valor, rendimento, totalInvestido, totalJuros

    totalInvestido = 0
    totalJuros = 0

    enquanto(verdadeiro){
      escreva("\nDigite o código do cliente (0 ou negativo para sair): ")
      leia(codigo)

      se(codigo <= 0){
        pare
      }

      escreva("Digite o tipo de investimento (1-Poupança, 2-Poupança Plus, 3-Fundos Renda Fixa): ")
      leia(tipo)

      escreva("Digite o valor investido: R$ ")
      leia(valor)

      se(tipo == 1){
        rendimento = valor * 0.015
      }senao se(tipo == 2){
        rendimento = valor * 0.02
      }senao se(tipo == 3){
        rendimento = valor * 0.04
      }senao{
        escreva("Tipo de investimento inválido!\n")
        rendimento = 0
      }

      escreva("Rendimento mensal do cliente ", codigo, ": R$ ", rendimento:6:2, "\n")

      totalInvestido = totalInvestido + valor
      totalJuros = totalJuros + rendimento
    }

    escreva("\n===== RESUMO =====\n")
    escreva("Total investido: R$ ", totalInvestido:6:2, "\n")
    escreva("Total de juros pagos: R$ ", totalJuros:6:2, "\n")
  }
}
