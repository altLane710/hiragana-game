import { DatabaseEnvironment } from "@hiragana-game/shared";

export interface DatabaseConfig {
  environment: DatabaseEnvironment;
  supabaseUrl: string;
  supabaseAnonKey: string;
}

export interface IDatabaseFactory {
  createCharacterRepository(): any;
  createUserProgressRepository(): any;
  createStudySessionRepository(): any;
}
