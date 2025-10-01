programa {
  /*
  Faça um programa que receba dez números inteiros e mostre a quantidade de números primos dentre os números que foram digitados. 
*/
  funcao inicio() {
    inteiro i, n, qtdPrimos

    // Inicialização
    qtdPrimos = 0

    para(i = 1; i <= 10; i++){
      escreva("Digite o ", i, "º número: ")
      leia(n)

      se(ePrimo(n)){
        qtdPrimos++
      }
    }

    // Saída
    escreva("\nQuantidade de números primos digitados: ", qtdPrimos, "\n")
  }

  // Função para verificar se um número é primo
  funcao logico ePrimo(inteiro num) {
    inteiro i
    se(num < 2){
      retorne falso
    }
    para(i = 2; i <= num/2; i++){
      se(num % i == 0){
        retorne falso
      }
    }
    retorne verdadeiro
  }
}
