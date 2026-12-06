#import "../../../common/template.typ": *

#show: template.with(
  cours: "Algorithmique",
  auteur: "Raphaël Glet",
  niveau-scolaire: "Licence 3",
  semestre: "Semestre 5",
  annee: "2025-2026",
)

= Introduction

== Motivation
- Généraliser et résoudre des problèmes concrets en problèmes généraux $=>$ modélisation/abstraction.
- Classification des :
  - problèmes (P, NP, NP-complet).
  - méthodes de résolution (diviser pour régner, algos gloutons, programmation dynamique).
- Introduction de :
  - métriques (complexité en temps et en espace).
  - techniques pour démontrer la correction, la terminaison et la complétude des algorithmes.

== Définitions

#def(
  "Heuristique",
)[*Heuristique*: fonction qui permet de savoir quelle prochaine action on va faire (amène du non déterminisme)]

#def(
  "Complexité",
)[*Complexité*: Soit $f(n)$ la durée (resp. l'espace occupé) d'un algorithme en fonction du nombre d'entrée. On note la complexité temporelle (resp. spatiale) de cet algorithme $O(a_n)", avec " exists A in RR, forall n in NN a_n <= A f(n)$.
  Cette complexité peut s'exprimer avec la durée (resp. espace) moyenne ou la durée (resp. espace) du pire cas.]

#def(
  "Classe P",
)[*classe P*: Classe des problèmes pour lesquels il existe un algorithme déterministe #underline[P]olynômial.]

#def(
  "Classe NP",
)[*classe NP*: Classe des problèmes pour lesquels il n'existe pas d'algorithme déterministe polynômial, mais il existe un algorithme #underline[N]on déterministe #underline[P]olynômial. (Il existe souvent un algorithme déterministe non polynômial). Exemple: problème SAT.]

#def("Classe NP-complet")[*classe NP-complet ($subset$ NP)*: Problèmes où on peut "translater" la solution entre eux.]

== Exemples

#th([*Halting problem* "problème de l'arret"])[
  Il n'est pas possible de trouver un algorithme qui décide si un autre programme termine ou non.
]
#underline[Preuve]: On suppose par l'absurde qu'un tel algorithme existe:

On construit l'algorithme suivant
```
fonction f(programme p):
    si termine(p) { while true {}}
    sinon return;
```
Si on applique `f(f)` On a une absurdité !
- *Problème de la correction*: Idem mais pour la correction.
= Modélisation et conception d'algorithmes / programmes
#def(
  "Algorithme",
)[*Algorithme*: Ensemble de règles ou de procédures qu'il faut suivre pour aboutir à un résultat avec un nombre fini d'étapes]

#def(
  "Modèle de données",
)[*Modèle de données*: Ensemble d'éléments, de relations/contraintes, et parfois des éléments particuliers (ex: la liste vide, l'élément neutre, ...)]

Démarche: Analyse fonctionnelle (analyser données/résultats, outils à disposition) $->$ conception (modélisation des données, des opérations autorisées et de la solution du problème) $->$ conception algorithmique $->$ programmation.

On doit ensuite procéder à une *étude* de l'algorithme. On commence par le séparer en composants plus petits, et on étudie selon les critères:
$
  cases(
    "Correction: Preuve, tests",
    "Qualité: Métriques",
    "Efficacité: Complexité"
  )
$

Exemple: Voici plusieurs algorithmes qui font la même chose:
#image("/assets/algo_image.png")
Ces trois algorithmes calculent $sum_(k=0)^n k$

