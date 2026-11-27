SELECT title, length(tagline) AS longitud_tagline, popularity, tagline FROM movies WHERE length(tagline) > 100;
