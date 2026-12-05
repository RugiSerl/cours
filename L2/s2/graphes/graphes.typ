#import "../../../common/template.typ": *
#set heading(numbering: "1.")

#show: template.with(
  cours: "Théorie des graphes",
  auteur: "Raphaël Glet",
  niveau-scolaire: "Licence 3",
  semestre: "Semestre 5",
  annee: "2025-2026",
)

= Introduction

On peut avoir des graphes *orientés* ou *non orientés*. S'il est orienté, on appellera les relations entre les sommets des *arcs*, et sinon des *arêtes*.

#def("Degré")[
  Le *degré* d'un sommet est le nombre de connexions qu'il a.
]

#def("Parcours eulérien")[
  Un *parcours Eulérien* est un parcours d'un graphe qui ne passe une et une seule fois sur chaque arête.
]

#def("Parcours hamiltonien")[
  Un *parcours Hamiltonien* est un parcours d'un graphe qui ne passe une et une seule fois sur chaque sommet.
]

#rk[
  On remarque deux problèmes associés aux parcours *Eulériens* et *Hamiltoniens* :
  - Le problème du *postier chinois* : cycle *Eulérien* de longueur minimale.
  - Le problème du *voyageur de commerce* : cycle *Hamiltonien* de longueur minimale.
]

#def("Graphe connexe")[
  Un graphe est dit *connexe* si pour tout couple de sommet $(x, y)$, il existe un chemin de $x$ à $y$  (tous les sommets sont accessibles entre eux).
]

#th("Théorème d'Euler")[
  Un *multigraphe* admet un parcours eulérien *si et seulement si* il est *connexe* et possède 0 ou 2 sommets de degré impair.
]

Les graphes ont de *nombreuses* applications :
- Trouver le chemin le plus rapide pour un GPS.
- Dans les circuits électriques.
- Les réseaux sémantiques.
- La gestion de projets.
- Les arbres généalogiques.
- Les automates.
- Les graphes probabilistes (chaîne de Markov, avec des transitions probabilistes dont la somme est égale à 1). Exemple : le classement de pages dans un moteur de recherche (algo _Pagerank_).
- Les contrôles aériens
- ...


= Terminologie

#def("Graphe")[
  Un graphe $G$ est un *couple* $(X, U)$ où $X$ est l'ensemble des *sommets* de $G$ et $U$ est l'ensemble des *arcs* de $G$. Chaque arc est un *couple* de deux sommets, i.e. $U subset X^2$
]

#def("Extrémités d'un arc")[
  Pour un arc $u = (S_1, S_2)$, $S_1$ est le sommet *initial* de $u$ et $S_2$ et le sommet *final/terminal* de $u$. On dit aussi que $S_2$ est un *successeur* de $S_1$, ou $S_1$ est un *prédécesseur* de $S_2$.
]

#def("Ordre d'un graphe")[
  On note l'*ordre* de $G$ comme étant le nombre de sommets de $G$, soit $abs(X) = "Card"(X)$ ($"Card"(X)$ est la taille de l'ensemble $X$).
]

#def([$p$-graphe])[
  On dit qu'un graphe est un *$p$-graphe* lorsque pour tout couple de sommets $(x, y)$, le nombre d'arcs allant de $x$ à $y$ est inférieur à $p$.
]

#def("Sommets adjacents")[
  Dans un graphe *non orienté* $G = (X, U)$, on dit que pour $(S_1, S_2) in U$, $S_1$ et $S_2$ sont *adjacents*.
]

#def("Multigraphe")[
  On dit qu'un graphe est un *multigraphe* si il existe un couple de sommet $(x, y)$ tel qu'il y a plusieurs arcs entre $x$ et $y$.
]

#def("Graphe simple")[
  On dit qu'un graphe est *simple* quand il y a au plus une arête pour tout couple de sommet $(x, y)$, et qu'il n'y a aucune boucle.
]

#def("Demi-degrés")[
  On note le *degré* comme étant la somme du demi-degré positif et du demi degré négatif. Le demi degré positif est le nombre d'arcs sortants et le demi-degré négatif est le nombre d'arcs entrant. On a donc pour un sommet $S$ :
]
$
  d^+(S)+d^-(S) = d(S)
$

#def("Cocycles")[
  On définit un *cocycle positif/négatif* d'une partie $A$ de $X$ :
]
$
  Omega^+(A) & = {(S_1, S_2) in U | S_1 in A "et" S_2 in.not A} \
  Omega^-(A) & = {(S_1, S_2) in U | S_1 in.not A "et" S_2 in A} \
$
Et on note $Omega(A) = Omega^+(A) union Omega^-(A)$

#exemple[
  #figure(caption: [Représentation des arcs du cocycle d'une partie de $G$])[
    #fletcher.diagram(cell-size: 100pt, {
      let nodes = (
        (0, 0),
        (0, 1),
        (0.5, 0.5),
        (1, 0),
        (1, 1),
      )
      let edges = (
        (4, 1, "a", 0deg, black),
        (1, 2, "b", 0deg, black),
        (4, 4, "e", 130deg, black),
        (3, 5, "f", 20deg, black),
        (5, 3, "h", 20deg, black),
        (1, 3, "c", 0deg, red),
        (3, 2, "g", 0deg, green),
        (3, 4, "d", 0deg, green),
      )
      for i in range(nodes.len()) {
        node(nodes.at(i), $#(i + 1)$, name: str(i + 1), stroke: 0.4pt, radius: 15pt)
      }
      for (from, to, label-text, bend, color) in edges {
        edge(label(str(from)), label(str(to)), "-|>", label: label-text, bend: bend, stroke: color + 1pt)
      }
      node(enclose: (label("3"), label("5")), stroke: black + 0.4pt, fill: purple.lighten(80%))
      node((1.1, 0.4), $Omega$)
    })
  ]
  Ici, $A$ est la partie entourée et $Omega^+(A) = {d, g}$ est l'ensemble des flèches vertes et $Omega^-(A) = {c}$ est l'ensemble des arcs rouges.
]

#def("Graphe complet")[
  On dit qu'un graphe est *complet* lorsqu'il existe un arc entre tous les sommets, i.e si pour tout $(x, y) in X^2$, tel que $x eq.not y$, il existe bien un arc de $x$ à $y$.
]

#def("Clique")[
  On dit qu'un graphe est une *clique* s'il est *complet* et *non orienté*.
]

#rk[
  *complet* est plus fort que *connexe*, dans un graphe connexe, il existe un chemin entre deux sommets, mais dans un graphe complet, il en existe un de taille 1.
]

#def("Sous-graphe")[
  On dit que $G'=(X', U')$ est un *sous graphe* de $G=(X, U)$ si $X' subset X$ et $U' subset U$  \ (i.e. $X' times U' subset X times U$)
]

#def("Sous-graphe engendré")[
  On définit à partir d'un ensemble de sommets $X'$, le *sous graphe engendré* par $X'$ comme étant $(X', U')$ tel que :
]
$
  U' = {u in U | exists (x, y) in X^2 "tel que" u = (S_i -> S_j) "ou" u = (S_j -> S_i)},
$
En français, un sous graphe engendré par $X'$ est un graphe qui a pour sommets $X'$ sont les arcs de $G$ dont les extrémités sont dans $X'$.

#def("Chemin")[
  On dit qu'une suite de sommet $u_1, u_2, ..., u_m$ est un *chemin* s'il existe un arc de $u_1$ à $u_2$, de $u_2$ à $u_3$, ..., jusqu'à $u_n$.
]

$->$ Si on est dans un graphe *non orienté*, on l'appelera une *chaine*.

= Représentation

_On prendra par la suite l'exemple suivant_ :

#let nodes = (
  (0, 0),
  (1, 1),
  (0, 1),
  (1, 0),
)
#figure(caption: [Exemple de graphes])[
  #fletcher.diagram(cell-size: 100pt, {
    let edges = (
      (1, 4, 10deg),
      (4, 1, 10deg),
      (4, 4, 130deg),
      (4, 2, 10deg),
      (2, 4, 10deg),
      (4, 3, 0deg),
      (1, 2, 10deg),
      (2, 1, 10deg),
      (3, 2, 0deg),
      (3, 1, 0deg),
    )
    for i in range(nodes.len()) {
      node(nodes.at(i), $#(i + 1)$, name: str(i + 1), stroke: 0.4pt, radius: 15pt)
    }
    for (from, to, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", bend: bend)
    }
  })
]

== Représentation avec matrice d'incidence sommets-arcs

On peut décider de représenter les arcs sur les colonnes et les sommets sur les lignes d'une matrice.

On représentera alors pour toute les colonnes $u_n = (S_i -> S_j) in U$ :
$
  cases(
    A_(i n) = 1,
    A_(j n) = -1,
    A_(k n) = 0 "pour tout" k in.not {i, j}
  )
$

*Exemple particulier* :
#align(center)[
  #image("/assets/image-41.png", height: 200pt)
]

#rk[
  - Cette implémentation ne peut pas représenter des *boucles* (on aurait -1 et 1 en même temps)
  - La taille mémoire est de $abs(X) times abs(U)$, et on a de l'espace gaspillé, car on a plein de 0 pour chaque arc.
]


== Représentation avec matrice d'adjacence

Dans une matrice d'adjacence, pour une case $a_(i j)$ (ou `M[i][j]` en code), $a_(i j)$ sera égal à 1 si et seulement s'il existe un arc de $S_i$ à $S_j$, et 0 sinon.

#exemple[
  On aura la matrice d'adjacence $A$ suivante :
  $
    A = mat(
      0, 1, 1, 1;
      1, 0, 0, 1;
      1, 1, 0, 0;
      1, 1, 1, 1;
    )
  $
]

#rk[
  cette représentation ne permet pas de représenter un *multigraphe* (graphe où il peut y avoir plusieurs arcs entre deux sommets).
]
== Représentation avec liste des arcs

On peut représenter un graphe comme deux listes $E_i$ et $E_f$ de taille $abs(U)$ où pour chaque indice $i$ et pour $U = {u_1, u_2, ..., u_(abs(U))}$, $E_i$`[i]` est le sommet initial de $u_i$ et $E_f$`[i]` est le sommet final de $u_i$.

#exemple[
  #align(center)[
    #image("/assets/image-42.png", height: 200pt)
  ]
]

== Représentation avec liste d'adjacence

On peut représenter un graphe comme une liste de liste ou la $i^e$ sous liste contient tous les sommets accessibles depuis le sommet $i$.

*Exemple ici* : `[[1, 4], [2, 3], [3, 4], [1, 2]]`

En pratique, on utilisera deux listes `A` et `B`, une contenant toutes les sous listes *concaténées* et une autre contenant tous les indices où les sous listes débutent. Autrement dit, pour tout sommet $S_i$ : \
`A[i+1]-A[i]` = $d^+(S_i)$

#align(center)[
  #image("/assets/image-56.png", height: 200pt)
]

*Exemple ici* : \
`A = [1,    3,    5,    7]`\
`B = [1, 4, 2, 3, 3, 4, 1, 2, 4]`

== Représentation avec la liste des cocycles
_Comme vu précédemment, le cocycle positif (resp. négatif) d'une partie d'un graphe est le nombre d'arcs qui "sort" (resp. rentre) de cette partie._

