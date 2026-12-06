#import "../../../common/template.typ": *
#set heading(numbering: "1.")

#show: template.with(
  cours: "Programmation fonctionnelle",
  auteur: "Raphaël Glet",
  niveau-scolaire: "Licence 3",
  semestre: "Semestre 5",
  annee: "2025-2026",
)

= Paradigme fonctionnel
La programmation fonctionnelle a quelques particularités :
- L'exécution d'un programme revient à évaluer une fonction.
- L'environnement reste inchangé avant et après une fonction. Il n'y a *pas d'effets de bords*.
- Pas de boucles, variables non mutables.

OCaml a plusieurs avantages :
- Fortement typé
- Abstraction élevée (avec des types inductifs)
- Sûreté : développement de systèmes critiques
- Pratique pour prouver des programmes
= Introduction

== Types
#rk[En OCaml, tout est une valeur, variables comme fonction !]

=== Les entiers
un entier est représenté sur 63 bits et est signé.
L'ensemble des entiers est donc :
$
  {-2^62, ..., -1, 0, 1, 2^62-1}
$

*Attention* : il s'agit d'un groupe cyclique, i.e. il est égal à $ZZ"/"2^(62)ZZ$

Les opérateurs définis sont les opérateurs habituels : `+ - / * mod`, et les opérateurs de comparaison `=, <>, <, <=, >, >=`.

#rk[On a remplacé `%` par `mod`, `==` par `=`, et `!=` par `<>`]

=== Les nombres flottants

Les opérateurs arithmétiques sur les flottants ne sont pas surchargés. On a donc : `+. -. /. *`.

$=>$ On ne peut pas additionner entier et flottant
#rk[
  On peut utiliser une notation scientifique :\
  `31.4e-1 = 0.0314E2 = 3.14`
]

=== Les caractères
On utilise des single quote. Ex `'a'`. On peut récupérer le code ascii en faisant `int_of_char` et inversement en faisant `char_of_int`.

=== Les chaînes de caractères
On utilise des double quote. Ex `"bonjour"`. On peut concaténer avec `^`.

=== Les booléens
On a `true` et `false`, et les opérateurs suivants:
`=, ||, &&, not, ...`
#rk[
  On a remplacé `!` par `not`
]

=== Le type unit
Le type unit contient une seule valeur : `()`, et donne une valeur aux objets qui n'en ont pas (un peu comme `void`)

=== Déclaration de variables globales
Exemple :
```ml
let a = 5
```
*Attention* : une variable ne peut *pas* commencer par une majuscule, c'est le cas uniquement des constructeurs !

#rk[
  En OCaml, la durée de vie d'une variable globale est de toute la session. Si une variable est redéclarée, c'est la dernière redéclaration qui compte.
]

On peut également déclarer plusieurs variables avec le mot clé `and`:
```ml
let a = 0 and b = 5
```
$=>$ Cela est utile pour les fonctions mutuellement récursives.

=== Déclaration des variables locales

```ml
let a = 5 in EXPR
```
`a` est valable pendant l'expression `EXPR`, et elle est libérée ensuite.

On peut également chaîner les `let ... in`
```ml
let x=3 in let y=2 in x+y+4
```

== Fonctions
=== Syntaxe
On définit une fonction de la façon suivante :
```ml
let fonction parametre1 parametre2 = resultat
```
où résultat est une expression

Exemple : déclaration de $f: x |-> 2x+3$
```ml
let f x = 2.0*.x+.3.0
```
#rk[
  On peut afficher le type d'une fonction en entrant son nom dans un interpréteur. Exemple :
  ```ml
  # f;;
  - float -> float = <fun>
  ```
]
Note : les parenthèses sont facultatives

#attention[les fonctions sont prioritaires sur les opérateurs !]

=== Fonctions sans paramètres

Une fonction en OCaml doit nécessairement avoir un paramètre, on donne donc un paramètre de type `unit`. Exemple :
```ml
let un () = 1
```

=== Fonctions locales
Comme pour les variables, on peut définir des fonctions locales en ajoutant `in` à la fin de la déclaration.

Exemple:
```ml
let puiss5 x=
  let carre y=y*y in
  let cube z=z*carre z in
  carre x*cube x
```
Ici carre et cube vont être locales à la fonction `puiss5`
=== Fonctions anonymes
Il est possible de déclarer une fonction sans lui donner de nom, ce qu'on appelle une fonction anonyme. Exemple :
```ml
let successeur = function x -> x+1
```
ou encore :
```ml
let successeur = fun x -> x+1
```
#rk[Cela peut être pratique quand on veut utiliser une fonction sans avoir à la déclarer, comme pour `List.map`

  ```ml
  let x = [1; 2; 3; 4; 5]
  let y = List.map (fun x -> x+1) x
  ```
]

== Conditionnelle
=== Syntaxe
La syntaxe est la suivante :
```ml
if cond then expr1 else expr2`
```
*Attention* : Il faut que expr1 et expr2 soient de même type.

#rk[
  Par défaut, OCaml complète par `else ()`
]

== Séquence
On peut transformer une expression en séquence d'expressions, en utilisant un `;`

Si on veut faire $e_1$ puis $e_2$, on écrira :

```ml
e1;e2
```
L'expression crée sera de type de la dernière expression, et `()` si la chaine d'instruction finit par un `;`

= Récursivité
La récursivité est liée à une relation de récurrence qui permet de calculer un résultat pour $n$ en calculant pour des résultats inférieurs à $n$.

Exemple :
$
  cases(
    u_0 = 1,
    u_(n+1) = 2u_n + 3 "pour" n in NN
  )
$
Cette déclaration va donner en OCaml :

```ml
let rec u n = 
  if n = 0 then 1
  else 2*u(n-1)+3
```


#rk[
  Il est possible de tracer les appels faits par une fonction, en faisant `#trace f` :

  ```
  # #trace u;;
  u is now traced.
  # u 4;;
  u <-- 4
  u <-- 3
  u <-- 2
  u <-- 1
  u <-- 0
  u --> 1
  u --> 5
  u --> 13
  u --> 29
  u --> 61
  - : int = 61
  # #untrace u;;
  u is no longer traced.
  ```]

== Preuve des programmes récursifs
La preuve se fait en deux temps :
- La fonction doit s'arrêter (terminaison ou arrêt)
- Le résultat renvoyé est celui attendu (correction)

== Plusieurs exemples classiques

=== Fonction factorielle

On a la définition suivante :
$
  cases(
    0! = 1,
    n! = n(n-1)! ", " n in NN^*
  )
$

ainsi que son implémentation :

```ocaml
  let rec factorielle n =
    if n=0 then 1
    else n*factorielle(n-1);;
```


=== Fonction qui compte à l'envers/à l'endroit


```ocaml
  let rec envers n = if n>0 then begin
    print_int n;
    print_string " ";
    envers (n-1)
    end;;
```


Cette fonction affiche les nombres dans l'ordre décroissant. On peut la modifier légèrement pour afficher les nombres croissants :


```ocaml
let rec endroit n = if n>0 then begin
  endroit (n-1);
  print_int n;
  print_string " "
  end;;
```


$arrow.hook$_On peut remarquer cette propriété en analysant l'arbre des appels_.

=== Suite de Fibonacci
On définit la suite de fibonacci comme suit :
$
  cases(
    F_0 = F_1 = 1,
    F_(n+2) = F_(n+1) + F_n "pour" n in NN
  )
$

On obtient donc l'implémentation :

```ocaml
  let rec fibo n = if n=0 || n=1 then 1
    else fibo(n-1)+fibo(n-2);;
```

#figure(caption: [Arbre des appels de `fibo`])[
  #barebone_tree[
    - fibo(5)
      - fibo(4)
        - fibo(3)
          - fibo(2)
            - fibo(1)
            - fibo(0)
          - fibo(1)
        - fibo(2)
          - fibo(1)
          - fibo(0)
      - fibo(3)
        - fibo(2)
          - fibo(1)
          - fibo(0)
        - fibo(1)
  ]
]
$->$ On voit que cette méthode n'est pas efficace, car on a des doublons dans les appels.

