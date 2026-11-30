@id("0e1f0a00-0000-4000-8000-0000000003c4")
@nodeType("SQLFact")
@engine("MergeTree")
@querySettings("final = 0")
@description("Settings matrix: plain-insert Fact (wrapped), @querySettings final = 0 differs - warning")
SELECT
    `c`.`cust_id`                                                AS `cust_id`      @id("c4a001"),
    CAST(`r`.`region_name` AS Nullable(String))                 AS `region_name`  @id("c4a002"),
    CAST((SELECT count() FROM {{ ref('TARGET', 'QA_D6_RMT_UP') }}) AS UInt64)                  AS `up_rows`      @id("c4a003")
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
LEFT JOIN {{ ref('TARGET', 'QA_W_SRC_REGION') }} `r` ON `r`.`region_id` = `c`.`region_id`
