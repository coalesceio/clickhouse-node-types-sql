@id("0e1f0a00-0000-4000-8000-0000000003c5")
@nodeType("SQLDimension")
@engine("MergeTree")
@mergeStrategy("changeTracking")
@querySettings("join_use_nulls = 0")
@description("Settings matrix: Dimension, @querySettings join_use_nulls = 0 differs - unmatched join column stores ''")
SELECT
    `c`.`cust_id`                                  AS `cust_id`      @id("c5a001") @isBusinessKey,
    CAST(`r`.`region_name` AS Nullable(String))     AS `region_name`  @id("c5a002"),
    now64(6)                                         AS `SYSTEM_CREATE_DATE` @id("c5a090") @isSystemCreateDate,
    now64(6)                                         AS `SYSTEM_UPDATE_DATE` @id("c5a091") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
LEFT JOIN {{ ref('TARGET', 'QA_W_SRC_REGION') }} `r` ON `r`.`region_id` = `c`.`region_id`
