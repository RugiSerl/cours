#import "../../../common/template.typ": *

#show: template.with(
  cours: "Java 2",
  auteur: "Raphaël Glet",
  semestre: "S1",
  annee: "2026",
  niveau-scolaire: "L3",
)
#set heading(numbering: "1.")
= Programmation objet avec Java

== Le langage Java

=== Caractéristiques

Java est un langage de programmation orienté objet, typé statiquement, multitâche, portable et adapté au développement d'applications distribuées. Syntaxiquement proche de C, il intègre certains concepts fondamentaux de Smalltalk, d'Ada et de C++. Une fois compilé, un programme Java est supposé fonctionner indifféremment dans n'importe quel environnement d'exécution disposant d'une machine virtuelle (write once, run everywhere).

=== Programme Java

En Java, on code des classes. Une classe porte un nom et correspond dans le cas général à un modèle d'objets. À quelques nuances près, il n'y a pas de code en dehors des classes. Les commentaires sont délimités soit par `//` et par la fin de la ligne, soit par `/*` et par `*/`

```java
class Joueur { // déclaration de la classe Joueur
  /* corps de la classe Joueur... */
}
```

=== Conception et programmation objet

Un programme Java est concrètement un ensemble d'objets qui interagissent. Programmer en Java consiste donc à créer et/ou utiliser des classes qui représentent ces objets. Concevoir un programme Java est l'activité préliminaire qui consiste à identifier, caractériser et assembler les classes utiles.

== Principes de conception objet

=== Objets

*Identité et référence* : Un objet est une capsule de données capable d'interagir avec d'autres objets en échangeant des messages. Un objet a une identité unique qui lui permet d'être référencé par les autres objets et de recevoir ainsi leurs messages.

*Interface* : Un objet est conçu pour savoir comment réagir à la réception d'un ensemble fini de messages. Cet ensemble constitue son interface. Il ne peut pas réagir à d'autres messages

*État et encapsulation* : Les valeurs encapsulées dans un objet à un instant donné de sa vie constituent son état. Parmi elles, on peut trouver des références à d'autres objets. Il est possible de consulter ou de mettre à jour ces valeurs seulement si l'objet a été conçu pour répondre à ces requêtes. Ce principe d'enfouissement des données s'appelle encapsulation.

=== Classes

*Modèle et instances* : Une classe est un modèle d'objets. Ces objets ont tous les mêmes sortes de données (i.e. mêmes types et mêmes noms), et ils ont tous la même interface (i.e. ils réagissent aux mêmes messages). L'opération qui consiste à créer un objet conforme à une classe s'appelle instanciation. Un objet créé par instanciation est une instance de classe.

*Attributs et méthodes* : L'état d'une instance est modélisé dans sa classe par un ensemble d'attributs. L'interface d'une instance est modélisée dans sa classe par un ensemble de méthodes. L'invocation d'une méthode m sur un certain objet o correspond à l'envoi du message m à o (objet receveur). L'exécution de la méthode m correspond alors à la réaction de l'objet o.

=== Héritage

*Principes* : Une classe B peut hériter d'une classe A déjà existante. Dans ce cas, la classe B dispose des attributs et des méthodes de A comme s'ils étaient définis dans B. En complément, la classe B peut introduire de nouveaux attributs et de nouvelles méthodes. Elle peut également au besoin redéfinir tout ou partie des méthodes héritées

*Polymorphisme* : Les instances de B, sous-classe de A, sont de type B, mais aussi de type A. Plus généralement, une instance de B est de type B, mais aussi de tous les types correspondants aux ancêtres de B. Un objet ainsi conforme à plusieurs types est dit polymorphe.

*Principe de substitution de Liskov* : Les propriétés d'un objet de type A doivent également être des propriétés d'un objets de type B sous-classe de A. Par conséquent, un objet de type A peut être remplacé par un objet de type B sans remettre en cause le reste du programme. Ce principe donne tout son intérêt à la programmation orientée objet : sous certaines conditions, _un programme peut être adapté sans qu'il soit nécessaire de modifier son code_.

=== Langage UML

UML est un langage de modélisation qui permet notamment de guider la conception d'un programme en représentant par exemple des objets, des classes, des attributs, des méthodes, des associations, des liens d'héritage ou encore des packages :

#image("/assets/image-93.png")

=== Méthodologie

La conception objet est un art subtil. Il existe des principes généraux à respecter, des erreurs typiques à éviter, et des solutions à des problèmes récurrents (design patterns) à utiliser pour identifier et caractériser les classes utiles au développement d'un programme (cf. chapitre 8 du manuel p. 242). Cependant, aucune règle ne permet de déterminer dans l'absolu les meilleurs choix objectifs de modélisation.

Pour illustrer cette activité de conception, on s'intéresse à un jeu de morpion opposant deux joueurs qui déposent à tour de rôle un pion (croix ou rond) sur une grille carrée (de 3 × 3 cases) jusqu'à ce que l'un d'eux ait aligné 3 pions ou que la grille soit remplie :

#image("/assets/image-94.png")

L'analyse du jeu met en évidence les concepts qui peuvent être modélisés par des classes :
- ```java Joueur``` : représente un joueur par un nom (une chaîne de caractères). Un joueur sait répondre au message ```java joue``` en posant un pion sur une grille selon une certaine stratégie de jeu qui lui est propre. Cette stratégie peut être redéfinie dans des classes dérivées :
- ```java JoueurHumain``` : confie le choix de la case à jouer à un humain via une saisie au clavier
- ```java JoueurNiveau``` : joueur dont le niveau est défini par un entier allant de 0 (très mauvais joueur : joue au hasard) à 4 (joueur presque imbattable)
- ```java JoueurImbattable``` : joueur qui ne perd jamais et ne concède un match nul que lorsqu'il n'est pas possible de gagner
- ```java Grille``` : représente la grille par un tableau. Elle indique si la partie est finie (```java fini```) et si les croix ou les ronds ont gagné (```java xGagne```, ```java oGagne```). Elle fournit le nombre de cases vides (```java nbVides```) et le contenu d'une certaine case (```java getCase```). Enfin, elle tente de poser un pion sur une case à condition qu'elle soit libre (```java pose```).
- ```java Partie``` : fait le lien entre la grille et deux joueurs qui s'affrontent sur cette grille. Elle répond au message ```java demarre``` en demandant aux joueurs de poser leurs pions à tour de rôle sur la grille jusqu'à ce que l'un d'eux gagne ou que la grille soit pleine.

#image("/assets/image-95.png")

Il reste maintenant à développer ce modèle dans un langage de programmation objet : Java pour ce qui nous intéresse, ou tout autre langage objet comme python ou Smalltalk par exemple.

== Classes et objets en Java

=== Types de données

*Catégories de types* : Java comporte deux sortes de types :

- Types primitifs : représentent des données simples généralement désignées par des littéraux
  - les booléens (boolean, littéraux true et false)
  - les caractères (char, e.g. littéraux 'a', '5', '//', '/u0BA3', etc.)
  - les entiers encodés sur 1 octet (```java byte```, sans littéraux), 2 octets (```java short```, sans littéraux), 4 octets (```java int```, e.g. littéraux `27`,`-12`) ou 8 octets (```java long```, littéraux```java int```avec le suﬃxe```java l```, e.g.`27l`)
  - les flottants encodées sur 8 octets (```java double```, e.g. littéraux`-7.8`,`12.`,`7E2`) ou 4 octets (```java float```, littéraux double avec le suﬃxe ```java f```, e.g. `-7.8f`)

- *Classes et assimilés* : représentent des objets généralement créés par l'opérateur ```java new```. Il s'agit concrètement des classes déclarées dans le programme ainsi que des classes déjà disponibles dans l'API, dont les deux suivantes :
  - la classe ```java String``` qui représente les chaînes de caractères, et dont les instances peuvent être désignées directement par des littéraux spécifiques (e.g. "Brigitte")
- la classe sans nom des _tableaux_

*Tableaux* : Un tableau ```java t``` est une séquence de $n$ valeurs désignées par des indices allant de 0 à $n-1$. Le type d'un tableau est défini par le type de ses cases suivi d'une paire de crochets :

```java
char[] ligne; // déclaration d'un tableau de caractères
```

La taille $n$ de ```java t``` est désignée par `t.length`. Elle est fixée à sa création et ne varie pas :

```java
ligne = new char[3]; // création d'un tableau de 3 caractères
int n = ligne.length; // n vaut 3
```
La case d'indice $i$ de ```java t``` est désignée par `t[i]` :
```java
ligne[0] = '.'; // caractère '.' affecté à la première case
```
Un tableau peut être créé et initialisé directement grâce au raccourci suivant :

```java
ligne = new char[]{'.', '.', '.'}; // création et initialisation
```
Autre raccourci utilisable exclusivement à la déclaration d'une variable ou d'un attribut :

```java
char[] ligne = {'.', '.', '.'}; // déclaration, création et initialisation
```

Un tableau à 2 dimensions est un tableau à 1 dimension de tableaux à 1 dimension :

```java
char[][] cases; // tableau à 2 dimensions de caractères (tableau de tableaux de caractères)
```

La création d'un tableau à 2 dimensions nécessite de connaître au minimum le nombre de lignes à allouer. Il est possible de préciser en plus la taille de chaque ligne :

```java
cases = new char[3][];  // tableau de 3 lignes (lignes non créées)
cases = new char[3][3]; // tableau de 3 lignes de 3 cases chacune (i.e. 3 colonnes)
```
Raccourcis de création :
```java
char[][] cases = { {'.','.','.'}, {'.','.','.'} }; // à la déclaration
cases = new char[][] { {'.','.','.'}, {'.','.','.'} }; // hors déclaration
```

=== Classes et instances

Déclarations Quand on déclare une classe, on déclare un type qui porte le nom de la classe. Ce type permet à son tour de déclarer des variables, des paramètres ou des attributs :

```java
class Joueur { ... }  // déclaration de la classe Joueur
Joueur j;             // déclaration de la variable j de type Joueur
```

Par convention, le nom d'une classe commence par une majuscule, et dans le cas général, le nom d'une variable, d'un paramètre ou d'un attribut commence par une minuscule.

*Instanciation* : L'opérateur ```java new``` permet de créer un objet (une instance) à partir d'une classe :

```java
new Joueur() // objet créé à partir de la classe Joueur
```

L'objet obtenu par ```java new``` peut par exemple être affecté à une variable :

```java
j = new Joueur(); // affectation de l'objet créé par new à la variable j
```

Cette affectation est possible car la variable ```java j``` a été déclarée avec le type ```java Joueur``` . La déclaration et l'affectation peuvent être combinées :

```java
Joueur j = new Joueur(); // déclaration et affectation
```
#grid(
  inset: 10pt,
  columns: (65%, 35%),
  [
    #text(attention[
      un objet est manipulé par _référence_. Ce que ```java new``` renvoie, et donc ce qu'une variable typée par une classe contient est une adresse. Affecter le contenu d'une variable à une autre dans ce cas revient à partager le même objet par l'intermédiaire de ces deux variables. L'affectation ne produit jamais de copie.
    ])
  ],
  [
    #image("/assets/image-96.png")
  ],

  [
    *Libération* : Le littéral ```java null``` est une référence spéciale qui ne désigne aucun objet et qui peut être utilisée partout où un objet est attendu. Lorsqu'un objet n'est plus référencé dans le programme en cours d'exécution, le garbage collector le libère. Cette libération est automatique et n'a donc pas à être programmée explicitement.
  ],
  [
    #image("/assets/image-97.png")
  ],
)

=== Attributs et constructeurs

*Déclaration et accès* : Un attribut représente une partie des données encapsulées dans une
instance. On le déclare dans le corps de la classe en indiquant son nom précédé de son type :

```java
class Joueur {
  String nom; // attribut nom, de type String : stocke le nom d'un joueur
}
```

On accède aux attributs d'un objet en utilisant l'opérateur _point_ (.) :

```java
Joueur j = new Joueur();  // déclaration et affectation
j.nom = "Brigitte";       // mise à jour de l'attribut nom de j
```

*Valeurs initiales, attributs constants et constructeurs* : Les attributs disposent de valeurs initiales par défaut qui dépendent de leurs types :
- valeur par défaut de ```java byte```, ```java short```, ```java int```, ```java long```, ```java float```, ```java double``` : 0
- valeur par défaut de boolean : ```java false```
- valeur par défaut de char : ```java '\0'```
- valeur par défaut de n'importe quel type d'objet : ```java null```

```java
class Joueur {
  String nom; // initialement, l'attribut nom vaut null
}
```

La valeur initiale d'un attribut peut être donnée explicitement à sa déclaration.

#exemple[
  ```java
  class Joueur {
    String nom = "Brigitte"; // tous les joueurs s'appellent initialement Brigitte
  }
  ```
]

Un attribut déclaré avec ```java final``` est constant. Sa valeur ne peut pas être modifiée une fois initialisée. Par convention dans ce cas, le nom de l'attribut est tout en majuscules :

```java
class Joueur {
  final String NOM = "Brigitte"; // les joueurs s'appellent définitivement Brigitte
}
```

Pour pouvoir donner des valeurs initiales spécifiques à chaque nouvelle instance, on utilise un _constructeur_. Il s'agit d'une pseudo-méthode :
- qui porte le nom de la classe et ne mentionne pas de type de retour (même pas void)
- qu'on invoque par l'intermédiaire de ```java new``` en fournissant d'éventuels paramètres

```java
class Joueur {
  final String NOM; // nom du joueur
  Joueur(String nom) { // constructeur avec un paramètre
    NOM = nom; // l'attribut NOM prend la valeur fournie
  }
}
```

```java
class Grille {
  char[][] cases; // chaque case est 'X', 'O' ou '.' (case vide)
  int nbcv; // nombre de cases vides
  Grille() { // constructeur sans paramètre
    cases = new char[][] {{'.','.','.'},{'.','.','.'},{'.','.','.'}}; // grille vide
    nbcv = 9; // initialement : 9 cases vides
  }
}
```

```java
Joueur j1 = new Joueur("Brigitte"); // instance dont l'attribut NOM est "Brigitte"
Grille g = new Grille(); // grille dans son état initial (grille vide)
```

*Pseudo-variable ```java this```* : Dans le corps d'un constructeur, la pseudo-variable ```java this``` désigne l'instance en cours de construction. Même quand ce n'est pas nécessaire, il est d'usage d'utiliser ```java this``` pour rendre le code plus lisible :

```java
class Partie {
  Grille grille; // grille du jeu
  Joueur joueurX; // premier joueur (joue les croix)
  Joueur joueurO; // deuxième joueur (joue les ronds)
  Partie(Joueur joueurX, Joueur joueurO) { // constructeur
    this.grille = new Grille(); // this facultatif
    this.joueurX = joueurX; // this nécessaire
    this.joueurO = joueurO; // this nécessaire
  }
}
```

```java
Joueur j1 = new Joueur("Brigitte"); // instance dont l'attribut NOM est "Brigitte"
Joueur j2 = new Joueur("Albert"); // instance dont l'attribut NOM est "Albert"
Partie p = new Partie (j1, j2); // j1 (X) et j2 (O) sont engagés dans la partie p
```

*Surcharge et appel de constructeur* : Une classe peut comporter plusieurs constructeurs s'ils diffèrent en nombre et/ou en types de paramètres. Un constructeur peut en invoquer un autre en le désignant par this. Cette invocation ne peut apparaître que sur la première ligne :

```java
class Partie { /* ... */
  Partie(Joueur joueurX, Joueur joueurO) { ... }  // 1er constructeur

  Partie(String nomJX, String nomJO) {            // 2ème constructeur
    this(new Joueur(nomJX), new Joueur(nomJO));   // invocation du 1er constructeur
  }
}
```

```java
Partie p = new Partie ("Brigitte", "Albert"); // invocation du 2ème constructeur
```

=== Expressions et instructions

Le corps d'un constructeur ou d'une méthode comporte des instructions qui peuvent elles-mêmes comporter (ou être réduites à) des expressions. Aux instructions élémentaires comme la déclaration ou l'affectation qui s'enchaînent en séquence s'ajoutent les structures de contrôle qui modifient cet enchaînement : les itérations, les conditionnelles et les appels de fonctions.

*Expressions et opérateurs* : Une expression est une combinaison de littéraux, de variables, d'appels de fonctions et d'opérateurs dont les plus courants sont résumés ici :

#table(
  columns: 3,
  stroke: 0.4pt,
  [*opérateurs*], [*types des opérandes*], [*résultat*],
  `!, &&, ||`, ```java boolean```, [```java boolean``` : opérateurs logiques],
  `(?:)`, [```java boolean```, type ```java t```], [```java t``` : opérateur conditionnel],
  `+, -, *, /, %`, "nombres", "nombre : opérateurs arithmétiques usuels",
  `+`, ```java String```, [```java String``` : concaténation de chaînes de caractères],
  `<, <=, >, >=`, [nombres ou ```java char```], [```java boolean``` : opérateurs de comparaison],
  `==, !=`, "valeurs ou références", [```java boolean``` : test d'égalité et de différence],
  `++, --`, "variables numériques", "nombre : incrémentation / décrémentation de variable",
  `=, +=, -=, *=, /=`, [variable et type ```java t```], [```java t``` : affectation et raccourcis d'affectations],
  `( t ) ⋅ `, "valeurs ou références", [```java t``` : coercition explicite de type (_cast_)],
)

*Instructions élémentaires* : La déclaration d'une variable consiste à indiquer son nom et son type dans un bloc délimité par des accolades. Si ce bloc correspond au corps d'une classe, il s'agit d'un attribut. Dans tous les autres cas, il s'agit d'une variable locale. Contrairement à un attribut, une variable locale doit être initialisée explicitement avant d'être utilisée :

```java
int a, b = 8, c, d = 4; // déclaration de 4 variables dont 2 sont initialisées
int y = a; // ERREUR : a, valeur initiale de y, n'a pas été elle-même initialisée !
```

L'affectation à une variable $x$ de type $t$ consiste à mettre dans $x$ une valeur de type $t$ :

```java
int x = 15, y;  // variables x et y de type int
y = x % 2;      // affectation à y de la valeur de x % 2 (type int)
```

*Itérations* : La boucle while répète l'exécution d'un bloc de code tant qu'une condition (l'invariant de boucle) est vraie. Ses variantes sont la boucle ```java do``` ... ```java while``` dont le corps est toujours exécuté au moins une fois, la boucle for qui intègre des clauses d'initialisation et de mise à jour d'un compteur, et la boucle _for each_ dédiée au parcours séquentiel en lecture seule des éléments d'une collection ou d'un tableau :

