@id("0e1f0a00-0000-4000-8000-00000000a116")
@nodeType("SQLWork")
@materializationType("view")
@description("DB default test: view reading the source through ref_no_link (no lineage)")
SELECT CAST(`n`.`n_Nationkey` AS UInt32) AS `n_Nationkey`, CAST(`n`.`n_Regionkey` AS UInt32) AS `n_Regionkey`
FROM {{ ref_no_link('SRCC', 'Nation_Test') }} `n`
