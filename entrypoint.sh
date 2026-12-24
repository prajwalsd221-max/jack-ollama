#!/bin/sh
nohup ollama serve > /dev/null 2>&1
&
sleep 5 && ollama create jack -f Modelfile
wait $!
