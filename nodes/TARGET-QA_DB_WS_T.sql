@id("0e1f0a00-0000-4000-8000-00000000a121")
@nodeType("SQLWork")
@description("Wrong name test: new table reading a source whose location has a wrong database")
SELECT `n`.`n_Nationkey` AS `n_Nationkey` @id("dJa001"), `n`.`n_Regionkey` AS `n_Regionkey` @id("dJa002")
FROM {{ ref('SRCC', 'Nation_Test') }} `n`
