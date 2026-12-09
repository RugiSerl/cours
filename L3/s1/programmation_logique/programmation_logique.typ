#import "../../../common/template.typ": *
#show: template.with(
  auteur: [Raphaël Glet],
  cours: [Programmation logique et Intelligence Artificielle],
  semestre: [S1],
  annee: [2026],
)
#show link: text.with(fill: blue)
#set heading(numbering: "1.")


== Introduction

#def("Test de turing")[
  *Test de turing* : test où un participant doit deviner si son interlocuteur est une machine ou un humain.
]
=== IA symbolique, première approche pour « faire raisonner une machine »

En *IA symbolique*, les connaissances de base et le raisonnement sont explicitement représentés par :
- Des faits (à valeur logique)
- Des termes à base de symboles
- Des règles logiques
- Un moteur de calcul/raisonnement (ex: syllogisme=_modus ponens_)

#def("complétude")[
  Un algorithme est *complet* quand il permet de trouver toutes les solutions à un problème.
]

#rk[
  Lorsqu'on utilise une heuristique, on n'a pas nécéssairement la *complétude* et l'*optimalité*
]

=== Machine learning et réseaux de neurones (histoire)
- 1943 : Proposition du modèle de neurone formel/artificiel (McCulloch et Pitts)
- 1957 : Invention du *Perceptron*
  - Premier algorithme d'apprentissage supervisé, qui permet de faire une classification binaire (en deux catégories). Il s'agit d'un réseau simple couche.
  - L'algorithme apprend les règles à partir d'exemples.
  - Limitations : Il n'est pas capable de résoudre des problèmes *non linéairement séparables* (ex : Xor)
- 1986 : L'invention de l'algorithme de *rétropropagation de l'erreur* permet de développer les *MLP* (perceptrons multi-couches)
  - Limites : Nécéssite une puissance de calcul et une quantité de données indisponibles en 86.
- 2010 : La puissance des ordinateurs et les données disponibles permettent la progression du deep learning (MLP avec au moins deux couches cachées)
- 2014 : Apparition des *Generative Adversarial Networks* (GAN)
  - On met deux réseaux en compétition : *générateur* et *discriminateur* $=>$ Pas besoin de superviser l'apprentissage.
- 2017 : Invention de l'architecture *Transformer*
  - Prise du contexte d'un mot pour lui donner du *sens* (vectorisation des mots)
  - permettent le fonctionnement des llm.
- 2018 : BERT (Google) : "Bidirectionnal Encoder Representations from Transformer", utile pour la compréhension d'un texte.
- #[GPT "Generative Pre-Trained transformer", unidirectionnel, plutôt pour la génération de texte. \ $=>$ Donc en gros, pour comprendre un texte, il faut du *bidirectionnel*, mais pour en générer, il suffit de faire *unidirectionnel*.]

On utilise donc un mélange des deux avec l'intelligence *neuro-symbolique*

= Systèmes experts et Prolog
== Systèmes experts
#def("système expert")[
  Un *système expert* est l'ensemble de :
  - Une *base de faits* (connaissances de base)
  - Une *base de règles* pour décrire comment apprendre et raisonner
  - Un *moteur d'inférence* pour :
    - Permettre l'obtention d'une réponse recherchée
    - Obtenir toutes les connaissances sur notre univers
]

#exemple[
  dans l'univers des chats

  #figure(caption: none)[
    #align(center)[
      #rect()[
        #underline[*Système expert*]
        #rect(stroke: blue)[
          #underline[*base de faits*]
          - tim est un chat.
          - tom est un chat.
          - tim est le père de félix.
        ]
        #rect(stroke: yellow)[
          #underline[*base de règles*]
          - La propriété d'être un chat se transmet de père en fils.
          - Tous les chats miaulent.
        ]
      ]
    ]
  ]<universchats>


  $=>$ De la base de faits initiale, en appliquant les règles avec un moteur d'inférence adapté, on peut déduire :
  - félix est un chat
  - tim, tom et félix miaulent

]

#rk[
  La *base de faits* peut parfois être difficile à placer parce qu'on peut ne pas tous être d'accord.
]

Pour les moteurs, il existe plusieurs logiques du raisonnement :
- Logique du premier ordre (ex: $forall x (exists y (x->y))$)
- logique d'ordre supérieur, logiques modales

#block(breakable: false)[
  Dans la logique du premier ordre, on a des *Formules*...
  - ... elles même composées de *prédicats* ...
    - ... eux mêmes appliqué à des *termes*...
    - ... et construits à base de *fonctions* et *variables*
  - ... de *connecteurs logiques* (et, ou, non)...
  - ... et de *quantificateurs* ($exists, forall$)
]

#exemple[
  - $forall x P(x)$
  - $forall x (exists y ("humain"(x) and "père"(y, x)->"humain"(x)))$
]

== Prolog
=== Présentation
Le *prolang* implémente le processus de démonstration dans le cadre de la *logique du premier ordre*.

- Il y a plusieurs versions d'interpréteurs/compilateurs, mais aussi de syntaxe ("syntaxe marseille"/"syntaxe Edinburgh") (On utilisera la "syntaxe Edinburgh")
- En TP on utilisera ECLiPSe

#exemple[
  Utilisation de Prolog par rapport à notre exemple des chats

  #grid(
    columns: (1fr, 1fr),

    rect[
      #underline[*Dans le calcul des prédicats*]
      #rect(stroke: blue)[
        #underline[*base de faits*]
        - chat(tim).
        - chat(tom).
        - pere(tim, felix).
      ]
      #rect(stroke: yellow)[
        #underline[*base de règles*]
        - $forall y (exists x ("chat"(x) and "pere"(x, y) -> "chat"(y)))$
        - $forall x ("chat"(x) -> "miaule"(x))$
      ]
    ],
    rect[
      #underline[*Dans Prolog*]
      #rect(stroke: blue)[
        #underline[*base de faits*]
        - ```prolog chat(tim). ```
        - ```prolog chat(tom). ```
        - ```prolog pere(tim, felix). ```
      ]
      #rect(stroke: yellow)[
        #underline[*base de règles*]
        - ```prolog chat(Y) :- pere(X, Y), chat(X)```
        - ```prolog miaule(X) :- chat(X)```
      ]
    ],
  )
]


#rk[
  Les variables commencent par une *majuscule* et les constantes par une *minuscule*.
]

#let qr(question, reponse) = table(
  columns: (1fr, 1fr),
  [Question], [Réponse],
  question, reponse,
)