Ici, l'idée est de stocker en mémoire pour chaque sommet $S_i$ le cocycles positif du singleton composé du sommet, i.e $Omega^+({S_i})$. Ainsi pour chaque sommet, on stocke les arcs émanants de ce dernier dans un tableau `LA[]`. En plus de cela, on stocke dans un autre tableau `LS[]` les sommets finaux des arcs respectivement.

#exemple[
  `LP = [1,    3,    5,    7]` \
  `LA = [1, 4, 7, 8, 3, 5, 2, 6, 9]` \
  `LS = [2, 4, 4, 1, 1, 2, 1, 2, 4]`
]

#rk[
  Cette représentation est très similaire à la représentation avec liste d'adjacence.
]

== Choix de l'implémentation

Le choix se fait en fonction du type de graphe et du type d'application.

Matrices :
- Gourmandes.
- Calculs directs.

Listes :
- Calculs plus complexes.
- Beaucoup moins d'espace.

= Recherche dans un graphe
_On s'interroge ici sur les moyens dont on dispose pour visiter tous les sommets d'un graphe d'une seule fois. Cela peut servir pour trouver une donnée, afficher des sommets, ..._

== Algorithme de recherche en profondeur (_Depth First Search_)

Le principe du parcours en profondeur est de parcourir *récursivement* un graphe, en visitant pour un sommet donné, ses voisins (avec un appel *récursif*).

#attention[
  Il faut prendre garde à ne pas tomber dans un *cycle* ! Pour cela, on peut *stocker en mémoire* quel sommet a été visité pour ne pas visiter deux fois le *même* sommet.
]

On a donc le pseudo-code suivant :
#codly(header: [Algorithme de parcours en profondeur])
```
Profondeur(Graphe G; Sommet V)( )
  Sommet S
  Liste li_adj
  Si Ouvert( V, G ) = vrai        // Ouvert signifie ici "n'a pas été visité"
    Visiter( V, G )               // On effectue l'opération désirée
    li_adj <- ListSadj( V, G )
    Pour chaque S dans li_adj
      Si Ouvert( S, G ) = vrai
        Profondeur( G, S )
```
== Algorithme de recherche en largeur (_Breadth First Search_)
#def("Distance")[
  La *distance* entre deux sommets correspond à la taille du plus court chemin entre ces derniers.
]

Le parcours en largeur va parcourir les sommets d'un graphe donnés, dans l'ordre de la *distance entre eux et le sommet de départ* (_comme le parcours en profondeur dans le cas des arbres_). Pour cela, il va utiliser une file. La file va nous permettre de garder en mémoire les sommets qu'on a à visiter, avec en plus la propriété que les sommets sont triés par *la distance entre eux et le sommet de départ* dans la file.


On a donc le pseudo-code suivant :
#codly(header: [Algorithme de parcours en largeur])
```
Largeur(Graphe G; Sommet S0)( )
  Sommet S
  File file
  Liste li_adj
  mettre(S0, file)
  visiter(S0, G)
  tant que vide( file ) = faux
    retirer( S, file )
    li_adj <- ListSadj( S, G )
    Pour chaque S dans li_adj
      Si Ouvert( S, G ) = vrai
        visiter( S, G )
        mettre(S, file)
```

#rk[
  *Démonstration de la correction* : (optionnel)

  On note pour $n$ itérations :
  - $S_1$ le sommet de départ.
  - $S_n$ le sommet en traitement.
  - $v_1, ..., v_(n-1)$ les sommets visités dans l'ordre du parcours.
  - $f_1, ..., f_k$ les sommets dans la file dans l'ordre du parcours.
  - $abs(v)$ : "la distance entre le sommet de départ et $v$"
  En effet, on peut montrer par *récurrence* la propriété suivante :
  $
    abs(v_1)<=...<abs(v_(n-1)) <= abs(S_n) <= abs(f_1) <= ... <= abs(f_k)
  $

  *Initialisation* : L'algorithme commence avec aucun sommet visité, i.e. $n=1$, donc $forall i in [|1, n-1|], v_i<abs(S)$. Pour la file, cette dernière est uniquement composée du sommet $S_1$, donc on a bien $S_1<=S_1$, et notre égalité pour $n=1$.

  *Hérédité* : On suppose la propriété *vraie* pour $n$ itérations. Montrons qu'elle l'est aussi pour $n+1$ itérations.

  D'abord, $S_n$ va rejoindre les sommets visités ($S_n = v_n$), et $S_(n+1)$ va correspondre à $f_1$ ($S_(n+1)=f_1$). On a donc ainsi l'inégalité *à gauche*. Ensuite on va rajouter les voisins de $S_(n+1)$ qui n'ont pas déjà été visités dans la file. Or, $f_k$ a été inséré suite au traitement d'un $v_i$ avec $i<=n$, on a alors $abs(f_k)=abs(v_i)+1$, et comme $abs(v_i)<=abs(S_n)$ par hypothèse, $abs(f_k) <= abs(S_n)+1 = abs(f_j)$, avec $j >= k$. On a ainsi l'inégalité *à droite* également.

  On a montré que : $abs(v_1)<=...<abs(v_(n-1)) <= abs(S_n) <= abs(f_1) <= ... <= abs(f_k)$. Maintenant, il suffit juste de garder l'inégalité à gauche ($abs(v_1)<=...<abs(v_(n-1)) <= abs(S_n)$) pour montrer que la fonction est *correcte*, c'est-à-dire, que la liste des sommets parcourue est triée par *distance au sommet principal*.
]

= Connexité

== Composantes connexes

#def("Composante connexe")[
  Une *composante connexe* dans un graphe *non orienté* est une *partie* de l'ensemble des sommets d'un graphe dans laquelle tous ses sommets sont *accessibles entre eux*. \
  $->$ Dans le cas d'un *graphe orienté*, on parlera de *forte connexité*.
]

== Algorithme pour trouver le nombre de composantes connexes <nbcn>

Pour déterminer les composantes connexes d'un graphe, on va effectuer un *parcours en profondeur* sur un sommet $S_0$, et tant que tous les sommets du graphe ne seront pas visités, on choisira un autre sommet de départ non visité et on fera un parcours en profondeur.

Voici le pseudo-code associé :
#codly(header: [Algorithme pour trouver le nombre de composantes connexes])
```
Connexité(Graphe G)(Liste de Sommets)
  Sommet S
  Liste L <- sommets(G)
  NC <- 0                       // NC = nombre de composantes connexes
  Pour chaque S dans L
    Si ouvert(S, G) = vrai      // Si le sommet n'a pas encore été visité.
      NC <- NC+1                // On ajoute une composante connexe.       
      Profondeur2(G, S, NC)     // On réeffectue un parcours en profondeur
  retourner L
```

== Algorithme pour trouver le nombre de composantes fortement connexes (ou _algorithme de kosaraju_)

On va une fois de plus utiliser un parcours en profondeur, tout en notant l'ordre postfixe dans lequel on fait notre parcours. Si besoin, on choisit un autre sommet si tous les sommets du graphe ne sont pas visités, et on réitère (comme pour l'algorithme vu dans @nbcn).

Une fois ce parcours terminé, on *transpose* la matrice d'adjacence du graphe (ce qui revient à *renverser le sens de tous les arcs*), et on effectue un parcours en profondeur en suivant l'inverse de l'ordre obtenu dans le premier parcours. Les arbres de parcours que l'on va obtenir correspondront aux *composantes fortement connexes*.


== Fermeture transitive

#def("Fermeture transitive")[
  Une *fermeture transitive* (ou _clôture transitive_) d'un graphe $G = (X, U)$ est un graphe $G^f=(X,U')$, avec :
  $
    U' = {(S_i -> S_j) | "Il existe un chemin de " S_i "à" S_j}
  $
]

#rk[
  En français, cela correspond au graphe où on met des arêtes entre deux sommets, partout où il existe un chemin entre ces deux sommets.
]

#exemple[
  #let nodes_pos = (
    (1, 0),
    (1, 2),
    (3, 2),
    (3, 0),
    (4, 1),
    (0, 1),
  )
  #let edges = (
    (1, 2),
    (2, 6),
    (3, 2),
    (4, 1),
    (4, 3),
    (5, 3),
  )
  #grid(
    columns: 2,
    inset: 20pt,
    fletcher.diagram({
      for i in range(nodes_pos.len()) {
        node(nodes_pos.at(i), $#(i + 1)$, name: str(i + 1), stroke: 0.4pt)
      }

      for (from, to) in edges {
        edge(label(str(from)), label(str(to)), "-|>")
      }
    }),
    fletcher.diagram({
      let red_edges = (
        (1, 6),
        (3, 6),
        (4, 2),
        (4, 6),
        (5, 2),
        (5, 6),
      )
      for i in range(nodes_pos.len()) {
        node(nodes_pos.at(i), $#(i + 1)$, name: str(i + 1), stroke: 0.4pt)
      }

      for (from, to) in edges {
        edge(label(str(from)), label(str(to)), "-|>")
      }
      for (from, to) in red_edges {
        edge(label(str(from)), label(str(to)), "-|>", stroke: red)
      }
    }),
  )
]


#rk[
  Si un graphe est *fortement connexe*, sa fermeture transitive est un *graphe complet*.
]

== Algorithme de Roy-Warshall
Le principe de cet algorithme est d'ajouter itérativement des arcs $S_i -> S_j$, quand $S_i->S_k$ et $S_k->S_j$ existent.
#rk[
  On exploite ici la *transitivité* de la connexité (d'où le rapport avec la fermeture _transitive_).
]

Voici un pseudo-code d'un tel algorithme :
#codly(header: [Algorithme de Roy-Warshall])
```
Roy-Warshall (C)
   C0 = C
   pour k de 1 à n 
     pour i de 1 à n
       pour j de 1 à n
         Ck[i,j] = Ck-1[i,j] or (Ck-1[i,k] and Ck-1[k,j])
   retourner Cn
```
#rk[
  Cet algorithme est très similaire à l'algorithme de Floyd-Warshall (@Floyd-Warshall), mais qui tient en compte de l'accessibilité plutôt que la distance.
]

#rk[
  On peut voir cet algorithme comme une multiplication d'une matrice $M_(i j)$ avec elle-même -- donc une puissance de matrice -- en prenant le OU logique comme un + et le ET logique comme un $times$.
]


#rk[
  Cet algorithme fait 3 boucles for imbriquées de taille $abs(X)$. Sa complexité est donc de $O(abs(X)^3)$
]

= Algorithmes de cheminement

Nous allons maintenant nous intéresser à des *graphes pondérés*, c'est-à-dire des graphes où on a associé une *longueur* (ou *poids*) aux arcs, qu'on notera $l(u)$

#let nodes = ("1", "2", "3", "4", "5")
#let positions = (
  (0, 0),
  (0, 2),
  (1, 1),
  (2, 0),
  (2, 2),
)
#let edges = (
  (0, 1, 76),
  (0, 2, 78),
  (1, 4, 24),
  (2, 1, -4),
  (2, 3, 45),
  (2, 4, 32),
  (3, 0, 56),
  (3, 2, -35),
  (4, 1, 96),
)
#align(center)[
  #diagram({
    for (i, n) in nodes.enumerate() {
      node(positions.at(i), n, stroke: 0.5pt, name: str(i))
    }
    for (from, to, weight) in edges {
      let bend = if edges.filter(((f, t, w)) => f == to and t == from).len() >= 1 { 10deg } else { 0deg }

      edge(label(str(from)), label(str(to)), "-|>", bend: bend, label: weight, label-size: 7pt)
    }
  })
]

