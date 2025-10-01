programa {
  /*
  Faça um programa que receba dez números, calcule e mostre a soma dos números pares e a soma dos números primos. 
*/
  funcao inicio() {
    inteiro i, n, somaPares, somaPrimos

    // Inicialização
    somaPares = 0
    somaPrimos = 0

    para(i = 1; i <= 10; i++){
      escreva("Digite o ", i, "º número: ")
      leia(n)

      // Soma dos pares
      se(n % 2 == 0){
        somaPares = somaPares + n
      }

      // Verifica se é primo
      se(ePrimo(n)){
        somaPrimos = somaPrimos + n
      }
    }

    // Saída de dados
    escreva("\nSoma dos números pares: ", somaPares, "\n")
    escreva("Soma dos números primos: ", somaPrimos, "\n")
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
