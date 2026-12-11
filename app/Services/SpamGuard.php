<?php
declare(strict_types=1);
namespace Feis\Services;

final class SpamGuard
{
    public function __construct(private array $policy) {}
    public function validate(string $nickname, string $email, string $body): ?string
    {
        $len=mb_strlen($body,'UTF-8'); if ($len<2 || $len>(int)$this->policy['max_comment_length']) return 'El comentario debe tener entre 2 y '.(int)$this->policy['max_comment_length'].' caracteres.';
        if (mb_strlen($nickname,'UTF-8')<2 || mb_strlen($nickname,'UTF-8')>60) return 'El apodo debe tener entre 2 y 60 caracteres.';
        if (mb_strlen($email,'UTF-8')>254 || !filter_var($email,FILTER_VALIDATE_EMAIL)) return 'Escribe un correo electrónico válido.';
        if (preg_match('~(?:https?://|www\.|\b[\w.+-]+@[\w.-]+\.[A-Z]{2,}\b|\b(?:[a-z0-9-]+\.)+[a-z]{2,}(?:/[^\s]*)?)~iu',$body)) return 'No se permiten enlaces ni direcciones de correo en comentarios.';
        $repeat=(int)($this->policy['max_repeated_chars']??8); if (preg_match('/(.)\1{'.$repeat.',}/us',$body)) return 'El comentario contiene demasiados caracteres repetidos.';
        foreach (($this->policy['blocked_patterns']??[]) as $pattern) if (@preg_match($pattern,$body)===1) return 'El comentario necesita revisión; modifica el texto e inténtalo de nuevo.';
        return null;
    }
}
