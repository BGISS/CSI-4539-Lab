#!/bin/bash
#
# r8.sh — rejoue le tableau de conformité (R8) automatiquement.
# À lancer depuis la VM hôte (accès à docker). Charge les règles, exécute chaque
# essai, compare la décision OBSERVÉE à la décision ATTENDUE, et affiche PASS/FAIL.
# Puis déroule le contre-exemple (T7) et imprime les preuves (compteurs + journal).
#
#   Convention : ALLOW = la connexion s'établit ; DENY = elle ne s'établit pas.
#   P4 (retour de session) est validé implicitement : une connexion TCP qui
#   s'établit (essais ALLOW) prouve que le trafic de retour est passé.
#

ROUTER=seed-router
HOSTA=hostA-10.9.0.5
HOST1=host1-192.168.60.5
pass=0; fail=0

probe_tcp()  { docker exec "$1" timeout 3 bash -c "echo > /dev/tcp/$2/$3" 2>/dev/null; }
probe_icmp() { docker exec "$1" ping -c 1 -W 3 "$2" >/dev/null 2>&1; }

run_test() {               # run_test <desc> <ALLOW|DENY> <probe> <args...>
  local desc="$1" expected="$2"; shift 2
  if "$@"; then observed=ALLOW; else observed=DENY; fi
  if [ "$observed" = "$expected" ]; then
    printf "  [PASS]  %-38s attendu=%-5s  observé=%s\n" "$desc" "$expected" "$observed"; pass=$((pass+1))
  else
    printf "  [FAIL]  %-38s attendu=%-5s  observé=%s\n" "$desc" "$expected" "$observed"; fail=$((fail+1))
  fi
}

echo "=== Chargement des règles correctes ==="
docker exec $ROUTER bash /volumes/r6.sh >/dev/null
# tcp_loose est un réglage du noyau PARTAGÉ : il se fixe sur la VM hôte, pas dans le conteneur.
sudo sysctl -w net.netfilter.nf_conntrack_tcp_loose=0 >/dev/null 2>&1 \
  || echo "  (note : lancer 'sudo sysctl -w net.netfilter.nf_conntrack_tcp_loose=0' sur la VM hôte)"
docker exec $ROUTER iptables -Z FORWARD >/dev/null

echo "=== Tableau de conformité (R8) ==="
run_test "P2 EXT->SRV:23 service publié"   ALLOW probe_tcp  $HOSTA 192.168.60.5 23
run_test "P5 EXT->.6:23 autre serveur"     DENY  probe_tcp  $HOSTA 192.168.60.6 23
run_test "P5 EXT->.7:23 autre serveur"     DENY  probe_tcp  $HOSTA 192.168.60.7 23
run_test "P1 EXT->SRV:80 mauvais port"     DENY  probe_tcp  $HOSTA 192.168.60.5 80
run_test "P1 EXT->SRV:22 mauvais port"     DENY  probe_tcp  $HOSTA 192.168.60.5 22
run_test "P3 INT->EXT:23 sortie interne"   ALLOW probe_tcp  $HOST1 10.9.0.5 23
run_test "P1 EXT->SRV ICMP ping entrant"   DENY  probe_icmp $HOSTA 192.168.60.5
run_test "P3 INT->EXT ICMP ping sortant"   ALLOW probe_icmp $HOST1 10.9.0.5
echo "   -> $pass réussis, $fail échoués (tous doivent être PASS)."

echo
echo "=== Preuves : compteurs après le tableau de conformité ==="
docker exec $ROUTER iptables -L FORWARD -n -v --line-numbers

echo
echo "=== Contre-exemple de conformité (T7) ==="
echo "  (le [FAIL] AVANT correction EST l'écart à montrer, pas un bug du test)"
docker exec $ROUTER bash /volumes/r6_bad.sh >/dev/null
run_test "AVANT  EXT->.6:23 (config fautive)" DENY probe_tcp $HOSTA 192.168.60.6 23
docker exec $ROUTER bash /volumes/r6.sh >/dev/null
run_test "APRES  EXT->.6:23 (config corrigée)" DENY probe_tcp $HOSTA 192.168.60.6 23

echo
echo "=== Preuves : journal des refus (DENY-*) — lu sur la VM hôte ==="
# Le target LOG de netfilter écrit dans le journal du noyau de la VM hôte,
# PAS dans le conteneur : on lit donc dmesg sur l'hôte, pas via docker exec.
sudo dmesg | grep "DENY-" | tail -n 15 \
  || echo "  (essayer : sudo dmesg | grep DENY-   ou   journalctl -k | grep DENY-)"
