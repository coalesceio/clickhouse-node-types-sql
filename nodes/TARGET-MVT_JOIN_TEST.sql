@id("76a0aca3-35ee-49da-b3b2-626bcac25cf5")
@nodeType("SQLMaterializedView")
@description("Lineage test: @mv joining RAW_ORDERS_APP (left, fires the MV) to RAW_ORDERS_WEB")
@engine("SummingMergeTree")
@orderBy("`country`")
@mv("SELECT multiIf(`a`.`country_code` = 'IN', 'India', `a`.`country_code` = 'US', 'USA', `a`.`country_code`) AS `country`, toDecimal64(sum(`a`.`amount_cents`) / 100, 2) AS `total_amount` FROM {{ ref('SRC', 'RAW_ORDERS_APP') }} AS `a` LEFT JOIN {{ ref('SRC', 'RAW_ORDERS_WEB') }} AS `w` ON `a`.`event_ts` = `w`.`created_at` GROUP BY `country`", "JOIN_TEST")

SELECT
    CAST(`country_name` AS String)              AS `country`,
    CAST(sum(`amount_usd`) AS Decimal(18, 2))   AS `total_amount`
FROM {{ ref('SRC', 'RAW_ORDERS_WEB') }}
GROUP BY `country_name`
