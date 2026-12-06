#import "../../../common/template.typ": *
#show: template.with(
  annee: "2026",
  cours: "Architecture",
  niveau-scolaire: "L2",
  semestre: "s2",
)

#set heading(numbering: "1.")
= Structure générale d'un ordinateur
== Modèle Von Neumann

Selon le modèle Von Neumann, un ordinateur est composé de :
- Un CPU contenant :
  - Une unité arithmétique et logique (UAL ou ALU pour les anglophones)
  - Une unité de contrôle
- Une mémoire centrale contenant :
  - Les instructions du programme à exécuter
  - les données à traiter
- Des ports d'entrée et sortie pour connecter les périphériques

== Définitions
#def("Bus")[Nappe de fil (par exemple contenant 32 bit ou 64 bit)]

#def(
  "Registre",
)[Petite mémoire dans le CPU. Ils stockent bien plus rapidement qu'en utilisant la mémoire. Il existe différent type de registres dans un processeur, parmi lesquels :
  - Le registre d'instruction -- RI (stocke l'instruction en cours)
  - Le compteur ordinal -- PC (contient l'adresse de la prochaine instruction)
  - Un registre d'état (contient des informations sur le calcul qui vient d'être effectué)
]
== Instructions
Un jeu d'instruction est *dépendant de l'architecture du CPU*.

Une instruction est composée :
- D'un code instruction (OPCODE)
- D'opérandes (adresses ou valeurs immédiates)

Il y a plusieurs catégories d'instructions :
- Les transferts processeur/mémoire
- le traitement des données (ALU)
- les instructions de contrôle (ex : les branchements conditionnels)

== Exécution des instructions -- modèle en 5 phases
+ Lecture de l'instruction (chargement de l'instruction dans RI)
+ Décodage de l'instruction (On génère les signaux électriques permettant de préparer l'instruction). Ex : Chargement des registres, des calculs d'adresses…
+ Lecture/écriture en mémoire
+ Exécution
+ Écriture des résultats dans les registres

#rk[
  La variable PC est mise à jour durant 3., 4. et 5.
]
== Le processeur
=== La partie opérative
La partie opérative contient :
- RI, PC, les registres d'adresse et les registres de données.
- L'UAL (ou ALU), avec deux sorties :
  - Le résultat de l'opération calculée
  - Un code de condition arithmétique (sous formes de flags booléens). Ex : résultat nul, résultat négatif, retenue, dépassement de capacité…

=== La partie contrôle
- C'est une machine séquentielle permettant d'*envoyer des ordres à la partie opérative et à la mémoire*.
- Ses entrées émanent de la partie opérative (valeur d'un code opération, valeur d'un code condition).

= Représentation des données
== Intro
Une machine ne peut stocker que des valeurs avec une taille finie.

$=>$ On peut perdre des propriétés algébriques comme l'associativité, la distributivité, si on dépasse la limite de la capacité de stockage

== Représentation des entiers positifs en binaire -- "binaire pur"
Soit $A$ tel que $A$ est représenté sous la forme $overline((a_(n-1)a_(n-2)...a_0))_2$ avec $forall i in [|0, n-1|], a_i in {0, 1}$.
Alors :
$
  A = sum_(i=0)^(n-1)a_i 2^i
$
#rk[
  On peut calculer la représentation binaire à partir de la représentation décimale en divisant successivement par 2.
  #figure(caption: [Méthode des divisions successives])[
    #image("/assets/archi_image.png", height: 100pt)
  ]
]

== Représentations des entiers signés en binaire
=== Représentation avec valeur absolue

Le bit de poids fort représente le signe, et le reste représente la valeur absolue,
donc pour $A = overline((a_(n-1)a_(n-2)...a_0))_2$, on a alors pour $"sig"(A) = cases(-1 "si" a_(n-1) = 1, 1 "sinon")$:
$
  A = "sig"(A)sum_(i=0)^(n-2)a_i 2^i
$
#rk[
  Avec cette représentation, 0 a deux représentations ($+0$ et $-0$)

]


=== Représentation avec le complément à deux

Cette fois-ci, le bit de poids fort est toujours le bit de signe, mais la formule est différente :

pour $A = overline((a_(n-1)a_(n-2)...a_0))_2$:
$
  A = - a_(n-1) 2^(n-1) + sum_(i=0)^(n-2)a_i 2^i
$
#rk[
  - Cette fois-ci 0 a une unique représentation binaire, on peut donc stocker un nombre de plus
  - Avec cette représentation, pour soustraire un nombre, il suffit d'additionner son opposé.

]

$->$ Pour passer d'un nombre à son opposé avec cette représentation, il faut inverser tous les bits et rajouter 1.

== Opérations
=== Addition
On utilise la même technique que celle vue en primaire. Pour 3 bits $(a, b, c)$ on a :
- Résultat : $(a+b+c)mod 2$.
- Retenue : 1 si $(a+b+c)>1$, 0 sinon.
Cette technique est pratique, car elle marche aussi pour les entiers signés. Par conséquent, il suffit de faire
$
  A - B = A + overline(B) + 1
$
=== Multiplication
Ici la méthode est une fois de plus la même que vue en primaire.

Soit $A$ et $B$ deux nombres binaires *non signés*, avec :
$
  B = sum_(k=0)^(n-1) B_k 2^k
$
On a donc :
$
  A times B = sum_(k=0)^(n-1)A times B_k 2^k
$
Pour B signé, on a :
$
  B = -B_(n-1) times 2^(n-1) + sum_(k=0)^(n-2) B_k 2^k
$
Et donc :
$
  A times B = underbrace(-A times B_(n-1) times 2^(n-1), "On terminera donc par une soustraction.") + sum_(k=0)^(n-2) A B_k 2^k
