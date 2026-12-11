-- Instalación aditiva. No elimina ni altera tablas existentes.
SET NAMES utf8mb4;
-- media_json conserva voz, fuentes y datos de imagen del feed del prototipo.
-- Ejemplo: {"voz":"Vicenta","relevancia":95,"fuentes":[{"nombre":"Meganoticias","url":"https://..."}],"imagen":"https://...","imagen_alt":"...","imagen_credito":"...","imagen_credito_url":"https://..."}
CREATE TABLE IF NOT EXISTS feis_posts (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  editorial_id VARCHAR(100) NOT NULL,
  date DATE NOT NULL,
  type ENUM('news','intercept') NOT NULL,
  location VARCHAR(255) NULL,
  headline VARCHAR(500) NOT NULL,
  body MEDIUMTEXT NOT NULL,
  source VARCHAR(500) NOT NULL DEFAULT '',
  status ENUM('published','draft') NOT NULL DEFAULT 'draft',
  media_json TEXT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id), UNIQUE KEY uq_feis_editorial_id (editorial_id),
  KEY ix_feis_feed (type,status,date,id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS feis_comments (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  post_id BIGINT UNSIGNED NOT NULL,
  nickname VARCHAR(60) NOT NULL,
  email VARCHAR(254) NOT NULL,
  body TEXT NOT NULL,
  body_hash CHAR(64) NOT NULL,
  ip_hash CHAR(64) NOT NULL,
  status ENUM('published','pending','spam','hidden') NOT NULL DEFAULT 'published',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id), KEY ix_feis_comments_post (post_id,status,created_at,id),
  KEY ix_feis_comments_rate (ip_hash,created_at), KEY ix_feis_comments_body (post_id,body_hash,created_at),
  CONSTRAINT fk_feis_comments_post FOREIGN KEY (post_id) REFERENCES feis_posts(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS feis_horoscopes (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  sign_key VARCHAR(32) NOT NULL,
  symbol VARCHAR(16) NOT NULL DEFAULT '',
  date_range VARCHAR(48) NOT NULL DEFAULT '',
  voice VARCHAR(48) NOT NULL DEFAULT '',
  body TEXT NOT NULL,
  position SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  status ENUM('published','draft') NOT NULL DEFAULT 'published',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id), UNIQUE KEY uq_feis_horoscope_sign (sign_key),
  KEY ix_feis_horoscope_order (status,position)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS feis_site_settings (
  setting_key VARCHAR(100) NOT NULL,
  value_json LONGTEXT NOT NULL,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (setting_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Reportes públicos enviados a revisión en Radio Pasillo.
CREATE TABLE IF NOT EXISTS radio_pasillo_reports (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  message VARCHAR(280) NOT NULL,
  status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  reviewed_at DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (id), KEY ix_radio_reports_queue (status,created_at,id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
