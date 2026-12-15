@id("3438f935-643b-43e3-98ab-e9a882f67d69")
@nodeType("SQLWork")
@orderBy("`p_partkey`")
SELECT
    `p_partkey`     AS `p_partkey`     @id("3bd5f9"),
    `p_name`        AS `p_name`        @id("8d2948"),
    `p_mfgr`        AS `p_mfgr`        @id("3c5873"),
    `p_brand`       AS `p_brand`       @id("6ae35c"),
    `p_type`        AS `p_type`        @id("b58b97"),
    `p_size`        AS `p_size`        @id("739cb7"),
    `p_container`   AS `p_container`   @id("dd7e27"),
    `p_retailprice` AS `p_retailprice` @id("b5e546"),
    `p_comment`     AS `p_comment`     @id("a2497e")
FROM {{ ref('SRC', 'part') }} `part`