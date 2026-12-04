@id("0e1f0a00-0000-4000-8000-0000000003e3")
@nodeType("SQLWork")
@description("Wrapper reason 3 - CTEs and subqueries can have their own SETTINGS: the raw_copies CTE reads with final = 0 on purpose (every copy), the current_rows CTE follows the Coalesce setting. They cannot be pulled out without changing the result; the wrapper keeps both as written.")
WITH `raw_copies` AS (
    SELECT count() AS `n` FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }}
    SETTINGS max_threads = 8, final = 0
),
`current_rows` AS (
    SELECT count() AS `n` FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }}
)
SELECT
    CAST(`raw_copies`.`n` AS UInt64)     AS `raw_rows` ,
    CAST(`current_rows`.`n` AS UInt64)   AS `final_rows`
FROM `raw_copies`
CROSS JOIN `current_rows`
SETTINGS max_threads = 10, final = 0