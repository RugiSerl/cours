#import "../../../common/template.typ": *

#show: template.with(
  cours: [Ingénierie des systèmes d'information],
  annee: "2026",
  auteur: [Raphaël Glet],
  semestre: "S1",
  niveau-scolaire: "L3",
)

== Informations générales

=== Outils à installer :
- UMLET
- MySQL workbench
- WAMP / MAMP / XAMP
- Gitlab

== Quelques définitions

#let corr(content) = text(
  fill: green.darken(50%),
  content,
)

*Ingénierie* (Ça veut dire quoi être ingénieur) :

C'est une compétence qui consiste à élaborer une solution à une problématique posée par un client.

#def(
  "Ingénierie",
)[C'est un domaine d'expertise qui mène de la conception à la fabrication et à la maintenance d'un service / produit technique ou industriel qui *fonctionne*.]

*Cahier des charges*

C'est un document qui regroupe les besoins d'un client sur un produit / une solution.

#def(
  "Cahier des charges",
)[C'est un document qui regroupe les besoins d'un client pour la réalisation d'un système informatique logiciel et/ou matériel.]

(Le client (celui qui est à l'origine du besoin) peut être interne (à l'intérieur de la même entreprise) ou externe (à l'extérieur de l'entreprise))

*Systèmes d'information (en informatique)*

C'est une structure informatique qui permet l'échange entre les machines.

#def(
  "Systèmes d'information",
)[C'est un ensemble de ressources matérielles, logicielles informatique (serveur, base de donnée, réseau, interface, ...) qui permettent de *gérer* (récupérer, traiter, stocker et diffuser) l'information / les données d'une structure]

*Cycle de développement d'un logiciel*

C'est la manière de structurer / planifier la conception d'un logiciel. Elle répète les mêmes étapes en progressant petit à petit.

#def(
  "Cycle de développement d'un logiciel",
)[L'ensemble des étapes à franchir depuis l'énoncé du besoin (en passant par le développement) jusqu'à la maintenance et la fin de vie du produit informatique.]

*Projet informatique*

C'est une tâche qui répond à un besoin dans le domaine de l'informatique.

#def(
  "Projet informatique",
)[C'est l'ensemble des ressources qu'il faut mobiliser pour atteindre l'objectif fixé (la réalisation du produit informatique demandé), en respectant des contraintes de temps, de budget et de ressources humaines.]

Pour passer du diagramme de classe au schéma relationnel pour une association $n$-$n$ : \
On commence par créer deux tables A et B, puis une table d'association. Dans cette dernière il y a deux colonne qui font clé primaire et ces deux colonnes sont aussi clé étrangères qui référencent les clés primaires des deux premières tables.

#def(
  "clé primaire",
)[Une *clé primaire* est une colonne ou un ensemble de colonne qui permet d'identifier de manière unique chaque ligne de la table.]

#def("clé étrangère")[Une *clé étrangère* est une colonne qui référence la clé primaire d'une autre table.]


3) Dans un tableau récapitulatif, rappelez les caractéristiques principales d'un diagramme UML de classes et  d'un schéma relationnel qui permettent de les différencier au premier coup d'œil.

#table(
  columns: (1fr, 1fr),
  stroke: 0.4pt,
  [*Diagramme UML de base de donnée*], [*Schéma relationnel*],
  [classe], [table],
  [attribut], [colonne/champs(ancien nom)],
  [instance], [ligne/tuple/enregistrement(ancien nom)],
  [association $->$ avec un verbe], [lien/liaison $->$ avec une flèche],
  [multiplicités], [clé primaires/étrangères],
  [classe d'association (sans nom)],
  [table d'association (avec nom + une clé primaire composite + deux clés étrangères + ...)],
)

Les étapes pour créer une base de données :
+ Compréhension du cahier des charches
+ Diagramme UML de classes (MCD : modèle conceptuel de données)
+ Schéma relationnel (MLD : modèle logique de données)
+ Préparation du code SQL-DDL (Data Definition Language) pour créer les tables (```sql CREATE TABLE```)
+ Exécution du code SDL-DDL dans le SGBD (système de gestion de base de donnée) pour créer les tables dans la base.
+ Peuplement des tables, insertion du jeu de données professionnel (```sql INSERT INTO```)
+ Préparation et test des requêtes SQL-DML (Data Manipulation Language) (```sql SELECT```, ```sql UPDATE```, ```sql DELETE```)

= Projet QRiosity

== Présentation
L'utilisation d'un QR code pour renseigner les informations d'un objet permet d'améliorer l'expérience sur plusieurs points :

- *Accessibilité* :
  - Pour les gens ne parlant pas la langue.
  - Pour les malvoyants (avec l'audio-description).
  - Pour les dyslexiques (avec la possibilité de changer la police).

- *sobriété numérique* / *développement vert* (green IT) (Il vaut mieux par exemple traduire une fois sur le site du QR code plutôt que de laisser tout le monde traduire et gaspiller des ressources)

- *Hygiène* (pas besoin d'avoir de casque ou de guide papier, tout le monde a son smartphone)

#rk[
  *Conçevoir* un logiciel consiste à y *réfléchir* (pas développer !!)
]
== Cycle en V
Dans un cycle en V, il y a au moins un document par étape. Chaque étapes de la première moitié est associée avec une étape dans la seconde moitié.
#image("/assets/image-91.png")

$=>$ Le problème du cycle en V est qu'il est tellement long (parfois plusieurs années) que parfois le logiciel est devenu inutile pendant ce temps.

== Approche AGILE

#image("/assets/image-92.png")

Fonctionnement de la méthode agile (approche SCRUM) : on va faire un sprint de deux semaines et on présente une première version au client, qui donne du feedback. Ensuite on recommence.

== Compréhension du cahier des charges

1. Qui est le client ? Qui est le chef de projet ?

#strike[Le client et chef de projet est Valérie Marc.]

#corr[Le client est la structure qui organise une ou des expositions, ce sont les commissaires (organisateurs) qui sont à l'origine de la demande. On ne parle pas de chef de projet mais de Product Owner (PO), et c'est Valérie Marc.]

#def("Product Owner")[Le *Product Owner* est la personne qui fait l'interface entre les développeur et le client.]

2. Précisément, que permettra de gérer l'application ? Quelles sont les informations à renseigner lors de la mise en place de l'exposition ? Donnez au moins 3 exemples différents d'utilisation possible de l'application d'exposition en ligne dans le cadre de notre Université. Quel sera le thème de votre exposition en ligne ?

L'application doit permettre de numériser les données/information de l'exposition physique.

L'application permet de numériser les informations/données de l'exposition physique.
Les informations à renseigner sont :
- Les informations : intitulé, date de début, date de fin, lieux (adresse), présentation, date du vernissage (soirée inaugurale de l'exposition  avec des invités "triés sur le volet") , langues de traduction.


Quelques exemples d’utilisation possibles au sein de notre Université :
- À la présentation des filières et des personnes les représentant aux portes ouvertes.
- JPO (journée portes ouvertes).
- Exposition des projets informatiques des étudiants .
- Exposition des œuvres réalisées par les étudiants du département informatique.
- Cabinet de curiosité à la fac de science.
- Centre de paléontologie de la fac des sciences.
- Exposition au Fablab de l'UBO


3. Qu'est-ce qu'un « livre d'or » ? Donnez un exemple de commentaire laissé par un visiteur dans le « livre d'or » !

Un livre d'or est un livre accessible à tous dans lequel un visiteur peut laisser un commentaire. Exemple : "Cette exposition était trop bien !!!"

#corr[Livre (avec des pages blanches) où sont écrits les avis des visisteurs sur leur expérience]

4. Qui utilisera l'application de gestion de l'exposition ? Qui possédera un compte pour se connecter à l'application Web à l'installation de l'application ? Et par la suite ?

Les utilisateurs sont :
- Les visiteurs : n'ont pas de compte.
- Les commissaires : ont un compte.
- Les administrateurs : Accès à l'application back et front, se connectent à l'application avec un compte.

A l'installation de l'application :
1 administrateur :
gEstionnaire\@qriosity.fr +  (mot de passe imposé)

Par la suite, l'administrateur principal créera les comptes des autres administrateurs et organisateurs
#attention[
  On ne crée pas de table avec comme nom "users" ,"utilisateurs","user","administrateur". On n'utilise aucun login/mdp "adminadmin","admin".
]

5. Comment sera géré le mot de passe des utilisateurs ?

Le mot de passe des utilisateurs sera d'abord haché (SHA256 ou SHA512), puis salé et stocké dans la base de données MariaDB.

#def("saler (un mot de passe)")[
  Le fait de saler un mot de passe consiste à rajoute une chaîne de caractère devant et/ou derrière, et ce avant et/ou après le hachage.
]

#def("hacher")[
  *hacher* un mot de passe consiste à appliquer un algorithme de transformation qui calcule une empreinte du mot de passe salé.
]

