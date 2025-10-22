FROM postgres:15-alpine

LABEL maintainer="Hiragana Game Team"

# Копируем дополнительные конфигурации если нужны
# COPY ./postgresql.conf /etc/postgresql/postgresql.conf

# Устанавливаем здоровье контейнера
HEALTHCHECK --interval=10s --timeout=5s --start-period=30s --retries=3 \
  CMD pg_isready -U hiragana_user -d hiragana_game || exit 1

# Порт PostgreSQL
EXPOSE 5432
