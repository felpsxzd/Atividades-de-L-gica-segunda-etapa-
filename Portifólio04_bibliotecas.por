
programa
{
    inclua biblioteca Util --> util
    inclua biblioteca Matematica --> mat
    inclua biblioteca Texto --> txt
    inclua biblioteca Calendario --> cal

    funcao inicio()
    {
        cadeia nome
        inteiro numero
        real resposta
        real resultado
        real raiz
        real inicio_tempo
        real tempo

        escreva("===== DESAFIO MATEMÁTICO =====\n\n")

        // Mostra a data e a hora
        escreva("Data: ", cal.dia_mes_atual(), "/",
                cal.mes_atual(), "/", cal.ano_atual(), "\n")

        escreva("Hora: ", cal.hora_atual(), ":",
                cal.minuto_atual(), "\n\n")

        // Pede o nome do jogador
        escreva("Digite seu nome: ")
        leia(nome)

        escreva("\nOlá, ", txt.caixa_alta(nome), "!\n")
        escreva("Seu nome tem ", txt.numero_caracteres(nome),
                " caracteres.\n\n")

        // Sorteia um número
        numero = util.sorteia(2, 10)

        escreva("Vou sortear um número...\n")
        util.aguarde(1000)

        escreva("O número sorteado foi ", numero, "!\n\n")

        // Começa a contar o tempo
        inicio_tempo = util.tempo_decorrido()

        // Faz os cálculos
        resultado = mat.potencia(numero, 2)
        raiz = mat.raiz(resultado, 2)

        escreva("Quanto é ", numero, "²? ")
        leia(resposta)

        tempo = util.tempo_decorrido() - inicio_tempo

        escreva("\n-----------------------------\n")

        se (resposta == resultado)
        {
            escreva("Você acertou! Parabéns!\n")
        }
        senao
        {
            escreva("Você errou.\n")
            escreva("A resposta certa era ", resultado, ".\n")
        }

        escreva("A raiz quadrada de ", resultado,
                " é ", raiz, ".\n")

        escreva("Você demorou ", tempo,
                " milissegundos para responder.\n")

        escreva("-----------------------------\n")
        escreva("Fim do desafio, ", txt.caixa_alta(nome), "!\n")
    }
}


/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 0; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */