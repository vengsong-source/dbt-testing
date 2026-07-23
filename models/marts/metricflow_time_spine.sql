{{ config(materialized='table') }}

with days as (
    {{ dbt_utils.date_spine(
        datepart="day",
        start_date="cast('2018-01-01' as date)",
        end_date="cast('2032-01-01' as date)"
    ) }}
)

select cast(date_day as date) as date_day
from days