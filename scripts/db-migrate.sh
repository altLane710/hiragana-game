#!/bin/bash

# Скрипт миграций базы данных для Hiragana Game

set -e

echo "🔄 Running database migrations..."

# Проверка наличия Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Проверка запущен ли контейнер PostgreSQL
if ! docker ps | grep -q hiragana-postgres; then
    echo "❌ PostgreSQL container is not running. Please run 'npm run db:setup' first."
    exit 1
fi

echo "📊 Applying database schema..."

# Создание таблиц базы данных
docker exec -i hiragana-postgres psql -U hiragana_app -d hiragana_game <<-EOSQL
-- Таблица пользователей
CREATE TABLE IF NOT EXISTS hiragana_app.users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Таблица символов
CREATE TABLE IF NOT EXISTS hiragana_app.characters (
  id VARCHAR(20) PRIMARY KEY,
  character VARCHAR(5) NOT NULL,
  romaji VARCHAR(20) NOT NULL,
  category VARCHAR(20) NOT NULL,
  difficulty INTEGER DEFAULT 1,
  type VARCHAR(10) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Таблица прогресса пользователей
CREATE TABLE IF NOT EXISTS hiragana_app.progress (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES hiragana_app.users(id) ON DELETE CASCADE,
  character_id VARCHAR(20) REFERENCES hiragana_app.characters(id) ON DELETE CASCADE,
  correct_answers INTEGER DEFAULT 0,
  wrong_answers INTEGER DEFAULT 0,
  last_practiced TIMESTAMP DEFAULT NOW(),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  UNIQUE(user_id, character_id)
);

-- Таблица сессий обучения
CREATE TABLE IF NOT EXISTS hiragana_app.study_sessions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES hiragana_app.users(id) ON DELETE CASCADE,
  started_at TIMESTAMP DEFAULT NOW(),
  ended_at TIMESTAMP,
  total_questions INTEGER DEFAULT 0,
  correct_answers INTEGER DEFAULT 0,
  session_type VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Индексы для производительности
CREATE INDEX IF NOT EXISTS idx_progress_user_id ON hiragana_app.progress(user_id);
CREATE INDEX IF NOT EXISTS idx_progress_character_id ON hiragana_app.progress(character_id);
CREATE INDEX IF NOT EXISTS idx_progress_last_practiced ON hiragana_app.progress(last_practiced);
CREATE INDEX IF NOT EXISTS idx_study_sessions_user_id ON hiragana_app.study_sessions(user_id);
CREATE INDEX IF NOT EXISTS idx_study_sessions_started_at ON hiragana_app.study_sessions(started_at);
CREATE INDEX IF NOT EXISTS idx_characters_type ON hiragana_app.characters(type);
CREATE INDEX IF NOT EXISTS idx_characters_category ON hiragana_app.characters(category);

-- Триггеры для обновления updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS \$\$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
\$\$ language 'plpgsql';

CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON hiragana_app.users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_progress_updated_at BEFORE UPDATE ON hiragana_app.progress
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
EOSQL

echo "✅ Database migrations completed successfully!"

# Заполнение начальными данными символов хираганы
echo "📝 Seeding initial data..."

# Здесь будет код для заполнения таблицы characters данными хираганы
# Пока что просто создаем таблицу users для примера
docker exec -i hiragana-postgres psql -U hiragana_app -d hiragana_game <<-EOSQL
-- Создание демо пользователя для тестирования
INSERT INTO hiragana_app.users (id, created_at, updated_at)
VALUES (uuid_generate_v4(), NOW(), NOW())
ON CONFLICT DO NOTHING;

-- Вывод информации о созданных таблицах
SELECT
    schemaname,
    tablename,
    tableowner
FROM pg_tables
WHERE schemaname = 'hiragana_app'
ORDER BY tablename;
EOSQL

echo "🎉 Database setup and seeding completed!"
echo ""
echo "📊 Database tables created:"
echo "  - users (пользователи)"
echo "  - characters (символы хираганы/катаканы)"
echo "  - progress (прогресс изучения)"
echo "  - study_sessions (сессии обучения)"
echo ""
echo "💡 Next steps:"
echo "  - Run 'npm run dev' to start the development server"
echo "  - The application is ready for development!"
