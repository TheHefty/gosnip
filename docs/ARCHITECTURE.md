# Arquitetura: gosnip

O que o gosnip é agora. Ainda não há código, então quase todas as seções estão vazias, e isso está
certo: uma seção vazia diz que a coisa ainda não existe. O que o projeto deve fazer está na
[SRS](SRS.md), e por que ele existe está no [termo de abertura](CHARTER.md). Uma task que muda a
forma do sistema atualiza este arquivo no mesmo pull request.

## Contexto e fronteiras

Um binário Go de uso pessoal, no desktop Linux (KDE Plasma no Wayland). Nas bordas, ele fala com:

- o **sistema de arquivos**, na pasta dos snippets (SRS, RF-02);
- o **bash**, por uma integração no `.bashrc` que abre o gosnip e recebe o comando no prompt
  (RF-11 a RF-14);
- o **`wl-copy`**, para a área de transferência do Wayland (RF-15);
- o **atalho personalizado do KDE Plasma**, que abre um terminal com o gosnip (RF-16).

Não fala com rede nenhuma nesta fatia. A sincronização e a importação dos gists estão fora do escopo
(termo de abertura).

## Componentes

Nenhum ainda.

## Dados

O mapa de dados é o da [SRS](SRS.md#dados-e-aspectos-legais). Ele não é repetido aqui.

## Execução e implantação

Nenhuma ainda.

## Modos de falha e observabilidade

Nenhum ainda.

## Costuras

Previstas pela SRS, ainda não existem no código: o catálogo de mensagens (RNF-03).

## Bordas abertas

- O texto copiado sobrevive ao fechamento da janela no Plasma com Wayland? É o spike da estória 5,
  ainda não feito.
