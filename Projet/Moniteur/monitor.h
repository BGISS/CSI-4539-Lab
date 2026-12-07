#ifndef MONITOR_H
#define MONITOR_H

#include <stddef.h>


#define MAX_LENGTH     256   /* M1 : Stack_SPARK.Buffer_Size */
#define MAX_CLIENTS    16    /* M4 : Rate_Limiter.Max_Clients */
#define MAX_PER_SEC    10    /* M4 : Rate_Limiter.Max_Per_Sec */
#define AUDIT_CAPACITY 256   /* M3 : Audit_Log.Capacity */

/* Ordre des valeurs calqué sur les types énumérés Ada. */
typedef enum { ROLE_ADMIN, ROLE_OPERATOR, ROLE_GUEST } role_t;
typedef enum { CMD_VIEW_STATUS, CMD_LIST_LOGS, CMD_SET_CONFIG,
               CMD_SHUTDOWN, CMD_UNKNOWN } command_t;
typedef enum { DEC_ALLOW, DEC_DENY } decision_t;

/* --- M4 : état du limiteur de débit (Rate_Limiter.Limiter_Array) --- */
typedef struct {
    unsigned long window_tick;
    int           count;      /* 0 .. Max_Per_Sec + 1 */
} client_state_t;

/* Indices 1..MAX_CLIENTS (Client_Id est 1-basé en Ada) ; case 0 inutilisée. */
typedef struct {
    client_state_t clients[MAX_CLIENTS + 1];
} limiter_array_t;

/* --- M3 : état de la file d'audit (Audit_Log.Log_State) --- */
typedef struct {
    command_t  cmd;
    decision_t verdict;
} log_entry_t;

typedef struct {
    log_entry_t data[AUDIT_CAPACITY];
    int         head;        /* prochaine position d'écriture (0..255) */
    int         count;       /* 0..256 */
    int         overflowed;  /* booléen : débordement signalé */
} log_state_t;

/* --- Le composant : deux états groupés (une instance = un monitor_t) --- */
typedef struct {
    limiter_array_t limiter;
    log_state_t     log;
} monitor_t;

/* Interface d'opérations. */
void       monitor_init(monitor_t *m);

/* Pipeline complet : valide (M1), limite (M4), décide (M2), consigne (M3).
 * *stage reçoit "M1", "M4" ou "M2" selon l'étape qui a tranché. */
decision_t monitor_process(monitor_t *m,
                           const char *text, size_t len,
                           role_t role, command_t cmd,
                           int client, unsigned long tick,
                           const char **stage);

/* Lectures pour les essais / la comparaison. */
int audit_count(const monitor_t *m);
int audit_overflowed(const monitor_t *m);

#endif /* MONITOR_H */
