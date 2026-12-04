@id("0e1f0a00-0000-4000-8000-00000000a113")
@nodeType("SQLWork")
@description("DB default test: table reading the moved source")
SELECT `n`.`n_Nationkey` AS `n_Nationkey` @id("dDa001"), `n`.`n_Regionkey` AS `n_Regionkey` @id("dDa002")
FROM {{ ref('SRCC', 'Nation_Test') }} `n`
