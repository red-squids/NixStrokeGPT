#!/bin/sh
set -e

cleanup() {
  if [ -n "${OLLAMA_PID:-}" ]; then
    kill "$OLLAMA_PID" 2>/dev/null || true
  fi
}
trap cleanup EXIT INT TERM

echo '>>> Starting Ollama server on port 11434...'
ollama serve > /tmp/ollama.log 2>&1 &
OLLAMA_PID=$!

echo '>>> Waiting for Ollama API...'
for i in $(seq 1 120); do
  if curl --silent --fail http://127.0.0.1:11434 >/dev/null 2>&1; then
    echo '>>> Ollama server is accepting connections.'
    break
  fi
  if ! kill -0 "$OLLAMA_PID" 2>/dev/null; then
    echo 'ERROR: Ollama process exited early. Log output:' >&2
    cat /tmp/ollama.log >&2
    exit 1
  fi
  sleep 1
done

if ! curl --silent --fail http://127.0.0.1:11434 >/dev/null 2>&1; then
  echo 'ERROR: Ollama server did not start in time.' >&2
  echo '=== Ollama log ===' >&2
  cat /tmp/ollama.log >&2
  exit 1
fi

if [ -n "$OLLAMA_MODEL" ]; then
  echo ">>> Pre-pulling Ollama model: $OLLAMA_MODEL"
  ollama pull "$OLLAMA_MODEL"
fi

echo '>>> Ollama server is up. Starting StrokeGPT.'
exec python3 app.py
