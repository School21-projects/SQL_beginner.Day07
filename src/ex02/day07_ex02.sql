WITH visits AS (
    SELECT pizzeria.name,
        COUNT(*),
        'visit' AS action_type
    FROM pizzeria
        JOIN person_visits ON pizzeria.id = person_visits.pizzeria_id
    GROUP BY pizzeria.name
    ORDER BY 3,
        2 DESC
    LIMIT 3
), orders AS (
    SELECT pizzeria.name,
        COUNT(*),
        'order' AS action_type
    FROM pizzeria
        JOIN menu ON pizzeria.id = menu.pizzeria_id
        JOIN person_order ON menu.id = person_order.menu_id
    GROUP BY pizzeria.name
    ORDER BY 3,
        2 DESC
    LIMIT 3
)
SELECT *
FROM orders
UNION ALL
SELECT *
FROM visits;