```java
while (i < 0) { /* code exécuté tant que i < 0 */ } // condition de sortie : i >= 0
```

```java
do { i = /* saisie */; } while (i < 0); // on recommence la saisie tant que i négatif
```

```java
for (int i = 0; i < 10; i++) { /* code exécuté 10 fois */ }
```

```java
char[] tab = {'x', 'f', 'a'};
for (char c : tab) { /* code exécuté 3 fois avec c valant 'x', 'f' et 'a' */ }
```

*Conditionnelles* : La conditionnelle simple utilise un booléen pour exécuter une portion de code (clause alors) ou une autre (clause sinon optionnelle). Le switch utilise un entier, un caractère ou une chaîne de caractères pour sélectionner une portion de code à exécuter :
```java
if (a < 0) { a = b; } else { a = c; }
```

#grid(
  inset: 3pt,
  columns: (1fr, 1fr),
  ```java
  char[][] cases = ...;
  boolean vide;
  switch (cases[i][j]) {
    case 'X': vide = false; break;
    case 'O': vide = false; break;
    default: vide = true;
  }
  ```,
  ```java
  char[][] cases = ...;
  boolean vide;
  switch (cases[i][j]) {
    case 'X':
    case 'O': vide = false; break;
    default: vide = true;
  }
  ```,
)

*Appel et retour de fonction* : L'appel de fonction consiste à invoquer une portion de code identifiée par une signature. L'exécution de la fonction prend fin grâce à l'instruction ```java return``` :

```java
int valeurAbsolue (int n) { // déclaration de fonction
  if (n < 0) n = -n;
  return n; // renvoi du résultat
}
```

```java
int i = valeurAbsolue(-5); // appel de la fonction
```

=== Méthodes d'instances

*Déclaration et invocation* : Une méthode représente un message qu'une instance de la classe saura recevoir. On la déclare à la manière d'une fonction dans le corps de la classe :

```java
class Grille {
  // attributs et constructeurs...
  boolean vide(int i, int j) { // indique si la case de coordonnées (i,j) est vide
    /* corps de la méthode ... */
  }
}
```

On invoque une méthode sur _un objet_ en utilisant l'opérateur _point_ (.) :

```java
Grille g = new Grille();
boolean b = g.vide(0,1); // indique si la 2ème case de la 1ère ligne est vide (true)
```

Cet appel correspond bien un message envoyé à un objet. Le message est ```java vide(0,1)``` et l'objet qui le reçoit est ```java g``` (objet à gauche du point) : « _g, est-ce que ta case d'indice (0,1) est vide ?_ ». Cet objet receveur réagit en fournissant la réponse true : « _oui, cette case est vide_ ».

*Receveur* : Programmer le corps d'une méthode revient à programmer la réponse au message. Dans le corps de la méthode, le receveur est désignée par ```java this``` :

```java
class Grille { /* ... */
  boolean vide(int i, int j) { // indique si la case de coordonnées (i,j) est vide
    return this.cases[i][j] == '.';
  }
}
```

*Surcharge et nombre variable de paramètres* : Une classe peut comporter plusieurs méthodes de même nom à condition qu’elles diffèrent en nombre et/ou en type de paramètres. Ces méthodes sont dites surchargées. Par ailleurs, une méthode peut compor ter un nombre variable de paramètres, rassemblés dans un tableau désigné par 3 points dans l’entête :

```java
class Grille { /* ... */
  boolean vide(int i, int j) { // indique si la case de coordonnées (i,j) est vide
  return this.cases[i][j] == ’.’;
  }
  boolean vide(int i) { // surcharge de vide : indique si toute le ligne i est vide
    boolean vide = true;
    for (int j=0; vide && j<3; j++) // parcours des cases tant qu’elles sont vides
      vide = this.vide(i,j); // appel de la première version (message envoyé à soi)
    return vide;
  }
  boolean vide(int... c) { // surcharge de vide : indique si les cases dont les
    // coordonnées sont fournies sont toutes vides
    int i, j; boolean vide = true;
    for (i=0, j=1; vide && j<c.length; i+=2, j+=2)
    vide = this.vide(i,j); // appel de la première version
    return vide;
  }
}
```

```java
Grille g = new Grille();
boolean b;
b = g.vide(0,1);          // 1ère version : test de la case (0,1)
b = g.vide(0);            // 2ème version : test de la ligne 0
b = g.vide(0,1,2,2);      // 3ème version : test des cases (0,1) et (2,2)
b = g.vide(0,0,1,1,2,2);  // 3ème version : test des cases (0,0), (1,1) et (2,2)
```

=== Membres statiques

*Attribut statique* : Chaque instance dispose de sa propre version des attributs de la classe sauf s’ils sont déclarés statiques. Dans ce cas, ils sont communs à toutes les instances de la classe. Ils sont partagés par toutes ces instances :

```java
class Joueur {
  final String NOM, ID; // attributs d’instances : nom et identifiant du joueur
  static int nextId = 1; // attribut statique : suffixe d’ID de la prochaine instance

  Joueur(String nom) { // constructeur
    this.NOM = nom;
    this.ID = nom + (nextId++); // attribut statique lu et mis à jour
  }
}
```

```java
Joueur j1 = new Joueur("Brigitte"); // j1.ID : "Brigitte1" ; nextId : 2
Joueur j2 = new Joueur("Brigitte"); // j2.ID : "Brigitte2" ; nextId : 3
```

*Méthode statique* : Une méthode statique est une sorte de fonction utilitaire de la classe. Elle ne correspond pas à un message envoyé à une instance de la classe :
- elle n’est donc pas invoquée sur un objet
- elle n’a donc pas de receveur : ```java this``` n’existe pas dans son corps
- elle ne peut donc accéder qu’aux seuls membres eux-mêmes statiques de la classe

Dans l’exemple suivant, la méthode ```java adversaires``` est naturellement statique car elle n’a aucun besoin d’accéder aux membres non statiques de la classe (pas de ```java this```, même implicite) :

```java
class Joueur { /* ... */
  static boolean adversaires (Joueur j1, Joueur j2, Partie p) {
    // indique si j1 et j2 jouent l’un contre l’autre dans la partie p
    return p.joueurX == j1 && p.joueurO == j2 || p.joueurO == j1 && p.joueurX == j2;
  }
}
```

*Accès aux membres statiques* : On accède à un membre statique en utilisant l’opérateur _point_ directement sur le nom de la classe qui le définit (donc pas de receveur !) :

```java
Joueur j1 = /* ... */ ;
Joueur j2 = /* ... */ ;
Partie p  = /* ... */ ;
int nexid = Joueur.nextId;                  // accès à l’attribut statique nextId
boolean b = Joueur.adversaires(j1, j2, p);  // invocation de la méthode adversaires
```

=== Classes dérivées

*Héritage* : La clause ```java extends``` dans l’entête d’une classe permet d’indiquer le nom d’une classe héritée (une seule : héritage simple en Java). Une classe qui en hérite d’une autre dispose _de facto_ de tous ses membres. Elle peut en introduire de nouveaux :

#grid(
  columns: (30%, 70%),
  column-gutter: 10pt,
  ```java
  class Joueur {
    final String NOM;
  }
  ```,
  ```java
  class JoueurNiveau extends Joueur {
    int niveau; // nouvel attribut (vaut 0, 1, 2, 3 ou 4)
  }
  ```,
)

*Constructeurs* : Une classe dérivée comporte obligatoirement au moins un constructeur. La première ligne de ce (ou ces) constructeur(s) est obligatoirement un appel direct par ```java this``` ou indirect par super à l’un des constructeurs de la classe héritée :

#grid(
  columns: (30%, 70%),
  column-gutter: 10pt,
  ```java
  class Joueur {
    Joueur(String nom) {
      this.NOM = nom;
    }
  }
  ```,
  ```java
  class JoueurNiveau extends Joueur {
    JoueurNiveau(String nom, int n) {
      super(nom);// appel du constructeur de Joueur
      this.niveau = (n<0 ? 0 : n>4 ? 4 : n);
    }
    JoueurNiveau(String nom) { this(nom, 2); }
  }
  ```,
)

Si une classe dérivée ne comporte aucun constructeur, alors un constructeur sans paramètre est implicitement ajouté dans la classe. De même, si la première ligne d’un constructeur d’une classe dérivée n’est ni un appel à this ni un appel à super , alors un appel à super sans paramètres est implicitement ajouté en première ligne. Dans les deux cas, la classe héritée doit alors obligatoirement disposer d’un constructeur sans paramètre :
#grid(
  columns: (30%, 70%),
  column-gutter: 10pt,
  ```java
  class Joueur {
    Joueur(String nom) {
      this.NOM = nom;
    }
  }
  ```,
  ```java
  class JoueurNiveau extends Joueur {} // ERREUR
  // Implicitement :
  class JoueurNiveau extends Joueur {
    JoueurNiveau() {
      super(); // ERREUR : pas de constructeur Joueur()
    }
  }
  ```,
)

*Redéfinition* : Une classe peut définir une méthode de même signature qu’une méthode héritée :
- cette méthode _redéfinit_ la méthode héritée
- il est d’usage de l’annoter avec ```java @Override```
- il est possible d’invoquer la version initiale via ```java super```

```java
class Joueur { /* attributs, constructeurs... */
  void joue(Grille g, char p) { // pose p au hasard sur une case de g
    if (!g.fini()) { // il y a au moins une case libre
      int numCase = (int) (Math.random()
      nbVide()); // indice
      boolean fini = false;
      for (int i = 0; !fini && i < 3; i++)
        for (int j = 0; !fini && j < 3; j++)
          if (g.getCase(i, j) == ’.’) // case libre
            if (fini = numCase-- == 0) g.posePion(p, i, j); // indice atteint
    }
  }
}

class JoueurNiveau extends Joueur { /* attributs, constructeurs... */
  @Override
  void joue(Grille g, char p) { // redéfinition : pose p différemment
    boolean pionPose = false; // indique si le pion a été posé
  /*
  - on essaye de poser le pion de manière stratégique en fonction du niveau
  - si on y arrive, pionPose passe à true
  */
    if (!pionPose) // on n’a toujours pas pu poser de pion
      super.joue(g, p); // pose au hasard : appel à la version initiale
  }
}
```

*Polymorphisme* : Les objets sont typés par la classe dont ils sont instance, ainsi que par _toutes les classes héritées_ par cette même classe. Ainsi dans l’exemple suivant, une variable de type ```java Joueur``` peut stocker la référence d’une instance de ```java JoueurNiveau```, puisque cette instance a également le type ```java Joueur``` :

```java
Joueur j1, J2;
j1 = new Joueur("Brigitte"); // instance de Joueur dans variable Joueur : OK
j2 = new JoueurNiveau("Albert"); // instance de JoueurNiveau dans variable Joueur : OK
```
L’opérateur ```java instanceof``` permet de vérifier qu’un objet a en particulier un certain type :
```java
boolean test1 = j1 instanceof JoueurNiveau; // false
boolean test2 = j2 instanceof JoueurNiveau; // true
```

C’est la classe dont le receveur d’une certaine méthode est instance qui détermine la version de cette méthode à exécuter (_liaison dynamique_) :

```java
Partie p = new Partie (j1, j2); // j1 et j2 sont engagés dans une partie
j1.joue(p.grille, 'X'); // c’est la méthode joue de Joueur qui est exécutée
j2.joue(p.grille, 'O'); // c’est la méthode joue de JoueurNiveau qui est exécutée
```
=== Encapsulation, packages et visibilité

*Principe d’encapsulation* : En principe, on ne doit interagir avec un objet que par l’intermédiaire de ses méthodes afin de garantir les propriétés fondamentales suivantes :
- les contraintes d’intégrité sur les attributs sont respectées (_e.g._ l’attribut ```java nbcv``` de la classe ```java Grille``` est toujours égal au nombre de cases vides dans l’attribut ```java cases```)
- la modification des attributs d'une classe n’impacte pas le reste du programme (_e.g._ tableau cases remplacé par des listes de cases occupées par les croix et par les ronds)

Si l’accès à un attribut est nécessaire (ou à un élément de cet attribut s’il s’agit d’un tableau), il doit être rendu possible par des méthodes nommées accesseurs (_getters_) et mutateurs (_setters_). Un accesseur fournit la valeur d’un attribut. Un mutateur met à jour cette valeur :

```java
class Grille {
  char[][] cases; // état de la grille
  int nbcv; // nombre de cases vides
  int nbVide () { return this.nbcv; } // accesseur de nbcv
  char getCase (int i, int j) { return this.cases[i][j]; } // accesseur d’une case
  boolean posePion (char p, int i, int j) { // mutateur d’une case
    if (p!=’X’ && p!=’O’ || this.cases[i][j]!=’.’) return false; // pose impossible
    this.cases[i][j] = p; // pion posé en (i,j)
    this.nbcv--; // conséquence : mise à jour de nbcv
    return true; // pose du pion faite
  }
}
```

Les accesseurs et les mutateurs permettent de respecter l’encapsulation mais ils n’interdisent pas l’accès direct aux attributs. Pour le faire, il faut définir les bons niveaux de _visibilité_ des membres des classes, ainsi que des classes elles-mêmes au sein de leurs _packages_.

*Package* : Un package est une structure qui porte un nom et qui regroupe notamment des classes. Il rend relatif le nom des classes et il limite leur visibilité. Les classes déclarées dans un fichier dont la première ligne est la directive ```java package p``` appartiennent par définition au package `p`. Sans cette directive, elles appartiennent au package anonyme (à éviter). Par défaut, les membres d’un package ne sont accessibles qu’aux autres membres de ce package. Ils sont rendus accessibles de l’extérieur s’ils sont déclarés ```java public``` . On les désigne alors par leur nom complet (e.g. ```java morpion.Joueur```). Si un fichier contient un élément ```java public```, alors :
1. le fichier ne contient pas d’autre élément public (_i.e. au plus un_ par fichier)
2. le fichier doit porter son nom (e.g. ```java public class Joueur {...}``` dans le fichier `Joueur.java`)
La directive d’import permet d’utiliser dans le code le nom relatif de l’élément (sans package) :

```java
// fichier Joueur.java (nom obligatoire du fait de la classe publique)
package morpion;
public class Joueur { ... } // classe publique du package morpion
```

```java
// fichier Grille.java (nom obligatoire du fait de la classe publique)
package morpion;
public class Grille { ... } // classe publique du package morpion
class Arbre { ... } // classe interne au package morpion
```

#grid(
  columns: (1fr,) * 3,
  column-gutter: 10pt,
  ```java
  // Programme.java
  package tests;
  class Main {
    morpion.Joueur j;
    morpion.Grille g;
  }
  ```,
  ```java
  // Programme.java
  package tests;
  import morpion.Joueur;
  import morpion.Grille;
  class Main {
    Joueur j;
    Grille g;
  }
  ```,
  // fichier Programme.java
  ```java
  package tests;
  import morpion.*;
  class Main {
    Joueur j;
    Grille g;
  }
  ```,
)

*Visibilité des membres* : La visibilité d’un membre de classe définit son niveau d’autorisation d’accès selon le contexte de cet accès. Un membre ```java m``` d’une classe ```java A``` d’un package ```java p``` a un niveau d’accès par défaut qui peut être modifié à sa déclaration par ```java public``` , ```java protected``` ou ```java private``` :

#table(
  columns: 5,
  align: horizon + center,
  "", [depuis ```java p.A```], [une autre classe de `p`], [une sous classe de ```java A```], [partout ailleurs],
  ```java public m```, sym.checkmark, sym.checkmark, sym.checkmark, sym.checkmark,
  ```java protected m```, sym.checkmark, sym.checkmark, sym.checkmark, [--],
  ```java m```, sym.checkmark, sym.checkmark, [--], [--],
  ```java private m```, sym.checkmark, [--], [--], [--],
)

#attention[
  un membre privé n’est pas seulement accessible à l’instance qui le contient. Il est accessible à toutes les instances de la même classe.
]

== Organisation du code et API

=== Organisation du code source
Un fichier de code source porte l’extension `.java` et comporte généralement une directive ```java package```, des directives ```java import``` et des déclarations, notamment de classes. En théorie, plusieurs classes peuvent être déclarées dans un même fichier source (dont au plus une publique), mais en pratique, il est d’usage de définir chacune d’elles dans un fichier dédié portant son nom.

=== Organisation du code compilé

Les éléments des fichiers sources sont compilés séparément et transformés en autant de fichiers de _bytecode_ (d’extension `.class`) qui portent leurs noms. Ces fichiers sont répartis dans des répertoires qui reflètent les noms de packages. Un nom comportant un ou plusieurs points correspond à une série de répertoires imbriqués (e.g. package ```java morpion.tests``` : répertoire `morpion/tests` ). Exécuter un programme revient à lancer la machine virtuelle, à charger en mémoire le fichier de bytecode d’une classe, et à exécuter la méthode ```java main``` de cette classe. Cette méthode est publique, statique, et doit correspondre au prototype suivant :
```java
public static void main(String[] args) { ... }
```
=== Structure de l’API

L’API de Java contient de nombreuses classes (et interfaces) organisées en _packages_. Extrait :

