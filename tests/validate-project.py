import json
from pathlib import Path

root = Path(__file__).resolve().parents[1]
fixture = json.loads((root / 'fixtures/news.json').read_text(encoding='utf-8'))
assert fixture['schema_version'] == 1 and fixture['chronology'] == 'ascending'
posts = fixture['posts']
required = {'id','date','type','location','headline','body','source','status'}
assert isinstance(posts, list)
assert all(required <= post.keys() for post in posts)
assert all(posts[i]['date'] <= posts[i+1]['date'] for i in range(len(posts)-1))
assert len({post['id'] for post in posts}) == len(posts)
assert all(post['type'] in {'news','intercept'} for post in posts)
assert all(post['status'] in {'published','draft'} for post in posts)
schema = (root / 'database/schema.sql').read_text(encoding='utf-8').upper()
assert 'DROP TABLE' not in schema and 'TRUNCATE' not in schema
assert 'CREATE TABLE IF NOT EXISTS FEIS_POSTS' in schema
assert 'CREATE TABLE IF NOT EXISTS FEIS_COMMENTS' in schema
assert (root / 'public/api/comment-create.php').exists()
assert (root / 'public/api/posts.php').exists()
print(f'Validación estructural correcta; fixture con {len(posts)} publicaciones.')
