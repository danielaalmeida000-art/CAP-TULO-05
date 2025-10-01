programa {
  /*
  Uma empresa fez uma pesquisa de mercado para saber se as pessoas gostaram ou não de um novo produto lançado. 
  Para isso, forneceu o sexo do entrevistado e sua resposta (S — sim; ou N — não). Sabe-se que foram entrevistadas dez pessoas. 
  Faça um programa que calcule e mostre: 
 ■ o número de pessoas que responderam sim; 
 ■ o número de pessoas que responderam não; 
 ■ o número de mulheres que responderam sim; e
 ■ a percentagem de homens que responderam não, entre todos os homens analisados. 
 */
  funcao inicio() {
    inteiro i
    caractere sexo[10], resposta[10]
    inteiro qtdSim, qtdNao, qtdMulheresSim, qtdHomens, qtdHomensNao
    real percHomensNao
    inteiro totalEntrevistados = 10

    // Inicialização
    qtdSim = 0
    qtdNao = 0
    qtdMulheresSim = 0
    qtdHomens = 0
    qtdHomensNao = 0

    // Entrada de dados
    para(i = 0; i < totalEntrevistados; i++){
      escreva("\n=== Entrevistado ", i+1, " ===\n")
      escreva("Digite o sexo (M/F): ")
      leia(sexo[i])
      escreva("Digite a resposta (S-sim, N-não): ")
      leia(resposta[i])

      // Contagem de respostas
      se(resposta[i] == "S" ou resposta[i] == "s"){
        qtdSim++
        se(sexo[i] == "F" ou sexo[i] == "f"){
          qtdMulheresSim++
        }
      }senao se(resposta[i] == "N" ou resposta[i] == "n"){
        qtdNao++
        se(sexo[i] == "M" ou sexo[i] == "m"){
          qtdHomensNao++
        }
      }

      // Contagem de homens
      se(sexo[i] == "M" ou sexo[i] == "m"){
        qtdHomens++
      }
    }

    // Cálculo do percentual de homens que responderam não
    se(qtdHomens > 0){
      percHomensNao = (qtdHomensNao * 100.0) / qtdHomens
    }senao{
      percHomensNao = 0
    }

    // Saída de dados
    escreva("\n===== RESULTADOS =====\n")
    escreva("Número de pessoas que responderam sim: ", qtdSim, "\n")
    escreva("Número de pessoas que responderam não: ", qtdNao, "\n")
    escreva("Número de mulheres que responderam sim: ", qtdMulheresSim, "\n")
    escreva("Percentual de homens que responderam não: ", percHomensNao:4:2, "%\n")
  }
}
