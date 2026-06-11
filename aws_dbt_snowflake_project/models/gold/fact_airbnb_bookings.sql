{% set meta = {
    "table": "AIRBNB.GOLD.OBT",
    "columns": [
        'TOTAL_AMOUNT',
        'CLEANING_FEE', 
        'RESPONSE_RATE'
    ],
    "alias": "GOLD.OBT"
} %}


SELECT
{% for col in meta['columns'] %}
    {{ col }}{% if not loop.last %},{% endif %}
{% endfor %}

FROM {{ meta['table'] }}