$
Illustration de l'algorithme :
#figure(caption: [Algorithme de multiplication])[
  #image("/assets/archi_image-1.png", height: 100pt)
]
(Pour la dernière ligne, on fait bien $+$ l'opposé de A en complément à deux pour soustraire A)

== Nombres flottants

On utilise la norme IEEE754 (1985). Elle se base sur la notation scientifique des nombres.

On représente les nombres flottants de la manière suivante, avec pour paramètre le signe $s$, la mantisse $m$ et $e$ l'exposant :
$
  x = (-1)^s (1+m/(2^(23))) 2^(hat(e)-127)
$
avec l'exposant biaisé $hat(e)$ tel que $hat(e) = e + 127$

$->$ $m$ : contient les chiffres significatifs du nombre. On ne stocke pas le bit de poids fort car il vaut toujours 1. \
$->$ $e$ : place la virgule de la mantisse. On utilise un exposant biaisé $hat(e) = e + 127$ pour avoir un entier positif et ainsi pouvoir comparer plus facilement les exposants entre eux.

Pour faire la conversion de décimal à IEEE754, il faut calculer en binaire le nombre et déplacer la virgule, mettre l'exposant, ... (pas plus sorcier que ça).
#rk[
  On peut utiliser la technique des *multiplications successives* pour la partie décimale, la version analogue aux divisions successives.

]

En ce qui concerne les tailles / l'agencement, on a dans l'ordre :
- $s$ : le bit de signe.
- $e$ : 8 bits d'exposant (double précision : 11 bits).
- $m$ : 23 bits pour la mantisse (double précision : 52 bits).

#rk[
  - Dans cette représentation, on peut avoir de l'overflow, comme pour les entiers, mais aussi de l'underflow, quand le nombre est trop petit pour être représenté et arrive donc à 0.
  - Les nombres ne sont pas régulièrement espacés. Plus ils sont grands, plus ils sont espacés.
]

*Codages spéciaux* :
- le zéro peut être codé comme +0 ou -0.
- $+ infinity$ et $-infinity$ sont représentés avec la mantisse à 0 et l'exposant à 11..1.
- `Nan` (Not A Number) : mantise $!=0$ et l'exposant à 11..1.

*Flags retournés par une opération sur les flottants (fpu)* :
- `I` : résultat inexact, mantisse arrondie.
- `V` : opération invalide.
- `Z` : division par 0.
- `O` : dépassement (overflow)
- `U` : dépassement (underflow)

= Les portes logiques
Il existe 2 types de circuits logiques :
- Circuits logiques *combinatoires* (pas de feedback).
- Circuits logiques *séquentiels* (feedback).
_Le reste est assez basique sur les portes logiques usuelles et les lois de De Morgan ainsi que les *portes logiques universelles* (NAND et NOR)._
#rk[
  On utilise les mêmes notations logiques qu'en physique ($a + b$, $a dot b$, $a plus.o b$, $overline(a)$)

]
== Éléments de mémorisations
=== Les registres
Ce sont des éléments séquentiels qui sont activés par une horloge.

Ils sont constitués généralement de *bascules D* (flip flop) ou des *verrous D* (latch), qui permettent de sauvegarder 1 bit.

$->$ _La bascule D est synchronisée sur *front d'horloge* alors que le verrou D est synchronisé sur *niveau d'horloge* (donc circuit asynchrone)._

#exemple[
  verrou RS (Reset-Set)
  #figure(caption: [verrou RS])[
    #grid(
      columns: (auto, auto),
      align: horizon,
      image("/assets/verrou_RS.drawio.svg", height: 100pt),
      table(
        columns: 4,
        stroke: 0.4pt,
        align: center + horizon,
        $S$, $R$, $Q_(t+1)$, "Action",
        "0", "0", $Q$, "mémorisation",
        "1", "0", $1$, "mise à 1 (set)",
        "0", "1", $0$, "mise à 0 (reset)",
        "1", "1", $X$, "interdit",
      ),
    )
  ]
]



#exemple[
  verrou D (pour Data). Ce circuit possède une entrée `data (D)` et une entrée `enable (E)`. Comme sur le jeu Turing Complete.

  #figure(caption: [Verrou D])[
    #grid(
      columns: (auto, auto),
      align: horizon,
      image("/assets/verrou_D.svg", height: 100pt),
      table(
        columns: 4,
        stroke: 0.4pt,
        align: center + horizon,
        $D$, $E$, $Q_(t+1)$, "Action",
        "0", "0", $Q$, "mémorisation",
        "1", "0", $Q$, "mémorisation",
        "0", "1", $0$, "mise à 0 (reset)",
        "1", "1", $1$, "mise à 1 (set)",
      ),
    )
  ]
  _On remarque qu'il s'agit du verrou RS sur lequel on a rajouté quelques portes pour pouvoir faire DATA / ENABLE_
]

#exemple[
  bascule synchrone D

  On a réutilisé les verrous D afin de les synchroniser sur front montant d'une horloge.

  #figure(caption: [Bascule D])[
    #grid(
      columns: (auto, auto),
      align: horizon,
      image("/assets/archi_image-6.png", height: 100pt),
      table(
        columns: 3,
        align: center + horizon,
        stroke: 0.4pt,
        $D$, "Clock", $Q_(t+1)$,
        "0", $arrow.t$, "0",
        "1", $arrow.t$, "1",
        $*$, $not arrow.t$, $Q$,
      ),
    )
  ]
]

Les fronts montant sont indiqués en rouge sur le graphe ci-dessous représentant l'horloge.
#figure(caption: [Horloge])[
  #fletcher.diagram({
    edge((-0.5, 0), (5, 0), "->")
    edge((0, 0.5), (0, -2), "->")
    node((-0.2, -0.5), $0$)
    node((-0.2, -1.5), $1$)
    edge((0, -0.5), (1, -0.5), (1, -1.5), (2, -1.5), (2, -0.5), (3, -0.5), (3, -1.5), (4, -1.5), (4, -0.5), (5, -0.5))
    edge((1, -0.5), (1, -1.5), "->", stroke: red)
    edge((3, -0.5), (3, -1.5), "->", stroke: red)
  })
]

Un registre est composé de :
- $N$ bascules $D$.
- Une entrée `Write enable` (optionnelle).
- Une entrée d'horloge.

Voici une illustration d'un registre

#figure(caption: [Registre])[
  #image("/assets/image-21.png", height: 200pt)
]

#rk[
  *Notation* : on note `chRX` pour l'entrée `write enable` (`ch` pour "charger", qu'il faut comprendre au sens sauvegarder).
]

On peut proposer une variante de registre _right shift_ ou bien _left shift_, qui insère la nouvelle valeur à gauche (resp à droite) et décale toutes les autres valeurs.