Ensuite on va pouvoir exécuter le programme, c'est-à-dire lui *poser des questions* :
- Tim est-il un chat ?
#qr(```prolog chat(tim)```, "Yes")
- Existe-t-il un chat (qui serait X) dans mon univers ?
#qr(```prolog chat(X)```, [
  `X = tim(Yes, solution 1)
X = tom(Yes, solution 2)
X = felix(Yes, solution 3)`
])
- Est-ce que Tom miaule ?
#qr(```prolog miaule(tom)```, `Yes`)
- Titi est-il un chat ?
#qr(```prolog chat(titi)```, `Yes`)

=== Syntaxe du langage

#def("fait")[Un *fait* est un énoncé de propriété ou de relation ("prédicat" unaire ou $n$-aire).]

En prolog, un fait est un littéral suivi du symbole ".".

Ainsi :
$
  underbracket(overbracket("chat(tim)", "littéral") overbracket(., "point"), "fait")
$

#def("terme")[Un *terme* peut être défini par induction]
- Cas de base : *terme atomique* (d'arité 0) (ex : tim, tom, felix, X, ...)
- Induction : *terme construit* à partir d'autre termes (ex : _avion_(brest, orly, af325))

#rk[
  Un *terme atomique* peut être soit :
  - Un terme logique instancié : *constante symbolique* (tim, tom)
  - *variable logique quantifié universellement* (X) dans les faits
  - *variable logique quantifié existentiellement* (X) dans les buts/questions
]

#rk[
  Les termes sont le *seul* type de donnée en prolog. Ils sont très généraux et permettent des ensembles infinis d'objets (comme les _entiers de Peano_, en utilisant des termes récursifs)
]

Un terme peut être représent par un *arbre* (étant donné qu'il est défini par induction). Les termes atomiques sont les feuilles et les termes construits sont les noeuds

#exemple[
  #align(center)[
    #barebone_tree[
      - avion
        - brest
        - orly
        - af325
    ]
  ]
]

Une *règle* Prolog code une implication logique.

On a donc :
$
  underbrace(#[```prolog r(X)```], "tête/conclusion") #[:-] underbrace(#[```prolog p(X)```], "corps/prémisse") <=> forall x (p(x) -> r(X))
$

On peut le voir de la manière suivante :
- _on a ```prolog r(X)``` si on a ```prolog p(X)```._
- ou encore, _$forall x$ (pour démontrer ```prolog r(X)```, il faut démontrer ```prolog p(X)```)_

#rk[
  On peut séparer les prémisse par un ",", qui joue le rôle de conjonction ($and$)
]

#def("Close de Horn")[Une *close de Horn* est une *forme normale disjonctive* possédant *un seul terme positif*]

#rk[
  Une règle Prolog peut être transformée en une *clause de Horn*.

  $#[```prolog r(X) :- p1(X), p2(X), ..., pn(X)```] &<=>
  forall x (p_1(x) and p_2(x) and ... and p_n(x) and not r(x)) \
  &<=> forall x (not p_1(x) or not p_2(x) or ... or not p_n(x) or r(x))$
]

Une clause de Horn est semi-décidable, ce qui est donc pratique pour calculer nos règles Prolog !

=== Le moteur d'inférence Prolog (fonctionnement)
Le moteur d'inférence Prolog procède par effacement des buts par *substitution*. Il va donc construire un *arbre de recherche*. L'algorithme est le suivant sur #link(<universchats>)[l'univers des chats]:
#align(center)[
  #barebone_tree[
    - ```prolog miaule(felix)```
      - ```prolog chat(felix)```
        - #strike("axiome " + ```prolog chat(felix)```)
        - ```prolog pere(X, felix), chat(X)```
          - #underline(```prolog pere(tim,felix)```)
          - #underline(```prolog chat(tim)```)
  ]
]

#def("substitution")[Une *substitution* est un ensemble fini de couples $(X_i, t_i)$ tel que :
  - $X_i$ est une *variable*
  - $t_i$ est un *terme*
  - $forall (i, j), i != j$ on a $(X_i != X_j)$
  - $X_i$ n'apparait dans aucun $t_i$ pour tout $i != j$
]

On note une substitution $S = {(X_i, t_i)}$, et on note $T_S$ l'application de la substitution $S$ au terme $T$.

#exemple[
  Si $T= #[```prolog avion(X,paris,af123)```]$ et $S={(X, #[```prolog rennes```])}$, on aura alors : $T_S = #[```prolog avion(rennes,paris,af123)```]$
]


#def("instance")[
  Un terme $T_1$ est une *instance* d'un terme $T_2$ si il existe une substitution $S$ telle que $T_1 = T_2_S$. $T_2$ est alors *plus général* que $T_1$
]

#def("instance commune")[
  Un terme $T$ est une *instance commune* de $T_1$ et $T_2$ si $T$ est une instance de $T_1$ et $T_2$. On dit que la fonction de substitution $S$ utilisée est l'*unificateur*, et que deux termes ayant au moins une instance commune sont *unifiables*.
]

#rk[
  L'existence d'*un unificateur* entre deux termes implique l'existence de *plusieurs autres*.

  $=>$ Il existe donc un *unificateur minimal unique* qui donne l'instance commune la *plus générale*.
]

=== Algorithme de Robinson

L'algorithme de Robinson calcule l'unificateur minimal de deux termes s'ils sont unifiables, et rend échec sinon. Voici son pseudo-code :

```
(1) Choix d'un but dans la résolvante
(2) Recherche d'une clause dont la tête s'unifie avec le but : soit U l'unificateur.
  - S'il y a d'autres alternatives (clauses possibles) on les mémorise pour y revenir ultérieurement après échec ou succès.
  - S'il n'y a pas de solution on reprend avec échec
(3) Appliquer la substitution U au corps de la clause et aux buts restants de la résolvante
(4) Remplacer le but choisi par le corps substitué de la clause (qui peut être vide)
(5) S'il n'y a plus de but à effacer (résolvante vide) on reprend avec un succès : Prolog rend ainsi toutes les solutions. Sinon, on recommence en (1) le processus d'effacement pour les buts restants ainsi substitués.
```

