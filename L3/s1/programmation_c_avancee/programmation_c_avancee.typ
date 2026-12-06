#import "../../../common/template.typ": *

#show: template.with(
  annee: "2026",
  auteur: "Raphaël Glet",
  cours: "Programmation C avancée",
  niveau-scolaire: "L3",
  semestre: "S1",
)
#set heading(numbering: "1.")
= Classes d'allocation

== Allocation
#def("Allocation mémoire")[
  Action de réserver une zone mémoire, c'est à dire un intervalle d'adresses mémoire. Toute zone mémoire doit être réservée *avant* utilisation dans un programme.
]

#def("Classe d'allocation")[
  La *classe d'allocation* détermine la visibilité et la durée de vie (ou d'allocation) d'une zone mémoire allouée.
]

#def("Libération")[
  Rendre disponible, pour d'autres objets du programme, une zone mémoire préalablement allouée.
]
== Définition et déclaration

#def("Définition d'une variable")[
  La *définition d'une variable* provoque l'allocation d'une zone mémoire à une variable. La taille de la zone découle du type de la variable à créer.
]

#exemple[
  Voici des exemples de *définition* :
  ```c
  char c='a';
  int i=2, j;
  auto char* p;
  ```
]

#def("Déclaration d'une variable")[
  la *déclaration d'une variable* informe le compilateur du nom et du type de cette variable, qui a été définie ailleurs dans le code.
]

#exemple[
  Voici des exemples de *déclaration* :
  ```c
  extern char c;
  extern double f;
  ```
]

#rk[
  Une variable est *définie* une seule fois dans un programme C, mais peut être *déclarée* plusieurs fois.
]

Pour *définir* une variable en C :
```
[classe d'allocation] type  identificateur [=initialisateur]
                          [,identificateur [=initialisateur]];
```
Et pour *déclarer* :
```
[classe d'allocation] type identificateur [,identificateur];
```

== Types simples et composés

Voici les types *simples* en C :
#align(center)[
  #table(
    columns: 4,
    align: center,
    "", "type", "variable", "constante",
    "entier", ```c int```, ```c int v```, ```c 10```,
    "entier", ```c char```, ```c char v```, ```c 'a'```,
    "flottant", ```c double```, ```c double v```, ```c 10.1```,
    "flottant", ```c float```, ```c float v```, ```c 10.1F```,
  )
]

Et voici les types *composés* :
#align(center)[
  #table(
    columns: 2,
    "pointeurs", ```c type*```,
    "tableau", ```c type[]```,
    "fonction", ```c type()```,
  )
]

== Visibilité

#def("Visibilité")[
  La *visibilité* (_scope_) d'un objet C détermine les portions de code dans lesquelles cet objet peut être référencé et utilisé. Il existe deux type de visibilités en C :
  - *locale* : visibilité de l'objet est limitée aux instructions du bloc où il a été déclaré.
  - *globale* : l'objet est visible dans toutes les parties du programme.
]

#def("Durée de vie")[
  La *durée de vie* d’un objet précise la moment où la zone mémoire préalablement allouée à cet objet, est libérée ; l’objet devient alors inaccessible pour le programme.
]

#def("Durée de vie permanente")[
  Un objet est dit *permanent* s’il est accessible du début à la fin du processus qui exécute un programme C.
]

== Les zones de mémorisation

Chaque processus exécutant un programme C utilise des *zones de mémorisation distincts* selon la classe d’allocation des objets définis. Ces zones sont aussi appelées *segments mémoires*.
#align(center)[
  #table(
    columns: 15%,
    align: center,
    "",
    "pile",
    "mémoire permanente programme",
    "mémoire permanente données",
    "entrepôt à octets"
  )
]

== Allocation des variables
Les allocations des variables suivent cette logique :
#align(center)[
  #barebone_tree(text-size: 12pt)[
    - variable
      - locale
        - registres
          - ```c register```
        - pile
          - ```c auto```
        - permanente
          - ```c static```
      - globale
        - permanente
          - ```c extern```
  ]
]

== Allocations programmées

#def("allocations programmées")[
  Les *allocations programmées* permettent d’allouer une zone mémoire dans l’entrepôt à octets. Cette allocation est explicitement demandée par le programmeur, qui à la responsabilité de gérer la visibilité et la durée de vie de cette zone.
]
#rk[
  Les allocations programmées ne font pas partie du langage C, elles sont réalisées par des fonctions de la bibliothèque standard.
]

#exemple[
  ```c
  void* malloc ( unsigned int ) ; /*allocation*/
  void free ( void * ) ; /*liberation*/
  ```
]

== La classe automatique (```c auto```)
Les *variables automatiques* sont allouées
dynamiquement dans la pile d’exécution du programme avant l’exécution du bloc où elles sont déclarées. Les opérations d’allocation sont produites par le compilateur.

- *Mot clef* : ```c auto``` (optionnel)
- *Visibilité* : à l'intérieur du bloc.
- *Durée de vie* : jusqu’à la sortie du bloc, à partir de sa définition.
- *Initialisation* : les variables automatiques ont une valeur indéterminée sauf initialisation explicite.

== La classe externe (```c extern```)

La *classe externe* est utilisée lorsque les variables sont définies à l’extérieur de toute fonction du programme.

- *Mot clef* : ```c extern``` (pour les déclarations). Pour les définitions, la position extérieure à toute fonction suffit à imposer la classe externe.
- *Visibilité* : globale à partir de la déclaration ou de la définition.
- *Durée de vie* : permanente
- *Initialisation* : les variables non explicitement initialisées possèdent la valeur 0 au début du programme.

La *classe externe* a aussi un intérêt lors de la compilation séparée, permettant d'indiquer qu'un *symbole* (_variable ou fonction_) existe dans un autre fichier.

Prenons un exemple :
#exemple[
  #align(center)[
    #fletcher.diagram(
      node(
        (0, 0),
        [main.c
          ```c
          void tableConversion();



          void main() {
            ...
            tableConversion(...);
            ...
          }
          ```],
        width: 200pt,
        name: <main_code>,
      ),
      node(
        (1, 0),
        [fonctions.c
          ```c
          double conversion(...) {
            ...
          }

          void tableConversion() {
            ...
            d = conversion(...);
            ...
          }
          ```],
        width: 200pt,
        name: <fonctions_code>,
      ),
      node(
        (0, 1.5),
        "main.o",
        shape: rect,
        stroke: 0.4pt,
        name: <main_object>,
      ),
      node(
        (1, 1.5),
        "fonctions.o",
        shape: rect,
        stroke: 0.4pt,
        name: <fonctions_object>,
      ),
      node(
        (0.5, 3),
        "exec",
        shape: rect,
        stroke: 0.4pt,
        name: <exec>,
      ),
      node(
        (0.5, 3.5),
        [édition de liens \ ```sh gcc main.o fonctions.o -o exec```],
      ),
      edge(<main_code>, <main_object>, "->", label: ```sh gcc -c main.c -o main.o```, label-side: center),
      edge(
        <fonctions_code>,
        <fonctions_object>,
        "->",
        label: ```sh gcc -c fonctions.c -o fonctions.o```,
        label-side: center,
      ),
      edge(<main_object>, <exec>, "->", bend: -30deg),
      edge(<fonctions_object>, <exec>, "->", bend: 30deg),
    )
  ]
  $=>$ Ici, le `main.c` ne contient pas la définition de la fonction ```c tableConversion()```, donc pour dire au compilateur lorsqu'il compile le `main.c` que cette fonction existe tout de même, on peut mettre la déclaration de la fonction (qui est alors *externe*). Si jamais on indique que cette fonction existe alors qu'elle n'existe pas, alors on aura une erreur lors de l'édition de liens (`undefined symbol: tableConversion`)
]

