{% set meta = {
    "table": ref('dim_listings_SCD'),
    "exclude_cols": ['DBT_SCD_ID', 'DBT_VALID_FROM', 'DBT_VALID_TO', 'DBT_UPDATED_AT']
} %}

{% set cols = adapter.get_columns_in_relation(meta['table']) %}

SELECT
{% for col in cols %}
    {% if col.name | upper not in meta['exclude_cols'] %}
        {{ col.name }}{% if not loop.last %},{% endif %}
    {% endif %}
{% endfor %}

FROM {{ meta['table'] }}
WHERE DBT_VALID_TO = '9999-12-31'