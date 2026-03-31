# 1. In das neue Projektverzeichnis wechseln
cd /volume1/bodybalance-norderstedt

# 2. Bestehende Git-Reste in Unterordnern entfernen (wichtig!)
sudo rm -rf strapi/.git
sudo rm -rf frontend/.git
sudo rm -rf nginx/.git

# 3. Das Monorepo initialisieren
git init
