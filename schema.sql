-- NEXUS 電競遊戲平台資料庫結構
-- 範例使用 MySQL 8.0；請先建立資料庫，再執行本檔。

CREATE DATABASE IF NOT EXISTS nexus_esports
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE nexus_esports;

CREATE TABLE IF NOT EXISTS users (
  user_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(40) NOT NULL UNIQUE,
  email VARCHAR(120) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  avatar_url VARCHAR(500),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS games (
  game_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  genre VARCHAR(60) NOT NULL,
  description TEXT,
  cover_url VARCHAR(500),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS teams (
  team_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  team_name VARCHAR(80) NOT NULL UNIQUE,
  description TEXT,
  captain_user_id BIGINT UNSIGNED,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_team_captain FOREIGN KEY (captain_user_id)
    REFERENCES users(user_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS team_members (
  team_id BIGINT UNSIGNED NOT NULL,
  user_id BIGINT UNSIGNED NOT NULL,
  role_name VARCHAR(40) NOT NULL DEFAULT 'member',
  joined_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (team_id, user_id),
  FOREIGN KEY (team_id) REFERENCES teams(team_id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS events (
  event_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  game_id BIGINT UNSIGNED,
  event_name VARCHAR(120) NOT NULL,
  description TEXT,
  starts_at DATETIME NOT NULL,
  status ENUM('upcoming','open','ongoing','finished','cancelled') NOT NULL DEFAULT 'upcoming',
  max_participants INT UNSIGNED,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (game_id) REFERENCES games(game_id) ON DELETE SET NULL,
  INDEX idx_events_starts_at (starts_at)
);

CREATE TABLE IF NOT EXISTS event_registrations (
  event_id BIGINT UNSIGNED NOT NULL,
  user_id BIGINT UNSIGNED NOT NULL,
  registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (event_id, user_id),
  FOREIGN KEY (event_id) REFERENCES events(event_id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 初始展示資料（可依需求修改）
INSERT INTO games (title, genre, description) VALUES
('戰術競技', '戰術射擊', '重視團隊溝通、地圖理解與策略執行。'),
('策略對決', '多人線上戰術', '透過角色選擇與團隊合作取得勝利。'),
('極速賽道', '競速運動', '考驗反應、路線規劃與操控技巧。');
