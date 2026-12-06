#import "../../../common/template.typ": *
#import "@preview/curryst:0.6.0": prooftree as curryst-prooftree, rule
#import "@preview/cetz:0.4.0"
#import "@preview/cetz-venn:0.1.4": venn2

// Schémas de preuve et diagrammes de Venn : SVG dans la version web.
#let prooftree(..args) = html-frame(curryst-prooftree(..args))
#let cetz-canvas(..args) = html-frame(cetz.canvas(..args))

#let indent(body) = pad(left: 1.5em, body)
#set heading(numbering: "1.")

#show: template.with(
  cours: "Logique",
  auteur: "Raphaël Glet",
  niveau-scolaire: "Licence 3",
  semestre: "Semestre 5",
  annee: "2025-2026",
)

= Logique booléenne
== Introduction
On définit l'ensemble des booléens $BB = {0, 1}$ (0 pour faux, 1 pour vrai)

On note $top$ ("top") une variable toujours vraie et $bot$ ("bottom") toujours fausse

#def("Variable booléenne")[*Variable booléenne* : une variable qui est dans $BB$.]

#def("Fonction booléenne")[*Fonction booléenne* : une fonction qui va de $BB^n$ dans $BB$.]

#def("Table de vérité")[*Table de vérité* : ]
On peut représenter une fonction booléenne sous forme de table.
#figure(
  caption: [Table de vérité],
)[
  #table(
    columns: (auto, auto, auto),
    align: horizon,
    table.header([$a$], [$b$], [$f(a, b)$]),
    [$0$], [$0$], [$f(0, 0)$],
    [$0$], [$1$], [$f(0, 1)$],
    [$1$], [$0$], [$f(1, 0)$],
    [$1$], [$1$], [$f(1, 1)$],
  )
]

Cela fonctionne pour tous les $n$-uplets en mettant toutes les combinaisons dans les lignes (ce qui nous donne $2^n$ lignes)

Voici quelques fonction booléennes:

- Le ET logique "$and$"

#figure(
  caption: [ET logique],
)[
  #table(
    columns: (auto, auto, auto),
    align: horizon,
    table.header([$a$], [$b$], [$a and b$]),
    [$0$], [$0$], [$0$],
    [$0$], [$1$], [$0$],
    [$1$], [$0$], [$0$],
    [$1$], [$1$], [$1$],
  )
]

- Le OU logique "$or$"

#figure(
  caption: [OU logique],
)[
  #table(
    columns: (auto, auto, auto),
    align: horizon,
    table.header([$a$], [$b$], [$a or b$]),
    [$0$], [$0$], [$0$],
    [$0$], [$1$], [$1$],
    [$1$], [$0$], [$1$],
    [$1$], [$1$], [$1$],
  )
]
- L'implication "$->$"

#figure(
  caption: [Implication logique],
)[
  #table(
    columns: (auto, auto, auto),
    align: horizon,
    table.header([$a$], [$b$], [$a -> b$]),
    [$0$], [$0$], [$1$],
    [$0$], [$1$], [$1$],
    [$1$], [$0$], [$0$],
    [$1$], [$1$], [$1$],
  )
]

- La négation "$not$"

#figure(
  caption: [NON logique],
)[
  #table(
    columns: (auto, auto),
    align: horizon,
    table.header([$a$], [$not a$]),
    [0], [1],
    [1], [0],
  )
]
#rk[
  l'implication $a -> b$ peut s'exprimer comme $b or not a$

]

== Formules booléennes

On construit les formules booléennes par induction:

- Une variable booléenne est une formule booléenne.
- La négation d'une formule booléenne est une formule booléenne.
- La conjonction, la disjonction et l'implication de deux formules booléennes est une formule booléenne.

Exemple bidon:
$
  ((q or r) -> not p and (q -> r))
$

*Ordre de priorité*:
$
  not "  " > "  " and "  " > "  " or "  " > "  " ->
$
Pour deux mêmes fonctions, l'ordre de priorité est défini :
- à #underline[*gauche*] pour $or$ et $and$
- à #underline[*droite*] pour $->$

== Représentation arborescente
Étant donné qu'il n'y a pas d’ambiguïté sur l'ordre des opérations, on peut représenter n'importe quelle formule sous la forme d'un arbre.
Exemple pour la formule
$
  a and b -> c -> a or b and c
$
On parenthèse comme ça :
$
  (a and b) -> (c -> (a or (b and c)))
$
On a donc l'arbre suivant :
#figure(caption: [Représentation arborescente])[
  #circle_tree(text-size: 11pt, node-width: 14pt)[
    - $->$
      - $and$
        - $a$
        - $b$
      - $->$
        - $c$
        - $or$
          - $a$
          - $and$
            - $b$
            - $c$
  ]
]

== Formules équivalentes

Si pour toute valuation $nu$ on a $nu(G) = nu(F)$, alors on note $G equiv F$ ($G$ et $F$ ont la même table de vérité)

== Propriétés

*Lois de De Morgan*: $not (a or b) equiv not a and not b$ et $not (a and b) equiv (not a or not b)$ (on peut étendre pour un $n$ quelconque par récurrence)

== Formes normales

#def("Littéral")[*Littéral* : formule qui est soit une variable booléenne, soit la négation d'une variable booléenne.]

#def("Clause")[*Clause* : disjonction de littéraux, i.e $l_1 or l_2 or ... or l_n$]

