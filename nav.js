/* ═══════════════════════════════════════════════════
   Compact menu for narrow screens (phones, small windows).
   Adds a ☰ button to the nav that shows/hides the
   .nav-center links. Shared by every page.
   ═══════════════════════════════════════════════════ */
(function () {
  const nav   = document.querySelector('nav');
  const links = nav && nav.querySelector('.nav-center');
  if (!links) return;

  const labels = { es: 'Menú', eu: 'Menua', en: 'Menu' };
  const lang = (document.documentElement.lang || 'es').slice(0, 2);

  const btn = document.createElement('button');
  btn.type = 'button';
  btn.className = 'nav-toggle';
  btn.setAttribute('aria-expanded', 'false');
  btn.setAttribute('aria-label', labels[lang] || labels.es);
  btn.innerHTML = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg>';

  const switcher = nav.querySelector('.lang-switcher');
  nav.insertBefore(btn, switcher || null);

  function setOpen(open) {
    nav.classList.toggle('menu-open', open);
    btn.setAttribute('aria-expanded', String(open));
  }

  btn.addEventListener('click', (e) => {
    e.stopPropagation();
    setOpen(!nav.classList.contains('menu-open'));
  });
  links.addEventListener('click', (e) => {
    if (e.target.closest('a')) setOpen(false);
  });
  document.addEventListener('click', (e) => {
    if (!nav.contains(e.target)) setOpen(false);
  });
  // The language button stops propagation, so listen on it directly.
  if (switcher) switcher.addEventListener('click', () => setOpen(false), true);
  // The board sets <html lang> after load, so keep the label in step with it.
  new MutationObserver(() => {
    const l = (document.documentElement.lang || 'es').slice(0, 2);
    btn.setAttribute('aria-label', labels[l] || labels.es);
  }).observe(document.documentElement, { attributes: true, attributeFilter: ['lang'] });
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') setOpen(false);
  });
})();
