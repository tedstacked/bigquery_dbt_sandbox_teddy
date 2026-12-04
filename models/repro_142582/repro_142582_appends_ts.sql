{{ config(materialized='incremental', unique_key='id', tags=['repro_142582']) }}

-- Same shape as the customer's models: APPENDS with a TABLE argument and a
-- start timestamp built from a literal.
with source as (
    select
        *,
        _change_timestamp as _appended_at
    from appends(
        table {{ ref('repro_142582_src') }},
        TIMESTAMP_ADD(TIMESTAMP('2026-12-04 00:00:00.000000+00:00'), INTERVAL 1 MICROSECOND)
    )
)

select id, payload, started_at, _appended_at
from source
