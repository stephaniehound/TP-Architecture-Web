#!/bin/bash
echo "=== Installation des dépendances Node.js ==="
cd microservices/auth-service && npm install && cd ../file-service && npm install && cd ../api-gateway && npm install
echo "=== Construction Docker ==="
cd .. && docker compose build
echo "=== Installation du front client-serveur ==="
cd ../client-server/app && echo "Front prêt. Ouvrez index.html dans votre navigateur."
echo ""
echo "=== Étapes suivantes ==="
echo "1️⃣ Lancer les microservices : cd microservices && docker compose up"
echo "2️⃣ Ouvrir le front : client-server/app/index.html"
echo "3️⃣ DApp : ouvrir dapp/app/index.html dans le navigateur puis utiliser Remix pour le contrat."
