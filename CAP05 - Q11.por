programa {
  /*
  Faça um programa que receba o valor de um carro e mostre uma tabela com os seguintes dados: preço final, quantidade de parcelas e valor da parcela. 
  Considere o seguinte: 
 ■ o preço final para compra à vista tem desconto de 20%; 
 ■ a quantidade de parcelas pode ser: 6, 12, 18, 24, 30, 36, 42, 48, 54 e 60; e
 ■ os percentuais de acréscimo encontram-se na tabela a seguir. 
*/
  funcao inicio() {
    real preco, precoVista, precoParcela
    inteiro parcelas[10] = {6,12,18,24,30,36,42,48,54,60}
    real acrescimos[10] = {3,6,9,12,15,18,21,24,27,30} // em %
    inteiro i

    // Entrada do valor do carro
    escreva("Digite o valor do carro: R$ ")
    leia(preco)

    // Preço à vista com desconto de 20%
    precoVista = preco * 0.80
    escreva("\nPreço à vista (20% de desconto): R$ ", precoVista:6:2, "\n\n")

    // Cabeçalho da tabela
    escreva("Parcelas  |  Preço Final  |  Valor da Parcela\n")
    escreva("============================================\n")

    // Loop para calcular preço final e valor da parcela
    para(i = 0; i < 10; i++){
      precoParcela = preco * (1 + acrescimos[i]/100) // preço final com acréscimo
      escreva(parcelas[i], "         |  R$ ", precoParcela:6:2, "     |  R$ ", (precoParcela/parcelas[i]):6:2, "\n")
    }
  }
}
