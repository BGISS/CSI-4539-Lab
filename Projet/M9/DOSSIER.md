# Dossier d'équipe — M9

Voir `MATRICE.md` pour la matrice exigences↔preuves (fiche par exigence).

## 1. Échéancier

| Date    | Jalon                                        |
| ------- | -------------------------------------------- |
| 17 nov. | Lancement du projet                          |
| 24 nov. | Séance 1 — banc, R1–R4, politique amorcée    |
| 1 déc.  | Séance 2 — R5–R8, **démonstration phase 1**  |
| 4 déc.  | Gel de la phase 1 (étiquette Git `phase1`)   |
| 8 déc.  | Séance 3 — M7/M8, **démonstration phase 2**  |
| 9 déc.  | Remise du dossier final + bilans individuels |

## 2. Répartition des tâches

|                        | Phase 1 (volet réseau)                          | Phase 2 (moniteur)                                       |
| ---------------------- | ----------------------------------------------- | -------------------------------------------------------- |
| Tanya Priyanka Pyndiah | R1–R4 (banc, captures, anomalie, détection)     | M1–M5 (moniteur prouvé)                                  |
| Girish Bissessur       | R5–R8 (politique, règles, décision, conformité) | M6–M9 (paquet privé + C, banc d'essai, portage, dossier) |

## 3. Rotation des rôles (conception / preuve / validation)

> Les trois rôles — **conception** (spécifier la propriété et écrire le code),
> **preuve** (décharger les obligations avec GNATprove) et **validation**
> (éprouver sur le banc / relire) — alternent d'une séance à l'autre. À la fin,
> chaque membre a tenu les trois rôles et a **spécifié, prouvé ou diagnostiqué
> au moins une propriété**.

| Séance      | Tanya Priyanka Pyndiah                                    | Girish Bissessur                                           |
| ----------- | --------------------------------------------------------- | ---------------------------------------------------------- |
| 1 (24 nov.) | Conception + **diagnostic** (captures R1–R2, anomalie R3) | Conception (politique R5, squelette du moniteur)           |
| 2 (1 déc.)  | Validation (revue par les pairs, conformité)              | **Preuve** (R7, refus par défaut) + conception (règles R6) |
| 3 (8 déc.)  | **Preuve** (M1–M5, niveau 2)                              | Validation (banc d'essai M7, portage M8)                   |

**Propriété spécifiée / prouvée / diagnostiquée par chaque membre** (exigence L5-E) :

- **Girish Bissessur** : prouvé R7 (refus par défaut) et M6 (`Monitor_Component`).
- **Tanya Priyanka Pyndiah** : prouvé M1–M5 (validation, liste blanche, non-perte
  d'audit, débit) ; diagnostiqué l'anomalie réseau (R3).

## 4. Journal des décisions et traitement d'un désaccord

Décisions marquantes :

- Choix d'une politique **liste blanche / refus par défaut / à états** (axe 1 et 2 comparés, R5).
- Moniteur conçu comme **gardien de la gestion du pare-feu** (commandes `Show/Reload/Add/Delete`… ou `View_Status/List_Logs/Set_Config/Shutdown`).
- File d'audit : **écrasement de la plus ancienne**, débordement signalé (M3).
- **Répartition M6–M9 / M1–M5 revue** après discussion pour équilibrer la charge.
- **Portage Windows (M8) par intégration continue** : les deux membres étant sur
  Mac, le volet Windows/GNAT est réalisé sur un runner GitHub Actions `windows-latest`
  (x86-64 natif) qui compile, **prouve** (flow + niveau 2) et exécute le composant et
  le banc d'essai; le volet Linux/GNAT reste sur la VM SEED. Approche **confirmée
  avec l'assistant** avant mise en œuvre.

Traitement d'un désaccord — **comportement de la file d'audit au débordement
(M3).** Les deux membres divergeaient sur ce qui doit arriver une fois les 256
entrées atteintes :

- **Position de Tanya** — _refuser_ les nouvelles décisions et figer la file, afin
  de préserver intacte la plus ancienne trace d'audit (le début d'une attaque).
- **Position de Girish** — _écraser la plus ancienne_ (file réellement circulaire),
  afin de toujours conserver les décisions les plus récentes, les plus utiles au
  diagnostic en temps réel.

Chacune satisfait une interprétation différente de « aucune perte silencieuse ».
**Résolution** : nous avons retenu la file **circulaire (écrasement de la plus
ancienne)**, mais en ajoutant un indicateur `Overflowed` positionné dès le premier
écrasement et prouvé par GNATprove. Ainsi la perte est **signalée** et jamais
silencieuse, ce qui réconcilie les deux exigences : on garde les décisions récentes
_et_ le dossier sait qu'un débordement a eu lieu. Ce choix est consigné au §4 des
décisions et documenté dans la fiche M3.
