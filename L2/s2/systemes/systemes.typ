#import "../../../common/template.typ": *

#show: template.with(
  cours: "Systèmes d'exploitation",
  auteur: "Raphaël Glet",
  niveau-scolaire: "Licence 3",
  semestre: "Semestre 5",
  annee: "2025-2026",
)

= Introduction aux systèmes d'exploitation

#def(
  "Pseudo-parallélisme",
)[*pseudo-parallélisme* : Apparu en 1962 au moment où il faut partager les ressources sur les machines de calcul, il alterne entre plusieurs programmes et donne l'illusion pour l'utilisateur que ces programmes tournent en même temps.]

#def(
  "Système d'exploitation",
)[*Système d'exploitation* : Logiciel qui gère la machine physique. Il a plusieurs objectifs :]
- Offrir aux applications une vision abstraite de la machine.
- Protège les programmes utilisateurs les uns des autres.
- Protège la machine contre des erreurs de programmation.

Un *système d'exploitation* a pour fonctionnalités :
- Gestion des tâches.
- La gestion de la mémoire.
- Le système de fichiers.
- Les entrées sorties.
- Les réseaux d'ordinateurs.
- Les systèmes répartis.
- Les systèmes de fenêtrage graphiques.
- Des outils destinés aux utilisateurs pour fournir une interface d'accès au système. (Ex : les programmes sur Linux `ls`, `top`, `bash`)
#rk[
  On dit qu'on a un *système en couches*, avec tout en bas le matériel et périphérique. Au-dessus le noyau (Kernel) et les drivers. Au-dessus les appels systèmes qui font la communication entre le kernel et la couche du dessus : les programmes. Illustration ci-dessous :
  #figure(caption: [Système en couches])[
    #image("/assets/image-54.png")
  ]
]

