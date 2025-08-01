SELECT p.name
FROM people p
WHERE p.id IN (
    -- Find person_ids of directors of movies with a rating of at least 9.0
    SELECT d.person_id
    FROM directors d
    JOIN movies m ON d.movie_id = m.id
    JOIN ratings r ON m.id = r.movie_id
    WHERE r.rating >= 9.0
)
ORDER BY p.name ASC;