#def("Forme normale conjonctive")[*Forme normale conjonctive* : conjonction de clause]

#def(
  "Terme",
)[*Terme* : conjonction de littéraux i.e $l_1 and l_2 and ... and l_n$ (un peu la même chose que les closes mais avec des "ET")]

#def("Forme normale disjonctive")[*Forme normale disjonctive*: disjonction de termes]

== Passage d'une formule à une forme normale conjonctive

*#underline[Théorème :]* Toute formule booléenne quelconque est équivalente à une forme normale conjonctive/disjonctive

On dispose de deux méthodes pour passer d'une formule à une forme normale conjonctive/disjonctive :
+ Méthode par simplification de la formule
+ Méthode avec table de vérité

#underline[*Première méthode*] : _Méthode par simplification de la formule :_
#indent[
  Le principe est le suivant :
  - On remplace les $a -> b$ par des $b or not a$
  - On déplace les $not$ sur les littéraux (exemple : $not(a or b or c)$ devient $not a and not b and not c$)
  - On remplace $not not a$ par $a$
  - On utilise la distributivité de $and$ par rapport à $or$ (ou inversement, en fonction de si on veut une forme normale conjonctive ou disjonctive). Exemple $a and (b or c)$ devient $a and b or a and c$

  _Et on fait ça jusqu'à ce qu'on aie une forme normale conjonctive/disjonctive... _
]

#underline[*Deuxième méthode*] : _Méthode avec table de vérité_
#indent[
  1. On commence par dresser la table de vérité, utile pour la suite.
  2. On pose la formule en partant de la fin, en donnant la formule suivante, ici pour une forme normale disjonctive avec trois variables $a$, $b$ et $c$ :
  $
    underbrace((square a and square b and square c) or (square a and square b and square c) or ... or (square a and square b and square c), "autant de clauses que de lignes dans la table")
  $
  3. Maintenant, on remplace les $square$ par $not$ ou rien, de telle sorte à ce qu'on obtienne la même sortie pour toutes les lignes de la table de vérité.
]


*Exercice* :
mettre sous forme normale conjonctive :
$
  F = (q or r) and (not p -> (p -> q))
$

En utilisant la première méthode, on a :
$
  F & equiv (q or r) and (not p -> (p->q)) \
    & equiv (q or r) and (not p -> (q or not p)) \
    & equiv (q or r) and underbrace((q or not p or not not p), top) \
    & equiv (q or r) \
$
= Logique propositionnelle
== Calcul propositionnel
La *logique propositionnelle* s'intéresse plus à la *modélisation* de la logique

*Petite illustration de modélisation* : \
_On s'intéresse à un jeu dans lequel il y a trois coffres, dont un qui contient une somme d'argent. L'animateur indique également :_ \
- _Si la somme n'est pas dans le coffre de gauche, elle n'est pas non plus dans le coffre du milieu._
- _La somme est soit dans le coffre du milieu, soit dans le coffre de droite._

On modélise la présence de la somme dans le coffre par les variables $g$, $m$ et $d$. On peut donc traduire les trois affirmations par :

$
  cases(
    (g and not m and not d) or (not g and m and not d) or (not g and not m and d),
    not g -> not m,
    m or d
  )
$
Le ET logique de ces trois formules nous donne une formule qui est satisfaite uniquement pour $d=1$, $m=0$ et $g=0$.

#def(
  "Évaluation",
)[*Évaluation* : (ou interprétation) (ou valuation) est une fonction de l'ensemble des variables propositionnelles dans $BB$. Elle correspond en gros à une ligne de la table de vérité. Pour une évaluation $rho$, on note $rho[[F]]$ l'évaluation de la formule $F$. On définit l'évaluation d'une formule par induction ($rho[[F]] in BB$) :]

#rect(stroke: 0.4pt)[
  + $rho[[p]] = rho(p)$
  + $rho[[not G]] = 1 - rho[[G]]$
  + $rho[[G or H]] = max(rho[[G]], rho[[H]])$
  + $rho[[G and H]] = rho[[G]] times rho[[H]]$
  + $rho[[G -> H]] = max(1-rho[[G]], rho[[H]])$
]

#def("Formule valide, satisfiable, invalide, insatisfiable")[Une formule $F$ est dite :]
- *Valide* si pour toute valuation $rho$, on a $rho[[F]] = 1$
- *Satisfiable* si il existe une valuation $rho$ telle que $rho[[F]] = 1$
- *Invalide* si il existe une valuation $rho$ telle que $rho[[F]] = 0$
- *Insatisfiable* si pour toute valuation $rho$, on a $rho[[F]] = 0$

*Exercice* :
- La formule $p -> (q -> not p)$ est-elle valide ?
#rk[
  *Réponse* : $p -> (q -> not p) equiv p->(not p or not q) equiv not p or not q or not p equiv not p or not q$, on voit donc que pour $p=1$ et $q=1$ la formule est évaluée à 0, elle n'est donc pas vraie pour toute évaluation, et n'est donc pas valide.
]

- La formule $p -> (q -> not p)$ est-elle satisfiable ?

#rk[
  *Réponse* : Oui, pour $p=0$ et $q=0$ par exemple.
]

- La formule $not p and q and (not p -> not q)$ est-elle une contradiction

#rk[
  *Réponse* : Oui (faire la table de vérité).
]