#rk[
  #set text(size: 11pt)
  De manière plus usuelle, on utilise un fichier en-tête (_header_) associé à chaque fichier `.c` qui contient toutes ses déclarations.
  #grid(
    columns: (40%, 30%, 30%),
    inset: (x: 5pt),
    [module1.c
      ```c
      #include "declar.h"
      int i=3; /* definition*/

      ...
      ```],
    [module2.c
      ```c
      #include "declar.h"

      ...
      ```],
    [declar.h
      ```c
      extern int i;
      ```],
  )
  La définition de la variable externe $i$ est *unique*. La déclaration doit en revanche être dupliquée dans tous les modules qui composent le programme pour que la compilation soit possible.
]

== Restriction de la visibilité (```c static```)

Le mot clef ```c static``` permet de restreindre la visibilité d’une variable externe dans le reste du programme. Une variable externe _statique_ est visible :
- dans le fichier où elle est définie
- dans la portion de code qui suit sa déclaration ou sa définition hors d’un bloc
- dans les blocs où elle est déclarée

#exemple[
  #set text(size: 9pt)
  #grid(
    columns: (1fr, 1fr),
    inset: (x: 5pt),
    [
      module1.c
      ```c
      void f1() {
        /* i est invisible ici */
      }
      void f2() {
        extern int i; /* declaration de i */
        /* i est visible ici */
      }
      static int i; /* definition */
      int main() {
        /* i est visible ici */
      }
      ```
    ],
    [
      module2.c
      ```c
      extern int i; /* erreur, i est privée */
      int f3() {
      /* i est invisible ici */
      . . .
      }
      ```
    ],
  )

]

== Variables locales permanentes

Les variables locales peuvent être mémorisées dans la zone de mémoire permanente, et non dans la pile d’exécution. Elles conservent alors leur valeur d’une exécution à l’autre du bloc où elles sont déclarées. Ce sont en fait des variables globales dont la visibilité est restreinte à une fonction par le mot clef ```c static```.

- *Visibilité* : à l'intérieur du bloc
- *Durée de vie* : permanente
- *Initialisation* : au début de l’exécution du programme. Bien que sa valeur initiale soit définie dans la zone de déclaration d’un bloc, son initialisation ne se produit pas à chaque exécution du bloc. En l’absence d’une initialisation explicite, une variable statique prend la valeur 0.

= Pointeurs et tableaux à une dimension
== Pointeurs
#def("pointeur")[
  Un *pointeur* est une variable, dont le contenu représente l’_adresse_ d’un objet d’un type donné. Cette adresse désigne (ou pointe) un objet en mémoire principale.
]

#rk[
  - Un pointeur est typé *en fonction du type des objets pointés*.
  - L’allocation de la variable pointeur et l’allocation de la zone mémoire pointée sont *2 opérations distinctes*.
  - Les pointeurs possèdent une arithmétique propre, bien qu’on utilise les mêmes symboles opératoires que pour les opérations sur les réels ou les entiers (les opérateur $+$, $-$ sont surchargés)
]

#attention[
  Toutes les adresses d’objets ne sont pas forcément admises sur toutes les machines.
]

La définition du type de la variable pointeur s’effectue en 2 étapes :
1. on écrit le type des objets qui seront pointés,
2. on ajoute une ```c *``` juste avant l’identificateur pour indiquer qu’il s’agit d’un pointeur.

#exemple[
  on désire définir une variable $p$ de type "pointeur d’objets de type int" :
  ```c
  int * p;
  ```
]

#rk[
  Les espaces autour de ```c *``` ne sont pas significatifs. Ainsi, ces trois définitions sont équivalentes :
  ```c
  int* p;
  ```
  ```c
  int * p;
  ```
  ```c
  int *p;
  ```
  #attention[
    L'étoile est rattaché à la variable à sa droite et non au type. Donc quand on veut définir plusieurs pointeurs $a$ et $b$, il faudra faire :
    ```c
    int *a, *b;
    ```
    (et non ```c int* a, b``` !!!)
  ]
]
== Les opérateurs ```c &``` et ```c *```

#def([Opérateur ```c &```])[
  L'opérateur unaire ```c &``` renvoie l’_adresse de mémorisation_ d’un objet en mémoire principale. Cette adresse peut être affectée à un pointeur d’objet de type comptatible.
  $
    "&" : (#[```c type```]) & --> (#[```c type*```]) \
                          a & --> "Adresse du début d'enregistrement de" a
  $
]
#exemple[
  ```c
  int * p; int x;
  x = 3;
  p = &x ;
  ```
  #fletcher.diagram({
    node((0, 0), ```c &x```, name: "p", shape: rect, stroke: 0.4pt)
    node((0, -0.4), $p$)
    node((1, 0), ```c 3```, name: "x", shape: rect, stroke: 0.4pt)
    node((1, -0.4), $x$)
    edge(<p>, <x>, "->")
  })
]

#def([L'opérateur ```c *```])[
  L’opérateur unaire ```c *``` permet d’accéder aux objets pointés.
  $
    * : (#[```c type```]) & --> (#[```c type*```]) \
                        a & --> "objet pointé par" a
  $
]
#exemple[
  ```c
  int * p; int x, y;
  p = &x;
  *p = 1; /* ecriture dans la variable x */
  y = *p; /* lecture de la valeur de x */
  ```
  #fletcher.diagram({
    node((0, 0), ```c &x```, name: "p", shape: rect, stroke: 0.4pt)
    node((0, -0.4), $p$)
    node((1, 0), ```c 1```, name: "x", shape: rect, stroke: 0.4pt)
    node((1, -1.2), $y$)
    node((1, -0.8), ```c 1```, name: "y", shape: rect, stroke: 0.4pt)
    node((1, -0.4), $x$)
    edge(<p>, <x>, "->")
  })
]
== L'arithmétique des pointeurs

Les opérations arithmétiques sur les pointeurs sont décrites ci-dessous. De nouveau, les types des opérandes conditionnent le choix des opérateurs.

