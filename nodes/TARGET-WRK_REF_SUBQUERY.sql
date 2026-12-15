@id("f57dd4e9-b288-4947-8780-868b1da9f250")
@nodeType("SQLWork")
@description("Tests ref() resolution inside subqueries: derived table, scalar subquery, nested IN subquery, and refs inside @tests")
@orderBy("`p_partkey`")
@tests("SELECT 1 WHERE (SELECT count() FROM {{ this }}) = 0", true, "After")
@tests("SELECT 1 WHERE (SELECT count() FROM {{ this }}) <> (SELECT count() FROM {{ ref('SRC', 'part') }} WHERE `p_partkey` IN (SELECT `ps_partkey` FROM {{ ref('SRC', 'partsupp') }}) AND `p_partkey` IN (SELECT `l_partkey` FROM {{ ref('SRC', 'lineitem') }} WHERE `l_quantity` > 0))", false, "After")
SELECT
    `p`.`p_partkey`                                         AS `p_partkey`        @id("b04c5f") @notNull,
    `p`.`p_name`                                            AS `p_name`           @id("7c4d91"),
    `p`.`p_retailprice`                                     AS `p_retailprice`    @id("219200"),
    `ps`.`supplier_count`                                   AS `supplier_count`   @id("7f8f9a"),
    `ps`.`min_supplycost`                                   AS `min_supplycost`   @id("32f948"),
    -- scalar subquery: ref() to a SRC source
    (SELECT max(`l_shipdate`) FROM {{ ref('SRC', 'lineitem') }}) AS `latest_shipdate`  @id("50984b"),
    -- scalar subquery: ref() to a TARGET Work node
    (SELECT count() FROM {{ ref('TARGET', 'WRK_region') }})     AS `region_count`     @id("0e5575")
-- top-level ref() to a TARGET Work node
FROM {{ ref('TARGET', 'WRK_part') }} `p`
-- derived table: ref() to a SRC source inside a FROM subquery
INNER JOIN (
    SELECT
        `ps_partkey`,
        count()              AS `supplier_count`,
        min(`ps_supplycost`) AS `min_supplycost`
    FROM {{ ref('SRC', 'partsupp') }} `partsupp`
    GROUP BY `ps_partkey`
) `ps` ON `ps`.`ps_partkey` = `p`.`p_partkey`
-- nested IN subquery: ref() to a TARGET Work node two levels down
WHERE `p`.`p_partkey` IN (
    SELECT `l_partkey`
    FROM (
        SELECT `l_partkey`, `l_quantity`
        FROM {{ ref('TARGET', 'WRK_lineitem') }} `lineitem`
    ) `li`
    WHERE `li`.`l_quantity` > 0
)