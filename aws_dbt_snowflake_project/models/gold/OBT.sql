{% set metas = [
    {
        "table": "AIRBNB.SILVER.SILVER_BOOKINGS",
        "columns": "SILVER_BOOKINGS.*",
        "alias": "SILVER_BOOKINGS"
    },
    {
        "table": "AIRBNB.SILVER.SILVER_LISTINGS",
        "columns": "SILVER_LISTINGS.LISTING_ID AS LISTING_LISTING_ID, SILVER_LISTINGS.HOST_ID AS LISTING_HOST_ID, SILVER_LISTINGS.PROPERTY_TYPE, SILVER_LISTINGS.CITY, SILVER_LISTINGS.COUNTRY, SILVER_LISTINGS.PRICE_PER_NIGHT,SILVER_LISTINGS.PRICE_PER_NIGHT_TAG",
        "alias": "SILVER_LISTINGS",
        "join_condition": "SILVER_BOOKINGS.LISTING_ID = SILVER_LISTINGS.LISTING_ID"
    },
    {
        "table": "AIRBNB.SILVER.SILVER_HOSTS",
        "columns": "SILVER_HOSTS.HOST_NAME, SILVER_HOSTS.HOST_SINCE, SILVER_HOSTS.IS_SUPERHOST, SILVER_HOSTS.RESPONSE_RATE, SILVER_HOSTS.RESPONSE_RATE_QUALITY",
        "alias": "SILVER_HOSTS",
        "join_condition": "SILVER_LISTINGS.HOST_ID = SILVER_HOSTS.HOST_ID"
    }
] %}

SELECT
{% for meta in metas %}
    {{ meta['columns'] }}{% if not loop.last %},{% endif %}
{% endfor %}

FROM
{% for meta in metas %}
    {% if loop.first %}
        {{ meta['table'] }} AS {{ meta['alias'] }}
    {% else %}
        LEFT JOIN {{ meta['table'] }} AS {{ meta['alias'] }}
        ON {{ meta['join_condition'] }}
    {% endif %}
{% endfor %}