#def(
  "Ensemble satisfaisable",
)[Un ensemble $Gamma$ de formules est dit *satisfaisable* (ou satisfiable), si il existe une évaluation qui satisfait *TOUTES* les formules de $Gamma$.]

#rk[Un ensemble de formules satisfaisables n'est pas nécessairement un ensemble satisfaisable de formules.]

$arrow.hook$ _Exemple : $Gamma = {p, not p}$_

#def(
  "Conséquence",
)[Une formule $F$ est une *conséquence* d'un ensemble $Gamma$ de formules, si toute évaluation qui satisfait *TOUTES* les formules de $Gamma$, satisfait aussi $F$.] \
On écrit alors : $Gamma models F$

#rk[

  - $Gamma union {F} models F$ (si $F$ est dans $Gamma$, alors $Gamma models F$)
  - Si $F$ est une tautologie, alors pour tout $Gamma$ on a $Gamma models F$
  - Si $Gamma$ n'est pas satifaisable, alors pour tout $F$ on a $Gamma models F$
  - $emptyset models F <=> F "est une tautologie"$. Dans ce cas, on note $models F$.
]

*Propriété* : Soit $Gamma$ un ensemble de formules et $G, H$ deux formules. On a la propriété suivante :
$
  Gamma union {G} models H <=> Gamma models G -> H
$

#rk[
  deux formules $F$ et $G$ sont équivalentes si et seulement si :
  $
    {F} models G "et" {G} models F
  $
]

== Substitutions de formules

#def(
  "Substitution",
)[Une *substitution* est une fonction qui *remplace* dans une formule les variables propositionnelles par des formules.]

#exemple[
  Soit $x_0, x_1$ deux variables propositionnelles. Soit $sigma$ définie telle que :
  $
    cases(
      sigma(x_0) = x_0 -> x_0,
      sigma(x_1) = not x_0,
      sigma(x) = x "pour toute autre variable"
    )
  $

  + pour $Phi = x_0 or x_0$, on a $sigma(Phi) = (x_0 -> x_0) or (x_0 -> x_0)$
  + pour $Psi = x_1 or (x_0 -> y)$, on a $Psi = not x_1 or ((x_0 -> x_0) -> y)$
]

#rk[
  *Définition d'une substitution* : _de manière plus formelle, on peut définir une substitution par induction_ :

  Cas de base :
  - Si $F = p$, avec $p$ une variable propositionnelle, alors $sigma(F) = sigma(p)$

  Induction :
  - Si $F = not G$, alors $sigma(F) = not sigma(G)$
  - Si $F = G or H$, alors $sigma(F) = sigma(G) or sigma(H)$
  - Si $F = G and H$, alors $sigma(F) = sigma(G) and sigma(H)$
  - Si $F = G -> H$, alors $sigma(F) = sigma(G) -> sigma(H)$
]

*Propriété* :
$
  Gamma models F => sigma(Gamma) models sigma(F)
$


== Systèmes de connecteur

Une formule est construite à partir de :
- L'ensemble des *connecteurs* $C = {and, or, ->, not}$.
- L'ensemble des variables propositionnelles
- les deux symboles de parenthésage "(" et ")"

#def("Système de connecteurs")[Un *système de connecteurs* est un ensemble de connecteurs.]

#def(
  "Système de connecteurs complet",
)[Un système de connecteurs $C$ est dit *complet* si la sémantique des formules construites à partir de $C$ permet d'engendrer l'ensemble des fonctions booléennes.]

#exemple[

  - ${and, or, not}$ est complet
  - ${and, or, not, ->}$ est aussi complet, car il contient l'ensemble du dessus.
  - ${->, not}$ est complet
  - ${"nor"}$ et ${"nand"}$ sont des systèmes complets.
]

#def(
  "Système de connecteurs minimal",
)[Un système de connecteur complet est *minimal* s'il ne contient pas de sous-ensemble strict lui aussi complet.]

Il existe 2 connecteurs particuliers : $upright(bold(F))$ et $upright(bold(V))$ qui sont d'arité $0$ ($0$ paramètres).

#rk[
  ${bold(upright(F)), ->}$ est minimal.
]
= Le système axiomatique de preuves

== Introduction

Précédemment, on avait utilisé les valuations pour prouver qu'une formule est vraie (avec une table de vérité). Maintenant, on va utiliser un autre raisonnement, pour prouver des formules.

Un *système axiomatique de preuves* est composé :
- D'axiomes.
- De règles.

#def(
  "Preuve d'une formule",
)[Une *preuve d'une formule* est une dérivation construite à l'aide des *règles*, et à partir des *hypothèses* et des *axiomes*, et qui se termine par une *conclusion*.]


== Axiomes
#def(
  "Schéma d'axiome",
)[Un *schéma d'axiome* est une formule qui est une tautologie. Un *axiome* est un élément obtenu par une substitution d'un schéma d'axiomes. On dit d'un schéma qu'il _engendre_ des axiomes.]

#exemple[
  $p -> not not p$ est un schéma d'axiomes, et donc pour toute formule $G$, on a l'axiome $G -> not not G$ (_$G$ est une substitution de la formule_)
]

