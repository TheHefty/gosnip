# Termo de Abertura do Projeto: gosnip

| | |
|---|---|
| **Status** | Aceito |
| **Data** | 2026-12-05 |
| **Autor** | João Lima, com o agente |
| **Tipo** | novo |

## Propósito

O gosnip é um gerenciador de snippets local-first, no espírito do GitHub Gist, que João Lima quer
para uso próprio. Ele guarda prompts usados com frequência, linhas de comando do Linux e trechos de
código, e os deixa **à mão**: sem abrir o site do Gist para procurar o que se quer. O motivo
principal do projeto é estudar Go, e a ferramenta é o veículo do estudo. Mas ela tem que servir de
verdade no dia a dia: nem uma ferramenta em que o estudo seria secundário, nem um exercício que
ninguém usaria. A ideia de origem, com as decisões e as alternativas descartadas, está em
[IDEA.md](IDEA.md).

## No escopo / fora do escopo

Este termo de abertura cobre **uma fatia: o gosnip usável numa máquina, o desktop Linux (KDE Plasma
no Wayland)**. O resto do IDEA.md continua sendo a direção do projeto, mas não é prometido aqui:
cada parte volta numa emenda deste termo de abertura.

**No escopo:**

- snippets guardados como um arquivo Markdown por snippet, numa pasta local, com um cabeçalho de
  metadados (título, tags, tipo, parâmetros) e o corpo do snippet;
- uma TUI de busca que filtra por título e tags, em ordem alfabética;
- parâmetros `{{nome}}`: só os declarados no cabeçalho são substituídos, e cada um pode ter um
  `default`, que a ferramenta mostra para confirmar. O resto de `{{ ... }}` fica intacto;
- **no terminal:** o snippet escolhido, com os parâmetros preenchidos, cai no prompt do bash sem
  executar, por uma integração no `.bashrc` (`bind -x` e `READLINE_LINE`);
- **pelo atalho:** um atalho personalizado do Plasma abre um terminal com o gosnip, num modo em que
  o resultado vai para a área de transferência (`wl-copy`) e a janela fecha;
- um spike curto para confirmar que o conteúdo copiado sobrevive ao fechamento da janela no Plasma
  com Wayland, a questão em aberto do IDEA.md.

**Pronto quando:** no desktop, João usa o gosnip com os próprios snippets, pelo menos ~10 reais
entre prompts, comandos e trechos de código, escritos à mão. Pelo terminal, o comando cai no prompt.
Pelo atalho do Plasma, o texto vai para a área de transferência e é colado num chat de IA.

**Fora do escopo, por enquanto** (cada item é uma emenda futura, não uma omissão):

- **captura**, tanto do último comando do shell quanto do texto copiado. Na fatia, os snippets são
  escritos à mão, o que o formato permite;
- **sincronização** entre máquinas por um repositório Git privado, com o merge em três vias por
  campo e a tela de conflito;
- **o notebook Windows com WSL** e o binário para Windows, com a área de transferência e o atalho do
  Windows;
- **o dev container** como lugar de uso;
- **a importação dos gists** do GitHub e o cliente HTTP dela;
- **a publicação de releases** com binários;
- **a concorrência** como tópico de estudo deliberado;
- `choices` nos parâmetros, só se não couber nas horas; a decisão fica para a SRS.

**Fora do escopo do projeto**, já descartado no IDEA.md: interface gráfica própria, servidor de
sincronização próprio, CRDT no texto, `text/template` como motor de parâmetros, lógica (`if`, laços)
nos snippets, busca fuzzy com pesos e ordenação por frecência.

## Stakeholders

- **João Lima: desenvolvedor, único usuário e dono do escopo.** Decide o que significa "pronto",
  aceita cada task na revisão e é quem tem que ser consultado antes de o escopo mudar.
- **O agente: navegador** (Navigator Mode). Não decide escopo nem aceita trabalho.

## Prazo e horas

