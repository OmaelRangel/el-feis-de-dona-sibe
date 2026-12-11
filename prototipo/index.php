<?php
declare(strict_types=1);

const RADIO_GROUP_AVATAR_URL = 'https://fotografias.lasexta.com/clipping/cmsimages01/2026/03/15/CEB7F82A-0EF9-4BA9-8377-00318AB51EF5/radiopatio_104.jpg?crop=1080%2C1080%2Cx420%2Cy0&format=webply&height=1200&optimize=low&width=1200';
const PROFILE_SIBELLA_PHOTO = 'fanart/sibella_concha.jpg';
const RADIO_PASILLO_AVATARS = [
    'Sibella' => 'https://www.formulatv.com/images/noticias/69500/69546/5_8d3dcaa50f.jpg',
    'Concha' => 'https://www.formulatv.com/images/noticias/71100/71167/4_e90255cd22.jpg',
    'Vicenta' => 'https://www.formulatv.com/images/noticias/68900/68992/5_5b7fd08478.jpg',
];

if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}
if (empty($_SESSION['radio_csrf'])) {
    $_SESSION['radio_csrf'] = bin2hex(random_bytes(32));
}

// El Feis de Doña Sibe: la página lee su contenido editorial desde MySQL.

function h($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}

function site_config(): array
{
    $path = __DIR__ . '/config.php';
    if (!is_file($path) || !is_readable($path)) {
        return [];
    }

    $config = require $path;
    return is_array($config) ? $config : [];
}

function site_db(array $config): PDO
{
    $dbConfig = $config['db'] ?? null;
    if (!is_array($dbConfig) || empty($dbConfig['host']) || empty($dbConfig['database']) || !isset($dbConfig['username'])) {
        throw new RuntimeException('Database configuration is incomplete.');
    }

    $dsn = sprintf(
        'mysql:host=%s;port=%d;dbname=%s;charset=%s',
        (string) $dbConfig['host'],
        (int) ($dbConfig['port'] ?? 3306),
        (string) $dbConfig['database'],
        (string) ($dbConfig['charset'] ?? 'utf8mb4')
    );
    return new PDO($dsn, (string) $dbConfig['username'], (string) ($dbConfig['password'] ?? ''), [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
}

function mysql_posts(PDO $db, string $type): array
{
    if (!in_array($type, ['news', 'intercept'], true)) {
        throw new InvalidArgumentException('Unsupported post type.');
    }

    $statement = $db->prepare('SELECT editorial_id, date, location, headline, body, source, media_json FROM feis_posts WHERE type = :type AND status = :status ORDER BY date DESC, id DESC');
    $statement->execute(['type' => $type, 'status' => 'published']);
    $posts = [];

    foreach ($statement->fetchAll() as $row) {
        $media = json_decode((string) ($row['media_json'] ?? ''), true);
        $media = is_array($media) ? $media : [];
        $sources = $media['fuentes'] ?? $media['sources'] ?? [];
        $sources = is_array($sources) ? $sources : [];
        $sources = array_values(array_filter($sources, static function ($source): bool {
            if (!is_array($source)) {
                return false;
            }
            $url = trim((string) ($source['url'] ?? ''));
            return valid_https_url($url);
        }));
        $legacySource = trim((string) ($row['source'] ?? ''));
        if (!$sources && valid_https_url($legacySource)) {
            $sources[] = ['nombre' => (string) (parse_url($legacySource, PHP_URL_HOST) ?: 'Fuente'), 'url' => $legacySource];
        }
        // Las noticias públicas deben ofrecer al menos una fuente externa verificable.
        if ($type === 'news' && !$sources) {
            continue;
        }

        $posts[] = [
            'id' => (string) ($row['editorial_id'] ?? ''),
            'fecha' => (string) ($row['date'] ?? ''),
            'voz' => (string) ($media['voz'] ?? 'Vicenta'),
            'titulo' => (string) ($row['headline'] ?? ''),
            'texto' => (string) ($row['body'] ?? ''),
            'fuentes' => $sources,
            'fuente' => $legacySource,
            'imagen' => (string) ($media['imagen'] ?? $media['image'] ?? ''),
            'imagen_alt' => (string) ($media['imagen_alt'] ?? $media['image_alt'] ?? ''),
            'imagen_credito' => (string) ($media['imagen_credito'] ?? $media['image_credit'] ?? ''),
            'imagen_credito_url' => (string) ($media['imagen_credito_url'] ?? $media['image_credit_url'] ?? ''),
            'verificacion' => (string) ($media['verificacion'] ?? ''),
            'me_gusta' => (int) ($media['me_gusta'] ?? 0),
            'relevancia' => (int) ($media['relevancia'] ?? 0),
            'tema' => (string) ($media['tema'] ?? 'actualidad'),
            'orden_fauna' => (int) ($media['orden_fauna'] ?? 99),
            'ubicacion' => (string) ($row['location'] ?? ''),
        ];
    }

    return $posts;
}

function valid_https_url(string $url): bool
{
    $url = trim($url);
    if ($url === '' || preg_match('~[\x00-\x20<>"\\\\]~u', $url)) {
        return false;
    }

    $parts = parse_url($url);
    if (!is_array($parts) || strtolower((string) ($parts['scheme'] ?? '')) !== 'https' || empty($parts['host'])) {
        return false;
    }
    if (isset($parts['user']) || isset($parts['pass'])) {
        return false;
    }

    $host = (string) $parts['host'];
    return filter_var($host, FILTER_VALIDATE_IP) !== false
        || (bool) preg_match('/^(?=.{1,253}$)(?:[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$/i', $host);
}

function mysql_horoscopes(PDO $db): array
{
    $statement = $db->query("SELECT sign_key, symbol, date_range, voice, body FROM feis_horoscopes WHERE status = 'published' ORDER BY position ASC, id ASC");
    $signs = [];
    foreach ($statement->fetchAll() as $row) {
        $signs[] = [
            'signo' => (string) ($row['sign_key'] ?? ''),
            'simbolo' => (string) ($row['symbol'] ?? ''),
            'periodo' => (string) ($row['date_range'] ?? ''),
            'voz' => (string) ($row['voice'] ?? ''),
            'texto' => (string) ($row['body'] ?? ''),
        ];
    }
    return $signs;
}

function mysql_radio_reports(PDO $db): array
{
    $statement = $db->query("SELECT id, message, created_at FROM radio_pasillo_reports WHERE status = 'approved' ORDER BY created_at DESC, id DESC LIMIT 50");
    $reports = [];
    foreach ($statement->fetchAll() as $row) {
        $reports[] = [
            'id' => 'radio-pasillo-' . (int) $row['id'],
            'fecha' => (string) $row['created_at'],
            'voz' => 'Sibella',
            'titulo' => 'Reporte recibido en Radio Pasillo',
            'texto' => (string) $row['message'],
            'fuentes' => [], 'fuente' => '', 'imagen' => '', 'imagen_alt' => '',
            'imagen_credito' => '', 'imagen_credito_url' => '', 'verificacion' => '',
            'me_gusta' => 0, 'relevancia' => 0, 'tema' => 'radio', 'ubicacion' => '',
        ];
    }
    return $reports;
}

function mysql_setting(PDO $db, string $key): array
{
    $statement = $db->prepare('SELECT value_json FROM feis_site_settings WHERE setting_key = :setting_key LIMIT 1');
    $statement->execute(['setting_key' => $key]);
    $value = $statement->fetchColumn();
    if (!is_string($value) || $value === '') {
        return [];
    }

    $decoded = json_decode($value, true);
    return is_array($decoded) ? $decoded : [];
}

function safe_image($url): string
{
    $url = (string) $url;
    return preg_match('~^https://~i', $url) ? $url : '';
}

function radio_avatar(string $voice): string
{
    return RADIO_PASILLO_AVATARS[$voice] ?? RADIO_GROUP_AVATAR_URL;
}

function safe_embed_src($url): string
{
    $url = trim((string) $url);
    if (preg_match('~^https://[^\s"\'<>]+$~i', $url)) {
        return $url;
    }
    if (preg_match('~^(?!/)(?!.*(?:^|/)\.\.(?:/|$))[A-Za-z0-9._/-]+\.html$~i', $url)) {
        return $url;
    }
    return '';
}

function format_date($value): string
{
    $time = strtotime((string) $value);
    return $time ? date('d/m/Y', $time) : 'fecha sin especificar';
}

function order_chisme_feed(array $posts): array
{
    $current = [];
    $animals = [];
    foreach ($posts as $post) {
        if (($post['tema'] ?? '') === 'animal') {
            $animals[] = $post;
        } else {
            $current[] = $post;
        }
    }

    $byRelevance = static function (array $a, array $b): int {
        $rank = (int) ($b['relevancia'] ?? 0) <=> (int) ($a['relevancia'] ?? 0);
        return $rank !== 0 ? $rank : strcmp((string) ($b['fecha'] ?? ''), (string) ($a['fecha'] ?? ''));
    };
    usort($current, $byRelevance);
    usort($animals, static function (array $a, array $b) use ($byRelevance): int {
        $favorite = (int) ($a['orden_fauna'] ?? 99) <=> (int) ($b['orden_fauna'] ?? 99);
        return $favorite !== 0 ? $favorite : $byRelevance($a, $b);
    });

    $ordered = [];
    $currentIndex = $animalIndex = 0;
    while ($currentIndex < count($current) || $animalIndex < count($animals)) {
        if (isset($current[$currentIndex])) {
            $ordered[] = $current[$currentIndex++];
        }
        if (isset($animals[$animalIndex])) {
            $ordered[] = $animals[$animalIndex++];
        }
    }
    return $ordered;
}

$siteConfig = site_config();
$databaseAvailable = false;
$gossip = $leaks = $horoscopes = [];
$gameData = [];
$radioReports = [];
$radioNotice = '';
try {
    $db = site_db($siteConfig);
    if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'radio_report') {
        $submittedToken = (string) ($_POST['csrf_token'] ?? '');
        $message = trim((string) ($_POST['texto'] ?? ''));
        $honeypot = trim((string) ($_POST['company_url'] ?? ''));
        if (!hash_equals((string) $_SESSION['radio_csrf'], $submittedToken)) {
            throw new RuntimeException('La sesión venció. Recarga la página e intenta de nuevo.');
        }
        if ($honeypot !== '') {
            header('Location: ?vista=muro&enviado=1', true, 303);
            exit;
        }
        $messageLength = function_exists('mb_strlen') ? mb_strlen($message, 'UTF-8') : strlen($message);
        if ($messageLength < 4 || $messageLength > 280) {
            throw new RuntimeException('El reporte debe tener entre 4 y 280 caracteres.');
        }
        $insertReport = $db->prepare("INSERT INTO radio_pasillo_reports (message, status) VALUES (:message, 'pending')");
        $insertReport->execute(['message' => $message]);
        header('Location: ?vista=muro&enviado=1', true, 303);
        exit;
    }
    $gossip = mysql_posts($db, 'news');
    $leaks = mysql_posts($db, 'intercept');
    $radioReports = mysql_radio_reports($db);
    $horoscopes = mysql_horoscopes($db);
    $gameData = mysql_setting($db, 'featured_game');
    $databaseAvailable = true;
} catch (Throwable $error) {
    error_log('Feis MySQL content read failed (' . get_class($error) . ').');
    $gossip = $leaks = $horoscopes = [];
    $gameData = [];
    if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'radio_report') {
        $_SESSION['radio_notice'] = 'No se pudo guardar el reporte. Inténtalo de nuevo en un momento.';
        header('Location: ?vista=muro', true, 303);
        exit;
    }
}
$radioNotice = (string) ($_SESSION['radio_notice'] ?? '');
unset($_SESSION['radio_notice']);
if (isset($_GET['enviado'])) {
    $radioNotice = 'Reporte recibido. Sibella y las vecinas lo revisarán antes de publicarlo.';
}
$gameSrc = safe_embed_src($gameData['embed_url'] ?? '');

$views = [
    'muro' => 'Muro',
    'chismes' => 'La Chisma',
    'sibelleaks' => 'Sibelleaks',
    'horoscopos' => 'Horroróscopos',
    'informacion' => 'Información',
];
$requestedView = isset($_GET['vista']) && is_string($_GET['vista']) ? $_GET['vista'] : 'muro';
$view = isset($views[$requestedView]) ? $requestedView : 'muro';
$query = isset($_GET['q']) && is_string($_GET['q']) ? trim($_GET['q']) : '';

$metavenenoChapter = '';
$novelPath = __DIR__ . '/cdmonstruo.txt';
if (is_file($novelPath) && is_readable($novelPath)) {
    $novelText = (string) file_get_contents($novelPath);
    if (preg_match('/(?:^|\R)4—\s*Meta-Veneno\s*\R(.*?)(?=\R5—\s*El Vasco)/su', $novelText, $chapterMatch)) {
        $metavenenoChapter = trim($chapterMatch[1]);
    }
}
$metavenenoParagraphs = $metavenenoChapter !== ''
    ? array_values(array_filter(array_map('trim', preg_split('/\R{2,}/u', $metavenenoChapter) ?: [])))
    : [];

$allPosts = [];
$gossip = order_chisme_feed($gossip);
foreach ($gossip as $post) {
    $post['tipo'] = 'chisme';
    $allPosts[] = $post;
}
foreach ($leaks as $post) {
    $post['tipo'] = 'sibelleak';
    $allPosts[] = $post;
}
foreach ($radioReports as $post) {
    $post['tipo'] = 'radio';
    $allPosts[] = $post;
}
// La Chisma alterna actualidad y fauna; Sibelleaks conserva su orden editorial propio.

$feed = $allPosts;
if ($view === 'chismes') {
    $feed = array_values(array_filter($allPosts, static function ($post): bool { return $post['tipo'] === 'chisme'; }));
} elseif ($view === 'sibelleaks') {
    $feed = array_values(array_filter($allPosts, static function ($post): bool { return $post['tipo'] === 'sibelleak'; }));
}
if ($query !== '' && $view !== 'horoscopos' && $view !== 'informacion') {
    $feed = array_values(array_filter($feed, static function ($post) use ($query): bool {
        $haystack = implode(' ', [(string) ($post['titulo'] ?? ''), (string) ($post['texto'] ?? ''), (string) ($post['fuente'] ?? '')]);
        return stripos($haystack, $query) !== false;
    }));
}

$pageLabel = $views[$view];
$pageTitle = $pageLabel . ' | El Feis de Doña Sibe';
$activeHoroscope = $horoscopes[0] ?? null;
$mexicoCityDate = new DateTimeImmutable('now', new DateTimeZone('America/Mexico_City'));
$showBaubleBusterAd = $mexicoCityDate->format('n') === '12';
$featuredVisible = ($view === 'muro' || $view === 'chismes') && $query === '';
$displayCount = count($feed) + ($featuredVisible ? 1 : 0);
$evidenceStops = [];
if ($featuredVisible) {
    $evidenceStops[] = ['id' => 'story-featured', 'label' => 'CÁMARA 07 · 03:07', 'title' => 'Máscara Maldita en El Medusas'];
}
if ($view !== 'horoscopos' && $view !== 'informacion' && $feed) {
    $lastIndex = count($feed) - 1;
    $indices = $featuredVisible
        ? array_values(array_unique([0, (int) floor($lastIndex / 2), $lastIndex]))
        : array_values(array_unique([0, (int) floor($lastIndex / 3), (int) floor((2 * $lastIndex) / 3), $lastIndex]));
    foreach ($indices as $index) {
        $post = $feed[$index];
        $isLeak = ($post['tipo'] ?? '') === 'sibelleak';
        $evidenceStops[] = [
            'id' => 'story-' . $view . '-' . ($index + 1),
            'label' => $isLeak ? 'ARCHIVO SIBELLEAK' : 'RADIO PASILLO',
            'title' => (string) ($post['titulo'] ?? 'Publicación sin título'),
        ];
    }
}