#table(
  columns: 2,
  "Package", "Usage",
  ```java java.lang```, [éléments fondamentaux du langage (importés automatiquement)],
  ```java java.io```, [gestion des entrées/sorties, et en particulier de (et vers des) fichiers],
  ```java java.util```, [structures et fonctions utilitaires, dont les collections],
  ```java java.nio```, [compléments de gestion des entrées/sorties],
  ```java java.math```, [objets et fonctions mathématiques complémentaires],
  ```java java.time```, [Gestion du temps, des durées et des dates (depuis Java 8)],
)
=== Classes fondamentales
Les classes fondamentales du langage sont pour la plupart dans le package `java.lang`. La clause ```java import java.lang.*;``` est implicite dans tous les fichiers de code source.

*Classe ```java Object```* : Lorsqu’une classe n’hérite pas explicitement d’une autre classe, elle hérite implicitement de ```java Object```, qui dispose d’un constructeur et d’un certain nombre de méthodes :
```java
public class Object {
  public Object() { ... } // constructeur
  public String toString () { ... } // représentation littérale
  public boolean equals (Object obj) { ... } // test d’égalité
}
```

Ainsi, cette classe constitue la racine de la hiérarchie d’héritage des classes Java : tous les objets sont de type ```java Object```. Par conséquent :
- les fonctions qui manipulent des objets typés par ```java Object``` sont de facto des fonctions génériques puisqu’elles peuvent s’appliquer à n’importe quels objets.
- tous les objets disposent des méthodes de ```java Object``` comme ```java toString``` et ```java equals``` : ces méthodes ont vocation à être redéfinies

La méthode ```java toString``` est supposée fournir une représentation littérale d’un objet. La méthode ```java equals``` est supposée tester l’égalité du receveur ```java this``` et d’un paramètre :

```java
class Joueur {
  private final String NOM, ID;
  @Override
  public String toString() { return this.NOM; }

  @Override
  public boolean equals (Object obj) {
    if (obj == null) return false;
    if (obj == this) return true;
    if (!(obj instanceof Joueur)) return false;
    Joueur j = (Joueur)obj; // alias de obj avec le bon type
    return this.ID.equals(j.ID);
  }
}
```

```java
Joueur j1 = new Joueur("Brigitte"); Joueur j2 = new Joueur("Brigitte");
String s = j1.toString(); // "Brigitte"
boolean b = j1.equals(j2); // false
```

*Classe ```java String```* : Les chaînes de caractères sont des objets de type ```java String``` qui peuvent être désignés par des littéraux (e.g. "Brigitte"). Comme tous les objets, elles sont manipulées par référence. Par conséquent, l’opérateur ```java ==``` appliqué à des chaînes ne compare pas des valeurs, mais des adresses. Pour comparer des chaînes entre elles, on doit utiliser `equals` :

```java
String u = /* ... */ , v = /* ... */ ;
if (u == v) { /* ... */ } // test d’égalité d’adresses : à proscrire !
if (u.equals(v)) { /* ... */ } // test d’égalité de valeurs : OK
```

Les chaînes de caractères sont des objets immuables, i.e. dont l’état est constant. À chaque littéral de type ```java String``` correspond un unique objet qui le représente. Pour créer deux objets différents qui représentent une même chaîne, on peut utiliser le constructeur par copie :
#image("/assets/image-103.png")
La classe ```java String``` comporte de nombreuses méthodes dédiées à la manipulation de chaînes :

```java
int length()                        // taille de la chaîne
char charAt(int i)                  // caractère d’indice i
char[] toCharArray()                // transformation en tableau
boolean equalsIgnoreCase(String s)  // test d’égalité indépendamment de la casse
int compareTo(String s)             // comparaison selon ordre lexicographique
String substring(int i)             // sous-chaîne démarrant à l’indice i (inclus)
String substring(int i, int f)   // sous-chaîne de l’indice i (inclus) à f (exclu)
boolean startsWith(String prefix)   // test d’existence d’un préfixe
String toLowerCase()                // chaine mise en minuscules
String toUpperCase()                // chaine mise en majuscules
static String valueOf(/* ... */)    // création à partir d’une valeur primitive
```

*Classe des tableaux* : La méthode
`clone` appliquée à un tableau fournit une _copie superficielle_ de ce tableau. Dans la cas particulier d’un tableau à deux dimensions, les lignes sont alors _partagées_. Il peut donc être utile voire nécessaire dans ce cas de cloner également les lignes. Illustration :

#image("/assets/image-104.png")

Les classes utilitaires `System` et `Arrays` fournissent des fonctions de manipulation des tableaux

```java
/* Dans la classe System */
static void arraycopy(Object s, int i, Object d, int j, int l) //s et d : tableaux
// -> copie l cases de s à partir de l’indice i, dans d à partir de l’indice j
```

```java
/* Dans la classe Arrays */
static int[] copyOf(int[] t, int newLength) // copie de t avec plus ou moins de cases
static boolean equals(int[] a1, int[] a2) // test d’égalité de tableaux à 1 dimension
static boolean deepEquals(Object[] a1, Object[] a2) // comme equals, avec 2 dimensions
static String toString(int[] a) // représentation littérale (textuelle) de a
static String deepToString(Object[] a) // comme toString, avec 2 dimensions
```

*Classes de types primitifs* : Les _wrappers_, ou _classes enveloppes_ représentent des valeurs primitives sous forme d’objets, donc manipulés par référence. Ces objets sont _immuables_ :

#table(
  columns: (30%, 70%),
  "Types primitifs", "classes correspondantes",
  ```java boolean```, ```java Boolean```,
  ```java char```, ```java Charactere```,
  ```java byte``` + ", " + ```java short``` + ", " + ```java int``` + ", " + ```java long```,
  ```java Byte```
    + ", "
    + ```java Short```
    + ", "
    + ```java Integer```
    + ", "
    + ```java Long```
    + ", héritent de "
    + ```java Number```,

  ```java float``` + ", " + ```java double```,
  ```java Float``` + ", " + ```java Double``` + ", héritent de " + ```java Number```,
)

Ces classes disposent de constructeurs et de méthodes qui permettent très simplement de transformer des valeurs primitives en objets, et inversement. Exemple avec ```java Boolean```

```java
Boolean obj1 = new Boolean(true); // objet créé à partir de la valeur true
Boolean obj2 = Boolean.valueOf(true); // objet créé à partir de la valeur true
boolean val1 = obj1.booleanValue(); // valeur obtenue à partir d’un objet
boolean val2=Boolean.parseBoolean("true"); // valeur obtenue à partir d’une chaîne
Boolean obj1 = true; // raccourci de : Boolean obj1 = new Boolean(true);
boolean val1 = obj1; // raccourci de : boolean val1 = obj1.booleanValue();
```
*Aﬃchage* : L’appel ```java System.out.print(x)``` aﬃche sur la sortie standard le littéral qui représente $x$ s’il s’agit d’une valeur primitive, ou ```java x.toString()``` s’il s’agit d’un objet. La version `println` ajoute un retour à la ligne à l’aﬃchage.

*Constantes et fonctions mathématiques* : La classe ```java Math``` est une classe utilitaire, i.e. qui ne représente pas un modèle d’objets, et qui rassemble des constantes et des fonctions utiles :

```java
static double PI;                     // approximation de Pi
static double abs(int a)              // valeur absolue
static double sqrt(double a)          // racine carrée
static double cos(double a)           // cosinus
static double log(double a)           // logarithme népérien (ln)
static double max(double a, double b) // plus grand élément
static double min(double a, double b) // plus petit élément
static double pow(double a, double b) // puissance
static double random()                // valeur aléatoire dans [0 - 1[
```

= Compléments de programmation

== Classes enfouies
Dans le cas général, une classe est déclarée directement dans le contexte d’un package :

```java
package p;
public class A { ... } // classe membre du package p
class B { ... } // classe membre du package p
// ...
```

Une classe peut aussi être déclarée dans le contexte d’une autre classe, d’une méthode, d’une instruction ou d’une expression. Une classe ainsi enfouie dans le code appartient à l’une des catégories suivantes : _encapsulée_, _interne_, _locale_, ou _anonyme_.

```java
class A { // classe englobante
  static class B { }    // 1. classe encapsulée
  class C { }           // 2. classe interne
  void m() {
    class D { }         // 3. classe locale
    E i = new E() { };  // 4. classe anonyme
  }
}
```

=== Classe encapsulée
#def("Classe Encapsulée")[
  Une _classe encapsulée_ est une classe ```java B``` déclarée avec le mot-clé ```java static``` dans le corps d’une autre classe ```java A``` appelée _classe englobante_. En dehors de ```java A``` , on la désigne par ```java A.B```.
]


*Intérêt* : Une classe est généralement encapsulée quand elle n’a pas d’utilité à l’extérieur de la classe englobante. On peut ainsi masquer son existence et améliorer la logique du code. Dans l’exemple suivant extrait du jeu de morpion (cf. chapitre précédent), la classe ```java Arbre``` représente tous les états accessibles d’une grille en fonction des coups jouables. Elle est utilisée dans la méthode `joue` de ```java JoueurImbattable``` pour déterminer la case à jouer :

```java
class Arbre { ... } // représente tous les coups possibles
public class JoueurImbattable extends Joueur {
  @Override
  public void joue(Grille g, char p) {
    Arbre a; // classe Arbre utilisée ici
    /* ... */
  }
}
```
Comme ```java Arbre``` n’a d’intérêt que pour ```java JoueurImbattable```, il est pertinent de l’y encapsuler :
```java
public class JoueurImbattable extends Joueur {
  static class Arbre { ... } // ATTENTION : static !

  @Override
  public void joue(Grille g, char p) {
    Arbre a; // classe Arbre utilisée ici
  }
}
```

Cette enfouissement n’a aucun impact sur le reste du code de ```java JoueurImbattable``` . En revanche, à l’extérieur de ```java JoueurNiveau```, ```java Arbre``` est désormais désigné par ```java JoueurImbattable.Arbre``` :

```java
JoueurImbattable.Arbre a = new JoueurImbattable.Arbre();
```

Une classe encapsulée est un membre de la classe englobante et à ce titre, elle est caractérisée par un niveau de visibilité parmi les 4 niveaux possibles : public, protégé, par défaut et privé. En rendant une classe encapsulée privée, on réserve son usage à la classe englobante, ce qui est pertinent dans notre exemple :

```java
public class JoueurImbattable extends Joueur {
  private static class Arbre { ... } // ATTENTION : private en plus !
  @Override
  public void joue(Grille g, char p) {
    Arbre a; // classe Arbre accessible ici
  }
}
```

```java
JoueurImbattable.Arbre a = new JoueurImbattable.Arbre(); // ERREUR classe inaccessible
```

=== Classe interne
#def("Classe interne")[
  Une classe interne est une classe ```java B``` non statique définie dans le corps d’une classe englobante ```java A``` . Comme pour une classe encapsulée, on la désigne par ```java A.B``` en dehors de ```java A``` . Mais contrairement à une classe encapsulée :
  - la classe interne ```java B``` est instanciée à partir d’une instance de la classe englobante ```java A``` :
    ```java
    A a = new A(); // instance de la classe englobante
    A.B b = a.new B(); // instance de la classe interne, construite à partir de a
    ```
  - la classe interne ```java B``` dispose d’un attribut implicite constant nommé ```java A.this``` qui désigne l’instance de la classe englobante ```java A``` qui a été utilisée pour créer ```java this``` :
    ```java
    class A { // classe englobante
      class B {
        // classe interne, A.this : instance de A qui a servi à créer this
      }
    }
    ```
]

*Intérêt* : On utilise une classe interne pour les mêmes raisons qu’une classe encapsulée quand il est en plus utile d’avoir un lien entre les instances de la classe interne et les instances de la classe englobante. Dans l’exemple précédent de la classe ```java Arbre```, on a besoin de connaitre le joueur concerné, d’où l’attribut ```java j```, le constructeur qui l’initialise et l’accesseur qui le fournit :

```java
public class JoueurImbattable extends Joueur {
  private static class Arbre { // classe encapsulée
    Joueur j; // joueur dont l’arbre rassemble tous les coups possibles
    void Arbre(Joueur j) { this.j = j; } // constructeur
    Joueur getJoueur() { return this.j;} // accesseur
  }

  @Override public void joue(Grille g, char p) {
    Arbre a = new Arbre(this); // new JoueurImbattable.Arbre(this);
  }
}
```

Au lieu d’utiliser une classe encapsulée et un attribut explicite `j`, on peut plus simplement utiliser une classe interne et son attribut implicite ```java JoueurImbattable.this``` :

```java
public class JoueurImbattable extends Joueur {
  private class Arbre { // classe interne
    void Arbre() {} // constructeur
    Joueur getJoueur() { return JoueurImbattable.this; } // accesseur
  }
  @Override
  public void joue(Grille g, char p) {
    Arbre a = new Arbre(); // this.new Arbre();
  }
}
```

=== Classe locale
#def("Classe locale")[
  Une _classe locale_ est une _classe interne_ définie dans un bloc de code autre que le corps d’une classe (e.g. corps de méthode, corps de boucle, bloc isolé, etc.). Sa portée est limitée à ce bloc. Elle n’est pas a fortiori accessible de l’extérieur de la classe qui l’englobe.
]

*Intérêt* : On utilise une classe locale lorsque son usage est restreint à une méthode voire à un simple bloc de code. C’est le cas de la classe ```java Arbre``` de l’exemple précédent dont l’usage est restreint à la méthode joue :

```java
public class JoueurImbattable extends Joueur {
  @Override
  public void joue(Grille g, char p) {
    class Arbre { // classe locale
      void Arbre() {} // constructeur
      Joueur getJoueur() { return JoueurImbattable.this; } // accesseur
    }
    Arbre a = new Arbre();
  }
}
```

=== Classe anonyme
#def("Classe anonyme")[
  Une classe anonyme est une forme de classe locale qui hérite d’une certaine classe (ou met en œuvre une certaine interface, notion détaillée plus loin (@interface)), qui n’a pas de nom, et qui apparaît directement dans l’expression d’instanciation avec ```java new```
]


```java
class A { ... }
```

```java
A a = new A() { /* corps... */ };
// A n’est pas instanciée ! C’est une classe dérivée de A dont on n’a que le corps
```

```java
// Équivalent avec une classe nommée B
class B extends A { /* corps... */ }
A a = new B();
```

*Intérêt* : On utilise typiquement une classe anonyme lorsqu’on a besoin de créer un objet dont la seule raison d’être est de porter une version particulière d’une certaine méthode. La fonction que cette méthode représente se trouve donc promue au rend d’objet et peut ainsi être fournie en paramètre d’une autre fonction, ou renvoyée en résultat par exemple. En résumé, les classes anonymes permettent de créer des fonctions d’ordre supérieur (presque) aussi simplement qu’avec un langage fonctionnel. Dans l’exemple suivant, la méthode `applique` incrémente tous les éléments d’un tableau d’entiers en appliquant sur eux une fonction fournie en paramètre représentée par une instance de la classe ```java Fonction``` :

```java
class Fonction {
  int maj(int n) {
    return n+1;
  }
}
```
```java
static void applique(int[] t, Fonction f) {
  for (int i=0; i<t.length; i++)
    t[i] = f.maj(t[i]);
}
```
```java
int[] t = {1, -8, 371};
// appel de applique :
applique(t, new Fonction());
// t : {2, -7, 372}
```

Pour appliquer un autre traitement avec la même méthode `applique` , il suﬃt de fournir un objet de type ```java Fonction``` qui dispose d’une redéfinition de `maj` . On peut obtenir cette redéfinition très simplement grâce à une classe anonyme :
```java
int[] t = {1, -8, 371};
applique(t, new Fonction(){
  @Override
  int maj(int n) {
    return -n;
  }
});
// t : {-1, 8, -371}
```
ou

```java
int[] t = {1, -8, 371};
applique(t, new Fonction(){
  @Override
  int maj(int n) {
    return 0;
  }
});
// t : {0, 0, 0}
```
ou encore
```java
int[] t = {1, -8, 371};
applique(t, new Fonction(){
  @Override
  int maj(int n) {
    return n>255?255:n;
  }
});
// t : {1, -8, 255}
```

Depuis la version 8 de Java, les lambda-expressions permettent de définir ce type de fonctions d’ordre supérieur bien plus simplement (notion détaillée plus loin (@lambda)).

== Classes abstraites

=== Principe

#def("Classe abstraite")[
  Une classe abstraite est déclarée avec ```java abstract``` et ne peut pas être instanciée :
]

#grid(
  columns: (40%, 60%),
  column-gutter: 10pt,
  ```java
  abstract class A {...}
  ```,
  ```java
  A a = new A();
  // ERREUR : instanciation de A interdite !
  ```,
)

Une classe abstraite représente une notion générale qui a vocation à être _précisée_. Cette notion générale ne pourrait pas être représentée (autrement dit _instanciée_) sans les précisions attendues. Par exemple, il ne serait pas possible de dessiner un _polygone_ au sens général sans un nombre précis de côtés, par exemple 4, ce qui en ferait concrètement un _quadrilatère_ :

```java
abstract class Polygone { ... }          // concept abstrait de polygone
class Quadrilatere extends Polygone {...}// concept concret de polygone à 4 côtés
class Triangle extends Polygone { ... }  // concept concret de polygone à 3 côtés
```

*Intérêt* : Une classe abstraite constitue _de facto_ un nœud dans une hiérarchie d’héritage :
- elle constitue un facteur commun à toutes les classes qui en dérivent
- elle rend possible la création de programmes génériques grâce au polymorphisme

```java
// Rassemble des attributs et des méthodes communs à toutes les classes dérivées :
abstract class Polygone {
  Referentiel r; // référentiel d’affichage du polygone
  Point origine; // point d’ancrage du polygone dans le référentiel
  Polygone(Referentiel r, Point o) { ... }  // constructeur
  translate(Vecteur v) { ... }              // déplace le point d’ancrage
}
```

```java
// Fonction générique, s’applique aux polygones, quels qu’ils soient :
static void deplace(Vecteur v, Polygone... tab) {
  for (Polygone p : tab)
    p.translate(v); // p est une instance de classe inconnue
}
```