_On peut énumérer les axiomes comme des substitutions des formules suivantes :_
$
   A_1 & : p -> (q -> p) \
   A_2 & : (p->(q->r))->((p->q)->(p->r)) \
   A_3 & : p -> not not p \
   A_4 & : not not p -> p \
   A_5 & : (p -> q) -> (not q -> not p) \
   A_6 & : p->(q->(p and q)) \
   A_7 & : (p and q) -> p \
   A_8 & : (a and q) -> q \
   A_9 & : p -> (p or q) \
  A_10 & : q -> (p or q) \
  A_11 & : not p -> ((p or q) -> q)
$

$arrow.hook$ En d'autres termes, $A_1, ..., A_11$ sont des schémas d'axiomes
== Règles <rule>

#def(
  "Règle d'inférence",
)[Une *règle d'inférence* R est une fonction qui prend en paramètres des formules appelées *prémisses* ($P_1, ... ,P_n$) et qui renvoie une formule appelée conclusion ($F$). ]

On écrira une règle comme ceci :
$
  prooftree(
    rule(
      P_1... P_n,
      F,
      name: R,
    )
  )
$

#exemple[
  la règle de _modus ponens_. \
  Soit $G$ et $H$ deux formules. On a :
  $
    prooftree(
      rule(
        overbrace(G, "mineure"), overbrace(G->H, "majeure"), underbrace(H, "conclusion"),
        name: text("modus ponens")
      )
    )
  $
]

Une règle est dite *valide* si pour tout ensemble de prémisses $P_1, ..., P_n$ qui sont des formules valides, avec $R(P_1, ..., P_n)=F$, on a bien ${P_1, ..., P_n} tack F$. (_En gros c'est pas du bullshit notre règle_).

#rk[
  une règle qui est valide et qui possède 0 paramètres est assimilable à un axiome :
  $
    prooftree(
      rule(
        F,
        name: "axiome"
      )
    )
  $
]

== Dérivation

#def(
  "Dérivation",
)[Soit $Gamma$ un ensemble de formules appelées *hypothèses*. Une *dérivation* de $Gamma$ est une suite de formules $F_1, ..., F_n$ telle que toute formule $F_i$ est soit un *axiome*, soit une *hypothèse initiale*, soit la *conclusion* d'une règle dont les prémisses sont antérieures à $F_i$ dans la dérivation (la conclusion d'une règle ayant pour prémisses des formules prises dans ${F_1, F_2, ..., F_(i-1)}$)]

== Preuve
#def(
  "Preuve",
)[Une *preuve* d'une formule $F$ à partir d'un ensemble $Gamma$ est une dérivation $F_1, ..., F_n$ de $Gamma$, où $F_n = F$. Si une telle preuve existe, on note $Gamma tack S$. On note également $n$ comme étant la longueur de la preuve.]

#rk[
  *Notation* : On peut noter $emptyset tack F$ de la façon suivante : $tack F$. Dans ce cas, on dit que $F$ est un *théorème*.
]

== Arbre de preuve
On peut représenter une preuve sous la forme d'un arbre binaire à l'envers, où chaque nœud a pour fils deux formules telles que la formule du nœud peut se déduire des deux fils par la règle du modus ponens, et où chaque feuille est un axiome.

#exemple[
  $
    prooftree(
      rule(
        rule(
          rule(a, name: "axiome"),
          rule(a -> (a or b), name: "axiome"),
          a or b,
          name: "modus ponens"
        ),
        rule(
          (a or b) -> (c -> (a or b)),
          name: "axiome"
        ),
        c -> a or b,
        name: "modus ponens"
      )
    )
  $
]




== Théorème de correction ($=>$)


#th("Correction du système d'axiomes")[
  Soit $Gamma$ un ensemble de formules et $F$ une formule. On a le théorème suivant :
  #align(center)[
    #rect(stroke: 0.4pt)[
      Si $Gamma tack F$, alors $Gamma models F$
    ]
  ]
  On dit que le système axiomatique de preuves est *correct*.
]



== Théorème de la complétude ($arrow.double.l$)

#th("Complétude du système d'axiomes")[
  Soit $Gamma$ un ensemble de formules et $F$ une formule. On a le théorème suivant :
  #align(center)[
    #rect[
      Si $Gamma models F$, alors $Gamma tack F$
    ]
  ]
  On dit que le système axiomatique de preuves est *complet*.
]



== Propriété de la déduction

Soit $F$ et $G$ deux formules et $Gamma$ un ensemble de formules. Si $Gamma tack F -> G$, alors $Gamma union {F} tack G$ (et réciproquement) ($->$ c'est le _modus ponens_).

== Le système axiomatique _SKC_
Dans ce système, on considère l'ensemble de connecteurs suivant : $C = {->, not}$ (*Rappel* : On a montré qu'il était complet en TD).

=== Axiomes de _SKC_
_SKC_ contient les schémas d'axiomes suivants :

$K : p -> (q -> p)$ \
$S : (p->(q->r))->((p->q)->(p->r))$ \
$C : (not p -> not q) -> (q -> p)$ (contraposée)


=== Théorème de correction et de complétude
#th([Correction et complétude de _SKC_])[
  _SDK_ est un système axiomatique de preuves *correct* et *complet*. (Si $Gamma tack F$, alors $Gamma models F$ et si $Gamma models F$, alors $Gamma tack F$)
]

On peut montrer ce théorème en montrant $tack A_3$, $tack A_4$, ..., $tack A_11$, qui peuvent ensuite être considérés comme des lemmes.

