programa {
  /*
  Faça um programa que mostre as tabuadas dos números de 1 a 10. 
  */
  funcao inicio() {
    // Declaração de variáveis
    inteiro numero, i, resultado

    // Loop para os números de 1 a 10
    para(numero = 1; numero <= 10; numero++){
      escreva("Tabuada do ", numero, ":\n")

      // Loop para a tabuada de cada número
      para(i = 0; i <= 10; i++){
        resultado = numero * i
        escreva(numero, " x ", i, " = ", resultado, "\n")
      }

      escreva("\n") // linha em branco entre tabuadas
    }
  }
}
