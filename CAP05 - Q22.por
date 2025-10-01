programa {
  /*
  Faça um programa que receba a idade e a altura de várias pessoas, calcule e mostre a média das alturas 
daquelas com mais de 50 anos. Para encerrar a entrada de dados, digite idade menor ou igual a zero. 
*/
  funcao inicio() {
    inteiro idade, qtdPessoasMais50
    real altura, somaAlturasMais50, mediaAlturas

    // Inicialização
    somaAlturasMais50 = 0
    qtdPessoasMais50 = 0

    // Entrada de dados
    enquanto(verdadeiro){
      escreva("Digite a idade (<=0 para encerrar): ")
      leia(idade)

      se(idade <= 0){
        pare
      }

      escreva("Digite a altura: ")
      leia(altura)

      // Soma das alturas de pessoas com mais de 50 anos
      se(idade > 50){
        somaAlturasMais50 = somaAlturasMais50 + altura
        qtdPessoasMais50 = qtdPessoasMais50 + 1
      }
    }

    // Cálculo da média
    se(qtdPessoasMais50 > 0){
      mediaAlturas = somaAlturasMais50 / qtdPessoasMais50
      escreva("\nMédia das alturas de pessoas com mais de 50 anos: ", mediaAlturas:4:2, "\n")
    }senao{
      escreva("\nNão há pessoas com mais de 50 anos.\n")
    }
  }
}
