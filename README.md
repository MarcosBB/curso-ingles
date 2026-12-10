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

Lições e exercícios são `.mdx` e usam os componentes prontos do GitCourse (documentação em `/docs/mdx-components` no GitCourse). Nenhum código roda a partir do curso: os arquivos só usam as tags, sem `import` nem `export`.

| Componente | Uso |
|---|---|
| `<Audio src="/audios/02-passado/reg-1.mp3" />` | botão que toca o áudio na página; `slow` mostra a tartaruga para a versão `-lento`; clicar de novo para |
| `<Choice question="..." options={[...]} answer="...">explicação</Choice>` | múltipla escolha com correção na hora; `answer` aceita lista quando há mais de uma resposta; `<Prompt>` dentro para pergunta com áudio |
| `<TextAnswer question="..." audio="..." slowAudio="..." answer="..." accept={[...]}>explicação</TextAnswer>` | resposta digitada (ditado e verbos); ignora maiúsculas e pontuação e marca as palavras erradas |

Nos dois exercícios a explicação fica em **Mostrar resposta**, que abre sozinho quando o aluno acerta.

Os caminhos dos áudios começam em `/`, a raiz do repositório. O GitCourse busca os mp3 no mesmo commit da lição. Áudio novo só toca depois do push.
