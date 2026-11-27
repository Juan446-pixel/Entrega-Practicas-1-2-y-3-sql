# Uso de IA en la práctica 3

Utilicé IA para leer los seis enunciados de las diapositivas 20 a 25, examinar el esquema y los datos de `data/moviebig.db`, escribir las consultas SQLite en `src` y ejecutarlas para verificar su sintaxis y resultados.

En el ejercicio 3, `release_date` contiene únicamente fechas (`AAAA-MM-DD`) y ninguna hora. La consulta expresa el filtro nocturno solicitado, pero devuelve cero filas con esta base: no es posible determinar la hora de estreno con los datos disponibles.

En el ejercicio 6 busqué tanto «España» como «Spain». Los registros de esta base emplean «Spain» en `production_countries` y `production_companies`; buscar solo «España» no devolvería resultados. Los países y empresas se almacenan como texto JSON, por lo que las condiciones buscan palabras dentro de ese texto.
