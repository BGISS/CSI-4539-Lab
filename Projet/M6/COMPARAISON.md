# Comparaison Ada (état masqué, prouvé) ↔ C

## 1. Objet

- **Ada :** `Monitor_Component` — `type State is private` (limiteur + journal
  cachés), interface `Init` / `Process`, observateurs en lecture seule.
- **C :** `monitor.h` / `monitor.c` — `monitor_t` est un struct public ;
  l'état est entièrement visible et modifiable par l'appelant.

## 2. Tableau comparatif

| Critère                                      | Ada — paquet à état masqué (prouvé)                                 | C — struct + fonctions                                                                            |
| -------------------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| **Encapsulation de l'état**                  | `State` est privé ; l'appelant ne peut que `Init`/`Process`         | `monitor_t` public ; l'appelant lit **et écrit** tous les champs                                  |
| **Corruption d'état**                        | Impossible depuis l'extérieur                                       | `m->log.count = 9999;` compile et casse l'invariant                                               |
| **Bornes des indices**                       | `Client_Id` est `1..16` : indice hors borne **impossible (prouvé)** | `m->limiter.clients[client]` avec `client = 99` → **écriture hors borne (comportement indéfini)** |
| **Longueur d'entrée**                        | `String` porte sa longueur ; dépassement impossible                 | dépend de `len` passé par l'appelant → **lecture hors borne si faux**                             |
| **Débordement d'entier**                     | prouvé absent (sous-types bornés, `Count` plafonné)                 | non vérifié ; `count++` sans garde déborderait                                                    |
| **Invariants (non-perte, refus par défaut)** | **prouvés** par GNATprove (postconditions)                          | aucun ; un bug de `%` ou d'indice passe inaperçu                                                  |
| **Initialisation**                           | explicite (`Init`), vérifiée par l'analyse de flux                  | `memset` manuel ; un champ oublié = valeur indéterminée                                           |
| **Vérification**                             | statique, au niveau 2, 100 % des obligations déchargées             | aucune ; seulement l'exécution des essais                                                         |
| **Lignes de code (src)**                     | ~298 (contrats inclus)                                              | ~165                                                                                              |
| **Taille binaire (essai)**                   | —                                                                   | ~5,3 Ko (`size`)                                                                                  |

## 3. Cas concrets que SPARK empêche et que le C autorise

1. **Indice client hors borne.** En C, `monitor_process(m, …, client = 99, …)`
   indexe `clients[99]` au-delà du tableau (16 cases) : écriture hors borne,
   comportement indéfini, aucune erreur de compilation. En Ada, `Client_Id`
   (`1..16`) rend l'appel impossible et GNATprove le prouve.
2. **Corruption directe de l'état.** En C, rien n'empêche
   `m->log.head = -1;` ou `m->log.count = 999;`, ce qui fait écrire l'audit
   hors du tampon. En Ada, `State` est privé : le journal n'est accessible
   qu'au travers de `Record_Decision`, dont les invariants sont prouvés.
3. **Perte d'audit silencieuse.** En C, une erreur dans la gestion de `head`
   ou du drapeau de débordement perdrait des entrées sans trace. En Ada, la
   postcondition de `Record_Decision` prouve qu'un débordement est **toujours
   signalé** (drapeau `Overflowed`).

## 4. Deux instances simultanées

Les deux versions n'utilisent **aucun état global** : une instance = une valeur
de `State` (Ada) ou de `monitor_t` (C). L'essai `test_two_instances` crée deux
instances A et B, les sollicite indépendamment et confirme que leurs journaux et
leurs limiteurs n'interfèrent pas (A : 4 entrées ; B : 15 entrées). Résultats
identiques côté Ada et côté C.

## Conclusion

Les deux versions se comportent identiquement sur les entrées légitimes. La
différence est entièrement dans les **garanties** : la version Ada masque son
état et **prouve** l'absence d'erreur d'exécution, la non-perte d'audit et le
refus par défaut ; la version C offre la même fonctionnalité mais **aucune**
de ces garanties, l'encapsulation et la preuve sont précisément ce que le
paquet Ada apporte en plus.

---
