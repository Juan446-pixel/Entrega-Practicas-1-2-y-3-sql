# Uso de IA en la práctica 1

Utilicé IA para leer los enunciados de las diapositivas 24 a 29, convertir las fechas al formato `AAAA-MM-DD`, pasar gramos a kilogramos y redactar una sentencia SQL por ejercicio. Contrasté las columnas con `data/parazoo.db` y comprobé las inserciones en una base temporal SQLite.

La diapositiva 28 repite el ejercicio 4 de la 27; por eso hay una sola inserción de Fresa. Para Parches calculé la fecha de nacimiento: siete días después del 13/09/2019 cumplía dos años, así que nació el 20/09/2017. El sexo masculino se deduce de «castrado». Dejé `FechaNacimiento` como `NULL` para Fresa y Nilo porque el enunciado desconoce su edad. Añadí `Castrado` para conservar el dato de Parches.

**Orden de uso:** ejecutar `src/ejercicio_01.sql` y luego los ejercicios 02 a 05. El archivo `data/parazoo.db` incluía una tabla vacía con `FechaNacimiento NOT NULL` y sin `Castrado`; actualicé esa tabla al esquema del ejercicio 01. `CREATE TABLE IF NOT EXISTS` permite volver a ejecutar el primer archivo sin borrar registros.

## Consultas posteriores a la IA

1. **Prompt:** «help me fix this error when running `C:\Users\LENOVO\Desktop\sql\practica_1.pptx\src\ejercicio_01.sql`». La captura mostraba `SQLITE_ERROR: table ParaiZooHuesped already exists`. La IA revisó que la tabla existente estaba vacía, actualizó su esquema y cambió la creación a `CREATE TABLE IF NOT EXISTS`. Verificó que el ejercicio 01 pudiera ejecutarse dos veces y que las cinco inserciones fueran válidas.

2. **Prompt:** «is the fact that the json is empty expected ?». La captura mostraba un archivo JSON con `[]` tras ejecutar el `INSERT` de Nilo. La IA explicó que un `INSERT` no devuelve filas, pero comprobó que la base `data/parazoo.db` seguía vacía. Recomendó confirmar la conexión de la extensión SQL y ejecutar `SELECT * FROM ParaiZooHuesped WHERE Nombre = 'Nilo';` para verificar dónde se guardó el dato.
