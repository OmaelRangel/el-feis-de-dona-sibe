(() => {
  const feed = document.querySelector('#feed');
  const state = document.querySelector('#feed-state');
  const csrf = document.querySelector('meta[name="csrf-token"]')?.content || '';
  const esc = (s) => String(s ?? '').replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));

  async function loadComments(article, panel) {
    if (panel.dataset.loaded) return;
    const list = panel.querySelector('.comment-list'); list.textContent = 'Cargando comentarios…';
    try { const r = await fetch(`/api/comments.php?post_id=${encodeURIComponent(article.dataset.postId)}`, {headers:{Accept:'application/json'}}); const j=await r.json(); if (!r.ok) throw new Error(j.error?.message || 'No se pudieron cargar.');
      list.innerHTML = j.data.items.length ? j.data.items.map(c=>`<div class="comment"><strong>${esc(c.nickname)}</strong><p>${esc(c.body).replace(/\n/g,'<br>')}</p><time>${esc(c.created_at)}</time></div>`).join('') : '<p class="muted">Todavía no hay comentarios.</p>'; panel.dataset.loaded='1';
    } catch(e) { list.textContent=e.message; }
  }
  document.addEventListener('click', async e => {
    const btn=e.target.closest('.comment-toggle'); if (btn) { const panel=btn.closest('.post').querySelector('.comments'); const show=panel.hidden; panel.hidden=!show; btn.setAttribute('aria-expanded',String(show)); if(show) loadComments(btn.closest('.post'),panel); }
  });
  document.addEventListener('submit', async e => {
    const form=e.target.closest('.comment-form'); if(!form)return; e.preventDefault(); const status=form.querySelector('.form-state'); const button=form.querySelector('button'); button.disabled=true; status.textContent='Enviando…';
    const data=Object.fromEntries(new FormData(form)); data.post_id=form.closest('.post').dataset.postId; data.csrf=csrf;
    try { const r=await fetch('/api/comment-create.php',{method:'POST',headers:{'Content-Type':'application/json','Accept':'application/json'},body:JSON.stringify(data)}); const j=await r.json(); if(!r.ok)throw new Error(j.error?.message||'No se pudo enviar.');
      const list=form.closest('.comments').querySelector('.comment-list'); const empty=list.querySelector('.muted'); if(empty) empty.remove(); const node=document.createElement('div'); node.className='comment'; node.innerHTML=`<strong>${esc(j.data.nickname)}</strong><p>${esc(j.data.body).replace(/\n/g,'<br>')}</p><time>${esc(j.data.created_at)}</time>`; list.append(node); form.reset(); form.querySelector('[name=csrf]').value=csrf; status.textContent=j.message; const toggle=form.closest('.post').querySelector('.comment-toggle'); const count=Number(toggle.dataset.count||0)+1; toggle.dataset.count=count; toggle.textContent=`Ver comentarios (${count})`; form.closest('.comments').dataset.loaded='1';
    } catch(err){status.textContent=err.message;} finally{button.disabled=false;}
  });

  if (!feed || !state || !('IntersectionObserver' in window)) return;
  let busy=false; const sentinel=document.createElement('div'); sentinel.className='sentinel'; state.before(sentinel);
  const observer=new IntersectionObserver(async entries=>{ if(!entries.some(x=>x.isIntersecting)||busy||feed.dataset.more!=='1')return; busy=true; state.textContent='Cargando…';
    try { const url=new URL('/api/posts.php',location.origin); url.searchParams.set('type',feed.dataset.type); url.searchParams.set('limit','10'); url.searchParams.set('cursor',feed.dataset.next); const r=await fetch(url,{headers:{Accept:'application/json'}}); const j=await r.json(); if(!r.ok)throw new Error(j.error?.message||'No se pudieron cargar más publicaciones.');
      for(const p of j.data.items) { const temp=document.createElement('div'); temp.innerHTML=postHtml(p); feed.append(temp.firstElementChild); }
      feed.dataset.next=j.data.next_cursor||''; feed.dataset.more=j.data.has_more?'1':'0'; state.textContent=j.data.has_more?'':'No hay más publicaciones.';
    } catch(err){state.textContent=err.message;} finally{busy=false;}
  },{rootMargin:'500px'}); observer.observe(sentinel);
  function postHtml(p){return `<article class="post" data-post-id="${Number(p.id)}"><div class="post-author"><div class="mini-avatar">S</div><div><strong>Doña Sibe</strong><div class="muted">Publicación de página · ${esc(p.date)}</div></div></div><h3>${esc(p.headline)}</h3>${p.location?`<p class="post-meta">${esc(p.location)}</p>`:''}<div class="post-body">${esc(p.body).replace(/\n/g,'<br>')}</div><p class="source">Fuente: ${esc(p.source||'No especificada')}</p><div class="post-actions"><button type="button" class="comment-toggle" aria-expanded="false" data-count="${Number(p.comment_count)}">Ver comentarios (${Number(p.comment_count)})</button></div><div class="comments" hidden><div class="comment-list" aria-live="polite"></div>${formHtml(p.id)}</div></article>`;}
  function formHtml(id){return `<form class="comment-form"><label>Apodo<input name="nickname" maxlength="60" required autocomplete="nickname"></label><label>Correo electrónico <span class="muted">(privado)</span><input name="email" type="email" maxlength="254" required autocomplete="email"></label><label>Comentario<textarea name="body" rows="3" maxlength="2000" required></textarea></label><div class="hp" aria-hidden="true"><label>Dejar vacío<input name="website" tabindex="-1" autocomplete="off"></label></div><input type="hidden" name="csrf" value="${esc(csrf)}"><button class="button" type="submit">Comentar</button><span class="form-state" aria-live="polite"></span></form>`;}
})();
