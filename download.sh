#!/usr/bin/env bash
# Download + build the godcoder 14B tier from the public Ollama registry.
set -euo pipefail
cd "$(dirname "$0")"
echo "==> Pulling qwen2.5:14b base model from the Ollama registry..."
ollama pull qwen2.5:14b
echo "==> Building godcoder-14b with the godcoder identity..."
ollama create godcoder-14b -f Modelfile
echo ""
echo "Done! Run it standalone:        ollama run godcoder-14b"
echo "Or pull the published model:    ollama run redwingedfalcon05-del/godcoder-14b"
echo "Use it in godcoder Web:         set OLLAMA_MODEL=godcoder-14b in your .env"
