@id("bcd370c5-ff0c-49f3-b1a2-7570141b43cd")
@nodeType("SQLMaterializedView")
@mv("SELECT `n_Nationkey`, `n_Name`, `n_Regionkey`, `n_Comment`, `last_Modified` FROM {{ ref('SRC', 'Nation_Test') }}", "Nation_Test")
@mv("SELECT `customer_id`, `name`, `segment`, `status`, `balance`, `discount`, `is_active`, `signup_date`, `created_at`, `updated_at`, `c_custkey`, `c_name`, `c_address`, `c_mktsegment` FROM {{ ref('SRC', 'rx_customer') }}", "rx_customer")

SELECT
    `n_Nationkey` AS `n_Nationkey` @id("c61cd4"),
    `n_Name` AS `n_Name` @id("cb22af"),
    `n_Regionkey` AS `n_Regionkey` @id("e2f513"),
    `n_Comment` AS `n_Comment` @id("8ac975"),
    `last_Modified` AS `last_Modified` @id("3de9c4")
FROM {{ ref('SRC', 'Nation_Test') }}