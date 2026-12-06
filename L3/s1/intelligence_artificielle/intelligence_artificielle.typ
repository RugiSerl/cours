#import "../../../common/template.typ": *
#show: template.with(
  auteur: [Raphaël Glet],
  cours: [Intelligence Artificielle],
  semestre: [S1],
  annee: [2026],
)

== Introduction

Le terme d'*intelligence artificielle* est apparu à la conférence _Dartmouth College_ en 1956 avec John McCarthy. Elle se divise alors en 2 catégories :
- IA *symbolique* reposant sur un ensemble de règles de déduction (_systèmes experts_).
- IA *connexioniste* reposant sur les réseaux de neurones.

Elle a connu ces dernières années une forte croissance en raison des facteurs suivants :
- Le réseau internet.
- La croissance exponentielle de la quantité de données.
- La croissance exponentielle de la quantité de calcul.
- La mobilités et développement d’objets connectés.

#def("Apprentissage automatique selon Arthur Samuel")[
  *L’apprentissage automatique* est la discipline donnant aux ordinateurs la capacité d’apprendre sans qu’ils soient explicitement programmés, pour *classifier* ou *prédire*.
]

= Machine Learning
== principes de base

Le _machine learning_ fonctionne en deux étapes :
+ *Apprentissage* : entraînement sur un jeu de données (estimation des paramètres modèle à partir des données d’observations).
+ *Inférence* : application de ce qui a été appris sur un nouveau jeu de données (utilisation du modèle précédemment estimé pour produire des résultats).

Le machine learning permet donc de résoudre plusieurs types de tâches :
- *Regroupement* (avec des méthodes de classification).
- *Prédiction* (avec des méthodes de régression).
- *Détection d’anomalies*.
- *Recommendation* (via du filtrage collaboratif).

On distingue également *plusieurs* types d'apprentissage :
- *Supervisé* (Exemple : reconnaissance d'images)
- *Non-supervisé* (_e.g_ sans étiquetage, comme par exemple pour partitionner des données, voir @partitionnementdonnees)
- *Semi-supervisé* (_e.g_ combine un petit ensemble de données étiquetées (labellisées) avec un grand ensemble de données non étiquetées, voir par exemple @semisupervise)
- *Par renforcement* (par exemple pour la robotique, voir @renforcement)

#figure(
  image("/assets/image-139.png"),
  caption: [Partitionnement de données (Aucun étiquetage nécessaire)],
) <partitionnementdonnees>
#block[
  #table(
    columns: (1fr, 1fr),
    column-gutter: 50pt,
    stroke: none,
    align: center,
    [
      #figure(
        image("/assets/image-140.png", height: 200pt),
        caption: [Apprentissage semi supervisé],
      ) <semisupervise>
    ],
    [
      #figure(
        image("/assets/image-141.png", height: 200pt),
        caption: [Apprentissage par renforcement],
      ) <renforcement>
    ],
  )
]

Il existe plusieurs familles d'algorithmes pour le machine learning :
- *Régression*
- *Clustering* (partition des données, comme dans @partitionnementdonnees)
- *Classification*
#block(breakable: false)[
  Il existe également deux grand types d’approches :
  - *Instance-based learning* : apprentissage à partir d’exemples (études des similarités) \
    $arrow.hook$ _Si on cherchait à entraîner une machine aux échecs, cela correspondrait à la faire regarder plein de matchs d'échecs._
  - *Model-based learning* : Apprentissage à partir d'un modèle mathématique ou algorithmique. On utilise alors le processus de @procmodel \
    $arrow.hook$ _Dans notre exemple des échecs, cela correspondrait à faire un arbre de tous les coups possibles et calculer celui qui est le plus efficace._
]

#figure(
  image("/assets/image-142.png"),
  caption: [Processus de l'approche model-based],
) <procmodel>

On peut également distinguer la régression de la classification :
- La *régression* (@regression) produit un résultat *continue* (on a une fonction dans $RR$ en sortie)
- La *classification* (@classification) produit un résultat *discret* (au sens où il est dénombrable, ici on a un nombre de partitions qui est dans $NN$)

#grid(
  columns: 2,
  [
    #figure(
      image("/assets/image-143.png", height: 200pt),
      caption: [Régression],
    ) <regression>
  ],
  [
    #figure(
      image("/assets/image-145.png"),
      caption: [Classification],
    ) <classification>
  ],
)

== Recherche d’un modèle : régression linéaire

Un *régression linéaire* est une régression qui est avec une fonction linéaire, qu'il faut comprendre ici comme une droite (ou une fonction de la forme : $f(x) = a x + b$). L'objectif va donc être de _minimiser_ les distances entre les points et la droite en jouant sur les coefficients $a$ et $b$ (@reglineraire).

#figure(
  image("/assets/image-146.png", height: 200pt),
  caption: [Régression linéaire],
) <reglineraire>

