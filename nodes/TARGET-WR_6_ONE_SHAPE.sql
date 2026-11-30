@id("0e1f0a00-0000-4000-8000-0000000003e6")
@nodeType("SQLDimension")
@engine("MergeTree")
@mergeStrategy("changeTracking")
@querySettings("join_use_nulls = 0")
@description("Wrapper reason 6 - one shape for every node type: a Dimension already ran the user's SQL inside its SOURCE_ROWS CTE with the package SETTINGS outside. Work, plain-insert Fact and views now use the same shape, so @querySettings join_use_nulls = 0 behaves here exactly as on the Work node WR_5_PRIORITY.")
SELECT
    `c`.`cust_id`                                       AS `cust_id`      @id("e6a001") @isBusinessKey,
    CAST(`r`.`region_name` AS Nullable(String))         AS `region_name`  @id("e6a002"),
    now64(6)                                             AS `SYSTEM_CREATE_DATE` @id("e6a090") @isSystemCreateDate,
    now64(6)                                             AS `SYSTEM_UPDATE_DATE` @id("e6a091") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_CUST') }} `c`
LEFT JOIN {{ ref('TARGET', 'QA_W_SRC_REGION') }} `r` ON `r`.`region_id` = `c`.`region_id`
