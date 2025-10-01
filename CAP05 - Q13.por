programa {
  /*
  Faça um programa que receba a idade e o peso de quinze pessoas, e que calcule e mostre as médias dos pesos das pessoas da mesma faixa etária. 
  As faixas etárias são: de 1 a 10 anos, de 11 a 20 anos, de 21 a 30 anos e de 31 anos para cima.
  */
  funcao inicio() {
    inteiro i, idade
    real peso
    inteiro qtd1a10, qtd11a20, qtd21a30, qtd31Mais
    real soma1a10, soma11a20, soma21a30, soma31Mais
    real media1a10, media11a20, media21a30, media31Mais

    // Inicialização
    qtd1a10 = 0
    qtd11a20 = 0
    qtd21a30 = 0
    qtd31Mais = 0
    soma1a10 = 0
    soma11a20 = 0
    soma21a30 = 0
    soma31Mais = 0

    // Entrada de dados
    para(i = 1; i <= 15; i++){
      escreva("Digite a idade da pessoa ", i, ": ")
      leia(idade)
      escreva("Digite o peso da pessoa ", i, " (kg): ")
      leia(peso)

      se(idade >= 1 e idade <= 10){
        qtd1a10++
        soma1a10 = soma1a10 + peso
      }senao se(idade >= 11 e idade <= 20){
        qtd11a20++
        soma11a20 = soma11a20 + peso
      }senao se(idade >= 21 e idade <= 30){
        qtd21a30++
        soma21a30 = soma21a30 + peso
      }senao se(idade >= 31){
        qtd31Mais++
        soma31Mais = soma31Mais + peso
      }
    }

    // Cálculo das médias
    se(qtd1a10 > 0){
      media1a10 = soma1a10 / qtd1a10
    }senao{
      media1a10 = 0
    }

    se(qtd11a20 > 0){
      media11a20 = soma11a20 / qtd11a20
    }senao{
      media11a20 = 0
    }

    se(qtd21a30 > 0){
      media21a30 = soma21a30 / qtd21a30
    }senao{
      media21a30 = 0
    }

    se(qtd31Mais > 0){
      media31Mais = soma31Mais / qtd31Mais
    }senao{
      media31Mais = 0
    }

    // Saída de dados
    escreva("\n===== MÉDIA DOS PESOS POR FAIXA ETÁRIA =====\n")
    escreva("1 a 10 anos: ", media1a10:4:2, " kg\n")
    escreva("11 a 20 anos: ", media11a20:4:2, " kg\n")
    escreva("21 a 30 anos: ", media21a30:4:2, " kg\n")
    escreva("31 anos ou mais: ", media31Mais:4:2, " kg\n")
  }
}