#exemple[
  ```prolog
  pere(jean,paul).
  pere(paul,martin).
  pere(luc,marie).

  mere(marie,martin).
  mere(sylvie,paul).
  mere(beatrice,marie).

  parent(X,Y) :- pere(X,Y).
  parent(X,Y) :- mere(X,Y).

  grandpere(X,Y) :- pere(X,Z), parent(Z,Y).
  ```

  Question :
  ```prolog
  grandpere(X,martin)
  ```

  On a donc :
  #align(center)[
    #barebone_tree(text-size: 6pt)[
      - ```prolog grandpere(X,martin)```
        - ```prolog pere(X,Y), parent(Y,martin)```
          - ```prolog parent(paul,martin)```
            - ```prolog pere(paul,martin)```
              - #underline([Succès X=jean])
            - ```prolog mere(paul,martin)``` \ échec
          - ```prolog parent(martin,martin)```
            - ```prolog pere(martin,martin)``` \ echec
            - ```prolog mere(martin,martin)``` \ echec
          - ```prolog parent(marie,martin)```
            - ```prolog pere(marie,martin)``` \ echec
            - ```prolog mere(marie,martin)```
              - #underline([succès X=luc])
    ]
  ]
  On a alors les deux réponses : X=jean et X=luc.
]

=== Prédicats récursifs

On peut définir un prédicat de manière *récursive*, en prenant garde à tout de même définir un cas d'arrêt.

#exemple[
  #codly(annotations: (
    (start: 1, end: 1, content: block([Cas de base])),
    (start: 2, end: 2, content: block([Cas récursif])),
  ))
  ```prolog
  ancetre(X,Y) :- parent(X,Y)
  ancetre(X,Y) :- parent(X,Z), ancetre(Z,Y)
  ```
]



```prolog
parent(jean,louis).
parent(louis,anne).
ancetre(X,Y) :- parent(X,Y).
ancetre(X,Y) :- parent(X,Z), ancetre(Z,Y).
```

On souhaite connaître ```prolog ancetre(jean,louis)```
#align(center)[
  #barebone_tree(min-gap: 2)[
    - ```prolog ancetre(jean,louis)```
      - ```prolog parent(jean,louis)```
        - $emptyset$
      - ```prolog parent(jean,X), ancetre(X,louis)```
        + ```prolog X=Louis```
        - ```prolog ancetre(louis,louis)```
          - ```prolog parent(louis,louis)```
            - échec
          - ```prolog parent(louis,Y),ancetre(Y,louis)```
            + ```prolog Y=anne```
            - ```prolog ancetre(anne,louis)```
              - ```prolog parent(anne,louis)```
                - échec
              - ```prolog parent(anne,Z), ancetre(Z,anne```
                - échec
  ]
]

On décide maintenant de modifier le code pour définir `ancetre` en mettant `ancetre` en premier :

#codly(
  highlighted-lines: (4,),
)

```prolog
parent(jean,louis).
parent(louis,anne).
ancetre(X,Y) :- parent(X,Y).
ancetre(X,Y) :- ancetre(Z,Y), parent(X,Z).
```
#align(center)[
  #barebone_tree[
    - ```prolog ancetre(jean,louis)```
      - ```prolog parent(jean,louis)```
        - $emptyset$
      - ```prolog ancetre(X,louis), parent(jean,X)```
        - ```prolog parent(X,louis), parent(jean,X)```
          + ```prolog X=jean```
          - ```prolog parent(jean,jean)```
            - échec
        - ```prolog ancetre(X,louis), parent(Y,X), parent(jean,Y)```
          + ...
          - #underline([Boucle infinie !])
  ]
]

#rk[
  On a une boucle infinie !
]

Maintenant on inverse la condition d'arrêt et le cas récursif :

#codly(
  highlighted-lines: (3, 4),
)

```prolog
parent(jean,louis).
parent(louis,anne).
ancetre(X,Y) :- ancetre(Z,Y), parent(X,Z).
ancetre(X,Y) :- parent(X,Y).
```

#barebone_tree[
  - ```prolog ancetre(jean,louis)```
    - ```prolog ancetre(X,louis), parent(jean,X)```
      - ```prolog ancetre(Y,louis), parent(X,Y), parent(jean,X)```
        + ...
        - #underline([Boucle infinie])
        - ```prolog parent(X,louis), parent(jean,X)``` (en attente ...)
      - ```prolog parent(jean,louis)``` (en attente ...)
]

#rk[
  On a de nouveau une boucle infinie, *ET* en plus on ne renvoie aucune solution.
]

$=>$ Il faut donc toujours commencer par son cas d'arrêt !

=== Le prédicat de non unification "`\=`"

Mise en situation : on cherche à définir la relation qui définit si deux variables sont frères. On a alors :

```prolog
frere(X,Y) :- parent(Z,X), parent(Z,Y), homme(X).
```

#rk[
  Le problème avec ce prédicat est qu'il est valide même lorsque X=Y. On peut donc considérer que chaque homme est frère avec lui-même.
]

Si on veut indiquer explicitement que l'on ne veut pas unifier deux variables (ici X et Y), on peut rajouter le *prédicat prédéfini* "`\=`"

On aura donc :
```prolog
frere(X,Y) :- parent(Z,X), parent(Z,Y), X\=Y, homme(X).
```

=== Listes

On peut définir une liste en prolog de deux manières :

- De façon exhaustive en énumérant tous ses éléments : [$e_1$, $e_2$, ..., $e_n$]
- Avec sa tête et sa queue : `[tete|queue]`

La liste vide s'écrit : `[]`.

#exemple[
  Voici des exemples de listes :

  ```prolog []```, ```prolog [tom,felix, X]```, ```prolog [1,2,3|queue]```, ...

  Voici un exemple d'utilisation des listes :
  ```prolog
  enfants(jean,[louis,anne,tom]).
  enfants(marie,[tom,anne]).
  enfants(lucie,[louis,pierre]).

  parent(X,Y) :- enfants(X,L), member(Y,L).
  enfant(X,Y) :- enfants(Y,L), member(X,L).
  ``` <exlistes>
]



Le prédicat ```prolog member``` est un autre *prédicat prédéfini* (comme le `\=`)

Voici une illustration du fonctionnement de la fonction ```prolog member``` :
#align(center)[
  #barebone_tree[
    - ```prolog member(X,[1,2,3]).```
      - Succès X=1
      - ```prolog member(X,[2,3])```
        - Succès X=2
        - ```prolog member(X,[3])```
          - Succès X=3
          - ```prolog member(X,[])```
            - échec
  ]
]

#rk[
  Si on utilise `member(X,[1,3,1])`, on va avoir deux succès avec X=1

  #align(center)[
    #barebone_tree[
      - ```prolog member(X,[1,2,1]).```
        - Succès X=1
        - ```prolog member(X,[2,1])```
          - Succès X=2
          - ```prolog member(X,[1])```
            - Succès X=1
            - ```prolog member(X,[])```
              - échec
    ]
  ]
]

