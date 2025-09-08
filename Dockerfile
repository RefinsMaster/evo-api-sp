# Versão do Docker Compose
version: '3.8'

# Definição dos serviços (containers) da nossa aplicação
services:
  # 1. Serviço da Evolution API
  evolution-api:
    image: atendeai/evolution-api:v2.3.2 # <-- NOME CORRETO DA IMAGEM
    container_name: evolution-api
    restart: always
    # Mapeamento de portas: A porta 8080 do container será exposta
    # O Coolify irá gerenciar o acesso a esta porta através do seu domínio.
    ports:
      - "8080"
    # Variáveis de Ambiente Essenciais
    # O Coolify irá injetar estas variáveis a partir da UI.
    # Você NÃO precisa preencher os valores aqui, apenas definir os nomes.
    # O Coolify vai sobrescrever os valores.
    environment:
      - DATABASE_URL=postgresql://${DB_USER}:${DB_PASSWORD}@postgres:5432/${DB_DATABASE}
      - REDIS_URL=redis://redis:6379
      - AUTHENTICATION_API_KEY=${AUTHENTICATION_API_KEY}
      - AUTHENTICATION_TYPE=api_key
      - DOTENV_ENABLED=false # Garante que as variáveis do Coolify sejam usadas
      # Adicione outras variáveis que você usa aqui, como as de webhook, etc.
      # Ex: - WEBHOOK_GLOBAL_URL=https://seu-webhook.com
      # Ex: - WEBHOOK_GLOBAL_ENABLED=true
    depends_on:
      - postgres
      - redis

  # 2. Serviço do Banco de Dados PostgreSQL
  postgres:
    image: postgres:15
    container_name: evolution-postgres
    restart: always
    environment:
      - POSTGRES_USER=${DB_USER}
      - POSTGRES_PASSWORD=${DB_PASSWORD}
      - POSTGRES_DB=${DB_DATABASE}
    volumes:
      - evolution-db-data:/var/lib/postgresql/data

  # 3. Serviço do Redis (para cache)
  redis:
    image: redis:7-alpine
    container_name: evolution-redis
    restart: always
    volumes:
      - evolution-redis-data:/data

# Definição dos volumes para persistir os dados
volumes:
  evolution-db-data:
  evolution-redis-data:
