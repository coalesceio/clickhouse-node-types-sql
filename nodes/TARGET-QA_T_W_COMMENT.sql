@id("0e1f0a00-0000-4000-8000-0000000003d2")
@nodeType("SQLWork")
@description("Work SQL ending with a line comment")
SELECT
    `c`.`cust_id`  AS `cust_id`  @not_null @uniqueness,
    `c`.`segment`  AS `segment`  @accepted_values("RETAIL, CORPORATE, SMB")
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
WHERE `c`.`cust_id` > 0
-- trailing comment: last line of the node
