@id("c705b894-2dc2-444a-a4ed-3dd6d046e0da")
@nodeType("SQLDimension")
SELECT
    generateUUIDv4()                                    AS `DIM_region_KEY`      @id("1bfc97") @isSurrogateKey @defaultValue("generateUUIDv4()"),
    `r_regionkey`                                       AS `r_regionkey`         @id("c51c0c") @isBusinessKey,
    `r_name`                                            AS `r_name`              @id("190088"),
    `r_comment`                                         AS `r_comment`           @id("1e1190"),
    1                                                   AS `SYSTEM_VERSION`      @id("6b3ba7") @isSystemVersion,
    'Y'                                                 AS `SYSTEM_CURRENT_FLAG` @id("9e970e") @isSystemCurrentFlag,
    now64(6)                                            AS `SYSTEM_CREATE_DATE`  @id("64d675") @isSystemCreateDate,
    now64(6)                                            AS `SYSTEM_UPDATE_DATE`  @id("c7bfc6") @isSystemUpdateDate,
    CAST('2299-12-31 23:59:59.999999' AS DateTime64(6)) AS `SYSTEM_END_DATE`     @id("26b79c") @isSystemEndDate
FROM {{ ref('TARGET', 'WRK_region') }} `WRK_region`