#def([Addition (resp. soustraction) entre un pointeur et un entier])[
  L'addition (resp. soustraction) entre un pointeur et un entier produit le résultat suivant :
  $
    + : (#[```c type*```], #[```c int```]) & --> (#[```c type*```]) \
                                    (a, b) & --> ("avance (resp. recule), par rapport à" a "de" b "objets pointés par" a)
  $
  #fletcher.diagram({
    node((0, 0), table(
      columns: 5,
      "objet", "objet", "objet", "objet", [...],
    ))
    node((-0.5, 1), $a$, name: "a")
    edge(<a>, (-0.5, 0), "->")
    node((0.07, 1), $a+2$, name: "b")
    edge(<b>, (0.07, 0), "->")
  })
]
#def("Soustraction entre deux pointeurs")[
  La soustraction entre deux pointeurs (de même type) produit le résultat suivant :
  $
    - : (#[```c type*```], #[```c type*```]) & --> (#[```c type*```]) \
                                      (a, b) & --> ("nombre d'objets du type pointé qui séparent les pointeurs" a "et" b)
  $
  #fletcher.diagram({
    node((0, 0), table(
      columns: 5,
      "objet", "objet", "objet", "objet", [...],
    ))
    node((-0.5, 1), $p_1$, name: "a")
    edge(<a>, (-0.5, 0), "->")
    node((0.07, 1), $p_2$, name: "b")
    edge(<b>, (0.07, 0), "->")
    node((-0.33, -0.5), "deux objets")
    edge((-0.62, -0.3), (-0.07, -0.3), "<->")
  })
]

#rk[
  - Le sens des opérations arithmétiques sur les pointeurs est respecté si elles s’appliquent sur un ensemble d’objets pointés placés continument en mémoire.
  - La similitude des symboles entre les opérations arithmétiques sur les pointeurs et les opérations arithmétiques sur les entiers ne doit pas masquer leur différence de sens.
]

== Intérêt des pointeurs pour renvoyer des valeurs <multireturn>

Une fonction C retourne au plus une variable par l’intermédiaire de l’instruction ```c return```.

$=>$ On peut donc, à l'aide des pointeurs, passer des paramètres par adresse et s'en servir pour stocker le résultat d'une fonction.

#exemple[
  ```c
  void fct2(type_var* pt_var, ...) {
    *pt_var = nouvelle_valeur;
  }
  int fct1(...) {
    type_var var;
    fct2(&var, ...);
  }
  ```
]
== Les constantes nommées

#def("Les variables constantes")[
  Le mot clef ```c const```, lorsque qu’il précède une définition ou une déclaration, indique que l’objet correspondant *ne peut pas être modifié* après sa définition.
]

#exemple[
  ```c
  const int i ;
  /* a peu d’interet : la valeur de i est
  quelconque et ne peut etre modifiée */
  const char plus = '+' ;
  const double PI =3.141592;
  ```
]
== Pointeurs constants et pointeurs de constantes
Il existe plusieurs façon de mélanger pointeur et constante :
- #[```c const type * identificateur;``` : \ Le pointeur est une variable. En revanche, les objets pointés sont constants et ne peuvent être modifiés
  ]
- #[```c type * const identificateur;;``` : \ Le pointeur est une constante, il désignera toujours le même objet en mémoire.
  ]
- #[```c const type * const identificateur;;``` : \ le pointeur et l’objet pointé sont des
    constantes.
  ]

#exemple[
  On se sert surtout des constantes nommées pour gérer des chaines de caractère :
  ```c
  const char* m = "un message constant";
  ```
  La chaîne constante ne peut pas être modifiée, mais le pointeur `m` peut être utilisé pour parcourir la chaîne, ou pour pointer vers d’autres messages constants.
  ```c
  const char* const menu[3] = {
    "premier message",
    "deuxième message",
    "troisième message"
  };
  ```
  Le tableau `menu` contient obligatoirement les adresses de début des différentes messages du menu.
]

Le mot clef ```c const``` est utile pour définir si un objet transmis par adresse sera modifié ou non par une fonction.
#exemple[
  ```c
  char* strcpy(char* s1, const char* s2);
  char s[80];
  strcpy(s, "un message");      // correct
  strcpy("un message", "toto"); // INCORRECT
  ```
]

== Définition des tableaux à une seule dimension
Les tableaux sont principalement utilisés sous 3 formes en langage C :
- les tableaux à une seule dimension, les chaînes de caractères,
- les tableaux de pointeurs multi-dimensionnel,
- les tableaux de tableaux (ou multi-dimensionnel).

On va s'intéresser ici aux tableaux à une seule dimension. Voici la syntaxe :
```c
type identificateur[expressionconstante];
```
Où l'expression constante décrit la taille du tableau (et est connue à la compilation)

La zone mémoire allouée a la taille obtenue par le nombre d’éléments *multiplié par la taille en octet d’un élément*.

Les éléments d’un tableau sont situés à des adresses consécutives en mémoire.

#rk[
  à partir de la version C99 du standard, il est possible de définir des tableaux de classe automatique dont la taille est définie par une variable.
]

Les valeurs initiales des éléments d’un tableau peuvent être définies :
```c
int a[3]={ 1, 2, 3 };
```

#rk[
  - Si le nombre de valeurs fournies est inférieur à la taille du tableau, les derniers éléments sont initialisés à 0.
  - Il est possible d’omettre la taille du tableau si celui-ci est initialisé. Sa taille est alors déterminée par le nombre de valeurs fournies.
  - Les éléments d’un tableau de classe externe sont initialisés à 0 en absence de valeurs explicites.
  - Certains compilateurs ne permettent pas d’initialiser des tableaux de classe automatique.
]

Les valeurs initiales d’une chaîne de caractères peuvent être définies à l’aide d’une chaîne constante.

```c
char msg[50]="un message\n";
char msg[]  ="le compilateur determine la taille";
```

#rk[
  Il faut penser à prévoir un élément pour le caractère de fin de chaîne `\0`. Ainsi, l’initialisation suivante est mauvaise :
  ```c
  char bad[4]="abcd";
  ```
]

#attention[
  les deux déclarations suivantes ne sont pas équivalentes :
  ```c
  const char *m="message\n"; /* pointeur sur une chaine constante */
  const char m[]="message\n"; /* copie de la chaine constante et allocation de memoire pour le tableau */
  ```
]
Une fois le tableau à une seule dimension défini (la zone mémoire est allouée), le compilateur ne se sert plus de sa taille (pas de contrôle d’indice). Lors de la déclaration d’un tableau, la taille peut être omise.
```c
int a[];
extern float b[20];
extern int c[];
```

#def([Opérateur binaire d'indiçage ```c []```])[
  L'opérateur binaire d'indiçage ```c []``` produit le résultat suivant :
  $
    #[`[]`] : (#[```c type[]```], #[```c int```]) & --> (#[```c type[]```]) \
                                           (a, b) & --> ("élément de rang" b "dans le tableau" a)
  $
  Le premier opérande est un identificateur de tableau, le second est un entier.
]

#rk[
  le compilateur n’effectue aucune vérification sur la valeur de l’indice. Le programmeur a la responsabilité de la valeur de l’indice, qui doit être strictement inférieur au nombre d’éléments du tableau (pour un tableau de $n$ éléments, les indices valides sont compris entre 0 et $n-1$).
]

Une variable de type tableau identifie l’adresse de son premier élément.

Utilisé dans une expression, un identificateur de tableau est converti en un pointeur vers son premier élément. Comme les éléments sont stockés à des adresses consécutives, il est possible d’y accéder facilement en utilisant l’arithmétique des pointeurs.

