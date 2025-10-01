programa {
  /*
  Faça um programa que apresente o menu de opções a seguir: 
Menu de opções:
 1. Média aritmética 
2. Média ponderada 
3. Sair 
Digite a opção desejada.
 Na opção 1: receber duas notas, calcular e mostrar a média aritmética.
 Na opção 2: receber três notas e seus respectivos pesos, calcular e mostrar a média ponderada. 
Na opção 3: sair do programa.
 Verifique a possibilidade de opção inválida. Nesse caso, o programa deverá mostrar uma mensagem.
 */
  funcao inicio() {
    inteiro opcao
    real n1, n2, n3, p1, p2, p3, media

    enquanto(verdadeiro){
      // Exibe menu
      escreva("\n===== MENU DE OPÇÕES =====\n")
      escreva("1. Média aritmética\n")
      escreva("2. Média ponderada\n")
      escreva("3. Sair\n")
      escreva("Digite a opção desejada: ")
      leia(opcao)

      escolha(opcao)
        caso 1:
          // Média aritmética
          escreva("Digite a primeira nota: ")
          leia(n1)
          escreva("Digite a segunda nota: ")
          leia(n2)
          media = (n1 + n2) / 2
          escreva("Média aritmética: ", media:4:2, "\n")
        caso 2:
          // Média ponderada
          escreva("Digite a primeira nota: ")
          leia(n1)
          escreva("Digite o peso da primeira nota: ")
          leia(p1)
          escreva("Digite a segunda nota: ")
          leia(n2)
          escreva("Digite o peso da segunda nota: ")
          leia(p2)
          escreva("Digite a terceira nota: ")
          leia(n3)
          escreva("Digite o peso da terceira nota: ")
          leia(p3)
          media = (n1*p1 + n2*p2 + n3*p3) / (p1 + p2 + p3)
          escreva("Média ponderada: ", media:4:2, "\n")
        caso 3:
          escreva("Saindo do programa...\n")
          pare
        caso contrario:
          escreva("Opção inválida! Tente novamente.\n")
      fimescolha
    }
  }
}