On va donc chercher à avoir par exemple un chemin dont la somme des longueurs est *minimale*. Dans ce cas au-dessus, le plus court chemin entre 1 et 5 est $1->3->2->5$

Dans cette section, nous allons aborder les *différents algorithmes* permettant de déterminer les *plus courts chemins*. Pour résumer, les voici en fonction de leur utilisation :
- Pour calculer le plus court chemin d'un sommet vers tous les autres sommets accessibles :
  - Si les longueurs sont *positives*, on utilise *Dijkstra* (@dijkstra)
    - En particulier, si on est dans le *plan* (on peut calculer la *distance réelle* entre deux sommets), on pourra utiliser L'algorithme de *Sedgewick et Vitter*, qui est l'algorithme de Dijkstra amélioré. (@Sedgewick-Vitter)
  - Si on a des longueurs *réelles* (donc potentiellement *négatives*), on peut utiliser *Ford-Bellman*, qui donnera la solution si il n'y a aucun *cycle de longueur négative* à partir du sommet initial. (@Ford-Bellman)
  - Si le graphe est *acyclique*, on pourra utiliser *Bellman* (@Bellman)
- Si on souhaite calculer *tous* les plus courts chemin entre *tous* les sommets, on pourra utiliser Floyd-Warshall, qui donnera la solution si il n'y a aucun *cycle de longueur négative* à partir du sommet initial. (@Floyd-Warshall)

== Algorithme de Dijkstra <dijkstra>

L'algorithme de Dijkstra est le suivant :
#codly(header: [Algorithme de Dijkstra])
```
Dijkstra(G,Poids,sdeb)
  On met tous les d[i] à ∞, sauf d[sdeb] qui est à 0
  Q := ensemble de tous les nœuds
  tant que Q n'est pas un ensemble vide faire
    s1 := Trouve_min(Q)
    Q := Q privé de s1
    pour chaque nœud s2 voisin de s1 faire
      maj_distances(s1,s2) // d[s2] = min entre d[s2] et d[s1] + l(s1, s2)
    fin pour
  fin tant que
```

#exemple[
  On aura dans le graphe ci-dessous :
  #let nodes = ("1", "2", "3", "4", "5")
  #let edges = (
    (0, 1, 10),
    (0, 3, 30),
    (0, 4, 100),
    (1, 2, 50),
    (2, 4, 10),
    (3, 2, 20),
    (3, 4, 60),
  )
  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let θ = 90deg + i * 360deg / nodes.len()
        node((θ, 18mm), n, stroke: 0.5pt, name: str(i))
      }
      for (from, to, weight) in edges {
        let bend = if edges.filter(((f, t, w)) => f == to and t == from).len() >= 1 { 10deg } else { 0deg }

        edge(label(str(from)), label(str(to)), "-|>", bend: bend, label: weight, label-size: 7pt, label-side: center)
      }
    })
  ]


  On aura :
  #align(center)[
    #table(
      align: center,
      stroke: 0.4pt,
      columns: (10%, 10%, 10%, 10%, 10%, 10%),
      [Choisi], [`D[1]`], [`D[2]`], [`D[3]`], [`D[4]`], [`D[5]`],
      [--], [0], [$infinity$], [$infinity$], [$infinity$], [$infinity$],
      [$S_1$], [0], [*10* ($S_1$)], [$infinity$], [*30* ($S_1$)], [100],
      [$S_2$], [0], [10], [60], [30], [100],
      [$S_4$], [0], [10], [*50* ($S_4$)], [30], [90],
      [$S_3$], [0], [10], [50], [30], [*60* ($S_3$)],
      [$S_5$], [0], [10], [50], [30], [60],
    )
  ]
]
#rk[
  $arrow.hook$ Si on souhaite retrouver le plus court chemin vers chaque sommet, on regarde pour chaque sommet la dernière ligne où sa distance a été modifiée, et le sommet qui était choisi à cette ligne est son _prédécesseur_ dans le chemin.
]


La complexité de l'algorithme de Dijkstra est de :
$
  underbrace(abs(X), "étapes") times O(underbrace(abs(X), "min") + underbrace(abs(U)/ abs(X), "maj")) = O(abs(X)^2+abs(U))
$

En utilisant un *tas de Fibonacci*, on peut arriver à $O(abs(X) log abs(X) + abs(U))$

== Algorithme de Sedgewick et Vitter <Sedgewick-Vitter>

On ne va pas s'appesantir sur cet algorithme, mais ce dernier reprend le principe de l'algorithme de *Dijkstra* (@dijkstra) tout en rajoutant une notion de *distance*. On ajoutera donc dans $D$ la *distance restante estimée*.

#exemple[
  #image("/assets/image-66.png")
]

== Algorithme de Ford-Bellman <Ford-Bellman>
L'objectif de l'algorithme de *Ford-Bellman* est de vérifier la propriété suivante :
$
  forall (S_i, S_j) in X^2, D^*(i) + l(S_i, S_j) >= D^*(j)
$
Autrement dit, en notant $D(S, k)$ la plus courte distance de $S_0$ à $S$ de longueur $L <= k$, on aura :
$
  D(S, k) = min (D(S, k-1), min_("arc" (U, S))(D(U, k-1)+l(U, S)))
$

L'algorithme de *Ford-Bellman* est le suivant :
#codly(header: [Algorithme de Ford-Bellman])
```
fonction Bellman-Ford(G = (S, A), poids, s)
  pour u dans S faire
    d[u] = +∞
    pred[u] = null
  d[s] = 0
  //Boucle principale
  pour k = 1 jusqu'à taille(S) - 1 faire
    pour chaque arc (u, v) du graphe faire
      si d[u] + poids(u, v) < d[v] alors
        d[v] := d[u] + poids(u, v)
        pred[v]:= u
  retourner d, pred
```

#exemple[
  #let nodes = ([s], [a], [b], [c], [d], [e])
  #let edges = (
    (0, 1, -3, 45deg),
    (0, 3, 3, -45deg),
    (0, 4, 4, 0deg),
    (0, 5, 2, 0deg),
    (4, 2, -1, 0deg),
    (5, 2, -2, 0deg),
    (2, 3, 8, 0deg),
    (3, 5, -3, 0deg),
    (2, 1, -4, 0deg),
    (1, 4, 9, 0deg),
  )
  #let positions = (
    (0, 1),
    (2, 0),
    (2, 1),
    (2, 2),
    (1, 0.5),
    (1, 1.5),
  )
  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
      for (from, to, weight, bend) in edges {
        edge(label(str(from)), label(str(to)), "-|>", bend: bend, label: weight, label-size: 7pt)
      }
    })
  ]
  On aura :
  #align(center)[
    #block(breakable: false)[
      #table(
        align: center,
        stroke: 0.4pt,
        columns: (auto, 7%, 7%, 7%, 7%, 7%, 7%),
        [Chemin de longueur $k$], [s], [a], [b], [c], [d], [e],
        [0], [0], [$infinity$], [$infinity$], [$infinity$], [$infinity$], [$infinity$],
        [1], [0], [-3], [$infinity$], [3], [4], [2],
        [2], [0], [-3], [0], [3], [4], [0],
        [3], [0], [-4], [-2], [3], [4], [0],
        [4], [0], [-6], [-2], [3], [4], [0],
        [5], [0], [-6], [-2], [3], [4], [0],
      )
    ]
  ]
]
#rk[
  L'algorithme peut être considéré comme *terminé* s'il ne fait plus aucune modification. Ici, on aurait pu s'arrêter à $k=4$.
]

#rk[
  Étant donné que le nombre maximal de chemins élémentaires dans un graphe de $N$ sommets est de $N-1$, si l'algorithme effectue toujours des modifications à $N$ tours de boucles, alors cela veut dire qu'il y a un (ou des) cycle(s) négatif(s).
]

== Algorithme de capacité maximale <capamax>
#def("Capacité d'un arc")[
  On définit la capacité $c_U$ d'un *arc* $U$ comme étant une valeur *positive*
]

#def("Capacité d'un chemin")[
  On définit la capacité d'un *chemin* comme étant le *minimum* des *capacités des sommets* de ce dernier, i.e. la capacité d'un chemin $p$ est $C_p = min_(U in p) (c_U)$
]

L'algorithme du chemin de capacité maximale est analogue à l'algorithme de Dijkstra, à la différence qu'on remplace la somme par un _min_ et le _min_ par un _max_, i.e.

#codly(header: [Algorithme de capacité maximale])
```
CapaMax(G,Poids,sdeb)
  On met tous les d[i] à 0, sauf d[sdeb] qui est à ∞
  Q := ensemble de tous les nœuds
  tant que Q n'est pas un ensemble vide faire
    s1 := Trouve_max(Q)
    Q := Q privé de s1
    pour chaque nœud s2 voisin de s1 faire
      maj_distances(s1,s2) // d[s2] = max entre d[s2] et min(d[s1], l(s1, s2))
    fin pour
  fin tant que
```

#exemple[
  #let nodes = ([$S_1$], [$S_2$], [$S_3$], [$S_4$], [$S_5$], [$S_6$], [$S_7$])
  #let edges = (
    (0, 1, 50, 30deg),
    (0, 2, 70, -30deg),
    (0, 3, 80, -25deg),
    (1, 2, 10, 25deg),
    (2, 3, 10, -30deg),
    (2, 5, 25, -20deg),
    (3, 1, 20, -30deg),
    (3, 4, 30, 30deg),
    (3, 6, 100, 30deg),
    (3, 5, 40, -30deg),
    (3, 5, 40, -30deg),
    (4, 6, 10, 30deg),
    (5, 6, 10, 30deg),
    (6, 5, 20, 30deg),
  )
  #let positions = (
    (0, 1),
    (1, 0),
    (1, 2),
    (2, 1),
    (3, 0),
    (3, 2),
    (4, 1),
  )
  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
      for (from, to, weight, bend) in edges {
        edge(label(str(from)), label(str(to)), "-|>", bend: bend, label: weight, label-size: 10pt, label-side: center)
      }
    })
  ]
  #align(center)[
    #table(
      align: center,
      columns: (10%, 10%, 10%, 10%, 10%, 10%, 10%, 10%),
      stroke: 0.4pt,
      [Choisi], [$S_1$], [$S_2$], [$S_3$], [$S_4$], [$S_5$], [$S_6$], [$S_7$],
      [--], [$infinity$], [0], [0], [0], [0], [0], [0],
      [$S_1$], [$infinity$], [50], [70], [80], [0], [0], [0],
      [$S_4$], [$infinity$], [50], [70], [80], [30], [40], [80],
      [$S_7$], [$infinity$], [50], [70], [80], [30], [40], [80],
      [$S_3$], [$infinity$], [50], [70], [80], [30], [40], [80],
      [$S_2$], [$infinity$], [50], [70], [80], [30], [40], [80],
      [$S_6$], [$infinity$], [50], [70], [80], [30], [40], [80],
      [$S_5$], [$infinity$], [50], [70], [80], [30], [40], [80],
    )
  ]
  *Bonus* : Si on voulait appliquer *Dijkstra* sur ce graphe, on aurait :
  #align(center)[
    #table(
      align: center,
      columns: (10%, 10%, 10%, 10%, 10%, 10%, 10%, 10%),
      stroke: 0.4pt,
      [Choisi], [$S_1$], [$S_2$], [$S_3$], [$S_4$], [$S_5$], [$S_6$], [$S_7$],
      [--], [0], [$infinity$], [$infinity$], [$infinity$], [$infinity$], [$infinity$], [$infinity$],
      [$S_1$], [0], [50], [70], [80], [$infinity$], [$infinity$], [$infinity$],
      [$S_2$], [0], [50], [60], [80], [$infinity$], [$infinity$], [$infinity$],
      [$S_3$], [0], [50], [60], [70], [$infinity$], [85], [$infinity$],
      [$S_4$], [0], [50], [60], [70], [100], [85], [170],
      [$S_6$], [0], [50], [60], [70], [100], [85], [95],
      [$S_7$], [0], [50], [60], [70], [100], [85], [95],
      [$S_5$], [0], [50], [60], [70], [100], [85], [95],
    )
  ]
]