function render_post(array $post, string $id): void
{
    $isLeak = ($post['tipo'] ?? '') === 'sibelleak';
    $author = (string) ($post['voz'] ?? ($isLeak ? 'Concha' : 'Sibella'));
    $title = (string) ($post['titulo'] ?? 'Sin título');
    $body = (string) ($post['texto'] ?? '');
    $image = safe_image($post['imagen'] ?? '');
    $imageAlt = (string) ($post['imagen_alt'] ?? $title);
    $imageCredit = (string) ($post['imagen_credito'] ?? '');
    $imageCreditUrl = safe_embed_src($post['imagen_credito_url'] ?? '');
    $verification = trim((string) ($post['verificacion'] ?? ''));
    $sourceLinks = [];
    if (!empty($post['fuentes']) && is_array($post['fuentes'])) {
        foreach ($post['fuentes'] as $source) {
            if (!is_array($source)) {
                continue;
            }
            $sourceUrl = safe_embed_src($source['url'] ?? '');
            if ($sourceUrl !== '') {
                $sourceLinks[] = ['nombre' => (string) ($source['nombre'] ?? 'Abrir fuente'), 'url' => $sourceUrl];
            }
        }
    }
    ?>
    <article class="post" id="<?= h($id) ?>" data-post>
        <div class="post-top">
            <img class="mini-avatar mini-avatar--<?= h(strtolower($author)) ?>" src="<?= h(radio_avatar($author)) ?>" alt="<?= h($author) ?>, una de las voces de Doña Sibella">
            <div class="author"><a href="?vista=<?= $isLeak ? 'sibelleaks' : 'chismes' ?>"><?= h($author) ?></a></div>
            <span class="post-menu" aria-hidden="true">▼</span>
        </div>
        <div class="post-copy">
            <?php if ($verification !== ''): ?><div class="post-verification"><?= h($verification) ?></div><?php endif; ?>
            <h2><?= h($title) ?></h2>
            <p><?= nl2br(h($body)) ?></p>
            <?php if ($image !== ''): ?>
                <div class="post-image-frame"><img class="post-image" src="<?= h($image) ?>" alt="<?= h($imageAlt) ?>" loading="lazy"></div>
                <?php if ($imageCredit !== ''): ?><p class="image-credit">Imagen: <?php if ($imageCreditUrl !== ''): ?><a href="<?= h($imageCreditUrl) ?>" target="_blank" rel="noopener noreferrer"><?= h($imageCredit) ?></a><?php else: ?><?= h($imageCredit) ?><?php endif; ?></p><?php endif; ?>
            <?php endif; ?>
            <?php if ($sourceLinks): ?>
                <div class="post-sources" aria-label="Fuentes de la nota"><span class="post-sources-label"><?= count($sourceLinks) === 1 ? 'Fuente:' : 'Fuentes:' ?></span><?php foreach ($sourceLinks as $source): ?><a class="post-source-link" href="<?= h($source['url']) ?>" target="_blank" rel="noopener noreferrer"><?= h($source['nombre']) ?><svg viewBox="0 0 16 16" aria-hidden="true" focusable="false"><path d="M9 2h5v5M14 2 7 9M12 9v4H3V4h4"/></svg></a><?php endforeach; ?></div>
            <?php elseif (!empty($post['fuente'])): ?><p class="source">Fuente: <?= h($post['fuente']) ?></p><?php endif; ?>
        </div>
        <div class="post-date"><?= h(format_date($post['fecha'] ?? '')) ?> · <span title="Público">◎</span></div>
        <div class="reactions"><span>👍</span> <b class="like-count"><?= (int) ($post['me_gusta'] ?? 0) ?></b> personas</div>
        <div class="actions"><button type="button" data-like>👍 Me gusta</button><button type="button" data-comment-toggle>Comentar</button><button type="button" data-share>Compartir</button></div>
        <div class="comments" hidden>
            <div class="neighbor-comment"><b>Vicenta</b> <span>Apunté la hora por si luego cambia la versión.</span></div>
            <form class="comment-form"><input type="text" maxlength="180" placeholder="Escribe un comentario…" aria-label="Escribe un comentario"><button type="submit">Comentar</button></form>
        </div>
    </article>
    <?php
}
?>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#3b5998">
    <title><?= h($pageTitle) ?></title>
    <style>
        :root{--blue:#3b5998;--blue-dark:#29487d;--link:#3b5998;--bg:#e9ebee;--line:#d8dfea;--text:#333;--muted:#888;--white:#fff}
        *{box-sizing:border-box}html{scroll-behavior:smooth}body{margin:0;background:var(--bg);color:var(--text);font:13px Arial,Helvetica,sans-serif;line-height:1.4}a{color:var(--link);text-decoration:none}a:hover{text-decoration:underline}button,input,textarea{font:inherit}
        .topbar{height:42px;background:var(--blue);border-bottom:1px solid #29487d;color:#dfe5f2;box-shadow:0 1px 2px #aaa}.topbar-inner{max-width:1100px;height:100%;margin:auto;padding:0 12px;display:flex;align-items:center;gap:12px}.brand-mark{display:grid;place-items:end center;width:23px;height:25px;background:#fff;color:var(--blue);font:bold 24px Arial;line-height:25px;border-radius:2px 2px 0 0}.brand-name{font-size:22px;line-height:1;color:#fff;font-weight:bold;letter-spacing:-1px}.search{display:flex;width:min(390px,42vw);margin-left:8px;height:25px}.search input{flex:1;min-width:0;border:1px solid #243a65;padding:3px 7px;font-size:12px}.search button{width:34px;border:1px solid #243a65;border-left:0;background:#f5f6f7;color:#444;cursor:pointer}.top-links{margin-left:auto;display:flex;align-items:center;gap:4px;font-weight:bold}.top-links a{color:#fff;padding:6px 8px;border-left:1px solid rgba(20,40,80,.18)}.top-links .mini-name{display:flex;align-items:center;gap:6px}.tiny-face{width:22px;height:22px;object-fit:cover;border:1px solid rgba(255,255,255,.5)}
        .shell{max-width:1040px;margin:16px auto 0}.cover{background:#fff;border:1px solid #c4cde0;box-shadow:0 1px 1px #ddd}.cover-art{height:198px;position:relative;overflow:hidden;background:#27324c url('https://images.unsplash.com/photo-1599067821475-c47c29093bf7?auto=format&fit=crop&w=1800&h=800&q=85') center 43%/cover no-repeat}.cover-art:before{content:"";position:absolute;inset:0;background:linear-gradient(90deg,rgba(12,19,39,.62),rgba(12,19,39,.08) 77%),linear-gradient(0deg,rgba(10,15,32,.35),transparent 58%)}.cover-caption{position:absolute;left:26px;bottom:23px;color:#fff;font:italic 18px Georgia,serif;text-shadow:0 1px 3px #111}.profile-row{min-height:88px;padding:11px 17px 11px 180px;display:flex;align-items:center;gap:12px;position:relative}.avatar{position:absolute;left:17px;top:-42px;width:146px;height:146px;padding:4px;background:#fff;border:1px solid #c4cde0;box-shadow:0 1px 2px #aaa}.avatar img{width:100%;height:100%;object-fit:cover}.profile-title h1{font-size:22px;line-height:1.1;margin:0;color:#333}.profile-title p{margin:5px 0 0;color:#777}.page-actions{margin-left:auto;align-self:flex-start;display:flex;gap:6px;padding-top:5px}.fb-button{background:linear-gradient(#fff,#f1f2f3);border:1px solid #ccd0d5;border-radius:2px;color:#4b4f56;padding:5px 9px;font-weight:bold;cursor:pointer}.fb-button:hover{background:#e9eaed}.tabs{min-height:43px;background:#fff;border:1px solid #c4cde0;border-top:0;display:flex;padding-left:174px;overflow-x:auto}.tabs a{white-space:nowrap;padding:12px 14px 9px;border-right:1px solid #e6e9ef;font-weight:bold}.tabs a.active{border-bottom:3px solid var(--blue);padding-bottom:6px}.tabs a:hover{background:#f6f7f8;text-decoration:none}
        .columns{display:grid;grid-template-columns:205px minmax(0,1fr) 205px;gap:12px;align-items:start;margin-top:13px}.box,.post{background:#fff;border:1px solid var(--line);margin-bottom:12px}.box{padding:12px}.box h2{font-size:14px;margin:0 0 9px}.box p{margin:6px 0}.intro{min-height:123px}.intro-title{display:flex;align-items:center;gap:6px}.online-dot{width:7px;height:7px;background:#60a74b;border-radius:50%;display:inline-block}.side-links{padding:7px 0}.side-links h2{padding:5px 11px}.side-links a{display:flex;align-items:center;gap:9px;padding:7px 10px}.side-links a:hover{background:#f6f7f8;text-decoration:none}.section-icon{display:block;flex:0 0 16px;width:16px;height:16px;color:#72577d;fill:none;stroke:currentColor;stroke-width:1.55;stroke-linecap:round;stroke-linejoin:round}.feed-heading{border-bottom:1px solid #c4cde0;margin:1px 0 10px;display:flex;align-items:baseline;justify-content:space-between}.feed-heading h2{font-size:16px;margin:0 0 8px}.feed-heading span{color:#888;font-size:11px}
        .composer{background:#fff;border:1px solid var(--line);margin-bottom:10px}.composer-head{padding:9px 11px;border-bottom:1px solid #e6e9ef;background:#f6f7f8;font-weight:bold;color:#666}.composer-body{display:flex;gap:9px;padding:11px}.composer-avatar{width:40px;height:40px;object-fit:cover}.composer textarea{resize:vertical;min-height:54px;flex:1;border:0;outline:0;padding:5px;color:#333}.composer-foot{display:flex;justify-content:flex-end;border-top:1px solid #e6e9ef;padding:7px 10px;background:#fafafa}.composer-foot button{background:var(--blue);border:1px solid #29487d;border-radius:2px;color:#fff;font-weight:bold;padding:5px 12px;cursor:pointer}.composer-hint{color:#888;font-size:10px;margin-right:auto;align-self:center}.composer-trap{position:absolute!important;left:-10000px!important;width:1px;height:1px;overflow:hidden}.composer-notice{margin:0;padding:8px 11px;border-top:1px solid #e6e9ef;background:#f7f8fa;color:#536b48;font-size:12px}
        .post{padding:12px 13px;margin-bottom:10px}.post-top{display:flex;gap:9px;align-items:center}.mini-avatar{height:40px;width:40px;object-fit:cover;border:1px solid #cbd2df}.author{display:grid;gap:2px}.author>a{font-weight:bold}.author span{color:#888;font-size:11px}.post-menu{margin-left:auto;align-self:flex-start;color:#aaa;font-size:10px}.post-copy{padding:8px 0 1px}.post-copy h2{font-size:15px;line-height:1.35;margin:0 0 5px}.post-copy p{font-size:13px;line-height:1.5;margin:0 0 9px;overflow-wrap:anywhere}.post-image{display:block;max-width:100%;max-height:360px;object-fit:cover;border:1px solid #e2e2e2;margin:8px 0}.source{font-size:11px;color:#777}.post-verification{display:inline-block;margin:0 0 6px;padding:3px 6px;border:1px solid #a23843;background:#f8e9eb;color:#872c36;font:bold 9px/1.2 monospace;letter-spacing:.6px}.post-date{font-size:11px;color:#888;padding:1px 0 8px}.reactions{font-size:11px;color:#777;padding:6px 0;border-bottom:1px solid #e6e9ef}.reactions span{font-size:13px}.actions{display:flex;gap:4px;padding-top:5px}.actions button{border:0;background:transparent;color:#627aad;font-weight:bold;font-size:12px;padding:4px 7px;cursor:pointer}.actions button:hover{background:#f3f4f5}.comments{border-top:1px solid #e6e9ef;margin-top:6px;padding-top:7px}.neighbor-comment{background:#f6f7f8;padding:7px 9px;margin:3px 0 7px}.neighbor-comment b{color:#3b5998;margin-right:4px}.comment-form{display:flex;gap:5px}.comment-form input{min-width:0;flex:1;border:1px solid #bdc7d8;padding:6px}.comment-form button{border:1px solid #ccd0d5;background:#f5f6f7;padding:4px 8px;cursor:pointer;font-weight:bold;color:#555}.empty-state{padding:22px;text-align:center;background:#fff;border:1px solid var(--line);color:#777}.horoscope-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:9px}.sign-card{background:#fff;border:1px solid var(--line);padding:12px;min-height:110px}.sign-card h3{margin:0 0 7px;font-size:14px;color:#3b5998}.sign-card p{margin:0;line-height:1.45}.sign-date{font-size:10px;color:#888;margin-top:8px}.ad-label{font-size:10px;color:#999;text-transform:uppercase;border-bottom:1px solid #eee;padding-bottom:5px}.right h2{margin-top:8px}.footer{text-align:center;color:#999;font-size:11px;padding:13px 0 25px}.toast{position:fixed;bottom:18px;left:50%;transform:translateX(-50%);background:#333;color:#fff;padding:9px 15px;border-radius:3px;box-shadow:0 2px 6px #777;z-index:10}.hidden{display:none!important}
        @media(max-width:900px){.shell{margin:12px 14px 0}.columns{grid-template-columns:185px minmax(0,1fr)}.columns .center{grid-column:2;grid-row:1}.columns .left{grid-column:1;grid-row:1}.right{grid-column:1/-1;display:grid;grid-template-columns:1fr 1fr;gap:10px}.right .box{margin:0}}
        @media(max-width:620px){.topbar-inner{gap:7px;padding:0 8px}.brand-name{font-size:20px}.search{width:auto;flex:1;margin-left:3px}.top-links>a:not(.mini-name){display:none}.top-links .mini-name{font-size:0;padding:4px}.top-links .mini-name img{width:25px;height:25px}.shell{margin:0}.cover{border-left:0;border-right:0}.cover-art{height:130px;background-position:center}.cover-caption{left:14px;bottom:12px;font-size:15px}.profile-row{min-height:72px;padding:8px 9px 8px 94px}.avatar{left:9px;top:-30px;width:76px;height:76px;padding:3px}.profile-title h1{font-size:18px}.profile-title p{font-size:11px}.page-actions{display:none}.tabs{padding-left:0;border-left:0;border-right:0}.tabs a{padding:11px 10px;font-size:11px}.tabs a.active{padding-bottom:8px}.columns{display:flex;flex-direction:column;gap:0;margin:9px}.center{order:1;width:100%}.left{order:0;width:100%;display:grid;grid-template-columns:1fr 1fr;gap:8px}.left .box{margin-bottom:8px}.intro{min-height:0}.side-links{display:none}.right{order:2;width:100%;display:grid;grid-template-columns:1fr 1fr;gap:8px}.right .box{margin-bottom:8px}.post{padding:10px}.horoscope-grid{gap:7px}.sign-card{padding:9px}.sign-card p{font-size:12px}.footer{padding-bottom:18px}}
        :root{--violet:#49345f;--violet-dark:#2c203c;--violet-light:#eee9f3;--ly-green:#176c46;--ly-red:#a52c3b;--ly-ink:#484a48}
        .cover-art{background-image:url("https://images.unsplash.com/photo-1599067821475-c47c29093bf7?auto=format&fit=crop&w=1800&h=800&q=85");background-position:center 48%}
        .cover-art:before{background:linear-gradient(90deg,rgba(24,17,37,.82),rgba(48,28,66,.44) 54%,rgba(18,22,36,.08)),linear-gradient(0deg,rgba(21,15,32,.5),transparent 68%)}
        .avatar{display:grid;place-items:center;background:linear-gradient(145deg,#17151d,#3c2c49);border-color:#fff;color:#eadff0}
        .tiny-face{display:inline-grid;place-items:center;width:22px;height:22px;background:#241c2d;color:#eee4f3;border:1px solid rgba(255,255,255,.5);font:bold 14px Georgia,serif}
        .mini-avatar{display:grid;place-items:center;flex:0 0 40px;height:40px;width:40px;background:#33253e;color:#eee4f3;border:1px solid #75647f;font:bold 12px Arial,sans-serif;letter-spacing:-1px}
        .composer-avatar{flex:0 0 40px}
        
        .game-signal{padding:26px 18px;text-align:center;color:#5b5063}
        .lyconsa-ad{padding:11px 12px 10px;border-top:4px solid var(--ly-green);background:linear-gradient(180deg,#fff 0%,#f7f8f5 100%);color:var(--ly-ink)}
        .lyconsa-ad .ad-label{color:#777;border-color:#e1e4df}
        .lyconsa-brand{display:flex;align-items:center;gap:8px;margin:12px 0 8px}
        .lyconsa-mark{height:29px;width:27px;display:flex;align-items:flex-end;gap:3px}
        .lyconsa-mark i{display:block;width:10px;background:var(--ly-green)}.lyconsa-mark i:first-child{height:17px}.lyconsa-mark i:last-child{height:27px}
        .lyconsa-wordmark{font:bold 20px Georgia,serif;letter-spacing:.3px;color:#4a4b49;line-height:1}
        .lyconsa-wordmark small{display:block;margin-top:4px;font:8px Arial,sans-serif;letter-spacing:1.15px;color:#747772}
        .gov-stripe{height:4px;display:grid;grid-template-columns:1fr 1fr 1fr;margin:8px 0 10px}.gov-stripe i:nth-child(1){background:var(--ly-green)}.gov-stripe i:nth-child(2){background:#d5d8d3}.gov-stripe i:nth-child(3){background:var(--ly-red)}
        .premium-ribbon{display:inline-block;padding:3px 7px;background:#e9efe9;border:1px solid #cbd8cb;color:var(--ly-green);font-size:9px;font-weight:bold;letter-spacing:1px}
        .lyconsa-ad h2{margin:8px 0 5px!important;color:#434641;font: bold 17px Arial,sans-serif}
        .lyconsa-ad p{margin:0 0 10px;font-size:11px;line-height:1.45}
        .lyconsa-cta{display:block;padding:7px 8px;background:var(--ly-green);color:#fff;text-align:center;font-weight:bold;font-size:11px;border:1px solid #125639}.lyconsa-cta:hover{background:#125639;text-decoration:none}
        
        @media(max-width:620px){.lyconsa-ad{padding:10px}}
        .avatar{padding:3px;overflow:hidden;background:#fff}
        .avatar img{display:block;width:100%;height:100%;object-fit:cover;object-position:48% 43%}
        .avatar--sibella{overflow:hidden;isolation:isolate;background:#201927}.avatar--sibella .avatar-backdrop{position:absolute;z-index:0;inset:4px;background:url('fanart/sibella_concha.jpg') left 44%/cover no-repeat;filter:blur(7px) brightness(.43);transform:scale(1.06)}.avatar--sibella img{position:relative;z-index:1;object-fit:cover;object-position:left 44%;transform:scale(1.18);transform-origin:left 44%;background:transparent}
        .featured-footage{padding:0;border-color:#c5b6cc;background:#fff;overflow:hidden}
        .post-sources{display:flex;align-items:center;flex-wrap:wrap;gap:5px 9px;margin:10px 0 6px;padding-top:7px;border-top:1px solid #ece8ef;color:#777;font-size:11px}.post-sources-label{font-weight:bold;color:#666}.post-source-link{display:inline-flex;align-items:center;gap:3px;color:#3b5998;font-size:11px;text-decoration:underline}.post-source-link:hover{color:#29487d}.post-source-link svg{width:12px;height:12px;fill:none;stroke:currentColor;stroke-width:1.4;stroke-linecap:round;stroke-linejoin:round}
        .post-image-fallback{display:flex;width:100%;height:100%;min-height:180px;flex-direction:column;justify-content:center;align-items:center;gap:8px;padding:24px;background:radial-gradient(circle at 50% 45%,#473348,#211725 68%);color:#eee5f0;text-align:center}.post-image-fallback strong{max-width:380px;font:italic 16px/1.4 Georgia,serif}.post-image-fallback span{color:#c4b6c8;font:10px/1.45 monospace;letter-spacing:.4px}
        .featured-footage>.post-top{padding:11px 12px 0}
        .footage-copy{padding:9px 12px 10px}
        .footage-kicker{margin:0 0 5px;color:#725d7d;font:10px monospace;letter-spacing:1.05px}
        .footage-copy h2{margin:0 0 6px;font-size:17px;line-height:1.25;color:#2f2934}
        .footage-copy p{margin:0;color:#55505a;line-height:1.45}
        .footage-status{display:flex;flex-wrap:wrap;justify-content:space-between;gap:8px;padding:6px 9px;background:#211b27;border-top:1px solid #5c4c64;color:#d8cddd;font:9px monospace;letter-spacing:.45px}
        .footage-video{position:relative;background:#17131b;line-height:0}
        .footage-video iframe{display:block;width:100%;height:min(78vh,760px);min-height:450px;border:0;background:#222}
        .camera-osd,.camera-signature{position:absolute;z-index:2;pointer-events:none;color:#eee9f0;text-shadow:0 1px 3px #000;font:10px monospace;letter-spacing:.4px;line-height:1.2}
        .camera-osd{top:10px;left:10px;right:10px;display:flex;justify-content:space-between;gap:8px}
        .camera-osd .rec{color:#ffe7e7}.camera-osd .rec i{display:inline-block;width:7px;height:7px;margin-right:4px;background:#d4434d;border-radius:50%;box-shadow:0 0 7px #f33;vertical-align:1px}
        .camera-signature{right:10px;bottom:9px;padding:4px 6px;background:rgba(22,17,26,.72);font-size:8px}
        .footage-caption{padding:5px 10px;background:#f0edf2;border-top:1px solid #d5cbd9;color:#6e6574;font-size:10px}
        .mini-avatar,.composer-avatar{display:block;flex:0 0 40px;width:40px;height:40px;object-fit:cover;object-position:center;border:1px solid #d7d0dc;border-radius:3px;background:#30243a}
        .vhs-donation{display:flex;align-items:center;justify-content:space-between;gap:13px;height:96px;min-height:96px;margin:12px;padding:4px 11px;overflow:hidden;box-sizing:border-box;background:linear-gradient(145deg,#f4eef8,#e3d8ec);border:1px solid #b7a5c5;box-shadow:0 2px 5px rgba(30,18,40,.16);color:#382a43!important;text-decoration:none!important;transition:transform .18s ease,box-shadow .18s ease}.vhs-donation:hover,.vhs-donation:focus-visible{transform:translateY(-2px);box-shadow:0 5px 12px rgba(30,18,40,.22)}
        .vcr-player{display:block;position:relative;flex:1 1 auto;width:auto;min-width:0;height:86px;margin:0;padding:0 10px;overflow:hidden;box-sizing:border-box;background:linear-gradient(155deg,#514c59,#292630 70%);border:1px solid #17151a;border-radius:7px;box-shadow:inset 0 1px 0 rgba(255,255,255,.3),0 4px 7px rgba(20,14,24,.32)}
        .vcr-player-top{position:absolute;z-index:5;top:5px;left:10px;right:10px;display:flex;justify-content:space-between;align-items:center;height:12px;color:#d8d2dc;font:8px monospace;letter-spacing:1px}.vcr-player-top b{color:#b8e4c0;font-weight:normal}
        .vcr-slot{position:absolute;z-index:1;left:12%;right:12%;top:36px;height:17px;background:linear-gradient(#09080c,#18151d);border:1px solid #09080b;border-radius:2px;box-shadow:inset 0 3px 5px #000,0 1px 0 rgba(255,255,255,.13)}
        .vcr-tape{position:absolute;z-index:2;left:50%;top:17px;width:min(84%,350px);height:60px;padding:6px 12px;box-sizing:border-box;background:linear-gradient(160deg,#34313a,#17161c);border:1px solid #08080a;border-radius:4px;box-shadow:0 3px 5px rgba(0,0,0,.55);transform:translateX(-50%) rotate(-.6deg);transition:transform .82s cubic-bezier(.48,.04,.3,1)}
        .vcr-tape:before{content:"";position:absolute;left:12px;right:12px;top:3px;height:3px;background:linear-gradient(90deg,#777,#242229,#777);border-radius:3px}.vcr-tape:after{content:"";position:absolute;left:14px;right:14px;bottom:3px;height:2px;background:linear-gradient(90deg,#111,#5b5860,#111)}
        .vcr-label{position:relative;z-index:1;width:100%;height:46px;display:grid;grid-template-rows:auto 1fr auto;justify-items:center;align-items:center;gap:1px;padding:3px 9px;box-sizing:border-box;background:linear-gradient(135deg,#e8dfc7,#fff8e9 45%,#ded4bb);border:1px solid #b7ad98;color:#211d1c;box-shadow:0 1px 2px rgba(0,0,0,.35);text-align:center;transform:rotate(-1deg)}.vcr-label small{max-width:100%;overflow:hidden;color:#504a40;font:6px/1.1 monospace;letter-spacing:.55px;white-space:nowrap}.vcr-label b{max-width:100%;overflow:hidden;color:#161416;font:900 23px/1 "Marker Felt","Comic Sans MS","Chalkboard",cursive;letter-spacing:1px;text-align:center;text-overflow:clip;white-space:nowrap;transform:rotate(-.7deg)}
        .vcr-door{position:absolute;z-index:4;left:10%;right:10%;top:20px;height:64px;display:grid;place-items:center;background:linear-gradient(160deg,#5a5661,#302d36 72%);border:1px solid #17151b;border-radius:2px;box-shadow:inset 0 1px 0 rgba(255,255,255,.25),0 4px 8px rgba(0,0,0,.45);transform:translateY(-88px);transition:transform .78s cubic-bezier(.2,.72,.25,1) .1s}.vcr-door:before{content:"";position:absolute;top:8px;left:18%;right:18%;height:3px;border-radius:3px;background:linear-gradient(90deg,#19171d,#8b8790 18%,#37343c 50%,#88848d 82%,#19171d);box-shadow:0 1px 0 rgba(255,255,255,.15)}.vcr-door b{margin-top:15px;color:#c4beca;font:6px monospace;letter-spacing:.7px;text-shadow:0 1px 2px #111}
        .vcr-controls{position:absolute;z-index:6;right:9px;bottom:5px;display:flex;gap:4px}.vcr-controls i{width:7px;height:5px;background:#aaa5af;border-radius:1px}
        .vhs-donation.is-inserting .vcr-tape{transform:translate(-50%,55px) rotate(0) scale(.96)}.vhs-donation.is-inserting .vcr-door{transform:translateY(0)}
        .vhs-copy{display:flex;flex:0 0 128px;flex-direction:column;justify-content:center;align-items:flex-start;gap:4px;min-width:110px}.vhs-copy strong{max-width:120px;font:800 12px/1.15 Arial,sans-serif;letter-spacing:.045em;color:#2c203c}.vhs-copy span{font:10px/1.25 Arial,sans-serif;color:#685a71;text-align:left}
        @media(max-width:620px){.mini-avatar,.composer-avatar{flex-basis:36px;width:36px;height:36px}.vhs-donation{gap:7px;margin:8px;padding:4px 7px}.vcr-player{height:84px;padding:0 5px}.vcr-tape{top:16px;width:min(90%,245px);height:58px;padding:5px 6px}.vcr-label{height:46px;padding:3px 5px}.vcr-label b{font-size:18px;letter-spacing:.5px}.vcr-label small{font-size:5px}.vhs-copy{flex:0 0 94px;min-width:88px;gap:3px}.vhs-copy strong{font-size:11px}.vhs-copy span{font-size:9px}.vcr-door{top:19px;height:62px;transform:translateY(-86px)}.vcr-slot{top:35px}}@media(prefers-reduced-motion:reduce){.vhs-donation,.vcr-tape,.vcr-door{transition:none}}
        .vampire-ad{position:relative;isolation:isolate;overflow:hidden;min-height:740px;padding:12px 11px 15px!important;border:1px solid #68405f!important;background:radial-gradient(ellipse at 50% 25%,rgba(133,25,82,.42),transparent 43%),linear-gradient(160deg,#160e20 0%,#241024 52%,#100d17 100%);color:#f8edf5;box-shadow:0 4px 18px rgba(36,9,30,.38)}
        .vampire-ad:before,.vampire-ad:after{position:absolute;z-index:-1;content:"";pointer-events:none}.vampire-ad:before{inset:0;background:linear-gradient(0deg,rgba(14,9,18,.9),transparent 48%),radial-gradient(ellipse at 50% 100%,rgba(170,25,83,.16),transparent 48%)}.vampire-ad:after{top:0;left:0;right:0;height:4px;background:linear-gradient(90deg,#9e275f,#f06487,#7c4c9b)}
        .vampire-ad .ad-label{position:relative;z-index:1;color:#cdb8ca;border-color:#61445d;letter-spacing:1.8px}.vampire-mark{display:flex;flex-direction:column;align-items:center;margin:14px 0 12px;text-align:center}.vampire-mark small{color:#e8a5bf;font:8px/1.4 monospace;letter-spacing:2px}.vampire-mark strong{font:900 28px/.95 Georgia,serif;letter-spacing:2px;color:#fff;text-shadow:0 2px 18px rgba(255,69,126,.5)}.vampire-mark span{margin-top:5px;color:#bda8c3;font:8px monospace;letter-spacing:2px}
        .vampire-screen{position:relative;height:178px;margin:0 -1px 12px;overflow:hidden;border:1px solid #a04a77;background:#09070c;box-shadow:0 5px 15px rgba(0,0,0,.48)}.vampire-screen img{display:block;width:100%;height:100%;object-fit:cover;object-position:center 48%;filter:saturate(.85) contrast(1.08)}.vampire-screen:after{content:"";position:absolute;inset:35% 0 0;background:linear-gradient(0deg,rgba(10,7,13,.94),transparent)}.vampire-live{position:absolute;z-index:1;top:8px;left:8px;padding:4px 6px;background:rgba(18,10,21,.8);border:1px solid rgba(238,133,175,.65);color:#ffdce9;font:7px monospace;letter-spacing:1px}.vampire-live i{display:inline-block;width:6px;height:6px;margin-right:4px;border-radius:50%;background:#e04c70;box-shadow:0 0 8px #f55;vertical-align:1px}.vampire-card-copy{position:absolute;z-index:1;left:10px;right:8px;bottom:8px;text-shadow:0 1px 4px #000}.vampire-card-copy small{display:block;color:#f1bfd2;font:7px monospace;letter-spacing:1.2px}.vampire-card-copy strong{display:block;margin-top:3px;font:bold 18px/1 Georgia,serif}.vampire-card-copy span{display:block;margin-top:4px;color:#e3d5e1;font:9px Arial,sans-serif}
        .vampire-headline{margin:11px 0 7px;color:#fff;font:bold 19px/1.06 Georgia,serif;text-align:center}.vampire-copy{margin:0 2px 11px;color:#dfcedd;font:11px/1.45 Arial,sans-serif;text-align:center}.vampire-signals{display:grid;grid-template-columns:1fr 1fr;gap:5px;margin:11px 0;padding:0;list-style:none}.vampire-signals li{padding:7px 5px;border:1px solid rgba(222,148,185,.33);background:rgba(255,255,255,.04);color:#e8d6e4;text-align:center;font:7px monospace;letter-spacing:1px}.vampire-signals b{display:block;margin-top:4px;color:#ffb9d1;font:700 9px Arial,sans-serif;letter-spacing:.7px}.vampire-swipes{display:flex;justify-content:center;gap:10px;margin:12px 0}.vampire-swipes span{display:grid;place-items:center;width:54px;height:30px;border:1px solid #95607f;border-radius:18px;color:#efbed2;font:bold 10px Arial,sans-serif;background:linear-gradient(#352238,#211723);box-shadow:0 2px 5px #0a0810}.vampire-swipes span:last-child{border-color:#d14c7b;color:#ffd9e5}.vampire-cta{display:grid;place-items:center;min-height:48px;margin:12px 0 8px;padding:12px 8px;border:1px solid #ff97bd;background:linear-gradient(135deg,#bb2f69,#732553 55%,#4d2a6e);color:#fff!important;text-align:center;text-decoration:none!important;font:900 15px Arial,sans-serif;letter-spacing:.8px;box-shadow:0 4px 14px rgba(191,37,103,.3)}.vampire-cta:hover{filter:brightness(1.15);transform:translateY(-1px)}.vampire-foot{margin:0;color:#b9a9bd;text-align:center;font:8px/1.35 monospace;letter-spacing:.35px}.vampire-ad h2{color:#fff!important}
        .sign-byline{display:flex;align-items:center;gap:6px;margin-top:10px;color:#776d7b;font-size:10px}.sign-byline img{width:23px;height:23px;border:1px solid #d2c4d6;object-fit:cover;border-radius:2px}
        @media(max-width:900px){.vampire-ad{grid-column:1/-1;min-height:0}.bauble-buster-ad{min-height:0}.vampire-screen{height:260px}.vampire-mark strong{font-size:32px}}
        @media(max-width:620px){.vampire-ad{grid-column:1/-1;min-height:0}.vampire-screen{height:210px}.vampire-headline{font-size:21px}}
        .footer a{color:#596b4e;text-decoration:underline}
        .right{display:flex;flex-direction:column}.right .vampire-ad{order:99}
        .vampire-cta{min-height:38px!important;padding:9px 8px!important;font-size:13px!important;letter-spacing:.45px!important}
        .brand-name{display:flex;flex-direction:column;align-items:flex-start;gap:1px;white-space:nowrap;padding:3px 2px;color:#fff;font-weight:normal;letter-spacing:0}
        .meta-easter-egg-link{border:0;padding:0;background:none;color:inherit;font:inherit;letter-spacing:inherit;cursor:pointer;text-decoration:none}.brand-subtitle{display:block;color:#fff!important;font:300 12px/1 Arial,Helvetica,sans-serif;letter-spacing:-.25px}.brand-subtitle strong{font:bold 17px/1 Arial,sans-serif;letter-spacing:-.8px}
        .meta-easter-egg-link strong{font-weight:800;letter-spacing:-.04em}.meta-easter-egg-link span{font-weight:400}
        .profile-title h1{font-weight:400}.profile-title h1 b{font-weight:800}
        .meta-easter-egg-link{display:inline;color:inherit;font-weight:400}
        .meta-easter-egg-link:hover{color:inherit;opacity:.78}
        .meta-easter-egg-link:focus-visible{outline:2px solid #edb6dd;outline-offset:3px}
        .meta-egg{width:min(820px,calc(100vw - 30px));max-width:none;max-height:min(88vh,900px);padding:0;overflow:hidden;border:1px solid #87698e;background:#100d14;color:#eee8f1;box-shadow:0 18px 80px rgba(0,0,0,.8)}.meta-egg::backdrop{background:rgba(7,4,10,.82);backdrop-filter:blur(5px)}
        .meta-egg-head{position:sticky;top:0;z-index:2;padding:15px 20px;background:linear-gradient(115deg,#211428,#402341 58%,#211426);border-bottom:1px solid #735572}.meta-egg-head small{color:#ddaed4;font:10px monospace;letter-spacing:2px}.meta-egg-head h2{margin:4px 42px 0 0;color:#fff;font:300 25px/1.1 Georgia,serif}.meta-egg-head h2 strong{font-weight:800}.meta-egg-head button{position:absolute;right:13px;top:13px;width:34px;height:34px;border:1px solid #846482;background:#28192e;color:#fff;font-size:20px;cursor:pointer}.meta-egg-body{max-height:calc(min(88vh,900px) - 78px);overflow:auto;padding:22px 27px;color:#ded5e1;font:15px/1.72 Georgia,serif;white-space:normal}.meta-egg-body p{margin:0 0 1em;text-align:justify}.meta-egg-body p:first-child:first-letter{float:left;margin:4px 8px 0 0;color:#da9bc8;font:bold 44px/.8 Georgia,serif}.meta-egg-seal{display:block;margin-top:22px;padding-top:10px;border-top:1px solid #59455d;color:#b5a3b8;font:9px monospace;letter-spacing:1px;text-align:right}
        .mini-avatar--sibella{object-position:50% 46%!important}.mini-avatar--concha{object-position:28% 48%!important}.mini-avatar--vicenta{object-position:20% 46%!important}
        @media(max-width:620px){.brand-subtitle{font-size:10px}.brand-subtitle strong{font-size:15px}.meta-egg-body{padding:16px;font-size:14px}}
        .featured-footage>.post-date,.featured-footage>.reactions,.featured-footage>.actions,.featured-footage>.comments{margin-left:12px;margin-right:12px}
        .featured-footage>.post-date{padding-top:8px}
        .featured-footage>.actions{padding-bottom:8px}
        .featured-footage>.comments{margin-bottom:10px}
        @media(max-width:620px){.footage-status{font-size:8px;letter-spacing:0}.footage-video iframe{height:min(82vh,620px);min-height:360px}.camera-osd{font-size:8px;top:7px;left:7px;right:7px}.camera-signature{right:7px;bottom:7px;font-size:7px}.footage-copy h2{font-size:16px}}
        :root{--night-percent:0%;--night-progress:0;--blood-alpha:0;--evidence-opacity:0;--tape-opacity:0}
        body{background-color:color-mix(in srgb,#e9ebee,#07050a var(--night-percent));background-image:radial-gradient(ellipse at 3% 78%,rgba(105,0,26,var(--blood-alpha)) 0 3%,transparent 11%),radial-gradient(circle at 8% 82%,rgba(176,8,40,var(--blood-alpha)) 0 8px,transparent 9px),radial-gradient(ellipse at 96% 22%,rgba(101,0,24,var(--blood-alpha)) 0 2.6%,transparent 10%),radial-gradient(circle at 93% 28%,rgba(172,9,38,var(--blood-alpha)) 0 7px,transparent 8px);background-attachment:fixed;background-repeat:no-repeat;color:color-mix(in srgb,#333,#eee8f1 var(--night-percent));transition:background-color .2s linear,color .2s linear}
        .topbar{background-color:color-mix(in srgb,#3b5998,#1a1020 var(--night-percent));border-bottom-color:color-mix(in srgb,#29487d,#4d354e var(--night-percent))}
        .cover,.profile-row,.tabs{background-color:color-mix(in srgb,#fff,#17131a var(--night-percent));border-color:color-mix(in srgb,#c4cde0,#55465b var(--night-percent))}
        .box,.post,.composer,.sign-card,.empty-state{background-color:color-mix(in srgb,#fff,#17131a var(--night-percent));border-color:color-mix(in srgb,#d8dfea,#4b3d50 var(--night-percent));color:color-mix(in srgb,#333,#e8e1eb var(--night-percent))}
        .profile-title h1,.box h2,.feed-heading h2,.post-copy h2,.post h2,.sign-card h3{color:color-mix(in srgb,#333,#f0eaf2 var(--night-percent))}
        .profile-title p,.muted,.post-date,.source,.author span,.footage-copy p{color:color-mix(in srgb,#777,#b9adbf var(--night-percent))}
        .tabs a,.actions button,.neighbor-comment b{color:color-mix(in srgb,#3b5998,#c7a7d6 var(--night-percent))}
        .composer-head,.composer-foot,.comment,.neighbor-comment,.comment-form input,.comment-form textarea{background-color:color-mix(in srgb,#f6f7f8,#211b26 var(--night-percent));color:color-mix(in srgb,#444,#eee8f1 var(--night-percent));border-color:color-mix(in srgb,#d8dfea,#524458 var(--night-percent))}
        .feed-heading{border-color:color-mix(in srgb,#c4cde0,#59455f var(--night-percent))}
        .featured-footage{background-color:color-mix(in srgb,#fff,#17131a var(--night-percent));border-color:color-mix(in srgb,#c5b6cc,#59445f var(--night-percent))}
        .footage-copy h2{color:color-mix(in srgb,#2f2934,#f4edf6 var(--night-percent))}
        .footage-caption{background-color:color-mix(in srgb,#f0edf2,#211b26 var(--night-percent));color:color-mix(in srgb,#6e6574,#c9bbd1 var(--night-percent));border-color:color-mix(in srgb,#d5cbd9,#514258 var(--night-percent))}
        .night-mode .topbar{box-shadow:0 1px 8px #09070c}.night-mode .cover{box-shadow:0 2px 12px #08060b}.night-mode .online-dot{background:#b43c4e;box-shadow:0 0 7px #b43c4e}
        .night-evidence{position:fixed;inset:0;z-index:20;overflow:hidden;visibility:hidden;opacity:var(--evidence-opacity);pointer-events:none;transition:opacity .3s ease}
        .night-evidence.evidence-active{visibility:visible}
        .blood-splatter{position:absolute;opacity:.9;filter:drop-shadow(0 0 3px rgba(143,0,24,.12));background:radial-gradient(ellipse at 52% 48%,rgba(122,0,22,.98) 0 31%,rgba(153,3,35,.94) 32% 42%,transparent 43%),radial-gradient(ellipse at 31% 58%,rgba(136,0,27,.98) 0 19%,transparent 20%),radial-gradient(ellipse at 72% 40%,rgba(110,0,22,.98) 0 20%,transparent 21%),radial-gradient(ellipse at 40% 30%,rgba(174,8,42,.97) 0 12%,transparent 13%),radial-gradient(ellipse at 65% 67%,rgba(149,2,33,.98) 0 14%,transparent 15%),radial-gradient(circle at 17% 32%,#9d082c 0 5px,transparent 6px),radial-gradient(circle at 83% 71%,#b00b32 0 4px,transparent 5px);animation:blood-lava 8s ease-in-out infinite alternate;will-change:transform,border-radius}
        .blood-splatter--one{left:-116px;top:6%;width:250px;height:360px;--blood-angle:-9deg;--blood-scale:1;--blob-start:62% 38% 47% 53% / 43% 58% 42% 57%;--blob-middle:42% 58% 62% 38% / 56% 38% 62% 44%;--blob-end:53% 47% 39% 61% / 63% 45% 55% 37%}
        .blood-splatter--two{right:-165px;top:12%;width:430px;height:255px;--blood-angle:17deg;--blood-scale:1.12;--blob-start:38% 62% 57% 43% / 56% 42% 58% 44%;--blob-middle:61% 39% 43% 57% / 40% 61% 39% 60%;--blob-end:48% 52% 67% 33% / 58% 44% 56% 42%;animation-delay:-2s}
        .blood-splatter--three{left:-124px;top:34%;width:185px;height:315px;--blood-angle:11deg;--blood-scale:.88;--blob-start:55% 45% 39% 61% / 65% 40% 60% 35%;--blob-middle:39% 61% 58% 42% / 44% 62% 38% 56%;--blob-end:67% 33% 48% 52% / 52% 36% 64% 48%;animation-delay:-4s}
        .blood-splatter--four{right:-118px;top:38%;width:370px;height:330px;--blood-angle:-21deg;--blood-scale:.94;--blob-start:43% 57% 68% 32% / 54% 64% 36% 46%;--blob-middle:65% 35% 43% 57% / 39% 52% 48% 61%;--blob-end:51% 49% 61% 39% / 63% 40% 60% 37%;animation-delay:-1s}
        .blood-splatter--five{left:-150px;top:61%;width:405px;height:230px;--blood-angle:-6deg;--blood-scale:1.08;--blob-start:64% 36% 55% 45% / 42% 61% 39% 58%;--blob-middle:46% 54% 65% 35% / 63% 41% 59% 37%;--blob-end:57% 43% 38% 62% / 48% 66% 34% 52%;animation-delay:-3s}
        .blood-splatter--six{right:-138px;top:66%;width:225px;height:370px;--blood-angle:22deg;--blood-scale:.98;--blob-start:44% 56% 62% 38% / 64% 45% 55% 36%;--blob-middle:67% 33% 42% 58% / 46% 62% 38% 54%;--blob-end:38% 62% 57% 43% / 57% 38% 62% 43%;animation-delay:-5s}
        .blood-splatter--seven{left:21%;top:76%;width:160px;height:190px;--blood-angle:13deg;--blood-scale:.72;--blob-start:55% 45% 63% 37% / 46% 62% 38% 54%;--blob-middle:39% 61% 45% 55% / 65% 44% 56% 35%;--blob-end:63% 37% 50% 50% / 39% 58% 42% 61%;animation-delay:-2.5s}
        .blood-splatter--eight{right:19%;top:23%;width:115px;height:150px;--blood-angle:-12deg;--blood-scale:.62;--blob-start:67% 33% 54% 46% / 53% 39% 61% 47%;--blob-middle:42% 58% 64% 36% / 61% 49% 51% 39%;--blob-end:55% 45% 36% 64% / 40% 63% 37% 60%;animation-delay:-6s}
        @keyframes blood-lava{0%{transform:perspective(900px) rotate(var(--blood-angle,0deg)) translate3d(0,0,0) scale(var(--blood-scale,1));border-radius:var(--blob-start)}50%{transform:perspective(900px) rotate(calc(var(--blood-angle,0deg) + 1.5deg)) translate3d(7px,-6px,0) scale(calc(var(--blood-scale,1) + .035));border-radius:var(--blob-middle)}100%{transform:perspective(900px) rotate(calc(var(--blood-angle,0deg) - 1deg)) translate3d(-4px,8px,0) scale(var(--blood-scale,1));border-radius:var(--blob-end)}}
        .evidence-nav{position:absolute;top:50%;right:12px;display:flex;flex-direction:column;gap:12px;width:270px;max-height:calc(100vh - 28px);overflow-y:auto;padding:6px 5px 12px 9px;transform:translateY(-50%);scrollbar-width:none;pointer-events:none}.evidence-nav::-webkit-scrollbar{display:none}
        .evidence-section-links{display:grid;grid-template-columns:1fr;gap:9px;pointer-events:auto}.evidence-section-links a{position:relative;display:grid;place-items:center;min-height:48px;padding:10px 12px;background:linear-gradient(174deg,#f4eddd 0 47%,#a99e89 49%,#fff8e8 52%,#ded4c2 100%);border:1px solid rgba(35,22,27,.8);border-left:5px solid #a90c31;box-shadow:0 7px 12px rgba(0,0,0,.58),inset 0 1px 0 rgba(255,255,255,.9);color:#211920;text-align:center;text-transform:uppercase;font:bold 15px/1.1 monospace;letter-spacing:.65px;text-shadow:0 1px rgba(255,255,255,.6);transform:perspective(900px) rotateY(-10deg) rotateZ(-1deg);transform-origin:right center;transition:transform .2s ease,box-shadow .2s ease}.evidence-section-links a:nth-child(2){transform:perspective(900px) rotateY(9deg) rotateZ(1.5deg)}.evidence-section-links a:nth-child(3){transform:perspective(900px) rotateY(-8deg) rotateZ(-1.8deg)}.evidence-section-links a:hover,.evidence-section-links a:focus-visible{z-index:2;background:linear-gradient(174deg,#fff8e8 0 47%,#c3b69f 49%,#fff 52%,#e9dfcf 100%);color:#661026;text-decoration:none;transform:perspective(900px) rotateY(0) rotateZ(0) translateY(-3px);box-shadow:0 12px 20px rgba(0,0,0,.7),inset 0 1px 0 #fff}.evidence-case-links{display:flex;flex-direction:column;align-items:flex-end;gap:11px}
        .evidence-ticket{position:relative;isolation:isolate;overflow:hidden;display:flex;align-items:center;gap:9px;width:100%;min-height:94px;padding:10px 12px;background-image:linear-gradient(90deg,rgba(15,10,14,.25),rgba(15,10,14,.7)),var(--ticket-image),linear-gradient(174deg,#272128,#100d12);background-position:center;background-size:cover;background-repeat:no-repeat;border-left:4px solid #a90c31;color:#211920;box-shadow:0 11px 19px rgba(0,0,0,.62),inset 0 1px 0 rgba(255,255,255,.8);font:10px/1.25 monospace;letter-spacing:.3px;text-decoration:none;transform:perspective(760px) rotateY(-12deg) rotateZ(-2deg);transform-origin:right center;transition:transform .2s ease,box-shadow .2s ease;pointer-events:auto}
        .evidence-ticket:nth-child(even){transform:perspective(760px) rotateY(10deg) rotateZ(2deg)}.evidence-ticket:hover,.evidence-ticket:focus-visible{z-index:2;text-decoration:none;transform:perspective(760px) rotateY(0) rotateZ(0) translateY(-3px);box-shadow:0 16px 25px rgba(0,0,0,.7),inset 0 1px 0 #fff}
        .evidence-ticket:before{content:"";position:absolute;z-index:1;right:0;top:0;width:30px;height:28px;background:linear-gradient(135deg,#766a5e 0 47%,#fff5dc 50% 72%,#c6b99f 100%);clip-path:polygon(0 0,100% 100%,0 100%);filter:drop-shadow(-2px 2px 2px rgba(0,0,0,.55))}.evidence-ticket:after{content:"";position:absolute;z-index:0;left:25%;right:0;top:50%;height:2px;background:linear-gradient(90deg,transparent,rgba(80,63,43,.36),rgba(255,255,255,.34),transparent);pointer-events:none}
        .evidence-ticket>b{position:relative;z-index:1;display:grid;place-items:center;flex:0 0 38px;height:38px;background:linear-gradient(135deg,#fff8e8,#d7cbb6);border:2px solid #8e0928;border-radius:50%;color:#8e0928;font:bold 15px Georgia,serif;box-shadow:0 3px 5px rgba(0,0,0,.36)}.evidence-ticket>span{position:relative;z-index:1;display:grid;gap:4px;min-width:0;flex:1;padding:7px 9px;background:linear-gradient(175deg,rgba(255,249,233,.98) 0 47%,rgba(171,159,137,.97) 49%,rgba(248,238,217,.98) 52%,rgba(226,214,190,.98));border:1px solid rgba(45,32,34,.68);box-shadow:0 5px 9px rgba(0,0,0,.52),inset 0 1px 0 #fff;transform:rotate(-1deg)}.evidence-ticket:nth-child(even)>span{transform:rotate(1deg)}.evidence-ticket small{color:#5b4a48;font-size:9px;font-weight:bold;letter-spacing:.65px}.evidence-ticket em{display:-webkit-box;overflow:hidden;color:#211920;font:italic bold 12px/1.25 Georgia,serif;-webkit-box-orient:vertical;-webkit-line-clamp:2}
        .police-tape{position:fixed;inset:0;z-index:36;overflow:hidden;visibility:hidden;opacity:var(--tape-opacity);pointer-events:none;transition:opacity .3s ease}
        .final-scene .police-tape{visibility:visible}.police-tape__line{position:absolute;left:-12vw;display:flex;align-items:center;justify-content:center;width:124vw;height:58px;padding:0 15px;border-block:3px solid #171416;background:repeating-linear-gradient(135deg,#f1cf42 0 15px,#e3bd2d 15px 23px);box-shadow:0 8px 18px rgba(0,0,0,.56),inset 0 2px 2px rgba(255,255,255,.5);color:#171416;font:bold 13px/1 monospace;letter-spacing:1.2px;white-space:nowrap;text-shadow:0 1px rgba(255,255,255,.35)}
        .police-tape__line--one{top:38%;transform:rotate(-13deg)}.police-tape__line--two{top:61%;transform:rotate(14deg);opacity:.91}
        .cover-art:before{background:linear-gradient(100deg,rgba(30,7,43,.8),rgba(85,17,95,.28) 51%,rgba(11,5,19,.6)),radial-gradient(ellipse at 70% 33%,rgba(209,43,164,.38),transparent 52%),linear-gradient(0deg,rgba(10,3,17,.63),transparent 72%)}
        .cover-caption{left:auto;right:26px;bottom:22px;width:min(680px,calc(100% - 220px));padding:13px 17px 13px 20px;border-right:4px solid #d241a3;background:linear-gradient(110deg,rgba(28,8,41,.52),rgba(8,4,15,.76));box-shadow:0 9px 28px rgba(11,3,19,.38);color:#fff7ff;font:bold clamp(21px,3.1vw,35px)/1.12 Georgia,serif;text-align:right;text-shadow:0 2px 9px #100714}.cover-caption{display:grid;gap:5px}.cover-title{color:#e9c9ed;font:900 clamp(20px,2.8vw,32px)/.98 Georgia,serif;letter-spacing:.1em}.cover-subtitle{color:#fff7ff;font:bold clamp(16px,2.2vw,25px)/1.1 Georgia,serif}
        .tiny-face{position:relative;display:block;flex:0 0 26px;width:26px;height:26px;padding:0;overflow:hidden;border:1px solid rgba(255,255,255,.65);background:#211728}.tiny-face img{display:block;width:100%;height:100%;object-fit:cover;object-position:49% 40%}.tiny-face--sibella img{object-position:left 40%;transform:scale(2.2);transform-origin:14% 40%}
        .post-image-frame{width:min(100%,480px);aspect-ratio:1/1;overflow:hidden;margin:10px auto;border:1px solid #a69aab;background:#211725;box-shadow:0 2px 7px rgba(22,13,29,.22)}.post-image{display:block;width:100%;height:100%;max-width:none;max-height:none;margin:0;border:0;object-fit:cover}
        .post-copy p:not(.source),.footage-copy p{text-align:justify;text-justify:inter-word}.image-credit{font-size:10px!important;color:#888!important;margin:0 0 7px!important;text-align:right!important}.image-credit a{color:inherit;text-decoration:underline}.post[id],#lyconsa-premium{scroll-margin-top:18px}
        .toast{z-index:30}
        @supports not (background-color:color-mix(in srgb,#fff,#000)){.night-mode{background:#08060b;color:#eee8f1}.dusk-mode{background:#514950;color:#e5dce7}.night-mode .topbar{background:#1a1020}.night-mode .cover,.night-mode .profile-row,.night-mode .tabs,.night-mode .box,.night-mode .post,.night-mode .composer,.night-mode .sign-card,.night-mode .empty-state{background:#17131a;color:#eee8f1;border-color:#4b3d50}.night-mode .profile-title h1,.night-mode .box h2,.night-mode .post h2{color:#f0eaf2}}
        @media(max-width:700px){.cover-art{height:150px}.cover-caption{left:88px;right:8px;bottom:8px;width:auto;padding:7px 9px;border-right-width:3px;font-size:clamp(13px,3.3vw,18px);line-height:1.15}.cover-title{font-size:13px;letter-spacing:.1em}.cover-subtitle{font-size:clamp(12px,2.8vw,17px)}.tiny-face{flex-basis:25px;width:25px;height:25px}.evidence-nav{top:auto;right:7px;bottom:8px;width:166px;max-height:64vh;gap:6px;padding:3px 3px 7px 6px;transform:none}.evidence-section-links{gap:4px}.evidence-section-links a{padding:6px 3px;font-size:7px}.evidence-ticket{min-height:58px;padding:7px 9px;gap:7px}.evidence-ticket>b{flex-basis:28px;height:28px;font-size:13px}.evidence-ticket small{font-size:7px}.evidence-ticket em{font-size:10px}.blood-splatter--one{left:-165px;top:5%;width:180px;height:260px}.blood-splatter--two{right:-206px;top:12%;width:315px;height:190px}.blood-splatter--three{left:-145px;top:34%;width:140px;height:235px}.blood-splatter--four{right:-155px;top:38%;width:275px;height:250px}.blood-splatter--five{left:-190px;top:61%;width:300px;height:175px}.blood-splatter--six{right:-160px;top:66%;width:170px;height:280px}.blood-splatter--seven{left:14%;top:76%;width:120px;height:145px}.blood-splatter--eight{right:16%;top:23%;width:95px;height:120px}.police-tape__line{height:45px;font-size:9px;letter-spacing:.5px}.police-tape__line--one{top:42%}.police-tape__line--two{top:58%}}
        @media(prefers-reduced-motion:reduce){html{scroll-behavior:auto}.night-evidence,.police-tape,body{transition:none}.blood-splatter,.evidence-ticket{animation:none;transition:none}}
        .lyconsa-ad{padding:11px 12px 10px;border-top:5px solid #247147;background:linear-gradient(180deg,#fff 0%,#eef3ed 54%,#fff 100%);box-shadow:inset 0 0 0 1px #d6e0d4,0 1px 2px rgba(26,41,29,.12)}
        .lyconsa-ad .ad-label{color:#656a64;border-color:#d8dfd7;font-size:9px;font-weight:bold;letter-spacing:1px}.lyconsa-brand{margin:8px 0 7px}.lyconsa-wordmark{font-size:19px;color:#35483a}.lyconsa-wordmark small{font-size:7px;color:#68766b}.gov-stripe{margin:7px 0 11px}
        .lyconsa-ad-layout{display:flex;align-items:center;gap:9px;margin:5px 0 10px}.lyconsa-carton{position:relative;display:flex;flex:0 0 68px;flex-direction:column;align-items:center;justify-content:center;width:68px;height:91px;padding:11px 4px 5px;border:1px solid #97aa98;background:linear-gradient(180deg,#f9fbf6,#e2eadf 62%,#fff);box-shadow:2px 4px 5px rgba(37,59,40,.19);clip-path:polygon(12% 0,88% 0,100% 12%,96% 100%,4% 100%,0 12%);color:#285f3c;text-align:center}.lyconsa-carton:before{content:"";position:absolute;top:0;left:15px;width:38px;height:9px;background:linear-gradient(90deg,#cad5c8,#fff,#cad5c8);border-bottom:1px solid #9eaf9e;transform:skew(-20deg)}.carton-seal{position:absolute;top:13px;font:bold 7px Arial,sans-serif;letter-spacing:.5px}.lyconsa-carton strong{margin-top:15px;font:bold 11px Arial,sans-serif;letter-spacing:.5px}.lyconsa-carton small{font:bold 7px Arial,sans-serif;letter-spacing:1px}.lyconsa-carton i{position:absolute;right:6px;bottom:6px;font:bold 8px Arial,sans-serif;font-style:normal}.lyconsa-ad-copy{min-width:0}.lyconsa-ad-copy .premium-ribbon{margin-bottom:4px;padding:2px 5px;font-size:8px}.lyconsa-ad h2{margin:3px 0 5px!important;color:#364239;font:bold 14px/1.15 Arial,sans-serif}.lyconsa-ad p{font-size:10px;line-height:1.35}.lyconsa-ad .lyconsa-cta{background:linear-gradient(#30794c,#246640);border-color:#175634}.lyconsa-regulatory{margin-top:6px;color:#777d77;font:7px/1.3 Arial,sans-serif;letter-spacing:.3px;text-align:center}.lyconsa-ad .lyconsa-brand small{display:block}
        .info-opening{padding:17px 18px 19px;border-left:4px solid #6d315f;background:linear-gradient(135deg,#fff,#f5eff6)}.info-opening h2{font: bold 22px/1.2 Georgia,serif;margin:0 0 8px}.info-opening p{margin:0;line-height:1.65;text-align:justify}.info-kicker{margin:0 0 6px;color:#795778;font:bold 9px/1.3 monospace;letter-spacing:1px}.info-chapter{display:grid;grid-template-columns:minmax(190px,.78fr) minmax(0,1fr);align-items:stretch;gap:0;padding:0;overflow:hidden}.info-chapter--reverse .info-photo{order:2}.info-photo{position:relative;display:flex;flex-direction:column;min-height:245px;margin:0;background:#1a141d;overflow:hidden}.info-photo img{display:block;flex:1;width:100%;min-height:210px;object-fit:cover;filter:saturate(.76) contrast(1.05)}.info-photo figcaption{display:grid;gap:3px;padding:8px 10px;background:linear-gradient(90deg,#241a28,#17131a);color:#e8ddea;font:8px/1.3 monospace;letter-spacing:.5px}.info-photo figcaption span{color:#b7a9bb;font-size:7px}.info-copy{align-self:center;padding:16px 17px}.info-copy h3{margin:0 0 8px;color:#302735;font:bold 17px/1.2 Georgia,serif}.info-copy p{margin:0 0 9px;line-height:1.55;text-align:justify}.info-source{margin:0!important;padding-top:7px;border-top:1px solid #e2dce4;color:#777080;font:9px/1.4 monospace;letter-spacing:.15px;text-align:left!important}.info-ending{padding:20px 18px;background:linear-gradient(135deg,#1a141d,#2d1c31);color:#f0e8f1;text-align:center}.info-ending .info-kicker{color:#cf9bbf}.info-ending p{margin:5px 0}.info-ending blockquote{margin:9px 0;color:#f4dff1;font:bold italic 21px Georgia,serif}.lyconsa-record{border-left:3px solid #377c51}.lyconsa-record h2{color:#33573d}
        .fan-art-ack{overflow:hidden;border-color:#cfc2d2;background:linear-gradient(145deg,#fff,#f4eef5)}.fan-art-intro{padding:15px 16px 10px}.fan-art-intro h3{margin:0 0 6px;color:#392c3d;font:bold 19px/1.2 Georgia,serif}.fan-art-intro p{margin:0;line-height:1.55;text-align:justify}.fan-art-grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:9px;padding:0 12px 13px}.fan-art-piece{min-width:0;margin:0;overflow:hidden;background:#211a28;border:1px solid #493a50;box-shadow:0 2px 6px rgba(40,24,45,.18)}.fan-art-piece img{display:block;width:100%;height:220px;object-fit:contain;background:radial-gradient(ellipse at 50% 45%,#392b43,#17131c 75%)}.fan-art-piece figcaption{min-height:40px;padding:7px 8px;background:linear-gradient(90deg,#281d30,#19151d);color:#d9c9dc;font:8px/1.4 monospace;letter-spacing:.5px;text-align:center}
        @media(max-width:620px){.info-chapter{grid-template-columns:1fr}.info-chapter--reverse .info-photo{order:0}.info-photo{min-height:185px}.info-photo img{min-height:175px;max-height:220px}.info-copy{padding:13px}.info-opening{padding:14px}.info-opening h2{font-size:19px}.info-copy h3{font-size:16px}}
        @media(max-width:700px){.fan-art-grid{grid-template-columns:1fr}.fan-art-piece img{height:300px}}

        .brand-name{display:flex;flex-direction:column;align-items:flex-start;gap:3px;white-space:nowrap;padding:3px 2px;color:#fff;font-weight:normal;letter-spacing:0}.brand-subtitle:hover{color:#fff;text-decoration:none}
        .evidence-section-links a{min-height:54px;font-size:16px;letter-spacing:.8px}.evidence-ticket>span{clip-path:polygon(0 0,96% 0,100% 50%,96% 100%,0 100%)}.evidence-ticket>span:after{content:"";position:absolute;left:0;right:4px;top:50%;height:2px;background:linear-gradient(90deg,rgba(91,72,52,.3),rgba(255,255,255,.55),rgba(91,72,52,.2));box-shadow:0 1px 3px rgba(40,25,20,.22)}
        .info-chapter--radio{grid-template-columns:1fr}.info-photo--pasillo{min-height:0;background:#17131b}.info-photo--pasillo>img{display:block;flex:0 1 auto;width:100%;height:auto;min-height:0;max-height:none;margin:auto;object-fit:contain;object-position:center;filter:saturate(.84) contrast(1.04);background:#17131b}.info-photo--engineer>img{filter:brightness(.5) saturate(.68) contrast(1.16)}.post-image[src*="691fbcc6b6d30.jpeg"]{filter:brightness(.48) saturate(.74) contrast(1.2)}
        @media(max-width:700px){.evidence-nav{right:7px;bottom:8px;width:min(232px,64vw);max-height:70vh;gap:8px;padding:4px 4px 8px 6px}.evidence-section-links{gap:7px}.evidence-section-links a{min-height:44px;padding:8px 6px;font-size:12px;letter-spacing:.55px}.evidence-ticket{min-height:72px;padding:7px 8px;gap:6px}.evidence-ticket>b{flex-basis:31px;width:31px;height:31px;font-size:12px}.evidence-ticket>span{padding:5px 7px}.evidence-ticket small{font-size:7px}.evidence-ticket em{font-size:10px}}
        @media(max-width:620px){.brand-name{gap:3px}.brand-subtitle{font-size:10px}.brand-subtitle strong{font-size:15px}}
        @media(max-width:900px){.right{display:grid;grid-template-columns:1fr 1fr}}
        @media(max-width:620px){.right{display:grid;grid-template-columns:1fr 1fr}}

        .night-evidence{isolation:isolate}.evidence-nav{z-index:3}
        .evidence-ticket{min-height:82px;padding:10px 12px 9px 9px;gap:8px;background:radial-gradient(ellipse at 10% 80%,rgba(130,10,25,.17) 0 3%,transparent 13%),radial-gradient(ellipse at 83% 15%,rgba(130,10,25,.1) 0 2%,transparent 11%),linear-gradient(174deg,#fff9e9 0 47%,#b5a992 49%,#fff8e7 52%,#e2d7c3 100%);border:1px solid rgba(53,40,35,.86);border-left:3px solid #941b2d;color:#272022;box-shadow:0 10px 17px rgba(0,0,0,.66),inset 0 1px 0 #fff;transform:perspective(760px) rotateY(-9deg) rotateZ(-2deg)}
        .evidence-ticket:nth-child(even){transform:perspective(760px) rotateY(8deg) rotateZ(1.7deg)}.evidence-ticket:hover,.evidence-ticket:focus-visible{transform:perspective(760px) rotateY(0) rotateZ(0) translateY(-3px)}
        .evidence-ticket:before{z-index:2;width:25px;height:23px;background:linear-gradient(135deg,#8d806e 0 47%,#fff8e6 50% 70%,#d1c4ac 100%);filter:drop-shadow(-2px 2px 2px rgba(0,0,0,.38))}
        .evidence-ticket:after{z-index:0;left:8%;right:4%;top:51%;height:1px;background:linear-gradient(90deg,transparent,rgba(78,61,49,.36),rgba(255,255,255,.78),transparent)}
        .evidence-ticket>b{flex-basis:33px;height:33px;background:linear-gradient(135deg,#fff9e9,#dfd2bc);border:1px solid #9c2635;border-radius:50%;color:#8e1d2c;font:bold 12px/1 monospace;box-shadow:0 2px 4px rgba(0,0,0,.25)}
        .evidence-ticket>span{gap:4px;padding:2px 7px;background:transparent;border:0;box-shadow:none;clip-path:none;transform:none}.evidence-ticket:nth-child(even)>span{transform:none}.evidence-ticket>span:after{display:none}
        .evidence-ticket small{color:#7e1b2c;font-size:7px;letter-spacing:.7px}.evidence-ticket em{color:#231e1e;font:bold italic 12px/1.2 Georgia,serif}.evidence-ticket i{color:#6d6259;font:7px/1.2 monospace;font-style:normal;letter-spacing:.55px}
        .fingerprint-defs{position:absolute;width:0;height:0;overflow:hidden}.fingerprint-print{position:absolute;z-index:1;width:108px;height:130px;opacity:.34;filter:drop-shadow(0 0 1px rgba(100,0,15,.2));pointer-events:none}.fingerprint-print--blood{color:#a50026}.fingerprint-print--dust{color:#e6ded4;opacity:.19;filter:drop-shadow(0 0 2px rgba(255,255,255,.15))}.fingerprint-print--one{left:27%;top:14%;transform:rotate(-17deg) scale(.92)}.fingerprint-print--two{left:58%;top:25%;transform:rotate(12deg) scale(.78)}.fingerprint-print--three{right:30%;top:40%;transform:rotate(-8deg) scale(1.1)}.fingerprint-print--four{left:18%;top:55%;transform:rotate(22deg) scale(.7)}.fingerprint-print--five{left:48%;top:65%;transform:rotate(-13deg) scale(.96)}.fingerprint-print--six{right:36%;top:76%;transform:rotate(15deg) scale(.84)}.fingerprint-print--seven{left:34%;top:85%;transform:rotate(-24deg) scale(.72)}.fingerprint-print--eight{right:19%;top:21%;transform:rotate(19deg) scale(.63)}
        .mivaledor-ad{padding:10px;border-top:5px solid #e76d4f;background:#fff9ed;color:#302821;box-shadow:inset 0 0 0 1px #ead9c8,0 1px 3px rgba(42,30,23,.14)}.mivaledor-ad .ad-label{color:#6b6257;border-color:#e4d2bf;font-size:9px;font-weight:bold;letter-spacing:1px}.mivaledor-art{display:block;overflow:hidden;margin:9px 0 8px;background:#e9c9a7;border:1px solid #d5b795;box-shadow:0 2px 4px rgba(50,35,20,.19)}.mivaledor-art img{display:block;width:100%;height:142px;object-fit:cover;object-position:center 22%}.mivaledor-kicker{color:#b64831;font:bold 8px/1.25 monospace;letter-spacing:1px}.mivaledor-ad h2{margin:3px 0 6px!important;color:#422d26;font:bold 18px/1.05 Georgia,serif}.mivaledor-ad p{font-size:10px;line-height:1.4;margin:0 0 8px}.mivaledor-cta{display:block;margin:7px 0 5px;padding:8px 9px;background:#e66e4d;border:1px solid #ad4831;color:#fff;text-align:center;font:bold 11px/1.2 Arial,sans-serif}.mivaledor-cta:hover{background:#c9563d;color:#fff;text-decoration:none}.mivaledor-secondary{display:flex;justify-content:center;gap:9px;flex-wrap:wrap;font-size:9px;font-weight:bold}.mivaledor-secondary a{color:#765246;text-decoration:underline}.mivaledor-credit{margin-top:7px;color:#817568;font:8px/1.3 Arial,sans-serif}
        .bauble-buster-ad{position:relative;isolation:isolate;overflow:hidden;display:flex;flex-direction:column;min-height:740px;padding:12px 11px 14px!important;border:1px solid #526749!important;border-top:5px solid #c8423f!important;background:radial-gradient(ellipse at 50% 18%,rgba(232,195,93,.24),transparent 38%),linear-gradient(165deg,#10231b,#1c3428 52%,#101a16);color:#f7f0d8;box-shadow:0 4px 18px rgba(15,32,21,.34)}.bauble-buster-ad:before{position:absolute;z-index:0;top:0;left:0;right:0;height:8px;background:repeating-linear-gradient(90deg,#d44b45 0 7px,#e8bd59 7px 14px,#598f68 14px 21px,#d44b45 21px 28px);content:""}.bauble-buster-ad>*{position:relative;z-index:1}.bauble-buster-ad .ad-label{margin-top:3px;color:#c7d5bd;border-color:rgba(211,223,195,.25);font-size:9px;font-weight:bold;letter-spacing:1px}.bauble-mark{display:grid;justify-items:center;gap:7px;margin:15px 0 13px;text-align:center}.bauble-mark small{color:#e5c775;font:8px/1.35 monospace;letter-spacing:1px}.bauble-mark strong{color:#fff8db;font:900 35px/.82 "Arial Black",Arial,sans-serif;letter-spacing:1px;text-shadow:2px 3px 0 #ad393d,4px 6px 0 rgba(0,0,0,.35)}.bauble-mark span{color:#f2d8a1;font:bold 7px/1.3 monospace;letter-spacing:.65px}.bauble-art{position:relative;display:block;height:215px;overflow:hidden;border:1px solid #a9a06b;background:#0b120e;box-shadow:0 5px 12px rgba(0,0,0,.42)}.bauble-art img{display:block;width:100%;height:100%;object-fit:cover;image-rendering:auto}.bauble-art:after{position:absolute;inset:42% 0 0;background:linear-gradient(0deg,rgba(8,18,12,.94),transparent);content:""}.bauble-art span{position:absolute;z-index:1;right:7px;bottom:7px;left:7px;padding:6px 4px;border:1px solid rgba(246,216,136,.6);background:rgba(16,34,24,.84);color:#fff2c5;font:bold 8px/1.2 monospace;letter-spacing:.6px;text-align:center}.bauble-headline{margin:15px 0 7px!important;color:#ffe6a6!important;font:bold 20px/1.05 Georgia,serif;text-align:center}.bauble-copy{margin:0 2px 13px!important;color:#e4e8d6;font:11px/1.48 Arial,sans-serif;text-align:center}.bauble-details{display:grid;gap:7px;margin:2px 0 13px}.bauble-details span{padding:7px 8px;border:1px solid rgba(236,211,139,.32);background:rgba(255,255,255,.045);color:#e9dcae;font:bold 8px/1.2 monospace;letter-spacing:1px;text-align:center}.bauble-cta{display:grid;place-items:center;min-height:42px;margin:8px 0 10px;padding:9px 7px;border:1px solid #a9c9a5;background:linear-gradient(135deg,#285b43,#1d4937);color:#f1ffe9!important;font:900 11px/1.2 Arial,sans-serif;letter-spacing:.4px;text-align:center;text-decoration:none!important;box-shadow:0 4px 12px rgba(0,0,0,.3)}.bauble-cta:hover{filter:brightness(1.15);transform:translateY(-1px)}.bauble-donation-banner{display:grid;gap:6px;margin-top:auto;padding:10px 8px;border:1px solid #e4c86f;background:linear-gradient(145deg,#f3d878,#e9b84c 52%,#d78b36);box-shadow:0 3px 9px rgba(0,0,0,.35);color:#251c12;text-align:center}.bauble-donation-banner>span{font:bold 7px/1.3 monospace;letter-spacing:.55px}.bauble-donation-banner>a{display:grid;place-items:center;min-height:40px;border:1px solid #8c3329;background:linear-gradient(135deg,#b74538,#842a2a);color:#fff8e5!important;font:900 17px/1 Arial,sans-serif;letter-spacing:1px;text-decoration:none!important;box-shadow:0 2px 4px rgba(66,27,17,.3)}.bauble-donation-banner>a:hover{filter:brightness(1.12);transform:translateY(-1px)}.bauble-donation-banner small{font:bold 8px/1.3 Arial,sans-serif}.bauble-foot{margin:8px 0 0!important;color:#b7c4ae;font:7px/1.45 monospace;letter-spacing:.5px;text-align:center}.meta-footer-link{color:#596b4e;text-decoration:underline;opacity:.72}.meta-footer-link:hover{opacity:1}
        .fan-art-sidebar{order:100;padding:12px 10px!important;border-top:4px solid #7a527d!important;background:linear-gradient(150deg,#fbf7fc,#eee7f1);color:#3b3040}.fan-art-sidebar h2{margin:0 0 7px;color:#45354a;font:bold 15px/1.15 Georgia,serif}.fan-art-sidebar>p{margin:0 0 9px;color:#65596a;font-size:10px;line-height:1.4}.fan-art-sidebar-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:5px}.fan-art-sidebar-thumb{position:relative;display:block;aspect-ratio:1/1;overflow:hidden;border:1px solid #9b849f;background:#201727;box-shadow:0 2px 5px rgba(27,14,35,.2)}.fan-art-sidebar-thumb:last-child{grid-column:1/-1;justify-self:center;width:calc((100% - 5px)/2)}.fan-art-sidebar-thumb img{display:block;width:100%;height:100%;object-fit:cover;object-position:center;transform:scale(1.22);transition:transform .2s ease}.fan-art-sidebar-thumb:nth-child(2) img{object-position:50% 42%;transform:scale(1.28)}.fan-art-sidebar-thumb:nth-child(3) img{object-position:50% 35%;transform:scale(1.2)}.fan-art-sidebar-thumb:hover img,.fan-art-sidebar-thumb:focus-visible img{transform:scale(1.42)}.fan-art-sidebar-thumb span{position:absolute;right:3px;bottom:3px;left:3px;padding:4px 2px;background:rgba(18,12,22,.78);color:#fff;font:bold 6px/1.2 monospace;letter-spacing:.4px;text-align:center}.fan-art-sidebar-more{display:block;margin-top:8px;color:#593f63;font-size:10px;font-weight:bold;text-align:center;text-decoration:underline}.right .fan-art-sidebar{grid-column:1/-1}
        .right .vampire-ad{order:4}.right .fan-art-sidebar{order:5}.right .bauble-buster-ad{order:6}.right .mivaledor-ad{order:7}.right .hexlands-ad{order:8}
        .right .bauble-buster-ad{min-height:0;padding:11px!important}.right .bauble-mark{margin:9px 0 10px}.right .bauble-mark strong{font-size:29px}.right .bauble-art{height:132px}.right .bauble-headline{margin:11px 0 6px!important;font-size:17px;text-align:left}.right .bauble-copy{text-align:left}.right .bauble-details{grid-template-columns:repeat(3,minmax(0,1fr));gap:4px;margin:2px 0 9px}.right .bauble-details span{padding:6px 2px;font-size:6px;letter-spacing:.45px}.right .bauble-cta{min-height:36px;margin:6px 0 8px;font-size:10px}.right .bauble-donation-banner{margin-top:0;padding:8px 6px}.right .bauble-donation-banner>a{min-height:34px;font-size:11px}.right .bauble-donation-banner small{font-size:7px}
        .hexlands-ad{position:relative;isolation:isolate;overflow:hidden;min-height:0;padding:11px!important;border:1px solid #33445d!important;border-top:5px solid #70c8da!important;background:radial-gradient(ellipse at 50% 14%,rgba(65,171,193,.22),transparent 38%),linear-gradient(160deg,#0b1424,#17243b 58%,#0c1220);color:#eef5ff;box-shadow:0 5px 18px rgba(7,15,27,.4)}.hexlands-ad:before{position:absolute;inset:0;z-index:-1;background-image:linear-gradient(30deg,rgba(106,160,196,.07) 12%,transparent 12.5%,transparent 87%,rgba(106,160,196,.07) 87.5%,rgba(106,160,196,.07)),linear-gradient(150deg,rgba(106,160,196,.07) 12%,transparent 12.5%,transparent 87%,rgba(106,160,196,.07) 87.5%,rgba(106,160,196,.07)),linear-gradient(30deg,rgba(106,160,196,.07) 12%,transparent 12.5%,transparent 87%,rgba(106,160,196,.07) 87.5%,rgba(106,160,196,.07));background-size:29px 50px;background-position:0 0,0 0,14px 25px;content:""}.hexlands-ad>*{position:relative;z-index:1}.hexlands-ad .ad-label{color:#a9cbd6;border-color:rgba(176,214,224,.24);font-size:8px;letter-spacing:1px}.hexlands-brand{display:grid;justify-items:center;gap:5px;margin:12px 0 10px;text-align:center}.hexlands-brand small{color:#9fc9d9;font:8px/1.25 monospace;letter-spacing:1.2px}.hexlands-brand h2{margin:0!important;color:#f2fbff;font:900 29px/.98 "Arial Black",Arial,sans-serif;letter-spacing:2px;text-shadow:0 2px 0 #476986,0 5px 18px rgba(63,190,214,.38)}.hexlands-brand span{color:#d8c98a;font:bold 7px/1.3 monospace;letter-spacing:.8px}.hexlands-art{position:relative;display:block;overflow:hidden;aspect-ratio:347/500;border:1px solid #668b9c;background:#07101a;box-shadow:0 5px 14px rgba(0,0,0,.42)}.hexlands-art img{display:block;width:100%;height:100%;object-fit:cover}.hexlands-art:after{position:absolute;inset:64% 0 0;background:linear-gradient(0deg,rgba(5,11,19,.92),transparent);content:""}.hexlands-art span{position:absolute;z-index:1;right:5px;bottom:6px;left:5px;color:#ecf7fa;font:bold 7px/1.25 monospace;letter-spacing:.75px;text-align:center}.hexlands-route{display:flex;align-items:center;justify-content:center;gap:5px;margin:10px 0 8px}.hexlands-route b{padding:4px 6px;border:1px solid #83b5c2;background:rgba(51,113,133,.28);color:#effaff;font:bold 7px/1 monospace;letter-spacing:.4px}.hexlands-route b:first-child{border-color:#d07e83;background:rgba(153,47,68,.33)}.hexlands-route i{width:12px;height:12px;flex:0 0 12px;border:1px solid #86bcca;background:#1c4557;clip-path:polygon(25% 0,75% 0,100% 50%,75% 100%,25% 100%,0 50%)}.hexlands-route i:nth-of-type(2){background:#4c8d94}.hexlands-route i:nth-of-type(3){background:#8ab3a6}.hexlands-ad>p{margin:0 1px 10px;color:#dce8f0;font:10px/1.43 Arial,sans-serif;text-align:center}.hexlands-cta{display:grid;place-items:center;min-height:38px;padding:8px 6px;border:1px solid #8acdd2;background:linear-gradient(135deg,#276b7b,#25485f);color:#f2ffff!important;font:900 9px/1.2 Arial,sans-serif;letter-spacing:.35px;text-align:center;text-decoration:none!important;box-shadow:0 3px 9px rgba(0,0,0,.3)}.hexlands-cta:hover{filter:brightness(1.15);transform:translateY(-1px)}.hexlands-foot{margin:8px 0 0;color:#99adba;font:6px/1.3 monospace;letter-spacing:.45px;text-align:center}
        @media(max-width:700px){.evidence-ticket{min-height:70px;padding:7px 8px;gap:6px}.evidence-ticket>b{flex-basis:27px;width:27px;height:27px;font-size:10px}.evidence-ticket small{font-size:6px}.evidence-ticket em{font-size:10px}.evidence-ticket i{font-size:6px}.fingerprint-print{width:82px;height:100px}.mivaledor-art img{height:125px}}
        @media(max-width:900px){.bauble-buster-ad{min-height:0}}
        @media(max-width:620px){.right .bauble-buster-ad,.right .mivaledor-ad,.right .hexlands-ad{grid-column:1/-1}.bauble-art{height:240px}}

    </style>
</head>
<body>
<div class="night-evidence">
    <span class="blood-splatter blood-splatter--one" aria-hidden="true"></span>
    <span class="blood-splatter blood-splatter--two" aria-hidden="true"></span>
    <span class="blood-splatter blood-splatter--three" aria-hidden="true"></span>
    <span class="blood-splatter blood-splatter--four" aria-hidden="true"></span>
    <span class="blood-splatter blood-splatter--five" aria-hidden="true"></span>
    <span class="blood-splatter blood-splatter--six" aria-hidden="true"></span>
    <span class="blood-splatter blood-splatter--seven" aria-hidden="true"></span>
    <span class="blood-splatter blood-splatter--eight" aria-hidden="true"></span>
    <svg class="fingerprint-defs" aria-hidden="true" focusable="false"><symbol id="fingerprint-ridge" viewBox="0 0 100 120"><g fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round"><path d="M50 8C27 8 11 26 11 52c0 29 14 58 39 58s39-29 39-58C89 26 73 8 50 8Z"/><path d="M50 16c-19 0-31 15-31 36 0 24 11 49 31 49s31-25 31-49c0-21-12-36-31-36Z"/><path d="M50 24c-14 0-23 11-23 29 0 19 8 39 23 39s23-20 23-39c0-18-9-29-23-29Z"/><path d="M50 32c-9 0-15 8-15 21 0 15 5 31 15 31s15-16 15-31c0-13-6-21-15-21Z"/><path d="M50 40c-5 0-8 5-8 13 0 10 3 20 8 20s8-10 8-20c0-8-3-13-8-13Z"/><path d="M17 46c-1 18 5 39 16 51M83 46c1 18-5 39-16 51"/><path d="M29 18c6-5 13-7 21-7m21 7c-6-5-13-7-21-7"/><path d="M43 53c0-5 3-8 7-8s7 3 7 8m-14 4c1 7 3 11 7 11s6-4 7-11"/></g></symbol></svg>
    <svg class="fingerprint-print fingerprint-print--blood fingerprint-print--one" viewBox="0 0 100 120" aria-hidden="true"><use href="#fingerprint-ridge"/></svg>
    <svg class="fingerprint-print fingerprint-print--blood fingerprint-print--two" viewBox="0 0 100 120" aria-hidden="true"><use href="#fingerprint-ridge"/></svg>
    <svg class="fingerprint-print fingerprint-print--blood fingerprint-print--three" viewBox="0 0 100 120" aria-hidden="true"><use href="#fingerprint-ridge"/></svg>
    <svg class="fingerprint-print fingerprint-print--blood fingerprint-print--four" viewBox="0 0 100 120" aria-hidden="true"><use href="#fingerprint-ridge"/></svg>
    <svg class="fingerprint-print fingerprint-print--blood fingerprint-print--five" viewBox="0 0 100 120" aria-hidden="true"><use href="#fingerprint-ridge"/></svg>
    <svg class="fingerprint-print fingerprint-print--blood fingerprint-print--six" viewBox="0 0 100 120" aria-hidden="true"><use href="#fingerprint-ridge"/></svg>
    <svg class="fingerprint-print fingerprint-print--dust fingerprint-print--seven" viewBox="0 0 100 120" aria-hidden="true"><use href="#fingerprint-ridge"/></svg>
    <svg class="fingerprint-print fingerprint-print--dust fingerprint-print--eight" viewBox="0 0 100 120" aria-hidden="true"><use href="#fingerprint-ridge"/></svg>
    <nav class="evidence-nav" aria-label="Atajos y fichas de evidencia">
        <div class="evidence-section-links">
            <a href="?vista=chismes#feed-top">La Chisma</a>
            <a href="?vista=sibelleaks#feed-top">Sibelleaks</a>
            <a href="?vista=horoscopos#feed-top">Horroróscopos</a>
        </div>
        <?php if ($evidenceStops): ?>
            <div class="evidence-case-links">
                <?php foreach ($evidenceStops as $index => $stop): ?>
                    <a class="evidence-ticket" href="#<?= h($stop['id']) ?>"><b><?= h(sprintf('%02d', $index + 1)) ?></b><span><small><?= h($stop['label']) ?></small><em><?= h($stop['title']) ?></em><i>REGISTRO · CIUDAD MONSTRUO</i></span></a>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    </nav>
</div>
<header class="topbar">
    <div class="topbar-inner">
        <a class="brand-mark" href="?vista=muro" aria-label="Inicio">f</a>
        <div class="brand-name"><a class="brand-subtitle" href="?vista=muro" aria-label="el feis de doña sibe">el <strong>feis</strong> de doña sibe</a></div>
        <form class="search" method="get" action="index.php"><input type="hidden" name="vista" value="<?= h($view) ?>"><input type="search" name="q" value="<?= h($query) ?>" placeholder="Buscar en el feis…" aria-label="Buscar"><button type="submit" aria-label="Buscar">⌕</button></form>
        <nav class="top-links" aria-label="Cuenta"><a class="mini-name" href="?vista=muro"><span class="tiny-face tiny-face--sibella" aria-hidden="true"><img src="<?= h(PROFILE_SIBELLA_PHOTO) ?>" alt=""></span>Sibe</a><a href="?vista=muro">Inicio</a><a href="?vista=informacion">⌂</a></nav>
    </div>
</header>
<main class="shell">
    <section class="cover" aria-label="Página El Feis de Doña Sibe">
        <div class="cover-art"><div class="cover-caption"><span class="cover-title">CIUDAD MONSTRUO</span><span class="cover-subtitle">Nueve millones de habitantes.<br>Mil no están vivos.</span></div></div>
        <div class="profile-row">
            <div class="avatar avatar--sibella"><span class="avatar-backdrop" aria-hidden="true"></span><img src="<?= h(PROFILE_SIBELLA_PHOTO) ?>" alt="Sibella en Radio Pasillo, con cascos y micrófono"></div>
            <div class="profile-title"><h1>el <b>feis</b> de doña sibe</h1><p>Desengaño 21 · Ciudad Monstruo · Doña Sibella</p></div>
            <div class="page-actions"><button class="fb-button" data-follow>＋ Seguir página</button><button class="fb-button" data-share>Compartir</button></div>
        </div>
    </section>
    <nav class="tabs" aria-label="Secciones de la página">
        <?php foreach ($views as $key => $label): ?><a class="<?= $view === $key ? 'active' : '' ?>" href="?vista=<?= h($key) ?>"><?= h($label) ?></a><?php endforeach; ?>
    </nav>

    <div class="columns">
        <aside class="left">
            <section class="box intro"><h2 class="intro-title"><span class="online-dot"></span> Doña Sibella</h2><p>Sibella abre el micrófono y cuenta lo que oyó; Vicenta coteja la hora y guarda la copia; Concha pide el folio y el nombre de quien firmó. Tres voces sostienen una sola cuenta. Si el comunicado salió antes que la llamada, mándennos el audio completo.</p><p class="muted">Radio Pasillo recoge primero lo que se dice en el edificio. Después contrastamos capturas, mensajes y registros de la ciudad.</p></section>
            <section class="box side-links"><h2>Secciones</h2>
                <a href="?vista=muro"><svg class="section-icon" viewBox="0 0 18 18" aria-hidden="true"><rect x="2.5" y="2.5" width="13" height="13" rx="1.5"></rect><path d="M5 6h8M5 8.8h8M5 11.6h5"></path></svg><span>Muro</span></a>
                <a href="?vista=chismes"><svg class="section-icon" viewBox="0 0 18 18" aria-hidden="true"><path d="M2.5 3.5h9v6h-5l-3 2v-2h-1z"></path><path d="M8 7.5h7v6l-2.5-1.5H9"></path></svg><span>La Chisma</span></a>
                <a href="?vista=sibelleaks"><svg class="section-icon" viewBox="0 0 18 18" aria-hidden="true"><path d="M9 2.5C7 5.2 5 7.6 5 9.8a4 4 0 0 0 8 0C13 7.6 11 5.2 9 2.5Z"></path><path d="M7 10.4c.3 1 1 1.6 2 1.8"></path></svg><span>Sibelleaks</span></a>
                <a href="?vista=horoscopos"><svg class="section-icon" viewBox="0 0 18 18" aria-hidden="true"><path d="m9 2.3 1.6 4.1 4.1 1.6-4.1 1.6L9 13.7l-1.6-4.1-4.1-1.6 4.1-1.6L9 2.3Z"></path><path d="m14.4 11.9.6 1.5 1.5.6-1.5.6-.6 1.5-.6-1.5-1.5-.6 1.5-.6.6-1.5Z"></path></svg><span>Horroróscopos</span></a>
                <a href="?vista=informacion"><svg class="section-icon" viewBox="0 0 18 18" aria-hidden="true"><circle cx="9" cy="9" r="6.5"></circle><path d="M9 8v4M9 5.4h.01"></path></svg><span>Información</span></a>
            </section>
            <section class="box"><h2>Personas que siguen la señal</h2><p style="font-size:21px;margin:0;color:#3b5998">♙ <b>2.418</b></p><p class="muted">vecinas y vecinos</p></section>


        </aside>

        <section class="center">
            <?php if (!$databaseAvailable): ?><div class="empty-state database-alert" role="alert">La señal del archivo se interrumpió. Las publicaciones volverán cuando se restablezca la conexión.</div><?php endif; ?>
            <?php if ($view === 'horoscopos'): ?>
                <div class="feed-heading" id="feed-top"><h2>Horroróscopos de hoy</h2><span>Señales del día</span></div>
                <?php if (!$horoscopes): ?><div class="empty-state">Todavía no hay Horroróscopos publicados.</div><?php else: ?>
                    <div class="horoscope-grid"><?php foreach ($horoscopes as $sign): $horoscopeVoice = (string) ($sign['voz'] ?? 'Vicenta'); ?><article class="sign-card"><h3><?= h($sign['simbolo'] ?? '✦') ?> &nbsp; <?= h($sign['signo'] ?? 'Signo') ?></h3><p><?= h($sign['texto'] ?? '') ?></p><div class="sign-date">Del <?= h($sign['periodo'] ?? '') ?></div><div class="sign-byline"><img src="<?= h(radio_avatar($horoscopeVoice)) ?>" alt=""><span><?= h($horoscopeVoice) ?></span></div></article><?php endforeach; ?></div>
                <?php endif; ?>
            <?php elseif ($view === 'informacion'): ?>
                <div class="feed-heading" id="feed-top"><h2>El hilo de Ciudad Monstruo</h2><span>Registros y voces vecinales</span></div>
                <article class="post info-opening">
                    <div class="info-kicker">BITÁCORA VECINAL · 25 DE OCTUBRE · CONCHA</div>
                    <h2>La noche que el reloj perdió seis minutos</h2>
                    <p>El clip llegó al grupo a las 03:07: un motor sobre el Periférico, el portón golpeando dos veces y música desde un edificio que debía estar vacío. En el siguiente corte, el mismo coche vuelve sin conductor. Antes del amanecer borraron la cuenta. Quedaron tres copias y una diferencia imposible de archivar: 03:07 en una, 03:13 en otra. Yo no cierro el expediente con un comunicado.</p>
                </article>
                <article class="post info-chapter">
                    <figure class="info-photo"><img src="https://images.unsplash.com/photo-1792793707918-29d118508b42?auto=format&fit=crop&w=1400&h=900&q=85" alt="Edificio de departamentos con algunas ventanas encendidas de noche" loading="lazy"><figcaption><b>01 · CIUDAD MONSTRUO</b><span>ventanas encendidas después del último tren</span></figcaption></figure>
                    <div class="info-copy"><div class="info-kicker">HILO 01 · INSTAGRAM / TIKTOK · SIBELLA</div><h3>El edificio que seguía despierto</h3><p>La historia marcaba Insurgentes Sur. En el reflejo de una ventana se alcanzaban a ver las luces de un pasillo encendiéndose piso por piso, aunque la cuenta juraba que el edificio estaba vacío. Sibella guardó la captura antes de que borraran el perfil; otra vecina reconoció el motor que pasa al final del video. La ubicación desapareció del post, pero quedó en la copia.</p><p class="info-source">Rastros: historia archivada, geolocalización y audio de motor.</p></div>
                </article>
                <article class="post info-chapter info-chapter--reverse">
                    <figure class="info-photo"><img src="https://images.unsplash.com/photo-1768289010873-b13cbe0dea4c?auto=format&fit=crop&w=1400&h=900&q=85" alt="Escalera antigua que desciende hacia un nivel oscuro" loading="lazy"><figcaption><b>02 · LÍNEA 7</b><span>terminal · acceso de mantenimiento</span></figcaption></figure>
                    <div class="info-copy"><div class="info-kicker">HILO 02 · WHATSAPP / TELEGRAM · VICENTA</div><h3>La puerta bajo la estación</h3><p>El plano de mantenimiento termina cuarenta y cinco metros bajo la terminal. La fotografía vecinal sigue hasta una puerta de latón sin número, con la chapa recién cambiada y humedad en el marco. Ese tramo no aparece en la hoja de obra. El mensaje desapareció del grupo; alcancé a guardar la miniatura con su hora.</p><p class="info-source">Rastros: plano de mantenimiento y captura del grupo vecinal.</p></div>
                </article>
                <article class="post info-chapter">
                    <figure class="info-photo"><img src="https://images.unsplash.com/photo-1712095314547-31ab72fdc1b9?auto=format&fit=crop&w=1400&h=900&q=85" alt="Cámara de vigilancia montada sobre la fachada de un edificio" loading="lazy"><figcaption><b>03 · CAM 07</b><span>copia vecinal · 03:07:14</span></figcaption></figure>
                    <div class="info-copy"><div class="info-kicker">HILO 03 · C5 / ARCHIVO COMPARTIDO · CONCHA</div><h3>El segundo que falta</h3><p>Tres copias muestran la silueta a las 03:07:14; la del C5 pega un brinco hasta las 03:13. ¿El reloj se equivocó seis minutos de golpe? Primero lo señalaron en Telegram y luego lo compararon cuadro por cuadro en Reels. No me pidan confiar en un original que nadie enseña.</p><p class="info-source">Rastros: exportación C5, comparación de fotogramas, Reels.</p></div>
                </article>
                <article class="post info-chapter info-chapter--reverse">
                    <figure class="info-photo info-photo--engineer"><img src="https://images.squarespace-cdn.com/content/v1/672e6be1e903a33b0a8c49da/1731095526113-XEBAYZM8LM5EM4L02ZAC/hhdesignstudio_modern_artsy_office_with_back_of_woman_working_o_469afa0e-03e7-44d2-8f94-a7f6fb798fed.png" alt="Ingeniera de cabello rubio trabajando frente a una computadora, vista desde atrás y sin mostrar el rostro" loading="lazy"><figcaption><b>04 · PERFIL ADMINISTRADOR</b><span>Ana Sofi · última conexión: 03:07</span></figcaption></figure>
                    <div class="info-copy"><div class="info-kicker">HILO 04 · FEIS / METADATOS · VICENTA</div><h3>La página que ordena los fragmentos</h3><p>A las 03:07, Ana Sofi seguía frente a la pantalla. La ingeniera senior de <button type="button" class="meta-easter-egg-link" data-meta-egg aria-label="Abrir el capítulo Meta-Veneno"><strong>Meta</strong>-Veneno</button> reunió las capturas de tránsito, los mensajes del edificio y el audio de la terminal en una sola bitácora; cada archivo conservó su hora y procedencia. Al comparar la copia del C5 con la que circuló por WhatsApp apareció un hueco de seis minutos. Al amanecer corrigieron el aviso. Yo guardé la primera versión.</p><p class="info-source">Rastros: capturas de tránsito, mensajes vecinales, audio de la terminal y dos versiones del aviso.</p></div>
                </article>
                <article class="post info-chapter info-chapter--radio">
                    <figure class="info-photo info-photo--pasillo"><img src="fanart/foto_supernenas_mics.webp" alt="Sibella, Vicenta y Concha en la cabina de Radio Pasillo, las tres con cascos frente a sus micrófonos" loading="lazy"><figcaption><b>05 · RADIO PASILLO / DESENGAÑO 21</b><span>las Supernenas del edificio · tres voces, una señal</span></figcaption></figure>
                    <div class="info-copy"><div class="info-kicker">HILO 05 · ANTECEDENTE / NOTAS DE VOZ · RADIO PASILLO</div><h3>La frecuencia de Desengaño 21</h3><p>En el edificio nos dicen las Supernenas de Radio Pasillo. El nombre nos queda grande; el trabajo, no: Sibella se pone los cascos, abre el micrófono y cuenta lo que oyó; Vicenta coteja cada hora y guarda la copia; yo pregunto quién firmó la orden y por qué. Así empezó la señal: primero de una cocina a la otra, después en los chats y, al final, en cada pantalla del barrio. No tenemos poderes: tenemos memoria, vecinas conectadas y ninguna paciencia para que cierren el caso sin responder.</p><p class="info-source">Rastros: audios vecinales, horarios de transmisión y mensajes entre departamentos.</p></div>
                </article>
                <section class="post fan-art-ack" aria-labelledby="fan-art-title">
                    <div class="fan-art-intro"><h3 id="fan-art-title">Arte del pasillo</h3><p>A quienes dibujan y comparten a Sibella, Vicenta y Concha: gracias por su arte y por hacer que la señal de Radio Pasillo llegue más lejos que Desengaño 21. Cada dibujo le da otra vida a Doña Sibella.</p></div>
                    <div class="fan-art-grid">
                        <figure class="fan-art-piece"><img src="fanart/31a4510cf8cd03f0c6167828e2a35968.jpg" alt="Ilustración de fans con las tres voces de Doña Sibella retratadas juntas sobre fondo oscuro" loading="lazy" decoding="async"><figcaption>FAN ART · TRES VOCES, UNA SEÑAL</figcaption></figure>
                        <figure class="fan-art-piece"><img src="fanart/651591233_17956280619072808_5443433012585644034_n.jpg" alt="Dibujo violeta de Sibella, Vicenta y Concha al micrófono en Radio Pasillo" loading="lazy" decoding="async"><figcaption>FAN ART · RADIO PASILLO</figcaption></figure>
                        <figure class="fan-art-piece"><img src="fanart/849772960_18633275065061051_6498815190905351126_n.jpg" alt="Ilustración de fans de las tres locutoras asomadas juntas a una ventana" loading="lazy" decoding="async"><figcaption>FAN ART · DESDE DESENGAÑO 21</figcaption></figure>
                    </div>
                </section>
                <article class="post info-chapter info-chapter--reverse">
                    <figure class="info-photo"><img src="https://images.unsplash.com/photo-1764664035176-8e92ff4f128e?auto=format&fit=crop&w=1400&h=900&q=85" alt="Cámara, micrófono y monitor preparados para registrar una conversación" loading="lazy"><figcaption><b>06 · ÚLTIMA VERSIÓN</b><span>archivo sin remitente</span></figcaption></figure>
                    <div class="info-copy"><div class="info-kicker">HILO 06 · ALERTA / COMUNICADO · CONCHA</div><h3>La explicación llegó después</h3><p>Primero dijeron mantenimiento; luego, falla eléctrica; después pidieron no compartir videos sin contexto. ¡Contexto es lo que sobra! Los folios nocturnos de Lyconsa Premium siguen en la ruta del depósito, justo cuando ya cerró la ventanilla. A ver quién viene a poner su firma debajo de eso.</p><p class="info-source">Rastros: tres comunicados, un registro de ruta, una hora repetida.</p></div>
                </article>
                <article class="post info-ending"><div class="info-kicker">MENSAJE RECIBIDO · 03:07 · SIBELLA</div><p>La última notificación no tenía foto ni nombre de cuenta:</p><blockquote>Revisa detrás del asiento.</blockquote><p>Qué amable el mensaje. La pantalla se apagó y en el vidrio apareció alguien sentado detrás. Esta vez no pienso mirar sola.</p></article>
                <article class="post lyconsa-record" id="lyconsa-premium"><div class="info-kicker">CONCHA · CUENTA ABIERTA</div><h2>Lyconsa Premium</h2><p>En el tablero del depósito, la hora de entrega no cuadra con los turnos publicados. En el anuncio hablan de leche para la familia; en las capturas salen camionetas sin logotipo. No me vayan a cobrar el faltante a mí: que aparezcan los folios y quien los firmó.</p><p class="info-source">Rastros: ruta 07 · folios prioritarios · camionetas sin identificación.</p></article>
            <?php else: ?>
                <div class="feed-heading" id="feed-top"><h2><?= h($pageLabel === 'Muro' ? 'Publicaciones' : $pageLabel) ?></h2><span><?= $displayCount ?> publicación<?= $displayCount === 1 ? '' : 'es' ?></span></div>
                <?php if ($featuredVisible): ?>
                    <article class="post featured-footage" id="story-featured" data-post>
                        <div class="post-top"><img class="mini-avatar mini-avatar--sibella" src="<?= h(radio_avatar('Sibella')) ?>" alt="Sibella al micrófono"><div class="author"><a href="?vista=chismes">Sibella</a></div><span class="post-menu" aria-hidden="true">▼</span></div>
                        <div class="footage-copy"><div class="footage-kicker">REGISTRO VECINAL · CLIP RECUPERADO</div><h2>La noche en que Máscara Maldita entró en El Medusas</h2><p>¡El taxista lo grabó de frente! A las 3:07 baja el enmascarado, se mete al Medusas y el coche se larga. Minutos después, vuelve a pasar vacío. Luego nos piden que creamos que fue “un reflejo”. Ajá.</p></div>
                        <?php if ($gameSrc !== ''): ?>
                            <div class="footage-status"><span>CLIP REENVIADO POR RADIO PASILLO</span><span>25 OCT 2026 · 03:07 A. M.</span></div>
                            <div class="footage-video"><iframe src="<?= h($gameSrc) ?>" title="Registro PICO-8: Máscara Maldita entra en El Medusas" loading="lazy" allow="autoplay; fullscreen; gamepad" allowfullscreen></iframe><div class="camera-osd" aria-hidden="true"><span class="rec"><i></i> REC</span><span>TRÁNSITO · CAM 07</span><span>03:07:14</span></div><div class="camera-signature" aria-hidden="true">ARCHIVO VECINAL / SIN ORIGEN</div></div>
                            <div class="footage-caption">Audio ausente · imagen reenviada 27 veces · fuente sin confirmar</div>
                            <a class="vhs-donation" data-vhs-donation href="https://omael.itch.io/mmm" aria-label="Donar a Máscara Maldita en itch.io: insertar la cinta">
                                <span class="vcr-player" aria-hidden="true"><span class="vcr-player-top"><span>VCR · CINTA 03:07</span><b>PLAY ▸</b></span><span class="vcr-slot"></span><span class="vcr-tape"><span class="vcr-label"><small>EL MEDUSAS · CÁMARA 07</small><b>DONAR</b><small>MÁSCARA MALDITA · ITCH.IO</small></span></span><span class="vcr-door"><b>PLAY · REBOBINADO AUTOMÁTICO</b></span><span class="vcr-controls"><i></i><i></i><i></i><i></i></span></span>
                                <span class="vhs-copy"><strong>APOYA ESTE PROYECTO</strong><span>Máscara Maldita<br>en itch.io ↗</span></span>
                            </a>
                        <?php else: ?>
                            <div class="game-signal">La señal quedó fuera de cuadro.</div>
                        <?php endif; ?>
                        <div class="post-date">Radio Pasillo · registro vecinal reenviado · <span title="Público">◎</span></div>
                        <div class="reactions"><span>👍</span> <b class="like-count">143</b> vecinos comentan</div>
                        <div class="actions"><button type="button" data-like>👍 Me gusta</button><button type="button" data-comment-toggle>Comentar</button><button type="button" data-share>Compartir</button></div>
                        <div class="comments" hidden><div class="neighbor-comment"><b>Vicenta</b> <span>Yo apunté las 03:07; que no me cambien la hora después.</span></div><form class="comment-form"><input type="text" maxlength="180" placeholder="Escribe un comentario…" aria-label="Escribe un comentario"><button type="submit">Comentar</button></form></div>
                    </article>
                <?php endif; ?>
                <?php if ($view === 'muro' && $query === ''): ?>
                    <form class="composer" method="post" action="?vista=muro"><div class="composer-head">Transmitir en Radio Pasillo</div><input type="hidden" name="action" value="radio_report"><input type="hidden" name="csrf_token" value="<?= h($_SESSION['radio_csrf']) ?>"><label class="composer-trap" aria-hidden="true">Sitio web<input name="company_url" tabindex="-1" autocomplete="off"></label><div class="composer-body"><img class="composer-avatar" src="<?= h(RADIO_GROUP_AVATAR_URL) ?>" alt="Retrato de Radio Pasillo"><textarea name="texto" minlength="4" maxlength="280" placeholder="¡Vecinas, manden audio, hora y ubicación!" aria-label="Escribe un reporte vecinal" required></textarea></div><div class="composer-foot"><span class="composer-hint">El reporte queda pendiente hasta que Radio Pasillo lo revise.</span><button type="submit">Enviar para revisión</button></div><?php if ($radioNotice !== ''): ?><p class="composer-notice" role="status"><?= h($radioNotice) ?></p><?php endif; ?></form>
                <?php endif; ?>
                <?php if (!$feed): ?><div class="empty-state"><?= $query !== '' ? 'No encontramos publicaciones con esa búsqueda.' : 'Todavía no hay publicaciones en esta sección.' ?></div><?php else: ?>
                    <?php foreach ($feed as $index => $post): render_post($post, 'story-' . $view . '-' . ($index + 1)); endforeach; ?>
                <?php endif; ?>
            <?php endif; ?>
        </section>

        <aside class="right">
            <section class="box lyconsa-ad"><div class="ad-label">Anuncio</div><div class="lyconsa-brand"><span class="lyconsa-mark" aria-hidden="true"><i></i><i></i></span><span class="lyconsa-wordmark">LYCONSA<small>ABASTO SOCIAL</small></span></div><div class="gov-stripe" aria-hidden="true"><i></i><i></i><i></i></div><div class="lyconsa-ad-layout"><div class="lyconsa-carton" aria-hidden="true"><span class="carton-seal">LYCONSA</span><strong>LECHE</strong><small>ENTERA</small><i>1 L</i></div><div class="lyconsa-ad-copy"><span class="premium-ribbon">PREMIUM</span><h2>De noche también llega.</h2><p>Leche fortificada con vitaminas A y D. Entrega prioritaria para hogares afiliados. Conserva en frío.</p></div></div><a class="lyconsa-cta" href="?vista=informacion#lyconsa-premium">Consultar abasto »</a><div class="lyconsa-regulatory">Programa de Abasto Social · Ruta nocturna 07</div></section>
            <section class="box"><h2>El dato de Doña Sibe</h2><p>En un túnel de la terminal del Metro de Línea 7, cuarenta y cinco metros bajo tierra, una puerta de latón desvencijada esconde la madriguera de Doña Sibe. Adentro, la única luz viene de una Toshiba Toughbook.</p><p class="muted">— Registro de mantenimiento · acceso fuera de plano</p></section>
            <section class="box"><h2>Horroróscopo destacado</h2><?php if (is_array($activeHoroscope)): $featuredVoice = (string) ($activeHoroscope['voz'] ?? 'Vicenta'); ?><p><b><?= h($activeHoroscope['simbolo'] ?? '✦') ?> <?= h($activeHoroscope['signo'] ?? 'Del día') ?></b></p><p><?= h($activeHoroscope['texto'] ?? '') ?></p><div class="sign-byline"><img src="<?= h(radio_avatar($featuredVoice)) ?>" alt=""><span><?= h($featuredVoice) ?></span></div><?php else: ?><p class="muted">Pronto, en los Horroróscopos.</p><?php endif; ?><a href="?vista=horoscopos">Ver todos »</a></section>
            <section class="box vampire-ad"><div class="ad-label">Anuncio · acceso nocturno</div><div class="vampire-mark"><small>OMAEL PRESENTA</small><strong>VAMPIRE</strong><span>VampTinder · citas después del último tren</span></div><div class="vampire-screen"><img src="https://img.itch.zone/aW1nLzI5MTg0NDEuZ2lm/original/%2Fe5Gtc.gif" alt="Pantalla pixel art de Gnomael's Vampire" loading="lazy"><span class="vampire-live"><i></i>EL PRÍNCIPE ESTÁ EN LÍNEA</span><div class="vampire-card-copy"><small>PERFIL DE LA NOCHE · 1.000+ AÑOS</small><strong>El Príncipe</strong><span>A 2 km · busca una eternidad sin preguntas.</span></div></div><h2 class="vampire-headline">¿Harías match con el Príncipe?</h2><p class="vampire-copy">La compañía de la noche está a un desliz. Cada sí y cada no mueve sangre, humanidad, manada y dinero. Mira bien el perfil antes de aceptar el pacto: aquí un match también puede cobrarte la vida.</p><ul class="vampire-signals"><li>SANGRE<b>DESEO</b></li><li>HUMANIDAD<b>QUÍMICA</b></li><li>MANADA<b>LEALTAD</b></li><li>DINERO<b>INTERÉS</b></li></ul><div class="vampire-swipes" aria-hidden="true"><span>← PASO</span><span>♥ MATCH</span></div><a class="vampire-cta" href="https://omael.itch.io/vampire" target="_blank" rel="noopener noreferrer">DONAR Y JUGAR ↗</a><p class="vampire-foot">JUEGO DE CARTAS PICO-8 · PAGA LO QUE QUIERAS<br>Desliza con cuidado: la noche cobra intereses.</p></section>
            <section class="box fan-art-sidebar" aria-labelledby="fan-art-sidebar-title"><h2 id="fan-art-sidebar-title">Gracias por el fan art</h2><p>Gracias por dibujar a Sibella, Vicenta y Concha y hacer que la señal llegue más lejos.</p><div class="fan-art-sidebar-grid"><a class="fan-art-sidebar-thumb" href="?vista=informacion#fan-art-title" aria-label="Ver en Información la ilustración de las tres voces"><img src="fanart/31a4510cf8cd03f0c6167828e2a35968.jpg" alt="Las tres voces de Doña Sibella juntas"><span>LAS TRES</span></a><a class="fan-art-sidebar-thumb" href="?vista=informacion#fan-art-title" aria-label="Ver en Información el fan art de Radio Pasillo"><img src="fanart/651591233_17956280619072808_5443433012585644034_n.jpg" alt="Sibella, Vicenta y Concha al micrófono"><span>RADIO PASILLO</span></a><a class="fan-art-sidebar-thumb" href="?vista=informacion#fan-art-title" aria-label="Ver en Información el dibujo de las voces en Desengaño 21"><img src="fanart/849772960_18633275065061051_6498815190905351126_n.jpg" alt="Las tres locutoras desde una ventana de Desengaño 21"><span>DESENGAÑO 21</span></a></div><a class="fan-art-sidebar-more" href="?vista=informacion#fan-art-title">Ver los dibujos y agradecerles »</a></section>
            <?php if ($showBaubleBusterAd): ?>
                <section class="box bauble-buster-ad">
                    <div class="ad-label">Anuncio · juego de temporada</div>
                    <div class="bauble-mark"><small>OMAEL PRESENTA · PICO-8</small><strong>BAUBLE<br>BUSTER</strong><span>EL ÁRBOL NO SE VA A ROMPER SOLO</span></div>
                    <a class="bauble-art" href="https://omael.itch.io/bauble" target="_blank" rel="noopener noreferrer"><img src="https://img.itch.zone/aW1nLzQ4MjQxMjgucG5n/original/JEJioH.png" alt="Bauble Buster: un avioncito, tres gnomos y un árbol de Navidad" loading="lazy"><span>JUGAR EN ITCH.IO ↗</span></a>
                    <h2 class="bauble-headline">¡Que no quede esfera!</h2>
                    <p class="bauble-copy">Pilotea un avioncito de juguete y ayuda a tres gnomos a poner el árbol en su sitio. Arcade navideño de partidas rápidas.</p>
                    <div class="bauble-details"><span>ARCADE</span><span>3 GNOMOS</span><span>PICO-8</span></div>
                    <a class="bauble-cta" href="https://omael.itch.io/bauble" target="_blank" rel="noopener noreferrer">JUGAR EN EL NAVEGADOR ↗</a>
                    <div class="bauble-donation-banner"><span>¿TE GUSTA? APOYA SU DESARROLLO</span><a href="https://omael.itch.io/bauble/donate" target="_blank" rel="noopener noreferrer">APOYAR EL JUEGO ↗</a><small>Aporte libre en itch.io</small></div>
                    <p class="bauble-foot">BAUBLE BUSTER · POR OMAEL</p>
                </section>
            <?php endif; ?>
            <section class="box mivaledor-ad"><div class="ad-label">Anuncio</div><a class="mivaledor-art" href="https://www.mivaledor.com/talleres-y-actividades/7353/" target="_blank" rel="noopener noreferrer"><img src="https://www.mivaledor.com/wp-content/uploads/2017/05/recorrido-JP-1.jpg" alt="Valedores recorren el Centro Histórico y admiran la fachada del Antiguo Palacio del Arzobispado" loading="lazy"></a><div class="mivaledor-kicker">MI VALEDOR · CRÓNICA DE LA CIUDAD</div><h2>Supervivencia en el Centro Histórico</h2><p>Una caminata por Moneda reúne a valedores y al cronista Jorge Pedro Uribe entre murales, edificios antiguos y leyendas que sobreviven en las calles del Centro.</p><p>Una crónica sobre la gente que conoce la ciudad porque la recorre, la trabaja y la cuenta.</p><a class="mivaledor-cta" href="https://www.mivaledor.com/talleres-y-actividades/7353/" target="_blank" rel="noopener noreferrer">Leer la crónica ↗</a><div class="mivaledor-secondary"><a href="https://www.mivaledor.com/category/talleres-y-actividades/" target="_blank" rel="noopener noreferrer">Más historias de la ciudad</a><a href="https://www.mivaledor.com/category/puntosdeventa/" target="_blank" rel="noopener noreferrer">Puntos de venta</a></div><div class="mivaledor-credit">Mi Valedor · Centro Histórico · Moneda</div></section>
            <section class="box hexlands-ad" aria-labelledby="hexlands-title">
                <div class="ad-label">Anuncio · rompecabezas</div>
                <div class="hexlands-brand"><small>OMAEL PRESENTA · PICO-8</small><h2 id="hexlands-title">HEXLANDS</h2><span>ISLAS SEPARADAS. EL RELOJ CORRE.</span></div>
                <a class="hexlands-art" href="https://omael.itch.io/hexlands" target="_blank" rel="noopener noreferrer"><img src="https://img.itch.zone/aW1hZ2UvNTkyNzYzLzM5MjI2NzMuZ2lm/347x500/w6nc2S.gif" alt="Hexlands, un rompecabezas PICO-8 de islas hexagonales" loading="lazy"><span>UN PUENTE. UNA RONDA MÁS.</span></a>
                <div class="hexlands-route" aria-label="Une la isla roja con la isla azul"><b>ROJA</b><i></i><i></i><i></i><b>AZUL</b></div>
                <p>Construye un puente entre las dos islas antes de que se acabe el tiempo. Cada tres rondas, la velocidad aumenta.</p>
                <a class="hexlands-cta" href="https://omael.itch.io/hexlands" target="_blank" rel="noopener noreferrer">CONSIGUE HEXLANDS · DESDE $1 USD ↗</a>
                <div class="hexlands-foot">PUZZLE DE ATAQUE CONTRARRELOJ · ITCH.IO</div>
            </section>
        </aside>
    </div>
    <footer class="footer">Doña Sibella · tres voces, una ciudad · Sibella lo cuenta, Vicenta lo registra, Concha exige el folio · Juego por <a href="https://omael.itch.io/" target="_blank" rel="noopener noreferrer">omael.itch.io</a> · <button type="button" class="meta-easter-egg-link meta-footer-link" data-meta-egg aria-label="Abrir el capítulo Meta-Veneno"><strong>Meta</strong>-Veneno</button></footer>
</main>
<div class="toast hidden" role="status" aria-live="polite"></div>
<dialog class="meta-egg" id="meta-egg" aria-labelledby="meta-egg-title">
    <header class="meta-egg-head"><small>ARCHIVO 04 · ACCESO LOCAL · DOÑA SIBELLA</small><h2 id="meta-egg-title"><strong>Meta</strong>-Veneno</h2><button type="button" data-meta-close aria-label="Cerrar capítulo">×</button></header>
    <div class="meta-egg-body">
        <?php if ($metavenenoParagraphs): foreach ($metavenenoParagraphs as $paragraph): ?><p><?= nl2br(h($paragraph)) ?></p><?php endforeach; else: ?><p>El capítulo no está disponible en este archivo.</p><?php endif; ?>
        <span class="meta-egg-seal">CDMONSTRUO.TXT · CAPÍTULO 04 · REGISTRO RECUPERADO</span>
    </div>
</dialog>
<div class="police-tape" aria-hidden="true">
    <span class="police-tape__line police-tape__line--one">POLICÍA · NO CRUZAR · ESCENA PRESERVADA · EVIDENCIA 07 · POLICÍA · NO CRUZAR · ESCENA PRESERVADA ·</span>
    <span class="police-tape__line police-tape__line--two">CINTA PERIMETRAL · NO TOCAR · REGISTRO 03:07 · CINTA PERIMETRAL · NO TOCAR ·</span>
</div>
<script>
(() => {
    const toast = document.querySelector('.toast');
    let toastTimer;
    const notify = (message) => { toast.textContent = message; toast.classList.remove('hidden'); clearTimeout(toastTimer); toastTimer = setTimeout(() => toast.classList.add('hidden'), 2300); };

    const replaceUnavailablePhoto = (image) => {
        if (!(image instanceof HTMLImageElement) || !image.classList.contains('post-image')) return;
        const frame = image.closest('.post-image-frame');
        if (!frame || frame.dataset.imageFailed === 'yes') return;
        frame.dataset.imageFailed = 'yes';
        const fallback = document.createElement('div');
        fallback.className = 'post-image-fallback';
        fallback.setAttribute('role', 'img');
        fallback.setAttribute('aria-label', image.alt || 'Fotografía de la nota');
        const caption = document.createElement('strong');
        caption.textContent = image.alt || 'Registro visual de la nota';
        const note = document.createElement('span');
        note.textContent = 'La fotografía de esta fuente no respondió. Consulta la nota original.';
        fallback.append(caption, note);
        frame.replaceChildren(fallback);
    };
    document.addEventListener('error', (event) => replaceUnavailablePhoto(event.target), true);
    document.querySelectorAll('.post-image').forEach((image) => {
        if (image.complete && image.naturalWidth === 0) replaceUnavailablePhoto(image);
    });

    const root = document.documentElement;
    const metaEgg = document.getElementById('meta-egg');
    document.addEventListener('click', (event) => {
        const trigger = event.target.closest('[data-meta-egg]');
        if (trigger && metaEgg) {
            event.preventDefault();
            if (!metaEgg.open) metaEgg.showModal();
            return;
        }
        if (event.target.closest('[data-meta-close]') && metaEgg?.open) metaEgg.close();
    });
    metaEgg?.addEventListener('click', (event) => { if (event.target === metaEgg) metaEgg.close(); });
    let atmosphereFrame = 0;
    const updateAtmosphere = () => {
        const scrollable = Math.max(root.scrollHeight, document.body.scrollHeight) - window.innerHeight;
        const progress = scrollable > 0 ? Math.min(1, Math.max(0, window.scrollY / scrollable)) : 0;
        const night = Math.min(1, Math.max(0, (progress - 1 / 3) / (1 / 3)));
        const evidence = progress >= 2 / 3 ? 0.82 + 0.18 * Math.min(1, (progress - 2 / 3) / (1 / 3)) : 0;
        const tape = Math.max(0, Math.min(1, (progress - 0.955) / 0.045));
        root.style.setProperty('--night-percent', `${(night * 100).toFixed(1)}%`);
        root.style.setProperty('--night-progress', night.toFixed(3));
        root.style.setProperty('--blood-alpha', (evidence * 0.82).toFixed(3));
        root.style.setProperty('--tape-opacity', tape.toFixed(3));
        root.style.setProperty('--evidence-opacity', evidence.toFixed(3));
        document.body.classList.toggle('dusk-mode', progress >= 1 / 3 && progress < 2 / 3);
        document.body.classList.toggle('night-mode', progress >= 2 / 3);
        document.body.classList.toggle('final-scene', progress >= 0.955);
        document.querySelector('.night-evidence')?.classList.toggle('evidence-active', progress >= 2 / 3);
    };
    const scheduleAtmosphere = () => {
        if (atmosphereFrame) return;
        atmosphereFrame = window.requestAnimationFrame(() => {
            atmosphereFrame = 0;
            updateAtmosphere();
        });
    };
    window.addEventListener('scroll', scheduleAtmosphere, { passive: true });
    window.addEventListener('resize', scheduleAtmosphere);
    document.addEventListener('load', scheduleAtmosphere, true);
    updateAtmosphere();

    document.addEventListener('click', (event) => {
        const like = event.target.closest('[data-like]');
        const commentToggle = event.target.closest('[data-comment-toggle]');
        const share = event.target.closest('[data-share]');
        const follow = event.target.closest('[data-follow]');
        if (like) {
            const post = like.closest('[data-post]');
            const count = post.querySelector('.like-count');
            const liked = like.dataset.liked === 'yes';
            count.textContent = String(Math.max(0, Number(count.textContent) + (liked ? -1 : 1)));
            like.dataset.liked = liked ? 'no' : 'yes';
            like.textContent = liked ? '👍 Me gusta' : '✓ Te gusta';
        }
        if (commentToggle) {
            const comments = commentToggle.closest('[data-post]').querySelector('.comments');
            comments.hidden = !comments.hidden;
            if (!comments.hidden) comments.querySelector('input').focus();
        }
        if (share) {
            if (navigator.clipboard && navigator.clipboard.writeText) {
                navigator.clipboard.writeText(window.location.href).then(() => notify('Enlace copiado al portapapeles.')).catch(() => notify('Enlace listo para circular.'));
            } else {
                notify('Enlace listo para circular.');
            }
        }
        if (follow) { follow.textContent = follow.dataset.following === 'yes' ? '＋ Seguir página' : '✓ Siguiendo'; follow.dataset.following = follow.dataset.following === 'yes' ? 'no' : 'yes'; }
    });

    document.addEventListener('submit', (event) => {
        const commentForm = event.target.closest('.comment-form');
        if (commentForm) {
            event.preventDefault();
            const input = commentForm.querySelector('input');
            const value = input.value.trim();
            if (!value) return;
            const comment = document.createElement('div');
            comment.className = 'neighbor-comment';
            const name = document.createElement('b'); name.textContent = 'Tú';
            const text = document.createElement('span'); text.textContent = value;
            comment.append(name, text);
            commentForm.before(comment); input.value = '';
        }

    });

    document.querySelectorAll('[data-vhs-donation]').forEach((link) => {
        link.addEventListener('click', (event) => {
            if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || event.button !== 0) return;
            event.preventDefault();
            if (link.classList.contains('is-inserting')) return;
            link.classList.add('is-inserting');
            link.setAttribute('aria-busy', 'true');
            window.setTimeout(() => window.location.assign(link.href), window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 80 : 880);
        });
    });
})();
</script>
</body>
</html>
