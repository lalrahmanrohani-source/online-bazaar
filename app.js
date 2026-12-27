(() => {
 const $=id=>document.getElementById(id);
 $('year').textContent=new Date().getFullYear();
 const configured=window.SUPABASE_URL?.startsWith('https://') && window.SUPABASE_ANON_KEY && !window.SUPABASE_ANON_KEY.includes('PASTE_');
 const db=configured&&window.supabase?window.supabase.createClient(window.SUPABASE_URL,window.SUPABASE_ANON_KEY):null;
 let all=[];
 const esc=s=>String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
 function message(t){$('listings').innerHTML=`<p class="muted">${esc(t)}</p>`;}
 async function load(){if(!db){message('د ویب‌سایټ د فعالولو لپاره config.js تنظیم کړئ.');return;}const {data,error}=await db.from('listings').select('*').eq('is_published',true).order('created_at',{ascending:false});if(error){message('د اعلانونو په لوستلو کې ستونزه: '+error.message);return;}all=data||[];render();}
 function render(){const q=$('search').value.trim().toLowerCase(),cat=$('category').value;const rows=all.filter(x=>(!cat||x.category===cat)&&[x.title,x.location,x.category,x.description].some(v=>String(v||'').toLowerCase().includes(q)));$('listings').innerHTML=rows.length?rows.map(x=>`<article class="card"><img src="${esc((x.photos||[])[0]||'https://placehold.co/600x400/eaf2fc/1769d2?text=Online+Bazaar')}" alt="${esc(x.title)}"><div class="cardbody"><h3>${esc(x.title)}</h3><div class="muted">${esc(x.location)} · ${esc(x.category)}</div><div class="price">${esc(x.price||'د بیې لپاره اړیکه ونیسئ')}</div><a class="primary" href="listing.html?id=${encodeURIComponent(x.id)}">تفصیل وګورئ</a></div></article>`).join(''):'<p class="muted">اوس مهال اعلان نشته.</p>';}
 $('search').addEventListener('input',render);$('category').addEventListener('change',render);load();
})();
