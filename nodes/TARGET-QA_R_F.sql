@id("0e1f0a00-0000-4000-8000-00000000a006")
@nodeType("SQLFact")
@engine("MergeTree")
@mergeStrategy("changeTracking")
@description("Regression: Fact - drop column, add column")
SELECT
    `c`.`cust_id`     AS `cust_id`     @id("r6a001") @isBusinessKey,
    `c`.`segment`     AS `segment`     @id("r6a002"),
    `c`.`balance`     AS `balance`     @id("r6a004"),
    now64(6)            AS `SYSTEM_CREATE_DATE` @id("r6a090") @isSystemCreateDate,
    now64(6)            AS `SYSTEM_UPDATE_DATE` @id("r6a091") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
