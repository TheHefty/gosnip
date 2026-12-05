# language: pt
Funcionalidade: Preencher os parâmetros
  Para usar um snippet com os valores de agora
  Como dev que escolheu um snippet com parâmetros
  Quero que o gosnip pergunte cada valor e só troque o que foi declarado

  Cenário: Cada parâmetro é perguntado, na ordem em que foi declarado
    Dado o snippet escolhido com o cabeçalho "param: host" e "param: porta = 8080"
    E o corpo "nc -zv {{host}} {{porta}}"
    Quando o gosnip pede os parâmetros
    Então ele pergunta primeiro "host" e depois "porta"

  Cenário: O default aparece já preenchido, e Enter o confirma
    Dado o snippet escolhido com o cabeçalho "param: porta = 8080"
    E o corpo "ss -tlnp | grep {{porta}}"
    Quando o dev confirma "porta" sem mudar nada
    Então o texto final é "ss -tlnp | grep 8080"

  Cenário: O default pode ser trocado
    Dado o snippet escolhido com o cabeçalho "param: porta = 8080"
    E o corpo "ss -tlnp | grep {{porta}}"
    Quando o dev troca "porta" por "5432"
    Então o texto final é "ss -tlnp | grep 5432"

  Cenário: Sem default, o vazio é pedido de novo
    Dado o snippet escolhido com o cabeçalho "param: host"
    E o corpo "ping {{host}}"
    Quando o dev aperta Enter com "host" vazio
    Então o gosnip diz que "host" precisa de um valor e pergunta de novo

  Cenário: Um default vazio aceita o vazio
    Dado o snippet escolhido com o cabeçalho "param: sufixo ="
    E o corpo "make build{{sufixo}}"
    Quando o dev confirma "sufixo" sem mudar nada
    Então o texto final é "make build"

  Cenário: O mesmo parâmetro é trocado em todo lugar do corpo
    Dado o snippet escolhido com o cabeçalho "param: nome"
    E o corpo "git checkout -b {{nome}} && git push -u origin {{nome}}"
    Quando o dev preenche "nome" com "fix-login"
    Então o texto final é "git checkout -b fix-login && git push -u origin fix-login"

  Cenário: O que não foi declarado fica intacto
    Dado o snippet escolhido com o cabeçalho "param: nome"
    E o corpo "helm install {{nome}} --set image={{ .Values.image }}"
    Quando o dev preenche "nome" com "api"
    Então o texto final é "helm install api --set image={{ .Values.image }}"

  Cenário: Um valor com chaves não é trocado de novo
    Dado o snippet escolhido com o cabeçalho "param: a" e "param: b"
    E o corpo "{{a}} {{b}}"
    Quando o dev preenche "a" com "{{b}}" e "b" com "x"
    Então o texto final é "{{b}} x"

  Cenário: Um segredo não aparece na tela enquanto é digitado
    Dado o snippet escolhido com o cabeçalho "secret: senha"
    E o corpo "mysql -p{{senha}}"
    Quando o dev digita "hunter2" em "senha"
    Então a tela não mostra "hunter2"
    E o texto final é "mysql -phunter2"

  Cenário: Snippet sem parâmetros não pergunta nada
    Dado o snippet escolhido sem parâmetros e com o corpo "ls -la"
    Quando o gosnip pede os parâmetros
    Então ele não pergunta nada e o texto final é "ls -la"

  Cenário: Esc nos parâmetros desiste de tudo
    Dado o snippet escolhido com o cabeçalho "param: host"
    E o corpo "ping {{host}}"
    Quando o dev aperta Esc na pergunta de "host"
    Então nenhum texto final é produzido
