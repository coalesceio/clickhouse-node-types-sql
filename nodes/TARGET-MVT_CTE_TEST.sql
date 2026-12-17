@id("86d3d0c1-50fb-4081-b9a3-906b3acde780")
@nodeType("SQLMaterializedView")
@description("Lineage test: @mv with a CTE on RAW_ORDERS_APP")
@engine("SummingMergeTree")
@orderBy("`country`")
@mv("WITH app AS (SELECT multiIf(`country_code` = 'IN', 'India', `country_code` = 'US', 'USA', `country_code`) AS `c`, `amount_cents` FROM {{ ref('SRC', 'RAW_ORDERS_APP') }}) SELECT `c` AS `country`, toDecimal64(sum(`amount_cents`) / 100, 2) AS `total_amount` FROM app GROUP BY `c`", "CTE_TEST")

SELECT
    CAST(`country_name` AS String)              AS `country`,
    CAST(sum(`amount_usd`) AS Decimal(18, 2))   AS `total_amount`
FROM {{ ref('SRC', 'RAW_ORDERS_WEB') }}
GROUP BY `country_name`
