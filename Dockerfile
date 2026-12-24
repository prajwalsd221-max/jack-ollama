FROM ollama/ollama:latest

EXPOSE 11434

ENV OLLAMA_HOST=0.0.0.0:11434
ENV OLLAMA_ORIGINS="*"

COPY ./Modelfile .
RUN ollama serve & \
    sleep —5 ollama create jack from modelfile
