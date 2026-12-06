#import "../../../common/template.typ": *

#let arbre1 = barebone_tree[
  - avion
    - brest
    - orly
    - af325
]

#let arbre2 = barebone_tree[
  - ```prolog miaule(felix)```
    - ```prolog chat(felix)```
      - #strike("axiome " + ```prolog chat(felix)```)
      - ```prolog pere(X, felix), chat(X)```
        - #underline(```prolog pere(tim,felix)```)
        - #underline(```prolog chat(tim)```)
]

#let arbre3 = barebone_tree(text-size: 6pt)[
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
#let arbre4 = barebone_tree(min-gap: 2)[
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
#let arbre5 = barebone_tree[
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
#let arbre6 = barebone_tree[
  - ```prolog ancetre(jean,louis)```
    - ```prolog ancetre(X,louis), parent(jean,X)```
      - ```prolog ancetre(Y,louis), parent(X,Y), parent(jean,X)```
        + ...
        - #underline([Boucle infinie])
        - ```prolog parent(X,louis), parent(jean,X)``` (en attente ...)
      - ```prolog parent(jean,louis)``` (en attente ...)
]
#let arbre7 = barebone_tree[
  - ```prolog member(X,[1,2,3]).```
    - Succès X=1
    - ```prolog member(X,[2,3])```
      - Succès X=2
      - ```prolog member(X,[3])```
        - Succès X=3
        - ```prolog member(X,[])```
          - échec
]
#let arbre8 = barebone_tree[
  - ```prolog member(X,[1,2,1]).```
    - Succès X=1
    - ```prolog member(X,[2,1])```
      - Succès X=2
      - ```prolog member(X,[1])```
        - Succès X=1
        - ```prolog member(X,[])```
          - échec
]
#let arbre9 = barebone_tree[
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
#let arbre10 = barebone_tree(text-size: 12pt, min-gap: 1)[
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
#let arbre11 = barebone_tree(text-size: 12pt, min-gap: 1)[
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
