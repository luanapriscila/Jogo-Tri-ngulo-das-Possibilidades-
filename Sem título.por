programa
{
    inclua biblioteca Util --> u

    // Funcao iterativa para calculo de fatorial n!
    funcao inteiro fatorial(inteiro n)
    {
        inteiro i
        inteiro fat = 1
        para (i = 1; i <= n; i++)
        {
            fat = fat * i
        }
        retorne fat
    }

    // Funcao para Arranjo: A(n,p) = n! / (n-p)!
    funcao inteiro arranjo(inteiro n, inteiro p)
    {
        retorne fatorial(n) / fatorial(n - p)
    }

    // Funcao para Combinacao: C(n,p) = n! / (p! * (n-p)!)
    funcao inteiro combinacao(inteiro n, inteiro p)
    {
        retorne fatorial(n) / (fatorial(p) * fatorial(n - p))
    }

    // Funcao que determina a cor da casa - VERSAO CORRIGIDA
    // 1 = Amarela (Permutacao) | 2 = Roxa (Arranjo) | 3 = Azul (Combinacao)
    funcao inteiro obterCorCasa(inteiro linha, inteiro coluna)
    {
        se (coluna == 0 ou coluna == linha)
        {
            retorne 1 // Bordas do triangulo: Permutacao (Amarela)
        }
        senao se (coluna == 1 ou coluna == linha - 1)
        {
            retorne 2 // Diagonais ao lado das bordas: Arranjo (Roxa)
        }
        senao
        {
            retorne 3 // Regiao interna: Combinacao (Azul)
        }
    }

    funcao inicio()
    {
        inteiro linha[2] = {0, 0}
        inteiro coluna[2] = {0, 0}
        inteiro moedas[2] = {10, 10}
        inteiro jogadorAtual = 0
        inteiro nivelMeta = 5
        inteiro dado, cor, resposta, respostaCerta
        inteiro n, p
        inteiro continuar
        logico jogando = verdadeiro

        escreva("====================================================\n")
        escreva("   O TRIANGULO DAS POSSIBILIDADES - TRILHA DE PASCAL\n")
        escreva("====================================================\n")
        escreva("Regras: Dado IMPAR = desce Esquerda | Dado PAR = desce Direita\n")
        escreva("Amarela = Permutacao | Roxa = Arranjo | Azul = Combinacao\n")
        escreva("Cada jogador comeca com 10 moedas. Acerto = +2 moedas. Erro = -1 moeda.\n\n")

        enquanto (jogando)
        {
            escreva("\n----------------------------------------------------\n")
            escreva("VEZ DO JOGADOR ", jogadorAtual + 1, "\n")
            escreva("Posicao atual: linha ", linha[jogadorAtual], " coluna ", coluna[jogadorAtual], "\n")
            escreva("Moedas: ", moedas[jogadorAtual], "\n")

            // CORRECAO: continuar agora e LIDO e USADO
            escreva("Digite 1 e aperte ENTER para lancar o dado...")
            leia(continuar)

            enquanto (continuar != 1)
            {
                escreva("Voce digitou ", continuar, ". Para lancar o dado, digite 1...")
                leia(continuar)
            }

            // 1. LANCAR O DADO
            dado = u.sorteia(1, 6)
            escreva("Dado: ", dado, " -> ")

            // 2. MOVER NA PIRAMIDE
            linha[jogadorAtual] = linha[jogadorAtual] + 1

            se (dado % 2 == 1)
            {
                // IMPAR: desce para a ESQUERDA, coluna nao muda
                escreva("IMPAR - Desceu para a ESQUERDA\n")
            }
            senao
            {
                // PAR: desce para a DIREITA, coluna aumenta 1
                coluna[jogadorAtual] = coluna[jogadorAtual] + 1
                escreva("PAR - Desceu para a DIREITA\n")
            }

            escreva("Nova posicao: linha ", linha[jogadorAtual], " coluna ", coluna[jogadorAtual], "\n")

            // 3. VERIFICAR CHEGADA
            se (linha[jogadorAtual] >= nivelMeta)
            {
                escreva("\n*** JOGADOR ", jogadorAtual + 1, " CHEGOU NA BASE E VENCEU! ***\n")
                escreva("Moedas finais: ", moedas[jogadorAtual], "\n")
                jogando = falso
            }
            senao
            {
                // 4. DESCOBRIR A COR DA CASA
                cor = obterCorCasa(linha[jogadorAtual], coluna[jogadorAtual])

                // Numeros da pergunta crescem com a linha para ficar mais dificil
                n = linha[jogadorAtual] + 2
                p = 2

                se (cor == 1)
                {
                    escreva("Casa AMARELA - PERMUTACAO\n")
                    escreva("Quanto e ", n, "! ?\n")
                    respostaCerta = fatorial(n)
                }
                senao se (cor == 2)
                {
                    escreva("Casa ROXA - ARRANJO\n")
                    escreva("Quanto e A(", n, ",", p, ") ? Arranjo de ", n, " tomados ", p, " a ", p, "\n")
                    respostaCerta = arranjo(n, p)
                }
                senao
                {
                    escreva("Casa AZUL - COMBINACAO\n")
                    escreva("Quanto e C(", n, ",", p, ") ? Combinacao de ", n, " tomados ", p, " a ", p, "\n")
                    respostaCerta = combinacao(n, p)
                }

                escreva("Sua resposta: ")
                leia(resposta)

                // 5. CONFERIR RESPOSTA E CONTAR MOEDAS
                se (resposta == respostaCerta)
                {
                    escreva("CORRETO! Voce ganhou +2 moedas.\n")
                    moedas[jogadorAtual] = moedas[jogadorAtual] + 2
                }
                senao
                {
                    escreva("ERRADO! Resposta certa: ", respostaCerta, ". Voce perdeu -1 moeda.\n")
                    moedas[jogadorAtual] = moedas[jogadorAtual] - 1
                }

                escreva("Moedas agora: ", moedas[jogadorAtual], "\n")

                // 6. TROCAR DE JOGADOR
                se (jogadorAtual == 0)
                {
                    jogadorAtual = 1
                }
                senao
                {
                    jogadorAtual = 0
                }
            }
        }

        escreva("\nFIM DE JOGO. Obrigado por jogar!\n")
    }
}
