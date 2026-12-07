#include "monitor.h"
#include <string.h>

/* ===== M1 : validation d'entrée (Stack_SPARK) ===== */
/* longueur <= 256 ET tous les octets imprimables (' '..'~', 32..126). */
static int is_acceptable(const char *s, size_t len) {
    if (len > MAX_LENGTH) return 0;
    for (size_t i = 0; i < len; i++) {
        unsigned char c = (unsigned char) s[i];
        if (c < 32 || c > 126) return 0;
    }
    return 1;
}

/* ===== M4 : limiteur de débit (Rate_Limiter.Check_And_Update) ===== */
static void check_and_update(limiter_array_t *lim, int id,
                             unsigned long tick, int *allowed) {
    client_state_t *c = &lim->clients[id];
    if (c->window_tick != tick) {          /* nouvelle fenêtre */
        c->window_tick = tick;
        c->count       = 0;
    }
    if (c->count < MAX_PER_SEC + 1) {      /* plafonne à 11 */
        c->count++;
    }
    *allowed = (c->count <= MAX_PER_SEC);
}

/* ===== M2 : politique (Monitor_Policy) ===== */
static int role_allows(role_t r, command_t cmd) {
    switch (r) {
        case ROLE_GUEST:    return cmd == CMD_VIEW_STATUS;
        case ROLE_OPERATOR: return cmd == CMD_VIEW_STATUS || cmd == CMD_LIST_LOGS;
        case ROLE_ADMIN:    return cmd == CMD_VIEW_STATUS || cmd == CMD_LIST_LOGS
                                || cmd == CMD_SET_CONFIG  || cmd == CMD_SHUTDOWN;
        default:            return 0;
    }
}

static int is_allowed_by_policy(role_t r, command_t cmd) {
    return cmd != CMD_UNKNOWN && role_allows(r, cmd);
}

static decision_t decide(role_t r, command_t cmd) {
    return is_allowed_by_policy(r, cmd) ? DEC_ALLOW : DEC_DENY;
}

/* ===== M3 : file circulaire d'audit (Audit_Log.Record_Decision) ===== */
static void record_decision(log_state_t *log, command_t cmd, decision_t v) {
    log->data[log->head].cmd     = cmd;
    log->data[log->head].verdict = v;

    if (log->count == AUDIT_CAPACITY) {
        log->overflowed = 1;                 /* écrase la plus ancienne, signalé */
    } else {
        log->count++;
    }
    log->head = (log->head == AUDIT_CAPACITY - 1) ? 0 : log->head + 1;
}

/* ===== Interface d'opérations ===== */
void monitor_init(monitor_t *m) {
    memset(m, 0, sizeof(*m));
}

decision_t monitor_process(monitor_t *m, const char *text, size_t len,
                           role_t role, command_t cmd, int client,
                           unsigned long tick, const char **stage) {
    int allowed_rate;

    /* M1 */
    if (!is_acceptable(text, len)) {
        if (stage) *stage = "M1";
        record_decision(&m->log, cmd, DEC_DENY);
        return DEC_DENY;
    }
    /* M4 */
    check_and_update(&m->limiter, client, tick, &allowed_rate);
    if (!allowed_rate) {
        if (stage) *stage = "M4";
        record_decision(&m->log, cmd, DEC_DENY);
        return DEC_DENY;
    }
    /* M2 */
    if (stage) *stage = "M2";
    decision_t v = decide(role, cmd);
    /* M3 */
    record_decision(&m->log, cmd, v);
    return v;
}

int audit_count(const monitor_t *m)      { return m->log.count; }
int audit_overflowed(const monitor_t *m) { return m->log.overflowed; }
