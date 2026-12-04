@id("0e1f0a00-0000-4000-8000-00000000a120")
@nodeType("SQLWork")
@materializationType("view")
@description("Wrong name test: new view reading a source whose location has a wrong database")
SELECT `n`.`n_Nationkey` AS `n_Nationkey` @description("nation key"), `n`.`n_Regionkey` AS `n_Regionkey`
FROM {{ ref('SRCC', 'Nation_Test') }} `n`