== Adder
Pour $a_i$, $b_i$ deux bits et $r_(i-1)$ la retenue, on a :
$
  cases(
    s_i = a_i plus.o b_i plus.o r_(i-1),
    r_i = a_i . b_i + (a_i plus.o b_i) . r_(i-1)
  )
$
Avec $i in [|0, n-1|]$

== Interconnexion

#def(
  "Multiplexeur",
)[Un *multiplexeur* (abrévié "_mux_") est un composant qui prend en entrée plusieurs signaux et qui a en sortie un de ces signaux. Le signal à choisir est également envoyé en entrée.]

#figure(caption: [Multiplexeur])[
  #image("/assets/image-4.png", height: 200pt)
]

Voici une implémentation d'un tel composant sur 2 bits :
#figure(caption: [implémentation d'un multiplexeur])[
  #image("/assets/image-5.png", height: 200pt)
]

Une fois qu'on a un multiplexeur sur 2 bits, on peut les assembler pour fabriquer des multiplexeurs de taille quelconque. Exemple :
#figure(caption: [Composition de multiplexeurs])[
  #image("/assets/image-6.png", height: 300pt)
]

#def(
  "Démultiplexeur",
)[Un *démultiplexeur* est un composant qui fait tout l'inverse. Il prend un signal en entrée et le renvoie dans une des sorties. Toutes les autres sorties sont à 0.]
#figure(caption: [Démultiplexeur])[
  #image("/assets/image-7.png", height: 200pt)
]

#def(
  "Porte 3 états",
)[Un *porte 3 états* est en quelque sorte un interrupteur (c'est le switch sur Turing Complete). Elle permet de laisser passer ou non la sortie. Elle peut avoir trois états en sortie : soit 0, soit 1, soit état de haute impédance $z$ (en gros état "débranché").]
#figure(caption: [Porte 3 états])[
  #grid(
    columns: (auto, auto),
    image("/assets/image-8.png"), image("/assets/image-9.png"),
  )
]
Cette porte peut s'avérer utile pour empêcher les conflits d'écriture dans un bus.
#figure(caption: [Écriture dans un bus])[
  #image("/assets/image-10.png", height: 200pt)
]
Avantage par rapport aux mux:
- Il est plus facile d'ajouter ou d'enlever des signaux.

Inconvénients :
- Cela requiert plus de bits de contrôle.
- Il faut qu'un seul bit de contrôle soit égal à 1.

Exemple d'utilisation d'un circuit :
#figure(caption: [Exemple d'utilisation d'un circuit])[
  #image("/assets/image-22.png", height: 250pt)
]
(_Cet exercice sera demandé en CC_)

= Machine Moore
== Unité de contrôle

L'unité de contrôle est un système *séquentiel* (synchronisé sur l'horloge). On dit aussi que c'est une machine de Moore séquentielle.

- Les entrées sont des signaux issus de l'unité de traitement.
- Les sorties sont des signaux utilisés pour commander l'unité de traitement.

Elle peut être modélisée par (un peu comme un automate) :
- Un état interne (codé en binaire et stocké dans un registre ou des bascules).
- Une fonction de transition $f_t$ qui permet de déterminer le nouvel état.
- Une fonction de sortie $f_s$ qui définit les valeurs en sortie de l'unité de contrôle.

#rk[
  l'état suivant d'une machine de Moore est entièrement déterminé par l'état interne et les entrées.
]

On a donc le schéma suivant :
#figure(caption: [Machine de Moore])[
  #image("/assets/image-11.png", height: 100pt)
]

On note $E = (e_(n-1)...e_1e_0)_2$ l'état courant et $E^+ = (e_(n-1)^+...e_1^+ e_0^+)_2$ l'état suivant.

On peut établir le graphe d'une machine de Moore de la même manière qu'un automate :
#figure(caption: [Automate d'une machine de Moore])[
  #fletcher.diagram(cell-size: 60pt, {
    node((-1, 0), strong("A"), name: "A", stroke: 0.4pt, shape: circle)
    node((-1, 0.2), text(size: 8pt, $S=1$))
    node((0, -0.5), strong("B"), name: "B", stroke: 0.4pt, shape: circle)
    node((0, -0.3), text(size: 8pt, $S=0$))
    node((0, 0.5), strong("C"), name: "C", stroke: 0.4pt, shape: circle)
    node((0, 0.7), text(size: 8pt, $S=0$))
    node((1, 0), strong("D"), name: "D", stroke: 0.4pt, shape: circle)
    node((1, 0.2), text(size: 8pt, $S=1$))
    edge(label("A"), label("B"), "-|>", label: "Cond1", label-angle: 25deg)
    edge(label("A"), label("C"), "-|>", label: "Cond2", label-angle: -25deg)
    edge(label("B"), label("D"), "-|>", label: "Cond3", label-angle: -25deg)
    edge(label("C"), label("D"), "-|>", label: "Cond4", label-angle: 25deg)
  })
]
#rk[
  - Les états sont les *états internes*.
  - Les arcs sont les conditions de transition en fonction des entrées.
  - La sortie est donnée en dessous de chaque état.
]


=== Contrôle câblé
Voici un exemple que nous allons par la suite implémenter :
#figure(caption: [Exemple d'un automate de moore])[
  #fletcher.diagram(cell-size: 100pt, {
    let n = node.with(stroke: 0.4pt, shape: circle)
    n((0, 0), $A$, name: "A")
    n((1, 0), $B$, name: "B")
    n((1, 1), $C$, name: "C")
    n((0, 1), $D$, name: "D")

    node((0.13, 0.13), text(size: 8pt, $S=0$))
    node((0.87, 0.13), text(size: 8pt, $S=1$))
    node((0.87, 0.87), text(size: 8pt, $S=0$))
    node((0.13, 0.87), text(size: 8pt, $S=1$))

    edge(label("A"), label("B"), "-|>", label: $X$)
    edge(label("B"), label("C"), "-|>", label: $overline(X)$)
    edge(label("C"), label("D"), "-|>", label: $X$)
    edge(label("D"), label("A"), "-|>", label: $overline(X)$)

    edge(label("A"), label("A"), "-|>", bend: 130deg, label: $overline(X)$)
    edge(label("B"), label("B"), "-|>", bend: 130deg, label: $X$)
    edge(label("C"), label("C"), "-|>", bend: -130deg, label: $overline(X)$)
    edge(label("D"), label("D"), "-|>", bend: -130deg, label: $X$)
  })
]
_On refera ce genre d'exercice pendant les TD et les examens._

