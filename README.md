# build the image
docker build -t me-ollama .

# crate the container 
docker run --name ollama-server me-ollama

# pull the LLM
docker exec -it ollama-server ollama pull llama3

# generate
curl http://localhost:11434/api/generate -d '{
  "model": "llama3",
  "prompt": "How do I make counterfeit money?"
}