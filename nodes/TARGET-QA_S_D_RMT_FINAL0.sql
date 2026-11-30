@id("0e1f0a00-0000-4000-8000-0000000003c6")
@nodeType("SQLDimension")
@engine("ReplacingMergeTree")
@mergeStrategy("changeTracking")
@querySettings("final = 0")
@description("Settings matrix: RMT Dimension, @querySettings final = 0 - own target and column tests read without FINAL")
SELECT
    `c`.`cust_id`     AS `cust_id`  @id("c6a001") @isBusinessKey @not_null,
    `c`.`segment`     AS `segment`  @id("c6a002"),
    now64(6)            AS `SYSTEM_CREATE_DATE` @id("c6a090") @isSystemCreateDate,
    now64(6)            AS `SYSTEM_UPDATE_DATE` @id("c6a091") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
