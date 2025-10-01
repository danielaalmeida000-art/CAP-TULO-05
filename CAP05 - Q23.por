programa {
  /*
  Programa com menu:
    1. Novo salário
    2. Férias
    3. Décimo terceiro
    4. Sair
  */
  funcao inicio() {
    inteiro opcao, meses
    real salario, novoSalario, valorFerias, valorDecimo

    enquanto(verdadeiro){
      // Menu
      escreva("\n===== MENU DE OPÇÕES =====\n")
      escreva("1. Novo salário\n")
      escreva("2. Férias\n")
      escreva("3. Décimo terceiro\n")
      escreva("4. Sair\n")
      escreva("Digite a opção desejada: ")
      leia(opcao)

      escolha(opcao)
        caso 1:
          // Novo salário
          escreva("Digite o salário do funcionário: R$ ")
          leia(salario)

          se(salario <= 210){
            novoSalario = salario * 1.15
          }senao se(salario <= 600){
            novoSalario = salario * 1.10
          }senao{
            novoSalario = salario * 1.05
          }

          escreva("Novo salário: R$ ", novoSalario:6:2, "\n")
        
        caso 2:
          // Férias
          escreva("Digite o salário do funcionário: R$ ")
          leia(salario)
          valorFerias = salario + (salario / 3)
          escreva("Valor das férias: R$ ", valorFerias:6:2, "\n")

        caso 3:
          // Décimo terceiro
          escreva("Digite o salário do funcionário: R$ ")
          leia(salario)
          escreva("Digite o número de meses trabalhados (1 a 12): ")
          leia(meses)

          se(meses < 1 ou meses > 12){
            escreva("Número de meses inválido!\n")
          }senao{
            valorDecimo = salario * meses / 12
            escreva("Valor do décimo terceiro: R$ ", valorDecimo:6:2, "\n")
          }

        caso 4:
          escreva("Saindo do programa...\n")
          pare

        caso contrario:
          escreva("Opção inválida! Tente novamente.\n")
      fimescolha
    }
  }
}
