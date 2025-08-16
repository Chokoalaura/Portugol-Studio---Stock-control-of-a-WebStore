programa
{
	// Autora: Laura Almeida de Souza
	// Matrícula: 2025000926
	inclua biblioteca Util --> u
	inclua biblioteca Tipos --> t

	funcao inteiro encontrarProdutoPorNome(cadeia nomeProduto[], cadeia nome) {
		para(inteiro i = 0; i < u.numero_elementos(nomeProduto); i++) {
			se(nomeProduto[i] == nome) {
				retorne i
			}
		}
		retorne -1
	}

	funcao inteiro lerNumeroComTentativas(inteiro numeroInicial, inteiro numeroFinal) {
		se(numeroInicial > numeroFinal) {
			inteiro temporario = numeroInicial
			numeroInicial = numeroFinal
			numeroFinal = temporario
		}
		inteiro entrada
		leia(entrada)
		enquanto(entrada < numeroInicial ou entrada > numeroFinal) {
			escreva("Entrada inválida, tente novamente: ")
			leia(entrada)
		}
		retorne entrada
	}

	funcao cadeia lerEntradaValidaGeracao() {
		cadeia entrada
		leia(entrada)
		enquanto(entrada != "G1" e entrada != "G2" e entrada != "G3") {
			escreva("Valor inválido. Digite apenas G1, G2 ou G3: ")
			leia(entrada)
		}
		retorne entrada
	}

	funcao cadeia lerEntradaValidaGenero() {
		cadeia entrada
		leia(entrada)
		enquanto(entrada != "Masc" e entrada != "Fem") {
			escreva("Valor inválido. Digite apenas Masc ou Fem: ")
			leia(entrada)
		}
		retorne entrada
	}

	funcao cadeia lerFormaPagamentoValida() {
		cadeia forma
		enquanto(verdadeiro) {
			escreva("Escolha a forma de pagamento (Pix, Débito, Cédito): ")
			leia(forma)
			se(forma == "Pix" ou forma == "Debito" ou forma == "Crédito") {
				retorne forma
			}
			escreva("Forma inválida. Tente novamente.\n")
		}
		retorne ""
	}

	funcao logico confirmarCompra() {
		cadeia confirmacao
		enquanto(verdadeiro) {
			escreva("Confirmar compra? (s/n): ")
			leia(confirmacao)
			se(confirmacao == "s" ou confirmacao == "S") {
				retorne verdadeiro
			} senao se(confirmacao == "n" ou confirmacao == "N") {
				retorne falso
			} senao {
				escreva("Resposta inválida. Use apenas 's' ou 'n'.\n")
			}
		}
		retorne falso
	}
	
funcao realizarVenda(cadeia nomeProduto[], real precoProduto[], inteiro quantidadeProduto[], inteiro vendidos[], real totaisVendidos[], cadeia formasPagamentos[][], inteiro maxFormas) {
	inteiro carrinhoQuantidade[10]
	cadeia carrinhoNomes[10]
	inteiro totalItens = 0
	real subtotal = 0
	cadeia nome

	enquanto(verdadeiro) {
		escreva("Digite o nome do produto a adicionar (ou ENTER para finalizar): ")
		leia(nome)
		se(nome == "") {
			pare
		}

		inteiro indice = encontrarProdutoPorNome(nomeProduto, nome)
		se(indice == -1 ou quantidadeProduto[indice] == 0) {
			escreva("Produto não encontrado ou sem estoque.\n")
			pare
		}

		inteiro jaAdicionado = -1
		para(inteiro i = 0; i < totalItens; i++) {
			se(carrinhoNomes[i] == nome) {
				jaAdicionado = i
			}
		}

		inteiro estoqueDisponivel = quantidadeProduto[indice]
		se(jaAdicionado != -1) {
			estoqueDisponivel = estoqueDisponivel - carrinhoQuantidade[jaAdicionado]
		}

		se(estoqueDisponivel == 0) {
			escreva("Este produto já atingiu o limite do estoque no carrinho.\n")
			pare
		}

		escreva("Quantidade desejada (máx ", estoqueDisponivel, "): ")
		inteiro qtd
		leia(qtd)
		enquanto(qtd <= 0 ou qtd > estoqueDisponivel) {
			escreva("Quantidade inválida. Tente novamente: ")
			leia(qtd)
		}

		se(jaAdicionado != -1) {
			carrinhoQuantidade[jaAdicionado] = carrinhoQuantidade[jaAdicionado] + qtd
		} senao {
			carrinhoNomes[totalItens] = nomeProduto[indice]
			carrinhoQuantidade[totalItens] = qtd
			totalItens++
		}
		subtotal = subtotal + (precoProduto[indice] * qtd)
		escreva("Produto adicionado ao carrinho. Subtotal: R$", subtotal, "\n")
	}

	se(totalItens == 0) {
		escreva("Nenhum item selecionado para venda.\n")
		retorne
	}

	cadeia formaPagamento = lerFormaPagamentoValida()
	se(confirmarCompra()) {
		escreva("\nCompra confirmada. Detalhes:\n")
		para(inteiro i = 0; i < totalItens; i++) {
			inteiro indice = encontrarProdutoPorNome(nomeProduto, carrinhoNomes[i])
			escreva("- ", carrinhoNomes[i], " x", carrinhoQuantidade[i], " = R$", precoProduto[indice] * carrinhoQuantidade[i], "\n")
			quantidadeProduto[indice] = quantidadeProduto[indice] - carrinhoQuantidade[i]
			vendidos[indice] = vendidos[indice] + carrinhoQuantidade[i]
			totaisVendidos[indice] = totaisVendidos[indice] + (precoProduto[indice] * carrinhoQuantidade[i])
		}
		// Armazena forma de pagamento
		inteiro i = 0
		enquanto(i < maxFormas e formasPagamentos[i][0] != "") {
			i++
		}
		se(i < maxFormas) {
			formasPagamentos[i][0] = formaPagamento
			formasPagamentos[i][1] = t.real_para_cadeia(subtotal)
		}
		escreva("Total da venda: R$", subtotal, " via ", formaPagamento, "\n")
	} senao {
		escreva("Compra cancelada.\n")
	}
}



	funcao totalizarVenda(cadeia formasPagamentos[][], inteiro tamanho) {
		real totalPix = 0, totalDebito = 0, totalCredito = 0
		para(inteiro i = 0; i < tamanho; i++) {
			se(formasPagamentos[i][0] != "") {
				cadeia tipo = formasPagamentos[i][0]
				real valor = t.cadeia_para_real(formasPagamentos[i][1])
				se(tipo == "Pix") {
					totalPix = totalPix + valor
				} senao se(tipo == "Débito") {
					totalDebito = totalDebito + valor
				} senao se(tipo == "Crédito") {
					totalCredito = totalCredito + valor
				}
			}
		}
		escreva("\nTotais por forma de pagamento:\n")
		escreva("Pix: R$", totalPix, "\n")
		escreva("Débito: R$", totalDebito, "\n")
		escreva("Crédito: R$", totalCredito, "\n")
	}


	funcao listarProdutosVendidos(cadeia nomeProduto[], inteiro vendidos[], real totaisVendidos[]) {
		escreva("\nProdutos vendidos no dia:\n")
		para(inteiro i = 0; i < u.numero_elementos(nomeProduto); i++) {
			se(nomeProduto[i] != "" e vendidos[i] > 0) {
				escreva("- ", nomeProduto[i], " | Quantidade: ", vendidos[i], " | Total: R$", totaisVendidos[i], "\n")
			}
		}
	}

	funcao inserirProduto(cadeia nomeProduto[], real precoProduto[], inteiro quantidadeProduto[], cadeia propriedades[][]) {
		cadeia nome
		escreva("Digite o nome da boneca Monster High: ")
		leia(nome)

		inteiro indice = encontrarProdutoPorNome(nomeProduto, nome)

		se(indice != -1) {
			escreva("Boneca já cadastrada. Informe a quantidade a adicionar: ")
			inteiro adicional
			leia(adicional)
			quantidadeProduto[indice] = quantidadeProduto[indice] + adicional
			retorne
		}

		inteiro total = u.numero_elementos(nomeProduto)
		inteiro posicaoLivre = -1
		para(inteiro i = 0; i < total; i++) {
			se(nomeProduto[i] == "") {
				posicaoLivre = i
				pare
			}
		}

		se(posicaoLivre == -1) {
			escreva("Limite de produtos atingido.")
			retorne
		}

		nomeProduto[posicaoLivre] = nome
		escreva("Digite o preço unitário: ")
		leia(precoProduto[posicaoLivre])
		escreva("Digite a quantidade em estoque: ")
		leia(quantidadeProduto[posicaoLivre])
		escreva("Digite a geração (G1, G2, G3): ")
		propriedades[posicaoLivre][0] = lerEntradaValidaGeracao()
		escreva("Digite a linha (Skullector, Budget, etc.): ")
		leia(propriedades[posicaoLivre][1])
		escreva("Digite o gênero (Masc ou Fem): ")
		propriedades[posicaoLivre][2] = lerEntradaValidaGenero()
	}

	funcao listarProdutos(cadeia nomeProduto[], real precoProduto[], inteiro quantidadeProduto[], cadeia propriedades[][]) {
		inteiro total = u.numero_elementos(nomeProduto)
		escreva("\nLista de Bonecas Monster High:\n")
		para(inteiro i = 0; i < total; i++) {
			se(nomeProduto[i] != "") {
				escreva("Nome: ", nomeProduto[i], " | Preço: R$", precoProduto[i], " | Quantidade: ", quantidadeProduto[i])
				escreva(" | Geração: ", propriedades[i][0], " | Linha: ", propriedades[i][1], " | Gênero: ", propriedades[i][2], "\n")
			}
		}
	}

	funcao consultaProduto(cadeia nomeProduto[], real precoProduto[], inteiro quantidadeProduto[], cadeia propriedades[][]) {
		cadeia filtroGeracao, filtroLinha, filtroGenero

		escreva("Digite a geração a filtrar (ou ENTER para ignorar): ")
		leia(filtroGeracao)
		escreva("Digite a linha a filtrar (ou ENTER para ignorar): ")
		leia(filtroLinha)
		escreva("Digite o gênero a filtrar (ou ENTER para ignorar): ")
		leia(filtroGenero)

		inteiro total = u.numero_elementos(nomeProduto)
		escreva("\nResultados da Consulta:\n")
		para(inteiro i = 0; i < total; i++) {
			se(nomeProduto[i] != "") {
				se((filtroGeracao == "" ou propriedades[i][0] == filtroGeracao) e
				   (filtroLinha == "" ou propriedades[i][1] == filtroLinha) e
				   (filtroGenero == "" ou propriedades[i][2] == filtroGenero)) {
					escreva("Nome: ", nomeProduto[i], " | Preço: R$", precoProduto[i], " | Quantidade: ", quantidadeProduto[i])
					escreva(" | Geração: ", propriedades[i][0], " | Linha: ", propriedades[i][1], " | Gênero: ", propriedades[i][2], "\n")
				}
			}
		}
	}

	funcao alterarProduto(cadeia nomeProduto[], real precoProduto[], inteiro quantidadeProduto[], cadeia propriedades[][]) {
		cadeia nome, entradaTexto
		escreva("Digite o nome da boneca a alterar: ")
		leia(nome)
		inteiro indice = encontrarProdutoPorNome(nomeProduto, nome)
		se(indice == -1) {
			escreva("Produto não encontrado.\n")
			retorne
		}

		escreva("Novo preço (ou ENTER para manter ", precoProduto[indice], "): ")
		leia(entradaTexto)
		se(entradaTexto != "") {
			real preco = t.cadeia_para_real(entradaTexto)
			precoProduto[indice] = preco
		}

		escreva("Nova quantidade (ou ENTER para manter ", quantidadeProduto[indice], "): ")
		leia(entradaTexto)
		se(entradaTexto != "") {
			inteiro quantidade = t.cadeia_para_real(entradaTexto)
			quantidadeProduto[indice] = quantidade
		}

		escreva("Nova geração (G1, G2, G3) (ou ENTER para manter ", propriedades[indice][0], "): ")
		leia(entradaTexto)
		se(entradaTexto != "") {
			enquanto(entradaTexto != "G1" e entradaTexto != "G2" e entradaTexto != "G3") {
				escreva("Valor inválido. Digite apenas G1, G2 ou G3: ")
				leia(entradaTexto)
			}
			propriedades[indice][0] = entradaTexto
		}

		escreva("Nova linha (ou ENTER para manter ", propriedades[indice][1], "): ")
		leia(entradaTexto)
		se(entradaTexto != "") {
			propriedades[indice][1] = entradaTexto
		}

		escreva("Novo gênero (Masc ou Fem) (ou ENTER para manter ", propriedades[indice][2], "): ")
		leia(entradaTexto)
		se(entradaTexto != "") {
			enquanto(entradaTexto != "Masc" e entradaTexto != "Fem") {
				escreva("Valor inválido. Digite apenas Masc ou Fem: ")
				leia(entradaTexto)
			}
			propriedades[indice][2] = entradaTexto
		}
	}

	funcao excluirProduto(cadeia nomeProduto[], real precoProduto[], inteiro quantidadeProduto[], cadeia propriedades[][]) {
		cadeia nome
		escreva("Digite o nome da boneca a excluir: ")
		leia(nome)
		inteiro indice = encontrarProdutoPorNome(nomeProduto, nome)
		se(indice == -1) {
			escreva("Produto não encontrado.\n")
			retorne
		}
		nomeProduto[indice] = ""
		precoProduto[indice] = 0
		quantidadeProduto[indice] = 0
		propriedades[indice][0] = ""
		propriedades[indice][1] = ""
		propriedades[indice][2] = ""
		escreva("Produto excluído com sucesso.\n")
	}

	funcao relatorioFinanceiro(cadeia nomeProduto[], real precoProduto[], inteiro quantidadeProduto[]) {
		real total = 0
		inteiro totalProdutos = u.numero_elementos(nomeProduto)
		escreva("\nRelatório Financeiro:\n")
		para(inteiro i = 0; i < totalProdutos; i++) {
			se(nomeProduto[i] != "") {
				real subtotal = precoProduto[i] * quantidadeProduto[i]
				escreva("Produto: ", nomeProduto[i], " | Total em estoque: R$ ", subtotal, "\n")
				total = total + subtotal
			}
		}
		escreva("Total geral em estoque: R$ ", total, "\n")
	}

	funcao inicio() {
		const inteiro QUANT_PRODUTOS = 3
		const inteiro MAX_FORMAS = 3
		cadeia nomeProduto[QUANT_PRODUTOS]
		real precoProduto[QUANT_PRODUTOS]
		inteiro quantidadeProduto[QUANT_PRODUTOS]
		cadeia propriedades[QUANT_PRODUTOS][3] // [0]=geracao, [1]=linha, [2]=genero
		inteiro vendidos[QUANT_PRODUTOS]
		real totaisVendidos[QUANT_PRODUTOS]
		cadeia formasPagamentos[MAX_FORMAS][2]
		// formasPagamentos[i][0] - forma de pagamento
		// formasPagamentos[i][1] - valor

		// Inicialização
		para(inteiro i = 0; i < QUANT_PRODUTOS; i++) {
			nomeProduto[i] = ""
			precoProduto[i] = 0
			quantidadeProduto[i] = 0
			propriedades[i][0] = ""
			propriedades[i][1] = ""
			propriedades[i][2] = ""
		}
		para(inteiro i = 0; i < MAX_FORMAS; i++) {
			formasPagamentos[i][0] = ""
			formasPagamentos[i][1] = ""
		}

		logico programaEstaRodando = verdadeiro

		enquanto(programaEstaRodando) {
			escreva("\n|> 0 -> Sair")
			escreva("\n|> 1 -> Inserir Produto")
			escreva("\n|> 2 -> Listar Produtos")
			escreva("\n|> 3 -> Alterar Produto")
			escreva("\n|> 4 -> Excluir Produto")
			escreva("\n|> 5 -> Relatório Financeiro")
			escreva("\n|> 6 -> Consulta Produto")
			escreva("\n|> 7 -> Iniciar o caixa")
			escreva("\n|> 8 -> Realizar Venda")
			escreva("\n|> 9 -> Listar produtos vendidos")
			escreva("\n|> 10 -> Totalizar venda")
			escreva("\nEscolha uma opção: ")
			inteiro opcao = lerNumeroComTentativas(0, 10)

			escolha(opcao) {
				caso 0:
					programaEstaRodando = falso
					pare
				caso 1:
					inserirProduto(nomeProduto, precoProduto, quantidadeProduto, propriedades)
					pare
				caso 2:
					listarProdutos(nomeProduto, precoProduto, quantidadeProduto, propriedades)
					pare
				caso 3:
					alterarProduto(nomeProduto, precoProduto, quantidadeProduto, propriedades)
					pare
				caso 4:
					excluirProduto(nomeProduto, precoProduto, quantidadeProduto, propriedades)
					pare
				caso 5:
					relatorioFinanceiro(nomeProduto, precoProduto, quantidadeProduto)
					pare
				caso 6:
					consultaProduto(nomeProduto, precoProduto, quantidadeProduto, propriedades)
					pare
				caso 7:
					para(inteiro i = 0; i < MAX_FORMAS; i++) {
						formasPagamentos[i][0] = ""
						formasPagamentos[i][1] = ""
					}
					para(inteiro i = 0; i < QUANT_PRODUTOS; i++) {
						totaisVendidos[i] = 0.0
					}
					escreva("Caixa iniciado.\n")
					pare
				caso 8:
					realizarVenda(nomeProduto, precoProduto, quantidadeProduto, vendidos, totaisVendidos, formasPagamentos, MAX_FORMAS)
					pare
				caso 9:
					listarProdutosVendidos(nomeProduto, vendidos, totaisVendidos)
					pare
				caso 10:
					totalizarVenda(formasPagamentos, MAX_FORMAS)
					pare
				caso contrario:
					escreva("Opção inválida.\n")
					pare
			}
		}
	}
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 13353; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */