/* pgsentinel--1.5.2--1.6.0.sql */

\echo Use "ALTER EXTENSION pgsentinel UPDATE TO '1.6.0'" to load this file. \quit

DROP VIEW pg_active_session_history;
DROP FUNCTION pg_active_session_history();

CREATE FUNCTION pg_active_session_history(
    OUT ash_time timestamptz, OUT datid Oid, OUT datname text,
    OUT pid integer, OUT leader_pid integer, OUT usesysid Oid,
    OUT usename text, OUT application_name text, OUT client_addr text,
    OUT client_hostname text, OUT client_port integer,
    OUT backend_start timestamptz, OUT xact_start timestamptz,
    OUT query_start timestamptz, OUT state_change timestamptz,
    OUT wait_event_type text, OUT wait_event text, OUT state text,
    OUT backend_xid xid, OUT backend_xmin xid, OUT top_level_query text,
    OUT query text, OUT cmdtype text, OUT queryid bigint,
    OUT nested_queryid bigint, OUT backend_type text, OUT blockers integer,
    OUT blockerpid integer, OUT blocker_state text, OUT memory_bytes bigint)
RETURNS SETOF record
AS 'MODULE_PATHNAME', 'pg_active_session_history_1_6'
LANGUAGE C STRICT VOLATILE PARALLEL SAFE;

CREATE VIEW pg_active_session_history AS
  SELECT * FROM pg_active_session_history();

GRANT SELECT ON pg_active_session_history TO PUBLIC;

CREATE FUNCTION pgsentinel_log_backend_memory_contexts(pid integer)
RETURNS boolean
AS 'MODULE_PATHNAME', 'pgsentinel_log_backend_memory_contexts'
LANGUAGE C STRICT VOLATILE PARALLEL SAFE;

REVOKE EXECUTE ON FUNCTION pgsentinel_log_backend_memory_contexts(integer) FROM PUBLIC;