== Algorithme de Bellman <Bellman>

=== Tri topologique <tri_topologique>

#def("Tri topologique")[
  On définit le *tri topologique* sur un graphe *acyclique orienté* comme étant le graphe dont les sommets ont été renommés de telle sorte à ce que pour *tout* arc $S_i -> S_j$, on ait $i<j$.
]

#let positions = (
  (0, 0.5),
  (1, 0),
  (1, 1),
  (2, 0),
  (2, 1),
  (3, 0),
  (3, 1),
  (4, 0),
)

#exemple[
  #let nodes = ([1], [2], [3], [4], [5], [6], [7], [8])
  #let edges = (
    (0, 1, 0deg),
    (0, 2, 0deg),
    (0, 4, 10deg),
    (1, 3, 0deg),
    (2, 3, 0deg),
    (2, 4, 0deg),
    (3, 4, 0deg),
    (3, 5, 0deg),
    (3, 7, -25deg),
    (4, 6, 0deg),
    (4, 7, -15deg),
    (5, 7, 0deg),
  )
  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
      for (from, to, bend) in edges {
        edge(label(str(from)), label(str(to)), "-|>", bend: bend)
      }
    })
  ]
]

Pour trouver le *tri topologique* d'un graphe *acyclique orienté*, on peut utiliser l'algorithme suivant :

On note à chaque étape le *degré négatif* (le nombre d'arcs incidents) de chaque sommet.
#let nodes = ([A], [B], [E], [G], [F], [C], [H], [D])
#let degs = (
  0,
  1,
  0,
  2,
  3,
  1,
  1,
  3,
)
#let edges = (
  (0, 1, 0deg),
  (0, 4, 10deg),
  (1, 3, 0deg),
  (2, 3, 0deg),
  (2, 4, 0deg),
  (3, 4, 0deg),
  (3, 5, 0deg),
  (3, 7, -25deg),
  (4, 6, 0deg),
  (4, 7, -15deg),
  (5, 7, 0deg),
)

#align(center)[
  #diagram({
    for (i, n) in nodes.enumerate() {
      node(positions.at(i).map(x => x - 0.3), str(degs.at(i)), stroke: none)
      node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
    }
    for (from, to, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", bend: bend)
    }
  })
]

Et on enlève un des sommet de plus bas degré (ici A ou E), et on recalcule les degrés.

#let degs = (
  0,
  0,
  0,
  2,
  2,
  1,
  1,
  3,
)
#align(center)[
  #diagram({
    for (i, n) in nodes.enumerate() {
      if i != 0 {
        node(positions.at(i).map(x => x - 0.3), str(degs.at(i)), stroke: none)
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
    }
    for (from, to, bend) in edges {
      if from != 0 and to != 0 {
        edge(label(str(from)), label(str(to)), "-|>", bend: bend)
      }
    }
  })
]
#align(center)[
  ...
]


Le numéro des sommets correspondra à l'ordre dans lequel on les a enlevés.

=== Algorithme de Bellman
Maintenant que nous avons un *tri topologique* sur notre graphe, on peut s'en servir pour aller *plus vite*. En effet, si on prend $S_(i_0)$ comme sommet de départ, alors déjà tous les $S_i$ avec $i<i_0$ seront inaccessibles (car ils précèdent le sommet dans le tri topologique), donc de distance $infinity$. Il ne reste plus qu'à parcourir les autres sommets dans l'ordre du tri topologique. Leur distance au sommet de départ sera calculée avec le *minimum*, pour $S_j$ successeur de $S_i$, de $D(S_i) + l(S_i, S_j)$.

Cela nous donne donc le pseudo-code suivant :
#codly(header: [Algorithme de Bellman])
```
Bellman(G, Sdeb)
  Renumérotation des sommets du graphe par tri topologique
  Soit i0 l'indice de Sdeb
  pour i = 1 à i0-1
    D[Si] <- +∞       // Ces sommets sont inaccessibles.
  D[Si0] <- 0         // On est déjà sur ce sommet.
  pour i = i0 + 1 à n
    D[Si] <- min D[Sj] + l(Si, Sj) pour tous les Sj successeurs de Si.
```

== Algorithme de Floyd-Warshall <Floyd-Warshall>
Si on souhaite calculer les plus courtes distances entre *tous* les *couples de sommets* (ça fait beaucoup de distances), on pourrait _en théorie_ faire un Dijkstra sur tous les sommets, mais dans ce cas, il est plus *efficace* d'utiliser l'algorithme de *Floyd-Warshall*.

Cet algorithme fonctionne de la manière suivante : on a une matrice $L$ de taille $n times n$ qui est au départ égale à la *matrice d'adjacence*. Ensuite, on itère sur $i$ et sur $j$ (double boucle `for`) et on fait troisième boucle `for` sur $k$ où on effectue :
$
  L_k [i][j] = min(underbrace(L_(k-1)[i][j], "précédente valeur"), underbrace(L_(k-1)[i][k]+L_(k-1)[k][j], "valeur en passant par le sommet" k))
$

On a donc le pseudo-code suivant :
#codly(header: [Algorithme de Floyd-Warshall])
```
fonction Floyd-Warshall(G)
  L <- matrice d'adjacence de G
  pour k = 1 à n
    pour i = 1 à n
      pour j = 1 à n
        L[i][j] <- min(L[i][j], L[i][k] + L[k][j])
```
.

#rk[
  Avec ses trois boucles `for` imbriquées de taille $n$, il est aisé de voir que cet algorithme est de complexité $O(n^3)$

  $=>$ *Conséquence* : Cet algorithme est un peu barbare à faire à la main.
]

#rk[
  Cet algorithme permet de détecter les cycles négatifs.
]

= Arbre couvrant minimal
== Arbre
#def("Arbre")[
  Un graphe qui est *connexe* et *maximalement acyclique* (c'est-à-dire qu'aucune arête ne peut être rajoutée sans rajouter de cycle) est appelé un *arbre*.
]

#let nodes = ([1], [2], [3], [4], [5], [6], [7])
#let positions = (
  (1, 0),
  (0, 1),
  (1, 1),
  (1, 2),
  (2, 1),
  (0, 2),
  (2, 2),
)

#exemple[
  #let edges = (
    (0, 1),
    (0, 2),
    (1, 3),
    (3, 5),
    (3, 6),
    (2, 4),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
      for (from, to) in edges {
        edge(label(str(from)), label(str(to)), "-")
      }
    })
  ]

  Ou dans une forme plus usuelle :
  #align(center)[
    #circle_tree[
      - 1
        - 2
          - 4
            - 6
            - 7
        - 3
          - 5
    ]
  ]
]


#rk[
  Tout arbre contient $abs(X)-1$ arêtes ($abs(X)$ est le nombre de sommets).
]

#def("Forêt")[
  De manière plus générale, si ce graphe est *acyclique*, on dit que c'est une *forêt* (étant donné que ce dernier contient un ou plusieurs arbres).
]


#exemple[
  #let edges = (
    (0, 1),
    (0, 2),
    (3, 5),
    (3, 6),
    (2, 4),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
      for (from, to) in edges {
        edge(label(str(from)), label(str(to)), "-")
      }
    })
  ]
]

== Arbre couvrant minimal
#def("Arbre couvrant")[
  Un *arbre couvrant* d'un graphe est un sous graphe tel que ce dernier est un *arbre* qui passe par tous les sommets.
]

#exemple[
  L'arbre couvrant est représenté en #text(fill: red)[*rouge*].

  #let nodes = ([1], [2], [3], [4], [5], [6], [7])
  #let positions = (
    (2, 0),
    (1, 1),
    (3, 2),
    (1, 2),
    (3, 1),
    (0, 3),
    (2, 3),
  )
  #let edges = (
    (0, 6, black),
    (0, 1, black),
    (3, 6, black),
    (2, 6, black),
    (0, 4, red),
    (4, 6, red),
    (4, 2, red),
    (1, 3, red),
    (3, 5, red),
    (6, 5, red),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
      for (from, to, color) in edges {
        edge(label(str(from)), label(str(to)), "-", stroke: color)
      }
    })
  ]
]

_On s'intéresse maintenant à un moyen de trouver un arbre couvrant de poids minimum, c'est-à-dire un arbre couvrant dont la somme des poids des branches est *minimale*._

Pour ce faire, on va utiliser l'algorithme de *Prim* qui est un algorithme *glouton* assez intuitif. (Il existe aussi l'algorithme de *Kruskal*, mais on ne va pas le voir).

== Algorithme de Prim
Le principe de l'algorithme de *Prim* est très similaire à l'algorithme de *Dijkstra*. Il est le suivant :

On commence par ajouter un sommet $S_0$ à notre arbre, qui est le sommet de départ.

On ajoute à chaque étape un sommet non ajouté et incident à notre arbre, en choisissant celui qui est de cout minimum.

#let positions = (
  (2, 0),
  (1, 1),
  (3, 2),
  (1, 2),
  (3, 1),
  (0, 3),
  (2, 3),
)

#exemple[
  Avec $S_0 = 5$

  #let nodes = (([1], black), ([2], black), ([3], black), ([4], black), ([5], red), ([6], black), ([7], black))

  #let edges = (
    (0, 6, 30, black),
    (0, 1, 35, black),
    (3, 6, 45, black),
    (2, 6, 60, black),
    (0, 4, 10, black),
    (4, 6, 50, black),
    (4, 2, 15, black),
    (1, 3, 20, black),
    (3, 5, 10, black),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n.at(0), stroke: 0.5pt + n.at(1), name: str(i), shape: circle)
      }
      for (from, to, weight, color) in edges {
        edge(label(str(from)), label(str(to)), "-", label: weight, label-side: center, label-size: 10pt)
      }
    })
  ]

  #let nodes = (([1], red), ([2], black), ([3], black), ([4], black), ([5], red), ([6], black), ([7], black))

  #let edges = (
    (0, 6, 30, black),
    (0, 1, 35, black),
    (3, 6, 45, black),
    (2, 6, 60, black),
    (0, 4, 10, red),
    (4, 6, 50, black),
    (4, 2, 15, black),
    (1, 3, 20, black),
    (3, 5, 10, black),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n.at(0), stroke: 0.5pt + n.at(1), name: str(i), shape: circle)
      }
      for (from, to, weight, color) in edges {
        edge(label(str(from)), label(str(to)), "-", label: weight, label-side: center, label-size: 10pt, stroke: color)
      }
    })
  ]


  #let nodes = (([1], red), ([2], black), ([3], red), ([4], black), ([5], red), ([6], black), ([7], black))

  #let edges = (
    (0, 6, 30, black),
    (0, 1, 35, black),
    (3, 6, 45, black),
    (2, 6, 60, black),
    (0, 4, 10, red),
    (4, 6, 50, black),
    (4, 2, 15, red),
    (1, 3, 20, black),
    (3, 5, 10, black),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n.at(0), stroke: 0.5pt + n.at(1), name: str(i), shape: circle)
      }
      for (from, to, weight, color) in edges {
        edge(label(str(from)), label(str(to)), "-", label: weight, label-side: center, label-size: 10pt, stroke: color)
      }
    })
  ]
]