On peut analyser:
- Leur type (récursif, itératif, ...)
- Analyse statique (Ex: preuve, qu'on fait souvent par récurrence) (merci Google: "processus d'examen de la source sans exécution dans le but de détecter des bugs ou d'évaluer la qualité du code")
- Métriques (Complexité, nombre de variables / lignes de code)


= Exprimer un algorithme dans le paradigme impératif
#def("Langage impératif")[*Langage impératif*: Langage à base d'instructions modifiant des emplacements mémoire.]

Un langage opératif possède:
- Un programme (nom, arguments)
- Des sous programmes (fonctions et procédures)
- Constantes, variables
- Expressions:
  - numériques: (), $times div$, $+ -$
  - booléennes (), $<$, $>$, $=$, $!=$, NON, et, OU
- Instructions de base: affectation ($x <- 3$), io
- Structure de contrôle:
  - séquence directe (instruction ou bloc de code)
  - conditions
  - boucles

= Schéma récursif de programme
== plusieurs types de récursivité:
- Récursivité *terminale*: après chaque appel récursif il n'y a plus d'instruction à traiter.
- Récursivité *croisée*: les appels récursifs utilisent des appels intermédiaires à d'autres programmes
- Récursivité *multiple*: la fonction fait plusieurs appels récursifs à elle-même (ex: fibonacci) ou sur plusieurs paramètre

$->$ Exemple de récursivité terminale: l'algorithme d'Euclide

```
def pgcd(entier x, y) {
  si y = 0
    retourner x
  sinon retourner pgcd(y, x modulo y)
}
```
On a bien aucune instruction après les appels récursifs

$->$ Exemple de récursivité *non* terminale: factorielle

```
def factorielle(entier n) {
  si n = 0
    retourner 1
  sinon retourner n * facto(n-1)
}
```
On peut transformer la fonction factorielle en fonction récursive terminale en ajoutant un accumulateur en paramètre :

```
def aux(entier n, a) {
  si n = 0
    retourner A
  sinon retourner aux(n-1, n*a)
}

def factorielle(entier n) {
  retourne aux(n, 1)
}
```
La récursivité terminale est *plus rapide*, mais le compilateur se charge de transformer la fonction en fonction récursivité terminale donc c'est pas forcément important.

$->$ Exemple de récursivité croisée:


```
def est_pair(entier n) {
  si n = 0 retourner vrai
  si n = 1 retourner faux
  sinon retourner est_impair(n-1)
}

def est_impair(entier n) {
  si n = 0 retourner faux
  si n = 1 retourner vrai
  sinon retourner pair(n-1)
}
```
On a donc `est_pair` qui appelle `est_impair` et vice versa.

Optimisation de la suite de fibonacci en utilisant une fonction à mémoire linéaire et un tableau N (pour stocker les résultats)

Concrètement :
```
Tableau[entier][n+1] F <- {1, 1, 0, ..., 0}

entier fibo2(entier n) {
  si F[n] != 0 retourner F[n]
  sinon {
    F[n] <- fibo2(n-1) + fibo2(n-2);
    retourner F[n]
  }
}
```
En général les fonctions récursives sont plus naturelles, et plus formelles que les versions itératives

Certains algorithmes sont plus faciles à implémenter en récursif, comme des énoncés mathématiques, et d'autres algorithmes sont plus simples à implémenter en itératif, notamment les boucles d'Entrée/sortie, d'ordonnancement des tâches.

Le fait qu'on doive utiliser un support de données dans le cas du récursif (comme en programmation dynamique) peut être pénalisant dans les performances du programme récursif.
#rk[

  On peut transformer toute version récursive terminale en version itérative sans pile.
]

== Passage d'une fonction récursive terminale à une fonction itérative

Soit une fonction récursive terminale `frec`:

```
frec(n) {
  si condition_arret {
    retourner res_arret
  } sinon {
    t_res(frec(t_param(n)))
  }
}
```

On peut donc la traduire en :
```
f_iter(n) {
  r <- res_arret
  tant que (condition_arret) {
    r <- t_res(r, n)
    n <- t_param(n)
  }
  retourner r
}
```

== Correction d'une fonction récursive
On fait par récurrence :
- On fait le cas de base avec le dernier appel
- et on suppose la fonction correcte pour des appels de valeur inférieure, et on démontre que la fonction est correcte pour une valeur $n$

On fait la même chose prouver la terminaison.

= Programmes itératifs
#def("Programme itératif")[Un programme est *itératif* s'il utilise au moins une structure itérative]

== Correction d'une fonction itérative
On utilise cette fois-ci un invariant de boucle, qui est une assertion qui est vraie après chaque itération d'une boucle.

Il faut donc montrer :
- Si on n'entre pas dans la boucle, le résultat est vrai (cas de base)
- La correction de la boucle, i.e.
  - Prouver que le nombre d'itérations est fini
  - Prouver l'invariant de boucle (en général par récurrence)

= Tests

Le test est *complémentaire* en raison de son caractère dynamique.

= Types
Les types précisent la nature des constituants d'un programme, et permettent aussi un contrôle de correction du contenu d'un programme.

Il y a deux catégories de types :
- Les types *primitifs*, bool, int, float, ...
- Les types *construits*, à partir d'autres types

Ces types ont des *méthodes* (opérateurs, procédures) qui leur sont associées pour leur manipulation basique. Exemple : les opérateurs arithmétiques.

== Types abstraits
#def("Type abstrait")[Un type abstrait est soit :
  - Un type non prédéfini par le langage qu'on peut construire à partir d'autres types (un struct par exemple)
  - Un type générique prédéfini ayant comme support physique une structure de données complexes (exemple : une liste, un arbre).

  Il est constitué d'un *entête*, une clause *description* et une clause *opération*.]

== Affectation
L'affectation permet d'attribuer une valeur à une variable du même type

#rk[

  dans le cas d'un type abstrait, on peut l'affecter à une *référence* d'une entité de ce type. (comme en C++)

]
(on note une référence à `type` : `&type`)

== Appels

