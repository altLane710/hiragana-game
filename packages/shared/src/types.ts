// Общие типы приложения

export interface Character {
  id: string;
  character: string;
  romaji: string;
  category: CharacterCategory;
  difficulty: DifficultyLevel;
  type: CharacterType;
}

export interface UserProgress {
  id?: string;
  userId: string;
  characterId: string;
  correctAnswers: number;
  wrongAnswers: number;
  lastPracticed: Date;
  masteryLevel: MasteryLevel;
}

export interface StudySession {
  id?: string;
  userId: string;
  startedAt: Date;
  endedAt?: Date;
  totalQuestions: number;
  correctAnswers: number;
  sessionType: StudyMode;
  charactersStudied: string[];
}

export interface StudyStats {
  totalCharacters: number;
  masteredCharacters: number;
  averageAccuracy: number;
  totalStudyTime: number;
  streakDays: number;
}

// Перечисления
export enum CharacterType {
  HIRAGANA = "hiragana",
  KATAKANA = "katakana",
}

export enum CharacterCategory {
  BASIC = "basic",
  DAKUON = "dakuon",
  HANDAKUON = "handakuon",
  YOON = "yoon",
}

export enum DifficultyLevel {
  EASY = 1,
  MEDIUM = 2,
  HARD = 3,
}

export enum MasteryLevel {
  UNKNOWN = 0,
  LEARNING = 1,
  FAMILIAR = 2,
  MASTERED = 3,
}

export enum StudyMode {
  CARDS = "cards",
  QUIZ = "quiz",
  PRACTICE = "practice",
  REVIEW = "review",
}

export enum DatabaseEnvironment {
  DEVELOPMENT = "development",
  PRODUCTION = "production",
}
