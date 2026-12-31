const btn=document.querySelector('.menu-btn'), menu=document.querySelector('#menu');
btn?.addEventListener('click',()=>{const open=btn.getAttribute('aria-expanded')==='true';btn.setAttribute('aria-expanded',String(!open));menu.classList.toggle('open',!open)});
document.querySelectorAll('[data-photo]').forEach(b=>b.addEventListener('click',()=>{document.querySelector('#main-photo').src=b.dataset.photo;document.querySelectorAll('[data-photo]').forEach(t=>t.setAttribute('aria-pressed',String(t===b)))}));
// Um único carregamento da Elfsight após consentimento explícito.
const widgetButtons = [...document.querySelectorAll('[data-load-widgets]')];
let widgetLoading = false;
widgetButtons.forEach(button => button.addEventListener('click', () => {
    if (widgetLoading) return;
    widgetLoading = true;
    widgetButtons.forEach(b => { b.disabled = true; });
    const statuses = [...document.querySelectorAll('[data-widget-status]')];
    statuses.forEach(s => { s.textContent = 'Carregando conteúdo externo…'; });
    const script = document.createElement('script');
    script.src = 'https://static.elfsight.com/platform/platform.js';
    script.async = true;
    script.addEventListener('load', () => {
        document.querySelectorAll('[data-widget-placeholder]').forEach(p => { p.hidden = true; });
    }, { once: true });
    script.addEventListener('error', () => {
        script.remove();
        widgetLoading = false;
        widgetButtons.forEach(b => { b.disabled = false; });
        statuses.forEach(s => { s.textContent = 'Não foi possível carregar. Tente novamente ou use o link externo.'; });
    }, { once: true });
    document.head.append(script);
}));