Il existe plusieurs types d'appels :
- Appel par valeur (ou copie) $->$ copie des arguments.
- Appel par référence $->$ les valeurs peuvent être modifiées dans l'appel.
- Appel par adresse $->$ une implémentation de l'appel par référence, en envoyant les adresses des instances, et donc en permettant leur modification.
- Appel par nom $->$ Ces noms peuvent être considérés, après vérification de leur unicité, comme des références.

== Structures de données d'un programme impératif

=== Les structures de données
#def(
  "Structure de données",
)[*Structure de données* : On les appelle aussi les enregistrements. Permet de stocker un nombre fini de champs.]

#def("Cellule")[Une *cellule* est le composant élémentaire d'une structure de donnée (un peu comme une instance)]

=== Les pointeurs
#def(
  "Pointeur",
)[Un *pointeur* est une cellule à deux champs : un contenant le type et l'autre contenant l'adresse de la variable pointée. C'est une représentation possible d'une référence.]

= Abstraction de données et conception de programmes.

Une #underline[abstraction] consiste en une *abstraction de données* et des *méthodes abstraites*.

- *Abstraction de données* : extraction et définition sans réalisation de données à partir de leur nature.
- *Méthode abstraite* : extraction et définition sans réalisation d'une méthode intervenant dans la résolution d'un problème.

== Comment mettre en œuvre une abstraction via un TAD (Type Abstrait de Données) ?
=== Mise en œuvre d'une donnée abstraite
1. On définit par une *spécification* qui caractérise la *donnée abstraite* et ses *primitives* (abstraites).
  - Les variables du type défini devront toutes représenter une instance de la donnée abstraite.
  - Tout algorithme agissant sur la donnée doit utiliser les primitives définies dans le type

2. On réalise notre type dans le langage cible (ALGO ou autre).

Un TAD (*T*\ype *A*\bstrait de *D*\onnées) est composé d'une *entête*, une clause *description* et une clause *opération*.

L'*entête* est composée de :
- Le nom du type.
- Le nom des méthodes primitives.

La clause *description* précise la nature (les caractéristiques) des entités du type.

La clause *opération* contient les spécifications des méthodes abstraites (opérations primitives) autorisées sur les entités du TAD.

Exemple pour une collection :
#align(center)[
  #image("/assets/image-30.png", height: 200pt)
]

Pour un type qui n'est pas une collection :
#align(center)[
  #image("/assets/image-31.png", height: 200pt)
]

=== Mise en œuvre d'une méthode abstraite

1. On définit précisément (sans réalisation) la *méthode* intervenant dans la résolution d'un problème.

2. On construit (réalise) la méthode dans le langage cible (ALGO ou autre).

Une méthode est composée d'un *entête*, son *mode d'utilisation* (PRE), ses *effets* (POST) et les *données modifiées* (MOD)

l'*entête* contient :
- Un nom.
- Le type du résultat.
- Les arguments et leur type.

Le *mode d'utilisation* contient les conditions d'utilisation de la méthode.

La *post condition* précise les *effets* de la méthode, ce qu'elle rend en résultat et/ou l'action qu'elle réalise.

La clause *MOD* précise les arguments modifiés en cours d'exécution.

#rk[
  on ne peut pas avoir de clause vide dans une spécification.
]

== Exemple : le TAD liste chaînée

Un TAD *liste* (chaînée) décrit un support de données constitué de nœuds que l'on peut parcourir *séquentiellement*.

Chaque noeud peut contenir une *information* et un ou deux *chaînages* (simple chaînage avant/simple chaînage arrière/double chaînage).

On appelle le premier noeud la "*tête de liste*" et le dernier noeud "*dernier*".

#rk[
  cette appellation ne change *pas* même en changeant de chaînage. La tête de liste reste la tête de liste !!
]
Illustration d'une liste chaînée avec différents chaînages :
#align(center)[
  #image("/assets/image-32.png", height: 200pt)
]

= Comment évaluer la qualité d'un programme ?
- Qualité générale : métriques du produit
- Adéquations aux spécifications :
  - Techniques de vérification (ou preuve de programme)
  - Technique de test
- Performance :
  - Complexité temporelle/spatiale.
  - Test de charge

= Métriques
On peut mesurer les différentes métriques :
- Nombre de lignes de code (LOC).
- Complexité cyclomatique ou nombre cyclomatique de McCabe (mesure de la complexité structurelle du code basée sur le flot de contrôle du graphe).
- Métriques de Halstead.
- Index de maintenabilité (se calcule à partir des métriques précédentes et permet de décider si des parties du code doivent être réécrites).

#def(
  "Complexité cyclomatique",
)[*Complexité cyclomatique :* nombre de chemins linéairement indépendants dans une fonction, un programme.]