*Complexité associée :*
On note $C: NN -> NN$ le nombre d'appels nécessaire pour calculer $F_n$. On a pour tout $n in NN$:
$
  C(n) = 2 + C(n-1) + C(n-2)
$
On voit que $C$ est une suite linéaire récurrente d'ordre 2. Sans rentrer dans les détails du calcul de sa forme explicite, la voici :
$
  forall n in NN, "  " C(n) & = (1+sqrt(5))/sqrt(5)((1+sqrt(5))/2)^n - (1-sqrt(5))/sqrt(5)((1-sqrt(5))/2)^n -2
$
En gros, on a donc un nombre d'appels qui évolue de façon exponentielle.

$->$ *Il faut donc passer à une version récursive terminale !!* (pour avoir une meilleure complexité)

Voici une implémentation de la suite de Fibonacci en fonction récursive terminale :

```ocaml
let rec fibo_t n a b =
  if n=0 || n=1 then b
  else fibo_t (n-1) b (a+b);
```


Tout en prenant soin de l'imbriquer dans une autre fonction pour n'avoir qu'un seul paramètre :

```ocaml
let rec fibonacci n = fibo_t n 1 1;;
```


$arrow.hook$ *Pourquoi ça marche ?* _En réalité la fonction récursive terminale fonctionne comme le ferait la version classique itérative. Elle va d'abord appeler `fibo_t` jusqu'à ce que `n` = 0. Puis elle va additionner et permuter `a` et `b`_.

=== Les tours de Hanoï
#figure(caption: [Tours de Hanoï])[
  #image("/assets/image-1.png", height: 200pt)
]
On peut proposer la solution récursive :

```ocaml
let mouvement de vers=
  print_string("Deplace un disque de la tige "^de^" a la tige "^vers);
  print_newline ();;

let rec hanoi depart milieu arrivee n=
  if n>0 then begin
    hanoi depart arrivee milieu (n-1);
    mouvement depart arrivee;
    hanoi milieu depart arrivee (n-1);
  end;;
```

$arrow$ Cette fonction est difficile à rendre récursive terminale.

=== Moyenne arithmético-géométrique

Soit $(a, b) in RR_+$. On définit $(u_n)$ et $(v_n)$ dans $RR^NN$ telles que :
$
  cases(
    u_(n+1) & = sqrt(u_n v_n),
    v_(n+1) & = (u_n+v_n)/2
  )
$

Avec :
$
  cases(
    u_0 & = a,
    v_0 & = b
  )
$

Ces deux suites sont adjacentes et convergent vers le réel qu'on notera $M(a, b)$
#rk[
  Démonstration (optionnelle)

  On a pour tout $n in NN$ :
  $
    u_(n+1) - v_(n+1) & = sqrt(u_n v_n) - (u_n+v_n)/2 \
                      & = - ((sqrt(u_n))^2 - 2sqrt(u_n v_n) + (sqrt(v_n))^2)/2 \
                      & = - ((sqrt(u_n) - sqrt(v_n))^2)/2 >= 0 \
           "donc" u_n & >=v_n
  $

  On peut s'en servir pour réinjecter $(u_n)$ dans la définition de $v_n$ :
  $
    v_(n+1) <= (cancel(2) v_n)/cancel(2), "  donc" (v_n) "est décroissante"
  $
  De même pour la définition de $(u_n)$ :
  $
    u_(n+1) >= sqrt(u_n) sqrt(u_n) = u_n, "  donc" (u_n) "est croissante"
  $
  On cherche maintenant la limite de $u_n - v_n$.
  $
    u_(n+1) - v_(n+1) <= u_n - v_(n+1) = (v_n-u_n)/2
  $
  On voit qu'en posant $w_n = u_n - v_n$ on a $0 <= w_(n+1) <= w_n/2$ donc par récurrence immédiate $w_n = u_n-v_n -> 0$
  #rect[
    Donc par théorème des suites adjacentes les suites $u_n$ et $v_n$ convergent vers une même limite.
  ]
]

Voici une implémentation de la moyenne arithmético-géométrique :

```ocaml
let rec u a b n =
  if n=0 then a
  else sqrt(u a b (n-1)*.v a b (n-1))
and v a b n =
  if n=0 then b
  else (u a b (n-1)+.v a b (n-1))/.2.
```


Et voici une version récursive terminale (ici la fonction renvoie $u_n$, mais il suffit de changer `a` en `b` pour avoir $v_n$) :

```ocaml
let rec u a b n =
  if n=0 then a (*ou b si on veut faire v_n*)
  else u (sqrt(a*.b)) ((a+.b)/.2.) (n-1)
```


== Fractales

=== La cible
#align(center)[
  #image("/assets/image-24.png", height: 100pt)
]

Voici une implémentation en OCaml qui dessine un cercle (on a ici deux fonctions récursives imbriquées) :


```ocaml
let rec cible_blanche x y r n =
  if n>0 then begin
    set_color white;
    fill_circle x y (n*r);
    cible_noire x y r (n-1)
  end
and
cible_noire x y r n =
  if n>0 then begin
    set_color black;
    fill_circle x y (n*r);
    cible_blanche x y r (n-1)
  end

let cible x y r n =
  if n mod 2 = 0 then
    cible_blanche x y r n
  else
    cible_noire x y r n;
  draw_circle x y (n*r)
```

=== Le flocon de Koch
#align(center)[
  #image("/assets/image-25.png")
]
On peut proposer l'implémentation suivante :

```ocaml
let rnd x = int_of_float(x+.0.5) and foi = float_of_int

let rec side x y z t n =
  if n=0 then lineto (rnd z) (rnd t)
  else begin
    let a=(2.*.x+.z)/.3. and b=(2.*.y+.t)/.3.
    and c=(x+.2.*.z)/.3. and d=(y+.2.*.t)/.3. in
    let e=(a+.c+.sqrt(3.)*.(b-.d))/.2.
    and f=(b+.d+.sqrt(3.)*.(c-.a))/.2. in
    side x y a b (n-1);side a b e f (n-1);
    side e f c d (n-1);side c d z t (n-1)
  end

let koch a b c d n =
  let a'=foi a and b'=foi b
  and c'=foi c and d'=foi d in
  let e'=(a'+.c'+.sqrt(3.)*.(b'-.d'))/.2.
  and f'=(b'+.d'+.sqrt(3.)*.(c'-.a'))/.2. in
  moveto a b;side a' b' e' f' n;
  side e' f' c' d' n;side c' d' a' b' n;;
```

=== Courbe du dragon

#align(center)[
  #image("/assets/image-26.png", height: 150pt)
]


```ocaml
let rec dragon x y z t n =
  if n=1 then begin
    moveto x y;
    lineto z t
  end
  else
    let u=(x+z+t-y)/2 and v=(x+y+t-z)/2 in
    begin
    dragon x y u v (n-1);
    dragon z t u v (n-1)
    end
```


== Filtrage

Un filtrage est en quelque sorte un `switch` amélioré.

Il existe deux manières de faire un filtrage en OCaml :
- On peut utiliser `function` (cela va créer une fonction anonyme).
- On peut utiliser `match` (cela ne va pas créer de fonction).

*Utilisation de `function`* :

```ocaml
let rec factorielle = function
  | 0 -> 1
  | n -> n * factorielle (n-1)
```


#rk[
  la syntaxe avec `function` ne permet d'avoir que 1 paramètre, si on en veut plusieurs, il faut utiliser un `match`.
]

*Utilisation de `match`* :

```ocaml
let rec factorielle n = match n with 
| 0 -> 1
| n -> n* factorielle (n-1) (*remarque : ici on créer une "nouvelle variable" n qui remplace le paramètre n.*)
```


#attention[
  pour que un programme soit correct, il faut que dans le filtrage :
  - Les motifs doivent être de *même type*, idem pour les résultats.
  - Les variables apparaissant dans un même motif doivent être *différentes*.
  - *Tous* les cas doivent être couverts.
]