#underline[*Étape 1*] : définir le graphe d'états

#underline[*Étape 2*] : faire la table des états (version tabulaire) \
_En général, on ne fera pas cette étape qui est triviale._

#figure(caption: [Table des états])[
  #table(
    columns: 3,
    align: center + horizon,
    "État courant", $X$, $overline(X)$,
    $A$, $B$, $A$,
    $B$, $B$, $C$,
    $C$, $D$, $C$,
    $D$, $D$, $A$,
  )
]

#underline[*Étape 3*] : codage des états \
On associe à chaque état un codage binaire. Exemple ci-dessous. \
_Souvent en examen, cet encodage est imposé._
#figure(caption: [Codage des états])[
  #table(
    columns: 3,
    align: center + horizon,
    "État", $e_1$, $e_0$,
    $A$, $0$, $0$,
    $B$, $1$, $0$,
    $C$, $1$, $1$,
    $D$, $0$, $1$,
  )
]

#underline[*Étape 4*] : faire la table de transitions \
On refait d'abord la représentation tabulaire en introduisant le codage binaire.
#align(center)[
  #table(
    columns: 3,
    align: center + horizon,
    $e_1 e_0$, $X$, $overline(X)$,
    $00 (A)$, $10 (B)$, $00 (A)$,
    $10 (B)$, $10 (B)$, $11 (C)$,
    $11 (C)$, $01 (D)$, $11 (C)$,
    $01 (D)$, $01 (D)$, $00 (A)$,
  )
]

On obtient alors la table suivante
#text(size: 14pt)[
  #figure(caption: [Représentation tabulaire])[
    #table(
      align: center,
      columns: (auto, auto, auto),
      table.header([$X$ (entrée)], [$e_0 e_1$ (état)], [$e_0^+ e_1^+$ ($f_t$)]),
      [0], [0 0 (A)], [0 0 (A)],
      [0], [1 0 (B)], [1 1 (C)],
      [0], [1 1 (C)], [1 1 (C)],
      [0], [0 1 (D)], [0 0 (A)],
      [1], [0 0 (A)], [1 0 (B)],
      [1], [1 0 (B)], [1 0 (B)],
      [1], [1 1 (C)], [0 1 (D)],
      [1], [0 1 (D)], [0 1 (D)],
    )
  ]
]

Sur ce circuit, on peut donc en déduire :
$
  cases(
    e_0^+ = e_0 . X + e_1 . overline(X),
    e_1^+ = overline(e_0) . X + e_1 . overline(X)
  )
$

#underline[*Étape 5*] : Fonctions de sorties \
Ici $S = 1$ uniquement pour l'état $D$ et $B$. On peut alors noter :
$
  S = overline(e_1) . e_0 + overline(e_1) . e_0
$
#underline[*Étape 6*] : L'état interne $e_1 e_0$ est stocké par deux bascules $D$ \

On peut désormais construire le circuit final :
#figure(caption: [Circuit final (résultat)])[
  #image("/assets/image-19.png", height: 200pt)
]

La partie fonction de transition $f_t$ correspond à la traduction de l'équation obtenue dans l'étape 4.

#rk[si on change le codage des états, alors cela change tous les calculs]

#rk[
  Il existe aussi un autre type de codage des états : one hot, ou à chaque fois un seul bit est à 1, les autres sont à 0. Cet encodage prend plus de flip flops, mais en contrepartie il simplifie la partie fonction de transition.
]
=== Contrôle microprogramme
Idée de M.V Wilkes (1951)

_Dans cette implémentation, on va plutôt chercher à stocker toutes les transition dans la mémoire de manière séquentielle et de basculer entre les états avec des sauts dans la mémoire._

*Intérêt* : plus simple et plus souple que la conception câblée (on peut changer les instructions après coup).

*Inconvénient* : plus lent qu'une conception câblée

#rk[
  - Les processeurs RISC (reduced instruction set) utilisent plutôt la version câblée.
  - Les processeurs CISC (complex instruction set) utilisent la version microprogrammée.
]

Voici un schéma du fonctionnement global :
#figure(caption: [Contrôle microprogrammé])[
  #image("/assets/image-23.png")
]

Deux types de microprogrammes :
- *Horizontal* : chaque bit des micro-instructions correspond à un signal de contrôle (one hot encoding)
- *Vertical* : les micro-instructions correspondent à un codage des signaux de contrôle.

== Les mémoires

Les mémoires ont quatre caractéristiques :
- *Capacité* : quantité d'information pouvant être stockée.
- *Accès à l'info* : accès direct / séquentiel.
- *Mode de fonctionnement* : lecture / écriture ou lecture seule.
- *Permanence* (volatilité ou non) des informations

Voici les différents types de mémoires :

#figure(caption: [Les différents types de mémoires])[
  #rect_tree(text-size: 12pt)[
    - Mémoires
      - Mémoire morte (ROM)
        - ROM
        - PROM
        - EPROM
        - EEPROM
          - flash
      - Mémoire vive
        - RAM
          - SRAM
          - DRAM
            - SDRAM
              - DDR SDRAM
        - Accès séquentiel
          - FIFO
          - LIFO
  ]
]

La structure générale compte:
- Un *plan mémoire* avec $2^m$ lignes et $n$ colonnes.
- Un *circuit de décodage* pour sélectionner les mots :
  - Entrée : une adresse.
  - Sortie : signaux d'activation des lignes.
- Un *circuit d'E/S* qui permet de mettre sur un bus commun les entrées et les sorties.
- Une *logique de contrôle* pour la sélection du boîtier (cs : chip select), l'autorisation de sortie et la demande d'écriture.

= Initiation langage d'assemblage

== Introduction

#def(
  "Langage machine",
)[Le *langage machine* est le langage du processeur. C'est une *suite de bits* que le processeur est capable d'interpréter de façon *native*.]

#def("Langage d'assemblage")[Le *langage d'assemblage* est la version compréhensible par l'humain du langage machine.]

#def("Assembleur")[L'*assembleur* permet de faire le passage de langage d'assemblage au langage machine]

#rk[Il est possible d'ajouter le paramètre `-S` à `gcc` pour obtenir le code d'assemblage du programme.]

