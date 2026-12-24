FROM ollama/ollama:latest

EXPOSE 11434

ENV OLLAMA_HOST=0.0.0.0:11434
ENV OLLAMA_ORIGINS="*"

COPY ./Modelfile .
RUN nohup ollama serve > /dev/null2>&1 & sleep 5 && ollama create jack -f Modelfile
CMD ["ollama","serve"]