*Généralisation* : On découvre souvent le besoin de définir une classe abstraite lorsqu’il est utile d’y regrouper des éléments communs à d’autres classes, et qu’il n’est pas pertinent de l’instancier. Dans l’exemple suivant, la classe ```java Portable``` a deux sources d’alimentation possibles et mutuellement exclusives (batterie ou secteur) :

#grid(
  columns: 2,
  column-gutter: 10pt,
  ```java
  class Portable {
    Secteur al1; // null si al2 non null
    Batterie al2; // null si al1 non null
  }
  ```,
  ```java
  class Secteur   { ... }
  class Batterie  { ... }
  ```,
)
$arrow.hook$ Cette implémentation n'est pas très judicieuse...

Une autre solution consiste à introduire la classe ```java Source``` qui généralise ```java Secteur``` et ```java Batterie``` et qui permet à la classe ```java Portable``` de ne définir qu’un seul attribut. Il ne serait pas pertinent de permettre l’instanciation de ```java Source```. Elle est donc abstraite :
#grid(
  columns: 2,
  column-gutter: 10pt,
  ```java
  class Portable {
    Source al; // jamais null
  }
  ```,
  ```java
  abstract class Source { ... }
  class Secteur extends Source { ... }
  class Batterie extends Source { ... }
  ```,
)

=== Méthode abstraite

#def("Méthode abstraite")[
  Une méthode abstraite est déclarée avec ```java abstract``` et est réduite à une simple _entête_ (comme les fonctions virtuelles définies comme "`= 0`" en C++). Elle décrit un _message recevable_, mais pas la _réaction associée_. Une classe comportant une méthode abstraite _doit obligatoirement être elle-même déclarée abstraite_.
]

*Intérêt* : La notion qu’une classe abstraite représente permet souvent de caractériser une méthode sans qu’il soit possible de la définir complètement. Par exemple, on sait qu’il sera toujours possible de demander à un polygone son périmètre. Mais sans préciser la nature concrète du polygone, on ne peut pas fournir la valeur de ce périmètre :

#grid(
  columns: 2,
  column-gutter: 10pt,

  ```java
  abstract class Polygone {
    abstract double perimetre();
  }
  ```,
  ```java
  class Carre extends Polygone {
    double cote;
    double perimetre(){ return 4 }
  }
  ```,
)
On peut ainsi définir des programmes génériques qui s’appuient sur des méthodes abstraites :
```java
static double sommeP(Polygone... tab) {
  double r = 0;
  for (Polygone p : tab) r += p.perimetre(); // appel d’une version de perimetre
  return r;
}
```

== Interfaces <interface>

=== Déclaration et mise en œuvre

#def("Interface")[
  Une interface est une forme de classe abstraite (donc non instanciable) introduite par le mot-clé ```java interface``` . Elle ne comporte que des méthodes implicitement _publiques_ et _abstraites_. Comme une classe, une interface définit un _type_ d’objets. Elle peut donc être utilisée pour déclarer des attributs, des variables ou des paramètres. Comme une classe, une interface peut être membre d’un package ou être enfouie dans une classe ou dans une autre interface. Mais contrairement à une classe, une interface peut hériter d’une _ou de plusieurs_ interfaces et elle ne peut pas hériter d’une classe :
  ```java
  interface I { /* corps de l’interface... */ }
  interface J extends I { } // héritage simple
  interface K extends I, J { } // héritage multiple
  ```
]

*Mise en œuvre des interfaces* : Les liens d’héritages entre classes et entre interfaces définissent une _double hiérarchie_ de types. Le lien entre les deux hiérarchies est opéré par une classe qui _met en œuvre_ une (ou plusieurs) interfaces via la clause ```java implements```. Dans l’illustration suivante, la classe ```java B``` hérite de ```java A``` et met en œuvre ```java I3``` :
- une instance de ```java B``` est donc de type ```java B``` et de type ```java A```, mais aussi de type ```java I3```
- comme ```java I3``` hérite de ```java I3a``` et de ```java I3b```, une instance de ```java B``` est donc aussi de ces types
- comme ```java A``` hérite de ```java Object``` et implémente ```java I1``` et ```java I2``` , une instance de ```java B``` est aussi de ces types
- enfin, comme ```java I``` hérite de ```java I0```, une instance de ```java B``` est donc aussi de ce type

Au final, un instance de ```java B``` est de tous les types présents dans la figure suivante :
#image("/assets/image-105.png")

*Méthode abstraite* : Si une interface définit des méthodes, elles sont par définition _publiques_ et _abstraites_. Par conséquent, une classe qui met en œuvre cette interface doit soit définir concrètement toutes ses méthodes (obligatoirement publiques), soit être elle-même abstraite :

```java
interface I {
  int m();//implicitement : public abstract int m();
}
```
```java
abstract class A implements I {} // A abstraite : OK
class A implements I {} // A concrète sans m : ERREUR
class A implements I { // A concrète avec m : OK
  public int m() { return 5; }
}
```
=== Méthodes statiques et méthodes par défaut

Depuis la version 8, il est possible de définir dans les interfaces des méthodes concrètes introduites par ```java static``` ou ```java default```. Les méthodes statiques sont équivalentes aux méthodes statiques des classes. Elles s’apparentent à des méthodes utilitaires de l’interface. Les méthodes définies par défaut peuvent ne pas être définies dans les classes concrètes qui en héritent :

```java
interface I {
  static int m1() { return 5; }
  default int m2() { return 8; }
}
```
```java
class A1 implements I { // m concrétisée : OK
  public int m() { return 18; }
}
class A2 implements I {} // m par défaut : OK
```

=== Bon usage des interfaces

Une interface définit une certaine façon d’utiliser un objet, comme une sorte de mode d’emploi dédié à un usage particulier. À la manière d’un type abstrait de données, une interface permet de clairement _séparer l’usage_ d’un objet de sa _mise en œuvre_ :
- un même objet peut disposer de plusieurs interfaces : il peut donc être utilisé de différentes façons (généralement pas simultanément !)
- une même interface peut être mise en œuvre de différentes façons par différentes classes : dans ce cas, les classes ont un point commun fonctionnel (leurs instances s’utilisent de la _même façon_ conformément à leur interface commune), mais elles diffèrent généralement d’un point de vue technique (elles nécessitent par exemple des ressources système différentes).

Dans l’exemple suivant, les interfaces décrivent l’utilisation d’objets _verrouillables_ et _réversibles_.
Un objet verrouillable est soit _ouvert_, soit _fermé_. Son interface permet de modifier cet état. Un
objet réversible est quant à lui capable d’annuler les $n$ dernières modifications de son état. Aucune hypothèse n’est faite sur la nature réelle des objets disposant de ces interfaces :
#grid(
  columns: (45%, 55%),
  column-gutter: 10pt,
  ```java
  interface Verrouillable {
    void ferme(); // verrouille
    void ouvre(); // déverrouille
  }
  ```,
  ```java
  interface Reversible {
    boolean undo(int n); //tente d’annuler
    // les n dernières modifications
    // (indique si ok)
  }
  ```,
)

Les classes suivantes sont des composants graphiques d’IHM. La classe ```java Editeur``` représente des éditeurs de texte et la classe ```java CheckBox``` représente des cases à cocher. En tant qu’objets verrouillables, leurs instances peuvent être fermées afin d’interdire leur modification. En tant qu’objet réversible, les dernières modification d’un éditeur peuvent en plus être annulées :

#grid(
  columns: 2,
  column-gutter: 10pt,
  ```java
  class Editeur implements Verrouillable, Reversible {
    public void ferme() { ... }
    public void ouvre() { ... }
    public boolean undo(int n) { ... }
  }
  ```,
  ```java
  class CheckBox implements Verrouillable {
    public void ferme() { ... }
    public void ouvre() { ... }
  }
  ```,
)

Les interfaces permettent de définir des traitements génériques en faisant abstraction de la nature réelle des objets qui les mettent en œuvre :

```java
// Fonction générique, s’applique aux objets verrouillables, quels qu’ils soient :
static void fermeTout(Verrouillable... tab) {
  for (Verrouillable v : tab) v.ferme();
}
```

D’une manière générale, quand l’interface représente l’usage qui nous intéresse, on _type_ les données avec cette interface, et on n’utilise la mise en œuvre que pour _créer des instances_ :

```java
// r ne sera manipulé que via les méthodes de Reversible
Reversible r = new Editeur();
```

L’opérateur ```java instanceof``` vérifie tous les types d’un objet, y compris les interfaces :
#grid(
  columns: 2,
  column-gutter: 10pt,
  ```java
  r instanceof Object // true
  r instanceof Editeur // true
  ```,
  ```java
  r instanceof Reversible // true
  r instanceof Verrouillable // true
  ```,
)

== Types énumérés

Un type énuméré est un type de données qui désigne un ensemble _fini_ de valeurs _ordonnées_. En Java, un type énuméré est déclaré par ```java enum``` suivi d’un nom et d’une liste ordonnée d’éléments :
```java
enum JourFR { LUNDI, MARDI, MERCREDI, JEUDI, VENDREDI, SAMEDI, DIMANCHE }
```
Un type énuméré définit un _type d’objets_ au même titre qu’une classe ou une interface. Par conséquent, le nom d’un type énuméré peut être utilisé pour _typer_ un objet :

```java
JourFR j; // variable typée par un type énuméré
static JourFR lendemain(JourFR j) {...} // paramètre et retour de type énuméré
```
Comme pour une classe ou une interface, il appartient à un package, il a une visibilité, et quand il est déclaré ```java public```, il doit être déclaré dans un fichier qui porte son nom.

=== Manipulation de valeurs énumérées

Accès aux valeurs énumérées Les éléments d’un type énuméré sont des _objets_, donc de type ```java Object``` et manipulés par _références_. L’opérateur _point_ permet de les désigner :

```java
JourFR.LUNDI // accès à l’élément LUNDI du type JourFR
```

*Affectation, passage de paramètres et comparaison* : Une valeur énumérée peut être affectée à une variable, passée en paramètre, comparée, et traitée par un switch :

```java
static JourFR lendemain (JourFR j) {
  switch(j) {
    case LUNDI : return JourFR.MARDI;
    case MARDI : return JourFR.MERCREDI;
    case MERCREDI : return JourFR.JEUDI;
    case JEUDI : return JourFR.VENDREDI;
    case VENDREDI : return JourFR.SAMEDI;
    case SAMEDI : return JourFR.DIMANCHE;
    default : return JourFR.LUNDI; // Dimanche
  }
}
```

```java
JourFR l = JourFR.LUNDI;                        // l désigne JourFR.LUNDI
JourFR m = lendemain(l);                        // m désigne JourFR.MARDI
if (m==JourFR.MARDI) {...}; // test d’égalité, équivaut à : j.equals(JourFR.MARDI)
int c = JourFR.MARDI.compareTo(JourFR.MERCREDI);// c<0 : MARDI<MERCREDI
c = JourFR.MARDI.compareTo(JourFR.MARDI);       // c=0 : MARDI=MARDI
c = JourFR.MARDI.compareTo(JourFR.LUNDI);       // c>0 : MARDI>LUNDI
```

*Méthodes spécifiques* : La méthode ```java name``` est la version non redéfinissable de ```java toString``` :

```java
String s1 = JourFR.MARDI.name();      // s1 vaut "MARDI"
String s2 = JourFR.MARDI.toString();  // s2 vaut "MARDI"
```

Inversement, la méthode `valueOf` renvoie une valeur énumérée à partir d’une chaîne :

```java
JourFR j1 = JourFR.valueOf("MARDI"); // j1 vaut JourFR.MARDI
JourFR j2 = JourFR.valueOf("Mardi"); // ERREUR...
```

L’ordre des éléments est défini par des numéros d’ordre qui leur sont attribués à leur déclaration. La méthode `ordinal` fournit ce numéro d’ordre :
```java
int imardi = JourFR.MARDI.ordinal(); // imardi vaut 1
int ijeudi = JourFR.JEUDI.ordinal(); // ijeudi vaut 3 (ok : imardi < ijeudi)
```
La méthode statique `values` définie spécifiquement pour chaque type énuméré fournit dans l’ordre tous les éléments du type sous forme de tableau :

```java
JourFR[] tabj = JourFR.values();  // tabj stocke les 7 objets JourFR
for (JourFR j : JourFR.values())  // parcours de JourFR
System.out.print(j.name()+" ");   // Affiche : LUNDI MARDI (...) SAMEDI DIMANCHE
```

=== Type énuméré complexe

Il est possible de compléter la spécification d’un type énuméré avec des interfaces implémentées, des attributs, des méthodes et des constructeurs. Exemple :

```java
enum JourFR {
  LUNDI("Lundi"), MARDI("Mardi"), MERCREDI("Mercredi"), JEUDI("Jeudi"),
  VENDREDI("Vendredi"), SAMEDI("Samedi"), DIMANCHE("Dimanche");
  public String r; // représentation littérale dissociée de name
  private JourFR (String r) { this.r = r; } // constructeur
  public String toString () { return this.r; } // redéfinition de toString
  public JourFR lendemain () { // méthode intégrée
    switch(this) {
      case LUNDI : return MARDI;
      case MARDI : return MERCREDI;
      case MERCREDI : return JEUDI;
      case JEUDI : return VENDREDI;
      case VENDREDI : return SAMEDI;
      case SAMEDI : return DIMANCHE;
      default : return LUNDI;
    }
  }
}
```
```java
for (JourFR j : JourFR.values()) // parcours de JourFR
System.out.print(j.lendemain()+" "); // Affiche : "Mardi (...) Dimanche Lundi"
```
== Exceptions

Une exception désigne un événement qui provoque l’interruption d’un programme. Il peut s’agir par exemple d’une ressource système épuisée (e.g. mémoire pleine), d’une donnée manquante (e.g. fichier non lisible), d’un paramètre erroné (e.g. nombre négatif fourni à la fonction factorielle), etc. Les exceptions interrompent l’exécution d’un programme et permettent sous conditions de la _reprendre_. Quand l’arrêt du programme est nécessaire, elles permettent de fournir des informations sur l’état du programme au moment de son arrêt et sur le problème qui l’a provoqué.

En Java, une exception est concrétisée par un objet de type ```java Throwable``` (généralement instance d’une classe dérivée) qui contient l’éventuelle l’explication de l’exception (une chaîne de caractères) et son éventuelle cause (autre objet de type ```java Throwable```).

=== Interruption de l’exécution

L’instruction ```java throw``` appliquée à un objet de type ```java Throwable``` provoque l’interruption :

```java
Throwable t = new Throwable();  // exception créée
throw t;                        // exception soulevée : provoque l’interruption
throw new Throwable();          // combinaison des deux actions
```

Les constructeurs de ```java Throwable``` permettent au besoin d’indiquer une raison (```java String```) et/ou une cause (```java Throwable```) :

```java
Throwable t1 = new Throwable("Explication du problème");
Throwable t2 = new Throwable("Problème causé par un 1er problème", t1);
throw t2; // interruption t2, causée par t1
```

Lorsqu’une méthode contient l’instruction ```java throw``` , elle devient susceptible d’être interrompue. Son entête doit alors refléter cette éventualité par la clause ```java throws``` suivie du type d’exception susceptible d’être soulevée (```java Throwable``` ou type dérivé). Exemple :

```java
static int factorielle(int n) throws Throwable {
  int res = 1;
  if (n<0) throw new Throwable("argument incorrect");
  if (n>16) throw new Throwable("débordement de int");
  while (n>=2) res
  n--; // calcul du résultat...
  return res; // résultat valide
}
```

=== Réactions à l’interruption

Lorsqu’une méthode susceptible de provoquer une exception est appelée, on doit prévoir la réaction appropriée quand elle survient et qu’elle ne renvoie donc pas le résultat attendu

*Propagation* : La première réaction possible consiste à _propager_ l’interruption. La méthode appelante devient donc elle-même susceptible de provoquer l’exception :

```java
static void factEnSerie (int[] tab) throws Throwable { // propagation : clause throws
  for (int i=0; i<tab.length; i++)
  tab[i] = factorielle(tab[i]); // une exception soulevée ici sera propagée
}
```

*Rattrapage* : La deuxième réaction possible consiste à traiter l’exception dans un cas à part et à reprendre ensuite l’exécution normalement. L’interruption dans ce cas est dite rattrapée :

```java
static void factEnSerie (int[] tab) { // rattrapage : pas de clause throws
  for (int i=0; i<tab.length; i++)
    try { tab[i] = factorielle(tab[i]); } // cas général
    catch (Throwable t) { tab[i] = 0; } // exception rattrapée : cas particulier
}
```
=== Exceptions standards de l’API Java

Le type ```java Throwable``` définit une racine commune à toutes les exceptions mais n’est généralement pas utilisé directement (c’est même déconseillé). L’API fournit de nombreux types plus précis :

#image("/assets/image-106.png")

#def("Erreur fatale (Error)")[
  Les exceptions ```java Error``` représentent des erreurs fatales, a priori non récupérables. Par exemple, ```java OutOfMemoryError``` correspond au cas où la machine virtuelle n’a plus de mémoire.
]

#def("Erreur récupérable (Exception)")[
  Les exceptions ```java Exception``` représentent des erreurs éventuellement récupérables. Par exemple, une ```java IOException``` peut survenir quand un fichier n’est pas lisible.
]

#def("Erreurs de programmation (RuntimeException)")[
  Les exceptions de type ```java RuntimeException``` désignent les cas d’erreurs de programmation, i.e. des _bugs_, qui peuvent donc être évités par le programmeur. Par exemple, le type ```java NullPointerException``` correspond à une tentative d’accès à un objet référencé par ```java null```. Ce cas peut être évité en vérifiant la référence au préalable.
]

=== Vérification d’exceptions

- *Exceptions vérifiées* : Par défaut, le compilateur vérifie que la réaction à une exception a bien été programmée (i.e. soit clause ```java throws``` en entête de méthode, soit bloc ```java try catch``` qui la filtre).