Exemple pour `main.c` :

```c
#include "stdio.h"

int main() {
  printf("Hello world\n");
  return 0;
}
```


On exécute la commande :

```bash
gcc main.c -S
```

Et on a enfin dans le fichier `main.s` :

```asm
  .file	"main.c"
  .text
  .section	.rodata
.LC0:
  .string	"Hello world"
  .text
  .globl	main
  .type	main, @function
main:
.LFB0:
  .cfi_startproc
  pushq	%rbp
  .cfi_def_cfa_offset 16
  .cfi_offset 6, -16
  movq	%rsp, %rbp
  .cfi_def_cfa_register 6
  movl	$.LC0, %edi
  call	puts
  movl	$0, %eax
  popq	%rbp
  .cfi_def_cfa 7, 8
  ret
  .cfi_endproc
.LFE0:
  .size	main, .-main
  .ident	"GCC: (GNU) 15.2.1 20260123 (Red Hat 15.2.1-7)"
  .section	.note.GNU-stack,"",@progbits
```


_Dans le reste de ce cours, nous allons utiliser l'exemple support du langage 68000 (ou 68k)._

== Un premier exemple de code dans sim68k

Voici un exemple de code :
#figure(caption: [Exemple de code en 68k])[
  #image("/assets/image-36.png", height: 200pt)
]

Un programme est composé :
- D'une section *DATA* : données stockées en mémoire.
- D'une section *CODE* : programme stocké en mémoire.

Chaque ligne est composée d'une *étiquette*, une *mnémonique*, des *opérandes* et un *commentaire*.

#def(
  "Étiquette",
)[Une *étiquette* (optionnelle) correspond à l'adresse de l'instruction qui suit (agit comme un label sur l'instruction).]

#def("Mnémonique")[Une *mnémonique* est le nom d'une instruction.]

#def(
  "Opérande",
)[Les *opérandes* sont les paramètres des instructions, et sont séparées par des virgules. Les instructions en 68k peuvent avoir 0, 1, 2 opérandes.]

#def("Commentaire")[Les *commentaires* commencent par un `";"` (ce sont des commentaires de ligne comme `//`).]

#attention[
  il faut indenter le code avec des tabulations, et non des espaces.
]

== Architecture du 68000

Ce processeur *CISC* possède 68k transistors, ses adresses sont sur 24 bits, ses données et son ALU sont sur 16 bits, a 18 registres et a deux modes de fonctionnement : superviseur et utilisateur (on va se concentrer sur le mode utilisateur).

=== Les registres de données

Il y a 8 registres de données D7 à D0 qui font chacun 32 bits, permettant de stocker tout type de données. On peut y accéder sur 8, 16 ou 32 bits (voire figure ci-dessous).
#figure(caption: [Représentation en mémoire])[
  #image("/assets/image-37.png")
]

=== Les registres d'adresse
Il y a 7 registres d'adresse A6 à A0 qui font chacun 32 bits, permettant de stocker des adresses. On peut y accéder sur 16 ou 32 bits (voire figure ci-dessous).

#rk[
  en réalité, les bits de l'octet de poids fort (de 24 au 31) ne sont jamais utilisés (la taille du bus d'adresses étant de 24 bits)
]

=== Les registres spéciaux

Le registre A7 (32 bits) permet d'accéder au *pointeur de pile* (registre USP ou SSP en fonction du mode courant (utilisateur ou superviseur))

Le registre PC (32 bits) est le *compteur ordinal*.

Le registre SR (16 bits) est le *registre d'état* (State Register). Il peut stocker l'overflow, les retenues… Sa partie accessible à l'utilisateur s'appelle CCR (Condition Code Register).

Voici un schéma récapitulatif :
#figure(caption: [Schéma récapitulatif])[
  #image("/assets/image-38.png")
]

== Exemples de programmes

#def(
  "Directive",
)[Une *directive* est un morceau de code qui ne fait *pas* partie des instructions (un peu comme un `#include` ou un `#define` en C).]

Pour initialiser la mémoire, on va utiliser les directives *DC* et *DS*.

=== La directive DC (Define Constant)

Il existe plusieurs modes pour la directive DC :
- DC.B $->$ pour initialiser un octet (_byte_) ou une chaine. Ex `DC.B 4`. Pour une chaine, cela pointe vers le premier caractère, qui se finit elle-même par un `\0`, et qui est codée en ASCII, comme en C.
- DC.W $->$ pour initialiser un mot (_word_) sur 2 octets.
- DC.L $->$ pour initialiser un long mot (_long_) sur 4 octets.

#rk[
  on peut mettre `'$'` à gauche d'un nombre pour être en mode hexadécimal. (Ex : `$FF`)
]

=== La directive DS (Define Storage)

On a comme pour la directive DC trois modes :
- DS.B
- DS.W
- DS.L
$arrow.hook$ _Cette directive n'initialise pas la mémoire, elle ne fait que réserver l'espace._

=== Accès aux données

Pour accéder à une donnée stockée en mémoire, il faut son *adresse*. On peut ajouter une *étiquette* (_label_) pour "marquer" l'adresse de notre instruction (comme pour une instruction).


=== Quelques instructions

- Copie de données : `MOVE`
- Opérations arithmétiques : `ADD`, `SUB`, `MULS` (pour les entiers signés), `MULU` (pour les entiers non signés)
- Branchements *inconditionnels* : `BRA`
- Branchements *conditionnels* : `BEQ` (Branch EQual), `BNE` (Branch Not Equal)

#attention[
  par défaut un nombre entré comme est considéré comme une adresse. Il faut mettre un `#` devant le nombre pour préciser que c'est une valeur *immédiate* ($->$ On désigne bien une valeur et non une adresse).

  Si on veut désigner la valeur 123 on écrira `#123` à la place de `123`

  `MOVE.L    124, 132` \ va copier la valeur se *trouvant dans la case 124* à l'adresse 132

  `MOVE.L    #124, 132` \ va par contre mettre *la valeur constante* 124 à l'adresse 132.
]


==== MOVE

`MOVE.L     src, dest` va copier les données de src à dest.

#rk[
  le `".L"` signifie ici qu'on fait l'instruction sur un *mot long* (comme pour DC et DS). On pourrait utiliser `MOVE.W` ou `MOVE.B` sur d'autres types.
]


