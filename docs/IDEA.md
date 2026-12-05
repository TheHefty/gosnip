---
state: ready
stacks:
  go: undecided
---

## Purpose and who it is for

Uma ferramenta local-first para guardar snippets, no espírito do GitHub Gist, para uso do próprio
dev que propôs a ideia. O motivo principal é estudar Go: a ferramenta é o veículo do estudo.

O equilíbrio entre estudo e uso é um meio-termo: o projeto existe para estudar Go, mas a ferramenta
precisa servir de verdade no dia a dia do dev. O que ela guarda:

- prompts usados com frequência;
- linhas de comando do Linux;
- trechos de código.

O que o dev espera dela: acesso rápido aos snippets e, de preferência, parâmetros, ou seja,
variáveis no snippet que são preenchidas na hora de usar. "Rápido" quer dizer **estar à mão**: não
ter que abrir o site do Gist e procurar o que se quer. Não é um requisito de busca sofisticada.

Há dois momentos de uso, e a ferramenta atende os dois:

- **no terminal:** o dev chama a ferramenta, busca, preenche os parâmetros e o comando cai no prompt
  do shell, para ser conferido antes de rodar;
- **em qualquer lugar:** um atalho global abre uma janela de busca, e o resultado vai para a área de
  transferência para ser colado onde o dev estiver, como o chat de uma IA ou o editor.

O dev usa a ferramenta em várias máquinas, então os snippets precisam ser sincronizados entre elas.
As máquinas são:

- um desktop Linux, com KDE Plasma no Wayland;
- um notebook Windows com WSL;
- o dev container.

Os ambientes não oferecem a mesma coisa. No notebook, o terminal roda no WSL, que é Linux, mas o
atalho global e a área de transferência são do Windows. O dev container é só terminal: não tem
interface gráfica própria nem atalho global, e a área de transferência é a do host.

O dev cria e edita snippets em mais de uma máquina sem conexão e só sincroniza depois. Por isso a
sincronização precisa lidar com conflitos: o mesmo snippet pode ter sido mudado em duas máquinas
antes da sincronização.

Um snippet entra na ferramenta em dois momentos reais:

- **logo depois de rodar um comando que deu certo**: o dev guarda a última linha do histórico do
  shell;
- **com o texto copiado**: por exemplo, um prompt que o dev acabou de escrever no chat de uma IA.

Além disso, o dev já tem gists no GitHub e quer trazê-los para o gosnip.

O que o dev quer estudar em Go com o projeto:

- uma TUI, com o modelo de estados e eventos da biblioteca escolhida;
- leitura e escrita de arquivos, com parsing de Markdown e do cabeçalho de metadados;
- chamar o Git, como processo externo ou por uma biblioteca em Go;
- o merge em três vias por campo, um bom terreno para estudar testes em Go;
- compilar para Linux e Windows, e lidar com a área de transferência de cada sistema;
- concorrência;
- publicar um binário com releases;
- um cliente HTTP de API, com a importação dos gists.

## Decisions and discarded alternatives

- **Go como linguagem.** Vem do próprio propósito: o projeto existe para estudar Go.
- **Meio-termo entre estudo e uso real.** Descartados os dois extremos: uma ferramenta só para uso,
  em que o estudo seria secundário, e um exercício puro, que ninguém usaria.
- **Dois pontos de acesso: terminal e atalho global.** Os dois atendem momentos de uso diferentes:
  comando no shell, prompt na área de transferência. Nenhum dos dois foi descartado.
- **Várias máquinas, com sincronização.** Descartado o uso em uma máquina só, em que "local-first"
  quereria dizer apenas "sem nuvem".
- **Edição offline em mais de uma máquina.** Descartada a premissa de estar sempre online, em que
  bastaria "o que salvei aqui aparece lá". A sincronização tem que tratar conflitos.
- **Conflitos: merge por campo, e pergunta quando o mesmo campo mudou dos dois lados.** O snippet tem
  campos separados (título, tags, corpo). Edições em campos diferentes entram sozinhas. Quando o
  mesmo campo mudou nas duas máquinas, o snippet fica marcado como em conflito e o dev escolhe ou
  junta na mão. Descartados:
  - *último a salvar vence*: perde uma edição sem avisar;
  - *merge automático completo com CRDT no texto*: é o maior pedaço de escopo da ideia e não é
    necessário para o uso, porque snippets são pequenos e conflitos reais devem ser raros. Seria
    interessante como estudo, mas ficou de fora.
- **Sem servidor próprio.** O transporte da sincronização é algo que o dev já tem. O gosnip só lê,
  escreve e faz o merge. Descartado um serviço de sincronização em Go, que seria um bom estudo de
  HTTP, mas exigiria manter uma máquina sempre ligada.
