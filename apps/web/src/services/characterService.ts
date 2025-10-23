import {
  Character,
  CharacterType,
  CharacterCategory,
} from "@hiragana-game/shared";
import { databaseClient } from "@hiragana-game/database";

// Сервис для работы с символами через Supabase
export class CharacterService {
  private characterRepo = databaseClient.createCharacterRepository();

  // Получение всех символов
  async getAllCharacters(): Promise<Character[]> {
    try {
      return await this.characterRepo.getAllCharacters();
    } catch (error) {
      console.error("Error fetching characters:", error);
      // Временно возвращаем пустой массив если БД недоступна
      return [];
    }
  }

  // Получение символов по типу (hiragana/katakana)
  async getCharactersByType(type: CharacterType): Promise<Character[]> {
    try {
      return await this.characterRepo.getCharactersByType(type);
    } catch (error) {
      console.error(`Error fetching ${type} characters:`, error);
      return [];
    }
  }

  // Получение символов по категории
  async getCharactersByCategory(
    category: CharacterCategory
  ): Promise<Character[]> {
    try {
      return await this.characterRepo.getCharactersByCategory(category);
    } catch (error) {
      console.error(`Error fetching ${category} characters:`, error);
      return [];
    }
  }

  // Получение символа по ID
  async getCharacterById(id: string): Promise<Character | null> {
    try {
      return await this.characterRepo.getCharacterById(id);
    } catch (error) {
      console.error(`Error fetching character ${id}:`, error);
      return null;
    }
  }

  // Группировка символов по категориям
  groupCharactersByCategory(
    characters: Character[]
  ): Record<CharacterCategory, Character[]> {
    return characters.reduce((groups, character) => {
      const category = character.category;
      if (!groups[category]) {
        groups[category] = [];
      }
      groups[category].push(character);
      return groups;
    }, {} as Record<CharacterCategory, Character[]>);
  }

  // Получение статистики по символам
  getCharacterStats(characters: Character[]) {
    const total = characters.length;
    const byType = characters.reduce((stats, char) => {
      stats[char.type] = (stats[char.type] || 0) + 1;
      return stats;
    }, {} as Record<CharacterType, number>);

    const byCategory = characters.reduce((stats, char) => {
      stats[char.category] = (stats[char.category] || 0) + 1;
      return stats;
    }, {} as Record<CharacterCategory, number>);

    const byDifficulty = characters.reduce((stats, char) => {
      const level =
        char.difficulty === 1
          ? "easy"
          : char.difficulty === 2
          ? "medium"
          : "hard";
      stats[level] = (stats[level] || 0) + 1;
      return stats;
    }, {} as Record<string, number>);

    return {
      total,
      byType,
      byCategory,
      byDifficulty,
    };
  }
}

// Экспорт синглтона
export const characterService = new CharacterService();
