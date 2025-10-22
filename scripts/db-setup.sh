#!/bin/bash

# Скрипт настройки базы данных для Hiragana Game

set -e

echo "🚀 Setting up Hiragana Game database..."

# Проверка наличия Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Проверка наличия docker-compose
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "📦 Starting PostgreSQL container..."

# Запуск PostgreSQL контейнера
cd docker/postgres
docker-compose up -d

# Ожидание готовности базы данных
echo "⏳ Waiting for database to be ready..."
sleep 10

# Проверка подключения к базе данных
echo "🔍 Checking database connection..."

# Пробуем подключиться к базе данных несколько раз
max_attempts=30
attempt=1

while [ $attempt -le $max_attempts ]; do
    if docker exec hiragana-postgres pg_isready -U hiragana_user -d hiragana_game &> /dev/null; then
        echo "✅ Database is ready!"
        break
    fi

    echo "Attempt $attempt/$max_attempts: Database not ready yet, waiting..."
    sleep 2
    ((attempt++))
done

if [ $attempt -gt $max_attempts ]; then
    echo "❌ Database failed to start. Check logs:"
    docker-compose logs postgres
    exit 1
fi

echo "🎉 Database setup completed successfully!"
echo ""
echo "📋 Connection details:"
echo "  Host: localhost"
echo "  Port: 5432"
echo "  Database: hiragana_game"
echo "  User: hiragana_app"
echo "  Password: app_password"
echo ""
echo "💡 Next steps:"
echo "  - Run 'npm run db:migrate' to apply database migrations"
echo "  - Run 'npm run dev' to start the development server"
