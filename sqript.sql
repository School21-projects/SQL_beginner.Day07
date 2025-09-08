INSERT INTO menu (id, pizzeria_id, pizza_name, price)
VALUES (19, 2, 'greek pizza', 800);
INSERT INTO menu (id, pizzeria_id, pizza_name, price)
VALUES (
        (
            SELECT MAX(id) + 1
            FROM menu
        ),
        (
            SELECT pizzeria.id
            FROM pizzeria
            WHERE pizzeria.name = 'Dominos'
        ),
        'sicilian pizza',
        900
    );
INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
VALUES (
        (
            SELECT MAX(id) + 1
            FROM person_visits
        ),
        (
            SELECT id
            FROM person
            WHERE name = 'Denis'
        ),
        (
            SELECT id
            FROM pizzeria
            WHERE name = 'Dominos'
        ),
        '2022-02-24'
    ),
    (
        (
            SELECT MAX(id) + 2
            FROM person_visits
        ),
        (
            SELECT id
            FROM person
            WHERE name = 'Irina'
        ),
        (
            SELECT id
            FROM pizzeria
            WHERE name = 'Dominos'
        ),
        '2022-02-24'
    );
INSERT INTO person_order (id, person_id, menu_id, order_date)
VALUES (
        (
            SELECT MAX(id) + 1
            FROM person_order
        ),
        (
            SELECT id
            FROM person
            WHERE name = 'Denis'
        ),
        (
            SELECT id
            FROM menu
            WHERE pizza_name = 'sicilian pizza'
        ),
        '2022-02-24'
    ),
    (
        (
            SELECT MAX(id) + 2
            FROM person_order
        ),
        (
            SELECT id
            FROM person
            WHERE name = 'Irina'
        ),
        (
            SELECT id
            FROM menu
            WHERE pizza_name = 'sicilian pizza'
        ),
        '2022-02-24'
    );
UPDATE menu
SET price = price * 0.9
WHERE pizza_name = 'greek pizza';
INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT (
        SELECT MAX(person_order.id)
        FROM person_order
    ) + list AS id,
    person.id AS person_id,
    menu.id AS menu_id,
    '2022-02-25' AS order_date
FROM menu
    CROSS JOIN person
    JOIN generate_series(
        1,
        (
            SELECT MAX(id)
            FROM person
        )
    ) AS list ON list = person.id
WHERE menu.pizza_name = 'greek pizza';
DELETE FROM person_order
WHERE order_date = '2022-02-25';
DELETE FROM menu
WHERE pizza_name = 'greek pizza';
INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
VALUES (
        (
            SELECT MAX(id) + 1
            FROM person_visits
        ),
        (
            SELECT id
            FROM person
            WHERE name = 'Dmitriy'
        ),
        (
            SELECT pizzeria.id
            FROM pizzeria
                JOIN menu ON pizzeria.id = menu.pizzeria_id
            WHERE menu.price < 800
                AND pizzeria.name != 'Papa Johns'
            LIMIT 1
        ), '2022-01-08'
    );