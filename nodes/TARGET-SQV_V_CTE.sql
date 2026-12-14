@id("0e1f0a00-0000-4000-8000-0000000a7008")
@nodeType("SQLView")
@materializationType("view")
@description("SQL View test: CTE + DISTINCT")
WITH `g` AS (SELECT `grp`, sum(`amt`) AS `total` FROM {{ ref('TARGET', 'SQV_BASE_T') }} GROUP BY `grp`)
SELECT DISTINCT `g`.`grp` AS `grp` @id("sqvh01"), `g`.`total` AS `total` @id("sqvh02")
FROM `g`
