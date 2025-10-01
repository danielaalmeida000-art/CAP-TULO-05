programa {
  /*
  Faça um programa que receba um conjunto de valores inteiros e positivos, calcule e mostre o maior e o menor valor do conjunto. Considere que:
 ■ para encerrar a entrada de dados, deve ser digitado o valor zero; 
 ■ para valores negativos, deve ser enviada uma mensagem; 
 ■ os valores negativos ou iguais a zero não entrarão nos cálculos. 
 */
  funcao inicio() {
    inteiro valor, maior, menor
    logico primeiro
    primeiro = verdadeiro

    enquanto(verdadeiro){
      escreva("\nDigite um valor inteiro positivo (0 para sair): ")
      leia(valor)

      se(valor == 0){
        // Encerra a entrada
        pare
      }senao se(valor < 0){
        escreva("Valor inválido! Digite apenas valores positivos.\n")
      }senao{
        se(primeiro){
          maior = valor
          menor = valor
          primeiro = falso
        }senao{
          se(valor > maior){
            maior = valor
          }
          se(valor < menor){
            menor = valor
          }
        }
      }
    }

    se(primeiro){
      escreva("Nenhum valor válido foi digitado.\n")
    }senao{
      escreva("Maior valor: ", maior, "\n")
      escreva("Menor valor: ", menor, "\n")
    }
  }
}
