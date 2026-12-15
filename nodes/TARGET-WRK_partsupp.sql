@id("8e5bd02d-6267-47b7-89d2-4c5fe70bb7e9")
@nodeType("SQLWork")
@orderBy("`ps_partkey`", "`ps_suppkey`")
SELECT
    `ps_partkey`    AS `ps_partkey`    @id("65b79c"),
    `ps_suppkey`    AS `ps_suppkey`    @id("b061aa"),
    `ps_availqty`   AS `ps_availqty`   @id("35f07d"),
    `ps_supplycost` AS `ps_supplycost` @id("a6b12c"),
    `ps_comment`    AS `ps_comment`    @id("4343ca")
FROM {{ ref('SRC', 'partsupp') }} `partsupp`