- **Prazo:** 8 dias, de 2026-12-05 a **2026-12-13**. O fim de semana de 5–6/12 fica para os
  documentos: este termo de abertura, a SRS, as convenções, o épico e as estórias com cenários. O de
  12–13/12 fica para o código da fatia.
- **Horas:** **~23,5–30 h** de João. São ~5–8 h nos documentos e ~18,5–22 h no código, que ele
  escreve enquanto aprende Go. As horas do código são a soma das estimativas das 11 tasks acordadas
  no refinamento de 2026-12-05, que incluem o spike do `wl-copy`, a ligação do godog e os controles
  de segurança da SRS.

As duas são estimativas. Uma emenda que leve o projeto além de qualquer uma delas volta a este termo
de abertura antes, no seu próprio gate.

## Decisões permanentes

- **Modo de trabalho: Navigator Mode.** João escreve o código e o agente navega. O projeto existe
  para estudar Go, e o estudo está em escrever, não em ler o que o agente escreveu. Também está no
  `CLAUDE.md`.
- **Idioma da documentação: português do Brasil**, em todos os documentos, nas mensagens de commit e
  no tracker. É o idioma em que a ideia foi escrita e em que o dev trabalha. Também está no
  `CLAUDE.md`. O `LICENSE` é a exceção: é o texto canônico em inglês da licença MIT.
- **Memória de longo prazo: ligada**, com o marcador `.ai-memory.toml`. Compra um handoff entre
  sessões e a busca no que já foi decidido. Em troca, prompts e trechos de ferramentas são gravados
  em disco, nesta máquina e só para este projeto. Nenhum provedor de LLM está configurado, então
  nada sai da máquina.
- **Licença: MIT**, no `LICENSE`, em nome de João Lima. É permissiva e curta, e não impede publicar
  binários depois. Ainda não há manifesto com campo de licença (o `go.mod` não tem um) nem README:
  o README a cita quando for escrito. As dependências ainda não foram escolhidas. A compatibilidade
  delas com a MIT é verificada na SRS, quando a biblioteca de TUI e o runner de Gherkin forem
  fixados.

## O que mudaria este termo de abertura

- **Trazer de volta qualquer item de "fora do escopo, por enquanto"**, a começar pela captura. Cada
  um é uma emenda com prazo e horas próprios.
- **Sair do uso pessoal.** O gosnip é de uso pessoal, nos dados do próprio dev, sem fim econômico.
  Isso o deixa fora da LGPD (Lei 13.709/2018, art. 4º, I). A condição termina se outras pessoas
  passarem a usar dados delas num serviço operado por João, se ele cobrar pelo gosnip ou se o
  gosnip passar a guardar dados de terceiros. O mapa de dados e as regras sobre segredos ficam na
  SRS e no `docs/RULES.md`.
- **Uma mudança de propósito**, por exemplo se o estudo de Go deixar de ser o motivo principal.

## Desfecho

Aceito por João Lima em 2026-12-05, como foi escrito. O grilling mudou o alvo: da ideia inteira do
IDEA.md para uma fatia usável no desktop Linux, com código no fim de semana de 12–13/12. A captura,
que era uma das formas principais de uso na ideia, ficou de fora para caber nas horas. O critério de
"pronto" e o adiamento dos `choices` foram propostos pelo agente e aceitos com o resto.

**Emenda 1, 2026-12-05.** As horas passaram de ~17–24 h para ~19–26 h, porque os controles de
segurança escolhidos no grilling da SRS acrescentam ~2 h ao código. O prazo não mudou. A emenda foi
aceita por João Lima antes do gate da SRS, como a regra pede. No mesmo grilling, os `choices` nos
parâmetros ficaram fora desta fatia.

**Emenda 2, 2026-12-05.** As horas passaram de ~19–26 h para ~23,5–30 h. O refinamento quebrou as
cinco estórias em 11 tasks, e a soma das estimativas delas (~18,5–22 h) passou das ~14–18 h que o
código tinha. João escolheu emendar as horas, entre emendar as horas, empurrar o prazo ou cortar uma
estória. O prazo continua 2026-12-13.
