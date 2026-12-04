{{ config(materialized='incremental', unique_key='id', tags=['repro_142582']) }}

-- Control: the same query reading the table directly, with no APPENDS call.
with source as (
    select
        *,
        timestamp('2026-12-04 00:00:00+00:00') as _appended_at
    from {{ ref('repro_142582_src') }}
)

select id, payload, started_at, _appended_at
from source