#exemple[
  #let nodes = (([1], red), ([2], black), ([3], red), ([4], black), ([5], red), ([6], black), ([7], red))

  #let edges = (
    (0, 6, 30, red),
    (0, 1, 35, black),
    (3, 6, 45, black),
    (2, 6, 60, black),
    (0, 4, 10, red),
    (4, 6, 50, black),
    (4, 2, 15, red),
    (1, 3, 20, black),
    (3, 5, 10, black),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n.at(0), stroke: 0.5pt + n.at(1), name: str(i), shape: circle)
      }
      for (from, to, weight, color) in edges {
        edge(label(str(from)), label(str(to)), "-", label: weight, label-side: center, label-size: 10pt, stroke: color)
      }
    })
  ]


  #let nodes = (([1], red), ([2], red), ([3], red), ([4], black), ([5], red), ([6], black), ([7], red))

  #let edges = (
    (0, 6, 30, red),
    (0, 1, 35, red),
    (3, 6, 45, black),
    (2, 6, 60, black),
    (0, 4, 10, red),
    (4, 6, 50, black),
    (4, 2, 15, red),
    (1, 3, 20, black),
    (3, 5, 10, black),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n.at(0), stroke: 0.5pt + n.at(1), name: str(i), shape: circle)
      }
      for (from, to, weight, color) in edges {
        edge(label(str(from)), label(str(to)), "-", label: weight, label-side: center, label-size: 10pt, stroke: color)
      }
    })
  ]
]

#exemple[
  #let nodes = (([1], red), ([2], red), ([3], red), ([4], red), ([5], red), ([6], black), ([7], red))

  #let edges = (
    (0, 6, 30, red),
    (0, 1, 35, red),
    (3, 6, 45, black),
    (2, 6, 60, black),
    (0, 4, 10, red),
    (4, 6, 50, black),
    (4, 2, 15, red),
    (1, 3, 20, red),
    (3, 5, 10, black),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n.at(0), stroke: 0.5pt + n.at(1), name: str(i), shape: circle)
      }
      for (from, to, weight, color) in edges {
        edge(label(str(from)), label(str(to)), "-", label: weight, label-side: center, label-size: 10pt, stroke: color)
      }
    })
  ]
  #let nodes = (([1], red), ([2], red), ([3], red), ([4], red), ([5], red), ([6], red), ([7], red))

  #let edges = (
    (0, 6, 30, red),
    (0, 1, 35, red),
    (3, 6, 45, black),
    (2, 6, 60, black),
    (0, 4, 10, red),
    (4, 6, 50, black),
    (4, 2, 15, red),
    (1, 3, 20, red),
    (3, 5, 10, red),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n.at(0), stroke: 0.5pt + n.at(1), name: str(i), shape: circle)
      }
      for (from, to, weight, color) in edges {
        edge(label(str(from)), label(str(to)), "-", label: weight, label-side: center, label-size: 10pt, stroke: color)
      }
    })
  ]
]

= Problème de flot
== Notion de flot
Soit $G=(X, U, C)$ un graphe (rappel : $X$ est l'ensemble des sommets, $U$ est l'ensemble des arcs et $C$ est l'ensemble des capacités des arcs).

#def("Flux")[
  On définit un *flux* comme étant un nombre $f_u$ associé à chaque arc de $G$
]

#def("Flot")[
  On définit un *flot* comme étant l'ensemble des *flux* qui vérifie les propriétés suivantes :
  - Pour tous les sommets, la somme des *flux rentrants* est égale à la somme des *flux sortants* ($sum_(u in omega^+(i)) f_u = sum_(u in omega^-(i)) f_u$).
  - Toutes les valeurs de flux sont inférieures à la valeur de la capacité ($forall u in U, f_u <= c_u$).
]

#exemple[
  (La capacité est indiquée en *noir* et le flux en #text(fill: red, [*rouge*])).
  #let nodes = ([1], [2], [3], [4], [5], [6])
  #let positions = (
    (1, 2),
    (2, 1),
    (1, 0),
    (0, 1),
    (2, 0),
    (2, 2),
  )
  #let edges = (
    (0, 3, 40, 30),
    (0, 2, 20, 20),
    (1, 4, 50, 20),
    (2, 5, 80, 70),
    (3, 2, 50, 30),
    (4, 2, 30, 20),
    (5, 1, 70, 20),
    (5, 0, 100, 50),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
      for (from, to, cap, flux) in edges {
        edge(
          label(str(from)),
          label(str(to)),
          "-|>",
          label: str(cap) + "\n" + text(fill: red, str(flux)),
          label-side: center,
          label-size: 7pt,
        )
      }
    })
  ]
]

Pour modéliser un problème de flot maximum, on a également besoin de définir un sommet *source* et un sommet *puit*

#let nodes = ([S], [2], [3], [4], [P])
#let positions = (
  (0, 0),
  (1, 0),
  (1, 1),
  (2, 0),
  (2, 1),
)
#let edges = (
  (0, 1, 10, 9),
  (0, 2, 15, 10),
  (1, 2, 6, 0),
  (1, 3, 13, 9),
  (2, 3, 5, 5),
  (2, 4, 15, 5),
  (3, 4, 14, 14),
)

#align(center)[
  #diagram({
    for (i, n) in nodes.enumerate() {
      let c = if n == [S] or n == [P] { green } else { black }
      node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
    }
    for (from, to, cap, flux) in edges {
      edge(
        label(str(from)),
        label(str(to)),
        "-|>",
        label: str(cap) + "\n" + text(fill: red, str(flux)),
        label-side: center,
        label-size: 7pt,
      )
    }
  })
]

#def("Valeur de flot")[
  On peut définir la *valeur de flot* du graphe comme étant le *flux sortant* de S (qui est égal au *flux entrant* de P).
]

#exemple[
  Ici la valeur de flot est #text(fill: red, "9") + #text(fill: red, "10") = 19
]

_On va donc chercher par la suite à maximiser cette valeur de flot._
== Graphe d'écart
Soit $G=(X, U, C)$ un graphe de flot, et un flot $f$ sur $G$.

#def("Graphe d'écart")[
  On définit le graphe d'écart de $G$ en fonction de $f$ comme étant $G^Delta (f) = (X, U^Delta, C^Delta)$, où on remplace chaque arc $S_i -> S_j$ de $U$ par deux arcs $u^-$ et $u^+$ tels que :
  $
    cases(
      c^Delta (u^+) = c_u-f_u,
      c^Delta (u^-) = f_u,
    )
  $

  En gros, on remplacera
  #let nodes = ([2], [4])
  #let positions = (
    (0, 0),
    (1, 0),
  )
  #let edges = (
    (0, 1, 13, 9),
  )
  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, cap, flux) in edges {
        edge(
          label(str(from)),
          label(str(to)),
          "-|>",
          label: str(cap) + "\n" + text(fill: red, str(flux)),
          label-side: center,
          label-size: 7pt,
        )
      }
    })

  ]
  par
  #let nodes = ([2], [4])
  #let positions = (
    (0, 0),
    (1, 0),
  )
  #let edges = (
    (0, 1, $c_u-f_u=4$, 25deg),
    (1, 0, $f_u=9$, 25deg),
  )
  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, weight, bend) in edges {
        edge(label(str(from)), label(str(to)), "-|>", label: weight, label-size: 7pt, bend: bend)
      }
    })
  ]
]

#exemple[
  Reprenons l'exemple de tout à l'heure :
  #let nodes = ([S], [2], [3], [4], [P])
  #let positions = (
    (0, 0),
    (1, 0),
    (1, 1),
    (2, 0),
    (2, 1),
  )
  #let edges = (
    (0, 1, 10, 9),
    (0, 2, 15, 10),
    (1, 2, 6, 0),
    (1, 3, 13, 9),
    (2, 3, 5, 5),
    (2, 4, 15, 5),
    (3, 4, 14, 14),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, cap, flux) in edges {
        edge(
          label(str(from)),
          label(str(to)),
          "-|>",
          label: str(cap) + "\n" + text(fill: red, str(flux)),
          label-side: center,
          label-size: 7pt,
        )
      }
    })
  ]

  On peut donc construire son *graphe d'écart* :

  #let edges = (
    (0, 1, 1, 30deg),
    (1, 0, 9, 30deg),
    (0, 2, 5, -40deg),
    (2, 0, 10, 0deg),
    (1, 2, 6, 0deg),
    (1, 3, 4, 30deg),
    (3, 1, 9, 30deg),
    (3, 2, 9, 0deg),
    (2, 4, 10, 30deg),
    (4, 2, 5, 30deg),
    (4, 3, 14, 0deg),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, weight, bend) in edges {
        edge(label(str(from)), label(str(to)), "-|>", label: weight, label-side: center, label-size: 7pt, bend: bend)
      }
    })
  ]
]

#rk[
  Plutôt que de mettre une flèche avec une capacité de 0, on met rien du tout.
]

== Algorithme de Ford-Fulkerson

#def("Chemin simple")[
  Un *chemin simple* est un chemin passant *au maximum* une fois sur chaque sommet du graphe.
]

Le principe de l'algorithme de Ford-Fulkerson est le suivant : à chaque itération, on calcule le *graphe d'écart* du graphe et de son flot. À partir de là, si on ne trouve pas de chemin *simple* allant de S vers P (c'est-à-dire un chemin qui ne passe qu'*une seule fois* au maximum sur tous les sommets), cela signifie qu'on a un *flot maximum*. Sinon, on note le *plus petit poids du chemin* $Delta$, et dans le graphe de flot, on itère pour tous les arcs :
- Soit l'arc existe, et on *ajoute* à son flux la valeur $Delta$.
- Soit l'arc n'existe pas, et donc on *soustrait* au flux de l'arc dans le sens *opposé* la valeur $Delta$

Voici un pseudo-code de l'algorithme :
#codly(header: [Algorithme de Ford-Fulkerson])
```
FordFulkerson(Graphe G = (X, U, C))(Flot F)
  Flot f <- (0, 0, ..., 0)
  tant qu'il existe un chemin A simple de S à P dans le graphe d'écart :
    On note Delta le plus petit poids de A
    pour tous les sommets Si->Sj de A :
      Si (Si, Sj) existe dans G :
        f(Si, Sj) += Delta
      Sinon :
        f(Sj, Si) -= Delta
```

