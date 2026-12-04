@id("0e1f0a00-0000-4000-8000-00000000a112")
@nodeType("SQLWork")
@materializationType("view")
@description("DB default test: view reading the moved source")
SELECT `n`.`n_Nationkey` AS `n_Nationkey` @description("nation key"), `n`.`n_Regionkey` AS `n_Regionkey`
FROM {{ ref('SRCC', 'Nation_Test') }} `n`