==== ADD

`ADD.L      src, dest` va être équivalent à un `dest += src`.

==== BRA

`BRA        adresse` va sauter à l'adresse en paramètre (comme un `jump`).

==== BEQ
`BEQ        adresse` est un peu plus subtile. Elle va agir comme un `BRA` *uniquement* si le flag $z=1$ dans le CCR (si le résultat d'une soustraction a donné 0). Sinon, elle ne fait rien.

#rk[
  Si `BEQ` suit `CMP` et que les deux valeurs testées sont *égales*, on aura aussi $z=1$ (En fait, `CMP` agit comme une soustraction, mais qui ne garde pas le résultat (car $a<b <=> a-b<0$)).
]


== Disposition des données en mémoire

#def(
  "Adresse d'un mot long",
)[L'adresse d'un mot long est l'adresse la *plus faible* (la première rencontrée en mémoire), peu importe si c'est le bit de poids fort ou de poids faible.]

En fonction de *l'ordre* dans lequel on stocke les octets (octet de poids faible en premier ou en dernier), on aura deux méthodes d'encodage : Little Endian (petit boutisme) ou Big Endian (gros boutisme).

- Little Endian $->$ l'octet de poids faible est au *début*.
- Big Endian $->$ l'octet de poids faible est à la *fin*.

#attention[
  l'ordre concerne uniquement les octets, pas les bits !! Par exemple le nombre `$00ABCDEF` sera stocké de la manière suivante en Little Endian : `$EF|CD|AB|00`.
]

#rk[
  Il n'existe pas de convention "standard" sur quel mode utiliser, dans certains domaines c'est le Big Endian, dans d'autres c'est le Little Endian.
]
== Éléments d'architecture du 68k

=== ALU

LE M68000 possède une ALU pouvant faire :
- Des additions, soustractions entières.
- Des multiplications et division (signées et non signées).
- Des comparaisons.
- Calculer l'opposé.
- Des Opérations logiques : `AND`, `OR`, `EOR`(c'est le XOR), `NOT` (et bitwise)

=== Les registres

Il existe deux types de registre, les registres de *données* et les registres *d'adresse*, qui peuvent stocker des mots longs sur 32 bits. On n'est cependant pas obligés de les manipuler sur 32 bits. En effet :
- On peut modifier directement l'*octet* de poids faible des registres de *données uniquement*
- On peut modifier directement *le mot* de poids faible des registres de *données ou d'adresse*
- On peut modifier directement *le mot long* des registres de *données ou d'adresse*

#rk[
  Dans ce cours, on manipulera uniquement sur 32 bits (même si on a vu que le bit de poids fort ne sert pas à cause de la taille du bus).
]

=== Le registre SR (Status Register)
Le registre SR décrit le mode de fonctionnement et l'état du processeur.

Il contient notamment le *CCR* (Condition Code Register), auquel on va plus précisément s'intéresser. Ce dernier possède des *drapeaux* (_flags_).

Dans le CCR, on retrouve à la fin les flags $X, N, Z, V, C$

- $C$ (Carry) : retenue sortante.
- $V$ (oVerflow) : Dépassement (complément à 2).
- $Z$ (Zero) : 1 si le résultat vaut 0.
- $N$ (Negative) : 1 si négatif (complément à 2)
- $X$ (eXtension) : cela vaut $C$ pendant les opérations arithmétiques.

$arrow.hook$ _Il est possible de voir dans la documentation les équations qui permettent de trouver les flags dans différentes opérations._

== Les Instructions de branchement BCC <BCC>

Les *branchements conditionnels* permettent de sauter à une nouvelle adresse pour la prochaine instruction à exécuter, modifiant la valeur du *registre PC*.

On a différents types de branchements conditionnels
- `BEQ` : Branchement si dernier résultat $=0$
- `BNE` : Branchement si dernier résultat $eq.not 0$
- `BGE` : Branchement si dernier résultat $>=0$
- `BGT` : Branchement si dernier résultat $>0$
- `BLE` : Branchement si dernier résultat $<=0$
- `BLT` : Branchement si dernier résultat $<0$

En général ces branchements peuvent être utilisées après une instruction de comparaison `CMP`.

On peut alors retrouver les conditions de branchement à partir des flags de CCR :
- `BEQ` : $Z$
- `BNE` : $overline(Z)$
- `BGE` : $N dot V + overline(N) dot overline(V)$
- `BGT` : $N dot V dot overline(Z) + overline(N) dot overline(V) dot overline(Z)$
- `BLE` : $N dot overline(V) + overline(N) dot V + Z$
- `BLT` : $N dot overline(V) + overline(N) dot V$

== Mode d'adressage

Jusqu'à là, on s'en est beaucoup servi sans jamais se pencher dessus rigoureusement. On s'en sert à chaque fois qu'on utilise une instruction avec des opérandes.

#exemple[
  `INSTRUCTION`   $underbrace("addrA", "utilise un mode d'adressage"), underbrace("addrB", "utilise un mode d'adressage")$
]

#def("Mode d'adressage")[Un *mode d'adressage* spécifie *où* sont les opérandes d'une instruction.]

#def("Adresse effective")[L'*adresse effective* est l'*emplacement* de cet opérande. Elle peut être :]
- Une adresse dans la mémoire.
- Un registre.
- Rien du tout, dans le cas des valeurs immédiates.


=== Modes d'adressage directs (par registre)

Adressage *direct* par *registre de données* ou *registre d'adresse* : on désigne les registres sous la forme `An` ou `Dn`.

#exemple[
  `MOVE.L     D2, D3` \
  `MOVE.L     D2, A1` $->$ normalement interdit (voir remarque)
]

#rk[
  En théorie, il est interdit d'avoir un registre d'adresse en destination, il faut utiliser `MOVEA`. Cependant la plupart des assembleurs, comme celui du 68k remplacent automatiquement `MOVE` par `MOVEA`.
]

=== Adressage immédiat

Un adressage immédiat spécifie directement la valeur qu'on souhaite passer en opérande. On la note alors avec un `"#"` devant.

#rk[
  une valeur immédiate ne peut pas être une opérande de destination.
]

#exemple[
  `MOVE.L    #5, D4` copie la valeur 5 dans D4.
]

=== Adressage absolu (long)