== Le système axiomatique _SKR_
Dans ce système, on considère l'ensemble de connecteurs suivant : $C = {->, bold(upright(F))}$ (*Rappel* : On a montré qu'il était complet et minimal plus haut dans le cours).

=== Axiomes de _SKR_
_SKR_ contient les schémas d'axiomes suivants :

$K : p -> (q -> p)$ \
$S : (p->(q->r))->((p->q)->(p->r))$ \
$C : ((p -> bold(upright(F)))->bold(upright(F)))->p$
#rk[
  Les schémas d'axiomes _K_ et _S_ sont les mêmes pour _SKC_ et _SKR_.
]

=== Théorème de correction et de complétude
#th([Correction et complétude de _SKR_])[
  _SKR_ est un système axiomatique de preuves *correct* et *complet*. (On peut le montrer comme pour _SKC_)
]
= Déduction naturelle

La déduction naturelle est un système de preuves qui utilise des règles d'inférence pour introduire ou éliminer des opérateurs. Les règles de ce système de preuves sont proches du _raisonnement naturel_.

== Vocabulaire

#def("Séquent")[Un *séquent* est un couple $(Gamma, F)$, noté $Gamma tack F$ ("$Gamma$ thèse $F$"). ]
- $Gamma$, appelé *contexte* du séquent, est un ensemble fini de formules, qui s'appellent les *hypothèses*.
- $F$ est une formule appelée la *conclusion* du séquent

On notera ${A_1, ..., A_n} tack Gamma$ de la façon suivante $A_1, ..., A_n tack Gamma$

#def(
  "Règle d'inférence (séquents)",
)[Une *règle d'inférence* (ou _règle_) est une fonction $R$ qui associe à partir de $n$ séquents donnés $Gamma_1 tack P_1, ..., Gamma_n tack P_n$ un séquent $Gamma tack F$, appelé conclusion, tel que :]
$
  R((Gamma_1 tack P_1), ..., (Gamma_n tack P_n)) = Gamma tack F
$

On notera une règle d'inférence de la même manière :
$
  prooftree(
    rule(
      Gamma tack A, Gamma tack A -> B,
      Gamma tack B,
      name: (->E)
    )
  )
$
#rk[
  La notion de règle est presque identique à celle vue précédemment (@rule), à la différence que celle-là prend en paramètre des *séquents* et non des *formules*.
]
== Quelques règles
La déduction naturelle utilise les règles d'inférence suivantes :
#grid(
  columns: (1fr,) * 3,
  stroke: 0.4pt + black,
  align: horizon,
  rows: 50pt,
  $
    prooftree(
      rule(
        Gamma"," A tack A,
        name: "axiome"
      )
    )
  $,
  [],
  [],

  $
    prooftree(
      rule(
        Gamma"," A tack B,
        Gamma tack A -> B,
        name: (-> I)
      )
    )
  $,

  $
    prooftree(
      rule(
        Gamma tack A, Gamma tack A -> B,
        Gamma tack B,
        name: (-> E)
      )
    )
  $,
  [],
  $
    prooftree(
      rule(
        Gamma tack A, Gamma tack B,
        Gamma tack A and B,
        name: (and I)
      )
    )
  $,

  $
    prooftree(
      rule(
        Gamma tack A and B,
        Gamma tack A,
        name: (and E_1)
      )
    )
  $,
  $
    prooftree(
      rule(
        Gamma tack A and B,
        Gamma tack B,
        name: (and E_2)
      )
    )
  $,
  $
    prooftree(
      rule(
        Gamma tack A,
        Gamma tack A or B,
        name: (or I_1)
      )
    )
  $,

  $
    prooftree(
      rule(
        Gamma tack B,
        Gamma tack A or B,
        name: (or I_2)
      )
    )
  $,
  text(
    size: 7pt,
    $
      prooftree(
        rule(
          Gamma tack A or B, Gamma","A tack C, Gamma","B tack C,
          Gamma tack C,
          name: (or E)
        )
      )
    $,
  ),
  text(
    size: 8pt,
    $
      prooftree(
        rule(
          Gamma", "A tack B,
          Gamma", "A tack not B,
          Gamma tack not A,
          name: (not I)
        )
      )
    $,
  ),

  $
    prooftree(
      rule(
        Gamma tack A,
        Gamma tack not A,
        Gamma tack B,
        name: (not E)
      )
    )
  $,
  $
    prooftree(
      rule(
        Gamma tack not not A,
        Gamma tack A,
        name: (not not E)
      )
    )
  $,
)


= Calcul des prédicats (ou _logique du premier ordre_)
Le calcul des prédicats *prolonge* le formalisme du calcul propositionnel en étendant son expressivité. Il est très souvent utilisé pour exprimer des propriétés mathématiques, informatiques
== Vocabulaire
#def("Signature")[Une *signature* est la donnée d'un *triplet* $S=(S_C, S_F, S_P)$ où :]
- $S_C$ : ensemble de symboles de *constante*
- $S_F$ : ensemble de symboles de *fonction*
- $S_P$ : ensemble de symboles de *prédicat* (ou *relation*)


#def("Terme")[*Terme* : \
  Soit une signature $S=(S_C, S_F, S_P)$, et $V$ un ensemble de variables. On définit un *terme* par induction :
  - Une *variable* $x$ de $V$ est un terme.
  - Une *constante* $c$ dans $S_C$ est un terme.
  - Si $f$ est une *fonction* dans $S_F$, d'arité $n$ et si $t_1, ..., t_n$ sont des *termes* alors $f(t_1, ..., t_n)$ est un *terme*.
]
#def("Terme clos")[Un *terme clos* est un terme qui ne contient *pas* de *variables*.]

