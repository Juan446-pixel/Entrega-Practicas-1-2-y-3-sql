-- release_date solo contiene fechas en moviebig.db: esta consulta no devuelve filas
-- hasta que la fuente incluya horas de estreno.
SELECT id, title, popularity, vote_average, release_date,
       time(release_date) AS hora_estreno, production_countries
FROM movies
WHERE production_countries LIKE '%Japan%'
  AND length(release_date) > 10
  AND time(release_date) IS NOT NULL
  AND (time(release_date) >= '22:00:00' OR time(release_date) <= '05:00:00');
