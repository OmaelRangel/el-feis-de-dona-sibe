# El Feis de Doña Sibe

Aplicación PHP/MySQL para una página pública ficticia de Ciudad Monstruo, con estética inspirada en páginas de fans de 2012. PHP y MySQL son la fuente de datos de producción; el fixture editorial solo se importa explícitamente.

## Estado del contenido

El directorio de trabajo no contenía el JSON editorial original ni recursos gráficos. `fixtures/news.json` queda como fixture válido vacío: no incorpora noticias ficticias y no afirma reemplazar el contenido original. Al recuperar el JSON original, úsalo en el importador y conserva su texto íntegro.

## Arquitectura

- `public/`: raíz web y páginas/API públicas.
- `app/`: conexión PDO, repositorios, antispam y vistas.
- `config/`: configuración privada; mantener fuera del document root cuando el hosting lo permita.
- `database/schema.sql`: instalación aditiva de tablas `feis_*`.
- `fixtures/news.json`: único archivo editorial JSON, cronología ascendente.
- `scripts/import-news.php`: importación CLI explícita, sin borrado de registros ausentes.
- `storage/`: espacio privado reservado para respaldos y logs; no se guardan logs de IP.

## Prototipo del feed

`prototipo/` es autocontenido para subirse como carpeta: `index.php`, datos JSON de respaldo, fan art y el juego PICO-8 están dentro de ese directorio. La conexión usa `prototipo/config.php`; el archivo está excluido de Git y el `.htaccess` local bloquea su acceso directo junto con el manuscrito. Para subir el sitio al document root, carga el contenido de `prototipo/` en `htdocs/`, incluido `config.php` y `.htaccess`, pero excluye `.vscode/` y `.DS_Store`.

`prototipo/index.php` usa PDO directamente y lee desde MySQL las publicaciones de La Chisma, Sibelleaks, los 12 Horroróscopos y la configuración del juego destacado. No lee JSON en tiempo de ejecución ni cambia a un respaldo JSON si MySQL no responde; muestra un aviso de señal interrumpida. No necesita `app/` ni `config/config.php` fuera de `prototipo/`. Los JSON dentro de `prototipo/data/` se conservan como respaldo editorial, no como fuente activa del sitio.

## Fuentes PICO-8 publicadas

Los cartuchos descargados desde el panel de itch.io están organizados por juego en [games/pico8/README.md](games/pico8/README.md). Los cartuchos que usa el prototipo web permanecen en `prototipo/pico8/`.

La migración de contenido del prototipo está en `database/prototipo-content-migration.sql`: agrega las tablas `feis_horoscopes` y `feis_site_settings`, importa Sibelleaks como `type='intercept'` en `feis_posts`, guarda el juego destacado en `feis_site_settings` y hace upsert por identificadores estables. Se aplicó a la base del prototipo y se verificaron 25 publicaciones, 12 Horroróscopos y 1 configuración del juego; no borra registros.

En `feis_posts`, cada nota usa `date`, `headline`, `body`, `source` y `media_json`. Dentro de `media_json` se guardan `voz`, `relevancia` (0–100), `fuentes` (lista de `{nombre,url}`), `imagen`, `imagen_alt`, `imagen_credito`, `imagen_credito_url`, `verificacion` y `me_gusta`. El importador general acepta tanto el fixture con propiedad `media` como el JSON editorial del prototipo; conserva IDs estables y no borra registros ausentes.

El archivo conserva el orden ascendente. La presentación inicial también usa fecha e ID ascendente. El cursor codifica ambos para continuar de forma estable si varias publicaciones comparten fecha. `news` solo aparece en muro/noticias; `intercept` solo en Sibelleaks. Personajes y multimedia son páginas preparadas, sin perfiles o funciones inventados.

## Requisitos

PHP 8.0+ con PDO MySQL, JSON, sesiones y `mbstring`; MySQL/MariaDB con InnoDB y `utf8mb4`; Apache con `.htaccess` (o trasladar sus directivas a la configuración del host). No se requiere Composer, Node ni servicios externos en producción.

## Desarrollo y operación

Sigue [DEPLOYMENT.md](DEPLOYMENT.md) para configurar, instalar SQL, importar contenido y preparar el ZIP. No subas el archivo privado de configuración ni respaldos. El informe de validaciones pendientes está en [TEST-REPORT.md](TEST-REPORT.md).
