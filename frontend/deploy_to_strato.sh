#!/bin/bash

# Ziel-Konfiguration
USER="root" # oder dein Strato-Benutzername
SERVER="bodybalance-norderstedt.de" # oder direkt die Strato-IP
ZIEL_PFAD="/volume1/frontend/"

echo "🚀 Starte Übertragung des Frontends nach Strato..."

# rsync Befehl
# -a: Archiv-Modus (erhält Rechte und kopiert rekursiv)
# -v: Verbose (zeigt, was kopiert wird)
# -z: Komprimiert die Daten während der Übertragung
rsync -avz \
  --exclude 'node_modules' \
  --exclude '.next' \
  --exclude '.git' \
  --exclude 'deploy_zu_strato.sh' \
  ./ ${USER}@${SERVER}:${ZIEL_PFAD}

echo "✅ Übertragung abgeschlossen!"
