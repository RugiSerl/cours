# Site des cours

Le site est construit avec [Astro](https://astro.build) à partir des sources
Typst de `L2/` et `L3/`.

## Commandes

Depuis la racine du dépôt, placez-vous dans `site/` et installez les
dépendances avec `npm ci` avant de lancer le serveur ou la compilation.
Astro est installé localement par cette commande : si `astro` est introuvable,
relancez `npm ci` depuis `site/`.

```sh
cd site
npm ci             # installe les versions du fichier package-lock.json
npm run dev        # serveur local sur http://localhost:4321/cours/
npm run build      # génère le site dans dist/
npm run preview    # prévisualise dist/
```

`npm run dev` et `npm run build` compilent d'abord les cours en HTML
(`scripts/build-content.mjs`), puis Astro assemble les pages.

## Personnalisation

- `src/layouts/BaseLayout.astro` : en-tête, thème, structure commune.
- `src/layouts/CourseLayout.astro` : page d'un cours, sommaire latéral.
- `src/pages/index.astro` : page d'accueil et liste des cours.
- `src/styles/global.css` : tout le style, thèmes clair et sombre.
- `src/scripts/main.js` : bascule du thème et du sommaire.

Les fichiers de `src/generated/` sont recréés à chaque build : ne pas les
modifier à la main.

## Ajouter un cours

Créer un dossier dans `L2/` ou `L3/` avec un fichier `.typ` dedans (comme les
cours existants), puis relancer `npm run build`. Le cours apparaît
automatiquement sur l'accueil.
