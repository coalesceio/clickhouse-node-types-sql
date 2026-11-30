@id("0e1f0a00-0000-4000-8000-0000000003e7")
@nodeType("SQLDimension")
@engine("ReplacingMergeTree")
@querySettings("final = 1")
@description("Wrapper reason 7 - column tests behave consistently: final = 1 from @querySettings also reaches the column tests and the node's reads of its own target. Each run inserts a new copy of every row (load_marker changes); @uniqueness on cust_id still passes, even with readWithFinal = false, because the test reads with FINAL.")
SELECT
    `s`.`cust_id`                             AS `cust_id`      @id("e7a001") @isBusinessKey @uniqueness @not_null,
    `s`.`city`                                AS `city`         @id("e7a002"),
    toUInt32(toUnixTimestamp(now()))           AS `load_marker`  @id("e7a003"),
    now64(6)                                   AS `SYSTEM_CREATE_DATE` @id("e7a090") @isSystemCreateDate,
    now64(6)                                   AS `SYSTEM_UPDATE_DATE` @id("e7a091") @isSystemUpdateDate
FROM {{ ref('TARGET', 'QA_W_SRC_DIM') }} `s`