De manière plus générale, on cherche des valeurs de $(alpha_0, alpha_1, ..., alpha_n)$ dans $RR^(n+1)$ telles que :
$
  hat(y) & = alpha_0 + sum_(k=1)^n alpha_k x_k \
         & = alpha_0 + alpha_1 x_1 + alpha_2 x_2 + ... + alpha_n x_n
$
Où :
- $hat(y)$ est la *valeur prédite*.
- $n$ est le *nombre de variables*. Il correspond à la dimension-1 (si $n=1$, on revient dans le cas de la droite en 2D, si $n=2$, on est dans le cas d'un plan en 3D).
- Les $x_i$ correspondent aux *variables* explicatives de notre équation (un peu comme le $x$ dans $y=a x + b$).
#rk[
  Si on revient à notre droite avec $f(x) = a x + b$, on est dans la situation où $n=1$. On remarque que $hat(y)$ correspond à $f(x)$, $b$ correspond à $alpha_0$ et $a$ correspond à $alpha_1$, on a donc :
  $
    underbrace(hat(y), f(x)) = underbrace(alpha_0, b) + underbrace(alpha_1, a) underbrace(x_1, x)
  $
]

#rk[
  L'équation obtenue décrit un *hyperplan* dans un $RR$-espace vectoriel de dimension $n+1$.
]

L'objectif est donc de faire en sorte de minimiser les distances entre les "vrais" $y$ du jeu de données et les $hat(y)$. Pour ce faire, on peut calculer la *somme des distances* pour chaque point de notre jeu de donnée. Cela veut dire qu'on calcule la différence entre $y$ et $hat(y)$ en valeur absolue, et on somme le tout. On a alors MAE (_Mean Absolute Error_):
$
  "MAE" & = sum_(k=1)^m abs(hat(y)_k-y_k) \
        & = abs(hat(y)_1-y_1) + abs(hat(y)_2-y_2) + ... + abs(hat(y)_m-y_m)
$
Où :
- les $y_k$ correspondent aux ordonnées des points du jeu de donnée.
- les $hat(y)_k$ correspondent à la valeur qu'on obtient avec notre approximation.
- $m$ est le nombre de points dans notre jeu de données.
Pour simplifier les calculs on va mettre au carré plutôt que d'utiliser une valeur absolue. On aura donc le MSE :
$
  "MSE" & = sum_(k=1)^m (hat(y)_k-y_k)^2 \
        & = (hat(y)_1-y_1)^2 + (hat(y)_2-y_2)^2 + ... + (hat(y)_m-y_m)^2
$

$arrow.hook$ Maintenant on va chercher à minimiser cette somme en jouant sur les valeurs des $alpha_i$ de tout à l'heure.

Pour ce faire il existe plusieurs techniques :
- Avec une *solution analytique* (équation normale fournissant le résultat).
- Par *descente de gradient* (approche par itérations successives de la solution optimale).

On va se pencher sur la _descente de gradient_ :

=== Descente de gradient
La *descente de gradient* est une méthode d’optimisation itérative modifiant graduellement les paramètres du modèle pour l’ajuster au jeu de données d’entrainement.

- Initialisation : On commence par initialiser les $alpha_i$ avec des valeurs aléatoires.
- À chaque tour de boucle, on calcule le *gradient* (qu'on peut interpréter comme la pente de la courbe à un endroit) de MSE en fonction des $alpha_i$, Et on va dans la direction opposée de ce dernier (on veut arriver au minimum, donc on descend la pente). Concrètement, on choisit un pas $p$ et on a :
$
  alpha_i_"nouveau" = alpha_i - p times underbrace(gradient(f)(alpha_i), "pente")
$
Où :
- $gradient(f)$ est le gradient de la fonction $f$, donc la pente.
- $p$ est le pas (plus $p$ est grand, plus on arrive vite, mais si $p$ est trop grand, on risque d'osciller (voir @pgrand))
#grid(
  columns: 2,
  [
    #figure(
      image("/assets/image-150.png"),
      caption: [$p$ trop petit (c'est lent)],
    ) <ppetit>
  ],
  [
    #figure(
      image("/assets/image-151.png"),
      caption: [$p$ est trop grand (on oscille)],
    ) <pgrand>
  ],
)

Voici ce que cela donne pour une fonction à deux variable $f(x, y)$ :
#figure(
  image("/assets/image-148.png"),
)
#rk[
  On cherche bien à minimiser la fonction MSE, donc on applique cet algorithme pour "descendre la pente d'une fonction" jusqu'à arriver dans un creux.
]
Et on peut appliquer cet algorithme en $n$ dimensions, on refait la même chose mais cette fois on a $n$ coefficients $alpha_i$, mais le principe est toujours le même.
#rk[
  On fait la recherche ici d'un *minimum local*, il se peut que ce ne soit pas le minimum de notre fonction !
]
== Classification

=== Métriques

