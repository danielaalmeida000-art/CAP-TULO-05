programa {
  /*
  Cada espectador de um cinema respondeu a um questionário no qual constava sua idade e sua opinião em relação ao filme: 
  ótimo — 3; bom — 2; regular — 1. Faça um programa que receba a idade e a opinião de quinze espectadores, calcule e mostre: 
 ■ a média das idades das pessoas que responderam ótimo; 
 ■ a quantidade de pessoas que responderam regular; e
 ■ a percentagem de pessoas que responderam bom, entre todos os espectadores analisados.
 */
  funcao inicio() {
    inteiro i, idade, opiniao
    inteiro qtdOtimo, qtdBom, qtdRegular
    real somaIdadesOtimo, mediaIdadesOtimo, percBom
    inteiro totalEspectadores

    // Inicialização
    qtdOtimo = 0
    qtdBom = 0
    qtdRegular = 0
    somaIdadesOtimo = 0
    totalEspectadores = 15

    // Entrada de dados
    para(i = 1; i <= totalEspectadores; i++){
      escreva("\n=== Espectador ", i, " ===\n")
      escreva("Digite a idade: ")
      leia(idade)
      escreva("Digite a opinião (3-ótimo, 2-bom, 1-regular): ")
      leia(opiniao)

      se(opiniao == 3){
        qtdOtimo++
        somaIdadesOtimo = somaIdadesOtimo + idade
      }senao se(opiniao == 2){
        qtdBom++
      }senao se(opiniao == 1){
        qtdRegular++
      }senao{
        escreva("Opinião inválida, ignorada.\n")
      }
    }

    // Cálculos finais
    se(qtdOtimo > 0){
      mediaIdadesOtimo = somaIdadesOtimo / qtdOtimo
    }senao{
      mediaIdadesOtimo = 0
    }

    percBom = (qtdBom * 100.0) / totalEspectadores

    // Saída de dados
    escreva("\n===== RESULTADOS =====\n")
    escreva("Média das idades dos que responderam ótimo: ", mediaIdadesOtimo:4:2, "\n")
    escreva("Quantidade de pessoas que responderam regular: ", qtdRegular, "\n")
    escreva("Percentual de pessoas que responderam bom: ", percBom:4:2, "%\n")
  }
}
