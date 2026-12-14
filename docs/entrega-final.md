# Presentación escrita de TaskFlow

## 1. Proyecto

- Repositorio: https://github.com/jostin05-ap/TaskFlow
- APK: [Descargar TaskFlow 1.0.0]https://github.com/jostin05-ap/TaskFlow/releases/tag/v1.0.0.
- Problema que resuelve: las actividades universitarias pueden quedar repartidas entre clases y plataformas, lo que dificulta recordar cuáles siguen pendientes. TaskFlow reúne las tareas en una lista y permite consultar sus detalles.
- Usuario objetivo: estudiantes universitarios que organizan entregas, exámenes y actividades semanales.
- Historial: el repositorio muestra al menos 16 commits del curso en la sección **Commits** de GitHub.

## 2. Resultado de la aplicación

![Listado remoto de tareas](capturas/01-lista.png)

La lista muestra las tareas remotas y permite buscarlas y filtrarlas.

![Detalle de una tarea](capturas/02-detalle.png)

Al seleccionar una tarea, se muestran sus detalles.

![Formulario y validación](capturas/03-formulario.png)

El formulario permite ingresar y validar los datos de una tarea.

![Error recuperable y Reintentar](capturas/04-error.png)

Si falla la carga, aparece un mensaje de error y la opción para reintentar.

## 3. Cómo funciona

- Arquitectura: View → ViewModel → Repository → TaskApiService → API.
- API: `https://jsonplaceholder.typicode.com`.
- Endpoints: `GET /todos?userId=2` para consultar; `POST /todos` para crear; `PATCH /todos/{id}` para actualizar; `DELETE /todos/{id}` para eliminar.
- Flujo comprobado: consultar la lista, abrir el detalle y probar las operaciones de crear, editar y eliminar tareas.
- Pruebas: `flutter test` — 5 pruebas pasaron. `flutter analyze` — sin errores; mostró 4 avisos informativos.
- Limitación: JSONPlaceholder simula las operaciones de escritura. Los cambios no se guardan permanentemente en el servidor.