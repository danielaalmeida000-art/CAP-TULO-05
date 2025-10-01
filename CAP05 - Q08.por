programa {
  /*
  Faça um programa que receba a idade, o peso, a altura, a cor dos olhos (A — azul; P — preto; V — verde; e C — castanho) e a cor dos cabelos
  (P — preto; C — castanho; l — louro; e R — ruivo) de seis pessoas, e que calcule e mostre:
 ■ a quantidade de pessoas com idade superior a 50 anos e peso inferior a 60 kg; 
 ■ a média das idades das pessoas com altura inferior a 1,50 m; 
 ■ a porcentagem de pessoas com olhos azuis entre todas as pessoas analisadas; e
 ■ a quantidade de pessoas ruivas e que não possuem olhos azuis. 
*/
  funcao inicio() {
    // Declaração de variáveis
    inteiro i, idade
    real peso, altura
    caractere olhos, cabelos

    inteiro qtdMais50Menos60, qtdAlturaMenor150, qtdOlhosAzuis, qtdRuivosSemAzul
    real somaIdadesAlturaMenor150, mediaIdadesAlturaMenor150, percOlhosAzuis

    // Inicialização
    qtdMais50Menos60 = 0
    qtdAlturaMenor150 = 0
    somaIdadesAlturaMenor150 = 0
    qtdOlhosAzuis = 0
    qtdRuivosSemAzul = 0

    // Entrada dos dados
    para(i = 1; i <= 6; i++){
      escreva("\n=== Pessoa ", i, " ===\n")
      escreva("Digite a idade: ")
      leia(idade)

      escreva("Digite o peso (kg): ")
      leia(peso)

      escreva("Digite a altura (m): ")
      leia(altura)

      escreva("Digite a cor dos olhos (A-azul, P-preto, V-verde, C-castanho): ")
      leia(olhos)

      escreva("Digite a cor dos cabelos (P-preto, C-castanho, L-louro, R-ruivo): ")
      leia(cabelos)

      // a) idade > 50 e peso < 60
      se(idade > 50 e peso < 60){
        qtdMais50Menos60++
      }

      // b) altura < 1,50 → soma idades para média
      se(altura < 1.50){
        somaIdadesAlturaMenor150 = somaIdadesAlturaMenor150 + idade
        qtdAlturaMenor150++
      }

      // c) olhos azuis
      se(olhos == "A" ou olhos == "a"){
        qtdOlhosAzuis++
      }

      // d) ruivos sem olhos azuis
      se((cabelos == "R" ou cabelos == "r") e (olhos <> "A" e olhos <> "a")){
        qtdRuivosSemAzul++
      }
    }

    // Cálculos finais
    se(qtdAlturaMenor150 > 0){
      mediaIdadesAlturaMenor150 = somaIdadesAlturaMenor150 / qtdAlturaMenor150
    }senao{
      mediaIdadesAlturaMenor150 = 0
    }

    percOlhosAzuis = (qtdOlhosAzuis * 100.0) / 6

    // Saída de dados
    escreva("\n===== RESULTADOS =====\n")
    escreva("Quantidade de pessoas com idade > 50 e peso < 60 kg: ", qtdMais50Menos60, "\n")
    escreva("Média das idades das pessoas com altura < 1,50 m: ", mediaIdadesAlturaMenor150:4:2, "\n")
    escreva("Porcentagem de pessoas com olhos azuis: ", percOlhosAzuis:4:2, "%\n")
    escreva("Quantidade de pessoas ruivas sem olhos azuis: ", qtdRuivosSemAzul, "\n")
  }
}
