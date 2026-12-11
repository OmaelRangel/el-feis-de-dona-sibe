# Despliegue en hosting PHP/MySQL compartido

## 1. Respaldo antes de instalar

No se inspeccionó ni se modificó una base existente. Antes de importar el SQL en el hosting, entra a phpMyAdmin y exporta la base de datos actual en formato SQL. Comprueba que el archivo descargado exista y tenga tamaño mayor que cero; guárdalo en un lugar privado fuera del paquete web. La instalación de abajo solo crea tablas con nombres `feis_*`, pero el respaldo previo es el punto de recuperación.

Para recuperar, crea una base de datos vacía o restaura la exportación en una base de recuperación y usa Importar en phpMyAdmin. No restaures encima de producción sin revisar el destino.

## 2. Configuración

1. Copia `config/config.example.php` a `config/config.php` en el servidor y completa host, puerto, base, usuario y contraseña desde el panel del proveedor. No pegues estos valores en el repositorio, ZIP, documentación ni chat.
2. Sustituye `rate_limit_secret` por un secreto aleatorio de al menos 32 caracteres. No registres el valor.
3. Preferido: aloja `app/`, `config/`, `database/`, `fixtures/`, `scripts/` y `storage/` fuera de `htdocs`/`public_html`, y copia solo el contenido de `public/` al document root. Ajusta en `app/bootstrap.php` la ubicación privada si separas los directorios.
4. Si el proveedor solo permite una carpeta web, coloca el proyecto junto al directorio público, verifica que `.htaccess` esté activo y prueba acceso HTTP a `/config/config.php`, `/database/schema.sql`, `/fixtures/news.json` y `/storage/`. Deben responder 403/404. `config/` y `storage/` llevan reglas propias; la regla del raíz bloquea archivos de respaldo/fixture. Si el host ignora `.htaccess`, solicita un document root adecuado antes de publicar.
5. Crea `storage/logs/` y `storage/backups/` si no existen; permisos mínimos compatibles con PHP, nunca permisos globales de escritura.

`public/` contiene headers básicos y prohíbe listado de directorios. Para HTTPS, úsalo en el sitio y confirma que la cookie de sesión esté marcada `Secure`.

## 3. Base de datos e importación

1. Verifica que el respaldo SQL anterior exista y no esté vacío.
2. Importa `database/schema.sql` con phpMyAdmin. Solo crea con `CREATE TABLE IF NOT EXISTS` las tablas `feis_posts`, `feis_comments`, `feis_horoscopes` y `feis_site_settings`; no ejecuta DROP, TRUNCATE, ni altera tablas antiguas.
3. Para instalar el contenido del prototipo, importa `database/prototipo-content-migration.sql` con phpMyAdmin. Hace upsert de La Chisma, Sibelleaks, los 12 Horroróscopos y la configuración del juego destacado; no borra publicaciones. La página del prototipo lee estas cuatro tablas desde `prototipo/config.php` y no depende de los JSON durante su ejecución.
4. El importador general de noticias puede ejecutarse desde un equipo con PHP 8, PDO MySQL y mbstring: `php scripts/import-news.php [ruta/al/news.json]`. Por defecto usa `fixtures/news.json`; para las publicaciones actuales pasa `prototipo/data/chismes.json`. El comando adapta ese formato, conserva IDs editoriales, valida esquema, fechas, tipos, estados, IDs únicos y orden; informa los errores por entrada, hace upsert por ID y no elimina lo que no aparezca en el JSON.
4. El importador está pensado para ejecución CLI local. Si el hosting no tiene SSH, ejecuta el importador en entorno local conectado a MySQL solo si el proveedor permite conexiones remotas y puedes mantener sus credenciales fuera del código. En caso contrario importa un fixture convertido con una herramienta administrativa revisada; no publiques el importador como endpoint web.

El JSON para el importador general requiere `schema_version: 1`, `chronology: "ascending"` y `posts: []`. Cada entrada contiene `id`, `date` (`YYYY-MM-DD`), `type` (`news` o `intercept`), `location`, `headline`, `body`, `source`, `status` (`published` o `draft`). Puede incluir `media` para `voz`, `relevancia` (0–100), `fuentes` (`[{"nombre":"...","url":"https://..."}]`), `imagen`, `imagen_alt`, `imagen_credito`, `imagen_credito_url`, `verificacion` y `me_gusta`. El importador conserva ese objeto en `media_json`; el prototipo ordena por relevancia y luego por fecha al presentarlo desde MySQL. Los textos editoriales se guardan completos.

## 4. Actualización y recuperación

Antes de cambiar el esquema: exporta de nuevo la base, verifica el SQL y guarda copia privada. Añade migraciones aditivas con nombres propios; nunca reutilices nombres de tablas antiguas ni borres columnas/tablas como parte de una actualización normal. Para actualizar contenido, respalda, sube el fixture revisado y ejecuta el importador; un ID existente se actualiza y una entrada ausente no se borra.

Para volver atrás, restaura el respaldo en una base de recuperación, compara y luego coordina el cambio de conexión. No se proporciona una operación destructiva automática.

## 5. Moderación con phpMyAdmin

Los correos se conservan privados en `feis_comments.email` para moderación y nunca se incluyen en endpoints públicos. Usa consultas SQL:

```sql
-- Revisar comentarios por estado (no seleccionar ni compartir email)
SELECT id, post_id, nickname, body, status, created_at
FROM feis_comments WHERE status = 'pending' ORDER BY created_at;

-- Ocultar, restaurar o poner en espera
UPDATE feis_comments SET status = 'hidden' WHERE id = 123;
UPDATE feis_comments SET status = 'published' WHERE id = 123;
UPDATE feis_comments SET status = 'pending' WHERE id = 123;

-- Eliminar un comentario específico tras revisarlo
DELETE FROM feis_comments WHERE id = 123;
```

En la instalación actual los comentarios aceptados se publican inmediatamente; los filtros rechazan la solicitud y no almacenan el comentario. El esquema permite revisión `pending`, `spam` o `hidden` desde phpMyAdmin. Evita exportar o divulgar la columna de correo.

## 6. Paquete FTP

El ZIP `el-feis-de-dona-sibe.zip` incluye aplicación, fixture, SQL y documentación, sin `config/config.php`, datos sensibles ni respaldos. En el servidor configura primero la conexión y aplica el esquema; sube los archivos por FTP cuando el contenido esté listo. No se hace transferencia FTP desde este proyecto.

## 7. Reportes de Radio Pasillo

Importa `database/radio-pasillo-moderation.sql` para crear la bandeja. Cada envío queda `pending` y solo se despliega al cambiar su estado a `approved`. En phpMyAdmin revisa la cola y aprueba o rechaza por ID con las consultas comentadas al inicio del SQL. No hay pantalla pública de aprobación ni se publican reportes pendientes.
