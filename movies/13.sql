SELECT p.name
FROM people p
WHERE p.id IN (
    -- Find person IDs who starred in movies with Kevin Bacon
    SELECT s.person_id
    FROM stars s
    WHERE s.movie_id IN (
        -- Find movie IDs associated with Kevin Bacon
        SELECT s.movie_id
        FROM stars s
        JOIN people p ON s.person_id = p.id
        WHERE p.name = 'Kevin Bacon' AND p.birth = 1958
    )
)
AND p.name != 'Kevin Bacon'  -- Exclude Kevin Bacon from the results
ORDER BY p.name ASC;