Pour revenir sur #link(<exlistes>)[notre exemple sur les listes], cherchons à résoudre ```prolog parent(marie,E).``` :
#align(center)[
  #barebone_tree[
    - ```prolog parent(marie,E)```
      - ```prolog enfant(marie,L), member(E,L)```
        + ```prolog L=[tom,anne]```
        - ```prolog member(E,[tom,anne])```
          - Succès ```prolog E=tom```
          - ```prolog member(E,[anne])```
            - Succès ```prolog E=anne```
            - ```prolog member(E,[])```
              - échec
  ]
]

=== Les entrées/sorties en Prolog

Les entrées sorties en Prolog sont obtenues à l'aide de *prédicats prédéfinis*

#exemple

```prolog
write('c'), writeln(5), write("bonjour").
```
`c5
bonjour`

```prolog
X = tim, writeln(X), write([a,b,c]).
```
`tim
[a,b,c]`

Pour lire un terme, on utilise *read*

```prolog
read(X)
```

=== Arithmétique sur les nombres en Prolog

#def("calcul arithmétique")[
  Un *calcul arithmétique* est une *expression* construite avec `+`, `-`, `/`, `//`, `mod`, `ln`, ...
]

#def("termes atomiques")[
  On appelle les feuilles (nombres) de ces expressions des *termes atomiques*
]

#attention[
  Lorsque qu'on écrit des expression arithmétiques, on parle bien d'*arbres* et non de valeurs. Ainsi
  ```prolog
  9=10+5-6
  ```
  renvoie `false` (les deux arbres ne sont pas identiques). Si on veut avoir la valeur d'une expression arithmétique, on doit l'*évaluer*.
]

Pour évaluer une expression arithmétique on utilise le *prédicat prédéfini* ```prolog is``` (premier paramètre non clos, deuxième clos) ou ```prolog eval``` (premier paramètre clos, deuxième non clos).

#exemple[
  ```prolog
  X is 10+5-1. => Yes X=14
  3 is 1+2. => Yes
  ```
  On peut également utiliser les relations d'expressions arithmétique `<`, `=<`, `>`, `>=`, `=:=`, `=\=`, pour comparer deux valeurs (ces dernière seront automatiquement évaluées) :
]

#exemple[
  ```prolog
  2 < 3+5. => Yes
  2*4+3 =:= 6+5. => Yes
  ```
]

=== Le prédicat prédéfini "```prolog findall```"

Le *prédicat prédéfini* ```prolog findall``` permet de trouver toutes les solutions à un but en un appel, en utilisant un algorithme de backtracking.

Pour ranger dans la liste `L` toutes les solutions `S` au but `p(S)`, on utilise le prédicat :
```prolog
findall(S,p(S),L)
```

#exemple[
  ```prolog
  findall(X, member(X,[1,2,3]), L).
  ```
  #rect[
    ```prolog L = [1,2,3]```
  ]
]

=== Le prédicat prédéfini "```prolog foreach```"

Le *prédicat prédéfini* ```prolog foreach``` permet de parcourir une liste et d'exécuter un but sur tous ses éléments. Voici la syntaxe :

```prolog
(foreach(A,L) do p(A)).
```

Si on veut utiliser une autre variable B définie ailleurs, il faut la mettre dans un prédicat `param`

```prolog
(foreach(A,L), param(B) do p(A,B)).
```

=== Le prédicat prédéfini "```prolog !```" (coupure)

La coupure est un *prédicat prédéfini*, qui permet de s'arrêter si on a trouvé une solution (succès ou échec) dans les prédicats à sa gauche.

#exemple[
  #set par(justify: false)
  Pour ```prolog tt1(X1,X2,X3) :- pp(X1), pp(X2), pp(X3), !.``` :
  #align(center)[
    #barebone_tree(text-size: 12pt, min-gap: 1)[
      - ```prolog tt1(X,Y,Z).```
        - ```prolog pp(X), pp(Y), pp(Z), !.```
          + X=1
          - ```prolog pp(Y), pp(Z), !.```
            + Y=1
            - ```prolog pp(Z), !.```
              + Z=1
              - ```prolog !.```
                - succès ```prolog (1, 1, 1)```
              + \/
              -
            + \/
            -
          + \/
          -
        + \/
        -
    ]
  ]

  Et pour ```prolog tt2(X1,X2,X3) :- pp(X1), pp(X2), !, pp(X3).``` :

  #align(center)[
    #barebone_tree(text-size: 12pt, min-gap: 1)[
      - ```prolog tt2(X,Y,Z).```
        - ```prolog pp(X), pp(Y), !, pp(Z).```
          + X=1
          - ```prolog pp(Y), !, pp(Z).```
            + Y=1
            - ```prolog !, pp(Z).```
              - ```prolog pp(Z).```
                + Z=1
                - succès ```prolog (1, 1, 1)```
                + Z=2
                - succès ```prolog (1, 1, 2)```
            + \/
            -
          + \/
          -
        + \/
        -
    ]
  ]
]

= Résolution de problèmes de satisfaction de contraintes (PSC) <psc>

== Problème du coloriage de cartes

On souhaite colorier la carte suivante :
#align(center)[
  #image("/assets/carte.svg")
]

On a alors le code suivant :
```prolog
/* Définition des couleurs qui existent */
couleur(rouge).
couleur(vert).
couleur(bleu).
couleur(jaune).

/* Deux pays sont voisins si ils sont différents */
voisin(X,Y) :- X \= Y.

/* On définit la carte plus haut en donnant les relations entre les pays */
carte(A,B,C,D,E) :- voisin(A,B), voisin(A,C), voisin(A,D), voisin(B,C),
                    voisin(B,E), voisin(C,D), voisin(C,E), voisin(D,E).

/* Permet de trouver 4 couleurs (A,B,C,D,E) qui permettent de colorier la carte */
coloriage(A,B,C,D,E) :- couleur(A), couleur(B), couleur(C),
                        couleur(D), couleur(E), carte(A,B,C,D,E).
```

#rk[
  Cette solution n'est pas très efficace. À chaque substitution dans `coloriage` on va avoir 4 possibilités, et ce pour 5 variables différentes. On aura donc $4^5 = 2^10 = 1024$ possibilités. (Alors qu'on a en réalité 72 solutions). Cette méthode équivaut à une méthode de recherche par *force brute* (_brute force_) des 4 couleurs.
]

On pourrait alors se dire : "on va mettre ```prolog carte(...)``` avant les ```prolog couleur(...)```" comme ceci :

