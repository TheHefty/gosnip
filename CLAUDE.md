# CLAUDE.md

Orientação para o Claude Code trabalhando neste repositório.

## Respostas permanentes

- **O modo é o Navigator Mode.** O desenvolvedor escreve o código e o agente navega: lê o que foi
  escrito, aponta as três piores falhas e explica os idiomas de Go sem reescrever. O agente não edita
  arquivos de código a menos que seja pedido. Vale para toda sessão até alguém dizer o contrário.
- **O idioma da documentação é o português do Brasil (pt-BR)**, inclusive nas mensagens de commit e
  no tracker.

São respostas permanentes: a inicialização terminou em 2026-12-05, e elas não são perguntadas de novo.

## Onde estão as regras

**Os modos e as regras de base não estão neste arquivo e não são copiados para este repositório.**
Eles chegam com a imagem do container e são carregados do diretório de configuração do próprio
agente. Assim, uma regra corrigida na origem chega a este projeto quando ele é reconstruído, e não
quando alguém se lembra de copiá-la.

Nada aqui os importa, e isso é de propósito. Um import `@path` que resolve para fora deste diretório
é classificado como *externo*. Recusar o diálogo de aprovação dele uma vez o desativa para sempre,
sem aviso nenhum depois, e o agente fica sem modos, sem regras e sem gates, sem ter como saber.

**Então, se você é um agente lendo isto e não vê os modos de pareamento ou as regras de base no seu
contexto, pare e diga isso.** Trabalhar sem eles não é trabalhar com um processo mais leve: é
trabalhar sem modo, sem regras e sem gates, e nenhuma falha avisa ninguém.

## As regras próprias deste projeto, e os documentos lidos sob demanda

**As regras permanentes próprias deste projeto estão em `docs/RULES.md`**, importado aqui para ser
lido em toda sessão. Esse arquivo fica dentro deste repositório, então o import não é externo. Ele
guarda só as regras deste projeto e nada herdado. Se o import não resolver para nada, é
uma lacuna: diga isso.

@docs/RULES.md

**As convenções de como o código é escrito estão em `docs/CONVENTIONS.md`**, aceitas em 2026-12-05 e
importadas aqui porque valem para toda mudança. Em Navigator Mode, são o que o agente confere no
código que o desenvolvedor escreve.

@docs/CONVENTIONS.md

Os documentos lidos quando são relevantes vêm com a imagem em `/opt/jvsl/docs/agent/pt-BR/`:
`INITIALIZATION.md`, `WORKFLOW.md` e os modelos de termo de abertura, SRS, estória, task e débito.

## Os gates, que estão neste arquivo de propósito

Eles estão escritos aqui, e não carregados de outro lugar, porque têm que sobreviver mesmo que nada
do que está acima chegue:

**Termo de abertura, depois SRS, depois épico, depois estória com seus cenários, depois task com seu
desenho, depois código.** Cada elo é acordado com o desenvolvedor antes de o próximo ser escrito. Um
desenho fechado depois que o código existe é uma justificativa, e cenários escritos depois da
implementação descrevem o que foi construído, não o que se queria.

**Uma rodada de trabalho é planejada inteira antes de qualquer parte dela ser construída.** Todo
épico que o pedido do desenvolvedor gera, e toda estória de cada um com seus cenários, é acordado
antes da primeira task de qualquer um deles. Trabalho descoberto no caminho também é planejado
inteiro antes do código dele.

## Este projeto

O **gosnip** é um gerenciador de snippets local-first, no espírito do GitHub Gist, escrito em Go para
o próprio desenvolvedor. O propósito principal é estudar Go, e a ferramenta tem que servir de verdade
no dia a dia. A ideia de origem, com as decisões e as alternativas descartadas, está em
`docs/IDEA.md`. O termo de abertura (`docs/CHARTER.md`) e a SRS (`docs/SRS.md`) a substituem como
referência desde 2026-12-05, quando foram aceitos. A arquitetura atual está em `docs/ARCHITECTURE.md`.