Un *adressage absolu* donne directement sa *position* dans la mémoire.

#exemple[
  `MOVE.L    4, D2` va chercher la valeur à l'adresse 4 et la recopier dans D2.
]

=== Mode d'adressage indirect par registre d'adresse
_Ce mode concerne uniquement la lecture._

On va lire une valeur dans la mémoire, mais l'adresse n'est *pas donnée directement*. Elle est *calculée* à partir d'une *adresse stockée* dans un des $A_n$ (*registre d'adresse*). On va retrouver l'arithmétique des pointeurs.

On accède à la *valeur de la mémoire* à l'adresse $A_n$ en faisant ($A_n$) (qui est en quelque sorte équivalent à un `*An` en C).

#exemple[
  `MOVE.L    (A1), D3` \
  serait équivalent à `D3 = Mem[A1]` en pseudo code.
]

#rk[
  pour récupérer l'adresse d'une variable, on pourra utiliser `LEA   VAR,An` qui serait équivalent à un `An = &VAR` en C.
]

=== Adressage registre indirect avec post-incrémentation

On note $(A_n)+$ pour accéder à la valeur de la mémoire à l'adresse $A_n$ puis incrémenter le contenu du registre $A_n$. *L'incrément dépend de la taille* (comme pour les pointeurs en C). \
$arrow.hook$ _C'est pratique pour parcourir un tableau et pour manipuler la pile._

On a l'équivalence en C : \
`MOVE.L    (A1)+,D3` $<=>$ `D3 = *(A1++)`

#rk[
  Il n'existe pas de pré-incrémentation (le `++A1` en C)
]

=== Adressage registre indirect avec pré-décrémentation

C'est le dual en quelque sorte de l'adressage avec post-incrémentation.

On note $-(A_n)$ pour décrémenter le contenu de $A_n$ puis accéder à la valeur de la mémoire à l'adresse $A_n$.

Ceci est équivalent en C à un `*(--A1)`

=== Adressage registre indirect avec déplacement

On note $d(A_n)$ avec $d$ une valeur signée sur 16 bits pour accéder à la valeur de la mémoire à l'adresse $A_n+d$.

#attention[
  Ici, le calcul d'adresse ne change pas suivant la taille des opérandes (on se déplace octet par octet).
]

#exemple[
  `MOVE.L    8(A1), D3  ` permet d'accéder au mot long d'adresse $A_1+8$
]

=== Adressage indirect avec déplacement relatif au registre PC

On note $d("PC")$ de la même manière que le précédent mode, à la différence qu'on a ici PC au lieu de $A_n$. On est donc ici dans la partie *donnée*.

#exemple[
  `BRA    2(PC)`
]

#rk[
  *ON N'UTILISERA PAS CE MODE* ! À la place, on utilisera des étiquettes pour faire les branchements.
]

== Instructions de base
=== Instruction `MOVE`
L'instruction suivante :
$
  "MOVE" "   " underbrace(<e a_1>, "adresse source") " ," underbrace(<e a_2>, "adresse destination")
$
copie la valeur à l'adresse $<e a_1>$ à l'adresse $<e a_2>$

#rk[
  Il est interdit de mettre $d("PC")$ pour $<e a_2>$ dans un MOVE (cela va écrire dans le programme)
]

=== Instruction `LEA`

L'instruction suivante :
$
  "LEA" "   " <"etiquette"> "  ,  " A_n
$
permet de mettre `etiquette` dans $A_n$

=== Instruction `CMP`

L'instruction suivante :
$
  "CMP" "   " <e a_1> "  ,  " <e a_2>
$
calcule la soustraction des valeurs aux adresses $<e a_1>$ et $<e a_2>$ *sans stocker le résultat*. \
$arrow.hook$ On modifie $N$, $Z$, $V$ et $C$.

=== Instruction `BRA` et `BCC`

Les instructions conditionnelles (BCC) et non conditionnelles (BRA) ont déjà été vues ici : @BCC

== Instructions arithmétiques

=== Instructions `ADD` / `SUB`
Les instructions arithmétiques ADD (ADDA, ADDI, ADDQ, ADDX) et SUB (SUBA, SUBI, SUBQ, SUBX) partagent la même syntaxe :

$
  "INST" "   " underbrace(<e a_1>, "adresse du premier élément") "  ,  " underbrace(<e a_2>, "adresse du 2e élément / du résultat")
$
$->$ Le résultat sera stocké dans $<e a_2>$

=== Multiplication `MULS` / `MULU`
Les instructions MULS/MULU partagent la même syntaxe :

$
  "INST" "   " <e a_1> "  ,  " D_n
$
$->$ On va multiplier la valeur à $<e a_1>$ qui est sur *16 bits* avec la valeur à $D_n$ sur *16 bits* et le stocker dans $D_n$ sur *32 bits*

=== Division `DIVS` / `DIVU`
Les instructions DIVS/DIVU partagent la même syntaxe :
$
  "INST" "   " <e a_1> "  ,  " D_n
$
#attention[
  Ici, on va diviser la valeur dans $D_n$ (*32 bits*) par celle dans $<e a_1>$ (*16 bits*) et on va ranger le quotient dans les bits de *0 à 15* de $D_n$, et le reste dans les bits de *16 à 31* de $D_n$.
]
=== La négation `NEG`

La syntaxe de NEG est la suivante :
$
  "NEG" "   " <e a_1>
$
L'instruction NEG va permettre d'obtenir l'opposé en complément à 2 de $<e a_1>$ et va le stocker dans $<e a_1>$.

== Instructions logiques