```prolog
coloriage(A,B,C,D,E) :- carte(A,B,C,D,E). couleur(A), couleur(B),
                        couleur(C), couleur(D), couleur(E),
```

Sauf que cela *ne va pas fonctionner* car on va vérifier si on peut unifier les couleurs dans ```prolog carte(...)``` *avant* d'instancier les variables A,B,C,D,E. On n'aura donc que des échecs.


Pour cela il existe en prolog un *opérateur solveur de contrainte* `#\=`

On a donc :

#codly(
  highlighted-lines: (7,),
)
```prolog
couleur(rouge).
couleur(vert).
couleur(bleu).
couleur(jaune).
carte(A,B,C,D,E) :- voisin(A,B), voisin(A,C), voisin(A,D), voisin(B,C),
                    voisin(B,E), voisin(C,D), voisin(C,E), voisin(D,E).
voisin(X,Y) :- X #\=Y .
coloriage(A,B,C,D,E) :- carte(A,B,C,D,E), couleur(A), couleur(B),
                        couleur(C), couleur(D), couleur(E).
```

#rk[
  Cette fois-ci le moteur d'inférence Prolog va faire un algorithme de backtracking pour trouver toutes les solutions.
]
== Définitions
#def("Données")[
  Un ensemble $X$ de variables $X_i$ avec leurs domaines respectifs $D_i$ et un ensemble de contraintes $K(X)$
]

#def("Satisfiabilité")[
  $K(X)$ est dit *satisfiable* s'il admet une solution.
]

#def("Solution")[
  Une solution est une affectation des $X_i$ vers les $D_i$ qui satisfait (est un *modèle* de) $K(X)$.
]

#def("Contrainte")[
  Une *contrainte* est une formule de la logique du premier ordre.
  Elle est composée de variables, symboles de fonctions (+, sqrt…), symboles de relations (<, >=…) et connecteur logique « et ». Il existe deux types de contraintes :
  - Une *contrainte simple* (relation entre arguments)
  - Une *contrainte* (conjonction de contraintes)
]

#def("Domaine d'une contrainte")[
  Le *domaine d'une contrainte* correspond au domaine de ses variables $X_i$ (entiers, réels…)
]

#def("Système de contraintes")[
  Un système de contraintes est un triplet $(F,P,D)$ avec une interprétation de $F$ et $P$ sur $D$ avec $F={"symboles de fonctions"}$ et $P={"symboles de prédicats"}$
]

#def("Solution d'un CSP (Constraint Satisfaction Problem)")[
  Une solution d'un CSP corrspond à un modèle de $C(X)$
]
== Exemple : l'hexagone magique

L'exagone magique reprend le concept du carré magique, un carré contenant des nombres, où la somme des lignes, des colonnes et des diagonales sont identiques

#exemple[
  #table(
    columns: 3,
    "2", "7", "6",
    "9", "5", "1",
    "4", "3", "8",
  )
  $=>$ Toutes les sommes donnent 15.
]
Cet exagone reprend le même principe mais en mettant les sommes sur les trois directions.
#exemple[
  #image("/assets/hexagone.svg", height: 75pt)
  $=>$ Toutes les sommes donnent 38.
]
Ici on met des inconnues dans toutes les cases :
#grid(
  columns: (15%, 80%),
  column-gutter: 5pt,
  rect[
    #align(center)[
      $A$,$B$,$C$ \
      $D$,$E$,$F$,$G$ \
      $H$,$I$,$J$,$K$,$L$ \
      $M$,$N$,$O$,$P$ \
      $Q$,$R$,$S$
    ]
  ],
  [
    On a donc le système suivant :
    $
      cases(
        A+B+C & = D+E+F && = ... = Q+R+S &&& = 38,
        A+D+H & = B+E+I+M && = ... = L+P+S &&& =38,
        C+G+L & = B+F+K+P && = ... = H+M+Q &&& = 38
      )
    $
  ],
)

On a donc la modélisation du problème sous forme d’un CSP(Vars,Dom,Cont) :
- $"Vars" = {A, B, ..., R, S}$
- $forall V in "Vars", "Dom"(V) = [1, 19]$
- $"Cont" = underbrace({V_i != V_k | (i, k) in [1,19]^2}, "chaque valeur est différente") union underbrace({A+B+C=38, D+E+F+G=38, ...}, 15 "contraintes de somme")$
$=>$ Il existe 12 solutions !

... // TODO
== Modélisation d'un problème en ECLiPSe

1. Chargement d'un solveur :

#diagram(
  node((0, 0), stroke: 0.4pt, ```prolog :- lib(ic).```, name: <0>),
  node(
    (1, 0),
    stroke: 0.4pt,
    ```prolog ic_kernel, linearize, ordset, ic_constraints,ic_search, ic_generic_interface, ic```,
    name: <1>,
  ),
  edge(<0>, <1>, "->"),
)
#diagram(
  node((0, 0), stroke: 0.4pt, ```prolog :- lib(fd).```, name: <0>),
  node((1, 0), stroke: 0.4pt, ```prolog fd_domain, fd_arith, fd_util, fd_chip, fd_elipsys, fd```, name: <1>),
  edge(<0>, <1>, "->"),
)

2. Création des variables avec association de leurs domaines (initiaux)

Il existe trois prédicats prédéfinis de définition de domaine.
- ```prolog Vars::Domain``` (ou ```prolog Vars#::Domain```, ```prolog Vars$::Domain```)
- ```prolog reals(Vars)```
- ```prolog integers(Vars)```

#exemple[
  ```prolog
  Pays::[rouge, vert, bleu].
  Pays = Pays{[bleu, rouge, vert]}
  Yes (0.00s cpu)
  ```
  (avec fd)
]

#exemple[
  ```prolog
  X :: -(inf) .. 10, X #= -3.
  X = -3
  Yes (0.00s cpu)
  ```
  ```prolog
  ?- X::0 .. inf, X $= 3.14.
  No (0.00s cpu)
  ```
  (On est implicitement sur un intervalle d'entier)
  ```prolog
  ?- X::0.0 .. inf, X $= 3.14.
  X = 3.14__3.14
  Yes (0.00s cpu)
  ```
]

3. Modélisation des contraintes

Pour modéliser des contraintes, on utilise les relations de comparaison, mais pas celles appartenant au langage Prolog (car on ne fait pas du Prolog pur). On utilisera donc :