#def(
  "Noyau (kernel)",
)[*Noyau/kernel* : désigne le cœur du système d'exploitation. Il est activé de plusieurs manières différentes :]
- Au démarrage de la machine à l'issue de la séquence de *boot*.
- Via un appel système (lorsqu'on crée un fichier, termine un processus)
- Lors d'évènements signalés par le matériel (_interruptions_).

#def("Amorçage (boot)")[*Amorçage du système* -- *boot* : ]
On initie le lancement de la machine à travers un "mini" OS présent en ROM : le BIOS sur PC, qui permet de charger et d'initialiser le système dans la RAM.



= Les processus -- La structure des processus

#def(
  "Programme",
)[Un *programme* est un ensemble d'instructions. Il est statique, il n'utilise aucune ressource dans la machine tant qu'il n'est pas lancé. Lorsqu'on le lance, il devient un *processus*.]

#def(
  "Processus",
)[Un *processus* est un programme en cours d'exécution. Il est identifié de façon unique par un numéro unique *pid* (process id). Il inclut le code et les ressources dont il a besoin pour s'exécuter. Il peut interagir avec, ou créer d'autres processus.]

#rk[Il existe des processus systèmes e des processus utilisateurs.]

#rk[
  *Analogie* : On peut faire l'analogie avec un médecin à l'hôpital :

  Le médecin -- processeurs \
  les patients à traiter -- les processus \
  Les protocoles médicaux -- les programmes
]

Programmes de regarder les processus : `top`, `htop`, `btop`, ...
```sh
    PID USER      PR  NI    VIRT    RES    SHR S  %CPU  %MEM     TIME+ 
   3462 raphael   20   0 9209612 292024 147160 S   5.0   0.9   1:04.14 
     62 root      20   0       0      0      0 I   3.3   0.0   0:18.74 
   8144 raphael   20   0 1411.8g 519172 121072 S   2.3   1.6   2:22.44 
   8077 raphael   20   0   33.1g 161384 111392 S   2.0   0.5   0:31.66 
  17730 raphael   20   0 1829476 104440  83672 S   2.0   0.3   0:00.41 
   8015 raphael   20   0 1394.2g 266900 175364 S   1.0   0.8   0:15.31 
  17781 root      20   0       0      0      0 I   0.7   0.0   0:00.03 
    954 root      20   0       0      0      0 I   0.3   0.0   0:00.77 
   6268 raphael   20   0 3359764 554940 136216 S   0.3   1.7   0:36.62 
   8535 raphael   20   0 1393.9g 200144  89096 S   0.3   0.6   0:15.71 
  17853 raphael   20   0  235812   6164   3940 R   0.3   0.0   0:00.03 
      1 root      20   0   41736  22176  11976 S   0.0   0.1   0:01.77 
      2 root      20   0       0      0      0 S   0.0   0.0   0:00.00 
      3 root      20   0       0      0      0 S   0.0   0.0   0:00.00 

```
_On fait l'hypothèse dans la suite d'une machine monoprocesseur (1 coeur)_

Un processus peut avoir 3 états :
- *Prêt* : le processus est prêt à s'exécuter.
- *Élu* : le processus s'exécute.
- *Bloqué* : le processus attend une ressource. (E/S, clavier, paquet réseau, ...)

Dans une machine monoprocesseur :
- À un instant $t$, *un seul processus peut être actif*
- Les autres processus pourront être soit *PRÊT*, soit *BLOQUÉ*

On a les règles suivantes :
- Un programme est initialisé à l'état *prêt*
- Quand un processus élu se *termine* ou est *bloqué*, le noyau élit un nouveau processus parmi les *prêts*.
- Une fois que l'E/S est terminée, le processus *bloqué* redevient *prêt*.

Voici un schéma illustratif :
#figure(caption: [Transitions possibles entre les états d'un processus])[
  #fletcher.diagram({
    let n = node.with(stroke: 0.4pt, shape: circle, radius: 25pt)
    let r = 70pt
    n((90deg, r), "Prêt", name: "p")
    n((-30deg, r), "Élu", name: "e")
    n((-150deg, r), "Bloqué", name: "b")
    node((-100pt, 70pt), "Création", name: "c")

    edge(label("p"), label("e"), "-|>", label: "Élection", bend: 30deg, label-angle: -55deg)
    edge(label("e"), label("b"), "-|>", bend: 30deg)
    edge(label("b"), label("p"), "-|>", bend: 30deg, label: text(size: 8pt, "Réveil (fin E/S)"), label-angle: 55deg)

    edge(label("e"), (100pt, -35pt), (100pt, 70pt), label("p"), "-|>", label: "fin quantum")

    edge(label("c"), label("p"), "-|>")
  })
]

#def(
  "Ordonnanceur",
)[Un *ordonnanceur* est un composant *critique* faisant partie du noyau, qui *élit les processus*. Il est actuellement basé sur l'algo _Completely Fair Scheduler_ (CFS). Il est en amélioration/évolution constante.]

Il est important pour les raisons suivantes :
- *Optimisation* pour utiliser efficacement le CPU.
- *Réactivité* pour assurer une réponse rapide.
- *Équité* pour répartir justement le temps entre les processus.
- *Multitâche* pour gérer plusieurs programmes en même temps.

Au lancement du système, il n'existe qu'un seul processus : le processus 0 (swapper/scheduler)

Les processus sont représentés de manière *arborescente* (sous forme d'arbre).

Il existe plusieurs zones de stockage des données :
- La zone de *code* : les instructions machine du programme.
- La zone de *données* : les variables *globales* du programme
- La zone de *pile* : adresse des appels, paramètre et variables *locales*

#def(
  "Contexte d'un processus",
)[Un *contexte* d'un processus contient les informations pour reprendre l'exécution d'un processus, soit :]
+ Contenu de la mémoire principale (code, données, pile)
+ État du processus
+ État des registres du processus
+ État des fichiers ouverts

#rk[
  2., 3. et 4. sont regroupés dans le *BCP* (bloc de contrôle du processus)
]

$->$ La plupart des attributs d'un processus à sa création sont hérités du processus père

La commande `ps` permet d'afficher les processus appartenant à la même session que le processus shell depuis lequel la commande est traitée. `ps -e` permet d'afficher tous les processus.

Exemple de sortie :
```bash
    PID TTY          TIME CMD
      1 ?        00:00:04 systemd
      2 ?        00:00:00 kthreadd
      3 ?        00:00:00 pool_workqueue_release
      4 ?        00:00:00 kworker/R-rcu_gp
      5 ?        00:00:00 kworker/R-sync_wq
      6 ?        00:00:00 kworker/R-kvfree_rcu_reclaim
      7 ?        00:00:00 kworker/R-slub_flushwq
      8 ?        00:00:00 kworker/R-netns
     10 ?        00:00:00 kworker/0:0H-events_highpri
     13 ?        00:00:00 kworker/R-mm_percpu_wq
     15 ?        00:00:00 ksoftirqd/0
     16 ?        00:00:12 rcu_preempt
     17 ?        00:00:00 rcu_exp_par_gp_kthread_worker/0
     18 ?        00:00:00 rcu_exp_gp_kthread_worker
     19 ?        00:00:00 migration/0
```

Un *processus* peut se dupliquer par la fonction :
#codly-init[
  ```c
  pid_t fork(void)
  ```
]
$arrow.hook$ Celle-ci crée un nouveau processus.