== Nombre de Catalan

On définit le nombre de Catalan comme suit :
$
  cases(
    c_0 = 1,
    c_(n+1) = sum_(k=0)^n c_k c_(n-k)
  )
$

On peut donc l'implémenter en OCaml en traduisant la relation de récurrence :


```ocaml
let rec c n =
  if n=0 then 1
  else let rec sum p = 
    if p=n then 0
    else c p * c (n-1-p) + sum (p+1)
  in sum 0
```


#rk[
  Ce nombre correspond aux nombres d'arbres possibles à $n$ nœuds.

  En effet, si on suppose qu'on connait le nombre d'arbres pour $p<=n$, On a donc pour tout $p<=n$ la représentation de l'arbre à $n+1$ nœuds suivant:
  #align(center)[
    #image("/assets/catalan.drawio.svg")
  ]
  On voit qu'on peut former, pour chaque valeur de $p$, $c_p times c_(n-p)$ arbres différent. Il ne nous reste plus qu'à sommer pour avoir toutes les possibilités, i.e. :
  $
    c_(n+1) = sum_(p=0)^n c_p c_(n-p)
  $
]

== Passage d'une fonction récursive en itérative

_On a vu comment passer d'une fonction récursive terminale en fonction itérative en cours d'algorithmique et inversement_.

#rk[
  *Extrait du cours d'algorithmes* : \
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
]

Si on veut passer d'une fonction récursive quelconque en itérative, il faut mimer le comportement du processeur en utilisant une pile.

= Listes
== Définition
On définit une liste en OCaml de manière inductive :
$
  cases(
    "[ ] est la liste vide.",
    "Si q est une liste de type 'a et t de type 'a, alors t::q est aussi une liste."
  )
$
== Polymorphisme
#def(
  "Liste polymorphe",
)[Une liste est dite *polymorphe*, c'est-à-dire qu'elle peut prendre des éléments de n'importe quel type (tant que les éléments ont le même type entre eux !)]

#def("Fonction monomorphe")[On dit pour une fonction qu'elle est *monomorphe* si elle est entièrement typée, exemple :

  ```ocaml
  let successeur n = n+1;;
  val successeur : int -> int = <fun>
  ```


  Sinon, elle est dite *polymorphe*, on peut donc l'utiliser avec n'importe quoi en paramètre. Exemple, la fonction Identité :

  ```ocaml
  let id n = n;;
  val id : 'a -> 'a = <fun>
  ```

  Ou encore avec la composition de fonctions :

  ```ocaml
  let o f g = function x -> f(g x);;
  val o : ('a -> 'b) -> ('c -> 'a) -> 'c -> 'b = <fun>
  ```
]

== Accès aux éléments d'une liste
_Pour récupérer un élément dans une liste OCaml, cela est un peu plus fastidieux que pour un tableau, où les éléments seraient placés de manière consécutive dans la mémoire. Dans une liste, chaque élément contient une valeur et l'emplacement de la prochaine cases, sauf si c'est la dernière case. Ainsi, si on veut récupérer la $i$-ème valeur on doit parcourir le premier élément, puis le deuxième, ... jusqu'à $i$. On a donc une représentation *LIFO* (*L*\ast *I*\n *F*\irst *O*\ut) de nos données dans la mémoire (La seule valeur qu'on peut ajouter ou récupérer est la première valeur)._

On dispose donc d'une fonction `List.hd` pour récupérer la première valeur et `List.tl` pour récupérer la sous-liste commençant à la deuxième valeur.

La façon la plus idiomatique de récupérer la $i^e$ valeur dans une liste en OCaml se fait avec une fonction récursive et un filtrage (le match).


```ocaml
let rec get l i = match l with
  | [] -> failwith "error"
  | t::q -> if i = 0 then t else get q (i-1)
```


Qu'on appelle ensuite :

```ocaml
print_int (get [1;2;3] 2);
```


#rk[
  Cette fonction est de complexité $O(n)$ avec $n$ la taille de la liste alors que sur celle d'un tableau, cette complexité serait de $O(1)$. Cette façon de représenter les données n'est donc pas très efficace pour accéder aux valeurs.
]

== Fonctions usuelles sur les listes
On peut calculer de manière récursive la taille d'une liste, qui existe déjà sous le nom de `List.length`

```ocaml
let rec length = function [] -> 0
  | a::q -> 1+length q;;
```


On peut également concaténer des listes :

```ocaml
let rec append l1 l2 = match l1 with
  | [] -> l2
  | a::q -> a::append q l2;;
```


Cette fonction existe aussi comme opérateur *infixe* entre deux listes `@` (exemple `l1 @ l2`).

On peut également retourner une liste (inverser son sens) :

```ocaml
let rec rev = function
  | [] -> []
  | a::q -> rev q @ [a];;
```


== Problème de Flavius Josèphe

On considère le problème suivant :
_$n$ personnes sont en cercle. La personne 1 tue la personne à sa gauche avec un couteau et le passe à son nouveau voisin de gauche. Ainsi de suite jusqu'à ce qu'il ne reste qu'un survivant._ Quel est le numéro du survivant ?
#figure(caption: [Flavius Josèphe])[
  #image("/assets/image-33.png", height: 150pt)
]

On commence par créer le cercle avec la fonction suivante :

```ocaml
let rec cercle = function 0 -> []
  | n -> cercle (n-1) @ [n];;

cercle 10;;
```


Et on élimine une personne sur 2 :


```ocaml
let rec un_sur_deux = function [] -> []
  | [a] -> [a]
  | a::b::q -> a::un_sur_deux q;;
```

Et on itère ensuite cet appel :

```ocaml
let rec itere = function [] -> failwith "itere"
  | [a] -> a (* le survivant *)
  | l -> itere (un_sur_deux l);;

let josephe n = itere (cercle n)
```


$arrow.hook$ *ÇA NE MARCHE PAS !!*

En fait cette version ne prend pas en compte le côté "circulaire" du problème. On peut remplacer tout par cette fonction :


```ocaml
let rec flav = function [] -> failwith "flav"
  | [a] -> a
  | a::b::q -> flav (q@[a]);;
```


== Le jeu 2048

On commence par modéliser la grille de 2048 comme une liste de listes :


```ocaml
let monjeu = [[0;2;2;1];
              [2;2;0;0];
              [1;1;1;1];
              [1;0;1;1]];;
```


On peut commencer par implémenter le déplacement à gauche, qui est plus simple que les autres, étant donné que l'on agit sur les lignes, et que ces dernières sont stockées directement sous forme de liste dans la modélisation. Ici notre fonction `left` prend en paramètre la `queue` (qui correspond à la partie à droite des lignes) et la ligne à traiter. On itère ensuite cette fonction avec un `List.map` dans la fonction `gauche`.


```ocaml
let rec left queue = function
  [] -> queue (*On a rien besoin de bouger*)
  | [a] -> a::queue (*On garde notre élément, on a un seul élément sur la ligne*)
  | 0::q -> left (0::queue) q (*On déplace le 0 à la fin*)
  | a::0::q -> left (0::queue) (a::q) (*On place le 0 à la fin et on garde le a*)
  | a::b::q -> if a=b then (a+a)::left (0::queue) q (*On merge deux valeurs*)
               else a::left queue (b::q);; (*On touche pas*)

let gauche table = map (left []) table;; (*On applique "left" sur toutes les lignes de la table*)
```


Ensuite, pour faire les déplacements dans les autres directions, on essaie de se ramener au cas simple qu'on vient d'implémenter. On va donc transposer, pour transformer les lignes en colonnes (et donc faire les opérations sur les colonnes), et renverser le sens des lignes (pour pouvoir faire droite/bas).

On peut donc définir `transposer` et `miroir` :


```ocaml
let rec transpo table = 
  if mem [] table then []
  else (map hd table)::transpo (map tl table);;

let miroir table = map rev table;;
```


