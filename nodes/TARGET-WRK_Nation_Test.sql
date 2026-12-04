@id("ee553150-7696-455a-b740-9242722e45b2")
@nodeType("SQLWork")
WITH `n` AS (
    SELECT `n_Nationkey`, `n_Name`
    FROM {{ ref('SRC', 'Nation_Test') }}
    SETTINGS max_threads = 2, final = 0
)
SELECT
    `n`.`n_Nationkey` AS `n_Nationkey`,
    `n`.`n_Name`      AS `n_Name`
FROM `n`