Pour stocker un mot de passe en SHA256 il faut utiliser une variable `CHAR(64)`, pour un mot de passe en SHA512 il faut utiliser une variable `CHAR(128)` , l'empreinte stockée dans la base de données aura toujours la même taille.

#attention[
  - Protéger tous les champs de saisie dans les formulaires.
  - Utilisation des jetons (jwt) /token (forge jeton, écrit dans l'URL et est reforgé de temps en temps) ou OAuth utilisation d'un compte d'une personne qui a déjà un compte google et donc c'est google qui gère la sécurité (utilisation d'un tiers)
]

6. Comment sera stockée une image d'illustration déposée dans l'application ?

Il faut uploader/téléverser l'image dans le serveur et stocker dans la base de donnée le chemin relatif de l'image sous forme `VARCHAR` (taille maximale : 1Mo). Il va falloir renommer l'image avec un hash/une date/l'id de l'exposant (pour éviter l'écrasement de certaines images par d'autres)

7. A quelles informations les utilisateurs de l'application pourront-ils avoir accès ?

#attention[
  le terme utilisateur regroupe tous les personnes qui ont un compte -> accès au Back office
]

#rappel[
  *Rappel* : Manipulation *CRUD* :
  - *Create*
  - *Retrieve*
  - *Update*
  - *Delete*
]

- les visiteurs de l'exposition : les données des exposants et des oeuvres, le livre d'or, les actualités, le catalogue et les informations générales de l'exposition
- Les administrateurs : Back Office des commissaires :  Back Office des commissaires + gestion CRUD des œuvres, les actualités, les tickets, modération livre d'or, le catalogue, gestion de leur profil personnel.
- les organisateurs/commissaires : accès aux mêmes données que les organisateurs + Gestion CRUD des profils de tout le monde.

8. Qu'est-ce qu'un « ticket » ? Quelles données conserve-t-on lors de la génération d'un ticket ? Et par la suite ?

Un ticket est généré pour chaque visiteur souhaitant assister à l'exposition. le ticket contient la date et l'heure de l'exposition, le numéro du visiteur, le mot de passe et le code WIFI. Il va être utilisable 3 heures. Et par la suite si le visiteur veut laisser un mot dans le livre d'or il faudra stocker son commentaire, son adresse mail et si il veut nom, prénom, adresse.

9. A quoi peuvent servir les actualités ?


Visible sur la partie publique, elles servent à donner des informations générales sur l'exposition physique (visites, horaires).
Ce sont les organisateurs et administrateurs qui gèrent les actualités.
Une actualité a une date d'ajout et un auteur.

10. Pour chaque type de donnée à traiter, quelle(s) manipulation(s) doit-on prévoir via l'application Web ? Donnez des exemples et testez la création de QRCodes !

Manipulation CRUD des données.

#attention[Le DELETE est la commande la plus difficile à exécuter car certaines informations sont reliées entre elles donc il faut vérifier comment les informations sont reliées et supprimer dans l’ordre les infos reliées avant de supprimer la donnée que l’on a besoin de supprimer à la fin.]
On fait donc généralement une manipulation CRU (sans le D)

un organisateur peut ajouter/retrouver/modifier/supprimer une actualité.

Création d'un QRCode : https://qrplanet.com/

Page Wikipedia des QR Codes : Le code QR a été inventé en 1994 par Masahiro Hara, ingénieur chez Denso-Wave, pour améliorer la traçabilité des pièces dans les usines Toyota. (pas Toshiba!)
https://fr.wikipedia.org/wiki/Code_QR

QRcodes pour les exposants et les fiches des oeuvres.

11. Que faudra-t-il prévoir concernant la suppression du compte d'un organisateur (commissaire) ?

