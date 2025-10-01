programa {
  /*
  Faça um programa que receba a idade de oito pessoas, calcule e mostre: 
a) a quantidade de pessoas em cada faixa etária; 
b) a porcentagem de pessoas na primeira faixa etária com relação ao total de pessoas. 
c) a porcentagem de pessoas na última faixa etária com relação ao total de pessoas
*/
  funcao inicio() {
    // Declaração de variáveis
    inteiro i, idade
    inteiro faixa1 = 0, faixa2 = 0, faixa3 = 0, faixa4 = 0, faixa5 = 0
    inteiro total = 8
    real percFaixa1, percFaixa5

    // Entrada de dados
    para(i = 1; i <= total; i++){
      escreva("Digite a idade da pessoa ", i, ": ")
      leia(idade)

      // Classificação nas faixas etárias
      se(idade <= 15){
        faixa1++
      }senao se(idade <= 30){
        faixa2++
      }senao se(idade <= 45){
        faixa3++
      }senao se(idade <= 60){
        faixa4++
      }senao{
        faixa5++
      }
    }

    // Cálculo das porcentagens
    percFaixa1 = (faixa1 * 100.0) / total
    percFaixa5 = (faixa5 * 100.0) / total

    // Saída de dados
    escreva("Quantidade em cada faixa etária:")
    escreva("Faixa 1 (até 15 anos): ", faixa1)
    escreva("Faixa 2 (16 a 30 anos): ", faixa2)
    escreva("Faixa 3 (31 a 45 anos): ", faixa3)
    escreva("Faixa 4 (46 a 60 anos): ", faixa4)
    escreva("Faixa 5 (acima de 60 anos): ", faixa5)

    escreva("===============================")
    escreva("Porcentagem da 1ª faixa: ", percFaixa1:4:2, "%")
    escreva("Porcentagem da 5ª faixa: ", percFaixa5:4:2, "%")
  }
}
