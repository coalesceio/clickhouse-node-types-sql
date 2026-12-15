@id("4739f858-c9c9-459b-8497-e7fa32dcb428")
@nodeType("SQLDimension")
SELECT
    generateUUIDv4()                                    AS `DIM_partsupp_KEY`    @id("f0b38d") @isSurrogateKey @defaultValue("generateUUIDv4()"),
    `ps_partkey`                                        AS `ps_partkey`          @id("c0efb7") @isBusinessKey,
    `ps_suppkey`                                        AS `ps_suppkey`          @id("8cde3e"),
    `ps_availqty`                                       AS `ps_availqty`         @id("f95139"),
    `ps_supplycost`                                     AS `ps_supplycost`       @id("06b25d"),
    `ps_comment`                                        AS `ps_comment`          @id("c90e67"),
    1                                                   AS `SYSTEM_VERSION`      @id("a5088e") @isSystemVersion,
    'Y'                                                 AS `SYSTEM_CURRENT_FLAG` @id("f5ecf2") @isSystemCurrentFlag,
    now64(6)                                            AS `SYSTEM_CREATE_DATE`  @id("284fdf") @isSystemCreateDate,
    now64(6)                                            AS `SYSTEM_UPDATE_DATE`  @id("be6fd8") @isSystemUpdateDate,
    CAST('2299-12-31 23:59:59.999999' AS DateTime64(6)) AS `SYSTEM_END_DATE`     @id("c246c0") @isSystemEndDate
FROM {{ ref('TARGET', 'WRK_partsupp') }} `WRK_partsupp`