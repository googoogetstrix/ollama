FROM debian:bullseye

# Install required tools
RUN apt-get update && apt-get install -y \
    curl \
    gnupg \
    ca-certificates \
    zstd \
    && rm -rf /var/lib/apt/lists/*

# Add Ollama GPG key and repo
RUN curl -fsSL https://ollama.ai/install.sh | sh

# Expose Ollama API port
EXPOSE 11434

# Run Ollama service
# CMD ["OLLAMA_HOST=0.0.0.0", "ollama", "serve"]
# ollama serve

ENV OLLAMA_HOST=0.0.0.0
CMD ["ollama", "serve"]

