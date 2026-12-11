# Modelo de contenido

## Decisión actual

`feis_posts` representa publicaciones del Feis. La Chisma y Sibelleaks comparten fecha, encabezado, texto, estado de publicación, autor editorial y presentación en el feed; `type` (`news` o `intercept`) identifica la colección y activa sus reglas editoriales. No se mezclan al consultar: PHP pide cada tipo por separado y solo los reúne en el Muro.

La Chisma exige al menos una fuente HTTPS verificable. Una nota sin esa fuente pasa a `draft` en la migración y también se excluye en la lectura de la aplicación. Sibelleaks puede conservar referencias internas o material de archivo y no tiene que fingir una fuente periodística externa.

`feis_horoscopes` es independiente porque cada fila es un signo único, con periodo y posición propios; `feis_site_settings` guarda configuración de la experiencia, como el juego destacado.

## Por qué no hay dos tablas de publicaciones

Separar La Chisma y Sibelleaks solo por su nombre de sección duplicaría los campos y el ciclo común de una publicación, complicaría comentarios y el Muro, y obligaría a sincronizar cambios de presentación en dos esquemas. El discriminador `type` mantiene explícita la diferencia editorial sin duplicar la entidad.

Se justifica una tabla de subtipo cuando aparezcan campos, permisos, retención o estados de flujo exclusivos que ya no encajen bien en `feis_posts`. Una siguiente normalización razonable es mover las fuentes a `feis_post_sources` (relación de uno a muchos) si se requiere edición individual, verificación o seguimiento por URL; por ahora `media_json` mantiene juntas las fuentes y multimedia como formato de transición desde los JSON existentes.

## Edición y publicación

- `editorial_id` es la clave estable de cada publicación y hace repetibles las actualizaciones de contenido.
- `status` separa borradores de contenido publicado.
- Los campos de texto y fecha viven en columnas SQL; la metadata variable de imagen, voz, relevancia y tema vive en `media_json`.
- Las noticias de fauna tienen `tema: "animal"`; las demás, `tema: "actualidad"`. El feed ordena ambos grupos por relevancia y alterna sus resultados. El tigre de Bengala tiene prioridad editorial en la secuencia animal.
- `database/prototipo-news-curation.sql` actualiza las 16 noticias por `editorial_id` y deja en borrador las noticias publicadas sin una fuente HTTPS.

Al agregar una noticia, asignar un ID estable, una fuente real, un crédito de imagen y uno de los temas del feed; luego aplicar la actualización SQL y publicar el archivo PHP por FTP-Kr.
