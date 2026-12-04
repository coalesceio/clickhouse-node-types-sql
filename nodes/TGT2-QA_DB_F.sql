@id("0e1f0a00-0000-4000-8000-00000000a107")
@nodeType("SQLFact")
@engine("MergeTree")
@partitionBy("`segment`")
@mergeStrategy("changeTracking")
@description("DB default test: Fact - column added")
SELECT
    `c`.`cust_id` AS `cust_id` @id("d7a001") @isBusinessKey,
    `c`.`segment` AS `segment` @id("d7a002"),
    `c`.`balance` AS `balance` @id("d7a003"),
    now64(6)            AS `SYSTEM_CREATE_DATE` @id("d7a090") @isSystemCreateDate,
    now64(6)            AS `SYSTEM_UPDATE_DATE` @id("d7a091") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
