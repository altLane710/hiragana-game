# Hiragana Game - Изучение хираганы и катаканы

Веб-приложение для изучения японских слоговых азбук хираганы и катаканы с отслеживанием прогресса.

## 🏗️ Архитектура

Проект использует монорепозиторий с следующей структурой:

- **Frontend**: React + TypeScript + Vite + Material-UI
- **Архитектура**: Feature-Sliced Design (FSD)
- **База данных**: Supabase (облачная PostgreSQL)
- **Монорепозиторий**: npm workspaces
- **Деплой**: GitHub Pages

## 🚀 Быстрый старт

### Требования

- Node.js 18+
- npm или yarn
- Git
- Supabase аккаунт (бесплатный)

### Установка и запуск

1. **Клонируйте репозиторий:**
   ```bash
   git clone <repository-url>
   cd hiragana-game
   ```

2. **Установите зависимости:**
   ```bash
   npm install
   ```

3. **Настройте Supabase:**
   - Создайте проект на [supabase.com](https://supabase.com)
   - Скопируйте URL и анонимный ключ из настроек проекта
   - Создайте таблицы по миграциям из `supabase/migrations/`

4. **Настройте переменные окружения:**
   ```bash
   cp apps/web/.env.example apps/web/.env
   # Впишите ваши Supabase ключи в .env файл
   ```

5. **Запустите приложение:**
   ```bash
   npm run dev
   ```

6. Откройте браузер и перейдите по адресу http://localhost:3000

## 📋 Доступные команды

### Разработка

```bash
# Запуск приложения в режиме разработки
npm run dev

# Сборка приложения
npm run build

# Предварительный просмотр сборки
npm run preview

# Линтинг кода
npm run lint

# Очистка сборки
npm run clean
```

## 🏛️ Структура проекта

```
hiragana-game/
├── apps/web/                 # React приложение
│   ├── src/
│   │   ├── app/             # Инициализация приложения
│   │   ├── pages/           # Страницы (роутинг)
│   │   ├── features/        # Бизнес-фичи (FSD)
│   │   ├── entities/        # Бизнес-сущности (FSD)
│   │   ├── widgets/         # Составные компоненты (FSD)
│   │   └── shared/          # Переиспользуемый код (FSD)
├── packages/
│   ├── shared/              # Общие типы и константы
│   ├── data/                # Данные символов
│   └── database/            # Supabase абстракции
└── supabase/               # Конфигурация Supabase
    ├── migrations/         # Миграции базы данных
    └── config.toml         # Конфигурация проекта
```

## 🔧 Конфигурация

### Supabase настройка

1. **Создайте проект** на [supabase.com](https://supabase.com)
2. **Выполните миграции:**
   ```bash
   supabase db push
   ```
3. **Настройте аутентификацию** (опционально для будущих фич)
4. **Включите Row Level Security** для продакшена

### Переменные окружения

Создайте файл `apps/web/.env`:

```env
# Supabase Configuration
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key

# Application Configuration
VITE_APP_NAME="Hiragana Game"
VITE_APP_VERSION="0.1.0"
```

### Продакшен

- **Фронтенд**: GitHub Pages (статические файлы)
- **База данных**: Supabase (бесплатный tier)
- **CI/CD**: GitHub Actions

## 🎯 Планируемые возможности

- ✅ Базовая структура приложения
- ✅ Система отслеживания прогресса
- ✅ Локальная база данных PostgreSQL
- ✅ Готовность к деплою на Supabase
- 🔄 Карточки для изучения символов
- 🔄 Тесты на знание символов
- 🔄 Практика написания символов
- 🔄 Геймификация (достижения, уровни)
- 🔄 Звуковое произношение
- 🔄 Темная тема

## 🤝 Разработка

### Добавление новых символов

1. Добавьте данные в `packages/data/src/`
2. Обновите экспорты в `packages/data/src/index.ts`
3. Создайте миграцию для новых данных

### Создание новой фичи

1. Создайте папку в `apps/web/src/features/`
2. Реализуйте структуру FSD:
   - `ui/` - компоненты
   - `model/` - бизнес-логика
   - `lib/` - утилиты
   - `index.ts` - публичный API

### Работа с базой данных

Проект использует абстракцию для переключения между локальной PostgreSQL и Supabase:

```typescript
// Автоматическое переключение в зависимости от окружения
const dbService = new DatabaseService()

// В development: PostgreSQL
// В production: Supabase
await dbService.saveProgress(userProgress)
```

## 📝 Лицензия

MIT License - см. файл [LICENSE](LICENSE)

## 🆘 Поддержка

При возникновении проблем:

1. Проверьте логи базы данных: `npm run db:logs`
2. Сбросьте базу данных: `npm run db:reset`
3. Переустановите зависимости: `npm install`

## 🎉 Удачи в изучении японского языка!
