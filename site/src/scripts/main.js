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

// Code block copy button
document.querySelectorAll('.course-content pre').forEach(pre => {
  const code = pre.textContent;
  const btn = document.createElement('button');
  btn.type = 'button';
  btn.className = 'copy-btn';
  btn.setAttribute('aria-label', 'Copier');
  btn.innerHTML = '<svg aria-hidden="true" focusable="false" viewBox="0 0 16 16" width="16" height="16" fill="currentColor" style="vertical-align: text-bottom;">\n<path d="M0 6.75C0 5.784.784 5 1.75 5h1.5a.75.75 0 0 1 0 1.5h-1.5a.25.25 0 0 0-.25.25v7.5c0 .138.112.25.25.25h7.5a.25.25 0 0 0 .25-.25v-1.5a.75.75 0 0 1 1.5 0v1.5A1.75 1.75 0 0 1 9.25 16h-7.5A1.75 1.75 0 0 1 0 14.25Z"/><path d="M5 1.75C5 .784 5.784 0 6.75 0h7.5C15.216 0 16 .784 16 1.75v7.5A1.75 1.75 0 0 1 14.25 11h-7.5A1.75 1.75 0 0 1 5 9.25Zm1.75-.25a.25.25 0 0 0-.25.25v7.5c0 .138.112.25.25.25h7.5a.25.25 0 0 0 .25-.25v-7.5a.25.25 0 0 0-.25-.25Z"/></svg>';
  const status = document.createElement('span');
  status.className = 'copy-status';
  status.setAttribute('role', 'status');
  let resetStatus;

  btn.addEventListener('click', async () => {
    let message;
    try {
      await navigator.clipboard.writeText(code);
      message = 'Copié !';
    } catch (e) {
      console.error('Clipboard error', e);
      message = 'Échec de la copie';
    }
    clearTimeout(resetStatus);
    status.textContent = message;
    resetStatus = setTimeout(() => { status.textContent = ''; }, 2500);
  });
  pre.append(btn, status);
});
