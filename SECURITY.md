# Política de segurança

O gosnip é um projeto pessoal, mantido por uma pessoa, para uso próprio e para estudar Go. Esta
política diz como avisar de uma vulnerabilidade e o que esperar do aviso.

## Versões com suporte

Ainda não há release publicada. Só o código mais recente do branch `master` recebe correções.

| Versão | Suporte |
|---|---|
| `master` | sim |

## Como avisar

**Não abra uma issue pública** para uma vulnerabilidade: ela fica visível para todo mundo antes de
haver correção.

Use o aviso privado do GitHub: na aba **Security** do repositório, **Report a vulnerability**. O
aviso fica visível só para o mantenedor até ser publicado.

Ajuda muito se o aviso disser:

- o que acontece, e o que deveria acontecer;
- os passos para reproduzir, com um arquivo de snippet de exemplo quando for o caso;
- a versão ou o commit, e o sistema (o gosnip roda no Linux com KDE Plasma no Wayland e no bash);
- o impacto que você enxerga: o que um atacante consegue ler, mudar ou executar.

## O que esperar

O projeto é mantido no tempo livre de uma pessoa, então não há prazo garantido. A intenção é
responder ao aviso em até 14 dias, dizer se ele foi confirmado, e publicar a correção e um aviso de
segurança quando ela existir, com crédito a quem avisou, se a pessoa quiser.

## O que está no escopo

O código deste repositório. O que o projeto protege, de quem e o que foi aceito como risco está na
seção Segurança da [SRS](docs/SRS.md#segurança). Interessam em especial:

- um segredo preenchido num parâmetro marcado `secret` que chega ao histórico do bash, à área de
  transferência, ao disco ou a uma mensagem na tela;
- um arquivo de snippet que faz o gosnip executar algo, em vez de só pôr o texto no prompt;
- uma dependência com vulnerabilidade conhecida que alcança o código do gosnip.

Ficam fora do escopo os riscos que a SRS aceita de propósito, por exemplo um segredo escrito
direto no corpo de um snippet, sem ser parâmetro.