- **Transporte: um repositório Git privado.** Funciona igual nas três máquinas: o Linux e o WSL têm
  Git nativo, e o dev container já vem com `git` e `gh`. O histórico vem de graça, e o dev já sabe
  operar e depurar Git. O merge de linhas do Git não é usado: o gosnip faz o próprio merge por campo,
  comparando a versão local, a remota e a última sincronizada. Descartados:
  - *Syncthing*: precisa de um daemon em cada máquina, desajeitado num dev container que é recriado,
    e os conflitos viram cópias `.sync-conflict`;
  - *pasta na nuvem (Dropbox, Google Drive)*: suporte ruim ou inexistente no WSL e no dev container.
- **Armazenamento: um arquivo Markdown por snippet.** Um cabeçalho de metadados (título, tags, tipo,
  parâmetros) guarda os campos do merge, e o corpo é o próprio snippet. O arquivo fica legível no
  GitHub, editável à mão e com diff limpo. Para a busca ser rápida, cada máquina pode manter um índice
  local, que não é sincronizado e é reconstruível a partir dos arquivos. Descartado o *SQLite como
  fonte da verdade*: é binário e não dá diff nem merge pelo Git.
- **Parâmetros: `{{nome}}`, só os declarados.** Só são substituídos os nomes declarados em `params:`
  no cabeçalho. Qualquer outro `{{ ... }}` fica intacto, como num snippet de Helm ou de Go template.
  Os três tipos de conteúdo já usam quase todos os delimitadores (`$VAR` e `{a,b}` no shell, `{{ }}`
  em templates, `<tags>` em prompts), e restringir aos nomes declarados resolve a colisão.
- **Só substituição, sem lógica.** Sem `if` nem laços. Descartado o `text/template` do Go como motor:
  seria um bom estudo da biblioteca padrão, mas ele interpreta qualquer `{{` e quebraria os snippets
  de Helm e Go.
- **Cada parâmetro pode ter `default` e, opcionalmente, `choices`.** Na hora de usar, a ferramenta
  pergunta o que não tem default e mostra o default para o dev confirmar.
- **Uma interface só: a TUI, com o atalho global delegado ao sistema.** O gosnip é um binário Go com
  uma TUI de busca. No terminal, o resultado vai para o prompt do shell. O atalho global é um atalho
  do próprio sistema (GNOME, KDE ou o compositor no Linux; Windows Terminal ou um `.lnk` no Windows)
  que abre uma janela de terminal rodando o mesmo gosnip, num modo em que o resultado vai para a área
  de transferência e a janela fecha. No Windows roda o binário compilado para Windows. Descartada uma
  *interface gráfica própria* (Fyne, Wails): é mais escopo, e as bibliotecas de atalho global
  multiplataforma em Go são frágeis no Wayland, onde só o compositor registra atalhos globais.
- **No terminal, o comando cai no prompt do shell, sem executar.** O dev confere, ajusta e dá Enter,
  e o comando entra no histórico do shell como se tivesse sido digitado. Isso exige uma integração
  com o shell: uma função no `.bashrc` ligada a uma tecla com `bind -x`, que escreve em
  `READLINE_LINE`. É a mesma integração que lê o último comando para a captura. Descartado *executar
  direto*: é mais rápido, mas não dá chance de revisão, e a ferramenta vai guardar comandos
  destrutivos (`rm`, `git push --force`) com parâmetros preenchidos na hora.
- **No desktop (KDE Plasma, Wayland), o atalho global é um atalho personalizado do Plasma** que abre
  o terminal com o gosnip. A área de transferência usa o `wl-copy`. Os atalhos globais no Wayland só
  podem ser registrados pelo compositor, o que confirma a decisão de delegar o atalho ao sistema.
- **Captura a partir do último comando e da área de transferência.** São os dois momentos reais em
  que o dev quer guardar algo. Escrever um snippet do zero, com o `$EDITOR` abrindo o modelo do
  arquivo, não foi apontado como caso de uso, e não entra como forma principal de captura.
- **Parametrizar: na captura, opcional, ou depois.** A captura pede só o título, para que a captura
  pelo atalho seja rápida. Ali mesmo o dev pode, se quiser, selecionar um trecho do texto e dar um
  nome a ele: o trecho vira `{{nome}}`, e o valor literal vira o `default`. Também dá para
  parametrizar depois, na TUI ou no arquivo. Descartados:
  - *parametrizar obrigatoriamente na captura*: deixa lenta a captura pelo atalho;
  - *só depois*: perde o momento em que o dev lembra o que varia.
- **Concorrência e publicação com releases entram no escopo de estudo**, a pedido do dev, além do
  que o desenho da ferramenta já exercitava.
