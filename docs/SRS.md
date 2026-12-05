# Especificação de Requisitos de Software: gosnip

| | |
|---|---|
| **Status** | Aceito |
| **Data** | 2026-12-05 |
| **Autor** | João Lima, com o agente |

O que o gosnip precisa fazer na fatia prometida pelo [termo de abertura](CHARTER.md): usável no
desktop Linux (KDE Plasma no Wayland), pelo terminal e pelo atalho global, até 2026-12-13. O que o
termo de abertura deixou fora (captura, sincronização, Windows, dev container, gists, releases,
concorrência, `choices`) não tem requisito aqui. Cada item chega numa emenda.

## Requisitos funcionais

### Snippets em arquivo

- **RF-01.** Cada snippet é um arquivo Markdown próprio, com um cabeçalho de metadados (título, tags,
  tipo, parâmetros) e o corpo do snippet. O arquivo é legível e editável à mão.
- **RF-02.** Os snippets ficam em `$XDG_DATA_HOME/gosnip/snippets` (`~/.local/share/gosnip/snippets`
  quando a variável não existe). Se `GOSNIP_DIR` estiver definida, a pasta é a que ela indica.
- **RF-03.** O tipo de um snippet é um de: prompt, comando ou código.
- **RF-04.** Um arquivo que não pode ser lido como snippet (cabeçalho malformado, sem título,
  parâmetro inválido) não derruba a ferramenta. Ele fica fora da lista, e a ferramenta diz qual
  arquivo foi recusado e por quê.

### Busca

- **RF-05.** Uma TUI lista os snippets em ordem alfabética do título. O que o dev digita filtra a
  lista por título e por tags.
- **RF-06.** A TUI funciona só pelo teclado: filtrar, mover a seleção, escolher e desistir.

### Parâmetros

- **RF-07.** Um parâmetro aparece no corpo como `{{nome}}` e só é substituído se `nome` estiver
  declarado no cabeçalho. Qualquer outro `{{ ... }}` fica intacto. A substituição não tem lógica:
  sem condicionais nem laços.
- **RF-08.** Um parâmetro pode ter um `default`. Ao usar o snippet, a ferramenta pergunta o valor de
  cada parâmetro declarado e mostra o `default`, quando há um, para o dev confirmar ou trocar.
- **RF-09.** Um parâmetro pode ser marcado como `secret: true`. Um parâmetro `secret` não pode ter
  `default`: o snippet que tenta isso é recusado como em RF-04, com o motivo dito.
- **RF-10.** O valor digitado num parâmetro `secret` não aparece em claro na tela enquanto é
  digitado.

### No terminal

- **RF-11.** Uma integração com o bash, ligada a uma tecla, abre a TUI. O snippet escolhido, com os
  parâmetros preenchidos, cai no prompt do shell sem executar, para ser conferido antes do Enter.
- **RF-12.** Se o snippet tem algum parâmetro `secret`, o comando cai no prompt com um espaço na
  frente, para que o bash não o grave no histórico quando o `HISTCONTROL` tem `ignorespace` ou
  `ignoreboth`.
- **RF-13.** Ao usar um snippet com parâmetro `secret`, se o `HISTCONTROL` do shell não tem
  `ignorespace` nem `ignoreboth`, a integração avisa que o comando vai para o histórico e diz como
  resolver.
- **RF-14.** O gosnip traz o trecho da integração para o `.bashrc`, e o dev o instala seguindo uma
  instrução. A ferramenta não edita o `.bashrc` sozinha.

### Pelo atalho

- **RF-15.** Há um modo em que o snippet escolhido, com os parâmetros preenchidos, vai para a área de
  transferência do Wayland e a janela fecha. O texto continua disponível para colar depois que a
  janela fecha.
- **RF-16.** Um atalho personalizado do KDE Plasma abre um terminal com o gosnip nesse modo. O
  projeto documenta como criar o atalho.
- **RF-17.** No modo atalho, um snippet com parâmetro `secret` não é copiado. A ferramenta diz que
  ele tem um segredo e que deve ser usado pelo terminal.

## Requisitos não funcionais

- **RNF-01. Plataforma.** Linux, no desktop com KDE Plasma no Wayland, e bash como shell. Go 1.26.5,
  como no `.agent-container.stack.json`. Um binário só.
