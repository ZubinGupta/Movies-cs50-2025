SELECT m.title
FROM movies m
WHERE m.id IN (
    -- Find movie IDs associated with Bradley Cooper
    SELECT s.movie_id
    FROM stars s
    WHERE s.person_id = (
        -- Find the ID of Bradley Cooper
        SELECT id
        FROM people
        WHERE name = 'Bradley Cooper'
    )
)
AND m.id IN (
    -- Find movie IDs associated with Jennifer Lawrence
    SELECT s.movie_id
    FROM stars s
    WHERE s.person_id = (
        -- Find the ID of Jennifer Lawrence
        SELECT id
        FROM people
        WHERE name = 'Jennifer Lawrence'
    )
)
ORDER BY m.title ASC;
