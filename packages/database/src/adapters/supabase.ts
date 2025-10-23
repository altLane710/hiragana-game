import { createClient, SupabaseClient } from "@supabase/supabase-js";
import {
  Character,
  UserProgress,
  StudySession,
  CharacterType,
  CharacterCategory,
  DifficultyLevel,
  MasteryLevel,
  StudyMode,
} from "@hiragana-game/shared";
import {
  ICharacterRepository,
  IUserProgressRepository,
  IStudySessionRepository,
  DatabaseConfig,
} from "../types";

export class SupabaseAdapter {
  private supabase: SupabaseClient;

  constructor(config: DatabaseConfig) {
    this.supabase = createClient(
      config.supabaseUrl || "",
      config.supabaseAnonKey || ""
    );
  }

  // Character Repository Implementation
  async getAllCharacters(): Promise<Character[]> {
    const { data, error } = await this.supabase
      .from("characters")
      .select("*")
      .order("type", { ascending: true })
      .order("category", { ascending: true })
      .order("character", { ascending: true });

    if (error) throw error;
    return data.map(this.mapDbRowToCharacter);
  }

  async getCharacterById(id: string): Promise<Character | null> {
    const { data, error } = await this.supabase
      .from("characters")
      .select("*")
      .eq("id", id)
      .single();

    if (error) {
      if (error.code === "PGRST116") return null; // Not found
      throw error;
    }

    return this.mapDbRowToCharacter(data);
  }

  async getCharactersByType(type: string): Promise<Character[]> {
    const { data, error } = await this.supabase
      .from("characters")
      .select("*")
      .eq("type", type)
      .order("category", { ascending: true })
      .order("character", { ascending: true });

    if (error) throw error;
    return data.map(this.mapDbRowToCharacter);
  }

  async getCharactersByCategory(category: string): Promise<Character[]> {
    const { data, error } = await this.supabase
      .from("characters")
      .select("*")
      .eq("category", category)
      .order("character", { ascending: true });

    if (error) throw error;
    return data.map(this.mapDbRowToCharacter);
  }

  async createCharacter(character: Omit<Character, "id">): Promise<Character> {
    const { data, error } = await this.supabase
      .from("characters")
      .insert({
        character: character.character,
        romaji: character.romaji,
        category: character.category,
        difficulty: character.difficulty,
        type: character.type,
      })
      .select()
      .single();

    if (error) throw error;
    return this.mapDbRowToCharacter(data);
  }

  async createCharacters(
    characters: Omit<Character, "id">[]
  ): Promise<Character[]> {
    const { data, error } = await this.supabase
      .from("characters")
      .insert(
        characters.map((char) => ({
          character: char.character,
          romaji: char.romaji,
          category: char.category,
          difficulty: char.difficulty,
          type: char.type,
        }))
      )
      .select();

    if (error) throw error;
    return data.map(this.mapDbRowToCharacter);
  }

  // User Progress Repository Implementation
  async getUserProgress(userId: string): Promise<UserProgress[]> {
    const { data, error } = await this.supabase
      .from("progress")
      .select(
        `
        *,
        characters!inner(*)
      `
      )
      .eq("user_id", userId)
      .order("last_practiced", { ascending: false });

    if (error) throw error;
    return data.map(this.mapDbRowToUserProgress);
  }

  async getUserProgressByCharacter(
    userId: string,
    characterId: string
  ): Promise<UserProgress | null> {
    const { data, error } = await this.supabase
      .from("progress")
      .select(
        `
        *,
        characters!inner(*)
      `
      )
      .eq("user_id", userId)
      .eq("character_id", characterId)
      .single();

    if (error) {
      if (error.code === "PGRST116") return null; // Not found
      throw error;
    }

    return this.mapDbRowToUserProgress(data);
  }

  async createUserProgress(
    progress: Omit<UserProgress, "id">
  ): Promise<UserProgress> {
    const { data, error } = await this.supabase
      .from("progress")
      .insert({
        user_id: progress.userId,
        character_id: progress.characterId,
        correct_answers: progress.correctAnswers,
        wrong_answers: progress.wrongAnswers,
        last_practiced: progress.lastPracticed.toISOString(),
      })
      .select()
      .single();

    if (error) throw error;
    return this.mapDbRowToUserProgress(data);
  }