On peut se servir pour réutiliser notre fonction `gauche`, en modifiant avant et après la matrice pour se ramener au cas `gauche`. Cela fonctionne comme une conjugaison entre matrices en algèbre linéaire.


```ocaml
let droite table = miroir(gauche(miroir table));;
let haut table = transpo(gauche(transpo table));;
let bas table = transpo(miroir(gauche(miroir(transpo table))));;
```


= Algorithmes sur les listes

== Recherche d'un élément

Si l'on souhaite savoir si un élément est dans une liste, on n'a pas le choix, on est obligé de parcourir toute la liste (On peut tout de même s'arrêter si on a trouvé). Une implémentation idiomatique d'une telle fonction serait :


```ocaml
let rec recherche e = function [] -> false
  | a::q -> (e=a) || recherche e q;;
```


#rk[
  l'évaluation des expressions booléennes en Ocaml est paresseuse. Si, dans un OU, l'expression de gauche est évaluée à `true`, alors on sait que le résultat vaut `true` et on n'a pas besoin d'évaluer l'expression de droite.
]

#attention[même si cette liste est triée, il n'est pas intéressant d'utiliser une méthode dichotomique. Cela reste toutefois plus intéressant, car dès qu'on arrive à une valeur trop petite / trop grande, on peut s'arrêter.]

Exemple d'implémentation sur une liste triée (ici par ordre croissant) :


```ocaml
let rec recherche_opt e = function [] -> false
  | a::q -> if e=a then true
            else if e<a then false
            else recherche_opt e q;;
```

== Recherche du minimum

Ici, on est également obligés de parcourir toute la liste. Voici une implémentation :


```ocaml
let rec min = function [] -> failwith "min"
  | [a] -> a
  | a::q -> let m=min q in (*On n'appelle qu'une fois min q*)
            if a<=m then a else m;;
```


On peut rendre cette fonction récursive terminale en ajoutant en paramètre le minimum.


```ocaml
let rec min_term m = function [] -> m
  | a::q -> if m<=a then min_term m q
                    else min_term a q;;
```

Et on le met dans une autre fonction pour rendre la fonction plus propre :


```ocaml
let min_t = function [] -> failwith "min_t"
  | a::q -> min_term a q;;
```


On peut également proposer une troisième implémentation qui déplace le minimum vers la fin de la queue :


```ocaml
let rec min3 = function [] -> failwith "min3"
  | [a] -> a
  | a::b::q -> if a<b then min3(a::q)
                      else min3(b::q);;
```


== Les n-uplets ou tuples

Les tuples sont des produits cartésiens. On peut aussi les voir comme une collection immuable d'éléments de taille finie. Les types au sein d'un même tuple peuvent être différents.

L'équivalent en OCaml de $ZZ times RR$ serait `int * float`, et de $RR^3 = RR times RR times RR$ : `float * float * float`.

Exemple :

```ocaml
# (1,2);;
- : int * int = (1, 2)
```

On peut également se passer des parenthèses :

```ocaml
1,2;;
- : int * int = (1, 2)
```


D'autres exemples :

```ocaml
# (true,3);;
  - : bool * int = (true, 3)
  # (1,2,"bonjour",3,'a');;
  - : int*int*string*int*char = (1,2,"bonjour",3,'a')
```


== Curryfication / Décurryfication

#def(
  "Curryfication",
)[La notation *curryfiée* de paramètre d'une fonction correspond à l'utilisation de paramètres qu'on a vu jusqu'à maintenant.]

Exemple :

```ocaml
let add x y=x+y
```


La version *décurryfiée* correspond à l'envoi d'un tuple en unique paramètre. Elle est standard en mathématiques.

Exemple :

```ocaml
let addition (x,y)=x+y;;
```

#rk[
  l'avantage de la version curryfiée réside dans la possibilité d'effectuer une application partielle : on peut appliquer qu'une partie des arguments et on aura une nouvelle fonction qui a les arguments qu'on lui a donnés.

  Exemple :

  ```ocaml
  # let plus1 = add 1;;
  val plus1 : int -> int = <fun>
  # plus1 4;;
  - : int = 5
  ```
]


== Recherche du minimum et de son indice

Ici, on va donc pouvoir se servir d'un couple comme valeur à renvoyer.


```ocaml
let rec min_pos = function [] -> failwith "min_pos"
  | [a] -> (a,1)
  | a::q -> let (m,p)=min_pos q in
            if a<=m then (a,1)
                    else (m,p+1);;
```


== Tris et complexité

=== Bogo tri

Le *bogo tri* (_ou bogo sort_) consiste juste à placer tous les éléments du résultat au pif, jusqu'à ce qu'on obtienne une liste triée.

$->$ C'est pas du tout optimisé (de complexité $n! tilde_(+infinity) (n/e)^n sqrt(2 pi n)$), voire ne termine pas !

=== Tri à bulle

Le *tri à bulle* (_ou bubble sort_) consiste à parcourir la liste en échangeant deux éléments consécutifs s'ils ne sont pas dans l'ordre. On itère jusqu'à ce que le parcours se fasse sans échange.

Implémentation :

```ocaml
let rec parcours = function [] -> [],false
  | [a] -> [a],false
  | a::b::q -> if a>b then
               let (u,v)=parcours (a::q) in
                  (b::u,true)
               else let (u,v)=parcours (b::q) in
                  (a::u,v);;

(*On itère le parcours*)
let rec tri_bulle l =
  let (u,v)=parcours l in
  if v then tri_bulle u 
            else l;;


```


$->$ *Complexité* : Dans le pire cas, lorsque la liste est triée par ordre décroissant, on aura :
$
  underbrace((n-1) + (n-1) + ... + (n-1), (n-1) "fois") = (n-1)^2
$

On a donc une complexité de $O(n^2)$ (complexité polynomiale)

=== Tri par insertion

Le principe du *tri par insertion* est de séparer la liste en une partie triée, et une partie non triée. On déplace un élément de la partie non triée dans la partie triée, en faisant attention à ce que cette dernière reste triée.

Insertion :

```ocaml
let rec insere e = function [] -> [e]
  | a::q -> if e<=a then e::a::q
                    else a::insere e q;;
```


On a donc l'implémentation suivante :

```ocaml
let rec tri_par_insertion = function [] -> []
  | a::q -> insere a (tri_par_insertion q);;
```

$->$ *Complexité* : Dans le pire, lorsque la liste est triée par ordre décroissant, on aura :
$
  1+2+3+...+n = sum_(k=1)^(n-1) k = (n(n-1))/2
$

On a donc une complexité de $O(n^2)$ (complexité polynomiale).

=== Tri par extraction
Le *tri par extraction* (ou tri par sélection) consiste à prendre à chaque fois le minimum de la partie non triée et le placer à la fin de la liste triée.

Extraction :

```ocaml
let rec extrait = function [] -> failwith "extrait"
  | [a] -> a,[]
  | a::q -> let (m,q1)=extrait q in
            if a<=m then (a,q)
                    else (m,a::q1);;
```


On a donc l'implémentation suivante :


```ocaml
let rec tri_par_extraction = function [] -> []
  | l -> let (m,q)=extrait l in
         m::tri_par_extraction q;;
```


$->$ *Complexité* : Trouver le minimum nécessite de parcourir toute la partie non triée. On aura donc toujours la même complexité (complexité constante). On a alors :
$
  (n-1) + (n-2) + ... + 1 = sum_(k=1)^(n-1)k = (n(n-1))/2
$

On a encore une complexité polynomiale en $O(n^2)$

