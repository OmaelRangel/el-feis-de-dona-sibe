<?php
declare(strict_types=1);
namespace Feis\Repositories;
use PDO;

final class PostRepository
{
    public function __construct(private PDO $db) {}
    public function page(string $type, ?string $cursor, int $limit): array
    {
        $size=min(50,max(1,$limit));
        $sql = 'SELECT p.id,p.editorial_id,p.date,p.type,p.location,p.headline,p.body,p.source,p.created_at FROM feis_posts p WHERE p.status="published" AND p.type=:type';
        $c=null;
        if ($cursor !== null && $cursor !== '') { $c=json_decode(base64_decode($cursor, true) ?: '', true); if (!is_array($c) || !isset($c['date'],$c['id']) || !preg_match('/^\\d{4}-\\d{2}-\\d{2}$/', (string)$c['date']) || !ctype_digit((string)$c['id'])) throw new \InvalidArgumentException('Cursor inválido.'); $sql .= ' AND (p.date > :cursor_date OR (p.date = :cursor_date2 AND p.id > :cursor_id))'; }
        $sql .= ' ORDER BY p.date ASC,p.id ASC LIMIT :limit';
        $stmt = $this->db->prepare($sql); $stmt->bindValue(':type', $type);
        if ($c) { $stmt->bindValue(':cursor_date', $c['date']); $stmt->bindValue(':cursor_date2', $c['date']); $stmt->bindValue(':cursor_id', (int)$c['id'], PDO::PARAM_INT); }
        $stmt->bindValue(':limit', $size+1, PDO::PARAM_INT); $stmt->execute(); $rows = $stmt->fetchAll(); $more=count($rows)>$size; if ($more) array_pop($rows);
        foreach ($rows as &$row) { $row['comment_count'] = $this->count((int)$row['id']); } unset($row);
        $next=null; if ($more && $rows) { $last=end($rows); $next=base64_encode(json_encode(['date'=>$last['date'],'id'=>(int)$last['id']])); }
        return ['items'=>$rows, 'next_cursor'=>$next, 'has_more'=>$more];
    }
    public function count(int $id): int { $s=$this->db->prepare('SELECT COUNT(*) FROM feis_comments WHERE post_id=? AND status="published"'); $s->execute([$id]); return (int)$s->fetchColumn(); }
    public function publishedExists(int $id): bool { $s=$this->db->prepare('SELECT 1 FROM feis_posts WHERE id=? AND status="published"'); $s->execute([$id]); return (bool)$s->fetchColumn(); }
}
