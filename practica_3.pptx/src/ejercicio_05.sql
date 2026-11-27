SELECT production_countries, original_language, title,
       COALESCE(NULLIF(trim(original_title), ''), NULLIF(trim(title), ''), 'Sin título') AS NombreFinal
FROM movies
ORDER BY production_countries ASC;