- **RNF-02. Desempenho.** Com 200 snippets na pasta, a TUI abre e filtra sem atraso que o dev perceba.
  Não há índice local nesta fatia: os arquivos são lidos na abertura. O índice do IDEA.md volta se
  essa medida deixar de valer.
- **RNF-03. Mensagens fora do código.** Todo texto mostrado ao dev vem de um catálogo por
  identificador, desde o primeiro commit, mesmo com só pt-BR. Nenhuma frase é montada concatenando
  pedaços traduzidos.
- **RNF-04. Acessibilidade.** Tudo é feito pelo teclado (RF-06), e nenhum estado é comunicado só por
  cor: seleção, erro e aviso têm também texto ou marcador.
- **RNF-05. Leitor de tela: fora desta fatia.** Um modo que funcione com o Orca, sem redesenhar a
  tela inteira a cada tecla, não entra. Motivo: custa ~2–4 h dentro de ~14–18 h de código. Fica
  registrado para uma emenda.
- **RNF-06. Falhas dizem a causa.** Toda recusa ou erro diz o que falhou, o que era esperado e o que
  fazer (arquivo recusado, `wl-copy` ausente, `HISTCONTROL` sem `ignorespace`).
- **RNF-07. Dependências.** Bubble Tea, `bubbles` e `lipgloss` (Charm) para a TUI, e godog nos testes.
  Todas são MIT, compatíveis com a licença do projeto. Uma dependência nova só entra justificada
  numa task (ver Segurança). Externos em tempo de uso: `bash` e `wl-copy` (`wl-clipboard`).
- **RNF-08. Estratégia de testes.** Os cenários Gherkin de aceitação, nos arquivos `.feature`, são
  executados pelo Cucumber em Go, o godog. Isto registra a estratégia, não liga o runner. A task que
  ligar o runner nomeia as dependências e onde ele roda, vê o `.feature` exato falhar pelo
  comportamento que falta antes de dizer que está coberto, e escreve aqui, uma vez, a linha
  `Cucumber messages command: <comando>`. O `go test` continua sendo a suíte nativa dos testes de
  unidade e integração.

## Dados e aspectos legais

**Uso pessoal, fora do escopo da LGPD.** O gosnip é usado por uma pessoa natural, João Lima, nos
próprios dados e sem fim econômico (Lei 13.709/2018, art. 4º, I). Não há provedor de aplicação
servindo terceiros, então o Marco Civil não se aplica.

**Mapa de dados:**

| Dado | Por quê | Onde mora | Por quanto tempo |
|---|---|---|---|
| Snippets do dev (prompts, comandos, código), que podem conter dados dele | é o que a ferramenta guarda | arquivos na pasta de RF-02, no desktop | até o dev apagar o arquivo |
| Valores digitados em parâmetros | preencher o snippet na hora | só na memória do processo, depois no prompt do shell ou na área de transferência | o processo não guarda; o shell e o Klipper seguem as regras deles (ver Segurança) |

Nenhum dado de terceiro é processado. Não há pedido de titular a responder, nem controlador além do
próprio dev.

**O que encerraria esta condição** (do termo de abertura): outras pessoas usando dados delas num
serviço operado por João, cobrar pelo gosnip, ou guardar dados de terceiros. Qualquer uma reabre esta
seção antes de o código mudar.

Mesmo fora da lei, o projeto quer regras sobre segredos nos snippets. Elas estão em Segurança e em
[docs/RULES.md](RULES.md).

Isto é andaime, não aconselhamento jurídico, e não foi revisado por ninguém qualificado.

## Segurança

### Modelo de ameaças

Nas palavras de João Lima:

- **O que tem valor:** chaves e senhas que forem passadas como parâmetro, e o token do gh para
  importar gists.
- **Quem / por qual entrada:** dependências comprometidas podem conseguir ler essas chaves e senhas.

Acrescentadas por ele depois de o agente apontar que existem:

- o `~/.bash_history`, para onde vai o comando com o segredo preenchido depois do Enter;
- o histórico da área de transferência do Klipper, que guarda o que o modo atalho copia;
- o arquivo do snippet, onde um `default` com segredo fica gravado e, quando a sincronização chegar,
  vai para o repositório Git.

O token do gh não é tocado nesta fatia, porque a importação ficou fora. Volta a este modelo na emenda
que a trouxer.

### Controles

Escolhidos por João Lima entre as opções propostas:

- **T1, dependência comprometida: 1b.** O `go.sum` e o checksum database do Go, mais poucas
  dependências, cada nova justificada numa task (RNF-07). Não escolhidos: 1a (só o padrão do Go) e
  1c (1b mais `govulncheck` no pre-commit, que pega vulnerabilidade conhecida, não código malicioso
  novo).
- **T2, segredo no histórico do bash: 2b.** O comando com parâmetro `secret` cai no prompt com um
  espaço na frente, e a integração avisa quando o `HISTCONTROL` não o protege (RF-12, RF-13). Não
  escolhido: 2a (nada; o espaço manual).
- **T3, segredo no histórico do Klipper: 3b.** O modo atalho recusa um snippet com parâmetro
  `secret` (RF-17). Não escolhidos: 3a (nada) e 3c (copiar marcado como senha para o Klipper não
  guardar; não se sabe se o `wl-copy` consegue).
- **T4, segredo gravado como `default`: 4b.** Um parâmetro `secret` não aceita `default`, e o
  snippet é recusado (RF-09). Não escolhido: 4a (só uma regra escrita).

### Riscos aceitos

Aceitos por João Lima. O motivo, nas palavras dele: "por questão de tamanho e número de envolvidos
no projeto, apertar a defesa só atrapalharia agora".

- Uma dependência comprometida roda com as permissões do dev e lê o que quiser no disco, inclusive o
  token do gh e os arquivos de snippet.
- Um segredo escrito direto no corpo do snippet, sem ser parâmetro, não é detectado.
- Um segredo digitado num parâmetro sem a marca `secret` vai para o histórico do bash e do Klipper
  normalmente.

## Épicos e estórias

### Épico: usar o gosnip no desktop Linux, pelo terminal e pelo atalho

Entrega a fatia inteira do termo de abertura. Pronto quando o critério de "pronto" de lá valer.

Deadline and hours: none — este épico é a fatia que o termo de abertura (com a emenda 1) já mede:
prazo 2026-12-13 e ~18,5–22 h de código dentro das ~23,5–30 h (emenda 2).

Estórias:

1. **Ler os snippets da pasta.** O formato do arquivo, a pasta de RF-02 e a recusa com motivo
   (RF-01 a RF-04, RF-09).
2. **Buscar um snippet na TUI.** A lista, o filtro e o teclado (RF-05, RF-06, RNF-04).
3. **Preencher os parâmetros.** Os nomes declarados, o `default` e o segredo que não aparece na tela
   (RF-07, RF-08, RF-10).
4. **Pôr o comando no prompt do bash.** A integração e o espaço na frente para segredos
   (RF-11 a RF-14).
5. **Copiar pelo atalho do Plasma.** O modo atalho, o spike do `wl-copy`, o atalho e a recusa de
   segredo (RF-15 a RF-17).

O catálogo de mensagens (RNF-03) e a ligação do godog (RNF-08) entram como tasks da primeira estória
que precisar deles.

## Alternativas consideradas

- **Não fazer nada e continuar no GitHub Gist:** rejeitado porque o problema é justamente abrir o
  site para procurar, e o projeto existe para estudar Go.
- **tview como biblioteca de TUI:** rejeitado porque espalha o estado em widgets e callbacks, e o
  modelo de estados e eventos é um tópico de estudo.
- **Sem TUI, com o `fzf` escolhendo:** rejeitado porque tira um tópico de estudo inteiro e cria uma
  dependência externa.
- **Índice local para a busca:** adiado. Com dezenas de arquivos, ler tudo na abertura basta (RNF-02).
- **Captura e `choices` nesta fatia:** fora, para caber nas horas (termo de abertura).
- As alternativas de formato, motor de parâmetros, sincronização e interface gráfica já foram
  descartadas no [IDEA.md](IDEA.md).

## Desfecho

Aceita por João Lima em 2026-12-05, junto com o `docs/RULES.md`, como foi escrita. O grilling decidiu
a biblioteca de TUI (Bubble Tea), tirou o modo leitor de tela e os `choices` desta fatia, e montou a
seção de segurança: modelo de ameaças nas palavras de João, os controles 1b, 2b, 3b e 4b, e os riscos
aceitos. Os controles acrescentaram ~2 h e levaram à emenda 1 do termo de abertura. RF-04, RF-10,
RF-14, a medida de RNF-02 e a decomposição em um épico com cinco estórias foram propostos pelo agente
e aceitos com o resto.
