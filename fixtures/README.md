# Fixture editorial

`news.json` es el fixture de importación y comienza vacío. Cada objeto requiere `id`, `date` (YYYY-MM-DD), `type` (`news` o `intercept`), `location`, `headline`, `body`, `source` y `status`; puede añadir `media` con las fuentes e imágenes de la nota. `scripts/import-news.php` también acepta directamente `prototipo/data/chismes.json` y conserva los IDs editoriales al convertirlo. `news` aparece en el muro/La Chisma; `intercept` solo en Sibelleaks.