- *Exceptions non vérifiées* : Les exceptions de type ```java Error``` ou ```java RuntimeException``` sont dites *non vérifiées*. La réaction normale pour ces exceptions est la propagation : on ne rattrape pas une erreur irrécupérable et on ne rattrape pas un bug (au lieu d’envisager d’en faire, on n’en fait pas !). La clause ```java throws``` en entête de méthode est donc implicite pour ces exceptions.

=== Création d’exceptions

Créer un nouveau type d’exception revient à définir une classe qui hérite directement (à éviter) ou indirectement de ```java Throwable```. Une classe qui représente une erreur fatale dérive de ```java Error```. Une classe qui représente une erreur qu’il est possible d’éviter dérive de ```java RuntimeException```. Dans tous les autres cas, elle dérive de ```java Exception``` :

```java
class A extends Error {}            // exception non rattrapable
class B extends RuntimeException {} // exception évitable
class C extends Exception {}        // cas général
```

Par convention, le nom d’une exception est suﬃxé par ```java Error``` ou ```java Exception```. Il est d’usage de définir des constructeurs qui permettent d’indiquer une explication et/ou une cause :

```java
class ExempleDException extends Exception {
  public ExempleDException() { super();                           /* ... */  }
  public ExempleDException(String message) { super(message);      /* ... */  }
  public ExempleDException(Throwable cause) { super(cause);       /* ... */  }
  public ExempleDException(String m, Throwable c) { super(m, c);  /* ... */  }
}
```

=== Filtrage multiple

Un même bloc ```java try``` peut être filtré par _plusieurs clauses_ ```java catch```. Une même clause ```java catch``` peut définir le traitement adapté à plusieurs exceptions combinées par `|`. Enfin, il est possible en plus de définir une portion de code qui sera systématiquement exécutée (clause ```java finally```) :

```java
try           { /*susceptible de provoquer E1, E2, ... En (et autres) */ }
catch (E1 e)      { /* rattrapage de E1 */ }
catch (E2 e)      { /* rattrapage de E2 */ }
catch (E3 | E4 e) { /* rattrapage combiné de E3 et E4 */}
catch (En e)      { /* rattrapage de En */ }
finally           { /* code toujours exécuté à la fin, dans tous les cas */ }
```
#rk[
  L’ordre des clauses ```java catch``` est significatif. Elles sont évaluées dans l’ordre de leur déclaration. Les premiers filtres doivent donc correspondre aux classes les plus spécialisées, et les derniers filtres doivent correspondre aux classes les plus générales.
]

=== Propagation multiple

Le corps d’une méthode peut contenir des instructions susceptibles de provoquer des exceptions de différents types, que la clause ```java throws``` doit indiquer (si elles sont vérifiées) :
```java
R méthode(A1 a1, /*...*/ An an) throws E1, E2, /*...*/ En { /*...*/ }
```

=== Redéfintion de méthodes à exceptions
Une méthode comportant une clause ```java throws``` peut être redéfinie par une méthode comportant une clause ```java throws``` _différente_ seulement si : des exceptions sont supprimées de la clause ; et/ou des exceptions non vérifiées sont ajoutées à la clause ; et/ou des exceptions dérivées d’une exception déjà présente sont ajoutées à la clause.

== Classe ```java Object```

#rappel[
  La classe ```java Object``` est la racine de toute hiérarchie d’héritage. La plupart de ses méthodes sont publiques et ont vocation à être redéfinies. *Attention* : il ne faut pas confondre redéfinition et surcharge de ces méthodes, en particulier avec equals
]

=== Représentation littérale, critère d’égalité et code de hachage

La méthode ```java toString``` définit une représentation littérale d’un objet. La méthode `equals` définit une relation d’équivalence sur les objets. La méthode `hashCode` fournit un identifiant unique pour tous les objets équivalents selon `equals` . Elle optimise la recherche dans les collections car elle économise l’exécution de `equals` sur des objets qui diffèrent selon `hashCode` . C’est pour cette raison que `equals` et `hashCode` sont généralement redéfinis conjointement. Illustration :

```java
class Point { // représente un point dans le plan
  private double x, y; // coordonnées du point
  public Point (double x, double y) { this.x = x; this.y = y; } // constructeur

  @Override // représentation de la forme "(x,y)"
  public String toString() { return "(" + this.x + "," + this.y + ")"; }

  @Override // deux points sont égaux s’ils ont les mêmes coordonnées
  public boolean equals(Object obj) {
    if (this == obj) return true;               // objet comparé à lui-même
    if (obj == null) return false;              // pas de comparaison possible
    if (!(obj instanceof Point)) return false;  // objets de types différents
    Point p = (Point) obj;                      // alias de obj avec le type Point
    return this.x==p.x && this.y==p.y;          // points de mêmes coordonnées
  }

  @Override // identifiant unique pour les points égaux
  public int hashCode() { return (int)(this.x + this.y); }
}
```

=== Introspection et destruction

La méthode `getClass` permet de récupérer un _méta-objet_ de type ```java Class``` qui décrit la classe du receveur et donne accès au mécanisme de _réflexivité_ de Java (cf. section 9.2 /* TODO */ pour plus de détails). La méthode `finalize` est exécutée _une et une seule fois_ sur un objet _libérable_ juste avant le passage du _garbage collector_. La version héritée de ```java Object``` ne fait rien. Dans l’exemple suivant, `finalize` est redéfinie pour calculer le nombre d’instances d’une classe :

```java
class A {
  static int nbInstances = 0;                   // compteur d’instances en mémoire
  A() { A.nbInstances++; }                           // constructeur : +1
  protected void finalize () { A.   nbInstances--; } // libération : -1
}
```

=== Clonage

Le _clonage_ d’un objet est l’opération qui consiste à créer une _copie_ de cet objet. On distingue deux types de copies : la *copie superficielle* et la *copie en profondeur* :
#image("/assets/image-107.png")

La méthode `clone` de ```java Object``` fournit une copie superficielle de l’objet sur lequel elle est appelée. Elle est susceptible de provoquer une exception :
```java
protected native Object clone() throws CloneNotSupportedException;
```
Pour pouvoir utiliser la méthode `clone`, il faut typiquement la redéfinir en la rendant publique dans une classe qui implémente ```java Cloneable```. Illustration :

```java
public class Point implements Cloneable {
  public Object clone() throws CloneNotSupportedException {
    return super.clone();
  }
}
```

#image("/assets/image-108.png")

Si nécessaire, il est possible de reprogrammer le clonage afin d’obtenir une copie en profondeur :

```java
public class Point implements Cloneable {
  public Object clone() throws CloneNotSupportedException {
    Point clone = (Point) super.clone();
    clone.c = (Couleur) this.c.clone();
    return clone;
  }
}
```

```java
public class Couleur implements Cloneable {
  public Object clone() throws CloneNotSupportedException {
    return super.clone();
  }
}
```

#image("/assets/image-109.png")

La redéfinition de `clone` peut être l’occasion de réduire la contrainte de visibilité, mais aussi de supprimer la clause ```java throws``` et de rendre plus précis le type de retour :

```java
public class Point implements Cloneable {
  public Point clone() { // prototype simplifié, pas d’exception possible
    Point clone = null;
    try {
      clone = (Point) super.clone(); // pas d’exception possible
      clone.c = (Couleur) this.c.clone(); // pas d’exception possible
    }
    catch (CloneNotSupportedException e){} // on n’arrivera jamais ici !
    return clone;
  }
}
```

L’utilisation de clone héritée de ```java Object``` pour créer une copie est toujours préférable à ```java new```.
Pour permettre aux instances d’une classe ```java A``` d’être dupliquées, on doit de préférence :
- exclure la solution du constructeur par copie (```java A(A a){/*...*/}```)
- exclure la solution du clonage par constructeur (```java A clone(){return new A(...);}```)
- rendre la classe clonable (```java class A implements Cloneable {/*...*/}```)
- redéfinir clone (```java @Override public A clone(){/*...*/}```)
- obtenir une copie invoquant la version de clone héritée (```java super.clone();```)
- filtrer l’exception (```java try{/*...*/} catch(CloneNotSupportedException e){}```)
- au besoin mettre à jour la copie obtenue pour obtenir une copie en profondeur

== Généricité
#def("Type générique")[
  Un *type générique* représente plusieurs types _différents_. Les _programmes génériques_ (qui utilisent des types génériques) s’appliquent ainsi à des données de types différents.
]

=== Généricité par objets polymorphes

Une classe ou une interface est par définition un type générique puisqu’elle représente tous les types qui en dérivent par héritage ou implémentation :

```java
class X { /*classe quelconque utilisée comme type générique...*/ }
class A extends X { /*...*/ } // A dérive de X3
class B extends X { /*...*/ } // B dérive de X
```

```java
class Boite { // capsule de donnée de type X
  private X x;                          // attribut privé de type générique X
  public Boite(X x) { this.x = x; }     // contructeur
  public X get() { return x; }          // getter
  public void set(X x) { this.x = x; }  // setter
}
```

```java
Boite b1 = new Boite(new A());// ok : une instance de A est bien de type X
Boite b2 = new Boite(new B());// ok : une instance de B est bien de type X
```
La classe ```java Object``` constitue le type générique le plus général en Java puisque par définition, tous les objets sont au moins de type ```java Object``` :
```java
class Boite { // capsule de donnée de type quelconque
  private Object x; // attribut privé de type générique Object
  public Boite(Object x)    { this.x = x; } // contructeur
  public Object get()       { return x; }   // getter
  public void set(Object x) { this.x = x; } // setter
}
```

=== Généricité par paramètres de type

Il est possible de déclarer en Java des _types_ (ou des _fonctions_) génériques en les munissant d’un _paramètre_ qui représente un autre type. Exemple avec une classe :

```java
class Boite<T> { // capsule de donnée de type T
  private T x; // attribut privé
  public Boite(T x)     { this.x = x; } // contructeur
  public T get()        { return x; }   // getter
  public void set(T x)  { this.x = x; } // setter
}
```

La classe paramétrée représente plusieurs _assemblages_ classe $+$ type générique. Pour pouvoir être instancié, l’assemblage doit être _fixé_ (classe $+$ type précis) :

```java
Boite<String> b; // type correspondant à l’assemblage Boite+String
b = new Boite<String>("abc");
```

Par rapport à la généricité par objet polymorphe, la cohérence d’accès à l’instance est renforcée et le contrôle des types peut être fait à la compilation (pas de _cast_ erroné) :

```java
class Boite { /*...*/ } // version 1 : généricité par objet polymorphe
Boite b = new Boite("abc");   // b stocke une chaîne
b.set(12);                    // b stocke maintenant un entier
String s = (String) b.get();  // cast nécessaire (ERREUR A L’EXECUTION)
```

```java
class Boite<T> { /*...*/ } // version 2 : généricité par paramètre de type
Boite<String> b = new Boite<String>("abc"); // b stocke une chaîne
b.set(12); // ERREUR DE COMPILATION : impossible de stocker un entier !
String s = b.get(); // cast inutile (pas d’erreur à l’exécution)
```

Quand la valeur passée au _constructeur_ permet de déduire l’argument de type, il n’est pas nécessaire de l’indiquer explicitement :
```java
Boite<String> b = new Boite<>("abc"); // raccourci de Boite<String>("abc")
```

*Méthode ou constructeur paramétré* : Un paramètre de type peut être limité à une seule méthode (ou constructeur) :

```java
class MaClasse {
  <T> T maMethode (T t) { /*T n’est utilisable que dans cette méthode...*/ }
}
MaClasse mc = new MaClasse();             // instance quelconque
String s = mc.<String> maMethode("abc");  // String substitué à T
Integer i = mc.<Integer>maMethode(12);    // Integer substitué à T
```
Comme la valeur permet de déduire le type, il n’est pas nécessaire de l’indiquer :
```java
String s = mc.maMethode("abc"); // String substitué à T
Integer i = mc.maMethode(12); // Integer substitué à T
```

*Nombre et portée des paramètres de type* : On peut déclarer plusieurs paramètres de type. La portée des paramètres est restreinte à l’élément qui introduit la déclaration. Un paramètre peut en masquer un autre :

```java
class MaClasse<T, S> { // 2 paramètres ici : T et S
  <T,U> void maMethode (T t, U u) { /*paramètres ici : T (masquant), U et S*/ } }
```

*Types bruts* : Un type brut correspond à un type générique sans argument de type (e.g. ```java Boite``` : type brut associé à ```java Boite<T>``` ). Les types bruts existent pour des raisons de compatibilité avec les premières versions de Java. Il est fortement déconseillé de les utiliser.

=== Paramètres de type contraints

Il est possible de contraindre l’argument de type à être en particulier d’un certain type. Cette contrainte est exprimée à la déclaration du paramètre de type :
```java
class Boite<T extends Number> { /*...*/ }     // T est un Number
Boite<Integer> bi = new Boite<Integer>(12);   // Integer: Nombre (ok)
Boite<Double> bd = new Boite<Double> (1.);    // Double : Nombre (ok)
Boite<Object> bo = new Boite<Object> (12);    // ERREUR
Boite<String> bs = new Boite<String> ("abc"); // ERREUR
```
Généralement, la contrainte est justifiée par l’utilisation d’un opérateur ou d’une méthode qui serait interdite sans cette contrainte :
```java
class Boite<T extends Number> { // capsule de nombre
  private T x;                                          // attribut privé
  public Boite(T x) { this.x = x; }                     // contructeur
  public T get() { return x; }                          // getter
  public void set(T x) { this.x = x; }                  // setter
  public double peek() { return this.x.doubleValue(); } // ok car x est un Number !
}
```

La restriction peut être _multiple_. Elle peut également porter sur un type _générique_ qui peut _lui-même dépendre_ du paramètre de type :
```java
class Boite<T extends Number & Comparable<T>> { /*...*/
  public double peek() { return this.x.doubleValue(); } // ok : Number
  public void setMax(T x) { if (this.x.compareTo(x)<0) this.x=x; } // ok : Comparable
}
Boite<Integer> b = new Boite<Integer>(7); // ok Integer : Number et Comparable
```

=== Héritage ou implémentation de type générique

Soient les classes (ou interfaces) ```java T1``` et ```java T2``` éventuellement génériques. ```java T2``` peut hériter de (ou implémenter) ```java T1``` dans les conditions suivantes :
- Si ```java T1``` est générique, alors ```java T2``` peut être générique, auquel cas ses arguments de type respectent les contraintes des arguments de ```java T1```
- Si ```java T1``` n’est pas générique, alors ```java T2``` peut être générique ou non, sans restriction

=== Relations de sous-typage entre types génériques

Soient les classes ```java MaClasse<T>``` , ```java Arg1``` et ```java Arg2``` . Même si ```java Arg1``` dérive de ```java Arg2``` , il n’y a aucune relation de sous-typage entre ```java MaClasse<Arg1>``` et ```java MaClasse<Arg2>``` induite par la relation de sous-typage entre ```java Arg1``` et ```java Arg2```. Illustration :
```java
Boite<Number> b1 = new Boite<Number> (5); // Ok.
Boite<Integer> b2 = new Boite<Integer>(5); // Ok.
Boite<Number> b3 = new Boite<Integer>(5); // ERREUR !
Boite<Integer> b4 = new Boite<Number> (5); // ERREUR !
```

Il est possible d’introduire en position d’argument de type un _joker_ noté ```java ?``` qui représente un type précis sans le nommer parmi tous les types possibles :
```java
<? extends Arg> // ? désigne soit Arg, soit un sous-type de Arg
<? super Arg>   // ? désigne soit Arg, soit un super-type de Arg
<?>             // raccourci de <? extends Object>
```
Par exemple, le type ```java Boite<? extends Number>``` représente un type précis parmi tous les types ```java Boite<X>``` avec ```java X``` : sous-classe de ```java Number``` ou ```java Number``` elle-même :
```java
Boite<? super Integer> b1 = new Boite<Integer>(5);    // Ok.
Boite<? super Integer> b2 = new Boite<Number> (5);    // Ok.
Boite<? extends Number> b3 = new Boite<Number> (5);   // Ok.
Boite<? extends Number> b4 = new Boite<Integer>(5);   // Ok.
Boite<? extends Number> b5 = new Boite<Double>(5.5);  // Ok.
Double d = b5.get(); // ERREUR : (?) n’est pas le type Double
Number n = b5.get(); // Ok : (?) est bien de type Number
bn.set(6.5); // ERREUR : (?) n’est pas du type de 6.5
```

=== Restriction d’utilisation

Soit ```java T``` un paramètre de type. Il n’est pas possible d’instancier ```java T``` , d’instancier un tableau de ```java T``` , ou d’utiliser ```java T``` dans la déclaration d’un membre statique. Les surcharges de méthodes qui ne diffèrent que par un paramètre de type sont interdites :

```java
class MaClasse<T> {
  T t = new T();      // ERREUR : instanciation impossible
  T[] tab = new T[5]; // ERREUR : instanciation impossible
  static T t;         // ERREUR : déclaration impossible
  void f(Boite<Integer> bi) { /*...*/ } // Ok.
  void f(Boite<Double> bd) { /*...*/ } // ERREUR : surcharge erronée
}
```

Les _casts_ portant sur des paramètres de type sont toujours inutiles et provoquent un _avertissement_. L’utilisation de ```java instanceof``` avec un type générique provoque une erreur :
```java
<T> void f(Object o) {
  T t = (T)o;                     // WARNING !
  if (o instanceof T) { /*...*/ } // ERREUR !
}
```

== Lambda expressions <lambda>

#def("Lambda-expression")[
  Une *lambda expression* représente une fonction qu’il est possible de manipuler comme un objet, e.g. qu’il est possible de stocker dans une variable ou de la passer en paramètre. Concrètement, une lambda expression est un raccourci d’instance de classe anonyme.
]

=== Type cible de lambda expression

Une lambda expression est typée par un prototype de fonction. Ce prototype est défini par l’unique méthode abstraite d’une interface appelée _type cible_. L’annotation facultative `@FunctionalInterface` permet de vérifier l’unicité de cette méthode dans l’interface. Exemples :

```java
@FunctionalInterface interface Fonction1 { int calcul(int i);/*int->int*/}
@FunctionalInterface interface Fonction2 { int calcul(); /*void -> int*/ }
```