=== Tri rapide
Le *tri rapide* (_ou quicksort_) a le principe suivant : on prend le premier élément de la liste (qu'on appellera "pivot") et on va séparer le reste de la liste en deux sous listes, la première avec tous les éléments strictement inférieurs au pivot et la deuxième avec tous les éléments supérieurs au pivot. On recommence ensuite le procédé récursivement sur les deux sous listes qu'on vient de créer.

On a l'implémentation suivante :

```ml
let rec switch pivot = function [] -> [],[]
  | a::q -> let (l1,l2)=switch pivot q in
  if a<pivot then (a::l1,l2)
  else (l1,a::l2);;

let rec quicksort = function [] -> []
  | a::q -> let (l1,l2)=switch a q in
  (quicksort l1)@(a::quicksort l2);;
```


$->$ *Complexité*. Le tri rapide est un algorithme de type "diviser pour régner". Sa complexité est donc en $O(n log (n))$

#rk[
  *Démonstration* (optionnelle) dans le cas général des algorithmes "diviser pour régner" :

  On note $C(n)$ la complexité de l'algorithme pour une entrée de taille $n$. On a alors la relation suivante :
  $
    C(n) <= 2 C(n/2) + lambda n
  $
  Où le $lambda n$ vient de la complexité linéaire de la division et de la reconstruction. On suppose par la suite que $n=2^i$, $i in NN$. On a alors :
  $
    C(2^i) <= 2 C(2^(i-1)) + lambda 2^i
  $
  En divisant par $2^i$, on obtient :
  $
                                         C(2^i)/(2^i) & <= C(2^(i-1))/(2^(i-1)) + lambda \
                  C(2^i)/(2^i) - C(2^(i-1))/(2^(i-1)) & <= lambda \
    sum_(i=1)^k (C(2^i)/(2^i) - C(2^(i-1))/(2^(i-1))) & <= sum_(i=1)^k lambda \
                                C(2^k)/(2^k) - C(1)/1 & <= k lambda \
                                         C(2^k)/(2^k) & <= k lambda + lambda'
  $

  Donc $C(2^k)/(2^k) = O(k)$, et ainsi $C(2^k) = O(k 2^k)$ et en réinjectant $n$ avec :
  $
    cases(
      n = 2^k,
      log_2(n) = k
    )
  $
  On a alors $C(n)=O(n log(n))$
]

=== Tri fusion

Le *tri fusion* (ou _merge sort_) consiste à scinder la liste de taille $n$ en deux sous listes de taille $n/2$. On trie ensuite récursivement ces deux listes, et on les fusionne (on prend les deux sous listes triées et on s'en sert pour reconstruire la liste triée).

*Implémentation* :

```ml
let rec fusion l1 l2 = match (l1,l2) with
  (l1,[]) -> l1
  | ([],l2) -> l2
  | (a1::q1,a2::q2) -> if a1<=a2 then a1::fusion q1 l2
  else a2::fusion l1 q2;;

let rec scinde = function [] -> [],[]
  | [a] -> [a],[]
  | a::b::q -> let (l1,l2)=scinde q in (a::l1,b::l2);;

let rec tri_par_fusion = function [] -> []
  | [a] -> [a]
  | l -> let (l1,l2)=scinde l in
  fusion (tri_par_fusion l1) (tri_par_fusion l2);;
```



$->$ _Aujourd'hui, on mélange le tri rapide et le tri fusion pour obtenir des tris plus optimaux._

= Types récursifs : les arbres

== Type somme <type>

On peut définir en OCaml des types agissant comme des types *union*, qui ici s'appelle "type somme". Ce sont des types tels qu'*un* objet peut être de *plusieurs* types différents. Ils peuvent aussi être vus comme des *enum* améliorées.

Exemple :


```ml
type couleur = Rouge | Vert | Bleu
```


Les types que peut prendre une instance de couleur s'appellent les *constructeurs* (ici Rouge, Vert, Bleu). Ils doivent impérativement commencer par une *majuscule*.

On peut ensuite effectuer un *filtrage* sur ces éléments.


```ml
let color_of_couleur = function
Rouge -> red
| Vert -> green
| _ -> blue
```

où ici `red`, `green` et `blue` sont des éléments du type `Graphics.color`.

Pour *déclarer* une valeur du type crée, il faut utiliser un des constructeurs.


```ml
let col = Rouge (*col est de type couleur*)
```


Un *constructeur* peut également posséder des *arguments*, ce qui permet de stocker une valeur dans le type. Il suffit de faire `"Constructeur of type"`. Exemple :

```ml
type type_cool = Entier of int | Position of float * float 
```


On pourra donc l'*initialiser* des manières suivantes :

```ml
let a = Entier 4
let b = Position (1.0, 5.0) 
```


*Exemple* avec un type qui peut être soit un entier, soit un flottant :

```ml
type num = Int of int | Float of float

let add_num x y = match (x,y) with
  (Int n,Int p) -> Int (n+p)
  | (Int n, Float u) | (Float u, Int n)
  -> Float (float_of_int n +. u)
  | (Float u, Float v) -> Float (u+.v)
```


On peut également se servir de `type` pour déclarer un *alias*, un peu comme un `typedef`.

*Exemple* :


```ml
type angle=float
```

$arrow.hook$ Ici, on a créé le type `angle` qui est identique au type `float`.

== Types polymorphes

Essayons de faire une structure de donnée comme un arbre, par exemple. On aura :


```ml
type arbre = 
  | Leaf of int
  | Nodes of (arbre list * int)
```

_Ici, on a utilisé un `int` pour stocker une valeur. Mais qu'est-ce qu'il se passe si on veut un nouveau type arbre qui stocke des `float` ? On recrée un nouveau type ? Heureusement, OCaml a une syntaxe pour *généraliser* un type. On pourra utiliser `'a` devant le type et remplacer tous les `int` par `'a`, et on aura un arbre qui peut stocker des valeurs de type quelconque._

On aura alors :

```ml
type 'a arbre = 
  | Leaf of 'a
  | Nodes of (arbre list * 'a)
```


On appelle cela des *types polymorphes* (littéralement "plusieurs formes").

On peut aussi utiliser *plusieurs* types génériques dans un même type somme, en mettant un couple `('a, 'b)` devant le type définit.


```ml
type ('a,'b) double = D1 of 'a | D2 of 'b
```



=== Exemple : le type `Option`.

Un type `Option` peut soit contenir `None`, soit `Some` d'une valeur. Cela peut servir pour une fonction, si jamais elle ne retourne pas de valeur ou elle a une erreur, elle peut renvoyer `None` au lieu d'une valeur.


```ml
type 'a option = None | Some of 'a
```


On peut par exemple s'en servir pour renvoyer un cas spécial de la fonction factorielle, avec une entrée pour laquelle elle n'est pas définie.


```ml
let rec fact n =
  if n<0 then None (* factorielle non définie *)
  else if n=0 then Some 1
  else let Some res = fact (n-1) in (* Warning *)
  Some (n*res)
```


=== Exemple : le type `list`

En OCaml les types sont récursifs par défaut. On peut facilement redéfinir une liste :


```ml
type 'a list = Vide | Cons of 'a*'a list
```


Réimplémenter une fonction pour calculer la longueur se fait *exactement* de la même manière qu'avec le type de base.


```ml
let rec long = function Vide -> 0
  | Cons(a,q) -> 1+long q
```


#rk[
  Une liste peut être vue comme un *arbre unaire*, un arbre qui possède un seul fils à chaque nœud.
]

== Les arbres binaires
=== Définition

#def(
  "Arbre binaire",
)[Un *arbre binaire* est un type récursif dont chaque élément est soit un *nœud* qui contient deux autres nœuds appelés fils, soit un *arbre vide*.]

#align(center)[
  #circle_tree(text-size: 12pt)[
    - 0
      - 1
      - 2
        - 3
        - 4
  ]
]

On peut définir un arbre de *différentes* manière, mais la plus commune est celle avec des feuilles qui correspondent au "bout" de l'arbre (d'où l'appellation "feuille") :

```ml
type ('a,'b) arb=Feuille of 'a
  | Noeud of ('a,'b) arb * 'b * ('a,'b) arb;;
```


Ici, on va plutôt utiliser la définition suivante :

```ml
type 'a arbre=Vide|Noeud of 'a arbre*'a*'a arbre
```


=== Parcours d'arbre

Parcourir un arbre se fait de façon récursive. Il existe plusieurs parcours en profondeur : *préfixe*, *infixe* et *postfixe*. La différence entre ces trois parcours réside dans le moment auquel on traite la valeur de la racine de l'arbre.

