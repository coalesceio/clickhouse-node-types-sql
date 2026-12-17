@id("22769313-0fa1-468b-811a-4e4c8a1028a6")
@nodeType("SQLMaterializedView")
@description("Lineage test: DUMMY_LINEAGE is referenced only inside @mv, never in the final SELECT")
@engine("SummingMergeTree")
@orderBy("`country`")
@mv("SELECT `country` AS `country`, toDecimal64(0, 2) AS `total_amount` FROM {{ ref('SRC', 'DUMMY_LINEAGE') }}", "DUMMY_TEST")

SELECT
    CAST(`country_name` AS String)              AS `country`,
    CAST(sum(`amount_usd`) AS Decimal(18, 2))   AS `total_amount`
FROM {{ ref('SRC', 'RAW_ORDERS_WEB') }}
GROUP BY `country_name`
