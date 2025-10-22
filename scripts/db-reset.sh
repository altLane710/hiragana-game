#!/bin/bash

# Скрипт сброса базы данных для Hiragana Game

set -e

echo "🔄 Resetting Hiragana Game database..."

# Проверка наличия Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Остановка и удаление контейнера
echo "🛑 Stopping PostgreSQL container..."
cd docker/postgres
docker-compose down

# Удаление volumes (данных базы)
echo "🗑️ Removing database data..."
docker volume prune -f

# Удаление контейнера
docker container prune -f

echo "✅ Database reset completed!"

echo ""
echo "💡 Next steps:"
echo "  - Run 'npm run db:setup' to set up the database again"
echo "  - Run 'npm run dev:setup' for full setup (database + migrations)"