- *Contraintes de comparaison d’expressions* : `$<`, `$=<`, `$>`, `$>=`, `$=`, `$\=` (dans IC).
- *Contraintes de comparaison d’expressions* arithmétiques uniquement sur les entiers : `#<`, `#=<`, `#>`, `#>=`, `#=`, `#\=` (dans IC ou FD)
- *Contraintes d’opérateurs mathématiques supportées* : (`+`, `-`, `*`, `/`, `^`, `eval`, `abs`, `min`, `max`, `sqr`, `sqrt`, `ln`, `exp`, `sin`, `cos`, `pi`, `e`…)
- *Contraintes de connecteurs d’expressions* :
  - IC : `neg/1`, `and/2`, `or/2`, `=>/2`, `#=/2`
  - FD : `#\+/1`, `#/\/2`, `#\//2`, `#=>/2`, `#<=>/2`

#exemple[
  ```prolog
  ?- [X, Y] :: 0 .. 10, X - Y #\= 3.
  X = X{0 .. 10}
  Y = Y{0 .. 10}
  ```
  ```prolog
  ?- [X, Y] :: 0 .. 10, X - Y #\= 3, Y = 2.
  X = X{[0 .. 4, 6 .. 10]}
  Y=2
  ```
]

4. Résolution d’un problème en ECLiPSe (entier)

Prédicats prédéfinis d’instanciation sur les *entiers* :
- ```prolog indomain(Var)``` : instancie `Var` à une valeur de son domaine
- ```prolog labeling(Lvars)``` : application récursive de indomain sur `Lvars`

#exemple[
  ```prolog
  ?- [X, Y]::0..2, Expr = X + Y, Sum #= eval(Expr), labeling([X,Y]).
  X=0
  Y=0
  Expr = 0 + 0
  Sum = 0 Yes (0.00s cpu, solution 1, maybe more)
  X=0
  Y=1
  Expr = 0 + 1
  Sum = 1 Yes (0.00s cpu, solution 2, maybe more)
  ```
]

Il existe aussi le prédicat `search` qui permet de faire une recherche paramétrable sur les *entiers* (bibliothèque `ic_search`) :

```prolog search(L, Arg, Select, Choice, Method, Option).```
- L : collection (liste) de variables de domaine (Arg=0) ou de termes (Arg>0)
- Arg :
  - \= 0 si L est une liste de variables de domaine
  - >0 si L est une liste de termes, Arg = indice de l’argument sélectionné dans le terme (Arg <= arité des termes)
- Select : méthode de sélection de la variable : `input_order`, `first_fail`, `smallest`, `largest`, `occurrence`, `most_constrained`, `max_regret`, `anti_first_fail`
- Choice : choix de la valeur : `indomain`, `indomain_min`, `indomain_max`, `indomain_middle`, `indomain_median`, `indomain_split`, `indomain_random`, `indomain_interval`
- Method : méthode/heuristique de recherche : `complete`, `bbs(N)`, `lds(N)`, `credit(N,V)`, `credit(N,bbs(v))`, `credit(N,lds(V))`, dbs(N,V), dbs`(N,bbs(v))`, `dbs(N,lds(V))`, `sbds`, `gap_sbds`, `gap_sbdd`
- Option : liste d’options ; `backtrack(N)`, `node(Call)`, `nodes(N)`

== Recherche optimisée avec fonction de coût (objectif)

On a réussi à modéliser une façon d'obtenir une ou plusieurs solutions. Maintenant, on cherche *la* meilleure solution.

```prolog
Résoudre2(Vars) :-  modeliser_contraintes(Vars, Objectif),
                    optimiser(trouver(Vars), Objectif).
```

Avec :
- *Objectif* : la fonction de coût à minimiser.
- *optimiser* : le prédicat d'optimisation de la recherche (ex : `minimize/2`, `bb_min/3`, `bb_min/6`…)
- *trouver* : prédicat de recherche "simple" : (`labelling`, `search`)
#exemple[
  #align(center)[
    #image("/assets/image-113.png", height: 150pt)
  ]
  ```prolog
  model(Vars, Obj) :-
    Vars = [A1, A2, A3, B1, B2, B3, C1, C2, C3, D1, D2, D3],
    Vars :: 0..inf,
    A1 + A2 + A3 $= 200,
    B1 + B2 + B3 $= 400,
    C1 + C2 + C3 $= 300,
    D1 + D2 + D3 $= 100,
    A1 + B1 + C1 + D1 $=< 500,
    A2 + B2 + C2 + D2 $=< 300,
    A3 + B3 + C3 + D3 $=< 400,
    Obj =
      10*A1 + 7*A2 + 11*A3 +
      8*B1 + 5*B2 + 10*B3 +
      5*C1 + 5*C2 + 8*C3 +
      9*D1 + 3*D2 + 7*D3.
  ```

]

= Algorithmes et heuristiques pour la recherche de chemin solution (si possible optimale)

Il existe plusieurs types de problèmes :
- *Problème de satisfaction de contraintes* : énoncé de type combinatoire (vu précédemment @psc)
- *Problème/énoncé de type états* : avec graphe d’états et opérateurs de changement d’état
- *Problème/énoncé décomposable* (de type but) : avec graphe de sous-problèmes et opérateurs de décomposition.

On va donc s'intéresser aux *deux derniers*.
#def(
  "Problème avec changement d'état",
)[
  Soit un état initial donné, un (ou plusieurs) état terminal, et un ensemble d’opérateurs de changement d’état, le résoudre consiste à trouver une suite d’opérateurs permettant de passer de l’état initial à un état terminal. Si les opérateurs sont *valués*, trouver la solution (le chemin) de *coût minimal*
]

#def(
  "Problème décomposable",
)[
  Soit un problème (but), des opérateurs de décomposition de problème en sous-problèmes, des problèmes dits primitifs, le résoudre consiste à trouver les opérateurs à appliquer pour décomposer le problème initial en un ensemble de sous-problèmes primitifs. Cette solution prend la forme d’un *graphe*.
]

Pour résoudre un problème, on parcourt le *graphe de résolution* sous-jacent (graphe implicite). Or si on le parcourt tel quel, sans stratégie, on a une *explosion des combinaisons possibles*.

Il existe donc plusieurs stratégies :
- *Recherche aveugle* (non informée) : basée sur des critères syntaxiques sur les graphes (ordre des nœuds, type de parcours…), indépendante du problème.
- *Recherche heuristique* (informée) : basée sur une *heuristique* fonction du domaine (problème), du but et de l’état représenté par le nœud courant
#def(
  "Heuristique",
)[
  Algorithme de prise de décision informée face à un choix $->$ conçue pour gagner en performance
]

Une heuristique a plusieurs propriétés :
- *Semi-décidabilité* (terminaison) : si une solution existe, la recherche guidée par l’heuristique termine avec une solution
- *Complexité* : dépend du gain informatif et du coût de calcul
#def(
  "Gain informatif",
)[
  une heuristique est plus informante qu’une autre si elle explore moins de nœuds
]
Dans les cas d’optimisation (solution avec coût, opérateurs valués) :
- *Admissibilité* :
  - *Recherche admissible* = fournit la meilleure solution
  - *Recherche quasi-admissible* = fournit une solution proche de la meilleure.

== Problèmes avec changement d’état
=== Modélisation
On peut modéliser un problème avec changement d'état de la manière suivante :
- $#[*Énoncé*] = {"état initial", "états terminaux (ou conditions de terminaison)", "opérateurs"}$
- *Graphe d'états* associé :
  - Racine = état initial
  - Nœuds = états
  - Arcs = opérateurs (poids = coût de l'opérateur)
  - Feuilles = nœuds *échec* (aucun opérateur appliquable) ou *succès* (état terminal).
- *Solution* : chemin de l'état initial à l'état terminal
- *Coût d'une solution* : somme du coût des arcs de son chemin.

=== Exemple : le jeu du taquin
// Les flèches et leurs points d'ancrage doivent partager le même cadre.
#html-frame(width: 480pt)[
  #grid(
    columns: (70%, 30%),
    [
      - $"État" = {"matrice" 3 times 3, "position de la case vide" (x,y)}$
      - État initial : quelconque #pin(1)
      - État terminal : grille ordonnée autour de la case vide #pin(2)
      - Opérateurs (4) :
        - Haut :
          - Pré-condition : $x!=1$
          - Effet : $M(x,y) <- M(x-1,y)$ ; $x <- x-1$
        - Bas :
          - Pré-condition : $x!=3$
          - Effet : $M(x,y) <- M(x+1,y)$ ; $x <- x+1$
        - Droite :
          - Pré-condition : $y!=3$
          - Effet : $M(x,y) <- M(x,y+1)$ ; $y <- y+1$
        - Gauche :
          - Pré-condition : $y!=1$
          - Effet : $M(x,y) <- M(x,y-1)$ ; $y <- y-1$
    ],
    [
      #align(center)[
        #table(
          columns: 3,
          "2", "8", "3",
          pin(3) + "1", "6", "4",
          "7", " ", "5",
        )
        #table(
          columns: 3,
          "1", "2", "3",
          pin(4) + "8", " ", "4",
          "7", "6", "5",
        )
      ]
    ],
  )
  #pinit-arrow(1, 3, end-dx: -10pt)
  #pinit-arrow(2, 4, end-dx: -10pt)
]

=== Exploration du graphe d’état

Algorithme :
```
états <- {état_initial};
répéter
  choisir un état E dans états;
  choisir un opérateur op applicable à E;
  E’ <- op(E);
  états <- états » {E’};
jqà (E’Œ états_terminaux) ou (aucun opérateur applicable);
```
Pour les choix des états, il existe plusieurs stratégies :
- Déterministe : méthode des gradients (graphe de recherche implicite)
- Non-déterministe :
  - Recherche avec retour-arrière (back-track)
  - Recherche avec graphe de recherche explicite

=== Méthode des gradients

#rect[
  - Soit une fonction $f : {"états"} -> NN$, maximale pour les états terminaux
  - Soit un ordre par défaut des opérateurs
  - Stratégie de choix de l’opérateur : choisir l’opérateur qui, appliqué à l’état courant, maximise $f$. Si plusieurs opérateurs maximisent $f$, choisir le premier dans l’ordre par défaut
  - Stratégie de choix de l’état : choisir le nouvel état atteint par l’opérateur courant
  - Arrêt : quand un état terminal atteint ou quand aucun opérateur applicable sur l’état courant
]
Pour le jeu de taquin :
- On définit pour tout état $E$ le nombre $f(E)$ comme étant le nombre de cases bien placées dans l'état $E$.
- On définit les opérateurs dans l'ordre : H (haut), B (bas), D (droite), G (gauche)

On a alors l'algorithme :

```
Booléen gradients_base(état_initial) {
  état <- état_initial;
  liste_op <- op_applicables(état);
  liste_op_solution <- nil;
  tantque non(terminal(état)) et liste_op≠nil faire
    op <- choisir_max(f,liste_op,état);
    état <- op(état);
    liste_op <- op_applicables(état);
    liste_op_solution <- op≈liste_op_solution;
  fait;
  si terminal(état) alors afficher(liste_op_solution) fsi;
  retourner(terminal(état));
}
```

=== Autres heuristiques

Jusqu'à là on a utilisé l'heuristique comme étant $f(E)$ : le nombre de cases bien placées dans l'état $E$. On peut aussi utiliser :
- La somme des distances de Manhattan :
  $
    f_(m) = sum_(k=0)^8 (abs(x_k-x_t_k) + abs(y_k-y_t_k))
  $
- La somme des carrés des distances euclidiennes :
  $
    f_(e) = sum_(k=0)^8 ((x_k-x_t_k)^2 + (y_k-y_t_k)^2)
  $

$=>$ Conclusion : aucune de ces heuristiques ne garantit la terminaison, ni la meilleure solution !

Cela dit la complexité est la suivante :
- Au niveau gain informatif : $f_e>f_m>f$
- Au niveau coût de calcul : $f_e>f_m>f$

#rk[
  Jusqu'ici, si on rencontre une erreur, on retourne juste _faux_. On aimerait aussi pouvoir continuer avec un algorithme qui serait capable de retourner en arrière (_back tracking_), ce qui nous amène au chapitre suivant... (@backtracking)
]

=== Recherche avec retour-arrière <backtracking>

La stratégie de cet algorithme est d'avancer dans la résolution en _mémorisant_ un ensemble
d’opérateurs représentant le *chemin courant* et l’ensemble des *états
parcourus sur ce chemin* (graphe de recherche implicite)

On applique alors un opérateur possible sur l’état courant (à partir de la racine), et on explore dans l’ordre (DGD) le nouvel état/chemin. \
$=>$ Si le chemin courant aboutit à un échec (pas d’opérateur applicable), on revient en arrière sur l’état précédent pour essayer d’appliquer un autre opérateur.

Dans ce cas notre algorithme peut terminer dans deux cas :
- Si on cherche *une seule* solution, on s'arrête quand on a trouvé le *premier état solution*
- Si on cherche *toutes* les solutions, on s'arrête quand on a parcouru *tous les états*.