Pour éviter de supprimer toutes les données que l'organisateur a pu poster si une exposition est en cours :
- Désactiver plutôt que supprimer.
- Autoriser le ```sql NULL``` sur la fk des tables qui référencent l'organisateur concerné.
- On fait adopter toutes ses informations par un autre compte

L'intérêt d'une base de donnée est de découper en petits morceaux une information complète. On les répartit sous forme de lignes dans différentes tables (pour éviter la redondance). Pour reconstituer une information complète on va utiliser les concepts de clé primaire/étrangère avec des requêtes ```sql SELECT``` comprenant des jointures ```sql JOIN```.

#rk[
  Le visiteur ne se *connecte pas* à l'application
]

== Normalisation d'une base de donnée

#def("Dépendance fonctionnelle")[
  Deux attributs $a$ et $b$ sont en *dépendance fonctionnelle* (notée $a -> b$) si à toute valeur de $a$ lui correspond une valeur unique de $b$.

  On dit que $b$ dépend de $a$.
  En d’autres termes, $a$ permet d’identifier $b$ (et est en général la clé primaire).
]

#def("Dépendance fonctionnelle élémentaire")[
  On dit qu'une dépendance fonctionelle $A B -> C$ est *élémentaire* si ni $A$, ni $B$ pris individuellement ne déterminent $C$.
]

#def([$1^"ère"$ forme normale])[
  Une relation (table) est en 1FN si :
  - il existe une clé primaire,
  - tous ses attributs sont atomiques (non décomposables)
  - et il n’existe pas plusieurs attributs pour différentes valeurs similaires.
]

#exemple[
  Dans la table `t_vehicule_veh`,
  - on ne doit pas avoir une colonne `veh_modele_annee` (2 valeurs à conserver) mais bien deux colonnes distinctes, une pour l’année et une pour le modèle.
  - Chaque véhicule est bien identifié par une clé primaire unique.
]

#def([$2^"ème"$ forme normale])[
  Une relation (table) est en 2FN si :
  - la première forme normale (1 FN) est respectée
  - et si tout attribut n’appartenant pas à la clé primaire ne dépend pas que     d’une partie de la clé.
]

