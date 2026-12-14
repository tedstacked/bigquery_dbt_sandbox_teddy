{{ config(materialized='incremental', unique_key='id', tags=['repro_142582']) }}

-- Same shape as the customer's models: APPENDS with a TABLE argument and a
-- start timestamp built from a literal. The literal is the start of the run's
-- day (UTC), so it stays inside BigQuery's 7-day time travel window.
with source as (
    select
        *,
        _change_timestamp as _appended_at
    from appends(
        table {{ ref('repro_142582_src') }},
        TIMESTAMP_ADD(TIMESTAMP('{{ run_started_at.strftime("%Y-%m-%d") }} 00:00:00.000000+00:00'), INTERVAL 1 MICROSECOND)
    )
)

select id, payload, started_at, _appended_at
from source
