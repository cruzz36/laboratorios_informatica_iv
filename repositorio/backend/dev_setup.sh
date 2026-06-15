#!/bin/bash
echo "--- Configurando Ambiente S.C. Os Beirões ---"

# 1. Gerar venv local (opcional para IDEs)
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# 2. Levantar containers
docker-compose up -d

# 3. Aguardar DB e aplicar migrações
echo "Aguardando base de dados..."
sleep 5
docker-compose exec backend flask db upgrade

echo "Ambiente de desenvolvimento pronto em http://localhost:8080"