Il existe plusieurs méthodes pour mesurer l'efficacité d'une classification. La métrique la plus utilisée est la métrique *accuracy*.
#def("Méthode accuracy")[
  La méthode accuracy est définie comme le nombre d'élements bien classés par rapport au nombre total d'éléments :
  $
    "accuracy"(y,hat(y)) & = 1/N sum_(i=0)^(N-1)delta_(y_i, hat(y_i)) \
                         & = N_"bien classé"/N_"total" \
                         & = ("TP" +"TN")/("TP" + "FP" + "FN" + "TN")
  $
  #set text(size: 11pt)
  avec :
  - TP (_True positive_) : nombre de valeurs qui sont classées dans la catégorie $y$ et dans la prédiction $hat(y)$
  - TN (_True negative_) : nombre de valeurs qui ne sont pas classées dans la catégorie $y$ ni dans la prédiction $hat(y)$
  - FN (_False positive_) : nombre de valeurs qui sont classées dans la prédiction $hat(y)$ mais pas dans la catégorie $y$
  - FN (_False negative_) : nombre de valeurs qui sont classées dans la catégorie $y$ mais pas dans la prédiction $hat(y)$
]

#def([Méthode precision (_prediction positive_)])[
  La méthode précision est définie comme la proportion de toutes les classifications positives du modèle qui sont réellement positives :
  $
    "precision" = "TP"/("TP"+"FP")
  $
]

#def([Méthode recall (_sensibilité_)])[
  La méthode recall est définie comme la proportion de résultats positifs réels qui ont été correctement classés :
  $
    "recall" = "TP"/("TP" + "FN")
  $
]
#def([Méthode F1_score])[
  La méthode F1_score est définie comme la moyenne harmonique entre la précision et le recall :
  $
    F &= 2 times ("precision" times "recall")/("precision" + "recall") \
    &= 2 times ("TP"/("TP" + "FP") times "TP"/("TP" + "FN"))/("TP"/("TP" + "FP")+"TP"/("TP" + "FN")) \
    &= 2 times ("TP"^2/(("TP" + "FP")("TP" + "FN")))/(("TP"(2"TP" + "FP" + "FN"))/(("TP" + "FP")("TP" + "FN"))) \
    &= 2 times ("TP"^cancel(2)/cancel(("TP" + "FP")("TP" + "FN")))/((cancel("TP")(2"TP" + "FP" + "FN"))/cancel(("TP" + "FP")("TP" + "FN"))) \
    &= 2 times "TP"/(2"TP" + "FP" + "FN") \
    &= "TP"/("TP" + ("FP" + "FN")/2)
  $
]

Pour évaluer une classe on avait :
#figure(
  table(
    columns: 2 * (35pt,),
    rows: 2 * (35pt,),
    align: center + horizon,
    "TP", "FN",
    "FP", "TN",
  ),
  caption: [Évaluation d'*une* classe],
)
Mais si on veut évaluer plusieurs classes $c_0,...,c_n$ on peut étendre le tableau (on appelle ça une *matrice de confusion*) :
#figure(
  image("/assets/image-152.png", height: 200pt),
  caption: [Matrice de confusion],
)


#let labels = ("classe " + $c_0$, "classe " + $c_1$, "classe " + $c_2$, "classe " + $c_3$)
#let M = (
  (18, 3, 6, 2),
  (2, 31, 3, 2),
  (1, 0, 16, 1),
  (2, 2, 0, 28),
)
#figure(
  confy(labels, M),
  caption: [Exemple de matrice de confusion],
)

== Arbre de décision



// = Réseaux de neurones
// #block(breakable: false, width: 100%)[
//   On modélise une neurone comme ceci :
//   #figure(
//     diagram({
//       node((0, 0), "", shape: circle, stroke: 0.4pt, radius: 15pt, fill: blue.lighten(75%), name: "n")
//       node((-1, -0.5), $x_1$, name: "1")
//       node((-1, 0.5), $x_1$, name: "2")
//       edge(<1>, <n>, "->", label: $w_1=1.0$, label-size: 7pt, label-side: center)
//       edge(<2>, <n>, "->", label: $w_2=1.0$, label-size: 7pt, label-side: center)
//       edge((0, -0.5), <n>, "->", $T=0.5$, label-side: left, label-size: 7pt)
//       edge(<n>, (1, 0), "->", label: $x_1 "or" x_2$, label-size: 7pt)
//     }),
//     caption: [Neurone formelle]
//   )

// ]
// #figure(caption: [Perceptron multicouche])[
//   #diagram({
//     let n_layers = 3
//     let l_width = 4
//     let x_spacing = 1.4
//     let y_spacing = 0.7
//     for i in range(n_layers) {
//       for j in range(l_width) {
//         node((x_spacing*i, j*y_spacing), $x_#(j+1)^[#(i+1)]$, shape: circle, stroke: 0.4pt, name: str(i*l_width+j))
//       }
//     }
//     for i in range(n_layers - 1) {
//       for j in range(l_width) {
//         for k in range(l_width) {
//           edge(label(str(i*l_width+j)), label(str((i+1)*l_width+k)), "->")
//         }
//       }
//     }
//   })
// ]

