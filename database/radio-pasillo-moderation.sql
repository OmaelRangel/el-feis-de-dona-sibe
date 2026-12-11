-- Agrega una bandeja persistente de reportes vecinales.
-- Los reportes nacen como pending y PHP solo muestra filas approved.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS radio_pasillo_reports (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  message VARCHAR(280) NOT NULL,
  status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  reviewed_at DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (id),
  KEY ix_radio_reports_queue (status, created_at, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Moderación en phpMyAdmin: revisar la cola
-- SELECT id, message, created_at FROM radio_pasillo_reports WHERE status='pending' ORDER BY created_at;
-- Aprobar una fila concreta después de revisarla
-- UPDATE radio_pasillo_reports SET status='approved', reviewed_at=NOW() WHERE id=ID_PENDIENTE AND status='pending';
-- Rechazar una fila concreta
-- UPDATE radio_pasillo_reports SET status='rejected', reviewed_at=NOW() WHERE id=ID_PENDIENTE AND status='pending';