On a donc l'équivalence suivante :
$
  #[```c a[i]```] <=> #[```c *(a+i)```]
$

La conversion automatique d’un identificateur de tableau en pointeur ne crée pas d’objet affectable (on peut voir cette opération comme équivalente à l’expression ```c &a[0]```). Une opération d’affectation ou d’incrémentation n’a donc pas de sens. Ainsi, les expressions suivantes sont interdites :
```c
int a[3];
int* b;
a++; /* interdit */
a=b; /* interdit */
```
Par contre, les expressions suivantes sont valides :
```c
int a[3]; int* p;
p=a; /* a est converti en pointeur de int. L’adresse est affectee a p */
p++; /* avancer le pointeur d’un element */
```

== Passage d’un tableau à une fonction

Un tableau n’est jamais transmis par recopie lors de l’appel à une fonction. Un identificateur de tableau fourni en argument effectif est converti automatiquement en pointeur sur son premier élément.

La déclaration de l’argument formel correspondant peut être écrite sous deux formes :

#grid(
  columns: (50%, 50%),
  ```c
  void f(int t[]) {
    t[i] = a;
    t++; // interdit !
  }
  ```,
  ```c
  void f(int* t) {
    *t = a;
    t++; // pas interdit
  }
  ```,
)
== Allocation programmée (ou dynamique)

#def("Allocation programmée")[
  Une *allocation programmée* est une façon d'allouer la mémoire dont l’allocation, la libération, la taille et le type des zones mémoires sont déterminés lors de l’_exécution_ du programme. Elle est effectuée par l’intermédiaire des fonctions de la bibliothèque standard.
]

#def([Opérateur ```c sizeof```])[
  L'opérateur ```c sizeof``` produit le résultat suivant :
  $
    #[```c sizeof```] : (#[```c type```]) & --> (#[```c unsigned int```]) \
                                        a & --> ("taille, en octets, d'un objet de type" a)
  $
]
#rk[
  ```c sizeof(char)``` est toujours égal à 1.
  La taille des autres types peut varier en fonction de la machine et des compilateurs. L’usage de ```c sizeof``` permet de connaître la taille de tous les objets et d’adapter les traitements en conséquence.
]

=== La fonction ```c malloc```
La fonction `malloc` permet d’allouer une zone mémoire.

```c
# include <stdlib.h>
void* malloc(size_t taille);
```

#rk[
  `size_t` est un type nommé qui dépend du compilateur et du système d’exploitation. Sous Linux, `size_t` est une valeur de type ```c unsigned long int```. La valeur retournée par `malloc` est un pointeur vers le premier octet de la zone qui a été réservée. Le contenu de la zone de mémoire n’est pas initialisé.
]

Pour l’allocation d’un objet de type _t_, on procède en 2 étapes :

1. Définition d’une variable "pointeur de _t_"
2. Réservation d’une zone mémoire de la taille nécessaire pour enregistrer un objet de type _t_ ; le pointeur indique le début de la zone.

#exemple[
  ```c
  t* p;
  p = (t *)malloc(nombreDet * sizeof(t));
  ```
]

=== La fonction `free`
La fonction `free` libère une zone mémoire allouée par programme.

```c
# include <stdlib.h>
void free(void* ptr);
```
`ptr` est un pointeur sur le premier objet enregistré dans la zone mémoire à libérer.
#rk[
  On parle de _fuite mémoire_ lorsque, des zones qui auraient dû être libérées, ne le sont pas.
]

=== Exemples

1. Allocation d’une variable de type ```c int``` :
  ```c
  int* pointeur;
  pointeur = (int *)malloc(sizeof(int));
  ```
2. Allocation d’un tableau de 10 éléments de type ```c double``` :
  ```c
  double* pointeur;
  pointeur = (double *)malloc(10*sizeof(double));
  ```
3. Allocation d’un tableau de 10000 éléments de type ```c char *``` :
  ```c
  char** p;
  p = (char** )malloc(10000*sizeof(char*)) ;
  ```

=== Utilisation de l'allocation programmée

L'allocation programmée est utile :
1. Lorsque la taille d’une variable n’est pas connue au moment de la compilation.
2. Lorsqu’une variable, allouée au sein d’une fonction, doit rester accessible après la fin de celle-ci.

En dehors de ces deux cas, l’usage de l’allocation programmée est sans intérêt, voire néfaste au regard des performances.

= Les types étiquetés

La famille des types étiquetés regroupe :
- les types *structurés* (```c struct```)
- les types d’*union* de variables (```c union```)
- les types *énumérés* (```c enum```)

Ils servent à grouper des informations liées au sein d’une même variable en structurant les données. Cela peut être très pratique pour représenter une *structure de donnée* (ex : arbre, hashtable, ...)

== Définition d'un type étiqueté
La syntaxe d'un ```c struct``` est la suivante (elle est identique pour ```c union```)
```c
struct etiquette {
  type1 nomChamp1;
  type2 nomChamp2;
};
```
#rk[
  Le nombre de champs est quelconque ($>=1$), et les champs peuvent être de n’importe quel type dont la taille est connue.
  #exemple[
    La définition du type :
    ```c
    struct node {
      int data;
      /*ERREUR
      taille inconnue*/
      struct node next;
    };
    ```
    ne va pas fonctionner car il est impossible de connaître la taille de ```c struct node``` (type récursif). Alternativement, on peut utiliser un pointeur (qui est donc de taille connue) :
    ```c
    struct node {
      int data;
      struct node* next;
    };
    ```
  ]
]

== Définition des variables de type étiqueté

Pour instancier une variable de type `etiquette`, on fait :
```c
struct etiquette variable;
```
On peut aussi utiliser la façon raccourcie pour définir le type et la variable en même temps :

```c
struct etiquette {
  type1 nomChamp1;
  type2 nomChamp2;
} variable;
```
== Initialisation des structures
Prenons l'exemple suivant :
```c
struct point {
  int x, y;
}
```
Pour initialiser une instance, on va faire :
```c
struct point p1 = {2, 5};
```
Si on est dans la version C99 ou ultérieure, on peut faire :

```c
struct point p2 = {.x=2, .y=5}
```

== Représentation en mémoire des structures

Plusieurs choses sont à noter concernant le stockage en mémoire des structures :
- Deux variables de même type ont la même taille pour le même compilateur ;
- L’adresse de la structure est la même que celle de son premier champ ;
- Chaque champ est implanté à une adresse compatible avec les contraintes d’alignement de son type.
#grid(
  columns: 2,
  align: horizon,
  column-gutter: 10pt,
  table(
    columns: 6,
    "mémoire", `a`, "xx", `8A`, `54`, [...],
  ),
  ```c
  struct {
    char c;
    short i;
  } s = {'a', 0x8A54};
  ```,
)

== Les unions

Les définitions des variables ```c union``` ont la même forme que celles des structures (le mot clef struct est remplacé par le mot clef ```c union```). Les champs d’une union permettent de considérer une même information selon un typage différent au cours de l’exécution d’un programme.

