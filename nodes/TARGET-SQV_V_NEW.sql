@id("0e1f0a00-0000-4000-8000-0000000a7013")
@nodeType("SQLView")
@materializationType("view")
@description("SQL View test: simple view on the base table")
SELECT `n`.`grp` AS `grp` @id("sqvs01"), `n`.`amt` AS `amt` @id("sqvs02")
FROM {{ ref('TARGET', 'SQV_BASE_T') }} `n`