- En parcours *préfixe*, on traite d'abord la valeur de la racine, puis on parcourt le fils gauche et le fils droit.

- En parcours *infixe*, on parcourt d'abord le fils gauche, on traite la valeur de la racine, puis on parcourt le fils droit.

- En parcours *postfixe*, on parcourt d'abord le fils gauche et le fils droit, puis on traite la valeur de la racine.

*Exemple* d'un parcourt préfixe où on stocke tous les nœuds dans une liste :


```ml
let rec prefixe = function
  Vide -> []
  | Noeud(g,r,d) -> r::(prefixe g @ prefixe d)
```


Pour le parcours infixe, on aurait :

```ml
let rec infixe = function
  Vide -> []
  | Noeud(g,r,d) -> infixe g @ (r::infixe d)
```


#rk[
  On a utilisé ici l'opérateur `@` qui permet de *concaténer* les listes.
]

On peut également parcourir un graphe en *largeur* (étage par étage).

Pour l'implémenter, on va faire une fonction qui prend en paramètre une *file* des éléments à traiter. On traite à chaque fois le *premier élément*, et on ajoute à la fin de la file *ses deux fils*.

*Implémentation* :

```ml
let rec en_larg = function
  (*on stocke les sous-arbres à parcourir dans liste *)
  [] -> []
  | Vide::q -> en_larg q
  | Noeud(g,r,d)::q -> r::en_larg (q@[g;d]);;
  (* on réinjecte la couche suivante en fin de liste *)

let en_largeur a = en_larg [a]
```


#rk[
  Le mot clé `"rec"` n'est pas réservé au fonctions, il permet également de définir des *variables récursives*, qui se contiennent elles-mêmes.

  *Exemple* :
  ```ml
  let rec arbre_infini = Noeud(arbre_infini,2,arbre_infini)
  ```

  $arrow.hook$ _Il est alors impossible d'en faire un parcours !_
  #rk[
    *Remarque dans la remarque* :
    Un arbre est par définition un graphe *orienté* et *acyclique*. Il s'agit donc ici plus généralement d'un *graphe quelconque*.
  ]
]

=== Fonctions usuelles sur les arbres

==== Somme des éléments
```ocaml
let rec sum = function
  | Leaf f -> f
  | Node(g,r,d) -> r + sum g + sum d
```

==== Recherche d'un élément
```ocaml
let rec seek e = function
  | Leaf f -> e=f
  | Node(g,r,d) -> e=r || seek e g || seek e d
```

== Arbres binaires hétérogènes
On peut également utiliser _plusieurs_ types génériques dans un arbre. On les appelle les *arbres hétérogènes*. Voici un exemple d'implémentation d'un arbre dont le type des *noeuds* et le type des *feuilles* sont *différents*.

```ocaml
type ('a,'b) arb =
  | Feuille of 'a
  | Noeud of ('a,'b) arb * 'b * ('a,'b) arb
```

#exemple[
  On peut s'en servir pour construire des *expressions arithmétiques* :

  ```ocaml
  type expr =
    | Val of int
    | Operation of expr*(int->int->int)*expr
  ```
  $->$ Ici, chaque noeud est une _opération_, donc une _fonction_ qui prend en paramètre *deux entiers* et qui renvoie *un entier*.

  Une initialisation d'un tel type ressemblera à cela :
  ```ocaml
  let expr2 = Operation(Operation(Val 3,(+),Val 2),( * ),
  Operation(Val 6,(-),Val 2));;
  ```
  Ce qui correspondera à l'arbre suivant :
  #align(center)[
    #circle_tree(text-size: 12pt)[
      - $*$
        - $+$
          - 3
          - 2
        - $-$
          - 6
          - 2
    ]

  ]
]

On peut donc l'évaluer comme suit :
```ocaml
let rec evalue = function
  | Val v -> v
  | Operation(g,op,d) -> op (evalue g) (evalue d)
```

== Arbres $n$-aires
On pourrait également implémenter des arbres _ternaires_, _quaternaires_, ... Mais on peut aussi implémenter un arbre avec un nombre *quelconque* de fils, qu'on appelle arbre $n$-aire. Pour se faire, plutôt que de stocker un *couple* ou un *triplet* de noeuds, on va stocker une *liste*. Si jamais cette liste est *vide*, on n'aura qu'à dire que c'est une *feuille*.

On aura donc ceci :
```ocaml
type 'a arbreNaire = Noeud of 'a*('a arbreNaire) list
```
Pour un parcours d'un tel graphe :
```ocaml
let rec parcours = function
  | Noeud(v,[]) -> [v]
  | Noeud(v,a::q) -> parcours a @ parcours(Noeud(v,q));;
```

== Application au calcul propositionnel

On se place dans le système de connecteurs : $C={and, or, not, ->, <->}$

On peut donc définir les formules comme on le ferait formellement _par induction_ :

```ml
type prop = V|F|Var of char
  |Non of prop
  |Ou of prop*prop
  |Et of prop*prop
  |Imp of prop*prop
  |Equiv of prop*prop
```
où `Var` correspond à un caractère représentant la variable.

On peut donc représenter la formule
suivante :
$
  (a -> c) and (b -> c) and (a or b) -> c
$
```ml
let prop2 = Imp(Et(Et(Imp(Var 'a',Var 'c'),Imp(Var 'b',Var 'c')),Ou(Var 'a',Var'b')),Var 'c');;
```

Pour évaluer cette formule, il faut que les variables propositionnelles aient des *valeurs* (dans $BB$). Pour ce faire, on peut les stocker dans un *liste de couple* contenant les *variables* et leur *valeur associée*.

On va maintenant créer une fonction `assoc` qui va permettre à partir d'une *variable* et de *cette liste* de récupérer sa valeur.

```ml
let rec assoc e = function
  | [] -> failwith "assoc"
  | (a,b)::q -> if e=a then b else assoc e q
```

On peut donc évaluer une formule avec la fonction suivante :
```ml
let rec evalue p liste_assoc = match p with
  | V -> true
  | F -> false
  | Var c -> assoc c liste_assoc
  | Non x -> not (evalue x liste_assoc)
  | Ou (x,y) -> (evalue x liste_assoc) || (evalue y liste_assoc)
  | Et (x,y) -> (evalue x liste_assoc) && (evalue y liste_assoc)
  | Imp (x,y) -> evalue (Ou(Non x,y)) liste_assoc
  | Equiv (x,y) -> evalue x liste_assoc = evalue y liste_assoc
```

Maintenant, on aimerait trouver la *liste des variables* à partir d'une formule. Pour ce faire, on va coder la fonction `var` :

```ml
let rec var = function
  | Var c -> [c]
  | Non x -> var x
  | Ou(x,y)|Et(x,y)|Imp(x,y)|Equiv(x,y) -> var x @ var y
  | _ -> []
```

Et maintenant on souhaiterait *supprimer les doublons*, avec la fonction `set_of_list` :

```ml
let rec set_of_list = function
  | [] -> []
  | a::q -> if List.mem a q then set_of_list q
                            else a::set_of_list q
```
On a toutes les fonctions nécessaires pour construire la table de vérité. On peut donc coder une fonction qui dit si une formule est ou non une _tautologie_ (il suffit de vérifier que toutes les lignes de la table sont à `true`).

```ml
let rec tauto p lassoc = function
  | [] -> evalue p lassoc
  | a::q -> tauto p ((a,false)::lassoc) q
&& tauto p ((a,true)::lassoc) q

let tautologie p = tauto p [] (variables p);;
```
On a bien pour l'exemple précédent :
```ml
tautologie prop2;;
- : bool = true
```

On veut maintenant s'intéresser au passage d'une formule *quelconque* à sa *forme normale conjonctive*. On peut procéder en faisant descendre les négations et les conjonctions dans les disjonctions, en utilisant les lois de De Morgan.

On commence par remplacer les implications $a -> b$ par $not a or b$, et les équivalence $a <-> b$ par $(a and b) or (not a and not b)$.

