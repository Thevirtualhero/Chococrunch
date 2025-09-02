Use chococrunch;



SELECT
    p.brand,
    COUNT(p.product_code) AS high_calorie_product_count
FROM
    product_info AS p
JOIN
    nutrient_info AS n
ON
    p.product_code = n.product_code
WHERE
    n.`energy-kcal_value` > 300 AND p.brand IS NOT NULL AND p.brand != ''
GROUP BY
    p.brand
ORDER BY
    high_calorie_product_count DESC
LIMIT 5