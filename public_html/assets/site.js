const btn=document.querySelector('.menu-btn'), menu=document.querySelector('#menu');
btn?.addEventListener('click',()=>{const open=btn.getAttribute('aria-expanded')==='true';btn.setAttribute('aria-expanded',String(!open));menu.classList.toggle('open',!open)});
document.querySelectorAll('[data-photo]').forEach(b=>b.addEventListener('click',()=>{document.querySelector('#main-photo').src=b.dataset.photo;document.querySelectorAll('[data-photo]').forEach(t=>t.setAttribute('aria-pressed',String(t===b)))}));
document.querySelector('#load-widgets')?.addEventListener('click',()=>{const s=document.createElement('script');s.src='https://static.elfsight.com/platform/platform.js';s.async=true;document.head.append(s);document.querySelector('#widget-consent').hidden=true;},{once:true});
