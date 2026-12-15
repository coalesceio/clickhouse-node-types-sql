@id("3e5eac03-fe48-4e1d-a7ba-3728dc9757dc")
@nodeType("SQLWork")
SELECT
     `r_regionkey` AS `r_regionkey`,
     `r_name` AS `r_name`,
     `r_comment` AS `r_comment`
FROM {{ ref('SRC', 'region') }} `region`