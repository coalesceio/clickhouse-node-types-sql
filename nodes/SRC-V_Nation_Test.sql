@id("ae53941d-13fe-4dd1-adf6-fc0bb8ba2383")
@nodeType("SQLView")
@materializationType("view")
@final
@joinUseNulls
@querySettings("max_memory_usage = 20000000000")
@tests("SELECT 1 WHERE (SELECT count() FROM {{ ref('SRC', 'Nation_Test') }}) = 0", true, "Before")
@tests("SELECT 1 WHERE (SELECT count() FROM {{ this }}) <> (SELECT count() FROM {{ ref('SRC', 'Nation_Test') }})", true, "After")
@description("View Created")
SELECT
    `Nation_Test`.`n_Nationkey` AS `n_Nationkey` @not_null @uniqueness @min_max(1, 5) @inHash("NATION_HASH", 1),
    `Nation_Test`.`n_Name` AS `n_Name` @not_null @rejected_values("'TEST'", "'DELETED'") @inHash("NATION_HASH", 2),
    `Nation_Test`.`n_Regionkey` AS `n_Regionkey` @not_null @accepted_values("0, 11, 13") @min_value(0) @max_value(24),
    `Nation_Test`.`n_Comment` AS `n_Comment` @empty,
    `Nation_Test`.`last_Modified` AS `last_Modified` @not_null @freshness(30, "DAY") @max_value("now()") @relative_time("<=", "last_Modified"),
    {{ get_hash('NATION_HASH', 'SHA256') }} AS `NATION_HASH` @not_null @uniqueness
FROM {{ ref('SRC', 'Nation_Test') }} `Nation_Test`
