FROM ollama/ollama:latest

EXPOSE 11434

ENV OLLAMA_HOST=0.0.0.0:11434
ENV OLLAMA_ORIGINS="*"

COPY ./Modelfile .
COPY ./entrypoint dot sh to slash entrypoint dot sh
RUN chmod plus x slash entrypoint dot sh
ENTRYPOINT ["/entrypoint dot sh"]
