programa {
  /*
  Uma loja utiliza o código V para transação à vista e P para transação a prazo. Faça um programa que receba 
o código e o valor de quinze transações, calcule e mostre: 
 ■ o valor total das compras à vista; 
 ■ o valor total das compras a prazo; 
 ■ o valor total das compras efetuadas; e
 ■ o valor da primeira prestação das compras a prazo juntas, sabendo-se que serão pagas em três vezes.
 */
  funcao inicio() {
    // Declaração de variáveis
    inteiro i, totalTransacoes
    caractere codigo
    real valor, totalVista, totalPrazo, totalGeral, primeiraPrestacao

    // Inicialização
    totalTransacoes = 15
    totalVista = 0
    totalPrazo = 0

    // Entrada das transações
    para(i = 1; i <= totalTransacoes; i++){
      escreva("Digite o código da transação (V - à vista, P - a prazo): ")
      leia(codigo)

      escreva("Digite o valor da transação: R$ ")
      leia(valor)

      se(codigo == "V" ou codigo == "v"){
        totalVista = totalVista + valor
      }senao se(codigo == "P" ou codigo == "p"){
        totalPrazo = totalPrazo + valor
      }senao{
        escreva("Código inválido, operação ignorada.\n")
      }
    }

    // Cálculo do total e da primeira prestação
    totalGeral = totalVista + totalPrazo
    primeiraPrestacao = totalPrazo / 3

    // Saída dos resultados
    escreva("\n===== RESULTADOS =====\n")
    escreva("Total das compras à vista: R$ ", totalVista:6:2, "\n")
    escreva("Total das compras a prazo: R$ ", totalPrazo:6:2, "\n")
    escreva("Total geral das compras: R$ ", totalGeral:6:2, "\n")
    escreva("Valor da primeira prestação das compras a prazo: R$ ", primeiraPrestacao:6:2, "\n")
  }
}
