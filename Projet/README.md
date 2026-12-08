Tout se relance depuis ce dépôt : banc, règles, construction, preuve, essais.
Dépôt : `https://github.com/BGISS/CSI-4539-Lab`. Volet réseau figé à l'étiquette
`phase1` (`git checkout phase1`).

## 0. Prérequis

- **Docker** (banc SEED).
- **Chaîne GNAT FSF + gprbuild + GNATprove**, installés par **Alire** (`alr`).
  GNATprove est fourni via le manifeste `Projet/Moniteur/alire.toml`.
- Linux (VM SEED) ; le portage Windows est décrit en §5.

## 1. Phase 1 — banc réseau (R1–R8)

```bash
cd "Projet/R5-R8"
# Réglages noyau sur l'HÔTE (pas dans le conteneur) :
sudo modprobe nf_log_ipv4
sudo sysctl -w net.netfilter.nf_log_all_netns=1       # journaux netfilter visibles
sudo sysctl -w net.netfilter.nf_conntrack_tcp_loose=0 # conntrack strict
docker-compose up -d                                  # banc 2 zones + routeur
# Charger le pare-feu (chaîne FORWARD du routeur) :
docker exec -it seed-router bash /volumes/r6.sh
# Conformité (R8/T7) — tableau attendu vs observé + contre-exemple :
docker exec -it seed-router bash /volumes/r6_bad.sh   # variante fautive
bash r8.sh                                            # harnais de conformité
```

Les journaux de refus se lisent sur l'hôte : `sudo dmesg | grep DENY-`.

### Preuve de la fonction de décision (R7/T6)

```bash
cd "Projet/R5-R8/r7"
alr exec -- gnatprove -P decision.gpr --level=2       # AoRTE + refus par défaut
```

## 2. Phase 2 — moniteur (M1–M6, T8)

```bash
cd Projet/Moniteur
alr -n build                                          # compile monitor.gpr
./obj/main                                            # exécute le moniteur
alr exec -- gnatprove -P monitor.gpr --mode=flow      # analyse de flux
alr exec -- gnatprove -P monitor.gpr --mode=prove --level=2   # 100 % des VC
```

## 3. Banc d'essai (M7, T9)

```bash
cd Projet/Moniteur/m7
gcc -O2 -Wall -o harness harness.c monitor.c
./harness            # 34 entrées dangereuses refusées ; saturation file/limiteur
python3 harness.py   # réimplémentation Python + concordance C↔Python
```

Pour ajouter des entrées : déposer tout fichier dans `m7/corpus/` (chargé auto.).

## 4. Deux instances (M6)

```bash
cd Projet/M6/m6-c   # (ou l'emplacement de la version C)
make && ./test_two_instances   # A : 4 entrées, B : 15 — journaux indépendants
```

## 5. Portage Windows/Linux (M8, T10)

- **Windows** : pousser sur `main` déclenche `.github/workflows/portage-windows.yml`
  (runner `windows-latest`, x86-64 natif) — build + preuve niveau 2 + harnais.
  Résultats dans l'onglet **Actions**. Détails et tableau : `Projet/M8/PORTAGE.md`.
- **Linux** : les commandes des §2–§3 sur la VM SEED.

## 6. Notes

- Aucun `pragma Suppress`; aucune `pragma Assume` dans le cœur prouvé.
- Restriction `No_Allocators` (`Projet/Moniteur/restrictions.adc`).
- Les `sysctl`/`dmesg` s'exécutent sur l'hôte de la VM, pas dans les conteneurs.
