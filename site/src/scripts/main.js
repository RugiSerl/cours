const root = document.documentElement;
const themeButton = document.getElementById('theme-toggle');

if (themeButton) {
  const icon = themeButton.querySelector('span');
  const render = () => {
    const dark = root.dataset.theme === 'dark';
    if (icon) icon.textContent = dark ? '☀' : '☾';
    themeButton.setAttribute('aria-label', dark ? 'Passer au thème clair' : 'Passer au thème sombre');
  };

  render();
  themeButton.addEventListener('click', () => {
    const theme = root.dataset.theme === 'dark' ? 'light' : 'dark';
    localStorage.setItem('theme', theme);
    root.dataset.theme = theme;
    render();
  });
}

const toc = document.querySelector('[data-toc]');
if (toc) {
  const button = toc.querySelector('.toc-toggle');
  const isMobile = () => matchMedia('(max-width: 900px)').matches;
  const setOpen = (open) => {
    toc.classList.toggle('is-open', open);
    button?.setAttribute('aria-expanded', String(open));
  };

  setOpen(!isMobile());
  button?.addEventListener('click', () => setOpen(!toc.classList.contains('is-open')));
  matchMedia('(max-width: 900px)').addEventListener('change', (event) => setOpen(!event.matches));
  toc.querySelectorAll('a').forEach((link) => {
    link.addEventListener('click', () => {
      if (isMobile()) setOpen(false);
    });
  });
}