Elle retourne :
$
  cases(
    -1 "  " & "En cas d'échec",
    0 & "Si on est dans le processus crée",
    >0 & "Le pid du processus créé"
  )
$

On peut *terminer* un processus en utilisant la fonction `exit` :
#codly-init[
  ```c
  void exit(int status)
  ```
]
$->$ Équivalent à un `return 0;` dans le main.

#attention[
  L'appel ne supprime pas immédiatement le processus. Il passe d'abord en mode *zombie*
]

Schéma illustratif des deux scénarios possibles :
#figure(caption: [Synchronisation père-fils])[
  #image("/assets/image-58.png")
]

La fonction `wait` va attendre qu'un processus enfant termine (n'importe lequel) et renvoyer sa sortie. L'enfant pourra alors sortir du mode *zombie*.

#codly-init[
  ```c
  pid_t wait(int *stat_loc);
  ```
]
#rk[
  On peut mettre `NULL` en paramètre si on s'en fout de la sortie.
]

$arrow.hook$ Si on veut attendre un processus particulier, on peut utiliser `waitpid`

#codly-init[
  ```c
  pid_t waitpid(pid_t pid, int *stat_loc, int options);
  ```
]

On peut également représenter la création de processus avec un schéma



#def(
  "Recouvrement",
)[*Recouvrement* : moyen de *remplacer* le programme du processus par un autre (comme `ls`, `cp`, ...) $->$ On remplace le code + les données par ceux d'un nouvel exécutable.]

$->$ Syntaxe en C :
#codly-init[
  ```c
  int excelp(char* p, char* a0, char* an, NULL)
  ```
]

Avec :
- p : chemin d'accès de l'exécutable
- $a_0$ : nom du programme
- $a_1, ..., a_n$ : les arguments du programme

#attention[
  Le processus *remplace* bien le programme actuel, comme indiqué précédemment.
]

= Entrées/sorties sous Unix

Les entrées/sorties se font via des appels système au noyau. \
$->$ Permet d'offrir une abstraction au programmeur. \
$->$ Protège le système contre les erreurs/attaques (par exemple si on écrit dans des mauvais endroits dans la mémoire)

Dans Unix, on a la même interface pour tous les types d'entrée/sortie : *TOUT EST UN FICHIER*. \
$arrow.hook$ L'approche repose sur la notion de *descripteur de fichier*.

#def(
  "Descripteur de fichier",
)[Un *descripteur de fichiers* (_file descriptor_ ou fd) est un *identifiant interne* par le système pour les fichiers ouverts. Il sert de *clé* pour accéder aux infos d'accès au fichier. En Unix, c'est un entier supérieur à 0.]

