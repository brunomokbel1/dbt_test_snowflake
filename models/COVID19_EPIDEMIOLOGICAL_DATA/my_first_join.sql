with demographics as (
    select * from {{ source('COVID19_EPIDEMIOLOGICAL_DATA', 'DEMOGRAPHICS') }}
),
country_codes as (
    select * from {{ ref('country_code') }}
),
final as (
    select
        demographics.total_population,
        country_codes.name
    from demographics
    left join country_codes
        on country_codes.code = demographics.ISO3166_1
    --where country_codes.name = 'France'
)
select * from final 