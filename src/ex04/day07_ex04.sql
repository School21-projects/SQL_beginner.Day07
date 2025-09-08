WITH visits AS (
    SELECT person.name,
        COUNT(*) AS count_of_visits
    FROM person
        JOIN person_visits ON person.id = person_visits.person_id
    GROUP BY person.name
)
SELECT *
FROM visits
WHERE count_of_visits > 3;