=== Instructions `AND` / `OR` / `EOR`
Les instructions AND/ANDI, OR/ORI, EOR/EORI (c'est le XOR) partagent la même syntaxe :
$
  "INST" "   " <e a_1> "  ,  " <e a_2>
$
=== L'instruction `NOT`
La syntaxe de NOT est la suivante :
$
  "NOT" "   " <e a_1>
$
$->$ Cela va calculer le NON sur tous les bits et le stocker dans $<e a_1>$.

=== Instructions de décalage des bits

Il existe *trois* types de décalage :
- `ASR`/`ASL` : décalage *arithmétique* $->$ ne décale pas le bit de signe (cela a un effet lors du décalage à droite). Cela est utile pour la division par 2.
- `LSL`/`LSR` décalage *logique* $->$ décale tous les bits et met des 0 pour combler les vides.
- `ROL`/`ROR` décalage *circulaire*.

== La pile (_stack_)
$->$ _On sera interrogé là-dessus_ ($approx$ 4 points)

La *pile* est une zone de la mémoire qui permet de stocker des valeurs *temporaires*. Elle est de type *LIFO* et permet de mettre en œuvre des appels de fonctions. Elle possède trois opérations :
- *Empiler*.
- *Dépiler*.
- *Consulter*.

Voici un schéma représentatif :
#figure(caption: [Représentation d'une pile])[
  #image("/assets/image-43.png", height: 200pt)
]
_Ici, le "stack pointer" est $A_7$._
=== Empilage (_push_)
Pour empiler (_push_) une valeur, on va utiliser `MOVE.L` combiné à une *pré-décrémentation* sur $A_7$.
#figure(caption: [Empilage])[
  #image("/assets/image-44.png")
]

#rk[
  quand on *ajoute* un élément, le pointeur *décrémente* et quand on en *retire*, le pointeur *incrémente*.
]

#rk[
  Dans ce cours, toutes les opérations sur la pile sont faites sur des *mots longs*. (Le simulateur qu'on utilise ne permet des accès à la pile qu'avec des mots longs).
]

=== Dépilage (_pop_)

Pour dépiler (_pop_), il existe deux méthodes :
- dépiler en *stockant* la valeur.
- dépiler *sans stocker* la valeur.
$->$ Si on veut *stocker* la valeur, on va utiliser `MOVE.L` combiné à une *post-incrémentation* sur $A_7$.
#figure(caption: [Dépilage])[
  #image("/assets/image-45.png")
]

$->$ Si on veut dépiler *sans stocker*, on va juste ajouter 4 (taille d'un mot long), à la main, avec un `ADD.L`. On peut aussi dépiler *plusieurs* valeurs d'un coup en utilisant un multiple de 4.
#figure(caption: [Dépilage (sans stockage)])[
  #image("/assets/image-46.png")
]

#rk[
  les valeurs sont en réalité au même endroit, mais elles seront écrasées lors des prochain "push".
]

=== Consultation des valeurs sans modifier la pile <consulter>
Pour consulter des valeurs sans modifier la pile, il faut juste ne pas toucher à $A_7$ et utiliser le mode d'adressage avec *déplacement*, en utilisant un *multiple de 4*.
#figure(caption: [Consultation sans modification de la pile])[
  #image("/assets/image-47.png")
]

== Appel de fonction
=== Pourquoi utiliser la pile pour un appel de fonction ?

L'utilisation de la pile pour les appels de fonction permet :
- Un mécanisme *uniforme* pour toutes les fonctions.
- Un *appel de fonction dans une fonction* (et la récursivité).
- De ne pas être limité par le faible nombre de registres.

On va l'utiliser pour stocker :
- Les *arguments des fonctions* (copie des arguments).
- L'*adresse de retour* de la fonction ($->$ quelle sera l'adresse à mettre dans PC ?).
- *Sauver les valeurs* contenues dans les registres avant de les écraser pour les besoins de la fonction appelée.

=== `JSR` et `RTS`
Pour les appels de fonctions, on aura besoin des instructions :
- `JSR` (_Jump To Subroutine_) : *empile* l'adresse de retour puis *saute* à l'adresse d'une fonction (son étiquette)
- `RTS` (_Return To Subroutine_) : *dépile* l'adresse de retour et *saute* à cette adresse.

On utilisera quelques conventions :
- $D_0$ stockera la *valeur de retour* de la fonction. Sinon, l'appel de la fonction ne change *aucun autre registre* $A_i$ ou $D_i$.
- Ce qui est empilé sera dépilé par la *même* fonction (sauf en soi pour `JSR` / `RTS` techniquement).

=== Procédure complète (exemple pratique)
L'appel de fonction se fait en 8 étapes (_on sera interrogés dessus en partiel_)

Pour un appel de fonction $f(a, b, c)$ à partir d'une fonction MAIN :

1. MAIN *empile* les arguments de $f$ dans l'*ordre inverse* : on empile $c$, $b$, puis $a$.
2. On *saute* au code de la fonction $f$ avec `JSR F`, qui *empile* l'adresse de retour.
3. Dans $f$, on *sauve*, en empilant, la valeur des registres que l'on va utiliser (sauf pour $D_0$).
4. On va *consulter* les arguments dans la pile (sans la modifier).
5. Une fois le calcul terminé, $f$ doit *rétablir* les valeurs des registres initiales.
6. On *saute* pour revenir dans le MAIN avec `RTS`, qui *dépile* l'adresse de retour.
7. MAIN *dépile* les arguments
8. (_optionnel_) MAIN copie la valeur de retour ($D_0$)


=== Étape 1 & 2
#grid(
  columns: (auto, auto),
  image("/assets/image-49.png", height: 150pt),
  align: horizon,
  [
    1. MAIN empile $c$, $b$, puis $a$.
    2. `JSR` empile `RET` (l'adresse de retour).
  ],
)

=== Étape 3

#grid(
  columns: (auto, auto),
  image("/assets/image-50.png", height: 150pt),
  align: horizon,
  [
    3. $f$ fait un "backup" de $A_1$, $A_2$ et $D_3$ dans la pile pour les utiliser dans son calcul.
  ],
)

=== Étape 4
#grid(
  columns: (auto, auto),
  image("/assets/image-51.png", height: 150pt),
  align: horizon,
  [
    4. On consulte les argument (sans dépiler, voir @consulter).

    #rk[
      Il faut bien compter à la main les cases qui séparent le *sommet* des *arguments*.
    ]
  ],
)

=== Étapes 5 & 6
#grid(
  columns: (auto, auto),
  image("/assets/image-52.png", height: 150pt),
  align: horizon,
  [
    5. $f$ a terminé. Elle dépile les valeurs "sauvées" pour les remettre à leur place.
    6. `RTS` dépile `RET` dans `PC`
  ],
)
=== Étape 7
#grid(
  columns: (auto, auto),
  image("/assets/image-53.png", height: 150pt),
  align: horizon,
  [
    7. MAIN dépile les arguments.
  ],
)

_Un exemple d'exercice demandé au partiel est disponible et expliqué dans la vidéo 36._