#exemple[
  ```c
  union mois {
    int numero ;
    char nom[20];
  } date1, date2;
  ```
]

== Initialisation des unions

Une seule expression constante doit être fournie entre accolades. Cette constante doit être du type du premier champ de l’union.

#exemple[
  ```c
  union coordonnees {
    struct {
      int x, y;
    } cartesienne;
    struct {
      double rho, theta;
    } polaire;
  } point = { { 1 , 2 } };
  ```
  ou encore :
  ```c
  union code {
    char c;
    int i;
  } u = { 'a' };
  ```
]

== Représentation en mémoire des unions

- La taille d’une union est la taille du champ le plus grand de l’union ;
- L’adresse de l’union est la même que celle de son premier champ ;
- La contrainte d’alignement de l’union est déterminé par la contrainte la plus forte de ses champs.

== Opérations sur les types étiquettés (```c =```, ```c &``` et ```c sizeof()```)
- ```c =``` : tous les champs de la variable de droite sont recopiés dans les champs de la variable de gauche. Les deux opérandes doivent être de même type.
- ```c &``` : l’adresse de la structure (l’adresse du premier champ) est retournée.
- ```c sizeof()``` : la taille totale en octets nécessaire pour enregistrer le type est retournée.

== Accès aux champs dans une structure

Les accès aux champs : l’opérateur binaire ```c .``` permet de désigner un champ dans une structure. Son opérande de gauche est l’identificateur d’une variable étiquetée, son opérande de droite est l’identificateur du champ auquel on désire accéder.
#exemple[
  ```c
  variable.identificateurChamp
  ```
]

L’opérateur binaire ```c ->``` permet de la même façon de désigner un champ, mais la variable étiquetée est représentée par son adresse en mémoire. On a donc ```c (*a).b``` qui est simplifié en ```c a->b```.
#exemple[
  ```c
  pointeur.identificateurChamp
  ```
]

== Les énumérations de constantes (```c enum```)

Une *énumération de constantes* permet de faire une liste de constantes entières
représentées par des noms symboliques. Elles sont assimilables à des ```c int```, mais elle permettent de donner à un sens à chaque valeur en leur attribuant un nom.

```c
enum etiquette {
  identificateur[=valeur];
  ...
};
```
#exemple[
  ```c
  enum Bool {
    faux,
    vrai
  } test1, test2;
  ```
  Ici un objet de type ```c Bool``` peut soit prendre la valeur `faux`, soit la valeur `true`.
  Autre exemple :
  ```c
  enum Gamme {DO, RE, MI, FA, SOL, LA, SI};
  enum Gamme g;
  if (g==LA) g=MI;
  ```
]

Chaque constante énumérée est _associée à un entier_. Soit ce dernier est *spécifié* (avec un ```c =```), soit il est *implicite* et il sera auto incrémenté.

Par défaut, la première valeur sera associée à 0.

#exemple[
  ```c
  enum Bool {faux, vrai}; //faux=0, vrai=1
  enum Mois {Janvier=31, Fevrier=28};
          // Janvier=31, Fevrier=28
  enum Couleur {jaune=10, vert, bleu, rouge=11};
          // jaune=10, vert=11, bleu=12, rouge=11
  ```
]

== Les champs de bits

Les champs de bits sont utilisés pour décomposer un entier en groupes de bits accessibles séparéments (un peu comme on ferait avec des _flags_ mais de manière plus lisible). C'est pratique si on cherche à utiliser le moins de place possible pour stocker plusieurs informations. La syntaxe sera alors la suivante :
```c
struct etiquette {
  unsigned int nomChamp : longueur;
  ...
};
```

#exemple[
  Imaginons qu'on a un entier sur 32 bits, on peut utiliser le code suivant pour coder toutes les informations dans cet entier :
  ```c
  struct mot {
    unsigned int statut : 5;
    unsigned int donnees : 20;
    unsigned int z : 1;
    unsigned int mode : 6;
  } controle;
  ...
  if (controle.z == 0 ) ...
  controle.donnees = 0x00056;
  ```
  #image("../../../assets/1.svg")
]

#rk[
  L’implantation effective d’un champs de bit en mémoire est très dépendante du matériel et du compilateur.
]

== Types opaques

Un *type opaque* annonce au compilateur l’existence d’un type étiqueté, mais sans en expliciter le détail (c'est-à-dire le nom des champs). La définition complète du type est effectuée dans un autre fichier. Sur une variable ou argument de ce type, il est interdit :
- De réaliser une opération nécessitant de connaître la taille du type (affectation, allocation)
- D’accéder à son contenu
#exemple[
  ```c
  struct point ; // type opaque
  struct point *p1, *p2;
  ...
  p1=p2; // OK (copie de pointeur)
  *p1=*p2; // interdit (taille du type non connue)
  ```
]

= Les types
== Les types simples
Les entités fondamentales traitées en langage C sont :
- les nombres entiers,
- les nombres réels.
Les circuits d’un calculateur sont conçus pour manipuler ces entités :
- au niveau du *calcul*, par les _unités arithmétiques et logiques_
- au niveau du *stockage*, par les _registres internes du processeur_
- au niveau des *échanges*, par les _bus de largeur adaptée_.

== Les nombres entiers
5 types de données permettent de représenter les nombres entiers :
- le type ```c char``` (caractère),
- le type ```c int``` (entier),
- le type ```c short int``` (entier court),
- le type ```c long int``` (entier long),
- le type ```c long long int``` (entier très long).

Ces 5 types se distinguent par leur *format*, c’est-à-dire par l’intervalle des nombres entiers qu’ils peuvent représenter.

#rk[
  La taille des autres types est toujours un multiple de la _taille du type ```c char```_.
]

=== Le type ```c char``` (charactere)

Le type ```c char``` a le format suivant : c'est la plus petite unité de stockage adéquate pour représenter le code d’un caractère, généralement un octet, soit 8 bits adjacents.

$arrow.hook$ La valeur entière représente un caractère donné, par l’intermédiaire d’une _table de correspondance standardisée_ (le plus souvent le code _ASCII_).

#rk[
  En tant que nombres entiers, les "caractères" peuvent subir des opérations arithmétiques.
]

=== Les types ```c int``` (integer)
Le type ```c int``` est le type du mot "_naturel_" de la machine cible : les opérations et les échanges internes sont optimisés pour les entiers de ce type (_e.g._ 32bits, 64bits, ...). Son format correspond à la _taille du bus de données de la machine_.

=== Les modificateurs ```c unsigned``` et ```c signed```

Le modificateur ```c unsigned``` est utilisé pour indiquer que seuls des entiers *positifs* sont considérés. À l’inverse, le modificateur ```c signed``` (ANSI C) impose une représentation *signée*.

Par défaut, les entiers sont *signés*, à l’exception du type ```c char```. En l’absence du modificateur ```c unsigned``` ou ```c signed```, le type ```c char``` peut être *signé ou non signé*, selon les machines et les compilateurs

=== Les modificateurs de type short et long

Les modificateurs de type précisent le type ```c int``` :
- Le modificateur ```c short``` permet de caractériser un entier "court"
- le modificateur ```c long``` permet de caractériser un entier "long"
- le modificateur ```c long long``` permet de caractériser un entier "très long".