  async updateUserProgress(progress: UserProgress): Promise<UserProgress> {
    const { data, error } = await this.supabase
      .from("progress")
      .update({
        correct_answers: progress.correctAnswers,
        wrong_answers: progress.wrongAnswers,
        last_practiced: progress.lastPracticed.toISOString(),
      })
      .eq("user_id", progress.userId)
      .eq("character_id", progress.characterId)
      .select()
      .single();

    if (error) throw error;
    return this.mapDbRowToUserProgress(data);
  }

  async deleteUserProgress(userId: string, characterId: string): Promise<void> {
    const { error } = await this.supabase
      .from("progress")
      .delete()
      .eq("user_id", userId)
      .eq("character_id", characterId);

    if (error) throw error;
  }

  // Study Session Repository Implementation
  async getUserStudySessions(userId: string): Promise<StudySession[]> {
    const { data, error } = await this.supabase
      .from("study_sessions")
      .select("*")
      .eq("user_id", userId)
      .order("started_at", { ascending: false });

    if (error) throw error;
    return data.map(this.mapDbRowToStudySession);
  }

  async createStudySession(
    session: Omit<StudySession, "id">
  ): Promise<StudySession> {
    const { data, error } = await this.supabase
      .from("study_sessions")
      .insert({
        user_id: session.userId,
        started_at: session.startedAt.toISOString(),
        ended_at: session.endedAt?.toISOString(),
        total_questions: session.totalQuestions,
        correct_answers: session.correctAnswers,
        session_type: session.sessionType,
      })
      .select()
      .single();

    if (error) throw error;
    return this.mapDbRowToStudySession(data);
  }

  async updateStudySession(session: StudySession): Promise<StudySession> {
    const { data, error } = await this.supabase
      .from("study_sessions")
      .update({
        ended_at: session.endedAt?.toISOString(),
        total_questions: session.totalQuestions,
        correct_answers: session.correctAnswers,
      })
      .eq("id", session.id)
      .eq("user_id", session.userId)
      .select()
      .single();

    if (error) throw error;
    return this.mapDbRowToStudySession(data);
  }

  // Вспомогательные методы для маппинга данных
  private mapDbRowToCharacter(row: any): Character {
    return {
      id: row.id,
      character: row.character,
      romaji: row.romaji,
      category: row.category as CharacterCategory,
      difficulty: row.difficulty as DifficultyLevel,
      type: row.type as CharacterType,
    };
  }

  private mapDbRowToUserProgress(row: any): UserProgress {
    return {
      id: row.id,
      userId: row.user_id,
      characterId: row.character_id,
      correctAnswers: row.correct_answers,
      wrongAnswers: row.wrong_answers,
      lastPracticed: new Date(row.last_practiced),
      masteryLevel: this.calculateMasteryLevel(
        row.correct_answers,
        row.wrong_answers
      ),
    };
  }

  private mapDbRowToStudySession(row: any): StudySession {
    return {
      id: row.id,
      userId: row.user_id,
      startedAt: new Date(row.started_at),
      endedAt: row.ended_at ? new Date(row.ended_at) : undefined,
      totalQuestions: row.total_questions,
      correctAnswers: row.correct_answers,
      sessionType: row.session_type as StudyMode,
      charactersStudied: [], // Заглушка - нужно добавить отдельную таблицу
    };
  }

  private calculateMasteryLevel(
    correctAnswers: number,
    wrongAnswers: number
  ): MasteryLevel {
    const total = correctAnswers + wrongAnswers;
    if (total === 0) return MasteryLevel.UNKNOWN;

    const accuracy = correctAnswers / total;

    if (correctAnswers >= 10 && accuracy >= 0.9) return MasteryLevel.MASTERED;
    if (correctAnswers >= 5 && accuracy >= 0.7) return MasteryLevel.FAMILIAR;
    if (correctAnswers >= 1 && accuracy >= 0.3) return MasteryLevel.LEARNING;

    return MasteryLevel.UNKNOWN;
  }
}
