@id("0e1f0a00-0000-4000-8000-0000000a7005")
@nodeType("SQLView")
@materializationType("view")
@description("SQL View test: @joinUseNulls with a LEFT JOIN, grp_name not Nullable (warning expected)")
@joinUseNulls
@tests("SELECT 1 WHERE (SELECT count() FROM {{ this }} WHERE `id` = 1) = 0", true, "After")
SELECT `b`.`id` AS `id` @id("sqve01"), `g`.`grp_name` AS `grp_name` @id("sqve02")
FROM {{ ref('TARGET', 'SQV_BASE_T') }} `b`
LEFT JOIN {{ ref('TARGET', 'SQV_GRP_T') }} `g` ON `b`.`grp` = `g`.`grp`
