{{ config(materialized='incremental', unique_key='id', tags=['repro_142582'], static_analysis='off') }}

-- Same query as repro_142582_appends_null, with static analysis turned off
-- for this model. Shows whether dbt State still gets the model's SQL.
select
    id,
    payload,
    started_at,
    _change_timestamp as _appended_at
from appends(table {{ ref('repro_142582_src') }}, null, null)
