# Curso de inglês por tópicos

Curso de inglês para brasileiros, dividido em módulos por tópico, com **áudios em inglês** em cada frase para treinar **listening** e **fala** (*shadowing*: ouvir, pausar e repetir).

Feito para ser lido no **GitCourse**: abra a pasta [`modulos/`](modulos/) no leitor e cada pasta vira um módulo na barra lateral.

## Módulos

| Módulo | Lição | Exercícios |
|---|---|---|
| 01 · Preposições | [In, On, At](modulos/01-preposicoes/01-in-on-at.mdx) | [Exercícios](modulos/01-preposicoes/02-exercicios.mdx) |
| 02 · Passado | [Frases no passado (Simple Past)](modulos/02-passado/01-frases-no-passado.mdx) | [Exercícios](modulos/02-passado/02-exercicios.mdx) |

> 🧪 Versão experimental: só duas lições por enquanto.

## Estrutura

```
modulos/<NN-topico>/01-<licao>.mdx  lição (teoria, exemplos, listening, speaking)
modulos/<NN-topico>/02-exercicios.mdx  exercícios da lição (ordem pelo número)
audios/<NN-topico>/*.mp3            áudios de cada lição (normal e "-lento")
audios/roteiro.tsv                  texto, voz e velocidade de cada áudio
scripts/gerar-audios.sh             gera os mp3 a partir do roteiro
```

## Áudios

Gerados com o [edge-tts](https://github.com/rany2/edge-tts) (vozes `en-US-AvaNeural` e `en-US-AndrewNeural`). Cada linha do `audios/roteiro.tsv` vira `audios/<arquivo>.mp3`; com `s` na coluna "lento", também sai uma versão 35% mais lenta (`<arquivo>-lento.mp3`).

```bash
pip install edge-tts
scripts/gerar-audios.sh          # gera só os que faltam
scripts/gerar-audios.sh --force  # regera tudo
```

## Componentes das lições

Lições e exercícios são `.mdx` e definem os componentes no próprio topo (a lição só precisa do `Ouvir`; os exercícios têm todos) — só `export`, sem `import`, para funcionar em qualquer leitor MDX. Nenhum tem estilo próprio.

| Componente | Uso |
|---|---|
| `<Ouvir src="02-passado/reg-1" />` | botão que toca o áudio na página (`lento` para a versão devagar; clicar de novo para) |
| `<Escolha pergunta="..." opcoes={[...]} certa="...">explicação</Escolha>` | múltipla escolha com correção na hora; `certa` aceita lista quando há mais de uma resposta |
| `<Digitar pergunta="..." audio="..." resposta="..." aceitar={[...]}>explicação</Digitar>` | resposta digitada (ditado e verbos); ignora maiúsculas e pontuação e marca as palavras erradas |

Nos dois exercícios a explicação fica em **Mostrar resposta**, que abre sozinho quando o aluno acerta.

Os áudios vêm do jsDelivr (`cdn.jsdelivr.net/gh/MarcosBB/curso-ingles@main/...`), que serve os mp3 do repositório com o tipo certo para o navegador tocar direto. Áudio novo só toca depois do push.