#let nodes = ([S], [2], [3], [4], [P])
#let positions = (
  (0, 0),
  (1, 0),
  (1, 1),
  (2, 0),
  (2, 1),
)

#exemple[
  Nous allons reprendre l'exemple de tout à l'heure.

  #let edges = (
    (0, 1, 10, 9),
    (0, 2, 15, 10),
    (1, 2, 6, 0),
    (1, 3, 13, 9),
    (2, 3, 5, 5),
    (2, 4, 15, 5),
    (3, 4, 14, 14),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, cap, flux) in edges {
        edge(
          label(str(from)),
          label(str(to)),
          "-|>",
          label: str(cap) + "\n" + text(fill: red, str(flux)),
          label-side: center,
          label-size: 7pt,
        )
      }
    })
  ]

  On remarque qu'il existe un *chemin simple* dans son *graphe d'écart* (affiché en #text(fill: red, [*rouge*])) (en réalité, il en existe même plusieurs, mais il faut bien en choisir un).


  #let edges = (
    (0, 1, 1, 30deg, red),
    (1, 0, 9, 30deg, black),
    (0, 2, 5, -40deg, black),
    (2, 0, 10, 0deg, black),
    (1, 2, 6, 0deg, black),
    (1, 3, 4, 30deg, red),
    (3, 1, 9, 30deg, black),
    (3, 2, 5, 0deg, red),
    (2, 4, 10, 30deg, red),
    (4, 2, 5, 30deg, black),
    (4, 3, 14, 0deg, black),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, weight, bend, color) in edges {
        edge(
          label(str(from)),
          label(str(to)),
          "-|>",
          label: weight,
          label-side: center,
          label-size: 7pt,
          bend: bend,
          stroke: color,
        )
      }
    })
  ]

  On note que le minimum de ce chemin est $Delta = 1$. On va donc ajouter/soustraire 1 à tous les arcs du chemin dans $G$.

  #let edges = (
    (0, 1, 10, 10),
    (0, 2, 15, 10),
    (1, 2, 6, 0),
    (1, 3, 13, 10),
    (2, 3, 5, 4),
    (2, 4, 15, 6),
    (3, 4, 14, 14),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, cap, flux) in edges {
        edge(
          label(str(from)),
          label(str(to)),
          "-|>",
          label: str(cap) + "\n" + text(fill: red, str(flux)),
          label-side: center,
          label-size: 7pt,
        )
      }
    })
  ]
]

#exemple[
  Recalculons le *graphe d'écart*. On a une fois de plus un *chemin simple*.

  #let edges = (
    (1, 0, 10, 0deg, black),
    (0, 2, 5, -40deg, red),
    (2, 0, 10, 0deg, black),
    (1, 2, 6, 0deg, black),
    (1, 3, 3, 30deg, black),
    (3, 1, 10, 30deg, black),
    (3, 2, 4, -15deg, black),
    (2, 3, 1, -15deg, black),
    (2, 4, 9, 30deg, red),
    (4, 2, 6, 30deg, black),
    (4, 3, 14, 0deg, black),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, weight, bend, color) in edges {
        edge(
          label(str(from)),
          label(str(to)),
          "-|>",
          label: weight,
          label-side: center,
          label-size: 7pt,
          bend: bend,
          stroke: color,
        )
      }
    })
  ]

  Le minimum vaut ici $Delta = 5$, on va donc ajouter/soustraire 5 à tous les arcs du chemin.

  #let edges = (
    (0, 1, 10, 10),
    (0, 2, 15, 15),
    (1, 2, 6, 0),
    (1, 3, 13, 10),
    (2, 3, 5, 4),
    (2, 4, 15, 11),
    (3, 4, 14, 14),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, cap, flux) in edges {
        edge(
          label(str(from)),
          label(str(to)),
          "-|>",
          label: str(cap) + "\n" + text(fill: red, str(flux)),
          label-side: center,
          label-size: 7pt,
        )
      }
    })
  ]

  Recalculons le *graphe d'écart*.


  #let edges = (
    (1, 0, 10, 0deg),
    (2, 0, 15, 0deg),
    (1, 2, 6, 0deg),
    (1, 3, 3, 30deg),
    (3, 1, 10, 30deg),
    (3, 2, 4, -15deg),
    (2, 3, 1, -15deg),
    (2, 4, 4, 30deg),
    (4, 2, 11, 30deg),
    (4, 3, 14, 0deg),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        let c = if n == [S] or n == [P] { green } else { black }
        node(positions.at(i), n, stroke: 0.5pt + c, name: str(i), shape: circle)
      }
      for (from, to, weight, bend) in edges {
        edge(label(str(from)), label(str(to)), "-|>", label: weight, label-side: center, label-size: 7pt, bend: bend)
      }
    })
  ]
  Cette fois-ci, il n'existe *pas* de chemin simple allant de S à P. Cela signifie donc que l'algorithme est *terminé* et qu'on a trouvé le *flot maximal*.
]

#rk[
  Même si le choix du chemin simple dans le graphe d'écart à chaque étape est arbitraire, en général, on utilisera l'algorithme capa max pour maximiser la valeur à ajouter/soustraire ensuite. Utiliser capa max ne donne pas pour autant le choix des chemins le plus optimal pour l'algorithme, mais il reste plutôt efficace.
]

= Couplage maximal

_Dans cette section, on va présenter la notion de couplage maximal dans un graphe, mais on ne va pas étudier d'algorithme._

L'objectif du couplage maximal est de former des *couples de sommets* dans un graphe, de telle sorte à ce que la somme des poids des arêtes soit *maximale*.

#exemple[
  Si l'on prend un graphe sans poids (ce qui revient à dire que le poids vaut 1 sur chaque arête) :

  On souhaite former des couples homme/femme dans une soirée de bal. On a volontairement omis des arêtes entre les personnes qui ne sont pas compatibles (qui ne se supportent pas). On obtient donc un graphe biparti :
  #align(center)[
    #table(
      align: center,
      columns: (12%, 12%, 12%, 12%, 12%, 12%),
      [--], [Cléopatre], [Iphigénie], [Juliette], [Fanny], [Chimène],
      [Achille], [X], [], [X], [X], [],
      [César], [X], [], [], [], [X],
      [Rodrigue], [], [X], [X], [], [X],
      [Roméo], [], [], [X], [X], [],
      [Marius], [X], [], [], [X], [],
    )
  ]

  On a donc le graphe suivant :

  #let nodes = ([Cl], [Ip], [Ju], [Fa], [Ch], [Ac], [Cé], [Rd], [Rm], [Ma])
  #let positions = (
    (0, 0),
    (1, 0),
    (2, 0),
    (3, 0),
    (4, 0),
    (0, 2),
    (1, 2),
    (2, 2),
    (3, 2),
    (4, 2),
  )
  #let edges = (
    (0, 5),
    (0, 6),
    (0, 9),
    (1, 7),
    (2, 5),
    (2, 7),
    (2, 8),
    (3, 5),
    (3, 8),
    (3, 9),
    (4, 6),
    (4, 7),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
      for (from, to) in edges {
        edge(label(str(from)), label(str(to)), "-")
      }
    })
  ]
]

Pour résoudre ce problème, on peut utiliser l'algorithme de *Busacker et Gowen* (voir TD).

= Coloration de graphe
== $k$-coloration et nombre chromatique
#def([$k$-coloration])[
  On définit une *$k$-coloration* comme étant la répartition en $k$ ensembles *disjoints* de sommets d'un graphe, de telle sorte à ce que deux sommets adjacents soient *nécessairement* dans un ensemble différent. On représentera les ensemble comme des *couleurs* et l'appartenance des sommets à ses derniers comme une *coloration*.
]

#exemple[
  Voici une coloration possible pour le graphe suivant :
  #let nodes = ([1], [2], [3], [4], [5], [6], [7])
  #let positions = (
    (2, 0),
    (1, 1),
    (3, 2),
    (1, 2),
    (3, 1),
    (0, 3),
    (2, 3),
  )

  #let colors = (
    green,
    red,
    green,
    green,
    aqua,
    red,
    yellow,
  )
  #let edges = (
    (0, 6),
    (0, 1),
    (3, 6),
    (2, 6),
    (0, 4),
    (4, 6),
    (4, 2),
    (1, 3),
    (3, 5),
    (6, 5),
    (3, 4),
    (1, 2),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle, fill: colors.at(i))
      }
      for (from, to) in edges {
        edge(label(str(from)), label(str(to)), "-")
      }
    })
  ]
]

#def("Nombre chromatique")[
  On appelle *nombre chromatique* le nombre de couleurs *minimum* pour colorier un graphe. On le note $gamma(G)$ (gamma)
]

#exemple[
  Dans le graphe ci-dessus, le nombre chromatique est 3.
]

#th([Théorème de Brooks])[
  Tout graphe *connexe* *non orienté* $G$ de degré maximal $Delta$, le nombre chromatique $gamma(G)$ vérifie l'inégalité : #align(center)[#rect[$gamma(G) <= Delta$]]#underline[*sauf*] dans le cas où $G$ est un *graphe complet* ou un *cycle de longueur impaire*. Dans ce cas, #align(center)[#rect[$gamma = Delta + 1$]]
]

Voici quelques *nombres chromatiques* de graphes remarquables :


#let custom_graph(nodes, edges, middle) = align(center)[
  #diagram({
    for (i, n) in nodes.enumerate() {
      let θ = 90deg + i * 360deg / nodes.len()
      node((θ, 18mm), n, stroke: 0.5pt, name: str(i))
    }
    if middle {
      node((0deg, 0mm), str(nodes.len()), stroke: 0.5pt, name: str(nodes.len()))
    }
    for (from, to) in edges {
      edge(label(str(from)), label(str(to)), "-", label-size: 7pt, label-side: center)
    }
  })
]

#let complet = custom_graph(
  ("1", "2", "3", "4", "5"),
  ((0, 1), (0, 2), (0, 3), (0, 4), (1, 2), (1, 3), (1, 4), (2, 4), (3, 2), (3, 4)),
  false,
)

#let cycle = custom_graph(("1", "2", "3", "4", "5"), ((0, 1), (1, 2), (2, 3), (3, 4), (4, 0)), false)

#let etoile = custom_graph(("1", "2", "3", "4", "5"), ((0, 5), (1, 5), (2, 5), (3, 5), (4, 5)), true)

#let roue = custom_graph(
  ("1", "2", "3", "4", "5"),
  ((0, 5), (1, 5), (2, 5), (3, 5), (4, 5), (0, 1), (1, 2), (2, 3), (3, 4), (4, 0)),
  true,
)


