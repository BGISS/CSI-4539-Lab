#include "monitor.h"
#include <stdio.h>
#include <string.h>

static const char *dec_str(decision_t d) { return d == DEC_ALLOW ? "ALLOW" : "DENY"; }

static void try(const char *who, monitor_t *m, const char *text,
                role_t role, command_t cmd, int client, unsigned long tick) {
    const char *stage = "?";
    decision_t v = monitor_process(m, text, strlen(text), role, cmd, client, tick, &stage);
    printf("  [%s] \"%-12s\" role=%d cmd=%d -> %-5s (tranche a %s)\n",
           who, text, role, cmd, dec_str(v), stage);
}

int main(void) {
    monitor_t A, B;
    monitor_init(&A);
    monitor_init(&B);

    /* --- Mêmes cas que main.adb, sur l'instance A --- */
    printf("== Instance A (reprise de main.adb) ==\n");
    try("A", &A, "view_status", ROLE_GUEST, CMD_VIEW_STATUS, 1, 1);  /* ALLOW */
    try("A", &A, "shutdown",    ROLE_GUEST, CMD_SHUTDOWN,    1, 1);  /* DENY (M2) */
    try("A", &A, "shutdown",    ROLE_ADMIN, CMD_SHUTDOWN,    2, 1);  /* ALLOW */

    /* Argument non imprimable -> rejeté a M1 */
    char bad[8];
    memset(bad, 0x01, sizeof(bad));
    const char *stage = "?";
    decision_t v = monitor_process(&A, bad, sizeof(bad), ROLE_ADMIN,
                                   CMD_VIEW_STATUS, 1, 1, &stage);
    printf("  [A] argument non imprimable        -> %-5s (tranche a %s)\n",
           dec_str(v), stage);

    /* --- Instance B indépendante : saturation du débit --- */
    printf("== Instance B (independante) ==\n");
    int allowed = 0, denied = 0;
    for (int i = 0; i < 15; i++) {       /* client 3, meme seconde, 15 requetes */
        decision_t r = monitor_process(&B, "view_status", 11, ROLE_GUEST,
                                       CMD_VIEW_STATUS, 3, 1, &stage);
        if (r == DEC_ALLOW) allowed++; else denied++;
    }
    printf("  [B] rafale de 15 (client 3) : %d admises, %d refusees (attendu 10 / 5)\n",
           allowed, denied);

    printf("\nIndependance des instances :\n");
    printf("  A : audit_count=%d  overflowed=%d\n", audit_count(&A), audit_overflowed(&A));
    printf("  B : audit_count=%d  overflowed=%d\n", audit_count(&B), audit_overflowed(&B));
    return 0;
}