#def(
  "Nombre cyclomatique de McCabe",
)[Soit $G(S, A)$ un graphe de flots de contrôle d'un programme avec $S$ l'ensemble des sommets et $A$ l'ensemble des arêtes (exemple ci-dessous). On définit le *nombre cyclomatique de McCabe*, avec $i$ le nombre d'entrées et $o$ le nombre de sorties :
  $
    v(G) = abs(A) - abs(S) + i + o
  $
]
#align(center)[
  #image("/assets/image-2.png", height: 200pt)
]
Pour le programme ci-dessus, $v(G) = 8-7+1+1 = 3$

= Le `assert` en C

La bibliothèque `assert.h` propose une macro :

#codly-init[
  ```c
  void assert(int expression_bool)
  ```
]
Cette dernière peut être désactivée en définissant la macro `NDEBUG` *avant* l'import de `assert.h`. Exemple :
#codly-init[
  ```c
  #define NDEBUG
  #include <assert.h>
  ```
]

*Remarque :* L'utilisation des `assert` ralentit l'exécution du programme.

= Techniques de test
#def(
  "Test",
)[Le *test* est l'exécution ou l'évaluation d'un système ou d'un composant, par des moyens automatiques ou manuels, pour vérifier qu'il correspond à ses spécifications ou identifier les différences entre les résultats attendus et les résultats obtenus.]

Deux types de tests :

*Test statique* (sans exécution de code) :
- Revues de code.
- Inspections.
- Analyse d'anomalies (e.g. compilation).
- Évaluation symbolique.
- Extreme programming (XP).

*Test dynamique* (exécution du code) :
- Test fonctionnel, basé sur la spécification ou un modèle du programme.
- Test structurel, basé sur le code du programme.
- Test statistique

== Le test dynamique

Le *test dynamique* est composé de 3 étapes :
+ Création du cas de test
  - *cas de test* : donnée de test *et* résultat associé attendu.
+ Exécution du jeu de test
+ L'oracle (comparaison des résultats obtenus avec ceux attendus)

#def(
  "Test dynamique fonctionnel",
)[*Le test dynamique fonctionnel* : On teste les cas limites à partir de la spécification formelle d'un programme.]

=== Le test dynamique structurel

#def(
  "Test dynamique structurel",
)[*Le test dynamique fonctionnel* : On teste les cas limites à partir de la structure du code.]

==== Le test structurel basé sur le flot de contrôle (le plus courant)

+ On construit d'abord le graphe de flot de contrôle du programme
+ On détermine un jeu de test permettant de couvrir certains éléments du graphe :
  - Les sommets (instructions).
  - Les arêtes (branches)
  - les chemins (couverture de tous les chemins du graphe de flot de contrôle)

$->$ Pour les boucles, on parcourt tous les chemins itérant au plus 2 ou 3 fois.



==== Le test structurel basé sur le flot de données

#def(
  "Graphe flot de données",
)[*Graphe flot de données* : graphe de flot de contrôle décoré d'informations sur les définitions et utilisation de variables.]

On ajoute donc les données suivantes à notre flot de contrôle :

#def(
  "Association définition/utilisation",
)[*Association définition/utilisation de variable* : triplet (définition, utilisation, variable) telle qu'il existe un chemin entre la définition et l'utilisation où il n'y a pas d'autre définition de cette même variable.]

#def("p-utilisation")[*p-utilisation* : utilisation de la variable dans un prédicat.]

#def("c-utilisation")[*c-utilisation* : utilisation de la variable dans un calcul, un traitement.]

= Cycle de vie d'un programme

#image("/assets/image-27.png")

== Exemple : le cycle en V
#align(center)[
  #image("/assets/image-28.png", height: 200pt)
]

== Exemple : cycle en spirale
#align(center)[
  #image("/assets/image-29.png", height: 200pt)
]

= Test de programme C avec la bibliothèque Unity

`mon_exemple.h`
#codly-init[
  ```c
  int facto(int n);
  ```
]

`mon_exemple.c`
#codly-init[
  ```c
  #include "mon_exemple.h"
  int facto(int n) {
    if (n>1) return n*facto(n-1);
    else return 1;
  }
  ```
]

`mon_exempleTest.c`
#codly-init[
  ```c
  #include "/usr/include/unity/unity.h"
  #include "../src/mon_exemple.h"
  void mon_test_ok(void) {
    TEST_ASSERT_EQUAL_INT(1, facto(0));
    TEST_ASSERT_EQUAL_INT(1, facto(1));
    TEST_ASSERT_EQUAL_INT(120, facto(5));
  }
  void mon_test_ko(void) {
    TEST_ASSERT_EQUAL_INT(0, facto(-1));
  }
  int main(void) {
    UNITY_BEGIN();
    RUN_TEST(mon_test_ok);
    RUN_TEST(mon_test_ko);
    return UNITY_END();
  }
  ```
]