#table(
  stroke: 0.4pt,
  align: center + horizon,
  columns: (50%, 50%),
  [Graphe $G$], [$gamma(G)$],
  [Graphe complet de taille $n$#complet], [$n$],
  [Cycle de taille $n$ #cycle], [$ cases(3 "si" n "est impair", 2 "sinon") $],
  [Graphe étoile de taille $n$ #etoile], [2],
  [Graphe roue de taille $n$ #roue], [$ cases(3 "si" n "est impair", 4 "sinon") $],
)

== Algorithme glouton de $k$-coloration

Cet algorithme n'est _pas_ optimal. Son principe est, à chaque itération, de prendre un sommet quelconque, de regarder ses voisins, et lui assigner une couleur qui n'est pas celle d'un voisin. Si il n'y en a pas, alors on ajoute une nouvelle couleur et on la lui assigne.

#let nodes = ([1], [2], [3], [4])
#let positions = (
  (0, 0),
  (1, 0),
  (0, 1),
  (1, 1),
)
#let edges = (
  (0, 2),
  (0, 2),
  (2, 3),
  (1, 3),
)

#let colors = (
  white,
  white,
  white,
  white,
)
#let custom_graph2(colors) = align(center)[
  #diagram({
    for (i, n) in nodes.enumerate() {
      node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle, fill: colors.at(i))
    }
    for (from, to) in edges {
      edge(label(str(from)), label(str(to)), "-")
    }
  })
]

#exemple[
  #grid(
    columns: (25%, 25%, 25%, 25%),

    custom_graph2((green, white, white, white)),
    custom_graph2((green, green, white, white)),
    custom_graph2((green, green, red, white)),
    custom_graph2((green, green, red, yellow)),
  )
]

#rk[
  Cet algorithme a beau être rapide ($O(n)$), la meilleure solution n'est pas garantie ! En effet, voici une coloration du même graphe avec 2 couleurs :

  #custom_graph2((green, red, red, green)),
]

== Algorithme optimal pour la $k$-coloration (par énumération)

Si l'on souhaite obtenir une $k$-coloration d'un graphe avec le plus petit $k$ possible, on _pourrait_ techniquement procéder par *force brute* (c'est-à-dire essayer toutes les possibilités et prendre la meilleure). À la place nous allons utiliser un algorithme similaire, mais en faisant en sorte d'éviter les situation impossibles.


#exemple[
  Nous souhaitons colorier ce graphe ci-dessous, en prenant comme maximum de couleurs 2.

  #let nodes = ([1], [2], [3], [4], [5])
  #let positions = (
    (0, 0),
    (2, 0),
    (2, 2),
    (0, 2),
    (1, 1),
  )
  #let edges = (
    (0, 4),
    (0, 3),
    (3, 4),
    (4, 2),
    (4, 1),
    (1, 2),
  )

  #align(center)[
    #diagram({
      for (i, n) in nodes.enumerate() {
        node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
      }
      for (from, to) in edges {
        edge(label(str(from)), label(str(to)), "-")
      }
    })
  ]

  Si on raisonne en terme des possibilités qu'on a en utilisant la *force brute*, on multiplie par 2 à chaque itération les combinaisons possibles. Voir schéma ci-dessous.
  #align(center)[
    #diagram({
      let depth = 6
      let width = 10
      let get_id(i, j) = calc.pow(2, i) - 1 + j
      for i in range(0, depth) {
        for j in range(0, calc.pow(2, i)) {
          let color = if i > 0 { if calc.fract(j / 2.0) > 0 { green } else { red } } else { white }
          node(
            ((j + 0.5 - calc.pow(2, i)) / calc.pow(2, i) * width, i),
            "",
            name: str(get_id(i, j)),
            stroke: 0.5pt,
            shape: circle,
            corner-radius: 2pt,
            fill: color,
          )
        }
      }
      for i in range(0, depth - 1) {
        for j in range(0, calc.pow(2, i)) {
          edge(label(str(get_id(i, j))), label(str(get_id(i + 1, j * 2))))
          edge(label(str(get_id(i, j))), label(str(get_id(i + 1, j * 2 + 1))))
        }
      }

      for i in range(1, depth) {
        node((-width - 0.5, i), text("coloriage de ") + $S_#i$)
      }
    })
    \
    ...
  ]
]

#exemple[
  Ici chaque branche correspond à une combinaison. Pourtant, certaines combinaisons de l'arbre obtenues sont impossibles ! La stratégie de l'algorithme qu'on va utiliser est de *s'arêter* dans la branche et remonter dans l'arbre si on remarque que la combinaison trouvée est incorrecte (on appelle cette méthode d'algorithme le *backtracking*).

  Par exemple, dans le cas ou on a colorié 1 en rouge, 2 en vert, la coloration du graphe devient impossible car 5 doit être différent de rouge et de vert. On peut donc s'arrêter directement.

  De cette manière, on réduit le nombre d'appels nécessaires (sans pour autant modifier la complexité).

  On obtient donc l'arbre de décision suivant (auquel on a enlevé les branches quand elles commençaient à être invalides) :

  #image("/assets/image-68.png")
]

#rk[
  Cet arbre n'a aucune branche qui ne va jusqu'au $S_5$. Cela signifie qu'il n'est pas possible de le colorier avec 2 couleurs. Il faut donc au minimum 3 couleurs pour le colorier (donc $gamma(G) = 3$)
]
On a donc le pseudo-code suivant (ici `C[i]` correspond à la couleur du sommet $i$, qui est représenté comme un entier) :
#codly(
  header: [Algorithme optimal pour la $k$-coloration],
)
```
Pour chaque sommet Si dans X :
       C[i] ← 0               // Aucun sommet n'est colorié au départ
s ← 1                         // On commence par le premier sommet
fin ← faux                    // Indicateur de fin d'énumération
Tant que (fin = faux) :
  C[s] ← suivant(C, s, M, G)  // Déterminer la couleur suivante pour le sommet s 

  Cas 1 : (C[s] ≤ M) et (s < |X|)
    s ← s + 1                 // Avancer au sommet suivant dans l'arbre

  Cas 2 : (C[s] ≤ M) et (s = |X|)
    afficher(C)               // Une solution complète a été trouvée
    // Note : l'algorithme continue pour trouver les autres solutions

  Cas 3 : (C[s] > M) et (s > 1)
    C[s] ← 0                  // Réinitialiser le sommet actuel (coupe dans l'arbre)
    s ← s - 1                 // Backtrack : retour au sommet précédent

  Cas 4 : (C[s] > M) et (s = 1)
    fin ← vrai                // Retour à la racine, toutes les solutions sont énumérées
```

= Partitionnement de graphes
Dans cette partie, on va s'intéresser au fait de *partitionner* un graphe, c'est-à-dire le *diviser* en plusieurs parties.

Pour ce faire, on considère que les *arêtes*, ainsi que les *sommets*, sont associés à un *poids*.

#def("Poids d'une partition")[
  On définit le *poids d'une partition* comme étant la somme de tous les poids des sommets de cette partition.
]

#def("Taille d'une coupe")[
  La *taille* d'une *coupe* est le nombre d'arêtes allant d'une partition à l'autre. Dans le cas d'un graphe pondéré, il s'agit de la *somme* des poids des arêtes.
]

L'objectif du partitionnement de graphe est alors de choisir un partition des sommets pour laquelle les *poids des partitions* sont *équilibrés*, et pour laquelle taille de la coupe est *minimale*.

#exemple[
  #let partitionnement(lstart, lend) = {
    let nodes = ([A], [B], [C], [D], [E])
    let positions = (
      (0, 0),
      (2, 0),
      (1, 1),
      (0, 2),
      (2, 2),
    )
    let node_weights = (120, 130, 50, 160, 210)
    let edges = (
      (0, 2, 4),
      (0, 3, 14),
      (1, 2, 9),
      (1, 4, 17),
      (2, 3, 6),
      (2, 4, 2),
    )

    align(center)[
      #diagram({
        for (i, n) in nodes.enumerate() {
          node(positions.at(i), n, stroke: 0.5pt, name: str(i), shape: circle)
          node(positions.at(i).map(x => x - 0.3), str(node_weights.at(i)), name: str(node_weights.at(i)), stroke: 0pt)
        }
        // Invisible nodes for drawing partition line.
        node(lstart, [], shape: circle, stroke: 0pt, name: "s")
        node(lend, [], shape: circle, stroke: 0pt, name: "t")
        for (from, to, weight) in edges {
          edge(label(str(from)), label(str(to)), "-", label: weight)
        }
        edge(label("s"), label("t"), "-", stroke: 2pt + red)
      })

    ]
  }
  Voici une première coupe du graphe :
  #partitionnement((0.5, 0), (0.5, 2))

  Ici, la *taille* de la coupe est 6+4=10 et les *poids des partitions* sont 120+160=280 et 130+50+210=390.

  #partitionnement((1.5, 0), (1.5, 2))
  Ici, la *taille* de la coupe est 11 et les *poids des partitions* sont 330 et 340.

  $=>$ La deuxième coupe est donc plus intéressante.
]

== Algorithme de Kernighan-Lin (Bi-partitionnement)
Ici, on se concentre sur le cas particulier où on a *2 partitions* et un arc *non pondéré* (aucun poids sur les arêtes).

L'algorithme est un algorithme *glouton*, son principe est le suivant : on part d'un partitionnement équilibré, et à chaque itération on échange des couples de sommets d'une partie à l'autre, en prenant soin de choisir un couple de sommets qui permette d'améliorer la qualité du partitionnement. Si il ne trouve plus d'améliorations possibles, l'algorithme est considéré comme *terminé*.

On a donc le pseudo-code suivant :
#codly(header: [Algorithme de Kernighan-Lin])
```
fonction Kernighan-Lin(G(V, E))
    déterminer une partition initiale des nœuds équilibrée entre les ensembles A et B
    
    faire
        calculer les valeurs D pour tout a dans A et tout b dans B
        soient L_g, L_a, et L_b des listes vides 
        pour n := 1 à |V| faire
            trouver a dans A et b dans B tels que g = D[a] + D[b] − 2×c(a, b) est maximum
            on ne considère plus a et b dans la suite de cette itération
            ajouter g à L_g, a à L_a et b à L_b
            mettre à jour les valeurs D pour les éléments de A = A \ a et B = B \ b
        fin pour
        trouver k qui maximise g_max, la somme des L_g[1], ..., L_g[k]
        si g_max > 0 alors
            Mettre L_a[1], L_a[2], ..., L_a[k] dans B et L_b[1], L_b[2], ..., L_b[k] dans A
    jusqu'à (g_max ≤ 0)

    renvoyer A,B

```

= Ordonnancement

L'ordonnancement est le fait d'*ordonner des tâches* à exécuter selon certaines *contraintes*, qui peuvent être des contraintes de *temps*, ou encore de *précédence/simultanéité* entre plusieurs tâches.

On peut distinguer trois problèmes classiques d'*ordonnancement d'atelier* :
#align(center)[
  #table(
    align: center,
    columns: (auto, 1fr),
    stroke: 0.4pt,
    [*openshop*], [tâches indépendantes $=>$ Elles peuvent dont être exécutées en parallèle],
    [*flowshop*], [même ordre sur toutes les tâches des différents jobs],
    [*jobshop*], [ordre des tâches différent suivant le job],
  )
]

Pour simplifier, on considère par la suite que les tâches possèdent une *durée*, et une ou plusieurs *contraintes d'antériorité*.

On s'intéresse donc maintenant à trouver un ordonnancement de tâches données, c'est à dire une date d'exécution pour chacune d'entre elles.

#def("Tâche critique")[
  Une (ou des) *tâche*(s) *critique*(s) est une tâche qui ne peut être retardée sans reporter la fin du projet.
]

Il existe 2 représentations pour modéliser un tel problème.

