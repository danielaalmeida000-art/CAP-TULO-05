programa {
  /*
  Faça um programa que receba várias idades, calcule e mostre a média das idades digitadas. Finalize digitando idade igual a zero. 
*/
  funcao inicio() {
    inteiro idade, somaIdades, qtdIdades
    real media

    // Inicialização
    somaIdades = 0
    qtdIdades = 0

    // Entrada das idades
    enquanto(verdadeiro){
      escreva("Digite a idade (0 para encerrar): ")
      leia(idade)

      se(idade == 0){
        pare
      }

      somaIdades = somaIdades + idade
      qtdIdades = qtdIdades + 1
    }

    // Cálculo da média
    se(qtdIdades > 0){
      media = somaIdades / qtdIdades
    }senao{
      media = 0
    }

    // Saída de dados
    escreva("\n===== RESULTADO =====\n")
    escreva("Média das idades digitadas: ", media:4:2, "\n")
  }
}
