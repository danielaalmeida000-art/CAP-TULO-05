programa {
  /*
  Uma companhia de teatro deseja montar uma série de espetáculos. A direção calcula que, a  
R$ 5,00 o ingresso, serão vendidos 120 ingressos, e que as despesas serão de R$ 200,00. Diminuindo-se em 
R$ 0,50 o preço dos ingressos, espera-se que as vendas aumentem em 26 ingressos. Faça um programa que 
escreva uma tabela de valores de lucros esperados em função do preço do ingresso, fazendo-se variar esse pre
ço de R$ 5,00 a R$ 1,00, de R$ 0,50 em R$ 0,50. Escreva, ainda, para cada novo preço de ingresso, o lucro 
máximo esperado, o preço do ingresso e a quantidade de ingressos vendidos para a obtenção desse lucro. 
*/
  funcao inicio() {
    // Declaração de variáveis
    real preco, lucro, maiorLucro
    inteiro ingressos, reducoes
    real precoMaxLucro
    inteiro ingressosMaxLucro

    // Valores iniciais
    maiorLucro = -999999
    precoMaxLucro = 0
    ingressosMaxLucro = 0

    escreva("Tabela de Lucros Esperados:")
    escreva("Preco(R$)   Ingressos   Lucro(R$)")

    // Loop do preço de 5 até 1, descendo de 0.5
    para(preco = 5.0, reducoes = 0; preco >= 1.0; preco = preco - 0.5, reducoes++){
      
      // Calcula ingressos vendidos
      ingressos = 120 + (reducoes * 26)

      // Calcula lucro
      lucro = (preco * ingressos) - 200

      // Exibe linha da tabela
      escreva(preco:4:2, "        ", ingressos, "         ", lucro:6:2)

      // Verifica maior lucro
      se(lucro > maiorLucro){
        maiorLucro = lucro
        precoMaxLucro = preco
        ingressosMaxLucro = ingressos
      }
    }

    // Resultado final
    escreva("===========================================")
    escreva("Lucro máximo esperado: R$", maiorLucro:6:2)
    escreva("Preco do ingresso: R$", precoMaxLucro:4:2)
    escreva("Ingressos vendidos: ", ingressosMaxLucro)
  }
}