#exemple[
  Exemple (ne respectant pas la convention de nommage) :

  *EVALUATION*(#underline[IdEleve, IdMatiere], NomEleve, PrenomEleve, NomMatiere NotePourMatiere)

  Ici NomEleve ne dépend que de IdEleve, c’est-à-dire d’une partie de la clé primaire. \
  Pour respecter la 2ème forme normale, EVALUATION doit donc être décomposée en trois relations :

  *ELEVE*(#underline[IdEleve], NomEleve, PrenomEleve) \
  *MATIERE*(#underline[IdMatiere], NomMatiere) \
  *NOTEMATIERE*(#underline[\#IdEleve, \#IdMatiere], NotePourMatiere)
]

#def([$3^"ème"$ forme normale])[
  Une relation (table) est en 3FN si :
  - la deuxième forme normale est respectée
  - et tout attribut n’appartenant pas à la clé primaire ne dépend pas d’un   attribut non clé (en d’autres termes, aucun attribut ne doit être identifié par autre chose que la clé primaire).
]

#exemple[
  Exemple (ne respectant pas la convention de nommage) :

  *RESPONSABLEMATIERE*(IdMatiere, NomMatiere, IdCorrespondant, NomCorrespondant,
  PrenomCorrespondant, DepartementEnseignement)

  Ici, NomCorrespondant dépend de IdCorrespondant qui n’est pas la clé primaire. Pour respecter la 3ème forme normale, RESPONSABLEMATIERE doit donc être décomposée en deux  relations :

  *MATIERE*(#underline[IdMatiere], NomMatiere, \#IdCorrespondant) \
  *CORRESPONDANT*(#underline[IdCorrespondant], NomCorrespondant, PrenomCorrespondant,  DepartementEnseignement)
]

== ACTIVITÉS
#exercice("1")[
  #question[
    Quelles sont les dépendances fonctionnelles que l'on peut extraire de la base de données relationnelle
    suivante ? Cette base de données indique quels sont les bouquets de fleurs vendus chez un fleuriste et la relation "EstCompose" donne les types de fleurs qui composent le bouquet et la quantité de fleurs ("QuantiteTypeFleur") de chaque type.

    *Fleuriste*(#underline[RefFleuriste], NomFleuriste, AdresseFleuriste) \
    *Bouquet*(#underline[RefBouquet], Descriptif) \
    *TypeFleur*(#underline[RefTypeFleur], NomTypeFleur, Couleur, Prix) \
    *EstCompose*(#underline[\#RefBouquet, \#RefTypeFleur], QuantiteTypeFleur) \
    *Vend*(#underline[\#RefFleuriste, \#RefBouquet], nbBouquetsVendus)
  ]

  - RefFleuriste $->$ NomFleuriste
  - RefFleuriste $->$ AdresseFleuriste
  - RefBouquet $->$ Descriptif
  - RefTypeFleur $->$ NomTypeFleur
  - RefTypeFleur $->$ Couleur
  - RefTypeFleur $->$ Prix
  - (RefBouquet, RefTypeFleur) $->$ QuantiteTypeFleur
  - (RefFleuriste, RefBouquet) $->$ nbBouquetsVendus
]

#exercice("2.1")[
  #question[
    Soit le schéma relationnel (on pose que $A$, $B$, $C$, $D$, $X$ et $Y$ sont atomiques) : \
    $R_1(A, B, C, D)$ \
    $R_2(X, Y)$

    Soit les dépendances fonctionnelles identifiées : \
    $
      cases(
        A -> C,
        A","B -> D,
        X -> Y
      )
    $
    En quelles formes normales est ce schéma relationnel ? Justifiez.
  ]

  Ce schéma relationnel est en $1^"ère"$ forme normale. En effet, $A$ et $B$ ne dépendent de rien et permettent d'identifier $C$ et $D$. On a donc la clé primaire composite $(A, B)$, et dans ce cas $C$ dépend d'une partie de la clé primaire ($A$), et donc on n'est pas en deuxième forme normale. On sait déjà que tous les attributs sont atomiques et qu'il existe une clé primaire donc elle est quand même de première forme normale.

]

#exercice("2.2")[
  #question[
    Soit la relation Personne : \
    *Personne*(#underline[NumeroSalarie, Job], Nom, Prenom, Salaire)

    Et les dépendances fonctionnelles suivantes : \
    NumeroSalarie, Job $->$ Nom \
    NumeroSalarie, Job $->$ Prenom \
    NumeroSalarie, Job $->$ Salaire \
    Job $->$ Salaire

    Faîtes le nécessaire pour mettre cette relation en 2FN.
  ]
  On peut faire : \
  *Job*(#underline[CodeJob], Salaire) \
  *Personne*(#underline[NumeroSalarie, \#CodeJob], Nom, Prenom)
]

#exercice("2.3")[
  #question[
    Soit la relation Job : \
    *Job*(#underline[CodeJob], Salaire, Prime)

    Soit les DF suivantes sur cette relation : \
    CodeJob $->$ Salaire \
    CodeJob $->$ Prime \
    Salaire $->$ Prime

    Faîtes le nécessaire pour mettre cette relation en 3FN.
  ]
  On peut faire : \
  *Salaire*(#underline[idSalaire], prime) \
  *Job*(#underline[CodeJob], \#Salaire)
]

#exercice([3 -- Contacts stages / alternances])[
  #question[
    Le département Informatique de l’UBO a des contacts dans différentes entreprises qui accueillent chaque année des stagiaires et des alternants. On considère la relation suivante qui vise à modéliser les contacts dans les entreprises. Déterminez le schéma relationnel de la base de données en 3FN.
    #image("/assets/image-99.png")
  ]
  #set par(justify: false)
  On peut faire :

  *Entreprise*(#underline[id_entreprise], nom, site_web, adresse, \#code_postal, \#id_tel_standard) \
  *Contact*(#underline[id_contact], \#id_entreprise, nom_contact, email_contact, prenom_contact, \#id_poste) \
  *Téléphone*(#underline[id_tel], \#id_contact, num_tel) \
  *Poste*(#underline[id_poste], nom_poste) \
  *Ville*(#underline[code_postal], nom_ville)
]

= Diagramme UML et schéma relationnel

#image("/assets/qriosity.svg")
#align(center)[
  #image("/assets/db_qriosity_mld-cropped.svg")
]
Notes pour le projet :
- Il faut avoir les QR codes qui sont imprimés sur du papier (1 page de QR codes)
- Il faut qu'il y ait tout ce pour se connecter dans un README (comptes, mots de passes non chiffrés) (2 pages A4)
$=>$ Il faudra les amener le jour J.

#exercice([-- Révisions])[
  #set enum(numbering: "1)")
  #question[
    + Insérez un compte/profil.
    + Supprimez le compte créé.
    + Donnez tous les profils et les comptes associés, s'il y en a.
    + Donnez les profils sans compte.
  ]
  1.
  ```sql
  INSERT INTO t_profil_pfl
  VALUES(9, "Michel", "Dupont", "micheldupont@mail.fr", 'V', 'A', CURRENT_DATE(), '2005-10-04');
  INSERT INTO t_compte_cpt
  VALUES(9, "Michel", MD5("mdp"));
  ```
  2.
  ```sql
  DELETE FROM t_compte_cpt
  WHERE pfl_id=9;
  ```
  3.
  ```sql
  SELECT * FROM t_profil_pfl NATURAL LEFT JOIN t_compte_cpt;
  ```
  4.
  ```sql
  SELECT pfl_id, pfl_nom, pfl_prenom, pfl_email, pfl_statut, pfl_validite, pfl_date, pfl_date_naissance FROM t_profil_pfl NATURAL LEFT JOIN t_compte_cpt
  WHERE cpt_pseudo IS NULL;
  ```
]

== Types des colonnes

#table(
  columns: 2,
  [*Colonnes*], [*Type*],
  [pseudo/mail], [```sql VARCHAR(100)``` + ```sql UNIQUE``` + ```sql utf8_bin``` / ```sql utf8mb4_bin```],
  [mdp], [```sql CHAR(128)``` pour le SHA(512)],
  [ID], [```sql INT``` + ```sql AUTO_INCREMENT```],
  [nom/prénom/departement], [```sql VARCHAR(45)```],
  [état/rôle], [```sql CHAR(1)``` ou ```sql TINYINT```],
  [intitulé], [```sql VARCHAR(100)```],
  [description/biographie], [```sql VARCHAR(500)``` ou ```sql TEXT```],
  [Date],
  [```sql DATETIME``` (avec heure $->$ Ticket) / ```sql DATE``` (sans heure $->$ date début/fin) / ```sql YEAR``` (année $->$ oeuvre)],

  [Code exposant], [```sql CHAR(10)```(ou 12 pour oeuvre)+```sql UNIQUE```+```sql utf8mb4_bin``` (ex : a10Z20_blg)],
  [Prix], [```sql DOUBLE``` / ```sql FLOAT```],
  [Mot de passe ticket], [```sql CHAR(15)``` + ```sql utf8mb4_bin```],
  [Département], [```sql CHAR(3)```],
  [Rue], [```sql VARCHAR(200)```],
  [Ville], [```sql VARCHAR(200) ```],
  [Code postal], [```sql CHAR(5)``` / ```sql CHAR(6)```],
  [Clé WIFI], [??],
  [N° de téléphone], [```sql CHAR(12)``` (+33 6 12 34 56 78)],
  [Image/fichier], [```sql VARCHAR(100)``` (chemin d'accès)],
  [URL], [```sql VARCHAR(300)``` minimum],
)

```sql NOT NULL``` sur toutes les colonnes sauf exceptions :
- nom/prenom/departement visiteur : ```sql NULL``` (Informations optionnelles du visiteur)
- FK `vis_id` dans ticket : ```sql NULL``` (S'il n'y a pas de commentaire)
- Texte actualités : ```sql NULL``` (description optionnelle)
- Prénom : ```sql NULL``` (Si la personne est anonyme ou a un nom d'emprunt)
- URL site web : ```sql NULL``` (Si l'exposant est vieux et n'a pas de site)

Dans les langues de traduction il faut au moins une langue #underline[néérlandais/allemand].

#exercice("SQL/PSM")[
  #question[
    *ACTIVITE 1* : en utilisant la petite base de test fournie sur Moodle,
    1. récupérez, dans une variable, l’identifiant auto-incrémenté de la ligne du profil (/compte) nouvellement insérée dans la base pour pouvoir le réutiliser pour insérer le compte d’un administrateur.
    2. Affectez à une variable `@annee` l’année de création d’un compte la plus ancienne apparaissant dans la base de données.
  ]
  1. ```sql
    SELECT t_profil_pfl.pfl_id INTO @identifiant FROM t_profil_pfl ORDER BY t_profil_pfl.pfl_id DESC LIMIT 1;
    INSERT INTO t_compte_cpt VALUES (@identifiant, 'mdupond', MD5('mdp'))
    ```
    ou alors (alternative) :
    ```sql
    SET @identifiant := (SELECT t_profil_pfl.pfl_id FROM t_profil_pfl ORDER BY t_profil_pfl.pfl_id DESC LIMIT 1);
    INSERT INTO t_compte_cpt VALUES (@identifiant, 'mdupond', MD5('mdp'))
    ```
  2. ```sql
    SET @annee := (SELECT YEAR(t_profil_pfl.pfl_date) FROM t_profil_pfl ORDER BY t_profil_pfl.pfl_date ASC LIMIT 1);
    ```
]

#rk[
  Si on veut afficher une variable, on peut faire : ```sql SELECT @variable;```
]

#exercice("Vues")[
  #question[
    *ACTIVITE 2* : en utilisant la petite base de test fournie sur Moodle,
    1. créez une vue contenant uniquement les noms et prénoms du contenu de la table de gestion des profils.
    2. Visualisez alors le contenu de cette nouvelle vue.
  ]
  1. ```sql
    CREATE VIEW nom_prenom AS SELECT t_profil_pfl.pfl_nom, t_profil_pfl.pfl_prenom FROM t_profil_pfl;
    ```
  2. ```sql
    SELECT * FROM nom_prenom;
    ```
]

#rk[
  On a le droit à maximum 2 vues par personnes.
]

#attention[
  Une fonction SQL-PSM doit impérativement avoir un *RETURNS* (avec un S d'ailleurs).
]

Exemple de fonction en SQL :
```sql
DELIMITER //
CREATE FUNCTION hello_world(choix INT) RETURNS TEXT
BEGIN
  IF choix=1 THEN
    RETURN 'Hello World !';
  ELSE
    RETURN 'Bonjour tout le monde !';
  END IF;
END;
//
DELIMITER ;
```
Et pour l'utiliser on fait :
```sql
SELECT hello_world(1);
```

#exercice("Fonctions stockées")[
  #question[
    ACTIVITE 3 : en utilisant la petite base de test fournie sur Moodle,
    - créez une fonction retournant l’âge du titulaire d’un profil d’après sa date de naissance passée en paramètre et se basant obligatoirement sur au moins une structure conditionnelle.
    - Appelez la fonction créée.
  ]
  ```sql
  DROP FUNCTION IF EXISTS age;
  DELIMITER //
  CREATE FUNCTION age(date_naissance DATE) RETURNS INT
  BEGIN
    IF date_naissance > CURRENT_DATE() THEN
      RETURN -1;
    ELSE
      RETURN TIMESTAMPDIFF(YEAR, date_naissance, CURRENT_DATE());
    END IF;
  END
  //
  DELIMITER ;
  ```
]

