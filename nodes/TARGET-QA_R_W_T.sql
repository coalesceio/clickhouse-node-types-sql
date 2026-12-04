@id("0e1f0a00-0000-4000-8000-00000000a001")
@nodeType("SQLWork")
@description("Regression: Work table - add, drop, rename column, widen type, Decimal scale, description")
SELECT
    `c`.`cust_id`     AS `cust_id`         @id("r1a001"),
    `c`.`segment`     AS `segment_renamed` @id("r1a002"),
    CAST(`c`.`balance` AS Decimal(18, 4)) AS `balance` @id("r1a003") @description("balance after"),
    CAST(`c`.`cust_id` AS UInt64) AS `small_num`  @id("r1a004")
    ,
    `c`.`updated_at`  AS `added_col`       @id("r1a006")
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