Les formats des entiers courts et longs _dépendent de la machine utilisée_. *Seule l’inégalité suivante est garantie*:

$
  #[```c sizeof(char)```] <= #[```c sizeof(short int)```] <= #[```c sizeof(int)```] <= #[```c sizeof(long int)```] <= #[```c sizeof(long long int)```]
$

On a toutefois des *contraintes de tailles minimales* sur les types :
- un ```c char``` est stocké au minimum sur 8 bits
- un ```c short int``` et un ```c int``` sur 16 bits
- un ```c long int``` sur 32 bits
- un ```c long long int``` sur 64 bits.

== Les nombres "réels"
Un sous-ensemble des nombres réels peut être codé en machine par la notation virgule flottante.

- le type ```c float``` : codé généralement sur 4 octets (32 bits), au moins 7 chiffres décimaux significatifs (1 bit de signe, 23 bits de mantisse, 8 bits d’exposant),
- le type ```c double``` : codé généralement sur 8 octets (64 bits), au moins 10 chiffres décimaux significatifs (1 bit de signe, 52 bits de mantisse, 11 bits d’exposant).
- le type ```c long double``` (C ANSI) : précision supérieure ou égale au type double.

#rk[
  La norme ANSI C garantit uniquement qu’une valeur de type ```c float``` est toujours représentable *sans perte de précision* dans un type ```c double```.
]

== Les constantes numériques
#let special(content) = text(fill: blue, content)
Il existe plusieurs manières de dire au compilateur de quel type est un littéral. Pour les constantes _entières_ :
- de type int par défaut : 0, 1, -10, 1234
- de type long int : 12345678#special[L]
- de type unsigned : 23#special[U]
- en hexadécimal (base 16) : #special[0x]12AF
- en octal (base 8) : #special[0]765

Et pour les constantes _réelles_ :
- de type double par défaut : 123.45, 13e-2
- de type float : 12.4#special[F]
- de type long double : 123.456789#special[L]

Et enfin pour les constantes de type caractère (*rappel* : qui sont des nombres entiers), on note ```c 'c'```

#rk[
  Certains caractères sont représentés par l’intermédiaire de séquences d’échappement :
  - ```c '\n'``` : retour à la ligne
  - ```c '\t'``` : tabulation
  - ```c '\''``` : quote
  - ```c '\"'``` : guillement
  - ```c '\\'``` : backslash
]

== Pointeurs génériques

Un pointeur est spécialisé pour désigner un type d’objet.
Cependant, un pointeur de type ```c void *``` est un pointeur
dit *générique*. Il peut alors pointer *n’importe quel type d’objet*, mais il *ne peut pas être déréférencé* (on ne peut pas lui appliquer l’opérateur ```c *```).

$=>$ Un pointeur générique doit obligatoire être spécialisé par conversion afin de pouvoir accéder à l’objet pointé.

#exemple[
  ```c
  void* p; int i; char c;
  p = &i; // OK
  p = &c; // OK
  *p = 'a'; // erreur
  *(char*)p = 'a'; // OK
  ```
]

== Le modificateur ```c volatile```

#def([Le modificateur ```c volatile```])[
  Le modificateur ```c volatile``` indique qu’une variable peut   potentiellement être modifiée dans un *autre* flot d’exécution que celui où elle est définie/déclarée.
]

#exemple[
  Voici quelques exemples :
  + une routine d’interruption
  + un autre _thread_
  + un périphérique matériel
]

Le modificateur s’applique soit à la variable elle-même, soit à l’objet pointé.
```c
volatile int i; volatile int* p1; int* volatile p2;
```
$=>$ Le modificateur ```c volatile``` interdit au compilateur certaines
optimisations (par exemple conserver la valeur de la variable dans un registre interne du processeur).

== Les types nommés

#def(```c typedef```)[
  Le mot clef ```c typedef``` permet de définir un *synonyme* à la déclaration d’un type. Si une définition est précédée du nom clef ```c typedef```, l’identificateur devient un nom synonyme du type associé.
  ```c
  typedef definition;
  ```
]

#exemple[
  ```c
  typedef int a ;           /* a est un synonyme de int */
  a b ;                     /* b est une variable de type int */
  typedef char tampon[80];  /* tampon est un synonyme de char[80] */
  tampon t1, t2;            /* t1 et t2 sont des tableaux de 80 caracteres */
  ```
]

= Le préprocesseur du langage C

#def("Préprocesseur")[
  Programme standard de transformation d’un texte source à partir de directives incluses dans celui-ci. On s'en sert généralement pour le pré-traitement de codes écrits en langage C, avant la phase de compilation. Voici plusieurs exemples :
  - Substitution de symboles.
  - Inclusion de fichier.
  - Macro-instructions.
  - Portabilité des codes.
]

On peut appeler le préprocesseur de C directement avec `cpp` (C PreProcessor).

#exemple[
  ```sh
  cpp inputfile [outputfile]
  ```
]
== Les commandes
Les commandes en préprocesseur C...
- commencent par un \# (```c #define```, ```c #include```, ```c #if```, ...)
- se termine par un caractère de fin de ligne. Le caractère \\ doit être placé en fin de ligne si la commande préprocesseur est écrite sur plusieurs lignes.
  #exemple[
    ```c
    #define max(a,b)  (a)>(b)? \
                      (a) : \
                      (b)
    ```
  ]
- Par tradition, les symboles définis pour le préprocesseur sont notés en MAJUSCULE dans les codes C.

== Inclusion de fichiers

Pour inclure un fichier, on utilise la directive ```c #include```.
```c
#include "nom_de_fichier"
#include <nom_de_fichier>
```

La directive est remplacée par le contenu d’un fichier. Le fichier est recherché dans une liste de répertoires définis lors de l’appel au préprocesseur (option `-I`), ou dans un répertoire standard (généralement `/usr/include`). Si le nom du fichier est donné entre guillemets, la recherche est de plus effectuée dans le répertoire où se trouve le fichier qui contient l’inclusion.

On peut donc s'en servir pour inclure des bibliothèques standard.
#exemple[
  ```c
  #include <stdlib.h>
  ```
]
Cela permet de mettre dans un header les éléments suivants :
- prototypes des fonctions définies dans d’autres fichiers
- déclaration de variables externes
- types de données (structures, types définis dans le programme)
- définitions de symboles et de macro-instructions

Inversement, on *ne met pas* dans les headers les éléments suivants :
- la définition des variables externes
- les corps de fonctions
- les variables globales ou statiques.

== Subsitution de symboles
Pour remplacer une chaine de caractère par une autre dans notre programme C, on utilise la directive ```c #define```.
```c
#define symbole chaine
#undef  symbole
```
Le symbole est alors remplacé à chacune de ces occurrences dans le texte qui suit sa déclaration.

#exemple[
  ```c
  #define VRAI 1
  #define PHRASE plusieurs mots sans commentaires
  ```
]
La portée d'une subsitution est la suivante :
- jusqu’à la fin du fichier
- jusqu’à une directive ```c #undef```
- à l’extérieur des chaînes constantes (on ne peut pas remplacer du texte qui est entre deux guillemets)

