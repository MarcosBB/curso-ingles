#!/usr/bin/env bash
# Gera os áudios do curso com o edge-tts a partir de audios/roteiro.tsv.
# Uso: scripts/gerar-audios.sh [--force]   (--force regera os que já existem)
set -euo pipefail
cd "$(dirname "$0")/.."

force="${1:-}"
slow_rate="-35%"

voice_of() {
  case "$1" in
    ava) echo "en-US-AvaNeural" ;;
    andrew) echo "en-US-AndrewNeural" ;;
    *) echo "$1" ;;
  esac
}

render() {
  local out="$1" voice="$2" rate="$3" text="$4"
  if [[ -f "$out" && "$force" != "--force" ]]; then return; fi
  mkdir -p "$(dirname "$out")"
  edge-tts --voice "$voice" --rate="$rate" --text "$text" --write-media "$out" </dev/null 2>/dev/null
  echo "gerado: $out"
}

while IFS=$'\t' read -r file voice slow text; do
  [[ -z "$file" || "$file" == \#* ]] && continue
  v="$(voice_of "$voice")"
  render "audios/$file.mp3" "$v" "+0%" "$text"
  if [[ "$slow" == "s" ]]; then
    render "audios/$file-lento.mp3" "$v" "$slow_rate" "$text"
  fi
done < audios/roteiro.tsv
