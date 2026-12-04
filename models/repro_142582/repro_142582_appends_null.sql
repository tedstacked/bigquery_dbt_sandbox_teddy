{{ config(materialized='incremental', unique_key='id', tags=['repro_142582']) }}

-- Minimal form: APPENDS with a TABLE argument and no time bounds.
select
    id,
    payload,
    started_at,
    _change_timestamp as _appended_at
from appends(table {{ ref('repro_142582_src') }}, null, null)
