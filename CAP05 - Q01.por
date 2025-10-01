programa {
  /*
  Faça um programa que leia cinco grupos de quatro valores (A, B, C, D) e mostre-os na ordem lida. Em segui
da, organize-os em ordem crescente e decrescente. 
*/
  funcao inicio() {
    //Declaração de variáveis
    inteiro i, j, k, aux
    inteiro grupo[4]

    //Entrada e processamento
    para(i = 1; i <= 5; i++){
      escreva("Grupo ", i)

      //Leitura dos valores
      para(j = 0; j < 4; j++){
        escreva("Digite o valor ", j+1, ": ")
        leia(grupo[j])
      }

      //Mostrar na ordem lida
      escreva("Ordem lida: ")
      para(j = 0; j < 4; j++){
        escreva(grupo[j], " ")
      }
      escreva("")

      //Ordenar em ordem crescente (Bubble Sort)
      para(j = 0; j < 3; j++){
        para(k = j+1; k < 4; k++){
          se(grupo[j] > grupo[k]){
            aux = grupo[j]
            grupo[j] = grupo[k]
            grupo[k] = aux
          }
        }
      }

      //Mostrar em ordem crescente
      escreva("Ordem crescente: ")
      para(j = 0; j < 4; j++){
        escreva(grupo[j], " ")
      }
      escreva("")

      //Mostrar em ordem decrescente
      escreva("Ordem decrescente: ")
      para(j = 3; j >= 0; j--){
        escreva(grupo[j], " ")
      }
      escreva("")
      escreva("===============================")
    }
  }
}