#exemple[
  - $((2+3)times 6 + (5 times 4))$ est un *terme clos*.
  - $((x times 3)+(x+(x+4)))$ est un *terme* (*non clos*).
]

#rk[
  Les termes sont des *expressions formelles* $->$ ils ne sont *pas évalués*.
]

#def("Atome")[*Atome* : \
  Soit $P$ un *prédicat* d'arité $n$, dans une signature $S$.
  - Si $t_1, ..., t_n$ sont des *termes*, alors $P(t_1, ..., t_n)$ est un *atome*, ou encore une *formule atomique*.
  - Dans le cas où un atome ne contient pas de variable, on dit que c'est un *atome clos*.
]
On considère l'ensemble des connecteurs $C={not, and, or, ->, <->}$. On y ajoute deux nouveau *connecteurs unaires* : $forall$ et $exists$.

#def("Formule")[*Formule* : \
  Soit une *signature* $S$ On définit les *formules* de façon *inductive* :
  - Une *formule atomique* est une *formule*.
  - Si $F$ est une *formule*, alors $not F$ est une *formule*.
  - Si $F$ et $G$ sont des *formules*, alors $F and G$, $F or G$, $F->G$, $F<->G$ sont des *formules*.
  - Si $F$ est une *formule* et si $x$ est une *variable* de $V$n alors $forall x F$ et $exists x F$ sont des *formules*.
]
#exemple[
  Soit $S_C = NN$, $S_F = {+, times}$ et $S_P = {<}$ avec $<$ d'arité *binaire*. \

  Alors $forall x ((0<x) -> exists y ((x+5)<(x times y)))$ est une *formule*

  $(0<x)$ et $((x+5)<(x times y))$ sont des *sous-formules* (ici *atomiques*)
]

#def("Occurrence d'une variable")[*Occurrence d'une variable* : *Lieu* où se situe une telle variable.]

#attention[
  L'*occurrence/placement* d'une variable dans une formule est importante.
]
Il y a deux types d'*occurrences* :
- *Occurrence liée* (la variable est *liée* à un quantificateur).
- *Occurrence libre* (la variable n'est *liée* à *aucun* quantificateur).

#exemple[
  Soit $F = ((0<(y+1) and exists y (5<(2 times y)))$. \
  La première occurrence de $y$ dans $F$ est *libre*. \
  La deuxième occurrence de $y$ dans $F$ est *liée*.
]

#attention[
  Le terme $exists y$ dans $F$ n'est pas une occurrence de $y$. Le dernier $y$ en revanche en est une.
]

$=>$ On peut *renommer* des *variables liées* dans une formule, à la condition de respecter les *règles de renommage*.

#rk[
  En visualisant une formule sous forme *arborescente*, une variable est liée s'il il existe un de ses ancêtres qui il est lié à un quantificateur.
]

#exemple[
  Pour $F = forall x ((0<x) -> exists y((x+5)<(x times y)))$
  #align(center)[
    #barebone_tree[
      - $forall x$
        - $->$
          - $(0<x)$
          - $exists y$
            - $(x+5)<(x times y)$
    ]
  ]
]
== Interprétations
#def("Interprétation")[*Interprétation* :]
Soit une *signature* $S$ donnée. Une interprétation $I$ est composée de :
- Un *ensemble* $D_I$, non vide, appelé *domaine* (ou *structure*).
- Une *constante* $I(c) in D_I$ pour chaque *symbole de constante* $c$ dans $S_C$
- Une *application* $I(f) : D_i^n -> D_i$ pour chaque *symbole de fonction* $f$ d'arité $n$ dans $S_F$
- Une *application* $I(P) : D_i^n -> BB$ pour chaque *symbole de prédicat* $P$ d'arité $n$ dans $S_P$

À partir d'une *interprétation*, on peut définir la *sémantique* d'une formule.
#attention[
  *Le choix de l'interprétation* est important car une formule peut être *vraie* dans l'une et *fausse* dans l'autre.
]

#exemple[
  Soit une signature $S$ avec $S_P={<}$, et $F=forall x(exists y(y<x))$

  - Si on choisit comme domaine d'interprétation $D=ZZ$, la relation est bien *vraie* pour tous les éléments (_pour tout nombre relatif, il existe un nombre inférieur_)

  - Cependant si on choisit une interprétation avec comme domaine $D=NN$, la relation devient fausse pour 0 (_il n'existe pas de nombre entiers positifs inférieurs à 0_)
]

On a la *même terminologie* pour les interprétations qu'en *logique propositionnelle*, c'est-à-dire les formules _satisfiables_, _valides_, _insatisfiables_

#def(
  "Formules équivalentes",
)[Deux formules sont dites *équivalentes* si elles prennent les *mêmes valeurs de vérité* pour toutes les interprétations. On notera $F equiv G$]

#rk[
  Les équivalences des formules sont sont les *mêmes* qu'en logique propositionnelle.
]