#exemple[
  Exemples de fd :
  #figure(caption: [Descripteurs de fichiers spéciaux])[
    #table(
      columns: (auto, auto, auto),
      [fd], [Nom], [Rôle],
      [0], [stdin], [entrée standard (clavier)],
      [1], [stdout], [sortie standard (écran)],
      [2], [stderr], [sortie erreur],
    )
  ]
]
== Ouverture d'un fichier/périphérique
Pour ouvrir un fichier/périphérique/...

#codly-init[
  ```c
  #include <sys/types.h>
  #include <sys/stat.h>
  #include <fcntl.h>
  int open(const char* pathname, int flags);
  int open(const char* pathname, int flags, mode_t mode);
  ```
]

$arrow.hook$ en cas de *succès*, retourne un *descripteur de fichier* qui servira pour les opérations d'E/S. \
$arrow.hook$ en cas d'*erreur*, retourne *-1*.

Les *arguments* de la fonction sont :
- `pathname` : chemin d'accès du fichier
- `flags` : spécifie le mode d'accès (`O_RDONLY`, `O_WRONLY`, `O_APPEND`, ...)
- `mode` : représente les droits d'accès (propriétaire, groupe, autre -- `read`, `write`, `execute`)

$->$ Il ne faut pas oublier de `close` le fichier !
```c
int close(int fd);
```
$arrow.hook$ Renvoie *-1* en cas d'erreur.

== Lecture écriture dans un fichier
Maintenant qu'on a ouvert un fichier, on dispose de deux fonctions pour lire/écrire dedans :

```c
ssize_t read(int fd, void *buf, size_t count);
ssize_t write(int fd, const void *buf, size_t count);
```
Elles ont les _mêmes paramètres_ (le mot-clé const signifie juste qu'on ne va pas écrire dans `buf`).

Les *arguments* sont les suivants :
- `fd` : le descripteur du fichier.
- `buf` : un tampon (un espace mémoire) pour stocker les données.
- `count` : la taille maximale à lire.

Et la fonction *renvoie* :\
$arrow.hook$ pour `read`, le nombre d'octets lus, 0 en fin de fichier et -1 en cas d'erreur. \
$arrow.hook$ pour `write` : le nombre d'octets écrits, -1 en cas d'erreur.

= Communication inter-processus

Les *processus* peuvent avoir envie de communiquer dans deux cas :
- Pour échanger des *données*.
- Pour signaler des *événements*.

$->$ Il existe deux moyens de communiquer entre deux processus :
- Via des *fichiers* (un peu crade)
- En utilisant les *services de communication inter-processus* (IPC) de l'OS

Il existe *plusieurs* techniques :
- Les *signaux*.
- Les *tubes*.
- ...

== Signal

#def(
  "Signal",
)[Un *signal* est un *mécanisme asynchrone* de *communication* utilisé par l'OS. Il permet au noyau ou a d'autres processus de transmettre une information ou une demande (ex : interruption, fin d'exécution). Celui-ci interrompt l'exécution du processus, et ce dernier déclenche une action en réponse.]

#exemple[
  `SIGINT`, `SIGKILL`, `SIGSEGV`, ...
]

Cycle de vie d'un signal :
- Émission :
  - par l'OS à cause d'une erreur d'exécution
  - par un processus
- Envoi $->$ le signal est *envoyé* au processus cible par son *PID*
- Réception : processus destinataire notifié du signal
  - Action par défaut : terminaison, core dump, ...
  - Action personnalisée : définie par la fonction `signal`.

La fonction `signal` permet d'associer un handler à un type de signal.

```c
#include <signal.h>
void (*signal(int sig, void (*handler)(int)))(int);
```
Avec :
- `sig` : type de signal (`SIGINT`, `SIGTERM`, ...)
- `handler` : pointeur de fonction sur le handler (callback). Pour l'ignorer, on peut mettre `SIG_IGN` (_signal ignore_).


== Introduction aux tubes

#def(
  "Tube",
)[Un tube permet le *transfert* de *flux de données* entre processus. Il est utilisé pour des commandes `shell`.]
#exemple[
  `a | b`
]

#figure(caption: [Écriture dans un tube])[
  #image("/assets/image-59.png")
]

