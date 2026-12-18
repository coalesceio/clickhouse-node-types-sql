@id("f2c57a82-95e7-43eb-b3b5-74f92f3aef93")
@nodeType("SQLMVTarget")
@description("Fan-in: web + app orders into sales by country")
@engine("SummingMergeTree")
@orderBy("`country`", "`MV_SOURCE`")
@mv("WEB", "SELECT `country_name` AS `country`, sum(`amount_usd`) AS `total_amount`, count() AS `order_count` FROM {{ ref('SRC', 'RAW_ORDERS_WEB') }} GROUP BY `country_name`")
@mv("APP", "SELECT multiIf(`country_code` = 'IN', 'India', `country_code` = 'US', 'USA', `country_code`) AS `country`, toDecimal64(sum(`amount_cents`) / 100, 2) AS `total_amount`, count() AS `order_count` FROM {{ ref('SRC', 'RAW_ORDERS_APP') }} GROUP BY `country`")

SELECT
    CAST(`country_name` AS String)              AS `country`,
    CAST(sum(`amount_usd`) AS Decimal(18, 2))   AS `total_amount`,
    CAST(count() AS UInt64)                     AS `order_count`,
    now64(6)                                    AS `SYSTEM_CREATE_DATE` @isSystemCreateDate,
    CAST('' AS String)                          AS `MV_SOURCE` @isMVSource
FROM {{ ref('SRC', 'RAW_ORDERS_WEB') }}
GROUP BY `country_name`
