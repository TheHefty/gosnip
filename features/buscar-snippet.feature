# language: pt
Funcionalidade: Buscar um snippet na TUI
  Para achar um snippet sem abrir o Gist
  Como dev com a TUI do gosnip aberta
  Quero filtrar a lista digitando e escolher só pelo teclado

  Contexto:
    Dado a pasta de snippets com:
      | arquivo     | title                 | tags           |
      | portas.md   | Listar portas abertas | rede, linux    |
      | push.md     | Git push forçado      | git            |
      | revisao.md  | Prompt de revisão     | ia, código     |

  Cenário: Sem filtro, todos aparecem em ordem alfabética
    Quando o dev abre a TUI
    Então a lista mostra "Git push forçado", "Listar portas abertas" e "Prompt de revisão", nessa ordem
    E cada linha mostra o título e as tags do snippet

  Cenário: O filtro acha um trecho do título, sem diferenciar maiúsculas
    Quando o dev digita "PORTA"
    Então a lista mostra só "Listar portas abertas"

  Cenário: O filtro acha pelas tags
    Quando o dev digita "ia"
    Então a lista mostra só "Prompt de revisão"

  Cenário: Palavras digitadas se somam, em qualquer ordem
    Quando o dev digita "linux listar"
    Então a lista mostra só "Listar portas abertas"

  Cenário: Acento conta
    Quando o dev digita "revisao"
    Então a lista não mostra nenhum snippet

  Cenário: Filtro sem resultado diz isso
    Quando o dev digita "kubernetes"
    Então a TUI diz que nenhum snippet casa com "kubernetes"

  Cenário: A seleção se move pelo teclado e não depende só de cor
    Quando o dev abre a TUI
    E aperta seta para baixo
    Então "Listar portas abertas" está selecionado
    E a linha selecionada tem um marcador de texto, além da cor

  Cenário: Enter escolhe o snippet selecionado
    Quando o dev digita "push" e aperta Enter
    Então o snippet escolhido é "Git push forçado"

  Cenário: Esc desiste sem escolher nada
    Quando o dev abre a TUI e aperta Esc
    Então a TUI fecha sem escolher nenhum snippet

  Cenário: Arquivos recusados aparecem na TUI
    Dado um arquivo "ruim.md" sem cabeçalho na pasta
    Quando o dev abre a TUI
    Então a TUI avisa que 1 arquivo foi recusado
    E o aviso mostra "ruim.md" e o motivo