=== Déclaration de lambda expression
Une lambda expression est constituée (indépendamment d’un type cible) d’une série de paramètres et d’un corps (bloc de code) séparés par une flèche (`->`) :

```java
// Forme générale :
(T1 p1, ... , Tn pn) -> { i1 ; ... ; im }
// Exemples :
(int i) -> { return i+1; }
() -> { return 12; }
```
=== Liaison au type cible

Une lambda expression est liée à un type cible compatible par l’intermédiaire d’une affectation, d’un return, de l’initialisation d’un tableau, de l’appel d’une méthode, d’un cast, d’une expression conditionnelle, ou d’une autre lambda expression :

```java
Fonction1 incr = (int i) -> { return i+1; };          // Ok.
Fonction2 const12 = () -> { return 12; };             // Ok.
Fonction2 const12bis = (int i) -> { return 12; };     // ERREUR !
Object const12bis = () -> { return 12; };             // ERREUR !
Object const12bis = (Fonction2) (()-> {return 12;});  // Ok.
```
Pour bien comprendre la sémantique d’une lambda expression, il suﬃt de considérer qu’elle est presque équivalente à une instance de classe anonyme :
```java
Fonction1 incr = new Fonction1() {public int calcul(int i) {return i+1;}};
```

=== Cas particuliers et raccourcis syntaxiques
Comme le type-cible définit le type des paramètres de la fonction, il n’est pas nécessaire de les préciser dans la lambda expression associée. Si le paramètre est unique, la paire de parenthèses peut être omise. Quand le corps d’une lambda expression est réduit à l’instruction ```java return x;```, l’expression $x$ peut être substituée au corps entier :

```java
Fonction1 incr;                       // variable typée par un type cible
incr = (int i) -> { return i+1; };    // lambda expression
incr = (i) -> { return i+1; };        // ok : type de i déductible
incr = i -> { return i+1; };          // ok : parenthèses superflues
incr = i -> i+1;                      // ok : return superflu
```
=== Exécution d’une lambda expression
Une lambda expression complète peut être évaluée par l’intermédiaire de la méthode qu’elle met implicitement en œuvre :

```java
Fonction1 incr = i -> i+1; int x = incr.calcul(18); // x : 19
int x = ((Fonction1)(i -> i+1)).calcul(18);         // Version raccourcie
int x = (i -> i+1).calcul(18);                      // ERREUR : pas de type cible
```
=== Passage de paramètre et retour de fonction

Une lambda expression complète peut être passée en paramètre ou renvoyée en résultat par une méthode. Ces méthodes sont par nature des _fonctions d’ordre supérieur_ :
```java
static void map1 (int[] tab, Fonction1 f) { // applique f sur tab
  for (int i=0; i<tab.length; i++)
    tab[i] = f.calcul(tab[i]);
}
int[] tab = { 1, 8, -1, 3 };  // tab contient [1, 8, -1, 3]
map1 (tab, i->i+1);           // tab contient maintenant [2, 9, 0, 4]
map1 (tab, i->1);             // tab contient maintenant [1, 1, 1, 1]
```

```java
@FunctionalInterface interface Fonction4 { int calcul(int i,int j); }
static Fonction1 f4f1 (Fonction4 f4, int j) { return i -> f4.calcul(i, j); }

Fonction1 fois10 = f4f1( (i,j)->i*j , 10 );
int[] tab = { 1, 8, -1, 3 };    // tab contient [ 1, 8, -1, 3]
map1(tab, fois10);              // tab contient maintenant [10, 80, -10, 30]
map1(tab, f4f1((i,j)->i*j,10)); // raccourci sans fois10
```
Dans l’exemple suivant, l’interface fonctionnelle ```java FGen``` est une interface fonctionnelle générique qui permet de définir la composition de deux fonctions quelconques :

```java
@FunctionalInterface interface FGen<T, U> { U apply(T t); }
static <T, U, V> FGen<T, V> compose (FGen<T, U> f1, FGen<U, V> f2){
  return (T t) -> f2.apply(f1.apply(t));
}
FGen<Integer, String> f1 = i->String.valueOf(i);
FGen<String, Character> f2 = s->s.charAt(0);
FGen<Integer, Character> f3 = compose(f1, f2);
char c = f3.apply(465); // c contient le caractère ’4’
```
=== Références de méthodes et de constructeurs
N’importe quel constructeur ou méthode (statique ou non) peut être utilisé comme lambda expression grâce à l’opérateur `::`. Illustration :
```java
class MaClasse {
  private int valeur; // attribut unique, privé

  // Constructeurs :
  public MaClasse(int valeur) { this.valeur = valeur; }
  public MaClasse() { this(5); }

  // Accesseurs :
  public int getValeur() { return this.valeur; }
  public void setValeur(int valeur) { this.valeur = valeur; }

  // Méthode statique :
  public static int add (MaClasse mc1, MaClasse mc2) {
    return mc1.getValeur() + mc2.getValeur();
  }
}
```
Dans le tableau suivant, `o` est une variable de type ```java MaClasse``` :
#text(size: 9pt)[
  #table(
    columns: (20%, 50%, 30%),
    align: horizon,
    "Référence", "Expression équivalente", "Prototype ciblé",
    ```java MaClasse::getValeur```,
    ```java (MaClasse mc) -> mc.getValeur()```,
    ```java MaClasse``` + $->$ + ```java int```,

    ```java o::getValeur```, ```java () -> o.getValeur()```, ```java void``` + $->$ + ```java int```,
    ```java MaClasse::setValeur```,
    ```java (MaClasse mc, int i) -> mc.setValeur(i)```,
    ```java MaClasse``` + $times$ + ```java int``` + $->$ + ```java void```,

    ```java o::setValeur```, ```java (int i) -> o.setValeur(i)```, ```java int``` + $->$ + ```java void```,
    ```java MaClasse::add```,
    ```java (MaClasse mc1, MaClasse mc2) -> MaClasse.add(mc1, mc2)```,
    ```java MaClasse``` + $times$ + ```java MaClasse``` + $->$ + ```java int```,

    ```java MaClasse::new```, ```java () -> new MaClasse()```, ```java void``` + $->$ + ```java MaClasse```,
    ```java MaClasse::new```, ```java (int i) -> new MaClasse(i)```, ```java int``` + $->$ + ```java MaClasse```,
  )
]

=== Package `java.util.function`

Le package `java.util.function` de l’API standard rassemble des types cibles usuels réutilisables principalement employés avec les collections (vues plus loin /* TODO */). Exemples :

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  ```java
  @FunctionalInterface
  interface Consumer<T> { // T -> void
    void accept(T t);
    /*...*/
  }
  ```,
  ```java
  @FunctionalInterface
  interface Function<T, R> { // T -> R
    R apply(T t);
    /*...*/
  }
  ```,

  ```java
  @FunctionalInterface
  interface Supplier<T> { // void -> T
    T get();

  }
  ```,
  ```java
  @FunctionalInterface
  interface Predicate<T> { // T -> bool.
    boolean test(T t);
    /*...*/
  }
  ```,
)

Illustration avec le type cible ```java Consumer``` :

```java
// Fonction qui applique c sur tous les éléments de tab :
static <T> void applyConsumer(T[] tab, Consumer<T> c) {
  for (T t : tab) c.accept(t);
}
```
```java
Integer[] tab = {8,1,0,3,1};
applyConsumer(tab, System.out::print);            // affiche : "81031"
applyConsumer(tab, i -> System.out.print(i+".")); // affiche : "8.1.0.3.1."
```

= Compléments d'API
== Collections
Une collection est une structure de données qui regroupe des objets soumis à des _contraintes spécifiques_ et qui dispose d’un _mode d’accès spécifique_ (e.g. files, listes, ensembles, etc.). Les collections usuelles en Java sont fournies par les interfaces du package `java.util`. Elles dérivent de ```java Collection``` et sont mises en œuvre par des classes disponibles dans `java.util` :
#image("/assets/image-114.png")

=== Interface ```java Collection```

L’interface ```java Collection``` rassemble des éléments d’un même type, a priori sans contrainte d’unicité, et a priori sans interdiction d’y intégrer ```java null```. Ses méthodes sont réparties en quatre catégories et sont détaillées dans la section 17.2 du manuel (page 414). Extrait :

```java
public interface Collection<E> extends Iterable<E> {
  // (1) Opérations de consultation des éléments :
  int size();                           // nombre d’éléments
  boolean isEmpty();                    // test de collection vide
  boolean contains(Object o);           // test d’appartenance
  boolean containsAll(Collection<?> c); // test d’inclusion
  <T> T[] toArray(T[] a);             // récupération des éléments dans un tableau

  // (2) Opérations de mise à jour de la collection :
  boolean add(E e);                           // this union {e}
  boolean addAll(Collection<? extends E> c);  // this union c
  boolean remove(Object o);                   // this - {o}
  boolean removeAll(Collection<?> c);         // this - c
  void clear();                               // this - this
  boolean retainAll(Collection<?> c);         // this inter c
 default boolean removeIf(Predicate<? super E> p){...}//suppression conditionnelle

  // (3) Opérations de parcours héritées de Iterable :
  Iterator<E> iterator();                         // création d’itérateur sur this
  default void forEach(Consumer<? super E> c) {...} // applique c sur les éléments

  // (4) Opération de manipulation par streams :
  default Stream<E> stream() {...} // création d’un stream contenant les éléments
}
```
Illustration :
```java
Collection<Integer> c = new ArrayList<>(); // ArrayList est bien de type Collection
c.size(); /*0*/ c.isEmpty(); /*true*/
c.add(8); c.add(3); c.add(7); // c : ( 8 3 7 )
c.size(); /*3*/ c.isEmpty(); /*false*/
c.contains(7); // résultat : true
```
```java
Integer[] t1 = {4, 5, 6, 7, 8};
Integer[] r1 = c.toArray(t1); // r1 : [8, 3, 7, null, null] ; r1 == t1
Integer[] t2 = {4, 5};
Integer[] r2 = c.toArray(t2); // r2 : [8, 3, 7] ; t2 inchangé : r2 != t2
Collection<Integer> d = new ArrayList<>();
d.add(5); d.add(3); // d : ( 5 3 )
c.addAll(d);        // c : ( 8 3 7 5 3 )
c.remove(2);        // c : ( 8 3 7 5 3 )
c.remove(7);        // c : ( 8 3 5 3 )
c.removeAll(d);     // c : ( 8 )
c.clear();          // c : ( )
c.add(2); c.add(5); // c : ( 2 5 )
c.retainAll(d);     // c : ( 5 )
c.add(8); c.add(3); c.add(7); // c : ( 8 3 7 )
c.removeIf(i -> i%2 == 1); // c : ( 8 ) suppression des nombres impairs
```
#rk[
  les méthodes `remove`, `removeAll`, `contains`, `containsAll` et `retainAll` s’appuient sur les méthodes `equals` et `hashcode` des éléments stockés.
]
Une collection hérite de ```java Iterable```. Elle dispose des méthodes `iterator` et `forEach` et peut être parcourue par une boucle _for each_. Illustration avec une collection d’entiers `c` quelconque :
```java
for (Integer i : c) System.out.println(i);  // boucle de type for each
c.forEach(i->System.out.println(i));        // variante avec la méthode forEach
c.forEach(System.out::println);             // variante avec référence de méthode
```
=== Parcours de collection par itérateur
L’objet ```java Iterator``` renvoyé par `iterator` est un itérateur positionné au début de la collection :

```java
public interface Iterator<E> { /*...*/
  boolean hasNext (); // indique s’il existe un prochain élément
  E next ();          // renvoie l’élément devant l’itérateur et le déplace
  void remove ();     // supprime l’élément renvoyé par next
}
```

Un itérateur permet de parcourir séquentiellement tous les éléments d’une collection et au besoin de les supprimer. Pour les $n$ éléments d’une collection, il y a $n+1$ positions possibles pour un itérateur associé. Les méthodes `hasNext` et `next` permettent de déplacer l’itérateur. La méthode `remove` permet de supprimer un élément. Illustration :
#image("/assets/image-115.png")
Illustration avec une collection d’entiers `c` contenant les valeurs `( 5 8 -1 -8 2 -3 )` :

```java
for (Iterator<Integer> it = c.iterator(); it.hasNext(); ) {
  Integer i = it.next();          // attention : 1 seul appel à next par boucle !
  if (i < 0 || i%2 == 0) it.remove(); // suppression des entiers négatifs ou pairs
}
// c : ( 5 )
```

=== Manipulation de collection par _streams_
#def("Streams")[
  Un _stream_ est une vue sur un ensemble de données appelé _source_ (typiquement une collection) qui ne stocke pas de donnée, qui ne permet pas de modifier la source, et qui ne permet de lire qu’une fois chaque donnée de la source. Deux types d’opérations s’appliquent aux _streams_ :
  - les opérations intermédiaires (`map`) qui renvoient un nouveau stream
  - les opérations terminales, ou réductions (`reduce`), qui produisent une valeur
]

#image("/assets/image-116.png")

Un _stream_ est un objet de type ```java Stream``` . Les interfaces et classes complémentaires comme ```java DoubleStream``` et ```java Optional``` facilitent certaines opérations spécifiques (cf. section 17.4 du manuel page 424 /* TODO */). L’interface Collector permet de transformer un _stream_ notamment en collection :

#image("/assets/image-117.png")

*Créations de _streams_* : Pour créer un _stream_, on peut utiliser la méthode `stream` de l’interface Collection, mais aussi la méthode `stream` de la classe ```java Arrays```, certaines méthodes de la classe ```java Random```, ou les méthodes statiques de l’interface ```java Stream```. Illustration :

```java
Stream<Integer> sint;           // déclaration de sint : stream de Integer
Collection<Integer> c = ... ;     // initialisation de c : ( 5 8 -1 -8 2 -3)
Integer[] t = ... ;               // initialisation de t : [ 5, 8, -1, -8, 2, -3]
sint = c.stream();                // sint : 5, 8, -1, -8, 2, -3
sint = Arrays.stream(t);          // sint : 5, 8, -1, -8, 2, -3
sint = Stream.of(5,8,-1,-8,2,-3); // sint : 5, 8, -1, -8, 2, -3
sint = Stream.iterate(0, i->i+1); // sint : 0, 1, 2, 3, 4, 5, 6, ...
sint = new Random().ints();       // sint : stream infini de valeurs aléatoires
```

*Manipulation de _stream_* : Les principales opérations fournies par les interfaces ```java Stream``` et ```java BaseStream``` sont détaillées dans la section 17.4 du manuel (page 424). Exemples de _map_ :
```java
Stream.of(5, 8, -1, -8, 2, -3).filter(i->i<0);  // -1, -8, -3
Stream.of(5, 8, -1, -8, 2, -3).map(i->i+2);     // 7, 10, 1, -6, 4, -1
Stream.of(5, 8, -1, 8, 2, -3).distinct();       // 5, 8 -1, 2, -3
Stream.of(5, 8, -1, 8, 2, -3).sorted();         // -3, -1, 2, 5, 8, 8
Stream.iterate(0, i->i+1).limit(5);             // 0, 1, 2, 3, 4
Integer[][] t = {{1, 2, 3}, {4, 5, 6}};
Arrays.stream(t).flatMap(Arrays::stream);       // 1, 2, 3, 4, 5, 6
```
Exemples de _reduce_ :
```java
Stream<Integer> s = Stream.of(5,8,-1,-8,2,-3);  // s : 5, 8, -1, -8, 2, -3
boolean b = s.anyMatch(i -> i<0);               // b : true
Integer[] t = s.toArray(Integer[]::new);        // t : [5, 8, -1, -8, 2, -3]
int n = s.reduce(0, (x,y) -> x+y));             // n : 19
Collection<Integer> c = s.collect(Collectors.toList()); // c : ( 5 8 -1 -8 2 -3 )
```
=== Interfaces dérivées de ```java Collection``` et mises en œuvre

*Interface ```java Queue```* : Représente une _file d’attente_ (i.e. une structure munie d’un point d’accès en écriture nommé _queue_ et d’un point d’accès en lecture nommé _tête_) :
```java
public interface Queue<E> extends Collection<E> {
  boolean offer(E e); // ajout en queue de file (alias de add)
  E remove();         // suppression de la tête de file, avec exception
  E poll();           // suppression de la tête de file
  E element();        // consultation de la tête de file, avec exception
  E peek();           // consultation de la tête de file
}
```
#image("/assets/image-118.png")
*Interface ```java Deque```* : Représente une _file à double entrée_ (i.e. une file dont les deux points d’accès permettent indifféremment d’ajouter ou de supprimer des éléments) :

```java
public interface Deque<E> extends Queue<E> {
  void addFirst(E e); // ajout au début (pas de résultat)
  void addLast(E e); // ajout en fin (pas de résultat)
  boolean offerFirst(E e); // ajout au début
  boolean offerLast(E e); // ajout en fin (alias : add, offer)
  E removeFirst(); // suppression du 1er élément (alias remove)
  E removeLast(); // suppression du dernier élément
  E pollFirst(); // suppression du 1er élément (alias poll)
  E pollLast(); // suppression du dernier élément
  E getFirst(); // consultation du 1er élément (alias element)
  E getLast(); // consultation du dernier élément
  E peekFirst(); // consultation du 1er élément (alias peek)
  E peekLast(); // consultation du dernier élément
  boolean removeFirstOccurrence(Object o); // suppression par le début
  boolean removeLastOccurrence(Object o); // suppression par la fin
  void push(E e); // ajout au sommet (= début) de pile (alias addFirst)
  E pop(); // retrait sommet (= début) de pile (alias remove, removeFirst)
}
```
Une file à double entrée peut être utilisée comme une _pile_ avec les méthodes `push` (ajout), `pop` (retrait) et `peek` (consultation). Ces trois méthodes sont liées à un même point d’accès, la _tête de file_, que l’on peut donc assimiler ici au _sommet de la pile_. Illustration :
#image("/assets/image-119.png")

