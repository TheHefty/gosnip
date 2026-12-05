# language: pt
Funcionalidade: Pôr o comando no prompt do bash
  Para conferir um comando antes de rodar e tê-lo no histórico como se eu o tivesse digitado
  Como dev no bash, com a integração do gosnip no .bashrc
  Quero que o snippet escolhido caia no prompt, sem executar

  Contexto:
    Dado que o .bashrc carrega a integração com eval "$(gosnip init bash)"

  Cenário: O gosnip mostra a integração, e não edita o .bashrc
    Quando o dev roda "gosnip init bash"
    Então o gosnip imprime o trecho da integração para o bash
    E o .bashrc não foi alterado

  Cenário: Ctrl+G põe o comando no prompt, sem executar
    Dado a linha do prompt vazia
    Quando o dev aperta Ctrl+G e escolhe o snippet "ls -la"
    Então a linha do prompt é "ls -la"
    E o cursor está no fim do comando
    E nada foi executado

  Cenário: O comando entra onde está o cursor
    Dado a linha do prompt "sudo " com o cursor no fim
    Quando o dev aperta Ctrl+G e escolhe o snippet "ss -tlnp"
    Então a linha do prompt é "sudo ss -tlnp"

  Cenário: Esc deixa a linha como estava
    Dado a linha do prompt "sudo " com o cursor no fim
    Quando o dev aperta Ctrl+G e desiste com Esc
    Então a linha do prompt continua "sudo "

  Cenário: A tecla pode ser trocada
    Dado que a variável GOSNIP_BASH_KEY vale "\es" antes do eval
    Quando o dev aperta Alt+S
    Então o gosnip abre

  Cenário: Um snippet com segredo cai no prompt com um espaço na frente
    Dado que o HISTCONTROL do shell é "ignoreboth"
    E a linha do prompt vazia
    Quando o dev aperta Ctrl+G e escolhe um snippet com parâmetro secreto
    Então a linha do prompt começa com um espaço
    E o gosnip não avisa nada sobre o histórico

  Cenário: Segredo com HISTCONTROL que não protege recebe um aviso
    Dado que o HISTCONTROL do shell não tem "ignorespace" nem "ignoreboth"
    Quando o dev aperta Ctrl+G e escolhe um snippet com parâmetro secreto
    Então o gosnip avisa que o comando vai para o histórico do bash
    E o aviso diz para pôr "ignorespace" no HISTCONTROL
    E a linha do prompt começa com um espaço

  Cenário: Um snippet sem segredo não ganha espaço na frente
    Dado a linha do prompt vazia
    Quando o dev aperta Ctrl+G e escolhe o snippet "ls -la"
    Então a linha do prompt não começa com um espaço
