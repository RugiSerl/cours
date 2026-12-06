#import "../../../common/template.typ": *
#show: template.with(
  annee: "2025",
  cours: "Langages formels et automates",
  niveau-scolaire: "L2",
  semestre: "s1",
)


= Langages formels
== Définitions
#def("Alphabet")[Ensemble fini non vide dont les éléments sont des symboles]

#def("Mot")[Suite de symboles. On note $epsilon$ le mot vide.]

Soit $A$ un alphabet. On note $A^*$ l'ensemble des mots sur $A$, et $A^+ = A\\{epsilon}$

On note $|m|_l$ le nombre d’occurrences de $l$ dans $m$.

== Opérateur $*$ (concaténation)
*Associatif* mais pas *commutatif*.
Ex: $a b c * d e f = a b c d e f$.

On note $m^n=underbrace(m*m*m*...*m, n" fois")$, en posant $m^0=abs(epsilon)$

En découlent les propriétés suivantes:
- $|m m'| = |m|+|m'|$
- $|m m'|_l = |m|_l+|m'|_l$

== Langages
#def("Langage")[Un *langage* $L$ est une partie de $A^*$ ($L subset A^*$).]

#def("Ensemble des langages")[On note $scr(L)(A) = scr(P)(A)$ l'ensemble des langages sur $A$.]

On note $A^p, p in NN$ l'ensemble des mots de taille $p$.

Donc $A^*=union.big_(p in NN)A^p$.

On appelle $A^*$ le langage plein.

On définit les opérations ensemblistes sur les langages:
$L union L', L inter L', C_(A^*)L = overline(L), L triangle L' = (L\\L') union (L'\\L) = (L union L') \\ (L inter L')$.

== Opérateur $*$ entre langages

#def("Opérateur \".\"")[On définit également l'opérateur "." de la concaténation entre langages.]

$L.L' = {m m' | (m, m') in L times L'}$

On note $L^p = underbrace(L.L...L, p "fois")$
#attention[
  - $L^p eq.not {m^p | m in A}$
  - $L.L'$ n'est pas identifiable à $L times L'$. Preuve: $(a b, a) eq.not (a, b a)$ alors que $a b a = a b a$.
]
Propriétés:
- $L . (M union N) = (L.M) union (L.N)$ (_distributivité à gauche_)
- $(M union N) . L = (M.L) union (N.L)$ (_distributivité à droite_)

On peut également étendre ces propriétés par récurrence pour une union de taille quelconque.

== Fermeture de Kleene
#def(
  "Fermeture de Kleene",
)[On définit la *fermeture de Kleene* sur un langage: $L^* = union.big_(p in NN) L^p$, avec $L^0 = {epsilon}$.]

On peut également voir $L^*$ comme le plus petit ensemble dans $A$ tel que
$
  cases("Il contient tous les éléments de "L, "Il contient" epsilon, "Il est stable par le produit de mots")
$

On note
$
  L^+ = cases(L^* "si" epsilon in L, L^*\\{epsilon} "sinon")
$

== Langages réguliers

On définit les langages régulier par induction:
- cas de base:
  - $emptyset$
  - ${epsilon}$
  - ${l}, forall l in A$
- Règles:
  - stabilité par l'union, la concaténation et l'étoile de Kleene.

#rk[
  $scr(L)(A)$ est non dénombrable mais l'ensemble des langages réguliers ($"reg"(A)$) est dénombrable.
]

#underline[Propriété]: un langage fini est régulier.

= Expressions régulières
#def("Expression régulière")[une *expression régulière* désigne un *langage régulier*.]

On peut la définir par induction comme on le ferait pour un langage régulier.
#rk[
  $mu$ la fonction qui à un langage régulier associe  un une expression régulière est bijective.
]

Priorités d'opérations :

$
  * "  " > "  " . "  " > "  " |
$

= Automates
== Automates finis déterministes
On définit un automate $alpha = (Q, q_0, F, delta)$ avec:
- $Q$: ensemble d'états
- $q_0$: état initial
- $F subset Q$: états finaux
- $delta: Q times A -> Q$: fonction de transition.
== Définitions
#def("Transition")[*Transition*: $(q, a, p)$, et on appelle $a$ l'étiquette de cette transition.]