*Interface ```java Set```* : Représente des ensembles d’objets qui ne peuvent pas contenir plusieurs occurrences d’un même objet (selon equals) :
```java
public interface Set<E> extends Collection<E> { }
```
*Interfaces ```java SortedSet``` et ```java NavigableSet```* : Utilise une _relation d’ordre_ définie soit par l’interface ```java Comparable``` (relation d’ordre naturelle, intrinsèquement liée aux objets d’un certain type ```java T``` ), soit par l’interface ```java Comparator``` (relation d’ordre quelconque sur des objets de type ```java T```) :

```java
public interface Comparable<T> {
int compareTo(T o);                 /*(this.compareTo(o) < 0) <=> (this < o )*/ }
public interface Comparator<T> {
int compare(T o1, T o2);            /*(this.compare(o1, o2) < 0) <=> (o1 < o2)*/ }
```
L’interface ```java SortedSet``` représente des ensembles d’éléments ```java E``` ordonnables grâce à la relation d’ordre naturelle de ```java E``` ou à une relation d’ordre quelconque définie par un objet ```java Comparator```.

#attention[
  les sous-ensembles récupérés par `subSet`, `headSet` et `tailSet` sont des vues partielles des ensembles initiaux. Une modification de la vue impacte l’ensemble initial :
]

```java
public interface SortedSet<E> extends Set<E> { /*...*/
  SortedSet<E> subSet(E x, E y);  // les éléments dans [x .. y[
  SortedSet<E> headSet(E e);      // les éléments plus petits que e
  SortedSet<E> tailSet(E e);      // les éléments plus grands que e
  E first();                      // le plus petit élément
  E last();                       // le plus grand élément
}
```

L’interface ```java NavigableSet``` hérite de ```java SortedSet``` et introduit des méthodes supplémentaires qui permettent de _parcourir_ l’ensemble et d’_extraire_ des éléments plus finement.

*Interface ```java List```* : Représente une liste indexée i.e. une liste dont les $n$ éléments sont désignés par des indices allant de $0$ à $n-1$ :

```java
public interface List<E> extends Collection<E> {
  E get(int index); // élément d’indice index
  E set(int index, E element); // mise à jour de l’élément index
  E remove(int index); // suppression de l’élément index
  void add(int i, E element); // insertion à la position i
  boolean addAll(int i, Collection<? extends E> c);
  List<E> subList(int i, int j); // extraction de sous-liste
  int indexOf(Object o); // première occurrence de o
  int lastIndexOf(Object o); // dernière occurrence de o
  default void replaceAll(UnaryOperator<E> op) { /* ... */} // maj
  default void sort(Comparator<? super E> c) { /* ... */} // tri
  ListIterator<E> listIterator(); // positionné au début
  ListIterator<E> listIterator(int index); // positionné sur index
}
```
#image("/assets/image-120.png")
#attention[
  Les sous-listes récupérées par `subList` sont des _vues partielles_ des listes initiales. Une modification de la vue impacte la liste initiale
]
Exemples d’utilisation des listes :
```java
List<Integer> ls = /*création d’une liste vide*/ ;
ls.add(1); ls.add(8); ls.add(5); ls.add(8); ls.add(3); // ls : ( 1 8 5 8 3 )
ls.replaceAll( i -> (i%2==1 ? i+1 : i) ); // ls : ( 2 8 6 8 4 )
ls.replaceAll(Math::incrementExact); // ls : ( 3 9 7 9 5 )
ls.sort( (i,j) -> i-j ); // ls : ( 3 5 7 9 9 )
```

*Interface ```java ListIterator```* : Représente un itérateur qui permet le parcours d’une liste dans les deux sens, la mise à jour et l’insertion d’éléments, et la récupération d’indice :
```java
public interface ListIterator<E> extends Iterator<E> {
  // méthodes hasNext, next et remove héritées de Iterator
  boolean hasPrevious();  // indique s’il existe un élément *avant*
  E previous();           // renvoie l’élément *avant*, et déplace
  int nextIndex();        // renvoie l’indice de next
  int previousIndex();    // renvoie l’indice de previous
  void set(E e);          // met à jour le dernier next OU previous
  void add(E e);          // insère un élément à la position du curseur
}
```
#image("/assets/image-126.png")

Dans l’exemple suivant, un itérateur parcourt la liste dans le sens décroissant des indices, supprime les entiers négatifs, et incrémente les entiers positifs impairs :

```java
List<Integer> l = /*création de la liste ( 4 7 -2 1 -1 8 5 )*/
  for (ListIterator<Integer> it=l.listIterator(l.size()); it.hasPrevious(); ) {
  Integer n = it.previous();
  if (n < 0) it.remove();
  else if (n%2 == 1) it.set(n+1);
} // l contient maintenant : ( 4 8 2 8 6 )
```

*Mise en œuvre des collections* : Le schéma de la page 46 (/* TODO */) indique les principales classes qui mettent en œuvre les collections. Parmi elles, il faut noter les cas particuliers de ```java PriorityQueue```, dont la méthode `add` insère les éléments à une position qui respecte une relation ordre, et de ```java EnumSet```, spécialisée pour les valeurs de types énumérés :

```java
enum Jour { LU , MA , ME , JE , VE , SA , DI };
EnumSet<Jour> s; // ensemble de jours
s = EnumSet.allOf(Jour.class);              // s : [LU, MA, ME, JE, VE, SA, DI]
s.remove(Jour.LU);                          // s : [MA, ME, JE, VE, SA, DI]
s = EnumSet.complementOf(s);                // s : [LU]
s = EnumSet.of(Jour.LU, Jour.MA, Jour.DI);  // s : [LU, MA, DI]
```

La classe ```java TreeSet``` implémente ```java NavigableSet```. Il est possible de fournir au constructeur un comparateur qui définit l’ordre des éléments de l’ensemble. Sans ce comparateur explicite, c’est l’ordre naturel des éléments qui est pris en compte :

```java
NavigableSet<Integer> s;
s = new TreeSet<>(); // ordre naturel
s.add(0); s.add(3); s.add(0); s.add(5); s.add(-1); // (-1, 0, 3, 5)
s = new TreeSet<>((i,j)->j-i); // ordre inverse
s.add(0); s.add(3); s.add(0); s.add(5); s.add(-1); // (5, 3, 0, -1)
```

=== Interface ```java Map```

Les collections usuelles du package `java.util` sont complétées par les _tableaux associatifs_, ou _map_, qui dérivent de l’interface ```java Map```. Les tableaux associatifs sont mis en œuvre par des classes également disponibles dans `java.util` :

#image("/assets/image-127.png")

L'interface ```java Map``` représente des collections de couples $("clé","valeur")$. Un couple $("clé","valeur")$ peut être manipulé par l’intermédiaire d’une interface interne à ```java Map``` nommée ```java Entry``` :

```java
public interface Map<K,V> { // extrait des méthodes de Map :
  V put(K key, V value);
  void putAll(Map<? extends K, ? extends V> m);
  void clear();
  V remove(Object key);
  int size();                           // nombre d’éléments
  boolean isEmpty();                    // test de tableau vide
  boolean containsKey(Object key);      // existence de clé
  boolean containsValue(Object value);  // existence de valeur
  V get(Object key);
  Set<K> keySet();                      // ensemble de clés
  Collection<V> values();               // collection de valeurs
  Set<Map.Entry<K, V>> entrySet();      // ensemble de couples
  default void forEach(BiConsumer<K, V> action) {/*...*/}
}
```
Les méthodes fondamentales sont `put`, `get` et `remove` . La méthode `put` ajoute un couple si la clé n’existe pas déjà, ou met à jour la valeur associée sinon. La méthode `get` renvoie la valeur associée une clé. La méthode `remove` supprime le couple associé à une clé :
#image("/assets/image-128.png")

Les méthodes `values`, `keySet` et `entrySet` permettent de récupérer les données d’un tableau
associatif sous forme de collection. Dans les trois cas, les modifications réalisées sur les vues
sont répercutées sur le tableau associatif d’origine :
#image("/assets/image-129.png")

La méthode `forEach` applique une lambda expression aux couples $("clé", "valeur")$ afin de réaliser un calcul sur toutes les valeurs du tableau :

```java
Map<String, Character> m =          /*création de {k1=a, k2=b, k3=b}*/ ;
Map<Character, String> mi =         /*mi : { }*/ ;
m.forEach( (k,v) -> mi.put(v,k) );  /*mi : {a=k1, b=k3}*/
```

Les autres méthodes de ```java Map``` sont détaillées dans la section 17.10 du manuel (page 470) /* TODO */.

=== Interfaces dérivées de ```java Map``` et mises en œuvre

*Interface ```java SortedMap```* : Représente des tableaux associatifs dont les clés sont munies d’une relation d’ordre total.

```java
public interface SortedMap<K,V> extends Map<K,V> {
  Comparator<? super K> comparator(); // comparateur utilisé
  SortedMap<K,V> subMap(K x, K y);    // les clés dans [x .. y[
  SortedMap<K,V> headMap(K k);        // les clés plus petites que k
  SortedMap<K,V> tailMap(K k);        // les clés plus grandes que k
  K firstKey();                       // la plus petite clé
  K lastKey();                        // la plus grande clé
}
```

*Interface ```java NavigableMap```* : Introduit des méthodes supplémentaires liées à l’ordre des clés qui permettent de manipuler les éléments plus finement.

*Mise en œuvre des tableaux associatifs* Les classes ```java HashMap``` et ```java Hashtable``` implémentent ```java Map```. Les références null en position de clé ou de valeur sont interdites avec ```java Hashtable``` et autorisées avec ```java HashMap```. La classe ```java LinkedHashMap``` garantit que le parcours des clés par itérateur correspond l’ordre d’insertion. Pour la classe ```java IdentityHashMap``` , c’est l’égalité de référence qui est utilisée pour repérer les clés. Enfin, la classe ```java EnumMap``` est dédiée aux clés de types énumérés :

```java
enum Jour { LU , MA , ME , JE , VE , SA , DI };
enum Day { MO , TU , WE , TH , FR , SA , SU };
Jour[] jours = Jour.values(); // valeurs du type Jour dans un tableau
Day [] days = Day. values(); // valeurs du type Day dans un tableau
EnumMap<Jour, Day> fr2en = new EnumMap<>(Jour.class); // Jour : type des clés
for (int i=0; i<jours.length; i++) fr2en.put(jours[i], days[i]);
// fr2en : {LU=MO, MA=TU, ME=WE, JE=TH, VE=FR, SA=SA, DI=SU}
```

La classe ```java TreeMap``` implémente ```java NavigableMap```. Son constructeur permet de fournir un comparateur de clés. Sans ce comparateur, c’est l’ordre naturel des clés qui s’applique.

=== Classe utilitaire ```java Collections```

La  classe utilitaire ```java Collections``` du package `java.util` rassemble des méthodes statiques qui s’appliquent à des collections et/ou qui renvoient des collections.

*Collections constantes* : Les méthodes préfixées par `empty`, `singleton` et `unmodifiable`, ainsi que la méthode `nCopies` fournissent des collections constantes, i.e. non modifiables :

```java
Collection c = Collections.emptyList(); // liste vide constante
Map m = Collections.singletonMap(5, "abc") // map constante (5->"abc")
c = Collections.nCopies(2, "abc"); // liste constante ("abc", "abc")
SortedSet<Integer> s = /*création de (-1, 3, 5, 7, 8)*/
s = Collections.unmodifiableSortedSet(s.subSet(4, 9)); // (5, 7, 8)
```

*Recherche, ajout et remplacement* : Les méthodes `min` et `max` fournissent un extremum selon un certain ordre. La méthode `binarySearch` fournit l’indice d’un élément dans une liste _triée_. Si le résultat est négatif, sa valeur absolue moins 1 correspond à l’indice d’insertion :

```java
List<Integer> l = /*création de (-1, 3, 5, 7, 8)*/
Integer min = Collections.min(l); // ordre naturel des entiers (min=-1)
min = Collections.min(l, (i,j)->j-i ); // ordre inverse (min=8)
Integer indice = Collections.binarySearch(l, 3); // 1 (indice de 3)
indice = Collections.binarySearch(l, 6); // -4 (6 insérable à l’indice 3)
```

La méthode `addAll` ajoute une série de valeurs dans une collection. La méthode `copy` permet de copier dans une liste tous les éléments d’une autre liste. La méthode `replaceAll` permet de remplacer toutes les occurrences d’un élément par un autre. Enfin la méthode `fill` permet de remplacer tous les éléments par un même élément répété :

```java
List<Integer> l = new ArrayList<>(); List<Integer> l2 = new ArrayList<>();
Collections.addAll(l, 7, -1, 9, 6, 7, -1, 2, 4, 6);
Collections.addAll(l2, 0, 6, 3);
Collections.copy(l, l2);          // l : (0, 6, 3, 6, 7, -1, 2, 4, 6)
Collections.replaceAll(l, 6, 3);  // l : (0, 3, 3, 3, 7, -1, 2, 4, 3)
Collections.fill(l, 3);           // l : (3, 3, 3, 3, 3, 3, 3, 3, 3)
```

Modification de l’ordre des éléments Les méthodes `reverse`, `rotate`, `shuffle`, `sort` et `swap` modifient l’ordre des éléments d’une liste :

```java
List<Integer> l = /*création de (6, 4, 7, 2, 1, 0, 8, 9, 5, 3)*/;
Collections.reverse(l);           // l : (3, 5, 9, 8, 0, 1, 2, 7, 4, 6)
Collections.rotate(l, 1);         // l : (6, 3, 5, 9, 8, 0, 1, 2, 7, 4)
Collections.rotate(l, 3);         // l : (2, 7, 4, 6, 3, 5, 9, 8, 0, 1)
Collections.shuffle(l);           // exemple l : (5, 1, 6, 0, 3, 7, 4, 2, 8, 9)
Collections.sort(l);              // l : (0, 1, 2, 3, 4, 5, 6, 7, 8, 9)
Collections.sort(l, (i,j)->j-i);  // l : (9, 8, 7, 6, 5, 4, 3, 2, 1, 0)
Collections.swap(l, 1, 5);        // l : (9, 4, 7, 6, 5, 8, 3, 2, 1, 0)
```
*Tests et comparaisons* : La méthode `disjoint` indique si deux collections n’ont aucun élément commun. La méthode frequency indique le nombre d’occurrences d’un objet :

```java
Collection<Integer> c1 = /*(6, 4, 7, 6, 1)*/, c2 = /*(0, 8, 9, 5, 3)*/;
boolean disjoints = Collections.disjoint(c1, c2); // true
int nb6 = Collections.frequency(c1, 6); // 2 (2 occurrences de 6 dans c1)
```

== Flots de données

Au cours de son exécution, un programme échange des données avec son environnement. Ces données constituent des flots de données, ou _stream_. Les données entrantes (_input stream_) sont reçues par le programme. Les données sortantes (_output stream_) sont émises :

#image("/assets/image-130.png")

=== API de gestion des flots

#image("/assets/image-131.png")

*Gestion des entrée/sorties* : Les classes ```java InputStream``` et ```java OutputStream``` représentent des flots d’octets. Les classes ```java Reader``` et ```java Writer``` représentent des flots de caractères.

*Gestion du système de fichiers* : Les fichiers sont des cas particuliers de sources et de cibles de flots. La classe ```java File``` permet de les manipuler. La classe ```java RandomAccessFile``` permet d’accéder à la fois en lecture et en écriture au contenu d’un fichier.

Analyse lexicale L’analyse lexicale consiste à transformer une série de caractères en série d’unités lexicales. Les classes ```java StreamTokenizer``` , ```java StringTokenizer``` et ```java Scanner``` permettent de créer des analyseurs lexicaux rudimentaires typiquement utiles pour analyser un flot entrant de caractères.

=== Flots d’octets (classes InputStream et OutputStream)

#image("/assets/image-132.png")

Lecture et écriture d’octets Les méthodes `read` de ```java InputStream``` et write de ```java Output```Stream permettent de lire et d’écrire des octets. La méthode `read` renvoie la valeur lue sous forme d’entier compris entre 0 et 255, ou -1 quand le flot est tari :
```java
InputStream is = /*initialisation quelconque...*/ ;
for (int octet = is.read(); octet != -1; octet = is.read())
  System.out.print(octet+ " "); // affichage de tous les octets du flot
```
La méthode `write` écrit une valeur d’octet (comprise entre 0 et 255) dans le flot sortant :
```java
OutputStream os = /*initialisation quelconque...*/ ;
os.write(254);    // écriture de 254
```
*Fermeture du flot* : La méthode `close` ferme le flot (entrant ou sortant) sur lequel elle est appelée. L’accès à un flot fermé provoque une exception de type ```java IOException```. Exemple :

```java
InputStream is = /*initialisation quelconque...*/ ;
int octet1 = is.read(); // Ok.
is.close();             // Fermeture de is
int octet2 = is.read(); // ERREUR (IOException)
```

*Actualisation du flot d’écriture* : La méthode `flush` de ```java OutputStream``` permet d’ordonner que les derniers octets envoyés dans le flot de données sortant via `write` soient effectivement envoyés vers la cible du flot de données.

*Navigation dans le flot lecture* : La méthode available de la classe ```java InputStream``` permet d’obtenir une estimation du nombre d’octets qui restent à lire. La méthode `skip` permet d’avancer de $n$ octets dans le sens de lecture. La méthode `mark` permet de marquer une position et la méthode `reset` permet d’y revenir. La méthode `markSupported` permet de savoir s’il est possible d’utiliser ces méthodes.

*Flots connectés à des fichiers* : Les classes ```java FileInputStream``` et ```java FileOutputStream``` représentent des flots d’octets reliés à des fichiers. Illustration, copie de fichier octet par octet :

```java
static void copie(String source, String cible) throws IOException {
  FileInputStream fis = new FileInputStream(source);    // ouverture flot entrant
  FileOutputStream fos = new FileOutputStream(cible);   // ouverture flot sortant
  for (int octet=fis.read(); octet!=-1; octet=fis.read()) // lecture de la source
  fos.write(octet);                                     // écriture dans la cible
  fis.close(); fos.close();                             // fermeture des flots
}
```

