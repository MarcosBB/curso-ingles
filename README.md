# Curso de inglês por tópicos

Curso de inglês para brasileiros, dividido em módulos por tópico, com **áudios em inglês** em cada frase para treinar **listening** e **fala** (*shadowing*: ouvir, pausar e repetir).

Feito para ser lido no **GitCourse**: abra a pasta [`modulos/`](modulos/) no leitor e cada pasta vira um módulo na barra lateral.

## Módulos

| Módulo | Lição |
|---|---|
| 01 · Preposições | [In, On, At](modulos/01-preposicoes/01-in-on-at.mdx) |
| 02 · Passado | [Frases no passado (Simple Past)](modulos/02-passado/01-frases-no-passado.mdx) |

> 🧪 Versão experimental: só duas lições por enquanto.

## Estrutura

```
modulos/<NN-topico>/<NN-licao>.mdx  lições (ordem pelo número)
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

Nas lições (`.mdx`), cada áudio é um botão `<Ouvir src="<NN-topico>/<arquivo>" />` (com `lento` para a versão devagar) que toca o mp3 na própria página. O componente fica no topo de cada lição e busca o arquivo no jsDelivr (`cdn.jsdelivr.net/gh/MarcosBB/curso-ingles@main/...`), que serve os mp3 do repositório com o tipo certo para o navegador tocar direto.