```ml
let rec remplace = function
  | Equiv(p,q) -> let p2=remplace p and q2=remplace q in
                  Ou(Et(p2,q2),Et(Non p2,Non q2))
  | Imp(p,q) -> Ou(Non(remplace p),remplace q)
  | Et(p,q) -> Et(remplace p,remplace q)
  | Ou(p,q) -> Ou(remplace p,remplace q)
  | Non p -> Non (remplace p)
  | p -> p;;
```

On utilise de Morgan pour faire redescendre les négations et on en profite pour utiliser l'équivalence $not not a equiv a$ :

```ml
let rec deMorgan = function
  | Non(Non(p)) -> deMorgan p
  | Non(Ou(p,q)) -> Et(deMorgan(Non p),deMorgan(Non q))
  | Non(Et(p,q)) -> Ou(deMorgan(Non p),deMorgan(Non q))
  | Ou(p,q) -> Ou(deMorgan p,deMorgan q)
  | Et(p,q) -> Et(deMorgan p,deMorgan q)
  | Non(V) -> F
  | Non(F) -> V
  | p -> p;;
```

Enfin, on utilise De Morgan avec la *distributivité* de la *conjonction* par rapport à la *disjonction* pour faire redescendre les conjonctions.

```ml
let rec distrib = function
  | Et(Ou(a,b),c) -> Ou(distrib(Et(a,c)),distrib(Et(b,c)))
  | Et(a,Ou(b,c)) -> Ou(distrib(Et(a,b)),distrib(Et(a,c)))
  | Ou(a,b) -> Ou(distrib a,distrib b)
  | Et(a,b) -> Et(distrib a,distrib b)
  | p -> p;;
  (* on itère pour les cas Et(Et(Ou ou pire *)
  let rec distribue p = let p2 = distrib p in
  if p=p2 then p else distribue p2;;
```

Maintenant, il ne reste plus qu'à imbriquer tout cela dans une fonction qu'on appellera `fnd` :
```ml
let fnd p = distribue(deMorgan(remplace p));;
```
= Programmation modulaire

== Exceptions
_Les exceptions en OCaml sont une manière de gérer les erreurs dans un programme. On pourrait alternativement utiliser `option` ou `result`, mais l'avantage des exceptions est qu'elles permettent de sortir *rapidement* de la fonction en cas d'erreur._

Les exceptions peuvent être définies comme un `type` (@type) (à la différence qu'elles ne peuvent avoir qu'un seul constructeur). Exemple de définition d'une exception (sans paramètre) :
```ml
exception Foo;;
```

et si on souhaite lui ajouter un paramètre (ou plusieurs avec un tuple) :
```ml
exception Foo of string;;
```

Pour utiliser ces exceptions, on utilise le mot clé `raise`.

#exemple[
  ```ml
  let hd = function 
    | [] -> raise(Failure "hd")
    | a::q -> a;;
  ```
]

#rk[
  `failwith "str"` est l'abbréviation de `raise (Failure "str")`.
]

On peut également "rattraper" une exception avec un `try ... with`, qui agira comme un `match with` sur l'exception.

#exemple[
  ```ml
  let listeMonnaie s l= try maMonnai s l with
    | Trouve l2->l2;;
  ```
]
#attention[Si la fonction ne renvoie pas d'erreur, alors le résultat du `try ... with` sera le résultat de la fonction. Ici on aura donc une *liste vide* (le résultat de la fonction)]

#rk[
  On peut également se servir des exceptions même s'il n'y a *pas* d'erreur, de telle sorte à quitter *rapidement* une fonction.

  Cela peut être utile dans l'exemple suivant : _on cherche savoir quelles sont les différentes combinaisons de pièces de monnaie pour arriver à une somme donné_. Par exemple, si on souhaite arriver à 83 avec des pièces de 5 et de 7, une solution serait : 83 = 7 + 7 + 7 + 7 + 5 + 5 + 5 + 5 + 5 + 5 + 5 + 5 + 5 + 5 + 5.

  Voici un programme trouvant toutes les combinaisons possibles :
  ```ml
  let rec monnaie s l = if s<0 then []
    else if s=0 then [[]]
    else match l with
        | [] -> []
        | a::q -> map (function liste -> a::liste)
        (monnaie (s-a) l)
        @(monnaie s q);;
  ```

  $->$ Si on souhaite s'arrêter lorsqu'on trouve juste *une* valeur, l'utilisation d'une exception permet de vider la pile et quitter la fonction de manière performante, sans avoir à calculer toutes les autres valeurs.

  Dans notre cas, on pourra définir une exception `Trouve` dans laquelle on mettra notre résultat, et on stockera la liste dans un accumulateur `l2`.
  ```ml
  exception Trouve of int list;;

  let rec monnaie2 s l l2 =
    if s<0 then []
    else if s=0 then raise (Trouve l2)
    else match l with
        [] -> []
        | a::q -> monnaie2 (s-a) l (a::l2); monnaie2 s q l2;;

  let maMonnai s l = monnaie2 s l [];;

  let listeMonnaie s l= try maMonnai s l with
  | Trouve l2->l2;;
  ```
]

== Chargement de fichiers

On peut charger un fichier dans l'interpréteur en utilisant l'instruction `#use` :

#exemple[
  Dans `factorielle.ml` :
  ```ml
  let rec fact n = if n=0 then 1 else n*(fact (n-1));;
  fact 10;;
  ```
  Et dans l'interpréteur :

  ```ml
  #use "factorielle.ml";;
  val fact : int -> int = <fun>
  - : int = 3628800
  - : unit = ()
  ```
]

#rk[
  Lorsqu'on fait `#use`, le programme n'est *pas compilé*. L'interpréteur exécute le programme *ligne par ligne*.
]

== Compilation en bytecode

Il est possible de compiler en *bytecode* (c'est-à-dire en instructions *élémentaires* mais *indépendantes* de l'architecture de la machine) un fichier `.ml`. Pour ce faire, on utilise le programme `ocamlc` (OCaml Compiler).

#exemple[
  ```sh
  ocamlc -o hello hello.ml
  ```
  $->$ Cela va crée trois fichiers :
  - `hello.cmi` : fichier d'interface compilé.
  - `hello.cmo` : fichier objet (bytecode).
  - `hello` : exécutable (bytecode avec édition de liens (on rajoute tous les code qu'on a besoin, comme les librairies)).

  Pour lancer l'exécutable, on utilise le programme `ocamlrun` :
  ```sh
  ocamlrun hello
  ```
]

== Compilation en code natif
On peut également compiler en code *directement compréhensible* par le processeur (code natif), en utilisant le programme `ocamlopt` (pour OCaml optimisé)

#exemple[
  ```sh
  ocamlopt -o hello hello.ml
  ```
  On aura alors trois fichiers :
  - `hello.cmx` : le fichier objet natif.
  - `hello.o` : le fichier objet C natif.
  - `hello` : l'exécutable natif.
]

== Programmation modulaire & compilation séparée
_L'idée de la programmation modulaire est de *découper* avec une *cohérence logique* son programme pour pouvoir plus facilement le maintenir (meilleure lisibilité, réutilisabilité, mise à jour, abstraction des données)_

On considère en OCaml, qu'un *fichier* est un *module*.

Un module est une suite de définitions :
- de l'espace des noms (*namespace*)
- de valeurs y compris fonctionnelles
- de types
- d'exceptions

