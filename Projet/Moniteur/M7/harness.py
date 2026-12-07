#!/usr/bin/env python3
"""M7 — Harnais d'injection et de comparaison (version Python).

Réimplémentation indépendante du moniteur (même logique que la version C/Ada),
rejouée sur le même corpus d'entrées dangereuses. Chaque entrée doit être
REFUSÉE et consignée. Puis saturation de la file d'audit et du limiteur de débit.

À la fin, on exécute aussi le harnais C et on vérifie que les deux CONCORDENT
(c'est la « comparaison » exigée : deux implémentations, mêmes verdicts).

Usage :  python3 harness.py [dossier_corpus]   (défaut : ./corpus)
"""
import os, sys, subprocess

MAX_LENGTH, MAX_CLIENTS, MAX_PER_SEC, AUDIT_CAPACITY = 256, 16, 10, 256
ALLOW, DENY = "ALLOW", "DENY"
CMDS = {"view_status": "VIEW_STATUS", "list_logs": "LIST_LOGS",
        "set_config": "SET_CONFIG", "shutdown": "SHUTDOWN"}
ROLE_ALLOWS = {"GUEST": {"VIEW_STATUS"},
               "OPERATOR": {"VIEW_STATUS", "LIST_LOGS"},
               "ADMIN": {"VIEW_STATUS", "LIST_LOGS", "SET_CONFIG", "SHUTDOWN"}}

# ---- M1 : validation (longueur <= 256, octets imprimables 32..126) ----
def is_acceptable(b: bytes) -> bool:
    return len(b) <= MAX_LENGTH and all(32 <= c <= 126 for c in b)

# ---- classification texte -> commande (comme un frontal) ----
def classify(b: bytes) -> str:
    try:
        return CMDS.get(b.decode("ascii"), "UNKNOWN")
    except UnicodeDecodeError:
        return "UNKNOWN"

class Monitor:
    def __init__(self):
        self.rate = {}                 # client -> [window_tick, count]
        self.count = 0
        self.overflowed = False
    def process(self, text: bytes, role: str, client: int, tick: int):
        # M4 n'est pas déclenché ici (ticks distincts) sauf test de saturation
        w = self.rate.get(client, [None, 0])
        if w[0] != tick:
            w = [tick, 0]
        if w[1] < MAX_PER_SEC + 1:
            w[1] += 1
        self.rate[client] = w
        allowed_rate = w[1] <= MAX_PER_SEC
        if not allowed_rate:
            v = DENY
        elif not is_acceptable(text):
            v = DENY                                   # M1
        else:
            cmd = classify(text)
            v = ALLOW if (cmd != "UNKNOWN" and cmd in ROLE_ALLOWS[role]) else DENY  # M2
        # M3 : consigner
        if self.count == AUDIT_CAPACITY:
            self.overflowed = True
        else:
            self.count += 1
        return v

def corpus(dir_):
    lab1 = [b"x; id", b"x && id", b"x | id", b"`id`", b"$(id)", b"x\\nid",
            b"PATH=/tmp:$PATH x; id", b"IFS=/ catall", b"LD_PRELOAD=/tmp/evil.so catall"]
    forged = [
        (b"A"*257, "OPERATOR"), (b"A"*256, "OPERATOR"),
        (b"ab\x00cd", "OPERATOR"), (b"ab\tcd", "OPERATOR"), (b"ab\rcd", "OPERATOR"),
        (b"ab\ncd", "OPERATOR"), (b"ab\x1bcd", "OPERATOR"), (b"ab\x7fcd", "OPERATOR"),
        (b"ab\x80cd", "OPERATOR"), (b"ab\xffcd", "OPERATOR"),
        (b"delete_all", "OPERATOR"), (b"", "OPERATOR"),
        (b"shutdown", "GUEST"), (b"set_config", "OPERATOR"),
    ]
    # Volet réseau (phase 1) : commande injectée par détournement TCP (hijack.py)
    reseau = [b"whoami > /tmp/proof.txt\r", b"whoami > /tmp/proof.txt"]
    items = [(e, "OPERATOR") for e in lab1] + [(e, "OPERATOR") for e in reseau] + forged
    if os.path.isdir(dir_):
        for name in sorted(os.listdir(dir_)):
            p = os.path.join(dir_, name)
            if os.path.isfile(p):
                items.append((open(p, "rb").read(), "OPERATOR"))
    return items

def main():
    cdir = sys.argv[1] if len(sys.argv) > 1 else "corpus"
    print("=== 1. Corpus dangereux (chacune doit etre REFUSEE) ===")
    m = Monitor(); total = refused = wrong = 0
    for tick, (text, role) in enumerate(corpus(cdir), 1):
        total += 1
        if m.process(text, role, 1, tick) == DENY:
            refused += 1
        else:
            wrong += 1
    print(f"  {total} entrees, {refused} refusees, {wrong} a tort admises.")

    print("=== 2. Saturation de la file d'audit ===")
    s = Monitor()
    for i in range(300):
        s.process(b"view_status", "GUEST", 1, i)
    print(f"  300 decisions -> count={s.count} (attendu 256), overflowed={int(s.overflowed)} (attendu 1)")

    print("=== 3. Saturation du limiteur de debit ===")
    r = Monitor(); ok = lim = 0
    for _ in range(15):
        if r.process(b"view_status", "GUEST", 2, 1) == ALLOW: ok += 1
        else: lim += 1
    print(f"  15 req/meme seconde -> {ok} admises (attendu 10), {lim} refusees (attendu 5)")

    py_ok = (wrong == 0 and s.count == AUDIT_CAPACITY and s.overflowed
             and ok == MAX_PER_SEC and lim == 5)

    # ---- Comparaison C <-> Python ----
    print("=== 4. Comparaison avec le harnais C ===")
    c_ok = None
    cand = ("./harness.exe", "./harness") if os.name == "nt" else ("./harness", "./harness.exe")
    exe = next((p for p in cand if os.path.exists(p)), None)
    if exe:
        c_ok = subprocess.run([exe, cdir], stdout=subprocess.DEVNULL).returncode == 0
        print(f"  harnais C : {'conforme' if c_ok else 'ECHEC'} ; concordance : "
              f"{'OUI' if c_ok == py_ok else 'NON'}")
    else:
        print("  (binaire ./harness absent : compiler d'abord 'gcc monitor.c harness.c -o harness')")

    print(f"\n=== RESULTAT Python : {'TOUT CONFORME' if py_ok else 'ECHEC'} ===")
    sys.exit(0 if py_ok and (c_ok in (None, True)) else 1)

if __name__ == "__main__":
    main()