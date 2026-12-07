# Portage Windows/GNAT ↔ Linux/GNAT — M8

## 1. Les deux plateformes

|                      | **Windows/GNAT**                                                               | **Linux/GNAT**                                            |
| -------------------- | ------------------------------------------------------------------------------ | --------------------------------------------------------- |
| Hôte                 | Runner GitHub-hébergé `windows-latest`, **x86-64 natif** (pas d'émulation ARM) | VM SEED (Ubuntu) — environnement de référence de l'équipe |
| Obtention des outils | Alire (`setup-alire`), outils appelés via `alr exec`                           | Alire (chaîne GNAT FSF + gprbuild + GNATprove)            |
| GNAT                 | `13.2.0`                                                                       | _[VM : `gnat --version`]_                                 |
| gprbuild             | `22.0.0` (x86_64-w64-mingw32)                                                  | _[VM]_                                                    |
| gcc                  | `13.2.0`                                                                       | _[VM]_                                                    |
| GNATprove            |                                                                                | _[VM]_                                                    |

Le moniteur est enveloppé d'un manifeste Alire minimal (`Projet/Moniteur/alire.toml`)
qui fournit GNAT et GNATprove de façon identique sur les deux plateformes.

## 2. Commandes (reproductibilité)

**Windows** — exécutées par le flux `.github/workflows/portage-windows.yml`
(chaque outil est lancé via `alr exec` pour activer l'environnement Alire) :

```
alr -n build                                             # compile monitor.gpr
alr exec -- gnatprove -P monitor.gpr --mode=flow
alr exec -- gnatprove -P monitor.gpr --mode=prove --level=2
alr exec -- gcc -O2 -Wall -o m7/harness.exe m7/harness.c m7/monitor.c
./m7/harness.exe ; python m7/harness.py
```

**Linux** — sur la VM SEED, dans `Projet/Moniteur/` :

```
gprbuild  -P monitor.gpr
gnatprove -P monitor.gpr --mode=flow
gnatprove -P monitor.gpr --mode=prove --level=2
cd m7 && gcc -O2 -Wall -o harness harness.c monitor.c
./harness ; python3 harness.py
```

## 3. Tableau comparatif (une page)

| Critère                                                 | Windows/GNAT                         | Linux/GNAT                           |
| ------------------------------------------------------- | ------------------------------------ | ------------------------------------ |
| `gprbuild` / `alr build`                                | **OK**                               | **OK**                               |
| Exécution du moniteur (`main`)                          | **OK**, verdicts attendus            | **OK**, verdicts attendus            |
| GNATprove — mode **flow**                               | **OK** · _[__ s]_                    | **OK** · _[__ s]_                    |
| GNATprove — **prove niveau 2** (obligations déchargées) | **100 %** · _[__ s]_                 | **100 %** · _[__ s]_                 |
| Harnais **C** — entrées dangereuses                     | **toutes refusées, 0 à tort admise** | **toutes refusées, 0 à tort admise** |
| Harnais C — saturation file d'audit                     | `count=256, overflowed=1`            | `count=256, overflowed=1`            |
| Harnais C — saturation limiteur de débit                | `10 admises / 5 refusées`            | `10 admises / 5 refusées`            |
| Harnais **Python** — concordance C↔Python               | **OUI**                              | **OUI**                              |
| Messages / avertissements des outils                    | _[aucun / …]_                        | _[aucun / …]_                        |

## 4. Adaptations nécessaires

- **Aucune modification du code source** du moniteur SPARK/Ada ni du harnais C :
  les deux se recompilent et se prouvent tels quels → portabilité confirmée.
- **Nom de l'exécutable** : `main` / `harness` sous Linux, `main.exe` /
  `harness.exe` sous Windows. Le harnais Python détecte automatiquement `.exe`
  (`os.name == "nt"`) pour lancer la version C et comparer les verdicts.
- **Appel des outils via `alr exec`** sous Windows : la chaîne GNAT installée par
  Alire n'est pas placée sur le `PATH` du runner ; `alr exec` active
  l'environnement (GNAT, gprbuild, gcc, GNATprove) de manière fiable.
- `python` (Windows) vs `python3` (Linux).

## 5. Remarque exigée

Une **machine virtuelle n'est pas une plateforme matérielle distincte.** Les deux
cibles sont virtualisées (VM SEED côté Linux ; runner infonuagique côté Windows) :
les temps relevés reflètent des **chaînes d'outils** différentes, non un matériel
différent. Le portage démontre que le même code source se compile, **se prouve à
100 %** et s'exécute avec les **mêmes verdicts** sous Windows/GNAT et Linux/GNAT.

---
