# Módulos

**Para qué sirve:** describe qué hace cada módulo y dónde se usa.

Las historias detalladas de cada módulo están en [historias de usuario](10-historias-usuario.md).

**Alcance reducido (13-11-2026):** se construyen M1 a M6, M9, la impresión de la matriz (parte de M10) y M11 como notificaciones internas y por correo. M7 y M8 quedan fuera. El 28-11-2026 volvieron como extras el panel (M12, sin equipos ni EPP), las políticas impresas (M10) y el cálculo de la comisión (M2). No hay áreas: todo se trabaja a nivel de empresa. No hay integración con Google ni app para teléfono.

## M1. Empresas y acceso

**Propósito:** dar a cada empresa un espacio aislado y controlar quién entra.

- Registrar una empresa e iniciar sesión con **Acceso** (correo institucional) y el vínculo de esa empresa.
- Agregar vínculos (`Persona` + **Acceso** + rol) y gestionar su estado.
- Crear las cuentas de los **encuestados**, una a una o en lote: vínculos con el rol `encuestado`, que solo responden encuestas, ven sus notificaciones, consultan las políticas vigentes y reportan eventos de forma anónima.
- Trabajar en otra empresa: nuevo inicio de sesión con el vínculo de esa empresa (no hay “cambiar empresa” en la misma sesión).
- Administrar los contenidos comunes de la plataforma: rubros, categorías de riesgo, preguntas (con su tipo), peligros y plantillas.

**Se usa en:** web.

## M2. Perfil de empresa

**Propósito:** conocer a la empresa para saber qué le aplica.

- Registrar razón social, RTN, dirección, actividad económica y número de trabajadores permanentes.
- Elegir el rubro: oficina administrativa, comercio o tienda, maquila o fábrica, o construcción.

- Saber cuántos representantes exige la Comisión Mixta según el número de trabajadores permanentes, y recordar que un cambio en ese número se comunica a la Secretaría de Trabajo (HU-028, desde el 28-11-2026). Norvia no registra la comisión: M7 sigue fuera de alcance.
- Elegir el color de marca y el logo de la empresa, que ven todas las personas con vínculo activo; los avisos y los colores de riesgo no cambian (HU-121, desde el 29-11-2026).

La empresa es la única unidad organizativa: no se registran áreas.

**Se usa en:** web.

## M3. Diagnóstico de contexto

**Propósito:** conocer el contexto de la organización a través de sus trabajadores, para identificar sus riesgos.

Cada rubro tiene categorías de riesgo, como trabajo en alturas o alto voltaje, y cada categoría tiene preguntas exploratorias. Rubros, categorías y preguntas se guardan en la base de datos. Las categorías disponibles se filtran por el rubro de la empresa. Cada pregunta tiene un **tipo** que decide cómo se muestra y se valida: respuesta breve (texto), selección única (una opción) o selección múltiple (varias opciones).

1. El Responsable de SST elige las categorías que quiere explorar. Solo ve las de su rubro.
2. Norvia crea la encuesta con una primera **versión** en borrador, con las preguntas de esas categorías. El Responsable de SST puede editarla y ver la vista previa.
3. El Responsable de SST publica la versión. Si después edita la encuesta, se crea una versión nueva en borrador; los encuestados siguen viendo la versión publicada hasta que se publique la nueva, y cada respuesta conserva la versión que se contestó.
4. Los **encuestados** entran con su cuenta y responden un **formulario dinámico**: Norvia pinta cada pregunta con el control de su tipo y valida la respuesta igual en el formulario y en el servidor. Cada encuestado responde una sola vez.
5. Las respuestas son **anónimas**: Norvia guarda que la persona participó, pero no qué respondió.
6. Norvia muestra un **reporte anónimo** de la empresa con gráficos por pregunta y comparativas entre encuestas, cuando hay al menos 3 respuestas.
7. Norvia sugiere peligros. Cada pregunta puede asociarse a un peligro y a la respuesta que indica exposición: una opción de selección. Si al menos una respuesta indica exposición, el peligro se sugiere, indicando cuántas respuestas lo respaldan.