On observe aussi des *équivalences* remarquables sur $F$ et $G$ : \
- $forall x (F and G) equiv (forall x F) and (forall x G)$ \
- $exists x (F or G) equiv (exists x F) or (exists x G)$ \
- $not (exists x F) equiv forall x (not F)$ \
- $not (forall x F) equiv exists x (not F)$ (principe du contre exemple) \
- $forall x forall y F equiv forall y forall x F$ \
- $exists x exists y F equiv exists y exists x F$ \
- $exists x forall y P(x, y)$ $underbrace(->, "attention, on\nne peut intervertir\nque dans un sens")$ $forall y exists x P(x, y)$

#rk[
  Soit une formule $exists x F(x)$ où $F$ est une *formule* et $x$ une *variable libre* dans $F$.

  La formule est *vraie* dans une interprétation *s'il existe une valeur* pour $x$ tel que $F$ est *satisfaite* (la valeur de $x$ n'est pas nécessairement unique).
]

== Exemple de modélisation
Tout ceci est _intéressant_, mais comment s'en sert-on en pratique ? Nous allons voir un exemple et comment le modéliser avec la logique des calculs.

Prenons un problème simple : un modèle de gestion bancaire dont les règles sont les suivantes :

1. Une banque gère deux types de comptes : courant et épargne.
2. Chaque compte appartient à un client unique.
3. Un client peut posséder plusieurs comptes courants mais au plus seul un compte épargne.

On modélise notre problème de la façon suivante :
- $"Client"(x)$ : $x$ est un client.
- $"C"(x)$ : $x$ est un compte.
- $"Courant"(x)$ : $x$ est un compte courant.
- $"Epargne"(x)$ : $x$ est un compte épargne.
- $"Possede"(x, y)$ : le client $x$ possède le compte $y$

Notons qu'un *compte* ne peut pas être un *client* et vice versa, et que $x$ est soit l'un soit l'autre. Ce qu'on peut traduire en :

$
  cases(
    forall x ("Client"(x) or "C"(x)),
    forall x ("Client"(x) -> not "C"(x)),
    forall x ("C"(x) -> not "Client"(x)),
  )
$

Exprimons maintenant les règles bancaires. On a :
$
  cases(
    forall x ("C"(x)->"Courant"(x) or "Epargne"(x)) italic("Un compte est un compte courant ou un compte épargne"),
    forall x ("Courant"(x) -> ("C"(x) and not "Epargne"(x))) italic("Un compte courant est un compte et n'est pas un compte épargne"),
    forall x ("Epargne"(x) -> ("C"(x) and not "Courant"(x))) italic("Un compte épargne est un compte et n'est pas un compte courant"),
    forall x ("C"(x) -> exists ! y("Client"(y) and "Possede"(x, y))) italic("Tout compte admet un détenteur unique"),
    forall x forall y (("Client"(x) and "Epargne"(x) and "Possède"(x, y))-> exists ! z("Epargne"(z) and "Possede"(x, z))) italic("On a un seul compte épargne.")
  )
$

$arrow.hook$ Voici donc un exemple qu'on a réussi à modéliser avec la logique du premier ordre.

= Théorie des ensembles

#def(
  "Ensemble",
)[Un ensemble est une *collection* d'objet, où l'*ordre* n'a pas d'importance et où il n'y a pas de *répétition*. Exemple :]
$
  {1, 3, 5, 7, 9, ...} = 1 + 2NN = {2k+1|k in NN}
$

#def(
  "Inclusion",
)[On peut également définir la notion de d'*inclusion* entre deux ensembles. Un ensemble est inclus dans un autre si tous ses éléments sont aussi dans ledit ensemble. On note $A subset B$ pour dire que $A$ est un sous ensemble de $B$. Exemples :]
$
  {1, 2, 3} subset {0, 1, 2, 3, 4, 5} \
  {1, 3, 5, 7, 9, ...} subset NN
$
#figure(caption: $A subset B$)[
  #diagram({
    node((0, 0), "", radius: 30pt, stroke: 1pt, fill: red)
    node((0.2, 0), $A$, stroke: 1pt, shape: circle, fill: green, radius: 15pt)
    node((-0.3, 0), $B$)
  })
]

#def(
  "Ensemble des parties",
)[On définit une *partition* d'un ensemble $A$ comme un ensemble possédant tous les sous ensembles possibles de $A$. On la note $cal(P)(A)$. Exemple :]
$
  cal(P)({0, 1}) = {{}, {0}, {1}, {0, 1}}
$

#def(
  "Cardinal",
)[On peut définir le *cardinal* d'un ensemble comme le nombre d'éléments qu'il contient (quand ce dernier est fini). Exemple :]
$
  "card"({1, 2, 7, 9}) = 4
$
== Opérations sur les ensembles
On peut définir les opérations suivantes :
- *Intersection* :
$
  A inter B = {x|x in A and x in B}
$
#figure(caption: $A inter B$)[
  #cetz-canvas({
    import cetz.draw: *

    venn2(name: "venn", ab-fill: red)
    content("venn.a", $A$)
    content("venn.b", $B$)
  })
]
- *Union* :
$
  A union B = {x|x in A or x in B}
$
#figure(caption: $A union B$)[
  #cetz-canvas({
    import cetz.draw: *

    venn2(name: "venn", a-fill: red, b-fill: red, ab-fill: red)
    content("venn.a", $A$)
    content("venn.b", $B$)
  })
]
- *Différence* :
$
  A \\ B = {x|x in A and x in.not B}
