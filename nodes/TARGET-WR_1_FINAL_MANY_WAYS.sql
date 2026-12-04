@id("0e1f0a00-0000-4000-8000-0000000003e1")
@nodeType("SQLWork")
@description("Wrapper reason 1 - FINAL can be written in many ways: the FINAL keyword, SETTINGS final = 1 in a subquery, the word final in a string, a comment and a column name. Searching the SQL text for FINAL cannot tell them apart; the package never reads them and puts its own setting on the wrapper.")
SELECT
    CAST((SELECT count() FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }} FINAL) AS UInt64)                  AS `final_keyword_rows`,   -- FINAL keyword
    CAST((SELECT count() FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }} SETTINGS max_threads = 8, final = 1) AS UInt64) AS `final_setting_rows`, -- final = 1 in a subquery (final cannot be the first setting here: the Coalesce parser reads it as the FINAL keyword)
    CAST((SELECT count() FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }} SETTINGS max_threads = 8, final = 0) AS UInt64) AS `raw_rows`, -- final = 0 in a subquery
    CAST((SELECT count() FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }}) AS UInt64)                        AS `coalesce_final_rows`,  -- follows the Coalesce setting on the wrapper
    'read with final or not?'                                          AS `final_in_a_string`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
WHERE `c`.`cust_id` = 1
SETTINGS max_threads = 10
