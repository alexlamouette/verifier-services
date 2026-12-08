#!/bin/bash

LOG_FILE="/var/log/examen_alertes.log"

for NOM in frontend database; do
	STATUS=$(docker inspect -f '{{.State.Running}}' "$NOM" 2>/dev/null)
	
	if [ "$STATUT" = "true" ]; then
		echo "Ok le conteneur [NOM] fonctionne normalement"
	else
		echo "$(date '+%Y-%m-%d %H:%M:%S') - Alerte, [NOM] est arrete" >> "$LOG_FILE"
	fi

done