- *MPM* : Méthode Potentiels Metra (Les tâches sont sur les sommets et les potentiels sur les arcs)
- *PERT* : Program Evaluation and Review Technique (Les tâches sont sur les arcs et les potentiels sur les sommets)

== MPM : Méthode Potentiels Metra

Nous allons prendre l'exemple de la préparation d'un repas. On a donc les tâches/contraintes suivantes :
#grid(
  columns: (1fr, 1fr),
  [
    *Taches* : \
    - $T_1$ : menu (30 min)
    - $T_2$ : achats (90 min)
    - $T_3$ : apéritif (30 min)
    - $T_4$ : ménage (10 min)
    - $T_5$ : mettre la table (10 min)
    - $T_6$ : épluchage (30 min)
    - $T_7$ : cuisiner (30 min)
    - $T_8$ : servir (10 min)
  ],
  [
    *Contraintes* \
    - Menu en premier
    - Servir après cuisiner
    - Ménage avant table
    - Éplucher avant cuisiner
    - Achats avant épluchage
    - Apéritifs avant servir
  ],
)

=== Représentation des tâches sous forme de graphe
On commence déjà par placer les sommets et arcs en respectant la première contrainte (Menu en premier) :

#let positions = (
  (0, 0),
  (1, 0),
  (1, 0.6),
  (1, 1.2),
  (1, 1.8),
  (1, 2.4),
  (1, 3),
  (1, 3.6),
)
#let edges = (
  (0, 1, 30, 0deg),
  (0, 2, 30, -20deg),
  (0, 3, 30, -20deg),
  (0, 4, 30, -20deg),
  (0, 5, 30, -20deg),
  (0, 6, 30, -20deg),
  (0, 7, 30, -20deg),
)

#align(center)[
  #diagram({
    for i in range(8) {
      node(positions.at(i), $T_#{ i + 1 }$, stroke: 0.5pt, name: str(i), shape: circle)
    }
    for (from, to, weight, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", label: weight, label-size: 8pt, label-side: center, bend: bend)
    }
  })
]

On respecte ensuite la deuxième contrainte : Servir après cuisiner ($T_8$ après $T_7$).

#let ord_graph(positions, edges) = align(center)[
  #diagram({
    let node_count = 9
    for i in range(node_count) {
      let posX = if i == node_count - 1 { positions.map(it => it.at(0)).sorted().last() + 1 } else {
        positions.at(i).at(0)
      }
      let posY = if i == node_count - 1 { positions.map(it => it.at(1)).sum() / 9 } else { positions.at(i).at(1) }
      let name = if i == node_count - 1 { "Fin" } else { $T_#{ i + 1 }$ }

      node((posX, posY), name, stroke: 0.5pt, name: str(i), shape: circle)
    }
    for (from, to, weight, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", label: weight, label-size: 8pt, label-side: center, bend: bend)
    }
  })
]

#let positions = (
  (0, 0),
  (1, 0),
  (1, 0.6),
  (1, 1.2),
  (1, 1.8),
  (1, 2.4),
  (1, 3),
  (2, 3),
)
#let edges = (
  (0, 1, 30, 0deg),
  (0, 2, 30, -20deg),
  (0, 3, 30, -20deg),
  (0, 4, 30, -20deg),
  (0, 5, 30, -20deg),
  (0, 6, 30, -20deg),
  (6, 7, 30, 0deg),
  (7, 8, 10, 0deg),
)

#ord_graph(positions, edges)
Idem pour la troisième contrainte : le ménage avant la table ($T_4$ avant $T_5$)


#let positions = (
  (0, 0),
  (1, 0),
  (1, 0.6),
  (1, 1.2),
  (2, 1.2),
  (1, 1.8),
  (1, 2.4),
  (2, 2.4),
)
#let edges = (
  (0, 1, 30, 0deg),
  (0, 2, 30, -20deg),
  (0, 3, 30, -20deg),
  (0, 5, 30, -20deg),
  (0, 6, 30, -20deg),
  (6, 7, 30, 0deg),
  (7, 8, 10, 0deg),
  (3, 4, 10, 0deg),
  (4, 8, 10, 0deg),
)
#ord_graph(positions, edges)

Éplucher avant cuisiner ($T_6$ avant $T_7$)

#let positions = (
  (0, 0),
  (1, 0),
  (1, 0.6),
  (1, 1.2),
  (2, 1.2),
  (1, 1.8),
  (2, 1.8),
  (3, 1.8),
)
#let edges = (
  (0, 1, 30, 0deg),
  (0, 2, 30, -20deg),
  (0, 3, 30, -20deg),
  (0, 5, 30, -20deg),
  (6, 7, 30, 0deg),
  (7, 8, 10, 0deg),
  (3, 4, 10, 0deg),
  (4, 8, 10, 0deg),
  (5, 6, 30, 0deg),
)
#ord_graph(positions, edges)

Achat avant épluchage ($T_2$ avant $T_6$)

#let positions = (
  (0, 0),
  (1, 1.8),
  (1, 0.6),
  (1, 1.2),
  (2, 1.2),
  (2, 1.8),
  (3, 1.8),
  (4, 1.8),
)
#let edges = (
  (0, 1, 30, -20deg),
  (0, 2, 30, -20deg),
  (0, 3, 30, -20deg),
  (6, 7, 30, 0deg),
  (7, 8, 10, 0deg),
  (3, 4, 10, 0deg),
  (4, 8, 10, 0deg),
  (5, 6, 30, 0deg),
  (1, 5, 90, 0deg),
)
#ord_graph(positions, edges)

Apéritif avant servir ($T_3$ avant $T_8$)

#let positions = (
  (0, 0),
  (1, 1.8),
  (1, 0.6),
  (1, 1.2),
  (2, 1.2),
  (2, 1.8),
  (3, 1.8),
  (4, 1.8),
)
#let edges = (
  (0, 1, 30, -20deg),
  (0, 2, 30, -20deg),
  (0, 3, 30, -20deg),
  (6, 7, 30, 0deg),
  (7, 8, 10, 0deg),
  (3, 4, 10, 0deg),
  (4, 8, 10, 0deg),
  (5, 6, 30, 0deg),
  (1, 5, 90, 0deg),
  (2, 7, 30, 30deg),
)
#ord_graph(positions, edges)

On a donc le graphe suivant (en un peu plus propre) :

#let positions = (
  (0, 1),
  (1, 0),
  (2, 1),
  (1, 2),
  (4, 2),
  (2, 0),
  (3, 0),
  (4, 1),
  (5, 1),
)
#let edges = (
  (0, 1, 30, 40deg),
  (0, 2, 30, 0deg),
  (0, 3, 30, -40deg),
  (6, 7, 30, 40deg),
  (7, 8, 10, 0deg),
  (3, 4, 10, 0deg),
  (4, 8, 10, -40deg),
  (5, 6, 30, 0deg),
  (1, 5, 90, 0deg),
  (2, 7, 30, 0deg),
)

#align(center)[
  #diagram({
    let node_count = 9
    for i in range(node_count) {
      let name = if i == node_count - 1 { "Fin" } else { $T_#{ i + 1 }$ }
      node(positions.at(i), name, stroke: 0.5pt, name: str(i), shape: circle)
    }
    for (from, to, weight, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", label: weight, label-size: 8pt, label-side: center, bend: bend)
    }
  })
]

=== Calcul des dates

On va désormais calculer les dates *au plus tôt*\/*au plus tard* pour chaque graphe. Cela nous permettra d'identifier les *chemins critiques* (les chemins où les dates au plus tôt sont les mêmes que celles au plus tard). Cela nous permettra de savoir quelles tâches il faut accélérer pour accélérer le projet (les tâches du chemin critique).

On commence d'abord dans un premier temps par faire un tri topologique du graphe (@tri_topologique). Ici, notre graphe est déjà trié topologiquement (coup de bol).

Ensuite, on suit cet ordre topologique et on prend pour chaque sommet le maximum pour chaque prédécesseur de la *somme* de la *date au plus tôt* et du *poids de l'arc incident*.

#let dates_plus_tot = (
  0,
  30,
  30,
  30,
  40,
  120,
  150,
  180,
  190,
)

#align(center)[
  #diagram({
    let node_count = 9
    for i in range(node_count) {
      let name = if i == node_count - 1 { "Fin" } else { $T_#{ i + 1 }$ }
      node(positions.at(i), name, stroke: 0.5pt, name: str(i), shape: circle)
      node((positions.at(i).at(0), positions.at(i).at(1) + 0.4), text(blue, str(dates_plus_tot.at(i))))
    }
    for (from, to, weight, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", label: weight, label-size: 8pt, label-side: center, bend: bend)
    }
  })
]

Ensuite, on repart dans le sens inverse et on fait l'*équivalent inverse* de ce qu'on vient de faire (c'est-à-dire pour chaque sommet le minimum pour chaque successeur de la *différence* entre la *date au plus tard* et du *poids de l'arc émanent*)

#let dates_plus_tard = (
  0,
  30,
  150,
  170,
  180,
  120,
  150,
  180,
  190,
)

#align(center)[
  #diagram({
    let node_count = 9
    for i in range(node_count) {
      let name = if i == node_count - 1 { "Fin" } else { $T_#{ i + 1 }$ }
      node(positions.at(i), name, stroke: 0.5pt, name: str(i), shape: circle)
      node((positions.at(i).at(0), positions.at(i).at(1) + 0.4), text(blue, str(dates_plus_tot.at(i))))
      node((positions.at(i).at(0), positions.at(i).at(1) + 0.6), text(green, str(dates_plus_tard.at(i))))
    }
    for (from, to, weight, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", label: weight, label-size: 8pt, label-side: center, bend: bend)
    }
  })
]

On peut maintenant se servir de ce résultat pour identifier le(s) chemin(s) critique(s), c'est-à-dire le(s) chemin(s) où les dates au plus tôt sont les mêmes que celles au plus tard (ici affiché en #strong(text(red, "rouge")))

#let edges = (
  (0, 1, 30, red + 1pt, 40deg),
  (0, 2, 30, black, 0deg),
  (0, 3, 30, black, -40deg),
  (6, 7, 30, red + 1pt, 40deg),
  (7, 8, 10, red + 1pt, 0deg),
  (3, 4, 10, black, 0deg),
  (4, 8, 10, black, -40deg),
  (5, 6, 30, red + 1pt, 0deg),
  (1, 5, 90, red + 1pt, 0deg),
  (2, 7, 30, black, 0deg),
)

#align(center)[
  #diagram({
    let node_count = 9
    for i in range(node_count) {
      let name = if i == node_count - 1 { "Fin" } else { $T_#{ i + 1 }$ }
      node(positions.at(i), name, stroke: 0.5pt, name: str(i), shape: circle)
      node((positions.at(i).at(0), positions.at(i).at(1) + 0.4), text(blue, str(dates_plus_tot.at(i))))
      node((positions.at(i).at(0), positions.at(i).at(1) + 0.6), text(green, str(dates_plus_tard.at(i))))
    }
    for (from, to, weight, stroke, bend) in edges {
      edge(
        label(str(from)),
        label(str(to)),
        "-|>",
        label: weight,
        label-size: 8pt,
        label-side: center,
        bend: bend,
        stroke: stroke,
      )
    }
  })
]
