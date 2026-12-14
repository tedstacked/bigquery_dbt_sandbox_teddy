{{ config(materialized='table', tags=['repro_142582']) }}

-- Source table for the ZD 142582 repro. A plain table, so BigQuery keeps
-- change history for it and APPENDS() can read it.
-- APPENDS() only reads back as far as the time travel window (7 days), so
-- change this query (for example the third row) to make dbt State rebuild the
-- table before re-running the repro on a later date.
select 1 as id, 'a' as payload, timestamp('2026-12-01 00:00:00+00:00') as started_at
union all
select 2 as id, 'b' as payload, timestamp('2026-12-02 00:00:00+00:00') as started_at
union all
select 3 as id, 'c' as payload, timestamp('2026-12-14 00:00:00+00:00') as started_at
