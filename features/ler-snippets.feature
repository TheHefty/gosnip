# language: pt
Funcionalidade: Ler os snippets da pasta
  Para ter os meus snippets à mão
  Como dev que os escreve à mão, um arquivo Markdown por snippet
  Quero que o gosnip leia a pasta e diga o que não conseguiu ler, e por quê

  Contexto:
    Dado que a pasta de snippets é uma pasta de teste vazia

  Cenário: Um snippet completo é lido
    Dado um arquivo "portas.md" com o conteúdo:
      """
      ---
      title: Listar portas abertas
      tags: rede, linux
      type: command
      param: porta = 8080
      secret: senha
      ---
      ss -tlnp | grep {{porta}}
      """
    Quando o gosnip lê a pasta
    Então a lista tem o snippet "Listar portas abertas"
    E o snippet tem as tags "rede" e "linux"
    E o parâmetro "porta" tem o default "8080"
    E o parâmetro "senha" é secreto e não tem default
    E o corpo do snippet é "ss -tlnp | grep {{porta}}"

  Cenário: O default é o resto da linha, com espaços
    Dado um snippet com a linha de cabeçalho "param: remoto = origin main"
    Quando o gosnip lê a pasta
    Então o parâmetro "remoto" tem o default "origin main"

  Esquema do Cenário: Um arquivo inválido é recusado com o motivo
    Dado um arquivo "ruim.md" que <defeito>
    E um arquivo válido "bom.md"
    Quando o gosnip lê a pasta
    Então a lista não tem nada de "ruim.md"
    E a lista tem o snippet de "bom.md"
    E o gosnip diz que recusou "ruim.md" porque <motivo>

    Exemplos:
      | defeito                                        | motivo                                              |
      | não tem a linha "title:"                       | falta o título                                      |
      | tem a linha "secrt: senha" na linha 3          | a chave "secrt" na linha 3 não existe               |
      | tem a linha "secret: senha = x"                | um parâmetro secreto não aceita default             |
      | tem a linha "type: script"                     | o tipo "script" não é prompt, command nem code      |
      | declara o parâmetro "porta" duas vezes         | o parâmetro "porta" foi declarado duas vezes        |
      | não começa com "---"                           | o arquivo não tem cabeçalho                         |
      | abre o cabeçalho com "---" e não o fecha       | o cabeçalho não foi fechado com "---"               |
      | declara o parâmetro "porta" e o corpo não o usa | o parâmetro "porta" foi declarado e não aparece no corpo |

  Cenário: Subpastas são lidas, pastas ocultas e outros arquivos não
    Dado um snippet válido em "rede/portas.md"
    E um snippet válido em ".git/lixo.md"
    E um arquivo "notas.txt"
    Quando o gosnip lê a pasta
    Então a lista tem só o snippet de "rede/portas.md"

  Cenário: GOSNIP_DIR troca a pasta
    Dado que GOSNIP_DIR aponta para outra pasta com um snippet válido
    Quando o gosnip lê a pasta
    Então a lista tem o snippet dessa outra pasta

  Cenário: Sem GOSNIP_DIR, a pasta é a de dados do usuário
    Dado que GOSNIP_DIR não está definida
    E que XDG_DATA_HOME aponta para uma pasta de teste com "gosnip/snippets/portas.md"
    Quando o gosnip lê a pasta
    Então a lista tem o snippet de "portas.md"

  Cenário: A pasta não existe
    Dado que GOSNIP_DIR aponta para uma pasta que não existe
    Quando o gosnip lê a pasta
    Então o gosnip diz qual pasta procurou, que ela não existe, e que pode ser criada ou trocada com GOSNIP_DIR
    E o gosnip não cria a pasta