Los peligros sugeridos pasan a la matriz de riesgos, donde el Responsable de SST los confirma. Corresponde a la idea de "contexto de la organización" de ISO 45001.

**Se usa en:** web, también desde el navegador del teléfono.

## M4. Matriz de riesgos

**Propósito:** identificar, evaluar y controlar los riesgos de la empresa.

- Revisar los peligros sugeridos por la encuesta y agregar otros.
- Evaluar cada riesgo por probabilidad y severidad para obtener su nivel.
- Definir controles, de mayor a menor efectividad: eliminar, sustituir, controles de ingeniería, controles administrativos y equipo de protección personal. Norvia **sugiere controles** a partir de las plantillas del peligro, y el Responsable SST los acepta, edita o descarta.
- Volver a evaluar con los controles aplicados, lo que da el riesgo residual.
- Ver la matriz completa y su historial.
- **Imprimir la matriz** o descargarla en PDF (historia HU-075, del módulo M10).

Un peligro es lo que puede causar daño, como una escalera en mal estado. El riesgo combina qué tan probable es el daño y qué tan grave sería. Los riesgos son de toda la empresa, sin áreas.

**Se usa en:** web.

## M5. Plan de trabajo

**Propósito:** convertir lo detectado en acciones con dueño y fecha (plan de acción).

- Generar tareas desde los riesgos y sus controles. Otras tareas llegan de las medidas correctivas de accidentes o se crean a mano.
- Asignar responsable y fecha; el responsable recibe una notificación.
- Atender tareas y adjuntar evidencia.
- Filtrar y ver lo vencido.

**Se usa en:** web.

## M6. Accidentes e incidentes

**Propósito:** registrar lo ocurrido, entender por qué pasó y evitar que se repita.

- Reportar de forma anónima accidentes, incidentes (lo que estuvo a punto de causar daño), enfermedades profesionales (sospechosas o diagnosticadas) y condiciones inseguras, con su lugar en texto libre y adjuntos opcionales.
- Investigar causas y definir medidas correctivas, que se convierten en tareas, o descartar reportes inválidos o duplicados.
- Revisar la matriz de riesgos a partir de lo aprendido.
- Consultar estadísticas de eventos por tipo, gravedad y periodo.

No se registran personas afectadas ni días de incapacidad (recorte del 13-11-2026).

**Se usa en:** web.

## M7. Comisión y actas

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva la descripción para no reutilizar el código del módulo; no se construye.

**Propósito:** gestionar lo que la ley exige a la Comisión Mixta de Higiene y Seguridad.

- Registrar la comisión, su acta de constitución y sus integrantes, con su periodo de 2 años.
- Programar reuniones ordinarias y extraordinarias.
- Registrar asistencia y verificar quórum.
- Redactar, aprobar y firmar actas.
- Convertir acuerdos en tareas y consultar el historial.

**Se usa en:** web. Firmar actas también en teléfono.

## M8. Gestión del riesgo

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva la descripción para no reutilizar el código del módulo; no se construye.

**Propósito:** mantener en buen estado los equipos de la empresa y controlar el equipo de protección personal (EPP).

**Equipos y mantenimiento:**

- Registrar cada equipo o producto con su identificador, tipo, área y responsable de mantenimiento.
- Marcar los equipos de emergencia, como extintores o lámparas de emergencia.
- Programar la próxima fecha de mantenimiento.
- Registrar mantenimientos preventivos y reparaciones, con fotografías tomadas desde el teléfono.
- Consultar el historial de cada equipo y los mantenimientos vencidos.
- Crear tareas de reparación cuando un mantenimiento detecta un problema.

**Equipo de protección personal:**

- Registrar los artículos de EPP y los ingresos al inventario.
- Registrar las entregas a cada trabajador, indicando su área o puesto.
- Consultar el inventario disponible y las entregas por área, puesto y periodo.

**Se usa en:** teléfono para registrar mantenimientos. Web para lo demás.

## M9. Políticas y procedimientos

**Propósito:** generar la documentación del sistema de gestión sin partir de cero.

