-- Initial schema for Hiragana Game

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create schema for our application
CREATE SCHEMA IF NOT EXISTS hiragana_app AUTHORIZATION postgres;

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