- **Importação dos gists do GitHub entra no escopo.** O dev tem gists e quer trazê-los. A importação
  também dá um cliente HTTP de API em Go para estudar.
- **Na importação, um snippet por arquivo do gist.** No gosnip, um snippet tem um corpo só, e os
  arquivos de um gist são coisas que o dev busca e usa separadas.
  - *Título*: a descrição do gist. Se o gist tem mais de um arquivo, o nome do arquivo vem junto
    (`Setup do servidor — setup.sh`). Gist sem descrição usa só o nome do arquivo.
  - *Tags*: `gist`, para marcar a origem, e a linguagem que o GitHub detecta para o arquivo.
  - *Origem*: o cabeçalho guarda o id do gist e o nome do arquivo.

  Descartado *um snippet por gist*, com os arquivos concatenados: o snippet teria mais de um corpo,
  o que quebra o formato decidido.
- **A importação pode ser repetida e só traz o que é novo.** O id do gist e o nome do arquivo no
  cabeçalho identificam o que já foi importado. Reimportar traz gists novos e arquivos novos em gists
  antigos, e não toca no que já foi importado, nem se o gist mudou no GitHub: depois da importação, a
  fonte da verdade daquele snippet é o gosnip. Isso cobre a transição, em que o dev ainda cria um
  gist por hábito. Descartado *atualizar a partir do gist*: o gist entraria como um segundo remoto no
  merge por campo, muito escopo para um caso em que a ideia é parar de usar o Gist.
- **Autenticação da importação: o gosnip nunca guarda token.** Ele usa a variável de ambiente
  `GITHUB_TOKEN` e, se ela não existir, a saída de `gh auth token`. Se nenhum dos dois existir, a
  importação para com uma mensagem dizendo como resolver, sem pedir o token interativamente. Só a
  importação precisa de token: a sincronização usa as credenciais que o próprio Git já tem.
  Descartado *um token próprio na configuração do gosnip*: seria mais um segredo em arquivo, em três
  máquinas, para algo usado de vez em quando.
- **Busca: um filtro simples.** O dev digita, e a lista filtra por título e tags, em ordem
  alfabética. "Rápido" quer dizer estar à mão, não busca sofisticada. Busca fuzzy com pesos,
  ordenação por frecência e filtro por contexto (prompts primeiro no atalho, comandos no terminal)
  não são requisitos: ficam como possíveis extras de estudo, fora do escopo inicial.

## Stack

Go (versão a decidir), num binário só, compilado para Linux e para Windows. A interface é uma TUI no
terminal; a biblioteca de TUI ainda não foi escolhida (o Bubble Tea apareceu como exemplo).

O que o gosnip usa de fora, conforme as decisões acima:

- **Git**, como transporte da sincronização, num repositório privado;
- **uma integração com o bash** no `.bashrc` (`bind -x` e `READLINE_LINE`), para pôr o comando no
  prompt e ler o último comando;
- **`wl-copy`** para a área de transferência no desktop (KDE Plasma, Wayland), e a área de
  transferência do Windows no notebook;
- **o atalho global do sistema**: atalho personalizado do Plasma no desktop; Windows Terminal ou um
  `.lnk` no notebook;
- **`gh`**, opcional, só como fonte do token para a importação dos gists, quando `GITHUB_TOKEN` não
  existe.

## Open questions

- Como o gosnip guarda a "última versão sincronizada" de cada snippet, a base do merge por campo?
  Pode ser o próprio histórico do Git.
- Copiar e fechar a janela logo em seguida preserva o conteúdo no KDE Plasma com Wayland? O
  `wl-copy` fica em segundo plano servindo a área de transferência, e o Klipper guarda o que foi
  copiado, então a expectativa é que sim. Isso não foi verificado, e é um spike curto no projeto.
- No notebook há duas instalações: o binário Windows, para o atalho global, e o binário Linux no WSL,
  para o terminal. Elas compartilham um clone do repositório (o do WSL, acessado pelo Windows via
  `\\wsl$`, ou o contrário) ou cada uma tem o seu clone e sincroniza sozinha?
- Qual biblioteca de TUI usar?
- Onde a concorrência entra de forma natural, sem ser forçada? Candidatos: sincronizar com o remoto
  em segundo plano enquanto a TUI está aberta, ou montar o índice local lendo os arquivos em
  paralelo.
- Como publicar as releases? Por exemplo, GoReleaser num GitHub Actions, publicando os binários de
  Linux e Windows a cada tag.
- Como ler "o último comando" com confiabilidade? O bash só grava o histórico em arquivo ao sair,
  a menos que o `PROMPT_COMMAND` faça `history -a`. Pode ficar na mesma integração com o shell que
  põe o comando no prompt.
- No dev container, como os snippets chegam? Por um clone do repositório, ou por um volume montado
  do host?
