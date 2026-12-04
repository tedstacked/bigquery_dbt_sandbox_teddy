{{ config(materialized='table', tags=['repro_142582']) }}

-- Source table for the ZD 142582 repro. A plain table, so BigQuery keeps
-- change history for it and APPENDS() can read it.
select 1 as id, 'a' as payload, timestamp('2026-12-01 00:00:00+00:00') as started_at
union all
select 2 as id, 'b' as payload, timestamp('2026-12-02 00:00:00+00:00') as started_at
