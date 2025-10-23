import { DatabaseEnvironment } from "@hiragana-game/shared";
import { DatabaseConfig, IDatabaseFactory } from "./types";
import { SupabaseAdapter } from "./adapters/supabase";

export class DatabaseClient implements IDatabaseFactory {
  private config: DatabaseConfig;
  private supabaseAdapter?: SupabaseAdapter;

  constructor() {
    this.config = {
      environment:
        (process.env.NODE_ENV as DatabaseEnvironment) ||
        DatabaseEnvironment.DEVELOPMENT,
      connectionString: process.env.DATABASE_URL,
      supabaseUrl: process.env.VITE_SUPABASE_URL,
      supabaseAnonKey: process.env.VITE_SUPABASE_ANON_KEY,
    };
  }

  // Фабричные методы для создания репозиториев
  createCharacterRepository() {
    return this.getSupabaseAdapter();
  }

  createUserProgressRepository() {
    return this.getSupabaseAdapter();
  }

  createStudySessionRepository() {
    return this.getSupabaseAdapter();
  }

  // Получение адаптера базы данных
  private getSupabaseAdapter(): SupabaseAdapter {
    if (!this.supabaseAdapter) {
      this.supabaseAdapter = new SupabaseAdapter(this.config);
    }
    return this.supabaseAdapter;
  }
}

// Экспорт синглтона для удобства использования
export const databaseClient = new DatabaseClient();