*Flots de sérialisation et de désérialisation* : La _sérialisation_ est l’opération qui consiste à transformer des données présentes en mémoire en une suite de valeurs élémentaires destinées à être stockées ou transmises. L’opération inverse est appelée _désérialisation_. En Java, les classes ```java ObjectOutputStream``` et ```java ObjectInputStream``` permettent de sérialiser et de désérialiser des objets ou des données primitives :

#image("/assets/image-133.png")

Les méthodes de ```java ObjectOutputStream``` permettent de sérialiser des données (objets ou valeurs primitives) et de les envoyer vers la cible (objet ```java OutputStream``` quelconque). La méthode `writeObject` permet de sérialiser un objet seulement s’il a le type ```java Serializable```. Seuls les attributs non ```java static``` et non ```java transient``` sont sérialisés. Les objets référencés par un objet sérialisé sont eux-mêmes transitivement sérialisés :

```java
class A implements Serializable {
  static int si = 5;    // non sérialisable
  transient int ti = 6; // non sérialisable
  int i = 7;
}
class B implements Serializable { A a = new A(); }
```
```java
FileOutputStream fos = new FileOutputStream("Dump.dat"); // cible
ObjectOutputStream oos = new ObjectOutputStream(fos); // sérialiseur
B b = new B(); // objet à sérialiser (référence un objet A)
oos.writeObject(b); // sérialisation de l’objet A référencé
```

Un objet ```java ObjectInputStream``` est le symétrique d’un objet ```java ObjectOutputStream``` . Il est connecté à objet ```java InputStream``` qui joue le rôle de source de désérialisation :
```java
FileInputStream fis = new FileInputStream("Dump.dat"); // source
ObjectInputStream ois = new ObjectInputStream(fis); // désérialiseur
B b = (B)ois.readObject(); // récupération de l’objet B
A a = b.a; // l’objet A associé a bien été récupéré aussi
```

*Flots encapsulés* : Les classes ```java FilterInputStream``` et ```java FilterOutputStream``` permettent d’encapsuler des flots et ne disposent d’aucune méthode spécifique. Elles n’ont pas d’autre intérêt que d’être héritées par des classes qui définissent des filtres sur le flot encapsulé :

#image("/assets/image-134.png")

Les classes ```java BufferedInputStream``` et ```java BufferedOutputStream``` rajoutent au flot qu’elles encapsulent la possibilité d’accéder aux données par l’intermédiaire de tableaux de mémoire tampon interne (_buffers_). L’accès bufferisé aux flots de données est particulièrement recommandé quand la source ou la cible du flot est un fichier. Illustration :

```java
static void copie(String source, String cible) throws IOException {
  // bufferisation des entrées/sorties :
  BufferedInputStream bis = new BufferedInputStream (new FileInputStream(source));
  BufferedOutputStream bos = new BufferedOutputStream(new FileOutputStream(cible));
  for (int octet=bis.read(); octet!=-1; octet=bis.read())
    bos.write(octet);
  bis.close(); bos.close();
}
```

Les classes ```java DataInputStream``` et ```java DataOutputStream``` rajoutent au flot qu’elles encapsulent la possibilité de lire et d’écrire directement des données primitives sans passer par la décomposition manuelle en octets. Elles disposent donc de méthodes dédiées à la lecture ou à l’écriture de chaque type primitif. Exemples :
```java
// méthode de la classe DataInputStream :
public boolean readBoolean() throws IOException {/*...*/}
```
```java
// méthode symétrique de la classe DataOutputStream :
public void writeBoolean(boolean v) throws IOException {/*...*/}
```
La classe ```java PrintStream``` rajoute au flot sortant de données qu’elle encapsule la possibilité d’écrire plus simplement des données de différents types et éventuellement formatées (selon une représentation usuelle de ces données). Exemples :

```java
void print (boolean b) {/*...*/}
void println(boolean b) {/*...*/}
void print (Object o) {/*...*/}
void println(Object o) {/*...*/}
// ...
void println() {/*...*/} // retour à la ligne seul
PrintStream printf(String format, Object ... args) {/*...*/}
```

=== Flots de caractères (classes ```java Reader``` et ```java Writer```)

#image("/assets/image-135.png")

La manipulation des flots de caractères avec ```java Reader``` et ```java Writer``` est très proche de la manipulation des flots d’octets avec ```java InputStream``` et ```java OutputStream``` :
#table(
  columns: (20%, 40%, 40%),
  align: center + horizon,
  [],
  [
    ```java InputStream``` / ```java Reader```
  ],
  [
    ```java OutputStream``` / ```java Writer```
  ],

  "lecture/écriture", ```java read()```, ```java write(int)```,
  "fermeture", ```java close()```, ```java close()```,
  "actualisation", [--], ```java flush()```,
  "navigation",
  [
    ```java available()``` / ```java ready()``` \
    ```java skip(long)``` \
    ```java reset()``` \
    ```java mark(int)``` \
    ```java markSupported()``` \
  ],
  [--],
)

*Connexion à un flot d’octets* : Les classes ```java InputStreamReader``` et ```java OutputStreamWriter``` permettent l’accès par caractères à des flots d’octets. Les classes ```java FileReader``` et ```java FileWriter``` en dérivent et représentent des flots de caractères connectés à des fichiers :

```java
InputStreamReader isr = new FileReader("fichier.txt");
for (int in = isr.read(); in != -1; in = isr.read()) {
  char c = (char)in; /*...*/
}
isr.close();
```

*Flots de caractères bufferisés* : Les classes ```java BufferedReader``` et ```java BufferedWriter``` encapsulent un flot de caractères et rajoutent à ce flot la possibilité d’accéder aux données qu’il véhicule par l’intermédiaire de tableaux de mémoire tampon interne (_buffers_). Ces classes introduisent la notion de _ligne de texte_ avec les méthodes `readLine` et `newLine`.

```java
static void copie(String source, String cible) throws IOException {
  BufferedReader br = new BufferedReader(new FileReader(source));
  BufferedWriter bw = new BufferedWriter(new FileWriter(cible));
  for (String ligne=br.readLine(); ligne!=null; ligne=br.readLine()) {
    bw.write(ligne);
    bw.newLine();
  }
  br.close(); bw.close();
}
```
=== Fichiers
Un fichier peut être désigné par l’intermédiaire d’un _descripteur_ de type ```java File``` qui rassemble toutes ses caractéristiques. Un objet ```java File``` peut également décrire un répertoire.

*Constructeurs, noms et chemins d’accès* : La classe ```java File``` dispose de constructeurs qui permettent de définir le nom du fichier, avec ou sans le détail du chemin d’accès :

```java
File f1 = new File("rWork/fich");       // nom relatif
File f2 = new File("/test/files/fich"); // nom absolu (depuis la racine)
```
Les méthodes `getName`, `getPath` permettent de récupérer le nom et le chemin d’accès d’un fichier. Les méthodes `getParent` et `getParentFile` permettent d’obtenir le répertoire parent d’un fichier ou d’un répertoire.

*Manipulation* : La méthode `createNewFile` permet de créer un fichier vide. La méthode `mkdir` permet de créer un répertoire vide. Dans l’exemple suivant, `/test` est le répertoire courant :
#text(size: 10pt)[
  ```java
  File f = new File("fWork"); f.createNewFile();  // création du fichier /test/fWork
  f = new File("rWork"); f.mkdir();               // création du répertoire /test/rWork
  ```
]

La méthode `delete` permet de supprimer le fichier ou le répertoire ciblé. La méthode `deleteOnExit` permet de reporter la suppression à la fin du programme. Les méthodes suivantes permettent de consulter et de mettre à jour les caractéristiques de la cible du descripteur :

```java
public boolean exists()         {/*...*/} // test d’existence
public boolean isDirectory()    {/*...*/} // test de répertoire
public boolean isFile()         {/*...*/} // test de fichier
public long length()            {/*...*/} // taille
public long lastModified()      {/*...*/} // date de modification
public boolean canExecute()     {/*...*/} // droit en exécution
public boolean canRead()        {/*...*/} // droit en lecture
public boolean canWrite()       {/*...*/} // droit en écriture
public boolean renameTo(File f) {/*...*/} // renommage
```

*Accès au contenu d’un répertoire* : Le contenu d’un répertoire peut être obtenu par les méthodes `list` (résultat de type ```java String[]```) et `listFiles` (résultat de type ```java File[]```).

=== Canaux standards
Les canaux standards sont fournis par les attributs `in` (entrée), `out` (sortie normale) et `err` (sortie d’erreur) de la classe utilitaire `System`. Les méthodes `setIn`, `setOut` et `setErr` de la classe `System` permettent de les rediriger.

=== Analyse lexicale

Un analyseur lexical (ou _lexer_) est un programme qui transforme une séquence de caractères en séquence d’unités lexicales (e.g. nombre, mot, parenthèses, etc.). En Java, les classes ```java StreamTokenizer```, ```java Scanner``` et ```java StringTokenizer``` sont des formes rudimentaires de _lexers_.

*Analyse lexicale avec ```java StreamTokenizer```* : Les unités lexicales reconnaissables par la classe ```java StreamTokenizer``` sont des mots, des nombres, des commentaires, les fins de lignes, et les fins de fichiers. Les unités lexicales récupérables sont les mots et les nombres. Le constructeur prend en paramètre le ﬂot de données à analyser. Pour plus de détails, voir l’exemple de la section 18.7 du manuel page 532 /* TODO */.

*Analyse lexicale avec ```java Scanner```* : Les unités lexicales récupérables par ```java Scanner``` sont des valeurs primitives et des mots séparés par des délimiteurs. Les constructeurs permettent de fournir la source des données à analyser (ﬂot de données, fichier ou simple chaîne). La méthode `close` permet de fermer la source à la fin de l’analyse. La méthode `hasNext` indique si une chaîne peut être lue et la méthode `next` permet de la récupérer. Illustration :

```java
String source = "Ce qui se concoit bien s’énonce clairement."; // source
Scanner sc = new Scanner(source); // scanner de la source
List<String> mots = new ArrayList<>(); // liste de mots extraits de la source
while (sc.hasNext()) mots.add(sc.next()); // extraction
sc.close(); // mots : [Ce, qui, se, concoit, bien, s’énonce, clairement.]
```

Les méthodes `next` et `hasNext` sont déclinées en versions dédiées à la reconnaissance des valeurs primitives et des grands entiers de type ```java BigInteger``` et ```java BigDecimal``` . La méthode `useDelimiter` permet de modifier les délimiteurs par défaut (_i.e._ les espaces) grâce à une expression régulière. Illustration :
```java
String source = "12: 18 :17 : 3:5:96 :: 5 : : :33"; // source
Scanner sc = new Scanner(source); // scanner de la source
sc.useDelimiter("(\\s*:\\s*)+"); // séparateurs (2 points entourés d’espaces)
List<Integer> nb = new ArrayList<>(); // nombres extraits de la source
while (sc.hasNext()) // il reste quelque chose à lire...
  if (sc.hasNextInt()) // ...et il s’agit d’un nombre
    nb.add(sc.nextInt()); // extraction du nombre
  else sc.next(); // on ignore ce qui n’est pas un nombre
sc.close(); // nb : [12, 18, 17, 3, 5, 96, 5, 33]
```

La méthode `reset` permet de revenir aux délimiteurs par défaut (i.e. les espaces). La méthode `findInLine` permet de rechercher une chaîne correspondant à une expression régulière, la méthode `findWithinHorizon` rajoute une limite cette recherche, et la méthode `skip` permet de repositionner le scanner au delà de la chaîne recherchée.

*Analyse lexicale avec ```java StringTokenizer```* : Les unités lexicales récupérables par ```java StringTokenizer``` sont des mots séparés par des délimiteurs. La classe ```java StringTokenizer``` peut être avantageusement remplacée par les méthodes de la classe ```java String```, notamment la méthode `split` (cf. exemple de la section 18.7 du manuel page 532). /* TODO */

== Programmation concurrente

La programmation concurrente est un paradigme de programmation qui consiste à définir les programmes comme des _séquences d’instructions_ réalisées en _parallèle_. Ces séquences peuvent constituer soit des _processus_, soit des _fils d’exécution_ (_thread_) qui s’exécutent en parallèle au sein même d’un processus :
#image("/assets/image-136.png")

*Préemption* : Une application Java contient au minimum un fil d’exécution principal (_main thread_) en plus des fils systèmes chargés notamment de la gestion de la mémoire. En temps partagé sur un processeur, l’exécution des fils est faite par étapes entrelacées grâce au principe de _préemption_ des systèmes d’exploitation multitâches :
#align(center)[
  #image("/assets/image-137.png", height: 100pt)
]

Un ordonnanceur (ou _scheduler_) est un programme chargé de définir les étapes d’exécution des fils à entrelacer conformément au principe de préemption. Pour réaliser son travail, l’ordonnanceur prend en compte diﬀérents critères, dont la _priorité_ des fils d’exécution.

*Démon* : Un démon (ou _daemon_) est un fil qui s’exécute en arrière-plan, qui ne nécessite pas de contrôle par l’utilisateur, et qui met typiquement en œuvre un service système.

=== Types ```java Runnable``` et ```java Thread```
Pour définir un fil d’exécution, il faut avant tout définir la séquence d’instructions qui devra être exécutée en parallèle. En Java, cette séquence est spécifiée par la méthode abstraite `run` de l’interface fonctionnelle ```java Runnable``` :
```java
interface Runnable { public abstract void run(); }
```
La classe ```java Thread``` implémente ```java Runnable``` et représente un fil d’exécution dont la méthode `run` ne fait rien par défaut. Il existe quatre façons de créer une instance de type ```java Thread``` avec une méthode `run` qui fait quelque chose :
```java
// Méthode 1.
class A implements Runnable { public void run() { /*...*/ } }
Thread t = new Thread(new A()); // délégation de run à l’instance de A
// Méthode 2.
Thread t = new Thread(new Runnable() { public void run() {/*...*/} });
// Méthode 3.
Thread t = new Thread(() -> { /*...*/ });
// Méthode 4.
class A extends Thread { public void run() { /*...*/ } }
Thread t = new A();
```
=== États d’exécution
Une fois créé, un objet ```java Thread``` n’est _pas encore démarré_. Pour le démarrer, il faut appeler la méthode `start`, qui exécute alors en parallèle la méthode `run`. Tous les états possibles d’un fil d’exécution sont définis par le type énuméré ```java State``` :
```java
public enum State {
  NEW,            // non démarré
  RUNNABLE,       // démarré (éventuellement en pause par l’ordonnanceur)
  BLOCKED,        // en attente de libération d’une ressource partagée
  WAITING,        // en attente non limitée
  TIMED_WAITING,  // en attente limitée
  TERMINATED;     // terminé
}
```

#image("/assets/image-138.png")

Au cours de son exécution, un fil peut être mis en pause par l’ordonnanceur (sous-état inactif de l’état ```java RUNNABLE```). La méthode statique `yield` de la classe ```java Thread``` permet de demander à l’ordonnanceur de faire son possible pour activer un autre fil d’exécution :
```java
Thread.yield(); /*demande de sortie CPU*/
```
La méthode statique `currentThread` de la classe ```java Thread``` permet de récupérer la description du fil qui est en train d’exécuter l’appel de cette méthode :
```java
Thread t = Thread.currentThread(); /*thread qui exécute run*/
```
L’état d’un fil est fourni par `getState`. La méthode `isAlive` indique si le fil est encore en cours d’exécution. Un fil est caractérisé par une priorité et peut être défini comme un démon ou comme un fil standard. Les caractéristiques d’un fil sont transmises aux fils créés depuis ce fil et peuvent ensuite être mises à jour. Un fil est terminé quand la méthode `run` qu’il exécute est elle-même terminée. Un programme est terminé quand _tous_ ses fils _normaux_ sont eux-mêmes terminés (i.e. les démons ne sont pas pris en compte).

=== Attente
La méthode statique `sleep` de la classe ```java Thread``` permet de mettre en pause le fil qui exécute l’appel de cette méthode pour une durée fournie en paramètre (en millisecondes) :
```java
Thread.sleep(1000); /*mise en pause de run pendant 1 seconde*/
```

La méthode `join` de la classe ```java Thread``` permet de mettre un fil d’exécution en attente (le fil qui exécute `join`) de la fin de l’exécution d’un autre fil (le receveur de `join`). Elle prend éventuellement un paramètre indiquant le temps maximum d’attente :
```java
Thread t = new Thread(() -> { /*...*/ }); // création de t
t.start(); t.join(); // démarrage de t puis mise en attente de la fin de t
```

=== Interruption
La méthode `interrupt` de la classe Thread permet de _demander_ à un fil d’exécution d’interrompre son exécution. Il s’agit bien d’une demande et le fil qui reçoit cette demande reste responsable de sa prise en compte. Lorsque le fil d’exécution que l’on tente d’interrompre est en attente, une exception de type ```java InterruptedException``` est soulevée et interrompt l’attente :
```java
Thread t = new Thread( ()->{ /*...*/
                              try { Thread.sleep(1000); }
                              catch (InterruptedException e) {
                                /*réaction à l’interruption...*/
                              }
                              /*...*/ 
                            });
t.start(); /*suite du programme...*/ t.interrupt(); // interruption de t
```
Lorsque le ﬁl d’exécution que l’on tente d’interrompre est actif, la demande d’interruption lui est transmise mais il n’est pas interrompu. La méthode statique `interrupted` de la classe ```java Thread``` indique si une demande d’interruption a été transmise :
```java
Thread t = new Thread(() -> { /*...*/
                              if (Thread.interrupted()) {
                                /*réaction à l’interruption...*/
                              }
                              /*...*/
                            });
t.start(); /*suite du programme...*/ t.interrupt(); // interruption de t
```
La méthode d’instance `isInterrupted` permet de savoir si une interruption a été demandée. Contrairement à `interrupted`, elle ne supprime pas l’indication de la demande.

=== Synchronisation
