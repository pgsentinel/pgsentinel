#ifndef __PG_SENTINEL_H__
#define __PG_SENTINEL_H__

#include <postgres.h>
#include "parser/analyze.h"
#include "port/atomics.h"

/* Check PostgreSQL version */
#if PG_VERSION_NUM < 90600
        #error "You are trying to build pg_sentinel with PostgreSQL version < 9.6"
#endif

/* Saved hook values in case of unload */
extern post_parse_analyze_hook_type prev_post_parse_analyze_hook;

/* Our hooks */
#if PG_VERSION_NUM < 140000
extern void getparsedinfo_post_parse_analyze(ParseState *pstate, Query *query);
#elif PG_VERSION_NUM < 190000
extern void getparsedinfo_post_parse_analyze(ParseState *pstate, Query *query, JumbleState *jstate);
#else
extern void getparsedinfo_post_parse_analyze(ParseState *pstate, Query *query, const JumbleState *jstate);
#endif
/* Estimate amount of shared memory needed */
extern Size proc_entry_memsize(void);
extern int get_max_procs_count(void);

typedef struct procEntry
{
        uint64 queryid;
        char *query;
        char *cmdtype;
#if PG_VERSION_NUM >= 140000
        pg_atomic_uint32 dump_pid; /* explicit dumps only */
#endif
} procEntry;

extern procEntry *ProcEntryArray;
extern int proc_entry_count;

#endif
