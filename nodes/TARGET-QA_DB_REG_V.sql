@id("0e1f0a00-0000-4000-8000-00000000a114")
@nodeType("SQLWork")
@materializationType("view")
@description("DB default test: view reading the region source (same-database move)")
SELECT `r`.`r_regionkey` AS `r_regionkey`, `r`.`r_name` AS `r_name`
FROM {{ ref('SRCB', 'region') }} `r`