On a donc l'algorithme pour rechercher *toutes les solutions* (le $+$ correspond à la concaténation) :
```
Back_track(état, mod liste_états, mod liste_solution, pmax) {
  si terminal(état) alors écrire(liste_solution)
  sinon
    si état dans liste_états et taille(liste_états)<pmax et non(impasse(état)) alors
      liste_op <- op_applicables(état);
      pour tout op de liste_op faire
        back_track(op(état),(état+liste_états),
        (op+liste_solution),pmax)
      fait
    fsi
  fsi
}
```

Et voici l'algorithme pour rechercher *la première solution* :

```
Booléen Back_track(état, mod liste_états, mod liste_solution, pmax) {
  si terminal(état) alors liste_solution<-nil; retourner(vrai)
  sinon
    si état dans liste_états ou taille(liste_états)>=pmax ou impasse(état) alors
      retourner(faux)
    sinon
      liste_op <- op_applicables(état);
      bool reussite <- faux;
      tantque non(reussite) et liste_op≠nil faire
        op <- premier(liste_op);
        reussite <- back_track(op(état),(état+liste_états),liste_solution,pmax)
      fait;
      si reussite alors liste_solution <- op+liste_solution; fsi
      retourner(reussite);
    fsi
  fsi
}
```

=== Exemple : le problème des seaux

Imaginons qu'on a deux seaux. Le premier peut contenir 2L ($S_2$) et le deuxième peut contenir 5L ($S_5$). Initialement, $S_2$ est vide et $S_5$ contient 3 litres. \
*Objectif* : $S_2$ doit contenir 1 litres.

*Modélisation* :
- On modélise un état par les capacités des deux seaux, soit un couple $(c(S_2), c(S_5))$. L'état initial est donc $(0, 3)$, et l'état final est $(1,x), forall x in [|1, 5|]$.
- On modélise les opérateur "$S_2->S_5$" (TR25), "$S_5->S_2$" (TR52), "$S_5=0$" (V5), et "$S_2=0$" (V2) selon le tableau suivant :
  #table(
    columns: 3,
    "", "Préconditions", "Effets",
    "TR52", [$S_2!=2$ \ $S_5!=0$], [Soit $Q=min(2-S_2, S_5)$. \ $S_2 <- S_2 + Q$ \ $S_5 <- S_5 - Q$],
    "TR25", [$S_2!=0$ \ $S_5!=5$], [Soit $Q=min(5-S_5, S_2)$. \ $S_2 <- S_2 - Q$ \ $S_5 <- S_5 + Q$],
    "V2", $S_2!=0$, $S_2=0$,
    "V5", $S_5!=0$, $S_5=0$,
  )
- On est dans un impasse *si $S_5=0$* (et $S_1!=1$, sinon on a réussi).

Voici l'exécution pour la recherche d'une solution :
#figure(
  image("/assets/image-121.png"),
  caption: "Recherche d'une solution",
)
Et voici pour la recherche de toutes les solutions :
#figure(
  image("/assets/image-122.png"),
  caption: "Recherche de toutes les solutions",
)

=== Recherche avec graphe explicite

L'*algorithme de recherche avec graphe explicite* consiste à mémoriser dans un sous-graphe l’ensemble des états déjà parcourus (graphe de recherche explicite). On développe les états du graphe, à partir de la racine, en leur appliquant tous les opérateurs possibles. Il s'arrête quand un *état terminal* est atteint. \
$=>$ Complexe, coûteux en mémoire, mais permet parfois d’obtenir un
chemin optimal

Il existe deux types de recherches : la recherche *informée* ($A$, $A^*$) et *non informée* (parcours largeur/profondeur). On va d'abord étudier la recherche *non informée*.

==== Recherche non informée

Il existe deux types de recherche non informée :
- Parcours en *profondeur*
  - Pile (LIFO) des états en attente
  - Rend une solution quelconque, avec exploration des mêmes états que le back-track (mais mémorisés ici)
  - Non (quasi-)admissible, terminaison non garantie
- Parcours en *largeur*
  - File (FIFO) des états en attente, très coûteux en mémoire
  - Rend le plus court chemin solution (= chemin optimal si opérateurs équi-valués), termine si solution existe

==== Recherche informée

L'intérêt d'une recherche informée est que le choix du prochain état à développer est basé sur une *heuristique liée au domaine*.

Les états en attente sont ordonnés par une fonction d’évaluation (heuristique) $f$ à minorer :
$
  f(n) = g(n) + h(n)
$
avec :
- $n$ : un noeud.
- $f(n)$ : estimation du coût du chemin optimal passant par $n$.
- $g(n)$ : estimation du coût minimum du chemin racine jusqu'à $n$.
- $h(n)$ : estimation du coût minimum du chemin qui reste à parcourir à partir de $n$.

Il est alors important d'avoir une « bonne » fonction $f$ :
- On risque de terminer sur un chemin non optimal (si coût de la solution optimale surévalué).
- On risque d'explorer un grand nombre d’états (si coût des autres solutions sous-évalué).

#rk[
  Cas particulier pour $f$ :
  - Si on a $h(n)=0$ pour tout noeud $n$ : on a un *coût uniforme* ($f(n)=g(n)$), et on a toujours une solution optimale (qui est celle du parcours en largeur)
  - Si on a $g(n)=0$ pour tout noeud $n$ : on revient au cas du *gradient* ($f(n)=h(n)$), donc on n'a pas de prise en compte du chemin parcouru, et une terminaison non assurée.
]

L’algorithme pour la recherche informée s’appelle l'*algorithme $A$*. Le voici :

```
Algorithme A (EI, f) :
  ouvert <- {EI}; fermé <- {}; n<-EI;
  tantque non(terminal(n)) et ouvert≠{} faire
    n <- premier(ouvert,f); // premier état minimisant f de ouvert
    oter(n,ouvert);
    ajouter(n,fermé);
    pour tout s de successeurs(n) faire
      si s dans ouvert et s dans fermé alors ajouter(s,ouvert); père(s) <- n
      sinon
        mise à jour éventuelle de père(s) selon calcul de f;
        si s dans fermé alors mise à jour éventuelle des descendants de s fsi
      fsi
    fait
  fait;
  si terminal(n) alors écrire(EI, …, père(père(n)),père(n),n) fsi
```
#rk[
  La solution obtenue n'est pas necéssairement optimale.
]
=== Solution optimale

#def([Algorithme $A^*$])[
  L'algorithme $A^*$ est l'algorithme $A$ auquel on impose de donner la solution *optimale*.
]

Il existe plusieurs manières d'obtenir une solution optimale :
- On utilise l'algorithme $A$ avec $h$ minorante
-