#attention[
  Pour appeller une procédure, on fait un *CALL*
]

#exercice("Procédures")[
  #question[
    *ACTIVITE 4* : en utilisant la petite base de test fournie sur Moodle,
    - créez une procédure renvoyant l’âge du titulaire d’un profil en sortie à partir de son identifiant en entrée.
    - Utilisez la procédure créée pour connaître l’âge du titulaire d’un profil d’identifiant 1 dans la base de données.
    - Puis écrivez une autre procédure utilisant la fonction créée dans l’activité 3 dans le but d’afficher le message « majeur » si le titulaire d’un profil a plus de 18 ans ou « mineur » si le titulaire du profil a moins de 18 ans.
    - Créez une nouvelle vue contenant les noms, prénoms et *âges* des titulaires des profils du contenu de la table de gestion des profils,
    - et créez une procédure qui renvoie en sortie l’*âge moyen* des profils dans la base.

  ]
  - ```sql
    DELIMITER //
    CREATE PROCEDURE age2(IN ID INT, OUT _age INT)
    BEGIN
    	SET @date_naissance := (SELECT t_profil_pfl.pfl_date_naissance FROM t_profil_pfl WHERE t_profil_pfl.pfl_id = ID);
        SET _age := age(@date_naissance);
    END;
    //
    DELIMITER ;
    ```
  - ```sql
    SET @var = 0;
    CALL age2(1, @var);
    SELECT @var;
    ```

  - ```sql
    DELIMITER //
    CREATE PROCEDURE maj_ou_min(IN ID INT, OUT _AGE INT, OUT _MESSAGE)
    BEGIN
    	SET _AGE = age((SELECT t_profil_pfl.pfl_date_naissance FROM t_profil_pfl WHERE t_profil_pfl.pfl_id = ID));
        if _AGE >= 18 then
    		  SET _MESSAGE = "majeur";
        ELSE
        	SET _MESSAGE = "mineur";
        END IF;
    END;
    //
    DELIMITER ;
    ```
]
#exercice("Procédures (suite)")[
  - ```sql
    CREATE VIEW t_ages AS SELECT t_profil_pfl.pfl_nom, t_profil_pfl.pfl_prenom, age(t_profil_pfl.pfl_date_naissance) FROM t_profil_pfl;
    ```
  - ```sql
    DELIMITER //
    CREATE PROCEDURE age_moyen(OUT res INT)
    BEGIN
    	SET res = (SELECT AVG(age(t_profil_pfl.pfl_date_naissance)) FROM t_profil_pfl);
    END;
    //
    DELIMITER ;
    ```
]
Création d'une vue qui rassemble les commentaires du livre d'or :
```sql
CREATE VIEW LIVRE_OR AS SELECT com_id, vis_mail, vis_prenom, vis_nom, tic_date, com_contenu FROM t_visiteur_vis NATURAL JOIN t_ticket_tic NATURAL JOIN t_commentaire_com;
```

Il faut ajouter les dates d'ajout dans commentaire, profil, actualité.

Il faut gérer la modération des commentaires du livre d'or ! \
$=>$ On peut mettre un attribut "état" dans les tables commentaire, actualité et profil.

