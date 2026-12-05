# Regras deste projeto

As regras herdadas (segurança, testes, observabilidade, convenções de desenvolvimento, documentação)
estão em `~/.claude/rules`, carregadas sem import. Este arquivo guarda só as regras próprias do
gosnip, e nada herdado.

## Uso pessoal

- **O gosnip é de uso pessoal, fora da LGPD**, porque é usado por João Lima, nos próprios dados e sem
  fim econômico. A condição e o mapa de dados estão na [SRS](SRS.md).
- **Esta condição acaba** se outras pessoas passarem a usar dados delas num serviço operado por João,
  se ele cobrar pelo gosnip ou se o gosnip passar a guardar dados de terceiros. Uma mudança que leve
  a qualquer um desses casos reabre o termo de abertura e a seção de dados da SRS antes do código. É a transição que ninguém percebe acontecer, e é por isso que ela está escrita aqui.

## Segredos nos snippets

- **Um parâmetro que recebe segredo é marcado `secret: true`.** É essa marca que tira o comando do
  histórico do bash e impede a cópia pelo atalho (SRS, Segurança). Um segredo sem a marca não é
  protegido, e isso é um risco aceito, não um esquecimento.
- **Segredo não vai em `default`, nem no corpo do snippet.** O código recusa `default` em parâmetro
  `secret`. O corpo não é verificado, então a regra é do dev.
- **O repositório de sincronização, quando existir, é privado.** Os arquivos de snippet vão para ele
  inteiros.

## Dependências

- **Uma dependência nova só entra justificada numa task**, com o motivo e a licença dela. Cada autor a
  mais é alguém em quem se confia para não ler os segredos (SRS, controle 1b). As de hoje são Bubble
  Tea, `bubbles`, `lipgloss` e godog, todas MIT.
