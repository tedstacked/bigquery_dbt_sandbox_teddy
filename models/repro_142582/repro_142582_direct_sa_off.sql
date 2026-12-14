{{ config(materialized='incremental', unique_key='id', tags=['repro_142582'], static_analysis='off') }}

-- Control for the static-analysis test: the same query as repro_142582_direct
-- (no APPENDS call), with static analysis turned off for this model.
with source as (
    select
        *,
        timestamp('2026-12-04 00:00:00+00:00') as _appended_at
    from {{ ref('repro_142582_src') }}
)

select id, payload, started_at, _appended_at
from source