$
#figure(caption: $A \\ B$)[
  #cetz-canvas({
    import cetz.draw: *

    venn2(name: "venn", a-fill: red)
    content("venn.a", $A$)
    content("venn.b", $B$)
  })
]
- *Différence symétrique* (XOR) :
$
  A Delta B = A union B \\ A inter B
$
#figure(caption: $A Delta B$)[
  #cetz-canvas({
    import cetz.draw: *

    venn2(name: "venn", a-fill: red, b-fill: red)
    content("venn.a", $A$)
    content("venn.b", $B$)
  })
]
- *Complémentaire* : Soit $A subset E$. On a :
$
  overline(A)= complement_E A = E \\ A
$
#figure(caption: $complement_E A$)[
  #diagram({
    node((0, 0), "", radius: 30pt, stroke: 1pt, fill: red)
    node((0.2, 0), $A$, stroke: 1pt, shape: circle, fill: white, radius: 15pt)
    node((-0.3, 0), $E$)
  })
]
#def(
  "Produit cartésien",
)[*Produit cartésien* : Soit deux ensembles $A$ et $B$. On définit le produit $A times B$ comme étant l'*ensemble de tous les couples* dont le premier élément est dans $A$ et le deuxième dans $B$.]

#exemple[
  $
    {0, 1} times {2, 3, 4} = {(0, 2), (0, 3), \ (0, 4), (1, 2), (1, 3), (1, 4)}
  $
]
#def(
  "Produit cartésien de n ensembles",
)[De manière plus générale, on peut définir un produit cartésien entre $n$ ensembles comme étant l'*ensemble* de tous les  $n$-*uplet* dont les variables sont dans chacun des ensembles respectivement.]

== Relations binaires

#def(
  "Relation binaire",
)[Une *relation binaire* d'un ensemble $A$ vers un ensemble $B$ est concrètement une partie (un sous ensemble) de $A times B$. Dit d'une autre manière, c'est un *ensemble de couples* dont le premier élément est dans $A$ et le $2^e$ dans $B$.]
#exemple[dans un graphe, une relation $x R y$ peut être par exemple "$x$ est accessible depuis $y$". Le "=", le "$<$" sont aussi des *relations binaires*.]

#def(
  "Domaine",
)[On appelle *Domaine* d'une relation binaire l'ensemble des premiers éléments de cette dernière (les "$x$").]

#def(
  "Codomaine",
)[De la même manière, on appelle *Codomaine* d'une relation binaire l'ensemble des deuxièmes éléments de cette dernière (les "$y$"). Exemple pour $R$, et $x$ et $y$ tel que $x R y$:]
$
  underbrace(x, in "dom"(R)) R underbrace(y, in "codom"(R))
$

Plusieurs caractéristiques des relations binaires :

- *Réflexivité* : Une relation $R$ est dite réflexive si pour tout $x$, on a $x R x$
- *Symétrie* : Une relation $R$ est dite réflexive si pour tout $x$ et $y$, on a $x R y <=> y R x$
- *Transitivité* : Une relation $R$ est dite transitive si, pour tout $x$, $y$ et $z$ avec $x R y$ et $y R z$, on a $x R z$
- *Antisymétrie* : Une relation $R$ est dite antisymétrique si, pour tout $x$, $y$ tel que $x R y$ et $y R x$, on a $x = y$

#def(
  "Relation d'équivalence",
)[On dit qu'une relation binaire est une *relation d'équivalence* si elle possède ces tois caractéristiques :]
- Réflexivité
- Symétrie
- Transitivité

#exemple[
  le "$=$" est une relation d'équivalence. Le $equiv$ aussi en logique.
]

#def(
  "Relation d'ordre",
)[De même, on dit qu'une relation binaire est une *relation d'ordre* si elle possède ces trois caractéristiques :]
- Réflexivité
- Antisymétrie
- Transitivité

#exemple[
  le $<=$ est une relation d'ordre
]

== Fonctions

Bien qu'on parle souvent en maths de fonction sur des ensemble de nombre réels, on peut les définir sur des ensembles quelconques. On note une fonction $f$ qui va de $E$ dans $F$ de la manière suivante : $f : E -> F$

#def(
  "Image",
)[On note $"Im"(f)$ l'*image* de $f$, c'est à dire l'ensemble des éléments qui sont en sortie de la fonction $f$. On a pour $f:E->F$ :]
$
  "Im"(f) = {f(x)|x in E}
$
#rk[

  On a donc $"Im"(E) subset F$. Mais attention, pas nécessairement $"Im"(E)=F$ !
]

On note $f^(-1)(F)$ l'*image réciproque*, c'est-à-dire l'ensemble des antécédents des éléments de $F$ par $f$. On a donc :
$
  f^(-1)(F) = {x in E | f(x) in F }
$

Une fonction peut avoir les caractéristiques suivantes :
- *Injection* : Une fonction est dite *injective* si, pour tout $x, y$ dans $F$ avec $f(x)=f(y)$, on a $x=y$.
- *Surjection* : Une fonction est dite *surjective* si pour tout $y in F$, il existe un antécédent $x$ tel que $y=f(x)$.
- *Bijection* : On dit qu'une fonction est *bijective* si elle est à la fois *injective* et *surjective*.
- *Fonction totale* : On dit qu'une fonction est *totale* si $f^(-1)(F)=E$. Sinon, on dira qu'elle est *partielle*.


// TODO : faire la théorie des ensembles