#def("Calcul")[*Calcul*: suite de transition consécutives.]

#def(
  "Calcul réussi",
)[*Calcul réussi*: suite de transition consécutives dont le premier état est initial et le dernier état final.]

#def("Langage reconnu")[*Langage reconnu*: Ensemble des étiquettes d'un langage réussi.]

#def("Automate déterministe")[*Automate déterministe*:
  - un seul état initial
  - au plus une transition par état et par symbole.
]
== Automates finis non (nécessairement) déterministes

On définit un automate $alpha = (Q, I, T, F)$ avec:
- $Q$: ensemble d'états
- $I subset Q$: états initiaux
- $T subset Q$: états terminaux
- $F subset Q times A times Q$: ensemble des flèches

Dans ce contexte un calcul est donc une suite de flèches.

#underline[Notation]: on note $|c|$ l'étiquette d'un calcul $c$.

#underline[Notation]: on écrit $c: p -> q$ le calcul $c$ de $p$ à $q$.

On note $1_q = q -> q$ le calcul vide d'étiquette $epsilon$.

#underline[Composition de calculs]: pour $c: p -> q$ et $d: q -> r$, on peut concaténer en $c d: p -> r$, avec $|c d| = |c||d|$.

#underline[Terminologie]:
- Un langage $K$ est reconnaissable s'il existe un automate qui le reconnait.
- Deux langages $L$ et $L'$ sont équivalents s'il reconnaissent le même langage, et on note \ $L equiv L'$.

= Algorithmes sur les automates
== Déterminisation

Idée: $delta({p_0, p_1}) = delta({p_0}) union delta({p_1})$

$->$ rendre un automate déterministe.
== Minimisation
#def([*Existence d'un automate minimal équivalent*])[
  Tout langage reconnaissable admet un automate déterministe complet minimal.
]

#underline[Exemple]:
On commence par séparer les états finaux des états non finaux, et on regroupe en de nouvelles classes à chaque itération, jusqu'à ce qu'on boucle.
#let nodes_pos = (
  (0, 1),
  (1, 0),
  (3, 0),
  (1, 2),
  (3, 2),
  (4, 1),
)
#let edges = (
  (1, 2, $a$, 0deg),
  (1, 4, $b$, 0deg),
  (2, 2, $a$, 130deg),
  (4, 4, $a$, -130deg),
  (2, 3, $b$, 0deg),
  (4, 5, $b$, 0deg),
  (3, 3, $a$, 130deg),
  (5, 5, $a$, -130deg),
  (3, 6, $b$, 0deg),
  (5, 6, $b$, 0deg),
  (6, 6, $a, b$, 130deg),
)
#figure(caption: [Exemple d'automate])[
  #fletcher.diagram({
    for i in range(nodes_pos.len()) {
      let extrude = if i == 5 { (0, -2pt) } else { 0 }
      node(nodes_pos.at(i), $q_(#(i + 1))$, name: str(i + 1), stroke: 0.4pt, extrude: extrude)
    }

    for (from, to, label-text, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", bend: bend, label: label-text)
    }
    edge((-0.8, 1), label("1"), "-|>")
  })
]
#figure(caption: [Transformation])[
  #fletcher.diagram({
    for i in range(nodes_pos.len()) {
      let extrude = if i == 5 { (0, -2pt) } else { 0 }
      node(nodes_pos.at(i), $q_(#(i + 1))$, name: str(i + 1), stroke: 0.4pt, extrude: extrude)
    }

    for (from, to, label-text, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", bend: bend, label: label-text)
    }
    edge((-0.8, 1), label("1"), "-|>")
    node(enclose: (label("2"), label("4")), stroke: green + 0.4pt, inset: 30pt, fill: green.lighten(80%), name: "e1")
    node(enclose: (label("3"), label("5")), stroke: green + 0.4pt, inset: 30pt, fill: green.lighten(80%), name: "e2")
    edge(label("e1"), label("e1"), "-|>", bend: 100deg, label: $a$)
    edge(label("e2"), label("e2"), "-|>", bend: 100deg, label: $a$)
    edge(label("e1"), label("e2"), "-|>", bend: -80deg, label: $b$)
  })
]
#figure(caption: [Automate obtenu])[
  #fletcher.diagram({
    let edges = (
      (1, 2, $a, b$, 0deg),
      (2, 2, $a$, 130deg),
      (2, 3, $b$, 0deg),
      (3, 3, $a$, 130deg),
      (3, 4, $b$, 0deg),
      (4, 4, $a, b$, 130deg),
    )
    for i in range(4) {
      let extrude = if i == 3 { (0, -2pt) } else { 0 }
      node((i, 0), $q_(#(i + 1))$, name: str(i + 1), stroke: 0.4pt, extrude: extrude)
    }
    for (from, to, label-content, bend) in edges {
      edge(label(str(from)), label(str(to)), "-|>", bend: bend, label: label-content)
    }
    edge((-0.7, 0), label(str("1")), "-|>")
  })
]