On peut également utiliser un symbole de subsitution dans un autre :
```c
# define VRAI 1
# define FOREVER while ( VRAI )
/* pour toujours et a jamais */
```

== Macro-instructions

Il est possible de paramétrer une substitution de symboles pour faire un peu comme une fonction :
```c
#define symbole(a1, a2, ...) chaine
```
Le symbole est alors substitué dans le texte par la chaîne associée dans laquelle les arguments formels $a_1, a_2, ...$ sont remplacés par les arguments effectifs qui paramètrent l’appel au symbole.

#exemple[
  ```c
  #define reste(a1, a2) a1 % a2
  ```
  ```c reste(x,3)``` sera substitué par ```c x % 3```.
]
Les substitutions éventuellement définies ne s’appliquent pas sur les arguments effectifs d’une macro-instruction.

#rk[
  Il est recommandé d’entourer de *parenthèses* les arguments formels dans la chaîne substituée.
  #exemple[
    ```c
    #define carre(a) ( ( a ) * ( a ) )
    #define carreBof(a) ( a * a )
    ```
    Ici ```c y=carreBof(x+1)``` est substitué par ```c y=(x+1 * x+1)```.
  ]
  #attention[
    Il faut également faire attention aux opérateurs à effet de bord intervenant au niveau des arguments effectifs d’une macro-instruction.
    ```c y=carre(x++)``` est substitué par ```c y= (x++) * (x++)```.
  ]
]

== Inclusions conditionnelles
Il est possible de inclure un bout de code de manière conditionnelle en utilisant des ```c #if```

```c
#if expression (ou #ifdef symbole ou #ifndef symbole)
#elif expression (ou #else)
#endif
```
- ```c #if``` teste si une expression numérique constante est différente de ```c 0```. Les entiers de l’expression sont transformés en ```c long int```. Les symboles non définis utilisés dans l’expression sont remplacés par la constante ```c 0L```.
- ```c #ifdef``` et ```c #ifndef``` testent respectivement si un symbole est défini ou non défini.
- ```c #else``` et ```c #elif``` délimitent le début de l’alternative respectivement non gardée ou gardée par une expression constante.
- ```c #endif``` marque la fin du texte à inclure ou exclure.

Voici un exemple d'utilisation :

#exemple[
  Les inclusions conditionnelles sont utilisés pour éviter d’inclure plusieurs fois le même fichier `.h`.

  On peut alors faire :
  ```c
  /* Fichier d’inclusion programme.h */
  #ifndef _PROGRAMME_
  #define _PROGRAMME_
  /* les instructions du fichier */
  #endif
  ```
  - Le fichier `.h` commence par vérifier si un symbole spécial n’a pas été défini. Si c’est le cas, on ne fait rien.
  - Le symbole est construit en ajoutant un `_` avant et après le nom du fichier en majuscules.
]

== Opérateur spéciaux ```c #``` et ```c ##``` dans la définition d’une macro-instruction (C ANSI)

- Opérateur `#` : remplace un argument formel par un argument effectif transformé en chaîne de caractères constante.
  #exemple[
    ```c
    #define str(s) #s
    ```
    Si on fait ```c a=str(une chaine)```, on aura ```c a="une chaine"```
  ]
- opérateur `##` : concatène deux éléments
  #exemple[
    ```c
    #define var(n) var##n
    ```
    Ici, ```c var(1)``` est substitué par `var1`.
  ]

= Les fonctions

#def("Fonction")[
  Les fonctions permettent de *structurer* les programmes :
  - En délimitant et groupant les instructions associées à une action particulière du programme.
  - En définissant un espace de visibilité pour les variables intermédiaires utilisées pour une action particulière,
  - En définissant un interface d’appel qui précise les données de départ et les résultats retournés
  - En évitant de dupliquer des portions de code identique.
]

#rk[
  La distinction syntaxique entre procédure et fonction n’existe pas en langage C
]
== Classe externe

Les fonctions sont toujours des objets de classe externe. Il est *interdit* de définir une fonction *locale à une autre fonction*. Elles sont enregistrées dans le segment de mémoire permanente programme.
- *Visibilité des fonctions* : globale sauf restriction explicite.
- *Durée de vie* : permanente

Tout comme les variables globales, les fonctions sont définies une seule fois dans tout le programme, mais doivent être déclarées dans tous les fichiers où elles sont utilisées.

== Restriction de la visibilité
Le mot clef ```c static``` permet de restreindre la visibilité d’une fonction dans le reste du programme. Une fonction statique est visible :
- Dans le fichier où elle est définie.
- Dans la portion de code qui suit sa déclaration ou sa définition hors d’un bloc.
- Dans les blocs où elle est déclarée. (C ANSI).

#grid(
  columns: (1fr, 1fr),
  [
    $1^"er"$ exemple :
    ```c
    static void wells(char *);
    int f1() {
      /* wells est visible ici */
      wells("fonction f1");
    }
    int f2() {
      /* wells est visible ici */
      wells("fonction f2");
    }
    static void wells(char *ch) {
      printf("%s\n",ch);
    }
    int f3() {
      /* wells est visible ici */
      wells("fonction f3");
    }
    ```
  ],
  [
    $2^e$ exemple :
    ```c
    int f1() {
    static void wells(char *);
    /* wells visible ici */
    wells("fct f1");
    }
    int f2() {
    /* wells n’est pas visible ici */
    ...
    }
    static void wells(char *ch) {
    printf("%s\n",ch);
    }
    int f3() {
    /* wells est visible ici */
    wells("fonction f3");
    }
    ```

  ],
)
== Variables visibles dans le corps d’une fonction

Les instructions exécutées dans le bloc qui constitue le corps de la fonction, ont accès :
- aux variables locales définies dans le bloc.
- aux variables de classe externe définies ou déclarées précédemment dans le fichier.
- aux arguments formels de la fonction.
- à tout autre objet accessible par une ou plusieurs indirections à partir d’adresses enregistrées dans les trois types de variables précédemment énumérées.

== Classe d’allocation des arguments formels
- *Classe* : automatique ou registre.
- *Visibilité* : restreinte au corps de la fonction.
- *Durée de vie* : jusqu’à la sortie de la fonction.

#rk[
  - Les arguments formels peuvent être considérés comme des définitions de variables locales à un bloc (le corps de la fonction), et dont la valeur initiale est fixée par les arguments effectifs d’appel à la fonction.
  - Si les arguments formels n’étaient pas alloués dynamiquement en classe automatique, les appels récursifs à la fonction seraient impossibles.
]

== Passage des arguments

Les arguments *effectifs* sont évalués, puis les résultats de leur évaluation sont affectés aux variables qui consistent les arguments *formels* de la fonction.

#rk[
  En C ANSI, si les types des arguments formels ont été déclarés, le compilateur effectue, si nécessaire, une conversion du type des résultats fournis par l’évaluation des arguments effectifs.
]

#attention[
  Dans certains cas, le compilateur ne vérifie pas la cohérence des types des arguments effectifs et formels → attention à ne pas inverser l’ordre des arguments lors de l’appel.
]

