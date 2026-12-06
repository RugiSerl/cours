// Compile chaque cours Typst en HTML puis écrit les fragments utilisés par Astro.
// Lancer avec : npm run content (ou automatiquement avant dev/build).
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { execFileSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));
const repo = path.resolve(here, '../..');
const site = path.resolve(here, '..');
const generated = path.join(site, 'src/generated');

function findSources(dir) {
  if (!fs.existsSync(dir)) return [];
  return fs.readdirSync(dir, { withFileTypes: true }).flatMap((entry) => {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) return findSources(full);
    return entry.name.endsWith('.typ') ? [full] : [];
  });
}

function metadata(source) {
  const block = source.match(/#show:\s*template\.with\(([\s\S]*?)^\)/m)?.[1] ?? '';
  const field = (name) => {
    const match = block.match(new RegExp(`${name}:\\s*(?:"([^"]*)"|\\[([^\\]]*)\\])`));
    return (match?.[1] ?? match?.[2] ?? '').trim();
  };
  return {
    title: field('cours'),
    year: field('annee'),
  };
}

function compile(file, out) {
  try {
    execFileSync(
      'typst',
      ['compile', '--root', repo, '--features', 'html', '--input', 'html=1', '--format', 'html', file, out],
      { stdio: ['ignore', 'pipe', 'pipe'] },
    );
  } catch (error) {
    const details = error.stderr?.toString().trim();
    throw new Error(`Échec de la compilation de ${file}${details ? `\n${details}` : ''}`);
  }
}

const sources = findSources(path.join(repo, 'L2'))
  .concat(findSources(path.join(repo, 'L3')))
  .sort();

if (sources.length === 0) {
  throw new Error('Aucun fichier .typ trouvé dans L2/ ou L3/.');
}

fs.rmSync(generated, { recursive: true, force: true });
fs.mkdirSync(path.join(generated, 'courses'), { recursive: true });

const manifest = [];
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'cours-site-'));

try {
  for (const file of sources) {
    const rel = path.relative(repo, file).split(path.sep).join('/').replace(/\.typ$/, '');
    // Chaque cours vit dans un dossier : l'URL est celle du dossier,
    // ex. L2/s1/automates/automates.typ → L2/s1/automates.
    const slug = path.posix.dirname(rel);
    const id = slug.replaceAll('/', '__');
    const [levelDir, semesterDir] = slug.split('/');
    const out = path.join(tmp, `${id}.html`);

    compile(file, out);
    const html = fs.readFileSync(out, 'utf8');
    const style = html.match(/<style>([\s\S]*?)<\/style>/)?.[1] ?? '';
    let body = html.match(/<body>([\s\S]*)<\/body>/)?.[1] ?? html;
    const toc = (body.match(/<nav role="doc-toc">[\s\S]*?<\/nav>/)?.[0] ?? '')
      .replace('<h2>Table des matières</h2>', '<p class="toc-title">Sommaire</p>');
    body = body.replace(/<nav role="doc-toc">[\s\S]*?<\/nav>/, '');

    const info = metadata(fs.readFileSync(file, 'utf8'));
    const fallback = path.basename(file, '.typ').replaceAll('_', ' ');
    const course = {
      slug,
      title: info.title || fallback.charAt(0).toUpperCase() + fallback.slice(1),
      levelDir,
      semesterDir,
      year: info.year,
      html: body,
      toc,
      typstCss: style,
    };

    fs.writeFileSync(path.join(generated, 'courses', `${id}.json`), JSON.stringify(course));
    manifest.push({
      slug,
      title: course.title,
      levelDir,
      semesterDir,
      year: course.year,
    });
    console.log(`  ✓ ${slug}`);
  }
} finally {
  fs.rmSync(tmp, { recursive: true, force: true });
}

manifest.sort(
  (a, b) =>
    a.levelDir.localeCompare(b.levelDir) ||
    a.semesterDir.localeCompare(b.semesterDir) ||
    a.title.localeCompare(b.title, 'fr'),
);

fs.writeFileSync(path.join(generated, 'manifest.json'), JSON.stringify({ courses: manifest }));
console.log(`\n${manifest.length} cours générés dans ${path.relative(repo, generated)}/`);
