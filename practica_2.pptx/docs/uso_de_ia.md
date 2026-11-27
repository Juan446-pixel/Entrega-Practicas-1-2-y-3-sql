# Uso de IA en la práctica 2

Utilicé IA para extraer los diez enunciados de las diapositivas 23 a 32, relacionar cada campo pedido con el esquema real de `data/moviebig.db` y escribir una consulta SQLite por ejercicio en `src`. Después ejecuté las diez consultas contra la base proporcionada para comprobar su sintaxis.

Las búsquedas de texto de Terminator, «god» y «alien» usan `lower` para incluir distintas mayúsculas. En el ejercicio 1 interpreté «beneficios» como el campo `revenue` que se compara con `budget`; la base no tiene una columna de beneficio neto. En el ejercicio 10 excluí las duraciones cero, tal como exige el enunciado.

## Consultas posteriores a la IA

1. **Prompt:** «how do i solve this issue. i.e. the query should work as moviebig.db connection has already been established». La captura mostraba `SQLITE_ERROR: no such table: movies` al ejecutar `ejercicio_01.sql`. La IA comparó la configuración de SQLTools con las bases del proyecto y encontró que la conexión `moviebig` apuntaba a `data/moviebig.db`, un archivo vacío en la raíz. Cambió la ruta para apuntar a la base de `practica_2.pptx/data`, que sí contiene `movies`.

2. **Prompt:** «how to disconnect from parazoo. otheriwse the execution of the query wont work». La IA explicó cómo usar el comando de desconexión de SQLTools y seleccionar `moviebig` como conexión activa para el archivo SQL. La presencia simultánea de las dos conexiones no impide ejecutar la consulta; importa cuál utiliza el editor.

3. **Prompt:** «moviebig is already connected but when i run `C:\Users\LENOVO\Desktop\sql\practica_2.pptx\src\ejercicio_01.sql` i still get an error. why ?». La nueva captura mostraba una carpeta llamada literalmente `${workspaceFolder}`. La IA comprobó que SQLTools no había expandido esa variable y había creado allí otra base `moviebig.db` vacía. Corrigió `.vscode/settings.json` con la ruta absoluta `C:/Users/LENOVO/Desktop/sql/practica_2.pptx/data/moviebig.db` y verificó que contiene la tabla `movies`. Para aplicar el cambio en VS Code hay que desconectar y volver a conectar `moviebig`.