Le matricule du ticket est en ```sql CHAR(6)``` et le mot de passe du ticket est en ```sql CHAR(15)```.

Il faut mettre `AUTO_INCREMENT` sur les clés primaires

Il faut mettre `UNIQUE` sur le mail du visiteur.

#exercice("Triggers")[
  #question[
    *ACTIVITE 5* : en utilisant la petite base de test fournie sur Moodle,
    - créez un « trigger » qui applique à la date de création du profil la date du jour d’insertion des données du nouveau profil.
    - Créez un autre « trigger » qui met à jour la date associée au profil suite à la mise à jour d’une ligne de la table de gestion des comptes (ex : mise à jour du mot de passe).
    - Puis, créez un « trigger » qui effectue le salage et le hashage (en sha256 ou sha512) du mot de passe d’un compte utilisateur avant l’insertion de ce nouveau compte.
    - Activez les 3 déclencheurs créés.
  ]

  - ```sql
    DELIMITER //
    CREATE TRIGGER check_profil
    BEFORE INSERT ON t_profil_pfl
    FOR EACH ROW
    BEGIN
      SET NEW.pfl_date = CURDATE();
    END;
    //
    DELIMITER ;
    ```
  - ```sql
    DELIMITER //
    CREATE TRIGGER maj_date
    BEFORE UPDATE ON t_compte_cpt
    FOR EACH ROW
    BEGIN
      UPDATE
    END;
    //
    DELIMITER ;
    ```
  - ```sql
    DELIMITER //
    CREATE TRIGGER maj_date
    BEFORE UPDATE ON t_profil_pfl
    FOR EACH ROW
    BEGIN
      SET NEW.cpt_mdp = sha2(CONCAT(NEW.cpt_mdp, "qelekfslkfs,lefklesk"), 512);
    END;
    //
    DELIMITER ;
    ```
]

#exercice("Pour aller plus loin")[
  #question[
    ACTIVITE 1 :
    1. Écrivez une fonction SQL/PSM qui retourne le nombre de ticket(s) associé(s) au visiteur lié à un ticket dont on passe l’identifiant en paramètre et -1 si le ticket n’existe pas. \
    ➔ Appelez et testez cette fonction.

  ]

  1.
    ```sql
    DROP FUNCTION IF EXISTS nb_ticket;
    DELIMITER //
    CREATE FUNCTION nb_ticket(ticket_id INT) RETURNS INT
    BEGIN
      IF (SELECT t_ticket_tic.tic_id FROM t_ticket_tic WHERE t_ticket_tic.tic_id=ticket_id) IS NULL THEN
        RETURN -1;
      ELSE
        SELECT t_ticket_tic.vis_id INTO @vis_id FROM t_ticket_tic WHERE t_ticket_tic.tic_id = ticket_id;
        RETURN (SELECT COUNT(*) FROM t_ticket_tic WHERE t_ticket_tic.vis_id = @vis_id);
      END IF;

    END
    //
    DELIMITER ;
    ```
    On a donc :
    ```sql
    SELECT nb_ticket(721);    -- 4
    SELECT nb_ticket(5000); -- -1
    SELECT nb_ticket(5); -- 0
    SELECT nb_ticket(385); -- 1
    ```
]

#exercice("Pour aller plus loin (suite)")[
  #question[
    2. Écrivez alors une procédure SQL/PSM qui prend en paramètre d’entrée l’identifiant d’un ticket
      - supprime le commentaire éventuel qui lui est associé
      - puis appelle la fonction créée à la question 1 précédente
        - et si le visiteur lié au ticket n’est pas associé à d’autres tickets alors récupère l’identifiant du visiteur, dissocie le ticket du visiteur (pour savoir le faire !), supprime les données du visiteur associé puis supprime le ticket
        - mais si aucun visiteur n’est lié au ticket ou si le visiteur lié au ticket est aussi lié à au moins un autre ticket alors supprime le ticket uniquement.
      - et enfin renvoie en sortie le nombre de ticket(s) associé(s) au visiteur lié au ticket concerné, avant la manipulation.
    ➔ Appelez et testez cette procédure.
  ]
  2.
    ```sql
    DROP PROCEDURE IF EXISTS suppr_ticket;
    DELIMITER //
    CREATE PROCEDURE suppr_ticket(IN ticket_id INT, OUT nbt INT)
    BEGIN
      DELETE FROM t_commentaire_com WHERE tic_id = ticket_id;
      SET nbt = nb_ticket(ticket_id);
      IF nbt = 1 THEN
        UPDATE t_ticket_tic SET vis_id=NULL WHERE tic_id=ticket_id;
        DELETE FROM t_visiteur_vis WHERE vis_id = (SELECT vis_id FROM t_ticket_tic WHERE tic_id=ticket_id);
      END IF;
        DELETE FROM t_ticket_tic WHERE tic_id=ticket_id;
    END;
    //
    DELIMITER ;
    ```
    ```sql
    SET @nbt = 0;
    CALL suppr_ticket(16, @nbt);
    SELECT @nbt;
    ```
]

= Organisation sur Obiwan

Connexion à la BDD via le CLI :
```sh
mariadb -h obiwan.univ-brest.fr --user=eXXXXXXXXsql --password=...
```
Le chemin d'accès est `~/public_html/ci/prod`, et donc il vaudra mieux y mettre un lien symbolique vers la version qu'on veut déployer.
```sh
ln -s src dest
```
Et donc ici cela correspond à :
```sh
ln -s V1 prod
```
Et pour l'enlever :
```sh
rm prod
```
Pour mettre CodeIgniter, il faut extraire l'archive zip et la mettre dans `~/public_html/v1/ci`.