Algorithme de cette transformation :
#figure(caption: [Algorithme de minimisation])[
  #pillar.table(
    cols: "c|[0.4pt]c|[0.4pt]c" + "||[0.4pt]c|[0.4pt]c|[0.4pt]c" * 3 + "||[0.4pt]c",

    align: center + horizon,
    ..(([],) + range(4).map(i => ($a$, $b$, $R_(#(i + 1))$)).join()),
    table.hline(stroke: 0.4pt), $q_1$, $q_2$, $q_4$, ..(($C_1$,) * 10),
    table.hline(stroke: 0.4pt), $q_2$, $q_2$, $q_3$, ..(($C_1$,) * 5), $C_2$, $C_2$, $C_2$, $C_3$, $C_2$,
    table.hline(stroke: 0.4pt), $q_3$, $q_3$, $q_6$, ..(($C_1$,) * 2), ..(($C_2$,) * 3), ..(($C_3$,) * 3), $C_4$, $C_3$,
    table.hline(stroke: 0.4pt), $q_4$, $q_4$, $q_5$, ..(($C_1$,) * 5), ..(($C_2$,) * 3), $C_3$, $C_2$,
    table.hline(stroke: 0.4pt), $q_5$, $q_5$, $q_6$, ..(($C_1$,) * 2), ..(($C_2$,) * 3), ..(($C_3$,) * 3), $C_4$, $C_3$,
    table.hline(stroke: 0.4pt), $q_6$, $q_6$, $q_6$, ..(($C_2$,) * 3), ..(($C_3$,) * 3), ..(($C_4$,) * 4),
  )
]
#rk[
  - On ne peut jamais regrouper des classes qui ont été séparées.
  - On peut s'arrêter quand on commence à boucler.
]

== Automates finis asynchrones
- On y autorise le mot vide $epsilon$.
- Un automate fini asynchrone est reconnu par un automate fini synchrone et donc par un automate fini déterministe.
Ex:
#figure(caption: [Exemple d'automate asynchrone])[
  #fletcher.diagram({
    node((0, 0), $q_0$, name: "0", stroke: 0.4pt)
    node((1, 0), $q_1$, name: "1", stroke: 0.4pt, extrude: (0pt, -2pt))
    edge((-0.7, 0), label("0"), "-|>")
    edge(label("0"), label("0"), "-|>", bend: 130deg, label: "0")
    edge(label("0"), label("1"), "-|>", label: $epsilon$)
    edge(label("1"), label("1"), "-|>", bend: 130deg, label: "1")
  })
]

#def("Cloture d'un état")[*Cloture d'un état*: ensemble des états accessible depuis $p$ par une ε transition.
  Autrement dit: $C(p) = {q in Q | exists c: p ->^epsilon q}$]

#rk[
  - On a toujours $p in C(p)$ à cause du calcul vide.
  - Si $q in C(p)$, alors $C(p) subset C(q)$
]


