-- Initial schema for Hiragana Game

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create schema for our application
CREATE SCHEMA IF NOT EXISTS hiragana_app AUTHORIZATION postgres;

-- Create users table
CREATE TABLE IF NOT EXISTS hiragana_app.users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Create characters table (hiragana and katakana symbols)
CREATE TABLE IF NOT EXISTS hiragana_app.characters (
  id VARCHAR(20) PRIMARY KEY,
  character VARCHAR(5) NOT NULL,
  romaji VARCHAR(20) NOT NULL,
  category VARCHAR(20) NOT NULL,
  difficulty INTEGER DEFAULT 1,
  type VARCHAR(10) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Create user progress table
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

-- Create study sessions table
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

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_progress_user_id ON hiragana_app.progress(user_id);
CREATE INDEX IF NOT EXISTS idx_progress_character_id ON hiragana_app.progress(character_id);
CREATE INDEX IF NOT EXISTS idx_progress_last_practiced ON hiragana_app.progress(last_practiced);
CREATE INDEX IF NOT EXISTS idx_study_sessions_user_id ON hiragana_app.study_sessions(user_id);
CREATE INDEX IF NOT EXISTS idx_study_sessions_started_at ON hiragana_app.study_sessions(started_at);
CREATE INDEX IF NOT EXISTS idx_characters_type ON hiragana_app.characters(type);
CREATE INDEX IF NOT EXISTS idx_characters_category ON hiragana_app.characters(category);

-- Create trigger function for updated_at
CREATE OR REPLACE FUNCTION hiragana_app.update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
DROP TRIGGER IF EXISTS update_users_updated_at ON hiragana_app.users;
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON hiragana_app.users
    FOR EACH ROW EXECUTE FUNCTION hiragana_app.update_updated_at_column();

DROP TRIGGER IF EXISTS update_progress_updated_at ON hiragana_app.progress;
CREATE TRIGGER update_progress_updated_at BEFORE UPDATE ON hiragana_app.progress
    FOR EACH ROW EXECUTE FUNCTION hiragana_app.update_updated_at_column();

-- Insert sample user for testing
INSERT INTO hiragana_app.users (id, created_at, updated_at)
VALUES (uuid_generate_v4(), NOW(), NOW())
ON CONFLICT DO NOTHING;

-- Enable Row Level Security (RLS)
ALTER TABLE hiragana_app.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE hiragana_app.progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE hiragana_app.study_sessions ENABLE ROW LEVEL SECURITY;

-- Create RLS policies (for now, allow all operations - in production this should be more restrictive)
CREATE POLICY "Enable all operations for users" ON hiragana_app.users FOR ALL USING (true);
CREATE POLICY "Enable all operations for progress" ON hiragana_app.progress FOR ALL USING (true);
CREATE POLICY "Enable all operations for study_sessions" ON hiragana_app.study_sessions FOR ALL USING (true);