= Conseils sur le CV
Notes concernant le CV
Il faut que le CV soit compatible ATS
(site qui fait des CV compatibles ATS :
#text(fill: blue, link("https://cvdesignr.com/en")[CV designer])

Important : Il faut donner envie de travailler avec vous $->$ personnalité/études/le professionnalisme doit apparaître dans le CV

Éléments importants :
- Un petit texte _à propos_ en haut à gauche (mettre son projet professionnel (ex : actuellement à la recherche d'un stage fin L3+date)/personnalité)
- Qualités/_Soft skills_
- Mettre son Github pour avoir un portfolio avec les projets doivent être *en haut* avec les compétences informatiques.
- Expérience professionnelle
- Choisir une couleur dans les bleus/gris

= Préparation des "user stories" AGILE pour le S.I. "QRiosity"

Pour préparer les *user stories* on utilise le template suivant (*à apprendre par coeur*) :

#rect(inset: 12pt)[
  #set text(size: 24pt)
  "En tant que \<_utilisateur_> je veux pouvoir \<_faire une action_> afin d'\<_obtenir une valeur ajoutée_>."
]

#def("User story")[
  Description textuelle d'un cas d'usage (ou d'utilisation) de l'application par un utilisateur identifié de cette application.
]

Voici les quatres pilliers du manifeste AGILE :
- Les individus et leurs interactions _plus que les processus et les outils_
- Des logiciels opérationnels _plus qu’une documentation exhaustive_
- La collaboration avec les clients _plus que la négociation contractuelle_
- L’adaptation au changement _plus que le suivi d’un plan_

Qui ont ensuite amené aux 12 principes  sous-jacents :
#rect(
  stroke: (left: 2pt + gray),
)[
  #set text(size: 8pt)
  - Notre plus haute priorité est de satisfaire le client en livrant rapidement et régulièrement des fonctionnalités à grande valeur ajoutée.
  - Accueillez positivement les changements de besoins, même tard dans le projet. Les processus Agiles exploitent le changement pour donner un avantage compétitif au client.
  - Livrez fréquemment un logiciel opérationnel avec des cycles de quelques semaines à quelques mois et une préférence pour les plus courts.
  - Les utilisateurs ou leurs représentants et les développeurs doivent travailler ensemble quotidiennement tout au long du projet.
  - Réalisez les projets avec des personnes motivées. Fournissez-leur l’environnement et le soutien dont ils ont besoin et faites-leur confiance pour atteindre les objectifs fixés.
  - La méthode la plus simple et la plus efficace pour transmettre de l’information à l'équipe de développement et à l’intérieur de celle-ci est le dialogue en face à face.
  - Un logiciel opérationnel est la principale mesure d’avancement.
  - Les processus Agiles encouragent un rythme de développement soutenable. Ensemble, les commanditaires, les développeurs et les utilisateurs devraient être capables de maintenir indéfiniment un rythme constant.
  - Une attention continue à l'excellence technique et à une bonne conception renforce l’Agilité.
  - La simplicité – c’est-à-dire l’art de minimiser la quantité de travail inutile – est essentielle.
  - Les meilleures architectures, spécifications et conceptions émergent d'équipes autoorganisées.
  - À intervalles réguliers, l'équipe réfléchit aux moyens de devenir plus efficace, puis règle et modifie son comportement en conséquence.
]

== La méthodologie SCRUM
Le terme "*Scrum*" signifie "mêlée" en français.

Cette méthode s'appuie sur le découpage des projets en itérations appelées  "sprints" durant de 2 à 4 semaines.

#image("/assets/image-124.png")

#def("Daily meeting (ou stand up)")[
  Mini réunion de 15 minutes maximum où chacun dit ce qu'il a fait la veille, ce qu'il fait aujourd'hui et si il a des difficultés.
]

#def("Backlog produit")[
  La liste priorisée de toutes les _user stories_ d'une application
]

Scrum définit trois types d'intervenants :
- le "*Product Owner*" qui porte la vision du produit à réaliser (et représente généralement le client).
- le "*Scrum Master*" garant de l'application de la méthodologie Scrum.
- L'équipe de développement qui développe le produit.

Quels sont les *avantages* ($approx$8-10) et *inconvénients* ($approx$5) d'une approche agile de type SCRUM par rapport à une méthode plus classique classique ?

*Avantages* :
- Le choix des tâches à réaliser rend le travail plus efficace pour les développeurs car ils peuvent choisir des aspects sur lesquels ils sont à l'aise/compétents/qu'il aiment et ils sont plus motivés.
- Bonne capacité d'adaptation/flexibilité au besoin du client qui peut changer (avec son feedback).
- Partage des idées dans les daily meetings entre les membres de développement $->$ améliore le fonctionnement de l'équipe.
- Plus efficace/rentable car moins de travail pouvant être gâché si jamais le besoin change où n'existe plus.
- Meilleure conformité aux critères du client (Le client donne son retour sur l'état actuel et permet de garder le cap vers ce qu'il a besoin).
- Bonne visibilité du point de vue du client car il voit à chaque fin de sprint où en est le projet. (une version fonctionnelle est déjà disponible à la fin du premier sprint)
- Moins de documentation de suivi de à rédiger.

*Inconvénients* :
- Mauvaise vision globale du projet à long terme car les fonctionnalités sont ajoutées au fur et à mesure.
- Si le client est indécis, cela peut être très embêtant (un gros frein).
- Risque de devoir revenir en arrière et de modifier ce qui a déjà été fait, et de polluer la base de code.
- Le temps est restreint dans la durée du sprint (pas de possibilité de faire de tâche plus longue)
- Les tests sont élaborés au fur et à mesure du projet, et donc ne peuvent pas tester les parties non réalisées, et doivent ainsi potentiellement être refait.
- La charge de travail importante durant les sprints qui génère du stress.
- La documentation réduite car on n'a pas tout le cahier des charges.
- Le client doit être beaucoup présent et investir de son temps.
- Les personnes trop expérimentées et récalcitrantes ou débutantes sont un frein majeur.

= Critères "INVEST" de _user stories_

#table(
  columns: (20%, 80%),
  "Independant", "Une US doit se suffire à elle-même et ne doit pas dépendre d’une autre US.",
  "Negociable", "Toute US n’est pas figée mais peut être (re)discutée.",
  "Valuable", "Chaque US doit apporter une valeur ajoutée, sinon elle n’a aucun intérêt.",
  "Estimable", "Pour une US, on doit pouvoir estimer l’effort à fournir pour la concrétiser.",
  "Small", "Une US doit avoir la plus petite taille possible.",
  "Testable", "Chaque US doit pouvoir être testée.",
)

== User story \#12
*Template* : En tant qu'organisateur, je veux pouvoir saisir mes identifiants personnels afin d’accéder à l’espace privé (back office) des organisateurs.

*Scénario nominal* : affichage d'une page web contenant un formulaire dont les champs sont "pseudo", "mot de passe", et un bouton "se connecter". Lorsque l'utilisateur appuie sur "se connecter", que le couple utilisateur/mot de passe existe dans la base de donnée et que son compte est activé, il est redirigé dans la partie "back office".