== Passage d'un automate synchrone à asynchrone
Soit $alpha = (Q, T, I, F)$. On construit $beta = (Q', I', T', F')$ tel que:
- $Q' = I union {q in Q | exists p in Q, e in A, (p, e, q) in F}$
- $I'=I$
- $F' = {(p, a, q) | p in Q' "et il existe" r in C(p) "tel que" (r, a, q) in F}$
- $T' = {q in Q | C(p) inter T eq.not emptyset}$

== Passage d'un langage régulier à un automate:
#underline[Propriétés]:
- Le produit de deux langages reconnaissables est reconnaissable.

Preuve par le dessin : #bsicon("pencil")

#figure(caption: [Produit de langages avec un automate])[
  #fletcher.diagram({
    let nodes = (
      (0, 0, false),
      (0, 1, false),
      (3, 0, true),
      (3, 0.5, true),
      (3, 1, true),
    )
    for i in range(nodes.len()) {
      let pos = (nodes.at(i).at(0), nodes.at(i).at(1))
      let extrude = if nodes.at(i).at(2) { (0, -2pt) } else { 0pt }
      node(pos, " ", stroke: 0.4pt, name: str(i), shape: circle, extrude: extrude)
      if not nodes.at(i).at(2) {
        let pos2 = (pos.at(0) - 0.8, pos.at(1))
        edge(pos2, label(str(i)), "-|>")
      }
      pos.at(0) += 5
      node(pos, " ", stroke: 0.4pt, name: str(i + nodes.len()), shape: circle, extrude: extrude)
      if not nodes.at(i).at(2) {
        let pos2 = (pos.at(0) - 0.8, pos.at(1))
        edge(pos2, label(str(i + nodes.len())), "-|>")
      }
    }
    node(enclose: (label("a1"), label("a2")), stroke: purple.lighten(30%), fill: purple.lighten(90%))
    node(
      $alpha_1$,
      enclose: range(nodes.len()).map(i => label(str(i))),
      stroke: 0.4pt + green,
      fill: green.lighten(80%),
      name: "a1",
    )
    node(
      $alpha_2$,
      enclose: range(nodes.len()).map(i => label(str(i + nodes.len()))),
      stroke: 0.4pt + green,
      fill: green.lighten(80%),
      name: "a2",
    )
    for i in range(3) {
      for j in range(2) {
        edge(label(str(i + 2)), (4.2, j), "-|>", label: $epsilon$)
      }
    }
    node((4, 1.7), $alpha$)
  })
]
- l'étoile de Kleene d'un langage reconnaissable est reconnaissable.

#figure(caption: [Étoile de Kleene d'un langage avec un automate])[
  #fletcher.diagram({
    let nodes = (
      (0, 0, false),
      (0, 1, false),
      (2, 0, true),
      (2, 1, true),
    )
    for i in range(nodes.len()) {
      let pos = (nodes.at(i).at(0), nodes.at(i).at(1))
      let extrude = if nodes.at(i).at(2) { (0pt, -2pt) } else { 0pt }
      node(pos, " ", stroke: 0.4pt, shape: circle, extrude: extrude, name: str(i))
      if not nodes.at(i).at(2) {
        edge((pos.at(0) - 0.8, pos.at(1)), label(str(i)), "-|>")
      }
    }
    node((-1.5, 0.5), " ", stroke: 0.4pt, shape: circle, extrude: (0, -2pt), name: "init")
    edge((-2.3, 0.5), label("init"), "-|>")
    edge(label("init"), (-0.85, 0), "-|>", label: $epsilon$)
    edge(label("init"), (-0.85, 1), "-|>", label: $epsilon$)
    node(
      enclose: range(nodes.len()).map(i => label(str(i))) + (label("init"),),
      stroke: 0.4pt + purple.lighten(30%),
      fill: purple.lighten(90%),
      inset: 5pt,
    )
    node(
      enclose: range(nodes.len()).map(i => label(str(i))),
      stroke: 0.4pt + green,
      fill: green.lighten(80%),
      inset: 2pt,
    )
    for i in range(2) {
      for j in range(2) {
        edge(label(str(i + 2)), label(str(j)), "-|>", label: $epsilon$)
      }
    }
  })
]

