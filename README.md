# taskflow

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


## Alcance de TaskFlow

Problema: Las actividades universitarias están repartidas entre clases y plataformas, y cuesta recordar cuáles siguen pendientes.
Usuario objetivo: Estudiantes universitarios que planifican entregas, exámenes y actividades semanales.
### Historias de usuario y criterios de aceptación
1. Como estudiante, quiero ver mis tareas académicas para saber qué debo hacer.
   Criterio: La lista muestra el título, la prioridad y el estado de cada tarea.
2. Como estudiante, quiero abrir una tarea para consultar sus detalles.
   Criterio: Al tocar una tarjeta, el detalle muestra la tarea seleccionada, su descripción, prioridad, estado y usuario.
3.  Como estudiante, quiero registrar una tarea para no olvidar una actividad académica.
   Criterio: El formulario futuro permite ingresar título, descripción y prioridad; al guardar una tarea válida, aparece en la lista.
4. Como estudiante, quiero editar una tarea para corregir su información.
   Criterio: Después de guardar los cambios, la lista y el detalle muestran los datos actualizados.
5. Como estudiante, quiero eliminar una tarea que ya no necesito.
   Criterio: Después de confirmar la eliminación, la tarea deja de aparecer en la lista.
### Modelo de datos
Task: id (entero único), title (texto), description (texto),
priority (Alta, Media o Baja), isCompleted (verdadero/falso),
userId (entero que identifica al usuario de prueba).

### Pantallas previstas
Lista: tarjetas de tareas y acción para crear.
Detalle: información completa y futuras acciones de editar o eliminar.
Formulario: campos de título, descripción y prioridad.

### Requisitos no funcionales
La navegación debe tener textos comprensibles.
Un id inexistente debe mostrar un mensaje en vez de cerrar la app.

### Contrato de API que necesitaremos
GET /tasks        listar tareas
GET /tasks/:id    consultar detalle
POST /tasks       crear tarea
PATCH /tasks/:id  actualizar tarea
DELETE /tasks/:id eliminar tarea

La API concreta se elegirá después. Estas rutas son requisitos, no
direcciones de un servidor ya conectado.

## API de tareas

TaskFlow consulta las tareas de JSONPlaceholder usando Dio.

- **URL:** `https://jsonplaceholder.typicode.com/todos?userId=2`
- **Parámetro elegido:** `userId=2`. La aplicación consulta las tareas asociadas a ese usuario.
- **Campos recibidos:** `userId`, `id`, `title` y `completed`.
- **Mapeo:** la API entrega `completed`; TaskFlow lo convierte en `isCompleted`.
- **Valores predeterminados:** la API no envía `description` ni `priority`. TaskFlow completa `description` con `Sin descripción (API)` y `priority` con `Sin prioridad (API)`.
- **Estado:** marcar una tarea como completada todavía solo cambia el estado local de la aplicación; no actualiza la API.
## Pruebas de estados asíncronos

- **Carga:** al iniciar o actualizar la lista, aparece el indicador mientras se consulta la API.
- **Éxito:** con internet y `userId = 2`, la API devuelve tareas y se muestran en el listado.
- **Lista vacía:** cambié temporalmente `userId` a `9999`. La respuesta fue una lista vacía y apareció “Todavía no hay tareas para mostrar”. Después restauré `userId = 2`.
- **Error y reintento:** desconecté temporalmente internet y pulsé Actualizar. Apareció “No se pudieron cargar las tareas” y el botón “Reintentar”. Volví a conectar internet y pulsé “Reintentar”; las tareas regresaron sin reiniciar la aplicación.

## Sesión 10: Operaciones con tareas

TaskFlow permite:

- Crear tareas desde el formulario.
- Editar el título de una tarea.
- Eliminar una tarea después de confirmar.

La aplicación usa la API `https://jsonplaceholder.typicode.com` mediante POST, PATCH y DELETE. Esta API simula los cambios, pero no los guarda; al recargar, pueden volver a aparecer los datos originales.

Para comprobarlo, se probaron las acciones de crear, editar y eliminar tareas.

## Sesión 11: Manejo de errores

TaskFlow muestra mensajes comprensibles cuando falla la conexión o la API. También permite reintentar la carga de tareas y evita repetir operaciones mientras están en curso.

Se comprobó el timeout al desconectar internet, el error HTTP 404 usando temporalmente una ruta incorrecta y la recuperación al restaurar `/todos`.

Se incluyen capturas de los dos errores y de la lista recuperada.

## Sesión 12: Pruebas

TaskFlow incluye pruebas para:

- La conversión de datos JSON al modelo `Task`.
- El estado vacío y los errores de carga en `TasksViewModel`.
- La validación del título en el formulario.
- La pantalla cuando no hay tareas.

Las pruebas usan un Repository falso, así que no necesitan conexión a internet.

Verificación: `flutter test` — 5 pruebas pasaron.