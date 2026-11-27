# Prácticas 1, 2 y 3 de SQL con SQLite

Entrega de 21 ejercicios que cubren la creación de tablas, la inserción de registros y la consulta de datos de un zoológico y un catálogo de películas. Cada carpeta de práctica contiene los scripts numerados en `src/`, su base SQLite en `data/` y un documento `docs/uso_de_ia.md` con las decisiones de implementación y el uso de IA.

| Práctica | Base de datos | Contenido |
| --- | --- | --- |
| [1 · ParaiZoo](practica_1.pptx/) | `parazoo.db` | 5 scripts que crean la tabla `ParaiZooHuesped` e insertan cinco animales, con restricciones de datos y fechas de nacimiento opcionales. |
| [2 · Catálogo de películas](practica_2.pptx/) | `moviebig.db` | 10 consultas sobre `movies` que filtran por título, sinopsis, estado, fecha, duración, presupuesto, ingresos y valoraciones. |
| [3 · Producción cinematográfica](practica_3.pptx/) | `moviebig.db` | 6 consultas sobre `movies` que filtran por país, ordenan los resultados y eligen un título alternativo cuando falta el original. |

## Cómo ejecutar los ejercicios

1. Abre en un cliente SQLite la base de `data/` **dentro de la carpeta de la práctica**. Las bases de las prácticas 2 y 3 comparten el nombre `moviebig.db`. Si usas SQLTools en VS Code, selecciona la conexión correspondiente y ajusta las rutas absolutas de [`.vscode/settings.json`](.vscode/settings.json) si el repositorio está en otra ubicación.
2. En la práctica 1, ejecuta los scripts del `01` al `05` en orden. Los scripts del `02` al `05` insertan filas cada vez que se ejecutan. Usa una copia de la base si quieres conservar los datos originales.
3. En las prácticas 2 y 3, puedes ejecutar los scripts de forma independiente. Por ejemplo, desde la raíz del repositorio, con `sqlite3` instalado y usando PowerShell:

   ```powershell
   Get-Content -Raw .\practica_2.pptx\src\ejercicio_01.sql | sqlite3 .\practica_2.pptx\data\moviebig.db
   ```

El ejercicio 03 de la práctica 3 devuelve cero filas porque `release_date` contiene fechas sin hora y el filtro requiere una hora de estreno.
