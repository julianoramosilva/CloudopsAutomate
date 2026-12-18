#!/bin/bash
echo "Parando a aplicação antiga (se houver)..."
# Procura o processo Java rodando o app e finaliza ele
PID=$(pgrep -f sua-aplicacao-games.jar)
if [ -n "$PID" ]; then
  echo "Finalizando processo PID: $PID"
  kill -15 $PID
  sleep 5
else
  echo "Nenhuma aplicação em execução."
fi