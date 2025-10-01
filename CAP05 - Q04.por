programa {
  /*
  Faça um programa que receba um número, calcule e mostre a tabuada desse número. 
Exemplo:
 Digite um número: 5
 */
  funcao inicio() {
    // Declaração de variáveis
    inteiro numero, i, resultado

    // Entrada de dados
    escreva("Digite um número: ")
    leia(numero)

    // Processamento e saída
    para(i = 0; i <= 10; i++){
      resultado = numero * i
      escreva(numero, " x ", i, " = ", resultado, "\n")
    }
  }
}
