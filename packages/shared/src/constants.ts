import { CharacterCategory, CharacterType, DifficultyLevel } from "./types";

// Константы приложения
export const APP_CONFIG = {
  NAME: "Изучение хираганы и катаканы",
  VERSION: "0.1.0",
  DESCRIPTION: "Веб-приложение для изучения японских слоговых азбук",
} as const;

// Категории символов хираганы
export const HIRAGANA_CATEGORIES = {
  [CharacterCategory.BASIC]: {
    name: "Базовые символы",
    description: "Основные символы хираганы (а-н, ма-о)",
    count: 46,
  },
  [CharacterCategory.DAKUON]: {
    name: "Дакуон",
    description: "Звонкие согласные (га-до, ба-по)",
    count: 20,
  },
  [CharacterCategory.HANDAKUON]: {
    name: "Хандакуон",
    description: "Полузвонкие согласные (па-по)",
    count: 5,
  },
  [CharacterCategory.YOON]: {
    name: "Ёон",
    description: "Сочетания с йотированными звуками",
    count: 36,
  },
} as const;

// Категории символов катаканы
export const KATAKANA_CATEGORIES = {
  [CharacterCategory.BASIC]: {
    name: "Базовые символы",
    description: "Основные символы катаканы (а-н, ма-о)",
    count: 46,
  },
  [CharacterCategory.DAKUON]: {
    name: "Дакуон",
    description: "Звонкие согласные (га-до, ба-по)",
    count: 20,
  },
  [CharacterCategory.HANDAKUON]: {
    name: "Хандакуон",
    description: "Полузвонкие согласные (па-по)",
    count: 5,
  },
  [CharacterCategory.YOON]: {
    name: "Ёон",
    description: "Сочетания с йотированными звуками",
    count: 36,
  },
} as const;

// Уровни сложности
export const DIFFICULTY_LEVELS = {
  [DifficultyLevel.EASY]: {
    name: "Легкий",
    color: "#4caf50",
    minAccuracy: 0.8,
  },
  [DifficultyLevel.MEDIUM]: {
    name: "Средний",
    color: "#ff9800",
    minAccuracy: 0.6,
  },
  [DifficultyLevel.HARD]: {
    name: "Сложный",
    color: "#f44336",
    minAccuracy: 0.4,
  },
} as const;

// Пороги для определения уровня мастерства
export const MASTERY_THRESHOLDS = {
  LEARNING: { minCorrect: 1, minAccuracy: 0.3 },
  FAMILIAR: { minCorrect: 5, minAccuracy: 0.7 },
  MASTERED: { minCorrect: 10, minAccuracy: 0.9 },
} as const;

// Настройки обучения
export const STUDY_SETTINGS = {
  DEFAULT_QUESTIONS_PER_SESSION: 20,
  MIN_QUESTIONS_PER_SESSION: 5,
  MAX_QUESTIONS_PER_SESSION: 50,
  DEFAULT_TIME_LIMIT: 30, // секунды на вопрос
  STREAK_DAYS_THRESHOLD: 7,
} as const;

// Локальное хранилище ключи
export const STORAGE_KEYS = {
  USER_ID: "hiragana_user_id",
  SETTINGS: "hiragana_settings",
  PROGRESS: "hiragana_progress",
  STUDY_SESSIONS: "hiragana_sessions",
} as const;
