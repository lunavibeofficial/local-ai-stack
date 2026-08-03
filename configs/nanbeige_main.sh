#!/bin/bash
# Nanbeige4.2-3B main server – GPU + 256K context (M4 16GB)
# Klucz: --no-kv-offload trzyma KV cache na CPU, model na GPU
# Działa na pełne 262144 tokenów bez Metal OOM
# Usage: ./configs/nanbeige_main.sh [port]

PORT="${1:-8080}"
MODEL="./models/Nanbeige_Nanbeige4.2-3B-Q4_K_M.gguf"

./bin/llama-b10236/llama-server \
  -m "$MODEL" \
  --host 0.0.0.0 --port "$PORT" \
  --ctx-size 262144 \
  --cache-type-k q4_0 --cache-type-v q4_0 \
  --no-kv-offload \
  --reasoning off \
  --temp 0.6
