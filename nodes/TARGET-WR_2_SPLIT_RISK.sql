@id("0e1f0a00-0000-4000-8000-0000000003e2")
@nodeType("SQLWork")
@description("Wrapper reason 2 - splitting a query is risky: this SQL ends with a string that contains ') SETTINGS final = 0'. The old 'text after the last )' rule read it as the node's own SETTINGS and appended to it, which breaks the SQL. With the wrapper the package never cuts the text, so it runs as written.")
SELECT
    `c`.`cust_id`   AS `cust_id`,
    `c`.`segment`   AS `segment`
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
WHERE `c`.`segment` != 'not a real segment) SETTINGS final = 0'
