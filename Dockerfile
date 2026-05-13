FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
        curl zstd ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN python3 -m pip install --no-cache-dir -r requirements.txt

# Install the Ollama CLI into the container so the app can start it locally.
RUN curl -fsSL https://ollama.com/install.sh | sh

COPY . .
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

# Create models directory for persistence
RUN mkdir -p /app/models

EXPOSE 5000 11434

ENV LLM_URL=http://127.0.0.1:11434/api/chat
ENV OLLAMA_MODEL=llama3:8b
ENV OLLAMA_MODELS=/app/models
CMD ["docker-entrypoint.sh"]
