WITH visits AS (
    SELECT pizzeria.name,
        COUNT(*)
    FROM pizzeria
        JOIN person_visits ON pizzeria.id = person_visits.pizzeria_id
    GROUP BY pizzeria.name
),
orders AS (
    SELECT pizzeria.name,
        COUNT(*)
    FROM pizzeria
        JOIN menu ON pizzeria.id = menu.pizzeria_id
        JOIN person_order ON menu.id = person_order.menu_id
    GROUP BY pizzeria.name
)
SELECT visits.name,
    COALESCE(visits.count, 0) + COALESCE(orders.count, 0) AS total_count
FROM visits
    FULL JOIN orders ON visits.name = orders.name
ORDER BY 2 DESC,
    1;