#exemple[
  On souhaite définir des nombres *complexes*

  ```ml
  open Random;;
  type complexe = float*float;; (*partie reelle, partie imaginaire*)
  let (zero:complexe)=(0.,0.) and (un:complexe)=(1.,0.) and (i:complexe)=(0.,1.);;
  exception Div_complexe_par_zero;;

  let (++) ((a1,b1):complexe) ((a2,b2):complexe) = ((a1+.a2,b1+.b2):complexe);;
  let (--) ((a1,b1):complexe) ((a2,b2):complexe) = ((a1-.a2,b1-.b2):complexe);;
  let ( ** ) ((a1,b1):complexe) ((a2,b2):complexe) = ((a1*.a2-.b1*.b2,a1*.b2+.a2*.b1):complexe);;
  let (//) ((a1,b1):complexe) ((a2,b2):complexe) =
    if (a2,b2)=zero then raise Div_complexe_par_zero
    else let modcarre = a2*.a2+.b2*.b2 in
      (((a1*.a2+.b1*.b2)/.modcarre,(a2*.b1-.a1*.b2)/.modcarre):complexe);;
  ```

  Il y a plusieurs choses intéressantes à remarquer :
  - On utilise `":complexe"` pour forcer le type des paramètres et des valeurs de retour. (pour ne pas laisser OCaml inférer les types).
  - On utilise les parenthèses pour rendre la notation préfixe.
]

#exemple[
  Voici la suite :
  ```ml
  let modul ((a,b):complexe) = sqrt(a*.a+.b*.b);;
  let conjugue ((a,b):complexe) = ((a,-.b):complexe);;
  let rand_complex x=((float x,float x):complexe);;

  let string_of_complexe ((a,b):complexe) =
    if b=0.0 then string_of_float a
    else if b>0.0 then string_of_float a^"+"^string_of_float b^"i"
                  else string_of_float a^"-"^string_of_float(-.b)^"i";;
  ```

  $arrow.hook$ Ce programme ne contient pas de programme _indépendant_ -- Il s'agit plutôt d'une *librairie*. On va donc le compiler avec le paramètre `-c` pour générer `complexe.cmo` et `complexe.cmi` :
  ```sh
  ocamlc -c complexe.ml
  ```
]

#exemple[
  On peut maintenant l'utiliser dans un interpréteur :
  ```ml
  # #load "complexe.cmo";;
  # zero;;
  Unbound value zero
  # Complexe.zero;;
  - : Complexe.complexe = (0., 0.)
  # open Complexe;;
  # zero;;
  - : Complexe.complexe = (0., 0.)
  ```
  Et maintenant, on peut créer un autre fichier qui celui ci est destiné à être exécuté.

  `main.ml`
  ```ml
  open Complexe;;
  let main()=
    print_string "Entrer un flottant : ";
    let f=read_float() in
    print_string(string_of_complexe(rand_complexe f));
    print_newline();;
  main();;
  ```

  On peut désormais compiler ce deuxième fichier :
  ```sh
  ocamlc -c main.ml
  ```

  Et maintenant on peut assembler les deux fichier pour faire un exécutable :
  ```sh
  ocamlc -o essai complexe.cmo main.cmo
  ```
  Et on peut l'exécuter en faisant :
  ```sh
  ocamlrun ./essai
  ```
]

#rk[
  Il est possible de faire plus court en faisant :
  ```sh
  ocamlc complexe.cmo main.ml
  ```
  Ou encore :
  ```sh
  ocamlc complexe.ml main.ml
  ```
]

== Interface de modules
Une interface correspond à la *spécification* d'un module (comme un fichier _header_ en C).

#exemple[
  ```ml
  type complexe = float*float (*partie reelle, partie imaginaire*)
  val zero : complexe
  val un : complexe
  val i : complexe
  val (++) : complexe -> complexe -> complexe
  val (--) : complexe -> complexe -> complexe
  val ( ** ) : complexe -> complexe -> complexe
  val (//) : complexe -> complexe -> complexe
  val modul : complexe-> float
  val conjugue : complexe -> complexe
  val rand_complexe : float -> complexe
  val string_of_complexe : complexe -> string
  ```
]

Un autre intérêt est qu'on peut choisir quelles définitions vont être inclues et ainsi quelles seront *public/privé*.

$->$ En l'absence d'interface tout est rendu *public*.

#attention[Le `.mli` doit être compilé avant le `.ml` !]
```sh
ocamlc -c complexe.mli
ocamlc -c complexe.ml
```

Il est même possible de *masquer* l'implémentation du type. On aura alors un *type abstrait* (en remplaçant ```ml type complexe = float * float``` par ```ml type complexe```). De cette manière, l'utilisateur ne pourra pas savoir comment le type est implémenté. Cela permet également de pouvoir changer l'implémentation sans modifier le `.mli`.

Si l'on souhaite _redéfinir_ l'affichage d'un type, on peut faire :
```ml
# let pprint b=Format.print_string(string_of_complexe b);;
val pprint : Complexe.complexe -> unit = <fun>
# #install_printer pprint;;
# monComplexe;;
- : Complexe.complexe = 2.+3.i
```

= Flot de contrôle
_Remarque : il n'y aura pas de TD sur ce chapitre. Il s'agit là de choses plus pointues._

== Continuation

_Si jamais ce qu'on doit faire après l'appel récursif est plus complexe qu'une simple opération, on peut en fait représenter tout ce qu'il reste à faire après l'appel récursif par une fonction (qu'on appelle la *continuation de la fonction* : c'est ce qu'il faut continuer à faire *après* l'appel récursif)._

#exemple[
  Sur la fonction `factorielle` :

  ```ml
  let rec fact_c (k:int->int) = function
    | 0 -> k 1
    | n -> fact_c (function next -> k(n*next)) (n-1);;
  ```
]

#rk[

  Ici, la fonction `k` est appliquée une seule fois : quand $n=0$. Le reste du temps, on la compose à droite avec la fonction $x |-> n times x$ où $n$ est le paramètre de la fonction.
]

Qu'on va imbriquer dans une fonction plus propre :

```ml
let factorielle n = fact_c (function n-> n) n;;
```

#rk[

  Ce qu'on fait ici consiste à faire beaucoup de compositions de fonction. Cela fait grossir l'expression, mais elle est stockée dans le *tas* et non dans la *pile*, qui est donc de taille *plus grande*. On n'a donc pas de `stack overflow` !
]

#rk[

  Cette méthode est équivalente à une *récursivité terminale*.
]

=== Application à la récursivité multiple

On dispose d'un arbre de type ```ml Node of tree*int*tree | Nil ```. On souhaite faire le produit des éléments de cet arbre. pour ce faire, on a la fonction suivante en *récursivité multiple* :
```ml
let rec product = function
  | Nil -> 1
  | Node(l,v,r) -> v * product l * product r;;
```

Si on souhaitait transformer cette fonction en *fonction récursive terminale*, on peut singer le comportement de la *pile des appels récursifs* :

```ml
let rec p1 res = function
| [] -> res
| Node(l,v,r)::q -> p1 (v*res) (l::r::q)
| Nil::q -> p1 res q;;
```

On aura la version suivante par *continuation* :

```ml
let rec p_c' (k:int->int) = function
  | Nil -> k 1
  | Node(l,0,r) -> k 0
  | Node(l,v,r) -> p_c' (function lr -> p_c' (function rr -> k (v*lr*rr)) r) l;;
```
Qu'on va imbriquer dans une fonction plus propre :

```ml
let produit a = p_c' (function x -> x) a;;
```

#rk[

  L'arbre est parcouru de manière *préfixe*.
]

== Exceptions (complément)
Dans le cas précédent, si jamais un noeud vaut 0, alors tout le produit vaut 0 et il ne sert à rien de faire tout le produit. On peut donc utiliser une *exception* pour sortir de la fonction.

On aura donc le code suivant :

```ml
exception Null;;

let rec p_e' = function
  | Nil -> 1
  | Node(l,0,r) -> raise Null
  | Node(l,v,r) -> v * p_e' l * p_e' r;;

let p_e a = try p_e' a with
  Null -> 0;;
```

#rk[

  En fait, dans notre cas, on peut le faire _sans_ exception.
  ```ml
  let rec p_o = function
    |Nil -> 1
    | Node(l,0,r) -> 0
    | Node(l,v,r) -> v * p_o l * p_o r;;
  ```
  $->$ Ce n'est pas tout à fait équivalent, car avec une exection, le 0 est remonté sans calcul, ce qui n'est pas le cas de la version sans exception.
]
