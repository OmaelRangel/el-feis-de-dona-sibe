<?php
declare(strict_types=1);
namespace Feis\Repositories;
use PDO;

final class CommentRepository
{
    public function __construct(private PDO $db) {}
    public function listForPost(int $id, int $limit = 100): array { $s=$this->db->prepare('SELECT id, nickname, body, created_at FROM feis_comments WHERE post_id=? AND status="published" ORDER BY created_at ASC,id ASC LIMIT ?'); $s->bindValue(1,$id,PDO::PARAM_INT); $s->bindValue(2,$limit,PDO::PARAM_INT); $s->execute(); return $s->fetchAll(); }
    public function create(int $postId, string $nickname, string $email, string $body, string $ipHash): int
    {
        $bodyHash=hash('sha256',mb_strtolower(trim($body),'UTF-8'));
        $s=$this->db->prepare('INSERT INTO feis_comments(post_id,nickname,email,body,body_hash,status,ip_hash,created_at) VALUES(?,?,?,?,?,"published",?,UTC_TIMESTAMP())'); $s->execute([$postId,$nickname,$email,$body,$bodyHash,$ipHash]); return (int)$this->db->lastInsertId();
    }
    public function recentByIp(string $hash, int $since): int { $s=$this->db->prepare('SELECT COUNT(*) FROM feis_comments WHERE ip_hash=? AND created_at >= UTC_TIMESTAMP() - INTERVAL ? SECOND'); $s->bindValue(1,$hash); $s->bindValue(2,$since,PDO::PARAM_INT); $s->execute(); return (int)$s->fetchColumn(); }
    public function recentByPost(int $id, int $since): int { $s=$this->db->prepare('SELECT COUNT(*) FROM feis_comments WHERE post_id=? AND created_at >= UTC_TIMESTAMP() - INTERVAL ? SECOND'); $s->bindValue(1,$id,PDO::PARAM_INT); $s->bindValue(2,$since,PDO::PARAM_INT); $s->execute(); return (int)$s->fetchColumn(); }
    public function isDuplicate(int $id, string $body, int $since): bool { $s=$this->db->prepare('SELECT 1 FROM feis_comments WHERE post_id=? AND body_hash=? AND created_at >= UTC_TIMESTAMP() - INTERVAL ? SECOND LIMIT 1'); $s->execute([$id,hash('sha256',mb_strtolower(trim($body),'UTF-8')),$since]); return (bool)$s->fetchColumn(); }
}
