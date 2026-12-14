{{ config(materialized='incremental', unique_key='id', tags=['repro_142582']) }}

-- Like the customer's models: APPENDS reads a source() table, not a ref().
select
    id,
    payload,
    started_at,
    _change_timestamp as _appended_at
from appends(table {{ source('repro_142582_raw', 'repro_142582_src') }}, null, null)