- Elegir una plantilla, como la política de SST o un procedimiento de investigación de accidentes.
- Generar el documento con los datos de la empresa.
- Editar el borrador, aprobarlo y publicarlo.
- Crear versiones nuevas y conservar las anteriores.

Cuando se aprueba una versión nueva de una política, Norvia avisa a todos los vínculos activos de la empresa, dentro de Norvia y por correo (M11).

**Se usa en:** web.

## M10. Reportes

> **Alcance reducido (13-11-2026).** Solo se construye la **matriz de riesgos** para imprimir o descargar en PDF; pasa a E1 junto con M4. El 28-11-2026 se sumaron las **políticas vigentes** en un solo documento (HU-076, E2). Los demás reportes, incluido el informe anual, quedan fuera de alcance.

**Propósito:** generar documentos con los datos ya capturados.

| Reporte | Contenido |
|---|---|
| Matriz de riesgos | Riesgos de la empresa, evaluación inicial y residual, y controles |
| Políticas | Políticas y procedimientos vigentes |
| Informe semestral | Actividades del semestre para las autoridades de trabajo |
| Informe anual | Informe para la Secretaría de Trabajo, con copia al Instituto Hondureño de Seguridad Social (IHSS) |
| Actas firmadas | Cada acta firmada en PDF |
| Historial | Todos los informes generados |

**Contenido del informe anual:**

| Sección | Qué incluye | De dónde salen los datos |
|---|---|---|
| Datos de la empresa | Razón social, RTN, dirección, actividad económica y número de trabajadores | M2 |
| Comisión de Seguridad e Higiene | Acta de constitución, integración y funciones de la Comisión Mixta | M7 |
| Estadísticas de siniestralidad | Accidentes de trabajo del periodo, enfermedades profesionales diagnosticadas o sospechosas, días de incapacidad y ausentismo | M6 |
| Gestión de prevención | Identificación de peligros, evaluación de riesgos, y mantenimiento de instalaciones y equipos de emergencia | M4, M8 |
| Equipo de protección personal | Inventario y entregas por área o puesto | M8 |
| Plan de acción y mejoras | Objetivos cumplidos durante el año, y retos o medidas correctivas para el siguiente periodo | M5, más el texto que redacta el Responsable SST |

**Se usa en:** web.

## M11. Notificaciones

**Propósito:** que nadie se pierda un aviso importante.

Norvia guarda cada notificación para su destinatario y además la envía por correo. Notifica:

- La publicación de una versión nueva de una política, a todos los vínculos activos de la empresa.
- La asignación de una tarea, a su responsable.

Cada persona ve sus notificaciones dentro de Norvia, con las no leídas destacadas, y puede abrir la política o la tarea. Si el correo falla, la notificación sigue visible y el envío se reintenta.

La integración con Google Calendar quedó fuera de alcance (recorte del 13-11-2026).

**Se usa en:** web.

## M12. Panel de avance

> **De vuelta en el alcance (28-11-2026), sin equipos, EPP ni informes.** Se construyen HU-087 y HU-089 en E2. HU-088 (equipos y EPP) y HU-090 (documentación por periodo) siguen fuera porque dependen de M8 y de los informes guardados.

**Propósito:** mostrar de un vistazo cómo va la empresa. El inicio dice qué hay por atender; el panel, cómo va la gestión.

- Riesgos por nivel, riesgos altos sin control y riesgos con evaluación residual.
- Avance del plan: porcentaje completado, tareas pendientes, en progreso y vencidas.
- Eventos del año por tipo, y los que siguen abiertos o en investigación.
- Políticas y procedimientos vigentes y en borrador.
- Lo que vence en el mes: tareas del plan y recordatorios de la ley (la reunión mensual de la comisión y el informe anual de noviembre).

Quedan fuera de alcance los mantenimientos vencidos y el inventario de EPP (M8), y la documentación lista para una auditoría (HU-090).

Lo ven el Administrador de empresa y el Responsable SST. Este módulo no guarda datos propios: lee los de los demás.

**Se usa en:** web.