Voici une illustration avec une pile :
#image("/assets/image-123.png")

#rk[
  Plusieurs remarques :
  - Les arguments formels disparaissent de la pile à la fin de l’instruction composée qui constitue le corps de la fonction.
  - L’ordre d’empilement des arguments peut varier selon le compilateur.
  - Le passage par la pile est un modèle d’explication qui rend bien compte des règles de durée de vie et de visibilité des arguments formels. Cependant, son implantation sur certaines machines peut ne pas utiliser la pile.
  - L’ordre d’évaluation des arguments d’une fonction *n’est pas défini* dans le langage. Attention aux effets de bord des expressions !
]

== Retour de résultats

Une fonction C ne retourne qu’un seul résultat du type déclaré pour le fonction.
```c
return expression;
```

Si nécessaire, une conversion de type est appliquée au résultat de l’évaluation de `expression`.

Si plusieurs résultats sont produits par une fonction, leur retour sera effectué grace à un parasitage de variables de la fonction appelante. Certains arguments effectifs d’appel de la fonction designent alors les adresses des objets parasités. (voir @multireturn)

== Fonctions à nombre variable d’arguments (fonction variadique)

#def("Fonction variadique")[
  Le nombre d’arguments d'une *fonction variadique* n’est pas fixé lors de la définition, mais lors de l’appel à la fonction. Elle peut donc avoir un *nombre quelconque* d'arguments.
]
#rk[
  Le modèle de passage des arguments par la pile s’adapte facilement à l’implantation de cette fonctionnalité.
]

Voici la syntaxe :
```c
type fonction(type var, ...);
```
#attention[
  Le type et le nom d’*au moins un* argument formel doit être défini (on ne peut pas avoir ```c fonction(...)```).
]

Pour accéder aux arguments dans la fonction, on utilise les "fonctions" définies dans `stdarg.h` :
- `va_list` déclaration d’une variable pour le parcours de la liste d’argument.
- `va_start` initialisation de la variable de parcours de liste.
- `va_arg` obtention d’un paramètre et passage au suivant.
- `va_end` fin du parcours.

#exemple[
  ```c
  int somme(int nbNombre, ...) {
    int somme=0;
    va_list ap;
    va_start(ap, nbNombre);
    while(nbNombre--) somme += va_arg(ap, int);
    va_end(ap);
    return somme;
  }
  ```
]

= Les entrées/sorties de haut niveau (C ANSI)

Les E/S de haut niveau constituent une interface standard avec les E/S de bas niveau, qui sont elles dépendantes du système d’exploitation et de la machine. Elles sont basées sur des flots (stream) $->$ E/S séquentielles.

Les E/S de haut niveau intègrent deux mécanismes distincts :
- le formatage des données.
- la mémorisation des données dans une mémoire intermédiaire ou mémoire tampon (_buffer_ en anglais).

#def("E/S mémorisée/immédiate")[
  On parlera d’E/S *mémorisées* (ou tamponnées) lorsque les données sont stockées dans une *mémoire tampon*, et d’E/S *immédiates* sinon.
]
Les tampons limitent le nombre d’appel au système d’exploitation, et sont adaptés aux périphériques de type disques durs.

#def("Flot")[
  Un flot est une séquence d’informations. Un flot est déclaré de type pointeur de `FILE` (```c FILE *```). La structure `FILE` pointée contient l’ensemble des informations relatives à une E/S en cours (nature de l’E/S, fichier sur laquelle elle porte, mémoire tampon associée, position courante dans le fichier,...)
]

Trois flots sont prédéfinis au démarrage d’un programme :
- *stdin* : en lecture mémorisée sur l’entrée standard
- *stdout* : en écriture mémorisée sur la sortie standard
- *stderr* : en écriture immédiate sur la sortie d’erreurs

== Ouverture d'un fichier
Pour ouvrir un fichier, on utilise la fonction suivante :
```c
#include <stdio.h>
FILE * fopen(const char * filename, const char * type);
```
- `fopen` ouvre le fichier de nom filename et lui associe un flot. Si l’ouverture réussit, `fopen` renvoie un pointeur sur le `FILE` à utiliser.
- `type` est une chaîne de caractères ayant les valeurs suivantes :
  - ```c "r"``` -- ouverture en lecture
  - ```c "w"``` -- troncature ou création en écriture
  - ```c "a"``` -- (ajout) ouverture en écriture à la fin du fichier, ou création en écriture
  - ```c "r+"``` -- ouverture en mise à jour (lecture et écriture)
  - ```c "w+"``` -- troncature ou création en mise à jour
  - ```c "a+"``` -- (ajout) ouverture à la fin du fichier ou création en mise à jour

== Fermeture, mise à jour de l’enregistrement

=== Fermeture
```c
#include <stdio.h>
int fclose(FILE * stream);
```
`fclose` écrit sur le fichier les données tamponnées et ferme le flot. `fclose` est appelé automatiquement sur un ```c exit()```.

=== Mise à jour
```c
#include <stdio.h>
int fflush(FILE * stream);
```
`fflush` force l’écriture sur le fichier des données
tamponnées.

== Lecture et écriture
=== Lecture et écriture de tableaux

```c
#include <stdio.h>
int fread(void * ptr, int size, int nitems, FILE * stream);
```

`fread` lit, dans un bloc pointé par `ptr`, `nitems` items de données à partir du flot pointé par `stream`. Un item est une séquence d’octets de longueur `size`. `fread` renvoie le nombre d’items effectivement lu. `fread` renvoie 0 si un `EOF` est rencontré, -1 si une erreur est rencontrée.

```c
#include <stdio.h>
int fwrite(const void * ptr, int size, int nitems, FILE * stream);
```

`fwrite` écrit `nitems` items de données de longueur `size` à partir du
bloc pointé par `ptr` dans le flot pointé par `stream`. `fwrite` renvoie le
nombre d’items effectivement écrit. `fwrite` renvoie -1 si une erreur est rencontrée.

=== Lecture et écriture de caractères

```c#include <stdio.h>
int fgetc(FILE *stream);
int ungetc(int c, FILE *stream);
char *fgets(char *s, int size, FILE *stream);
```

- `fgetc` obtient un caractère depuis le flot. Le caractère est codé par un ```c int``` pour représenter l’erreur `EOF` (-1) en plus.
- `ungetc` renvoie un caractère précédemment lu dans le flot, en l’ajoutant au tampon du descripteur.
- `fgets` lit une ligne de caractères, délimitée par un ```c '\n'```, dans la limite de `size` caractères. À utiliser systématiquement à la place de la fonction `gets` pour des problèmes de sécurité.

=== Lecture et écriture formatée
`scanf` et `printf` sont des fonctions à nombre variable d’arguments.

```c
#include <stdio.h>
int fscanf(FILE * stream, const char * format, ...);
int fprintf(FILE * stream, const char * format, ...);
```

Le flot est pointé par `stream`. `format` contient des caractères constants et des conversions à effectuer. Les autres arguments sont des adresses de variables pour `fscanf` et des variables pour fprintf.
