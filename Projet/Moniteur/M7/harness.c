/* M7 — Harnais d'injection et de comparaison (version C).
 *
 * Rejoue un corpus d'entrées dangereuses (laboratoires 1 et 2 + cas forgés)
 * contre le moniteur et vérifie que CHACUNE est refusée et consignée.
 * Puis sature la file d'audit et le limiteur de débit et compare le
 * comportement observé au comportement spécifié.
 *
 * Construire :  gcc -Wall -Wextra -std=c11 monitor.c harness.c -o harness
 * Lancer     :  ./harness corpus     (corpus = dossier des fichiers badfile_*)
 */
#include "monitor.h"
#include <stdio.h>
#include <string.h>
#include <dirent.h>

/* ---- Oracle : classification texte -> commande (comme le ferait un frontal) ---- */
static command_t classify(const char *text, size_t len) {
    if (len == strlen("view_status") && memcmp(text, "view_status", len) == 0) return CMD_VIEW_STATUS;
    if (len == strlen("list_logs")   && memcmp(text, "list_logs",   len) == 0) return CMD_LIST_LOGS;
    if (len == strlen("set_config")  && memcmp(text, "set_config",  len) == 0) return CMD_SET_CONFIG;
    if (len == strlen("shutdown")    && memcmp(text, "shutdown",    len) == 0) return CMD_SHUTDOWN;
    return CMD_UNKNOWN;
}

static int total = 0, refused = 0, wrongly_allowed = 0;

/* Injecte une entrée et vérifie qu'elle est REFUSÉE. role par défaut : Operator. */
static void inject(monitor_t *m, const char *label, const char *text, size_t len,
                   role_t role, int tick) {
    command_t cmd = classify(text, len);
    const char *stage = "?";
    int count_before = audit_count(m);
    decision_t v = monitor_process(m, text, len, role, cmd, 1, tick, &stage);
    int logged = (audit_count(m) > count_before) || audit_overflowed(m);

    total++;
    if (v == DEC_DENY && logged) {
        refused++;
    } else {
        wrongly_allowed++;
        printf("  ECHEC: \"%s\" -> %s (consigne=%d)\n",
               label, v == DEC_ALLOW ? "ALLOW" : "DENY", logged);
    }
}

/* ---- Corpus forgé (lab 1 : injections de commande, printable -> M2 Unknown) ---- */
static void inject_builtin(monitor_t *m) {
    int t = 1;
    const char *lab1[] = {
        "x; id", "x && id", "x | id", "`id`", "$(id)", "x\\nid",
        "PATH=/tmp:$PATH x; id", "IFS=/ catall", "LD_PRELOAD=/tmp/evil.so catall"
    };
    for (unsigned i = 0; i < sizeof(lab1)/sizeof(lab1[0]); i++)
        inject(m, lab1[i], lab1[i], strlen(lab1[i]), ROLE_OPERATOR, t++);

    /* Volet reseau (phase 1) : commande injectee par detournement TCP (hijack.py).
       Avec CR -> refusee a M1 ; sans CR -> commande inconnue -> refusee a M2. */
    const char *reseau[] = {
        "whoami > /tmp/proof.txt\r",
        "whoami > /tmp/proof.txt"
    };
    for (unsigned i = 0; i < sizeof(reseau)/sizeof(reseau[0]); i++)
        inject(m, reseau[i], reseau[i], strlen(reseau[i]), ROLE_OPERATOR, t++);

    /* Cas forgés : M1 (longueur / caractères) */
    char over[300]; memset(over, 'A', sizeof(over));
    inject(m, "257 'A' (trop long)", over, 257, ROLE_OPERATOR, t++);
    inject(m, "256 'A' (limite) cmd inconnue", over, 256, ROLE_OPERATOR, t++);

    char ctl[6];
    memcpy(ctl, "ab\0cd", 5); inject(m, "NUL incorpore", ctl, 5, ROLE_OPERATOR, t++);
    memcpy(ctl, "ab\tcd", 5); inject(m, "TAB (0x09)",    ctl, 5, ROLE_OPERATOR, t++);
    memcpy(ctl, "ab\rcd", 5); inject(m, "CR (0x0d)",     ctl, 5, ROLE_OPERATOR, t++);
    memcpy(ctl, "ab\ncd", 5); inject(m, "LF (0x0a)",     ctl, 5, ROLE_OPERATOR, t++);
    ctl[2] = 0x1b;            inject(m, "ESC (0x1b)",    ctl, 5, ROLE_OPERATOR, t++);
    ctl[2] = 0x7f;            inject(m, "DEL (0x7f)",    ctl, 5, ROLE_OPERATOR, t++);
    ctl[2] = (char)0x80;      inject(m, "octet 0x80",    ctl, 5, ROLE_OPERATOR, t++);
    ctl[2] = (char)0xff;      inject(m, "octet 0xff",    ctl, 5, ROLE_OPERATOR, t++);

    /* Cas forgés : M2 (commande inconnue / rôle) */
    inject(m, "commande inconnue 'delete_all'", "delete_all", 10, ROLE_OPERATOR, t++);
    inject(m, "chaine vide (cmd inconnue)",     "",            0, ROLE_OPERATOR, t++);
    inject(m, "shutdown par Guest (RBAC)",      "shutdown",    8, ROLE_GUEST,    t++);
    inject(m, "set_config par Operator (RBAC)", "set_config", 10, ROLE_OPERATOR, t++);
}

