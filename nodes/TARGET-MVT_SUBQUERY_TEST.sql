@id("c07970dd-396c-423b-9a5c-e77d20872c37")
@nodeType("SQLMaterializedView")
@description("Lineage test: @mv with a subquery in FROM on RAW_ORDERS_APP")
@engine("SummingMergeTree")
@orderBy("`country`")
@mv("SELECT `c` AS `country`, toDecimal64(sum(`cents`) / 100, 2) AS `total_amount` FROM (SELECT multiIf(`country_code` = 'IN', 'India', `country_code` = 'US', 'USA', `country_code`) AS `c`, `amount_cents` AS `cents` FROM {{ ref('SRC', 'RAW_ORDERS_APP') }}) GROUP BY `c`", "SUBQUERY_TEST")

SELECT
    CAST(`country_name` AS String)              AS `country`,
    CAST(sum(`amount_usd`) AS Decimal(18, 2))   AS `total_amount`
FROM {{ ref('SRC', 'RAW_ORDERS_WEB') }}
GROUP BY `country_name`
