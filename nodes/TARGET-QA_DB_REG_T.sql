@id("0e1f0a00-0000-4000-8000-00000000a115")
@nodeType("SQLWork")
@description("DB default test: table reading the region source (same-database move)")
SELECT `r`.`r_regionkey` AS `r_regionkey` @id("dFa001"), `r`.`r_name` AS `r_name` @id("dFa002")
FROM {{ ref('SRCB', 'region') }} `r`
