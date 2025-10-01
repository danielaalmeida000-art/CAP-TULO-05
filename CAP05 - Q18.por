programa {
  /*
  Foi feita uma pesquisa entre os habitantes de uma região. Foram coletados os dados de idade, sexo (M/F) e salário. Faça um programa que calcule e mostre:
 ■ a média dos salários do grupo; 
 ■ a maior e a menor idade do grupo; 
 ■ a quantidade de mulheres com salário até R$ 200,00; 
 ■ a idade e o sexo da pessoa que possui o menor salário. 
Finalize a entrada de dados ao ser digitada uma idade negativa. 
*/
  funcao inicio() {
    inteiro idade, qtdPessoas
    caractere sexo
    real salario, somaSalarios
    inteiro maiorIdade, menorIdade
    inteiro idadeMenorSalario
    caractere sexoMenorSalario
    real menorSalario
    inteiro qtdMulheres200

    // Inicialização
    somaSalarios = 0
    qtdPessoas = 0
    maiorIdade = 0
    menorIdade = 9999
    menorSalario = 999999
    qtdMulheres200 = 0

    // Entrada de dados
    enquanto(verdadeiro){
      escreva("\nDigite a idade (negativa para encerrar): ")
      leia(idade)
      se(idade < 0){
        pare
      }

      escreva("Digite o sexo (M/F): ")
      leia(sexo)
      escreva("Digite o salário: R$ ")
      leia(salario)

      // Acumulando para média
      somaSalarios = somaSalarios + salario
      qtdPessoas = qtdPessoas + 1

      // Maior e menor idade
      se(idade > maiorIdade){
        maiorIdade = idade
      }
      se(idade < menorIdade){
        menorIdade = idade
      }

      // Mulheres com salário até R$ 200
      se((sexo == "F" ou sexo == "f") e salario <= 200){
        qtdMulheres200 = qtdMulheres200 + 1
      }

      // Menor salário
      se(salario < menorSalario){
        menorSalario = salario
        idadeMenorSalario = idade
        sexoMenorSalario = sexo
      }
    }

    // Cálculo da média
    se(qtdPessoas > 0){
      escreva("\n===== RESULTADOS =====\n")
      escreva("Média dos salários: R$ ", (somaSalarios / qtdPessoas):6:2, "\n")
      escreva("Maior idade: ", maiorIdade, "\n")
      escreva("Menor idade: ", menorIdade, "\n")
      escreva("Quantidade de mulheres com salário até R$ 200,00: ", qtdMulheres200, "\n")
      escreva("Pessoa com menor salário: Idade = ", idadeMenorSalario, ", Sexo = ", sexoMenorSalario, "\n")
    }senao{
      escreva("Nenhum dado foi inserido.\n")
    }
  }
}
