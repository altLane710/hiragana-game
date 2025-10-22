#!/bin/bash
set -e

echo "Initializing Hiragana Game database..."

# Создание пользователя для приложения
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
  -- Создание пользователя приложения
  CREATE USER hiragana_app WITH PASSWORD 'app_password';

  -- Предоставление прав
  GRANT ALL PRIVILEGES ON DATABASE hiragana_game TO hiragana_app;

  -- Создание дополнительных прав для разработки
  ALTER USER hiragana_app CREATEDB;
  ALTER USER hiragana_app CREATEROLE;

  -- Создание схемы для приложения
  CREATE SCHEMA IF NOT EXISTS hiragana_app AUTHORIZATION hiragana_app;

  -- Установка схемы по умолчанию для пользователя
  ALTER USER hiragana_app SET search_path = hiragana_app, public;

  -- Включение расширения для генерации UUID
  CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
EOSQL

echo "Database initialized successfully!"

# Вывод информации о подключении
echo ""
echo "=== Database Connection Info ==="
echo "Host: localhost"
echo "Port: 5432"
echo "Database: hiragana_game"
echo "User: hiragana_app"
echo "Password: app_password"
echo "================================"
