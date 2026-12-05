# Convenções: gosnip

| | |
|---|---|
| **Status** | Aceito |
| **Data** | 2026-12-05 |

Como o código do gosnip é escrito: as convenções que este projeto combinou. Este arquivo só muda por
uma task acordada no refinamento. O `CLAUDE.md` o importa, e o review mostra cada task contra ele.

**Todas foram propostas antes da primeira linha de código**, a partir da stack que a
[SRS](SRS.md) escolheu (Go 1.26.5, Bubble Tea, godog). Por isso nenhuma tem ainda um exemplo real: o
campo **Example:** diz "ainda nenhum", e a primeira task que escrever um arquivo seguindo a convenção
troca essa linha pelo `caminho:linha` dele, no mesmo pull request.

Os comandos que dependem do módulo Go começam com `[ ! -f go.mod ] ||`: até existir um `go.mod` não
há o que conferir, e a convenção passa dizendo isso, em vez de travar o commit dos documentos.

## Nomes e formatação

### O código é formatado pelo gofmt

**Rule:** Todo arquivo `.go` está como o `gofmt` o deixa. Não há outro estilo de formatação.
**Why:** Sem isso, cada diff mistura mudança de formato com mudança de lógica, e o review deixa de ver a segunda.
**Example:** ainda nenhum: convenção proposta, que o código vai seguir.
**Held by:** `test -z "$(gofmt -l .)"`

### O go vet não aponta nada

**Rule:** O código passa no `go vet` sem nenhum aviso.
**Why:** O vet pega erros que compilam: um `Printf` com argumento trocado, uma cópia de mutex, um teste mal declarado.
**Example:** ainda nenhum: convenção proposta, que o código vai seguir.
**Held by:** `[ ! -f go.mod ] || go vet ./...`

### Identificadores e comentários de código em inglês

**Rule:** Nomes de pacotes, tipos, funções e variáveis, e os comentários no código, são em inglês. O texto mostrado ao dev fica em pt-BR, no catálogo de mensagens.
**Why:** Os nomes da biblioteca padrão e das dependências já são em inglês, e misturar `Snippet` com `ParametroSecreto` cria dois vocabulários para a mesma coisa. Documentação e commits seguem o idioma do projeto, o pt-BR.
**Example:** ainda nenhum: convenção proposta, que o código vai seguir.
**Held by:** `review only`

## Erros e mensagens

### Um erro nomeia a causa e embrulha a de baixo

**Rule:** Um erro diz o que falhou e com o quê (o arquivo, o parâmetro), e embrulha o erro de origem com `%w`, para que `errors.Is` e `errors.As` continuem funcionando.
**Why:** Um "falhou ao ler" sem o arquivo faz o dev refazer o diagnóstico (RNF-06), e um erro sem `%w` perde a causa para quem precisa decidir com base nela.
**Example:** ainda nenhum: convenção proposta, que o código vai seguir.
**Held by:** `review only`

### Texto para o dev vem do catálogo

**Rule:** Toda mensagem mostrada ao dev (na TUI, em erro ou em aviso) vem do catálogo de mensagens por identificador. Nenhuma frase é montada concatenando pedaços.
**Why:** É o RNF-03: o catálogo é a costura do i18n, e uma frase concatenada não se traduz porque a ordem das palavras muda entre idiomas.
**Example:** ainda nenhum: convenção proposta, que o código vai seguir.
**Held by:** `review only`

## Comentários e testes

### Um teste fica ao lado do que exercita, e passa

**Rule:** Um teste é um `_test.go` na mesma pasta do código que ele dirige, e dirige o código real, não uma cópia da lógica. A suíte inteira passa antes do commit.
**Why:** Um teste longe do código se afasta do que testa, e um que copia a lógica prova a cópia.
**Example:** ainda nenhum: convenção proposta, que o código vai seguir.
**Held by:** `[ ! -f go.mod ] || go test ./...`

### Cenários de aceitação ficam em features/ e rodam no godog

**Rule:** Os cenários Gherkin de aceitação ficam em `features/`, um `.feature` por estória, e são executados pelo godog (RNF-08). Um passo com o mesmo texto quer dizer uma coisa só em todos os cenários.
**Why:** Um `.feature` que nada executa é documentação que pode mentir sem ninguém ver. O mesmo texto de passo como pré-condição e como resultado se liga a uma única definição, que então confere o que devia preparar.
**Example:** ainda nenhum: convenção proposta, que o código vai seguir. A task que ligar o godog troca este Held by pelo comando dele.
**Held by:** `check-gherkin-steps`

## Logs e dependências

### Uma dependência é fixada, verificada e justificada

**Rule:** Toda dependência está fixada no `go.mod` e no `go.sum`, e uma nova só entra numa task que diz por que ela é necessária e qual é a licença (`docs/RULES.md`).
**Why:** Cada autor a mais é alguém em quem se confia para não ler os segredos do dev (SRS, controle 1b), e uma dependência sem `go.sum` pode mudar sob um build que não mudou nada.
**Example:** ainda nenhum: convenção proposta, que o código vai seguir.
**Held by:** `[ ! -f go.mod ] || go mod verify`