- l'union de deux langages reconnaissables est reconnaissable.
#figure(caption: [Union de deux langages reconnaissables avec un automate])[
  #fletcher.diagram({
    let nodes = (
      (0, 0, false),
      (0, 1, false),
      (3, 0, true),
      (3, 0.5, true),
      (3, 1, true),
    )

    for i in range(nodes.len()) {
      let pos = (nodes.at(i).at(0), nodes.at(i).at(1))
      let extrude = if nodes.at(i).at(2) { (0, -2pt) } else { 0pt }
      node(pos, " ", stroke: 0.4pt, name: str(i), shape: circle, extrude: extrude)
      if not nodes.at(i).at(2) {
        let pos2 = (pos.at(0) - 0.8, pos.at(1))
        edge(pos2, label(str(i)), "-|>")
      }
      pos.at(1) += 2
      node(pos, " ", stroke: 0.4pt, name: str(i + nodes.len()), shape: circle, extrude: extrude)
      if not nodes.at(i).at(2) {
        let pos2 = (pos.at(0) - 0.8, pos.at(1))
        edge(pos2, label(str(i + nodes.len())), "-|>")
      }
    }

    node((-2, 1.5), " ", stroke: 0.4pt, shape: circle, name: "init")
    edge((-2.8, 1.5), label("init"), "-|>")

    for i in range(4) {
      edge(label("init"), (-0.9, i), "-|>", label: $epsilon$)
    }

    node(
      $alpha$,
      enclose: (label("a1"), label("a2"), label("init")),
      stroke: 0.4pt + purple.lighten(30%),
      fill: purple.lighten(90%),
    )
    node(
      $alpha_1$,
      enclose: range(nodes.len()).map(i => label(str(i))),
      stroke: 0.4pt + green,
      fill: green.lighten(80%),
      name: "a1",
    )
    node(
      $alpha_2$,
      enclose: range(nodes.len()).map(i => label(str(i + nodes.len()))),
      stroke: 0.4pt + green,
      fill: green.lighten(80%),
      name: "a2",
    )
  })
]

Ainsi, on a $"Reg"(A^*) subset "Rec"(A^*)$

== Passage d'un automate à un langage régulier
On utilise la méthode de Brzozowski et McCluskey, qu'on appelle aussi l'algorithme de BMC.
Principe de l'algorithme de BMC:
À chaque étape on enlève un état et on remplace avec des flèches avec une expression régulière.

$=>$ Ainsi $"Rec"(A^*) subset "Reg"(A^*)$, et donc d'après le point précédent on en déduit:
#th("Reconnaissabilité des langages réguliers")[
  $
    "Rec"(A^*) = "Reg"(A^*)
  $
]

== Produits d'automates
#def(
  [Produit $times$],
)[pour $alpha$ et $beta$ des automates #underline[sans $epsilon$ transitions] le produit $alpha times beta$ est définit comme $(Q times Q', I times I', T times T', G)$, où
  $
    G = {((p, q), a, (p', q')) | (p, a, p') in F "et" (q, a, q') in F}
  $
]
#th("Théorème")[
  $
    L(alpha times beta) = L(alpha) inter L(beta)
  $
]

#def(
  "Produit " + $times.o$,
)[pour $alpha$ et $beta$ des automates #underline[complets] le produit $alpha times.o beta$ (ou $alpha times_(union) beta$) est définit comme $(Q times Q', I times I', (T times Q') union (T' times Q), G)$, où G est le même.]

#th("Théorème")[
  $
    L(alpha times.o beta) = L(alpha) union L(beta)
  $
]


#def(
  "",
)[pour $alpha$ et $beta$ où $beta$ est #underline[complet] et #underline[déterministe] le produit $alpha times.l beta$ est définit comme $(Q times Q', I times I', T times (Q' \\ T'), G)$, où G est le même.]

#th("Produit d'automates " + $times.l$)[
  $
    L(alpha times.l beta) = L(alpha) \\ L(beta)
  $
]
