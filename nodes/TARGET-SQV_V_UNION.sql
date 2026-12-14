@id("0e1f0a00-0000-4000-8000-0000000a7020")
@nodeType("SQLView")
@materializationType("view")
@description("SQL View test: top-level UNION ALL and UNION DISTINCT (base rows + lookup rows + base rows again, deduplicated: 4 rows)")
@tests("SELECT 1 WHERE (SELECT count() FROM {{ this }}) <> 4", true, "After")
SELECT `b`.`id` AS `id` @id("sqvu01") @description("row id or group id") @not_null, `b`.`name` AS `name` @id("sqvu02") @description("row name or group name"), 'base' AS `src` @id("sqvu03")
FROM {{ ref('TARGET', 'SQV_BASE_T') }} `b`
WHERE `b`.`id` < 3
UNION ALL
SELECT `g`.`grp` AS `id`, `g`.`grp_name` AS `name`, 'lookup' AS `src`
FROM {{ ref('TARGET', 'SQV_GRP_T') }} `g`
UNION DISTINCT
SELECT `b2`.`id` AS `id`, `b2`.`name` AS `name`, 'base' AS `src`
FROM {{ ref('TARGET', 'SQV_BASE_T') }} `b2`
