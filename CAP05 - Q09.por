programa {
  /*
  Faça um programa que receba dez idades, pesos e alturas, calcule e mostre: 
 ■ a média das idades das dez pessoas; 
 ■ a quantidade de pessoas com peso superior a 90 kg e altura inferior a 1,50 metro; e
 ■ a porcentagem de pessoas com idade entre 10 e 30 anos entre as pessoas que medem mais de 1,90 m. 
 */
  funcao inicio() {
    // Declaração de variáveis
    inteiro i, idade, qtdPesoAltura, qtdAlturaMaior190, qtdIdade10a30
    real peso, altura, somaIdades, mediaIdades, percIdade10a30

    // Inicialização
    somaIdades = 0
    qtdPesoAltura = 0
    qtdAlturaMaior190 = 0
    qtdIdade10a30 = 0

    // Entrada dos dados
    para(i = 1; i <= 10; i++){
      escreva("\n=== Pessoa ", i, " ===\n")
      escreva("Digite a idade: ")
      leia(idade)
      escreva("Digite o peso (kg): ")
      leia(peso)
      escreva("Digite a altura (m): ")
      leia(altura)

      // a) soma das idades
      somaIdades = somaIdades + idade

      // b) pessoas com peso > 90 e altura < 1,50
      se(peso > 90 e altura < 1.50){
        qtdPesoAltura++
      }

      // c) idade entre 10 e 30 e altura > 1,90
      se(altura > 1.90){
        qtdAlturaMaior190++
        se(idade >= 10 e idade <= 30){
          qtdIdade10a30++
        }
      }
    }

    // Cálculos finais
    mediaIdades = somaIdades / 10

    se(qtdAlturaMaior190 > 0){
      percIdade10a30 = (qtdIdade10a30 * 100.0) / qtdAlturaMaior190
    }senao{
      percIdade10a30 = 0
    }

    // Saída de dados
    escreva("\n===== RESULTADOS =====\n")
    escreva("Média das idades: ", mediaIdades:4:2, "\n")
    escreva("Quantidade de pessoas com peso > 90kg e altura < 1,50m: ", qtdPesoAltura, "\n")
    escreva("Porcentagem de pessoas com idade entre 10 e 30 anos (altura > 1,90m): ", percIdade10a30:4:2, "%\n")
  }
}
