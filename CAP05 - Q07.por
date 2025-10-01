programa {
  /*
  Faça um programa que receba a idade, a altura e o peso de cinco pessoas, calcule e mostre: 
 ■ a quantidade de pessoas com idade superior a 50 anos; 
 ■ a média das alturas das pessoas com idade entre 10 e 20 anos; 
 ■ a porcentagem de pessoas com peso inferior a 40 kg entre todas as pessoas analisadas. 
 */
  funcao inicio() {
    // Declaração de variáveis
    inteiro i, qtdMais50, qtdAltura10a20, qtdPesoMenor40
    inteiro idade
    real altura, peso
    real somaAlturas10a20, mediaAltura10a20, porcentagemPesoMenor40

    // Inicialização
    qtdMais50 = 0
    qtdAltura10a20 = 0
    somaAlturas10a20 = 0
    qtdPesoMenor40 = 0

    // Entrada dos dados
    para(i = 1; i <= 5; i++){
      escreva("Digite a idade da pessoa ", i, ": ")
      leia(idade)

      escreva("Digite a altura (em metros) da pessoa ", i, ": ")
      leia(altura)

      escreva("Digite o peso (em kg) da pessoa ", i, ": ")
      leia(peso)

      // a) Contagem idade > 50
      se(idade > 50){
        qtdMais50++
      }

      // b) Média de altura (10 a 20 anos)
      se(idade >= 10 e idade <= 20){
        somaAlturas10a20 = somaAlturas10a20 + altura
        qtdAltura10a20++
      }

      // c) Peso < 40kg
      se(peso < 40){
        qtdPesoMenor40++
      }
    }

    // Cálculos finais
    se(qtdAltura10a20 > 0){
      mediaAltura10a20 = somaAlturas10a20 / qtdAltura10a20
    }senao{
      mediaAltura10a20 = 0
    }

    porcentagemPesoMenor40 = (qtdPesoMenor40 * 100.0) / 5

    // Saída de dados
    escreva("\n===== RESULTADOS =====\n")
    escreva("Quantidade de pessoas com idade > 50 anos: ", qtdMais50, "\n")
    escreva("Média das alturas (10 a 20 anos): ", mediaAltura10a20:4:2, " m\n")
    escreva("Porcentagem de pessoas com peso < 40kg: ", porcentagemPesoMenor40:4:2, "%\n")
  }
}
