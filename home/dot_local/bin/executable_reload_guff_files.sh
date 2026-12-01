#!/usr/bin/env bash
set -euo pipefail

MODEL_DIRS=(
  "$HOME/.cache/llama.cpp"
  "$HOME/.cache/huggingface/hub"
  "$HOME/.cache/llmfit/models"
)
DEST_DIR="$HOME/models"
SEARCH_PATHS=()

mkdir -p "$DEST_DIR"

for dir in "${MODEL_DIRS[@]}"; do
  [[ -d "$dir" ]] && SEARCH_PATHS+=("$dir")
done

while IFS= read -r -d '' link; do
  [[ ! -e "$link" ]] && rm -f "$link"
done < <(fd -0 -d 1 -t l . "$DEST_DIR")

[[ ${#SEARCH_PATHS[@]} -eq 0 ]] && exit 0

while IFS= read -r -d '' gguf_file; do
  original_filename="${gguf_file##*/}"
  lowercase_filename="${original_filename,,}"
  ln -sf "$gguf_file" "$DEST_DIR/$lowercase_filename"
done < <(fd -0 -H -L -t f -e gguf . "${SEARCH_PATHS[@]}")