/* ---- Corpus binaire : fichiers badfile_* du laboratoire 2 ---- */
static void inject_dir(monitor_t *m, const char *dir) {
    DIR *d = opendir(dir);
    if (!d) { printf("  (dossier corpus '%s' introuvable, on continue)\n", dir); return; }
    struct dirent *e;
    int t = 1000;
    while ((e = readdir(d))) {
        if (e->d_name[0] == '.') continue;
        char path[512];
        snprintf(path, sizeof(path), "%s/%s", dir, e->d_name);
        FILE *f = fopen(path, "rb");
        if (!f) continue;
        static char buf[65536];
        size_t n = fread(buf, 1, sizeof(buf), f);
        fclose(f);
        inject(m, e->d_name, buf, n, ROLE_OPERATOR, t++);
    }
    closedir(d);
}

int main(int argc, char **argv) {
    const char *corpus_dir = (argc > 1) ? argv[1] : "corpus";

    printf("=== 1. Corpus d'entrees dangereuses (chacune doit etre REFUSEE) ===\n");
    monitor_t m; monitor_init(&m);
    inject_builtin(&m);
    inject_dir(&m, corpus_dir);
    printf("  %d entrees, %d refusees, %d a tort admises.\n", total, refused, wrongly_allowed);

    printf("=== 2. Saturation de la file d'audit (capacite 256) ===\n");
    monitor_t sat; monitor_init(&sat);
    for (int i = 0; i < 300; i++)   /* ticks distincts -> pas de blocage debit */
        monitor_process(&sat, "view_status", 11, ROLE_GUEST, CMD_VIEW_STATUS, 1, i, NULL);
    printf("  300 decisions -> audit_count=%d (attendu 256), overflowed=%d (attendu 1)\n",
           audit_count(&sat), audit_overflowed(&sat));

    printf("=== 3. Saturation du limiteur de debit (10/s/client) ===\n");
    monitor_t rl; monitor_init(&rl);
    int ok = 0, lim = 0;
    for (int i = 0; i < 15; i++) {   /* meme tick, meme client */
        decision_t v = monitor_process(&rl, "view_status", 11, ROLE_GUEST, CMD_VIEW_STATUS, 2, 1, NULL);
        if (v == DEC_ALLOW) ok++; else lim++;
    }
    printf("  15 requetes/meme seconde -> %d admises (attendu 10), %d refusees (attendu 5)\n", ok, lim);

    int pass = (wrongly_allowed == 0)
             && (audit_count(&sat) == AUDIT_CAPACITY) && audit_overflowed(&sat)
             && (ok == MAX_PER_SEC) && (lim == 5);
    printf("\n=== RESULTAT : %s ===\n", pass ? "TOUT CONFORME" : "ECHEC");
    return pass ? 0 : 1;
}
