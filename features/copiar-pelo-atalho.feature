# language: pt
Funcionalidade: Copiar pelo atalho do Plasma
  Para colar um snippet em qualquer lugar, como o chat de uma IA ou o editor
  Como dev no desktop KDE Plasma com Wayland
  Quero um atalho global que abra o gosnip e mande o resultado para a área de transferência

  Cenário: O snippet escolhido vai para a área de transferência e a janela fecha
    Quando o dev aperta o atalho do Plasma
    E escolhe o snippet "Prompt de revisão" e preenche os parâmetros
    Então a janela do gosnip fecha
    E a área de transferência tem o texto final do snippet

  Cenário: O texto continua colável depois que a janela fecha
    Dado que o gosnip copiou um snippet pelo atalho e a janela fechou
    Quando o dev cola num chat de IA
    Então o texto colado é o texto final do snippet

  Cenário: Esc fecha a janela sem mexer na área de transferência
    Dado que a área de transferência tem "texto anterior"
    Quando o dev aperta o atalho do Plasma e desiste com Esc
    Então a janela do gosnip fecha
    E a área de transferência continua com "texto anterior"

  Cenário: Um snippet com segredo é recusado no atalho
    Quando o dev aperta o atalho do Plasma e escolhe um snippet com parâmetro secreto
    Então o gosnip diz que esse snippet tem um segredo e deve ser usado pelo terminal
    E a área de transferência não foi alterada
    E a janela espera uma tecla antes de fechar

  Cenário: Sem wl-copy, o gosnip diz o que instalar
    Dado que o wl-copy não está instalado
    Quando o dev aperta o atalho do Plasma e escolhe um snippet
    Então o gosnip diz que precisa do wl-copy, do pacote wl-clipboard
    E a janela espera uma tecla antes de fechar

  Cenário: O jeito de criar o atalho está documentado
    Quando o dev lê o README
    Então ele encontra o passo a passo para criar o atalho personalizado no Plasma, com o Konsole rodando "konsole -e gosnip copy"