Il existe deux catégories de tubes :
- Tubes *nommés* : pour l'échange entre processus *quelconques*.
- Tubes *anonymes* : pour l'échange entre processus *parent/enfant*.

=== Tubes nommés

Les tubes *nommés* possèdent un *nom* dans un système de fichier, comme `/tmp/montube`.
- Ils sont identifiés comme un *fichier spécial* avec des permissions Unix. $->$ accès *limité* aux utilisateurs autorisés.
- Ils existent tant qu'ils ne sont pas *supprimés manuellement* (donc utilisables même après la *fin* d'un processus).

Pour *créer* un tube nommé en C :
```c
#include <sys/stat.h>
int mkfifo(const char* path, mode_t mode);
```
Avec :
- `path` : chemin d'accès du fichier spécial associé au tube.
- `mode` : permission Unix associée au tube.
$->$ retourne -1 en cas d'erreur.

Pour *écrire* dans un tube nommé en C :
```c
int fd = open("tube", O_WRONLY); // écriture seule.
write(fd, buffer, taille);
```
- S'il n'y a pas de lecteur, retourne -1 et émet `SIGPIPE`.
- Retourne le nombre d'octets écrits.
#attention[
  Cette instruction bloque si le tampon est *plein* !
]

Pour *lire* dans un tube nommé en C :
```c
int fd = open("tube", O_RDONLY); // lecture seule.
int n = read(fd, buffer, taille);
```
#attention[
  Cette instruction bloque si le tampon est *vide* !
]
#exemple[
  utilisation en C :

  ```c
  #include <stdio.h>
  #include <sys/wait.h>
  int main(void) {
    const char *fifo = "/tmp/myfifo";
    mkfifo(fifo, 0666); // Création du FIFO
    if (fork() == 0) { // Enfant : lecteur
      int fd = open(fifo, O_RDONLY);
      char buf[128];
      int n = read(fd, buf, sizeof(buf)-1);
      buf[n] = '\0';
      printf("Enfant a lu : %s\n", buf);
      close(fd);
      exit(0);
    } else {
      // Parent : écrivain
      int fd = open(fifo, O_WRONLY);
      write(fd, "Bonjour du parent!", strlen("Bonjour du parent!"));
      close(fd);
      wait(NULL);
      unlink(fifo);
    }
    return 0;
  }

  ```
]

=== Tubes anonymes

Les *tubes anonymes* sont utilisés entre *processus liés* (parent et enfant). Ils n'ont *pas* de *nom* et ne persistent pas après la fin du processus. Ils permettent la communication *unidirectionnelle*.

Voici comment se déroule la création d'un tube anonyme :
#figure(caption: [Utilisation d'un tube anonyme])[
  #image("/assets/image-60.png")
]

#rk[
  On pourrait maintenant se dire : _pourquoi_ fermer les extrémités inutiles ? Et bien, il y a plusieurs raisons :
  - Éviter le blocage de ```c read()```. En effet, cette fonction bloque tant qu'un descripteur en écriture est ouvert.
  - Économiser des ressources (chaque descripteur ouvert consomme de la mémoire système).
]

#exemple[
  utilisation en C :

  ```c
  #include <stdio.h>
  #include <stdlib.h>
  #include <sys/wait.h>
  #include <unistd.h>
  #include <string.h>

  int main(void) {
    int fd[2];
    if (pipe(fd) == -1) exit(1);
    pid_t pid = fork();
    if (pid == -1) exit(1);
    if (pid == 0) { // Processus enfant
      close(fd[1]);
      char buf[128];
      int n = read(fd[0], buf, sizeof(buf) - 1);
      if (n > 0) {
        buf[n] = '\0';
        printf("Enfant a lu : %s\n", buf);
      }
      close(fd[0]);
      exit(0);
    } else { // Processus parent
      close(fd[0]);
      char *msg = "Bonjour depuis le parent!";
      write(fd[1], msg, strlen(msg));
      close(fd[1]);
      wait(NULL);
    }
    return 0;
  }
  ```
  Sortie standard :
  ```
  Enfant a lu : Bonjour depuis le parent!
  ```
]