*Scénarios non nominaux* :
- Si le pseudo de l'utilisateur n'est pas dans la base de donnée, alors il est redirigé vers la page de connexion et un message proposant de créer un compte s'affiche.
- Si le mot de passe ne correspond pas au mot de passe dans la base de données, il est redirigé vers la page de connexion et un message indique que le couple identifiant/mot de passe est incorrect.
- Si le compte n'est pas activé, il est redirigé vers la page de connexion et un message affiche que la connexion n'est pas possible.
- Si l'utilisateur entre l'url du back office mais ce dernier ne s'est pas connecté, alors il est redirigé vers la page de connexion.

== User story \#2
*Template* : En tant que visiteur, je veux pouvoir lors des 3 heures de visite autorisées ouvrir le livre d'or afin de laisser mon commentaire (/ modifier mon commentaire / supprimer mon commentaire).

*Scénario nominal* : Affichage d'un formulaire permettant d'entrer le numéro du ticket et son mot de passe. Ensuite, si le ticket n'est pas déjà associé à un commentaire, on affiche un formulaire avec l'email du visiteur et le texte du commentaire à remplir.

*Scénarios non nominaux* :
- Si la durée des 3h de validité a été dépassé, un message d'erreur apparaît indiquant qu'il n'est plus possible de mettre en ligne un commentaire.
- Si le mot de passe est incorrect ou si le ticket n'existe pas, on également un message d'erreur qui nous indique que les identifiants sont invalides.
- Si le ticket a déjà servi à publier un commentaire, et que nous sommes toujours dans la durée des trois heures, alors on affiche le contenu de ce commentaire et on ajoute un bouton pour le modifier et un pour le supprimer.
- Si le visiteur n'a jamais publié de commentaire, alors on affiche un formulaire pour lui créer un profil de visiteur et on l'ajoute dans la table `t_visiteur_vis`

*Requête(s) MariaDB à préparer* :
- Requête permettant de vérifier si il existe un commentaire associé au ticket.
- Requête permettant de récupérer la date d'émission et le mot de passe du ticket
- Requête permettant d'afficher le contenu du commentaire (si il existe déjà).
- Requête permettant d'insérer un nouveau commentaire.
- Requête permettant d'insérer un nouveau visiteur.

== User story \#8
*Template* : En tant que visiteur, je veux pouvoir cliquer sur une œuvre du catalogue afin de visualiser sa fiche descriptive et connaître son prix.

*Scénario nominal* : Affichage de toutes les oeuvres disponibles à la vente, puis lorsque l'utilisateur clique sur un œuvre, affichage d'une page contenant les caractéristiques d'une œuvre en vente ainsi que son prix en €.

*Scénarios non nominaux* :
- Si l'œuvre en question a déjà été vendue, alors un message d'avertissement indique qu'elle n'est plus à vendre et son prix n'est pas affiché.
- Si l'id de l'œuvre n'existe pas ou si l'œuvre a été retirée du catalogue pour un autre motif (comme non respect des règles de l'exposition), alors un message d'erreur est affiché indiquant que l'œuvre n'est pas disponible.
- Si il n'y a aucune œuvre dans le catalogue, il y a un message dans le menu du catalogue "Aucune œuvre à vendre".

*Requête(s) MariaDB à préparer* :
- Requête permettant d'afficher les informations générales de toutes les œuvres du catalogue.
- Requête permettant de sélectionner les caractéristiques et le prix d'une oeuvre dont on connait l'identifiant.

= Architecture
// TODO : faire les requêtes des sprints 1 & 2.
#def("Machine serveur")[
  Ordinateur sur lequel on a installé au moins une application serveur.
]

#def("Application serveur")[
  Programme exécuté sur une machine qui offre des services à des applications clientes, _souvent distantes_, qui lui font des demandes/requêtes.
]

#def("Application cliente")[
  Programme exécuté sur une machine qui est capable de faire une demande à une application serveur qui va lui répondre.
]

Comment appelle-t-on une architecture informatique basée sur des applications serveur et clientes ? $->$ Une *architecture client/serveur*

Voici un schéma de l'architecture de notre site :

#image("/assets/schéma_backend.drawio.svg")

Pourquoi CodeIgniter 4 ?
- Libre et gratuit
- Léger
- Performant
- Permet de faire des requêtes avec un driver.
- Installable facilement sur machine serveur
- Pas besoin d'utiliser d'ORM.

= Modèle MVC

- le fichier `Db_model` sera entièrement commenté avec le nom/prénom/année de création (automne 2026)/nom de l'application.
- Les fonctions membres seront regroupées (ex : toutes les fonctions concernant la manipulation des comptes)
- Les noms des fonctions membres des Models on un terme qui commence un anglais. (mais pas les nom des Controllers)

= Création du README

Il faut *imprimer* le README et l'avoir le jour de la présentation. Il faut garder :
- Les mots de passe des utilisateurs (plusieurs pour chaque rôle)
- Les plans de tests (celui qu'on a fait et celui qu'on a reçu)

= Préparation des codes SQL-PSM

Il faut préparer :
- Préparez plusieurs vues pour votre base de données (au moins une vue par étudiant·e, deux vues maximum).
- Préparez plusieurs fonctions pour votre base de données (au moins une fonction par étudiant·e qui sera à utiliser dans le code PHP de l’application Web).
- Préparez plusieurs procédures pour votre base de données (au moins une procédure par étudiant·qui sera à utiliser dans le code PHP de l’application Web).
- Préparez plusieurs triggers pour votre base de données (au moins 2 déclencheurs par étudiant·e).

#attention[
  Ne pas utiliser les fonctions déjà corrigées !!!
]

= Ce qu'il faut retenir pour l'examen

Exécution d'une requête SQL :
- *Plusieurs lignes* de résultat
  ```php
  <?php
  getResultArray()
  foreach($array as $resultat) {
    echo $resultat['colonne']$
  }
  ?>
  ```
- *Une seule ligne* de résultats
  ```php
  <?php
  getRow()
  echo $resultat->colonne ?>
  ```

= Structure de fichiers

Il faut faire attention à :
- Créer des dossier pour `V1_0`, `V1_1`, ...
- Faire un gitignore sur `writable`.
- Synchroniser avec git.
