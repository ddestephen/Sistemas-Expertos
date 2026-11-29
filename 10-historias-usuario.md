# Historias de usuario

**Para qué sirve:** describe todo el trabajo del proyecto, historia por historia. Estas historias se cargan al tablero del equipo.

## Cómo leer este archivo

Una historia de usuario (HU) dice quién necesita algo, qué necesita y para qué. Sus criterios de aceptación indican cuándo está terminada.

**Lenguaje de acceso:** **Persona** + **Usuario** (`Activo`: ¿puede usar la plataforma?). Credenciales en **Acceso** (correo y clave). Entrar a una empresa: **VinculoEmpresa** (`AccesoId`, **Estado** activo/suspendido/baja, **Rol**). **Staff Norvia:** `StaffPlataforma` + `RolStaffPlataforma`. Gestionar roles de empresa: vínculo `admin_empresa`, no staff de plataforma.

| Código | Contenido |
|---|---|
| `HU-001` a `HU-016` | Análisis y diseño, antes de programar |
| `HU-017` a `HU-090` | Funciones de cada [módulo](04-modulos.md) (M1 a M12) |
| `HU-091` a `HU-113` | Trabajo técnico exigido por el [curso](02-requisitos-curso.md) o necesario para el producto |
| `HU-114` a `HU-118` | Historias agregadas el 13-11-2026: política de contraseñas (HU-114), cuentas de encuestados (HU-115), notificaciones (HU-116, HU-117) y correo (HU-118) |
| `HU-119` a `HU-121` | Historias agregadas después: registro e inicio de sesión con Microsoft (HU-119 y HU-120, 27-11-2026) y color y logo de la empresa (HU-121, 29-11-2026) |

**Alcance reducido (13-11-2026):** las historias marcadas **Fuera de alcance** conservan su código, pero no se construyen. Sus módulos, M7, M8 y M12, y parte de M2, M6, M10 y M11, quedaron fuera; ver [alcance](03-alcance.md). El 28-11-2026 volvieron a E2, como Should, HU-028, HU-076, HU-087 y HU-089 (ver la [bitácora](14-cambios-realizados.md#cambio-2026-11-28-extras-mvp)).

Cada historia termina con estos datos:

- **Entrega:** Diseño, E1, E2 o Fuera de alcance, según el [alcance](03-alcance.md).
- **Dónde:** Web o No aplica. La app para teléfono quedó fuera de alcance; la web se adapta a pantallas pequeñas.
- **Prioridad:** Must (indispensable) o Should (se puede recortar si falta tiempo).
- **Depende de:** historias que deben estar listas antes.
- **Reglas:** `RN` son [reglas de negocio](07-reglas-negocio.md), `D` son [decisiones](08-decisiones-bd.md) y `art.` son artículos del [reglamento](06-marco-normativo.md).

---

## Análisis y diseño

### HU-001 | Aprobar el alcance

**Como** equipo, **quiero** aprobar los módulos, las entregas y las exclusiones, **para** saber qué vamos a construir.

**Criterios de aceptación:**

- El equipo revisó el alcance y los pendientes que le corresponden.
- La aprobación queda registrada en el tablero.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** ninguna · **Reglas:** ninguna

### HU-002 | Documentar los requerimientos funcionales

**Como** equipo, **quiero** listar los requerimientos de cada módulo, **para** tener claro qué operaciones permite el sistema.

**Criterios de aceptación:**

- Cada requerimiento explica la necesidad que atiende, quién se beneficia y su prioridad.
- Se describe qué necesita la persona para iniciar y qué resultado obtiene.
- Cada requerimiento se relaciona con al menos una HU.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-001 · **Reglas:** ninguna

### HU-003 | Documentar los requerimientos no funcionales

**Como** equipo, **quiero** definir las condiciones de calidad y operación, **para** que sean alcanzables con infraestructura gratuita.

**Criterios de aceptación:**

- Se documentan seguridad, aislamiento entre empresas, auditoría y mantenibilidad.
- La disponibilidad y el tiempo de respuesta permiten realizar las tareas previstas en condiciones normales de uso.
- Las evidencias pueden compartirse dentro de límites adecuados para el trabajo de las empresas.
- Las dependencias externas necesarias para los procesos de negocio y sus efectos ante una interrupción quedan identificados.
- Se documenta cómo se protege el anonimato de las respuestas de las encuestas.
- Se documentan las restricciones del curso.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-001 · **Reglas:** D14, D27, D28

### HU-004 | Validar las reglas de negocio

**Como** equipo, **quiero** revisar y completar las reglas de negocio, **para** que controlen correctamente el sistema.

**Criterios de aceptación:**

- Cada regla es verificable.
- Cada regla se relaciona con sus requerimientos.
- Las reglas marcadas como propuesta quedan confirmadas o ajustadas.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-002 · **Reglas:** ninguna

### HU-005 | Priorizar el backlog

**Como** equipo, **quiero** ordenar las HUs por prioridad y dependencias, **para** saber qué se hace primero.

**Criterios de aceptación:**

- Las prioridades reflejan el tamaño del equipo y el plazo real.
- Se identifican las HUs bloqueadas por pendientes.
- El backlog queda ordenado en el tablero.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-002, HU-016 · **Reglas:** ninguna

### HU-006 | Elaborar casos de uso

**Como** equipo, **quiero** describir los casos de uso principales, **para** acordar cómo se atienden las necesidades de las personas usuarias.

**Criterios de aceptación:**

- Se describen las responsabilidades de cada tipo de usuario y las funciones que puede realizar.
- Se explican los procesos principales desde la necesidad hasta el resultado esperado, incluidos los casos alternativos.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-002 · **Reglas:** ninguna

### HU-007 | Documentar los flujos principales

**Como** equipo, **quiero** documentar los flujos del producto, **para** entender la secuencia de cada operación.

**Criterios de aceptación:**

- Se documenta el registro y acceso a empresas, la creación de cuentas de encuestados, la selección de categorías, la creación, versión y respuesta anónima de encuestas en Norvia, los resultados, la sugerencia de peligros, la matriz de riesgos y su impresión, los controles sugeridos y el plan de trabajo.
- Se documenta accidente → investigación → medidas → revisión de la matriz.
- Se documenta plantilla → borrador → aprobación → versión vigente → aviso en Norvia y por correo.
- Cada flujo indica inicio, resultado, alternativas y errores.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-002 · **Reglas:** ninguna

### HU-008 | Elaborar el diccionario de datos

**Como** equipo, **quiero** definir entidades y atributos, **para** establecer la información que guardará la plataforma.

**Criterios de aceptación:**

- El diccionario explica qué información necesita cada función, qué datos son obligatorios y cómo se relacionan los conceptos del negocio.
- Se distingue la información compartida por la plataforma de la información propia de cada empresa.
- Se describe qué personas pueden acceder a cada tipo de información y con qué responsabilidades.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-001 · **Reglas:** D1 a D25

### HU-009 | Definir el aislamiento multiempresa

**Como** equipo, **quiero** definir cómo se separa la información de cada empresa, **para** garantizar que nadie vea datos ajenos.

**Criterios de aceptación:**

- Se define qué información es propia de cada empresa y qué información es común a toda la plataforma.
- Una persona con acceso a varias empresas solo consulta la información de la empresa en la que está trabajando.
- La información de una empresa no puede mezclarse, compartirse ni asociarse por error con la de otra.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-008 · **Reglas:** RN-04, RN-05, RN-06, RN-07, D1, D7, D15

### HU-010 | Diseñar el diagrama entidad-relación

**Como** equipo, **quiero** elaborar el ERD en tercera forma normal, **para** definir la estructura de la base de datos.

**Criterios de aceptación:**

- El modelo representa la información que el negocio necesita registrar y las relaciones entre ella.
- La información no se duplica de forma que produzca contradicciones en la operación.
- Se explica cómo el modelo mantiene separada la información de cada empresa.
- Las decisiones que afectan el registro y consulta de información quedan documentadas.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-008, HU-009 · **Reglas:** D1 a D25

### HU-011 | Definir restricciones e índices

**Como** equipo, **quiero** definir restricciones e índices, **para** proteger la integridad y optimizar las consultas.

**Criterios de aceptación:**

- No se permite registrar información duplicada cuando deba ser única.
- No se permite completar una operación sin la información que el negocio requiere.
- Los cambios y retiros de información preservan los registros necesarios para la operación y el historial.
- Las consultas frecuentes permiten encontrar la información en un tiempo adecuado para el uso normal.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-010 · **Reglas:** D15

### HU-012 | Definir los contratos de la API

**Como** equipo, **quiero** definir endpoints y DTOs, **para** acordar cómo se comunican los clientes con el backend.

**Criterios de aceptación:**

- Se documenta qué operaciones puede realizar cada tipo de usuario y qué información necesita para completarlas.
- Cada operación describe el resultado esperado y quién está autorizado a realizarla.
- Los mensajes explican de forma clara qué ocurrió cuando una operación no se puede completar.
- Las encuestas describen el tipo de cada pregunta, para que el formulario muestre la forma de respuesta que corresponde.
- Las funciones se usan desde la web, también desde el navegador del teléfono.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-002, HU-010 · **Reglas:** ninguna

### HU-013 | Diseñar la arquitectura del backend

**Como** equipo, **quiero** definir la arquitectura, **para** separar responsabilidades.

**Criterios de aceptación:**

- Se definen responsabilidades claras para aplicar las reglas del negocio, completar sus procesos y conservar la información necesaria.
- Los cambios en una función no deben provocar resultados distintos en otras funciones que siguen las mismas reglas.
- Se documenta cómo se amplían las funciones y cómo se informa cuando un proceso no puede completarse.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-001 · **Reglas:** ninguna

### HU-014 | Diseñar autenticación y autorización

**Como** equipo, **quiero** definir el mecanismo de acceso, **para** proteger los recursos.

**Criterios de aceptación:**

- El acceso a una empresa se concede solo a personas con una cuenta válida y autorización vigente para esa empresa.
- Las personas con acceso a varias empresas deben ingresar a cada una por separado; la información y las funciones disponibles corresponden únicamente a la empresa en la que inició sesión.
- Las funciones disponibles para cada persona corresponden al grupo de acceso al que pertenece dentro de esa empresa.
- El personal autorizado para administrar la plataforma puede realizar tareas generales, pero no consultar información de SST de las empresas ni administrar sus operaciones internas.
- La falta de autorización impide el acceso a la información o función solicitada.
- Las credenciales y la información de acceso no se muestran a otras personas.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-009 · **Reglas:** RN-03, RN-05, RN-06, RN-57, RN-63, RN-64, RN-65, RN-66, RN-67, RN-74, D1, D20, D21, D23, D24, D25

### HU-015 | Redactar el pitch de 1 página

**Como** equipo, **quiero** resumir Norvia en una página, **para** cumplir el entregable de la Fase 1 del curso.

**Criterios de aceptación:**

- Ocupa una página y define problema, solución, cliente y MVP.
- Nombre del producto: **Norvia** (Normativa + Vía).
- Coincide con el alcance aprobado.
- Indica que la plataforma prepara a la empresa y no certifica.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-001 · **Reglas:** ninguna

### HU-016 | Configurar el tablero Kanban

**Como** equipo, **quiero** cargar las HUs en GitHub Projects, **para** dar seguimiento al trabajo.

**Criterios de aceptación:**

- El equipo cuenta con un tablero común para consultar el trabajo pendiente y su avance.
- Cada historia aprobada tiene criterios claros, prioridad, entrega y una persona responsable.
- El estado del tablero permite identificar trabajo terminado, en curso y bloqueado.

**Módulo:** Diseño · **Entrega:** Diseño · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-001 · **Reglas:** ninguna

---

## M1. Empresas y acceso

### HU-017 | Registrar mi empresa

**Como** representante de una empresa, **quiero** registrarla, **para** empezar a gestionar su SST.

**Criterios de aceptación:**

- Al completar el registro, la empresa queda creada y quien la registra obtiene acceso como Administrador de empresa.
- Los datos del perfil se completan después, según HU-026.
- Un RTN de empresa repetido se rechaza con un mensaje claro.
- La contraseña queda protegida y nunca se muestra ni se almacena en texto legible.
- También se puede registrar con una cuenta de Microsoft en lugar de crear una contraseña, según HU-119.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-091, HU-092 · **Reglas:** RN-01, D2

### HU-018 | Iniciar y cerrar sesión

**Como** operador de una empresa, **quiero** iniciar y cerrar sesión con mi correo institucional, **para** acceder de forma segura.

**Criterios de aceptación:**

- El inicio de sesión permite acceder a una empresa usando credenciales válidas y autorización vigente para esa empresa.
- No se permite el acceso si la cuenta está desactivada, la empresa suspendida o el acceso de la persona a esa empresa fue retirado.
- Las credenciales incorrectas reciben un mensaje que no revela qué dato falló.
- Al cerrar sesión, deja de estar disponible el acceso de esa sesión.
- Después de iniciar sesión, el acceso queda limitado a la empresa en la que inició sesión y a las funciones del grupo al que pertenece la persona en esa empresa.
- Las personas con cuenta de Microsoft vinculada pueden entrar también con ella, según HU-120.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-017, HU-094 · **Reglas:** RN-57, RN-60, RN-66, RN-67, D1, D21, D25

### HU-019 | Acceder a otra empresa

**Como** persona con acceso a varias empresas, **quiero** ingresar a cada una por separado, **para** que la información de cada empresa no se mezcle.

**Criterios de aceptación:**

- Para trabajar en otra empresa, la persona inicia una sesión nueva en esa empresa; no hay opción de cambiar de empresa dentro de la misma sesión.
- El mismo correo permite acceder a varias empresas con la misma contraseña, sin crear una cuenta distinta para cada una.
- En cada empresa, la persona dispone de las funciones del grupo al que pertenece; puede pertenecer a grupos distintos en empresas diferentes.
- Cerrar la sesión en una empresa no cierra la sesión en otra.
- La persona no puede consultar ni modificar información de una empresa desde la sesión de otra.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-018 · **Reglas:** RN-02, RN-05, RN-58, RN-65, D1, D21

### HU-020 | Agregar personas a la empresa

**Como** Administrador de empresa, **quiero** dar de alta personas y asignarlas a un grupo de acceso, **para** que participen en la gestión según sus responsabilidades.

**Criterios de aceptación:**

- Al dar de alta a una persona, se crea su cuenta de Norvia o se reutiliza la cuenta existente, se le da acceso a la empresa y se la incorpora a un grupo de acceso.
- Las funciones disponibles se definen para cada grupo; las personas que pertenecen al grupo reciben esas funciones en esa empresa.
- Una persona no puede recibir acceso duplicado a la misma empresa.
- La misma cuenta puede permitir el acceso a varias empresas sin crear cuentas duplicadas.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-018 · **Reglas:** RN-02, D5

### HU-021 | Administrar el acceso de las personas

**Como** Administrador de empresa, **quiero** administrar el acceso de las personas y el grupo al que pertenecen, **para** controlar quién puede acceder y qué puede hacer.

**Criterios de aceptación:**

- Una persona administradora puede conceder, suspender o dar de baja el acceso de una persona a la empresa, y asignarla o cambiarla de grupo.
- Las funciones de cada grupo las define la plataforma y son las mismas en todas las empresas.
- Para suspender o dar de baja el acceso se solicita un motivo; la persona deja de poder usar Norvia para esa empresa.
- La suspensión o baja no afecta el acceso de esa persona a otras empresas.
- La empresa mantiene al menos una persona administradora con acceso vigente.
- Solo personas autorizadas pueden administrar accesos y grupos.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-020, HU-095 · **Reglas:** RN-03, RN-08, RN-59

### HU-022 | Cambiar mi contraseña

**Como** operador con acceso autorizado, **quiero** cambiar mi contraseña, **para** proteger mi entrada al sistema.

**Criterios de aceptación:**

- Antes de permitir el cambio, se envía un correo a la dirección asociada a la cuenta para confirmar que la persona puede acceder a ella.
- La contraseña solo puede cambiarse después de confirmar la solicitud desde ese correo.
- La contraseña nueva cumple la política definida en HU-114.
- Si la misma cuenta permite acceder a varias empresas, el cambio de contraseña aplica a todas.
- Quien entra solo con Microsoft y no tiene contraseña puede agregar una de la misma forma; después puede entrar también con su correo.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-018, HU-114 · **Reglas:** ninguna

### HU-114 | Definir la política de contraseñas

**Como** persona usuaria, **quiero** establecer una contraseña que cumpla los requisitos de seguridad de Norvia, **para** proteger mi cuenta.

**Criterios de aceptación:**

- El sistema acepta contraseñas de entre 8 y 64 caracteres.
- La contraseña debe incluir al menos una letra mayúscula, un número y un carácter especial (por ejemplo `!`, `@`, `#`, `$`, `%`); el espacio no cuenta como carácter especial.
- El sistema rechaza contraseñas comunes o conocidas como comprometidas.
- La política se aplica cada vez que se crea o se cambia una contraseña, no al iniciar sesión.
- Al cambiar la contraseña, se cierran las sesiones abiertas de esa cuenta en todas sus empresas.
- Si la contraseña no cumple la política, el sistema indica qué requisito debe corregirse.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-018 · **Reglas:** ninguna

### HU-023 | Administrar los catálogos

**Como** Administrador de plataforma, **quiero** mantener rubros, categorías de riesgo, preguntas exploratorias, peligros y plantillas, **para** actualizar el contenido sin programar.

**Criterios de aceptación:**

- Puedo crear, editar y desactivar elementos.
- Cada categoría pertenece a un rubro, y cada pregunta a una categoría.
- Elijo el tipo de cada pregunta (respuesta breve, selección única o selección múltiple) y puedo asociarla a un peligro con la opción que indica exposición.
- Los cambios no alteran encuestas ya generadas.
- Solo personas autorizadas para administrar los catálogos pueden hacer esos cambios.

**Módulo:** M1 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-097 · **Reglas:** RN-12, D7

### HU-024 | Consultar las empresas registradas

**Como** Administrador de plataforma, **quiero** ver las empresas registradas, **para** conocer el uso de la plataforma.

**Criterios de aceptación:**

- Se muestra el nombre, rubro, fecha de registro y cantidad de personas con acceso vigente.
- La información de SST de cada empresa solo puede consultarse por personas autorizadas de esa empresa.

**Módulo:** M1 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-017 · **Reglas:** RN-05

### HU-025 | Conectar el calendario de la empresa

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Administrador de empresa, **quiero** conectar el calendario de la empresa, **para** mantener sus fechas importantes disponibles.

**Criterios de aceptación:**

- Una persona autorizada puede conectar el calendario que utiliza la empresa.
- Cada empresa puede tener un calendario conectado a la vez.
- Una persona autorizada puede desconectar o reemplazar el calendario.
- Sin conexión, las fechas siguen disponibles en Norvia y se informa que no se sincronizan con el calendario externo.
- La información de acceso al calendario no se muestra a otras personas.

**Módulo:** M1 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-021, HU-113 · **Reglas:** RN-53, D16

### HU-115 | Crear cuentas de encuestados

**Como** Administrador de empresa, **quiero** dar acceso a los trabajadores que responderán las encuestas, **para** que cada persona participe con su propia cuenta.

**Criterios de aceptación:**

- Se permite dar de alta a una persona o cargar varias mediante una lista de nombres y correos.
- Para cada trabajador, Norvia crea una cuenta si no existe o reutiliza la cuenta existente, y concede acceso a esta empresa en el grupo de encuestados.
- Si la cuenta es nueva, nadie (ni quien da el alta) le asigna una contraseña: a la persona le llega un código a su correo para activar su cuenta y elegir su propia contraseña, que cumple la política definida en HU-114.
- En una carga por lote, Norvia informa las filas con correo inválido o acceso ya existente y continúa procesando las demás.
- El grupo de encuestados solo permite responder encuestas, consultar las notificaciones dirigidas a la cuenta, consultar las políticas vigentes y reportar eventos de forma anónima.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-020, HU-114 · **Reglas:** RN-02, RN-65, RN-74, D5


---

## M2. Perfil de empresa

### HU-026 | Completar el perfil

**Como** Administrador de empresa, **quiero** registrar los datos de mi empresa y su rubro, **para** que la plataforma sepa qué me aplica.

**Criterios de aceptación:**

- Registro razón social, RTN, dirección, actividad económica y número de trabajadores permanentes.
- Elijo uno de los 4 rubros.
- El RTN no puede repetirse entre empresas.
- Puedo actualizar los datos.

**Módulo:** M2 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-017, HU-097 · **Reglas:** RN-01, RN-09, D5, D7

### HU-027 | Registrar áreas

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Administrador de empresa, **quiero** registrar las áreas de mi empresa, **para** ubicar riesgos, equipos y responsables.

**Criterios de aceptación:**

- Las áreas se administran por separado para cada empresa.
- Una persona responsable puede asignarse a cada área.
- El área puede dejar de utilizarse sin perder los registros relacionados.

**Módulo:** M2 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-026 · **Reglas:** RN-07, D3, D4

### HU-028 | Calcular la composición de la comisión

> **De vuelta en el alcance (28-11-2026),** como extra del MVP, con los criterios adaptados a lo que sí se construye. Es Should para que sea lo primero en recortarse si falta tiempo.

**Como** Responsable SST, **quiero** saber cuántos representantes necesita la comisión, **para** cumplir la ley.

**Criterios de aceptación:**

- El perfil de la empresa muestra el resultado, calculado con el número de trabajadores permanentes. Lo ven el Administrador de empresa y el Responsable SST.
- Con menos de 10 trabajadores indica que la empresa no está obligada a tener comisión.
- Con 10 a 49 trabajadores indica 1 representante por parte; con 50 a 99, 2; con 100 a 499, 3; con 500 a 999, 4; con 1000 o más, 5.
- Aclara que el empleador y los trabajadores tienen el mismo número de representantes, y que cada uno lleva su suplente.
- Si falta el número de trabajadores, pide completarlo en lugar de mostrar un resultado.
- Al guardar un número de trabajadores distinto, recuerda que el cambio debe comunicarse a la Secretaría de Trabajo.
- Norvia no registra la comisión ni a sus integrantes.

**Módulo:** M2 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-026 · **Reglas:** arts. 12, 14, 17, RN-32

### HU-121 | Personalizar el color y el logo de la empresa

> **Agregada el 29-11-2026,** como Should de E2: es de lo primero que se recorta si falta tiempo.

**Como** Administrador de empresa, **quiero** elegir el color y el logo de mi empresa, **para** que quienes trabajan en ella reconozcan Norvia como su herramienta.

**Criterios de aceptación:**

- Elijo un solo color, con un selector o escribiendo su código.
- Antes de guardar veo una vista previa con botones, enlaces, menú y selección, en modo claro y en modo oscuro.
- Si el color no se lee bien sobre los botones, Norvia lo ajusta y me avisa: "Ajustamos tu color para que sea legible".
- Si el color se parece a los de avisos o de riesgo, se me advierte y la vista previa los muestra juntos. Aun así puedo guardarlo.
- Los avisos, los colores de riesgo, los textos y los fondos no cambian con el color elegido.
- Subo un logo para fondo claro y, si quiero, otro para fondo oscuro. Si no hay versión oscura, se usa la clara.
- Al subir el logo, Norvia me sugiere sus colores principales para elegir uno con un clic; también puedo elegir otro color.
- Solo se aceptan imágenes en formatos comunes y de tamaño limitado. Cualquier otro archivo se rechaza con un mensaje claro.
- Un logo nuevo reemplaza al anterior, y puedo quitar cualquiera de los dos.
- Puedo volver en cualquier momento al tema de Norvia, y el color y los logos dejan de mostrarse.
- Todas las personas con vínculo activo en la empresa ven el color y el logo al entrar. El inicio de sesión, los correos y las empresas sin personalización siguen con el tema de Norvia.
- Solo el Administrador de empresa puede cambiarlos, y cada cambio queda en la auditoría.

**Módulo:** M2 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-026, HU-099, HU-100 · **Reglas:** RN-88, RN-90, RN-91, RN-97, RN-98, D14, D31

---

## M3. Diagnóstico de contexto

### HU-029 | Elegir categorías de riesgo

**Como** Responsable SST, **quiero** elegir las categorías de riesgo que quiero explorar, **para** que la encuesta pregunte lo que aplica a mi empresa.

**Criterios de aceptación:**

- Se muestran las categorías correspondientes al rubro de la empresa que se gestiona.
- La persona responsable puede elegir una o varias categorías.
- Antes de crear la encuesta se muestran las preguntas que incluirá.

**Módulo:** M3 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-026, HU-097 · **Reglas:** RN-09, RN-10, RN-11, D7

### HU-030 | Crear y editar una encuesta

**Como** Responsable SST, **quiero** crear y editar una encuesta en Norvia, **para** recopilar respuestas de los trabajadores sin armar el formulario a mano.

**Criterios de aceptación:**

- Las preguntas de las categorías elegidas se incorporan a la encuesta.
- Cada pregunta indica su tipo: respuesta breve, selección única o selección múltiple.
- La encuesta se guarda como borrador; se pueden editar el título, las instrucciones y las preguntas, y ver la vista previa tal como la verá el encuestado.
- Al publicarla, la encuesta queda disponible para los encuestados de la empresa.
- Al editar una encuesta publicada se crea una versión nueva; los encuestados siguen viendo la versión publicada hasta que se publique la nueva.
- Las respuestas ya enviadas conservan la versión que vio cada encuestado.
- La encuesta se puede cerrar; una encuesta cerrada no recibe respuestas.

**Módulo:** M3 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-029 · **Reglas:** RN-10, RN-12, RN-70, D8, D26

### HU-031 | Responder una encuesta

**Como** encuestado, **quiero** responder las encuestas disponibles en Norvia, **para** contar a qué riesgos estoy expuesto sin que se sepa qué respondí.

**Criterios de aceptación:**

- Al ingresar, se muestran las encuestas publicadas de mi empresa que aún no he respondido.
- Cada pregunta aparece con la forma de respuesta de su tipo: un campo de texto, una opción o varias opciones.
- Las preguntas obligatorias deben responderse antes de enviar, y los errores se explican en el momento.
- Cada encuestado puede responder una vez cada encuesta.
- La respuesta queda registrada con la versión que contesté, pero sin mis datos; Norvia solo registra aparte que participé.
- Al enviar, se confirma que la respuesta quedó registrada.

**Módulo:** M3 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-030, HU-115, HU-103 · **Reglas:** RN-68, RN-69, RN-70, RN-71, RN-72, D26, D27

### HU-032 | Consultar gráficos y resultados anónimos

**Como** Responsable SST, **quiero** ver gráficos y resultados comparativos de las respuestas, **para** entender la situación de la empresa sin identificar a nadie.

**Criterios de aceptación:**

- Se muestran la cantidad de participantes y de respuestas, y el periodo analizado.
- Se muestran gráficos con la distribución de respuestas por pregunta, y las respuestas breves sin autor.
- Nada en los resultados permite saber quién dio cada respuesta.

**Módulo:** M3 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-031 · **Reglas:** RN-72, RN-73, D27

### HU-033 | Obtener peligros sugeridos

**Como** Responsable SST, **quiero** que el sistema sugiera peligros a partir de las respuestas, **para** construir la matriz sin empezar de cero.

**Criterios de aceptación:**

- Si al menos una respuesta elige la opción que indica exposición, se sugiere el peligro asociado a la pregunta.
- Cada sugerencia indica la pregunta que la originó y cuántas respuestas la respaldan.
- Las mismas respuestas producen las mismas sugerencias.
- Las nuevas respuestas actualizan las sugerencias sin repetirlas.
- Al cambiar la relación entre una pregunta y un peligro, las sugerencias reflejan la nueva relación.

**Módulo:** M3 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-031 · **Reglas:** art. 46.1.b, RN-13, RN-14, D9

### HU-034 | Consultar encuestas anteriores

**Como** Responsable SST, **quiero** ver las encuestas anteriores, **para** comparar cómo cambian los resultados.

**Criterios de aceptación:**

- Se muestran encuestas anteriores con fecha, categorías y cantidad de respuestas.
- Se pueden comparar sus resultados y consultar las sugerencias de peligros de cada una.

**Módulo:** M3 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-033 · **Reglas:** RN-12, D8

---

## M4. Matriz de riesgos

### HU-035 | Confirmar los peligros sugeridos

**Como** Responsable SST, **quiero** revisar los peligros sugeridos por la encuesta, **para** dejar en la matriz solo los que aplican.

**Criterios de aceptación:**

- Puedo confirmar o descartar cada sugerencia.
- Al confirmar, el riesgo pasa a la matriz de la empresa y puedo indicar la actividad relacionada.
- Un peligro sin confirmar no aparece en la matriz.

**Módulo:** M4 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-033 · **Reglas:** RN-18, D9

### HU-036 | Agregar riesgos

**Como** Responsable SST, **quiero** agregar riesgos por mi cuenta, **para** incluir lo que el formulario no detectó.

**Criterios de aceptación:**

- Elijo un peligro del catálogo o lo describo.
- Indico la actividad relacionada.
- El riesgo queda en la matriz de la empresa.

**Módulo:** M4 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-026, HU-097 · **Reglas:** D4, D9

### HU-037 | Evaluar un riesgo

**Como** Responsable SST, **quiero** evaluar probabilidad y severidad, **para** conocer el nivel de cada riesgo.

**Criterios de aceptación:**

- Elijo probabilidad y severidad del 1 al 5, con su explicación visible.
- El sistema calcula el nivel y lo clasifica.
- Se registran evaluador y fecha.

**Módulo:** M4 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-035 · **Reglas:** art. 46.1.b, RN-15, RN-16, RN-80, D10

### HU-038 | Ver la matriz de riesgos

**Como** Responsable SST, **quiero** ver todos mis riesgos, **para** decidir qué atender primero.

**Criterios de aceptación:**

- Veo una matriz de probabilidad por severidad con los riesgos ubicados.
- Veo también una lista filtrable por peligro, clasificación del peligro, nivel y estado.
- Puedo abrir el detalle de cada riesgo.

**Módulo:** M4 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-037 · **Reglas:** art. 47.b

### HU-039 | Definir controles

**Como** Responsable SST, **quiero** definir controles, **para** reducir cada riesgo.

**Criterios de aceptación:**

- Norvia sugiere controles a partir de las plantillas del peligro del riesgo, ordenados de mayor a menor efectividad.
- Puedo aceptar, editar o descartar cada sugerencia, o agregar un control propio.
- Cada control indica su tipo y descripción.
- Un riesgo alto o crítico exige al menos un control.
- Se señalan los riesgos altos sin control.

**Módulo:** M4 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-037 · **Reglas:** art. 46.1.e, RN-19, RN-21, RN-76

### HU-040 | Evaluar el riesgo residual

**Como** Responsable SST, **quiero** evaluar el riesgo con los controles aplicados, **para** saber si bajó.

**Criterios de aceptación:**

- La evaluación residual queda separada de la inicial.
- Veo ambos niveles lado a lado.

**Módulo:** M4 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-039 · **Reglas:** RN-20, D10

### HU-041 | Consultar el historial de un riesgo

**Como** Responsable SST, **quiero** ver las evaluaciones anteriores, **para** demostrar la evolución.

**Criterios de aceptación:**

- Veo todas las evaluaciones con fecha y autor.
- Una evaluación nueva no borra las anteriores.

**Módulo:** M4 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-040 · **Reglas:** art. 47.b, RN-20

---

## M5. Plan de trabajo

### HU-042 | Generar el plan

**Como** Responsable SST, **quiero** convertir los riesgos y sus controles en tareas, **para** saber qué hacer y en qué orden.

**Criterios de aceptación:**

- Riesgos y controles producen tareas según las plantillas.
- Las tareas se ordenan por prioridad, empezando por los riesgos más altos.
- Puedo revisar el plan antes de confirmarlo.
- Generarlo dos veces no duplica tareas.

**Módulo:** M5 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-039 · **Reglas:** art. 46.1.e, RN-23, D6

### HU-043 | Asignar tareas

**Como** Responsable SST, **quiero** asignar responsable y fecha, **para** que cada tarea tenga dueño.

**Criterios de aceptación:**

- Solo puedo asignar vínculos activos de mi empresa como responsables.
- La tarea exige fecha límite.
- Puedo crear tareas manuales.

**Módulo:** M5 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-042 · **Reglas:** RN-07, RN-22, D6

### HU-044 | Atender mis tareas

**Como** Colaborador, **quiero** ver y actualizar mis tareas, **para** informar mi avance.

**Criterios de aceptación:**

- Veo mis tareas asignadas.
- Puedo pasarlas por pendiente, en progreso y completada.
- No puedo cambiar tareas ajenas.

**Módulo:** M5 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-043, HU-095 · **Reglas:** RN-24

### HU-045 | Adjuntar evidencia

**Como** responsable de una tarea, **quiero** adjuntar evidencia, **para** demostrar que se hizo.

**Criterios de aceptación:**

- Puedo adjuntar imágenes y PDF dentro del tamaño permitido.
- El archivo queda con fecha y autor.
- Solo operadores con vínculo en mi empresa pueden verlo.
- Si la tarea exige evidencia, no se completa sin ella.

**Módulo:** M5 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-044, HU-100 · **Reglas:** RN-05, RN-25, D14

### HU-046 | Filtrar el plan

**Como** Responsable SST, **quiero** filtrar tareas, **para** encontrar lo urgente.

**Criterios de aceptación:**

- Puedo filtrar por estado, responsable, origen y fecha.
- Las tareas vencidas se distinguen claramente.

**Módulo:** M5 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-043 · **Reglas:** ninguna

---

## M6. Accidentes e incidentes

### HU-047 | Reportar un evento

**Como** trabajador u operador con acceso a la empresa, **quiero** reportar de forma rápida y anónima un accidente, incidente, enfermedad o condición insegura, **para** que se atienda de inmediato sin temor a represalias.

**Criterios de aceptación:**

- Indico el tipo (`accidente`, `incidente`, `enfermedad_profesional` o `condicion_insegura`), fecha y hora del evento, descripción obligatoria y, de forma opcional, el lugar (texto libre).
- Una enfermedad profesional se marca como sospechosa o diagnosticada.
- Puedo indicar si el evento es grave.
- Puedo adjuntar imágenes o documentos PDF de forma opcional.
- El reporte es anónimo: el sistema registra cuándo se recibió en el servidor, pero **no** guarda qué vínculo lo reportó ni quién subió sus archivos adjuntos.
- Cualquier operador con vínculo activo en la empresa (incluido `encuestado`) puede enviar un reporte.

**Módulo:** M6 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-026, HU-100 · **Reglas:** arts. 9.j, 46.1.d, RN-26, RN-27, RN-31, D11

### HU-048 | Registrar a las personas afectadas

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** incluir a las personas afectadas en el reporte de un evento, **para** comprender a quiénes debe atenderse.

**Criterios de aceptación:**

- Se conserva la información necesaria para identificar a cada persona afectada y comprender su situación.
- El registro puede incluir a una persona que no tenga una cuenta en Norvia.
- La información queda disponible únicamente para las personas autorizadas a atender el caso.

**Módulo:** M6 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-047 · **Reglas:** art. 47.f, RN-30, D11

### HU-049 | Investigar un evento

**Como** Responsable SST, **quiero** registrar causas y conclusiones, o descartar reportes inválidos, **para** entender por qué ocurrió lo reportado y mantener limpio el historial.

**Criterios de aceptación:**

- Registro causas inmediatas y causas de fondo.
- Registro responsables de la investigación y fecha.
- El evento no se cierra sin causas y medidas.
- Si un reporte anónimo es falso, duplicado o inválido, puedo marcarlo como `descartado` (con motivo opcional) sin necesidad de investigarlo ni crear medidas.

**Módulo:** M6 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-047 · **Reglas:** arts. 25.d, 46.1.a, RN-28

### HU-050 | Definir medidas correctivas

**Como** Responsable SST, **quiero** convertir las medidas en tareas, **para** evitar que se repita.

**Criterios de aceptación:**

- Cada medida crea una tarea con origen "accidente".
- Desde el evento veo el avance de sus medidas.

**Módulo:** M6 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-049, HU-043 · **Reglas:** art. 46.1.a, RN-23, D6

### HU-051 | Actualizar la matriz tras un evento

**Como** Responsable SST, **quiero** enlazar el evento con un riesgo, **para** revisar la matriz con lo aprendido.

**Criterios de aceptación:**

- Puedo crear un riesgo nuevo que queda enlazado al evento.
- Puedo elegir un riesgo existente y reevaluarlo.

**Módulo:** M6 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-049, HU-037 · **Reglas:** art. 47.b, D9

### HU-052 | Consultar estadísticas

**Como** Responsable SST, **quiero** ver estadísticas, **para** detectar patrones.

**Criterios de aceptación:**

- Veo el número de eventos por tipo, gravedad y periodo.
- Los eventos en estado `descartado` no se incluyen en las cifras.
- Las cifras se calculan y no muestran datos personales.

**Módulo:** M6 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-047 · **Reglas:** art. 47.e, D11

---

## M7. Comisión y actas

### HU-053 | Constituir la comisión

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** registrar la comisión de la empresa, **para** gestionarla en la plataforma.

**Criterios de aceptación:**

- Registro la fecha de constitución y los datos de registro ante la Secretaría.
- Adjunto el acta de constitución.
- La empresa tiene una sola comisión activa.
- Se advierte si pasaron más de 30 días desde el inicio de operaciones.

**Módulo:** M7 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-028, HU-100 · **Reglas:** arts. 12, 15, D4, D14

### HU-054 | Registrar los integrantes

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** registrar a los integrantes, **para** cumplir la composición legal.

**Criterios de aceptación:**

- Cada integrante indica parte, condición, cargo y periodo.
- Se exige el mismo número de representantes por parte.
- Cada propietario tiene suplente.
- Hay un presidente y un secretario activos.
- Cada integrante debe formar parte de la misma empresa para la que se constituye la comisión.

**Módulo:** M7 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-053, HU-020 · **Reglas:** arts. 14, 19, 20, 21, 28.c, RN-32, RN-33, RN-36, D3, D5

### HU-055 | Programar reuniones

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** secretario de la comisión, **quiero** programar reuniones, **para** cumplir la reunión mensual.

**Criterios de aceptación:**

- Indico tipo, fecha, lugar y temas.
- La convocatoria queda registrada y visible para los integrantes.
- Una reunión extraordinaria registra su motivo.
- El sistema señala los meses sin reunión ordinaria.

**Módulo:** M7 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-054 · **Reglas:** arts. 24, 27.a, 32, RN-37

### HU-056 | Registrar asistencia y quórum

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** secretario de la comisión, **quiero** registrar la asistencia, **para** verificar el quórum.

**Criterios de aceptación:**

- Marco la asistencia de cada integrante.
- Un suplente solo cuenta si falta su propietario.
- El sistema indica si hay quórum.

**Módulo:** M7 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-055 · **Reglas:** arts. 14, 23, 27.b, RN-34, RN-35

### HU-057 | Redactar el acta

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** secretario de la comisión, **quiero** redactar el acta, **para** dejar constancia de la reunión.

**Criterios de aceptación:**

- Tiene conclusiones de visitas, resultados de investigaciones, actividades educativas y otros temas.
- Queda como borrador editable.
- Solo el secretario puede redactarla.

**Módulo:** M7 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-056 · **Reglas:** arts. 27.c, 33, D3

### HU-058 | Aprobar y firmar el acta

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** integrante de la comisión, **quiero** aprobar y firmar el acta, **para** que quede como registro verificable.

**Criterios de aceptación:**

- El acta pasa por borrador, aprobada y firmada.
- Sin quórum no se aprueba.
- Solo firman los asistentes.
- Un acta firmada no se edita ni se borra por ninguna vía.
- Se puede comprobar que el contenido coincide con su hash.

**Módulo:** M7 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-057, HU-105 · **Reglas:** art. 27.c, RN-38, RN-39, RN-40, RN-41, D12

### HU-059 | Convertir acuerdos en tareas

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** secretario de la comisión, **quiero** crear tareas desde los acuerdos, **para** dar seguimiento a lo decidido.

**Criterios de aceptación:**

- La tarea queda con origen "acuerdo de reunión" y referencia al acta.

**Módulo:** M7 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-043, HU-057 · **Reglas:** RN-23, D6

### HU-060 | Consultar el historial de actas

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** operador con vínculo en la empresa, **quiero** consultar las actas, **para** tenerlas disponibles ante la autoridad.

**Criterios de aceptación:**

- Veo las actas firmadas por fecha, con búsqueda por periodo.
- Los borradores solo los ve la comisión.

**Módulo:** M7 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-058 · **Reglas:** arts. 27.e, 33, RN-05

### HU-061 | Renovar la comisión

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** registrar nuevos periodos, **para** mantener vigente la comisión.

**Criterios de aceptación:**

- Puedo registrar nuevos integrantes o reelegir a los actuales.
- Se conserva el historial de integrantes anteriores.

**Módulo:** M7 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-054 · **Reglas:** arts. 17, 21, RN-36

---

## M8. Gestión del riesgo

### HU-062 | Registrar equipos

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** registrar los equipos y productos de la empresa, **para** controlar su mantenimiento.

**Criterios de aceptación:**

- Cada equipo puede reconocerse por su nombre y se asocia con su tipo, área y responsable de mantenimiento.
- No se permite registrar dos equipos con el mismo nombre dentro de una empresa.
- Puedo marcar un equipo como equipo de emergencia.
- Puedo indicar la próxima fecha de mantenimiento.

**Módulo:** M8 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-027 · **Reglas:** RN-42, D17

### HU-063 | Registrar un mantenimiento o reparación

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** responsable de mantenimiento, **quiero** registrar el trabajo desde el teléfono, **para** dejar constancia con fotografías.

**Criterios de aceptación:**

- Se puede seleccionar el equipo que recibió el mantenimiento o reparación.
- Indico si es preventivo o correctivo, y describo lo realizado.
- Tomo una o varias fotografías con el teléfono.
- No se puede marcar como realizado sin al menos una fotografía.
- La fecha del registro queda establecida al documentar el mantenimiento; los mantenimientos realizados conservan su historial.
- Al registrar un preventivo puedo programar la siguiente fecha.

**Módulo:** M8 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-062, HU-100, HU-105 · **Reglas:** RN-43, RN-44, D14, D17

### HU-064 | Consultar el historial de un equipo

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** ver el historial de cada equipo, **para** demostrar su mantenimiento.

**Criterios de aceptación:**

- Veo todos los mantenimientos y reparaciones con fecha, responsable y fotografías.
- Puedo filtrar por tipo y periodo.

**Módulo:** M8 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-063 · **Reglas:** D17

### HU-065 | Ver los mantenimientos vencidos

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** ver qué equipos tienen el mantenimiento vencido, **para** atenderlos primero.

**Criterios de aceptación:**

- Veo los equipos cuya próxima fecha ya pasó.
- Los equipos de emergencia se distinguen claramente.

**Módulo:** M8 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-062 · **Reglas:** RN-45

### HU-066 | Crear una tarea de reparación

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** responsable de mantenimiento, **quiero** crear una tarea cuando detecto un problema, **para** que se repare.

**Criterios de aceptación:**

- La tarea queda con origen "mantenimiento" y referencia al equipo.
- Desde el equipo veo sus tareas abiertas.

**Módulo:** M8 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-063, HU-043 · **Reglas:** RN-23, D6

### HU-067 | Registrar artículos e ingresos de EPP

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** registrar el equipo de protección personal que compra la empresa, **para** llevar su inventario.

**Criterios de aceptación:**

- Cada artículo tiene nombre, tipo y marca.
- Registro cada ingreso con cantidad y fecha.

**Módulo:** M8 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-027 · **Reglas:** arts. 9.f, 47.d, D18

### HU-068 | Registrar entregas de EPP

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** registrar cada entrega de EPP, **para** saber qué recibió cada trabajador.

**Criterios de aceptación:**

- Indico trabajador, área o puesto, artículo, cantidad y fecha.
- El trabajador no necesita cuenta en Norvia.
- No puedo entregar más de lo que hay en inventario.

**Módulo:** M8 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-067 · **Reglas:** art. 47.d, RN-47, RN-48, D18

### HU-069 | Consultar inventario y entregas de EPP

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** consultar el inventario y las entregas, **para** saber qué hay disponible y qué se ha entregado.

**Criterios de aceptación:**

- Veo el inventario de cada artículo, calculado a partir de ingresos y entregas.
- Veo las entregas por área, puesto y periodo.

**Módulo:** M8 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-068 · **Reglas:** RN-46, D18

---

## M9. Políticas y procedimientos

### HU-070 | Generar un documento

**Como** Responsable SST, **quiero** generar una política o procedimiento desde una plantilla, **para** no empezar desde cero.

**Criterios de aceptación:**

- Veo las plantillas disponibles para mi rubro.
- El documento se llena con los datos de la empresa; si falta alguno en el perfil, queda marcado para completarlo y se me avisa cuáles faltan.
- Desde el inicio están disponibles al menos la política de SST y el procedimiento de investigación de accidentes.
- Queda como borrador.
- Se avisa que la empresa debe revisar el contenido.

**Módulo:** M9 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-026, HU-097 · **Reglas:** RN-49, D13

### HU-071 | Editar el borrador

**Como** Responsable SST, **quiero** editar el borrador, **para** adaptarlo a mi empresa.

**Criterios de aceptación:**

- Puedo modificar el contenido con formato sencillo (títulos, listas y negritas) y ver cómo quedará.
- Los cambios se guardan sin alterar la plantilla.

**Módulo:** M9 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-070 · **Reglas:** RN-50, D13

### HU-072 | Aprobar un documento

**Como** Responsable SST, **quiero** aprobar un documento, **para** dejarlo vigente.

**Criterios de aceptación:**

- La versión aprobada registra aprobador y fecha.
- No se puede aprobar mientras queden datos por completar.
- Si es una política, aprobarla avisa a las personas con acceso vigente (HU-116).
- Una versión aprobada no se puede editar.
- Cada documento tiene una sola versión vigente.

**Módulo:** M9 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-071 · **Reglas:** RN-49, RN-50, RN-51, D13

### HU-073 | Crear una versión nueva

**Como** Responsable SST, **quiero** crear una versión nueva, **para** actualizar un documento sin perder el anterior.

**Criterios de aceptación:**

- La versión nueva parte de la vigente y queda como borrador.
- Las versiones anteriores siguen disponibles para consulta.

**Módulo:** M9 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-072 · **Reglas:** RN-50, D13

### HU-074 | Consultar los documentos vigentes

**Como** operador con vínculo en la empresa, **quiero** consultar los documentos vigentes, **para** conocer las políticas y procedimientos.

**Criterios de aceptación:**

- Veo solo las versiones vigentes.
- Puedo buscar por nombre y descargar en PDF.

**Módulo:** M9 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-072 · **Reglas:** RN-05

---

## M10. Reportes

### HU-075 | Generar la matriz de riesgos en PDF

**Como** Responsable SST, **quiero** descargar la matriz de riesgos, **para** presentarla en una auditoría o inspección.

**Criterios de aceptación:**

- Incluye los datos de la empresa y sus riesgos confirmados, con peligro, actividad, evaluación inicial, residual y controles.
- Se puede imprimir directamente o descargar en PDF.
- Indica la fecha de generación.
- Se genera al pedirla; no se guarda.

**Módulo:** M10 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-038 · **Reglas:** art. 47.b, RN-52

### HU-076 | Generar las políticas en PDF

> **De vuelta en el alcance (28-11-2026),** como extra del MVP, con los criterios adaptados a lo que sí se construye. Es Should para que sea lo primero en recortarse si falta tiempo.

**Como** Responsable SST, **quiero** descargar en un solo documento todas las políticas y procedimientos vigentes, **para** presentarlos en una auditoría o inspección, o compartirlos.

**Criterios de aceptación:**

- Incluye solo las versiones vigentes, una después de otra. Cada documento empieza en una página nueva.
- Empieza con una portada con los datos de la empresa, la fecha de generación y la lista de los documentos incluidos.
- Cada documento muestra su versión, su fecha de aprobación y quién la aprobó.
- Se imprime o se guarda en PDF al pedirlo. Norvia no guarda el archivo.
- Si no hay documentos vigentes, lo avisa y no genera nada.
- Lo pueden hacer el Administrador de empresa y el Responsable SST. Cada documento por separado ya se descarga desde HU-074.

**Módulo:** M10 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-074 · **Reglas:** RN-51, RN-52

### HU-077 | Generar el informe semestral

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** generar el informe semestral en PDF, **para** presentarlo a las autoridades de trabajo.

**Criterios de aceptación:**

- Elijo el semestre.
- Incluye reuniones, mantenimientos, accidentes y tareas del periodo.
- Usa los datos ya capturados.
- La empresa descarga el PDF y lo presenta.

**Módulo:** M10 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-047, HU-058, HU-063 · **Reglas:** art. 25.f, RN-52

### HU-078 | Generar el informe anual

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** generar el informe anual en PDF, **para** remitirlo a la Secretaría de Trabajo, con copia al IHSS.

**Criterios de aceptación:**

- **Datos de la empresa:** razón social, RTN, dirección, actividad económica y número de trabajadores.
- **Comisión de Seguridad e Higiene:** acta de constitución, integración y funciones de la comisión.
- **Estadísticas de siniestralidad:** accidentes del periodo, enfermedades profesionales diagnosticadas o sospechosas, días de incapacidad y ausentismo.
- **Gestión de prevención:** identificación de peligros, evaluación de riesgos, y mantenimiento de instalaciones y equipos de emergencia.
- **Equipo de protección personal:** inventario y entregas por área o puesto.
- **Plan de acción y mejoras:** objetivos cumplidos durante el año, y retos o medidas correctivas para el siguiente periodo.
- Los objetivos cumplidos salen de las tareas completadas. Los retos y medidas los redacto antes de generar el informe.
- El informe recuerda el plazo de la última quincena de noviembre y la copia al IHSS.

**Módulo:** M10 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-077, HU-026, HU-054, HU-048, HU-038, HU-064, HU-069 · **Reglas:** art. 25.o, RN-52

### HU-079 | Descargar un acta en PDF

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** operador con vínculo en la empresa, **quiero** descargar un acta firmada, **para** presentarla ante la autoridad.

**Criterios de aceptación:**

- Incluye contenido, asistentes, firmas y hash.
- Solo se descargan actas firmadas.

**Módulo:** M10 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-058 · **Reglas:** art. 33, D12

### HU-080 | Consultar los informes generados

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** ver los reportes generados, **para** volver a descargarlos.

**Criterios de aceptación:**

- Veo tipo, periodo, autor y fecha.
- Puedo descargar cada reporte de nuevo.

**Módulo:** M10 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-077 · **Reglas:** ninguna

---

## M11. Notificaciones

Las notificaciones son internas de Norvia y por correo (D28). Las historias HU-082 a HU-086, ligadas a Google Calendar, quedaron fuera de alcance.

### HU-081 | Notificar tareas asignadas

**Como** responsable de una tarea, **quiero** recibir un aviso cuando me asignan una tarea, **para** no olvidarla.

**Criterios de aceptación:**

- Al asignar una tarea se crea una notificación para el responsable, visible en Norvia.
- Se envía también un correo con el título, la fecha límite y el enlace a la tarea.
- Si el correo falla, la notificación sigue visible y el envío se reintenta.

**Módulo:** M11 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-043, HU-117, HU-118 · **Reglas:** RN-77, RN-78, D28

### HU-116 | Notificar una política nueva

**Como** Responsable SST, **quiero** notificar a las personas con acceso vigente cuando se apruebe una política, **para** que puedan consultar su versión vigente.

**Criterios de aceptación:**

- Al aprobar una versión de un documento clasificado como política, Norvia crea una notificación para cada vínculo activo de esa empresa.
- La notificación incluye el título de la política y un enlace a la versión aprobada; queda disponible en Norvia y se envía por correo.
- Una misma aprobación no genera notificaciones duplicadas para una persona.
- Si el envío del correo falla, la notificación permanece disponible en Norvia y el envío se reintenta según HU-118.

**Módulo:** M11 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-072, HU-117, HU-118 · **Reglas:** RN-75, RN-78, D28

### HU-117 | Consultar notificaciones

**Como** persona con acceso vigente a una empresa, **quiero** consultar mis notificaciones en Norvia, **para** enterarme de las novedades aunque no revise mi correo.

**Criterios de aceptación:**

- Las notificaciones se muestran de la más reciente a la más antigua e incluyen un contador de las que no se han leído.
- Se puede abrir el elemento relacionado con cada notificación, como una tarea o una política, y marcarla como leída.
- Solo se muestran las notificaciones dirigidas a la cuenta de la persona y correspondientes a la empresa seleccionada.
- Si el correo de una notificación no se envió todavía, se puede pedir que se reintente en ese momento en vez de esperar al reintento automático (HU-118).

**Módulo:** M11 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-018, HU-093 · **Reglas:** RN-79, D28


### HU-082 | Llevar las reuniones al calendario

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** integrante de la comisión, **quiero** recibir la invitación a cada reunión, **para** asistir.

**Criterios de aceptación:**

- Al programar una reunión se crea un evento e invita a sus integrantes.
- El evento indica tipo de reunión, lugar y temas.

**Módulo:** M11 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-025, HU-055 · **Reglas:** art. 24, RN-54, D16

### HU-083 | Llevar los mantenimientos al calendario

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** responsable de mantenimiento, **quiero** que el próximo mantenimiento aparezca en mi calendario, **para** hacerlo a tiempo.

**Criterios de aceptación:**

- Al programar la próxima fecha de un equipo se crea un evento e invita a su responsable.
- El evento permite reconocer el equipo que requiere mantenimiento.

**Módulo:** M11 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-025, HU-062 · **Reglas:** RN-54, D16

### HU-084 | Llevar informes y vencimientos al calendario

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** ver en mi calendario los informes y el vencimiento de la comisión, **para** cumplir los plazos.

**Criterios de aceptación:**

- Hay eventos para el informe semestral y para el anual, este en la última quincena de noviembre.
- Hay un evento para el fin del periodo de la comisión.

**Módulo:** M11 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-025, HU-054 · **Reglas:** arts. 21, 25.f, 25.o, RN-54

### HU-085 | Convocar tras un accidente grave

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** que un accidente grave convoque a la comisión, **para** cumplir la reunión extraordinaria.

**Criterios de aceptación:**

- Al registrar un accidente grave se propone una reunión extraordinaria.
- Al confirmarla se crea el evento e invita a la comisión y al encargado del área.

**Módulo:** M11 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-047, HU-082 · **Reglas:** art. 32, RN-29, RN-54

### HU-086 | Mantener el calendario actualizado

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** operador autenticado con vínculo, **quiero** que el calendario refleje los cambios, **para** no ir a reuniones canceladas ni trabajar con fechas viejas.

**Criterios de aceptación:**

- Si una fecha cambia, su evento se actualiza.
- Si algo se cancela o se elimina, su evento se elimina.
- Si Google no responde, el cambio se guarda en Norvia y el evento se vuelve a intentar.

**Módulo:** M11 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-081 · **Reglas:** RN-55, RN-56, D16

---

## M12. Panel de avance

HU-087 y HU-089 volvieron al alcance el 28-11-2026. HU-088 y HU-090 siguen fuera porque dependen de M8 (equipos y EPP) y de los informes guardados (HU-080).

### HU-087 | Ver el avance general

> **De vuelta en el alcance (28-11-2026),** como extra del MVP, con los criterios adaptados a lo que sí se construye. Es Should para que sea lo primero en recortarse si falta tiempo.

**Como** Responsable SST, **quiero** ver un panel con las cifras de la empresa, **para** saber cómo va su gestión de SST.

**Criterios de aceptación:**

- Muestra los riesgos confirmados por nivel (bajo, medio, alto y crítico), con la misma evaluación que usa la matriz. También muestra cuántos no tienen evaluación, cuántos altos o críticos no tienen control y cuántos ya tienen evaluación residual.
- Muestra el avance del plan de trabajo: el porcentaje de tareas completadas, sin contar las canceladas, y cuántas están pendientes, en progreso y vencidas.
- Muestra los eventos del año en curso por tipo y cuántos siguen abiertos o en investigación. Los descartados no cuentan.
- Muestra cuántas políticas y procedimientos están vigentes y cuántos están en borrador.
- Cada indicador lleva a su detalle: la matriz, el plan, las estadísticas de eventos o los documentos.
- Las cifras se calculan al abrir el panel con los datos de los demás módulos, y no muestran datos personales.
- Lo ven el Administrador de empresa y el Responsable SST.
- No repite el inicio: el inicio dice qué hay por atender, y el panel dice cómo va la empresa.

**Módulo:** M12 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-038, HU-039, HU-043, HU-052, HU-074 · **Reglas:** RN-16, RN-19, RN-28, RN-52

### HU-088 | Ver el estado de equipos y EPP

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** ver mantenimientos vencidos e inventario de EPP, **para** anticiparme.

**Criterios de aceptación:**

- Muestra los equipos con mantenimiento vencido, destacando los de emergencia.
- Muestra el inventario de cada artículo de EPP.

**Módulo:** M12 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-087, HU-065, HU-069 · **Reglas:** RN-45, RN-46

### HU-089 | Ver las obligaciones del mes

> **De vuelta en el alcance (28-11-2026),** como extra del MVP, con los criterios adaptados a lo que sí se construye. Es Should para que sea lo primero en recortarse si falta tiempo.

**Como** Responsable SST, **quiero** ver lo que vence en el mes, **para** que no se me pase.

**Criterios de aceptación:**

- En el panel veo las tareas del plan que vencen en el mes en curso, ordenadas por fecha, con su responsable y su estado. Las completadas y las canceladas no aparecen.
- Puedo ver el mes siguiente y volver al anterior.
- Si la empresa está obligada a tener comisión (HU-028), se recuerda que esta debe reunirse al menos una vez al mes. Norvia no registra las reuniones.
- En noviembre se destaca que el informe anual de la comisión se presenta a la Secretaría de Trabajo en la última quincena del mes, con copia al IHSS. Norvia no genera ese informe.
- Lo ven el Administrador de empresa y el Responsable SST.

**Módulo:** M12 · **Entrega:** E2 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-087, HU-028 · **Reglas:** arts. 24, 25.o, RN-32

### HU-090 | Ver la documentación lista

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** Responsable SST, **quiero** ver qué documentación tengo, **para** preparar una auditoría.

**Criterios de aceptación:**

- Muestra documentos vigentes, actas firmadas, reportes y evidencias por periodo.
- Señala los periodos sin documentación.

**Módulo:** M12 · **Entrega:** Fuera de alcance · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-087, HU-080 · **Reglas:** ninguna

---

## Trabajo técnico

### HU-091 | Crear la solución con Clean Architecture

**Como** equipo, **quiero** crear la solución .NET por capas, **para** separar responsabilidades.

**Criterios de aceptación:**

- Las funciones del sistema aplican las reglas de negocio aprobadas de manera consistente.
- Un cambio en una función no altera el comportamiento esperado de otras funciones sin relación.
- Los problemas durante un proceso se informan sin perder el trabajo ya realizado.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-013 · **Reglas:** ninguna

### HU-092 | Configurar EF Core Code-First

**Como** equipo, **quiero** crear el modelo con EF Core y PostgreSQL, **para** versionar la base de datos.

**Criterios de aceptación:**

- La información necesaria para operar queda disponible y relacionada correctamente.
- La creación o actualización de la información conserva los datos ya registrados.
- Una instalación nueva queda preparada para iniciar las operaciones del sistema.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-091, HU-011 · **Reglas:** ninguna

### HU-093 | Aplicar filtros globales por empresa

**Como** equipo, **quiero** usar `HasQueryFilter`, **para** aislar los datos automáticamente.

**Criterios de aceptación:**

- La información de cada empresa solo puede ser consultada o modificada por personas autorizadas para esa empresa.
- Las operaciones nunca mezclan información de dos empresas.
- No se puede crear ni modificar información de una empresa desde el acceso autorizado a otra.
- La información compartida de la plataforma permanece disponible donde corresponda, sin exponer información privada de las empresas.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-092, HU-094 · **Reglas:** RN-04, RN-05, RN-06, RN-07, D15

### HU-094 | Implementar autenticación JWT

**Como** equipo, **quiero** emitir y validar JWT, **para** identificar el vínculo y la empresa de la sesión.

**Criterios de aceptación:**

- Solo las personas con credenciales válidas y acceso vigente pueden ingresar.
- El acceso queda limitado a la empresa y a las funciones disponibles para el grupo al que pertenece la persona en ella.
- Las credenciales inválidas o el acceso vencido impiden continuar y se informan de forma clara.
- Al cerrar la sesión, la persona deja de tener acceso a esa sesión.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-014, HU-091 · **Reglas:** RN-06, RN-57, D1, D21

### HU-095 | Implementar autorización por roles

**Como** equipo, **quiero** proteger los endpoints según permisos del rol del vínculo, **para** que cada operador haga solo lo permitido.

**Criterios de aceptación:**

- Cada persona puede realizar únicamente las funciones disponibles para los grupos a los que pertenece dentro de la empresa de la sesión.
- Las personas sin autorización no pueden ver información ni realizar acciones restringidas.
- El personal que administra la plataforma no puede consultar información de SST ni gestionar las operaciones internas de una empresa.
- Un encuestado solo puede responder encuestas, ver sus notificaciones y consultar las políticas vigentes.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-094 · **Reglas:** RN-03, RN-63, RN-64, RN-74, D3, D20, D24

### HU-096 | Validar con FluentValidation

**Como** equipo, **quiero** validar las entradas y centralizar los errores, **para** responder de forma uniforme.

**Criterios de aceptación:**

- La información incompleta o inválida no permite completar una operación.
- Se explica qué debe corregirse para poder continuar.
- Los errores no exponen información confidencial ni detalles internos.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-091, HU-012 · **Reglas:** ninguna

### HU-097 | Cargar los catálogos iniciales

**Como** equipo, **quiero** cargar rubros, categorías de riesgo, preguntas exploratorias, peligros y plantillas, **para** que el sistema tenga contenido desde el inicio.

**Criterios de aceptación:**

- Están disponibles los cuatro rubros con sus categorías y preguntas aprobadas.
- Las preguntas usan los tres tipos de respuesta, y cada pregunta asociada a un peligro indica qué opción representa exposición.
- Están disponibles los grupos de acceso de las empresas, también el de encuestado, con sus funciones.
- Las cargas repetidas no generan información duplicada.
- El contenido usa redacción propia y lo revisa alguien con conocimiento de SST.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-092 · **Reglas:** D7, D26, RN-74

### HU-098 | Probar el aislamiento entre empresas

**Como** equipo, **quiero** pruebas automáticas de aislamiento, **para** demostrar que ninguna empresa accede a datos ajenos.

**Criterios de aceptación:**

- Una persona autorizada para una empresa no puede consultar ni modificar información de otra.
- No se pueden asociar datos de distintas empresas.
- El aislamiento se mantiene al consultar, registrar, editar o retirar información.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-093 · **Reglas:** RN-05, RN-06, RN-07, D15

### HU-099 | Registrar la auditoría de acciones

**Como** equipo, **quiero** registrar las acciones importantes, **para** que la evidencia sea verificable.

**Criterios de aceptación:**

- Las acciones importantes indican quién las realizó, qué ocurrió, qué información afectaron y cuándo; la empresa se identifica cuando corresponde.
- La evidencia de las acciones pasadas no puede alterarse durante el uso normal del sistema.
- Cubre al menos aprobaciones de documentos, cambios de grupo, publicación y cierre de encuestas, y cierre de accidentes.
- **Nota de implementación:** además del registro automático en `RegistroAuditoria` (M1–M9, omitiendo respuestas de encuestas `RN-72` y reportes anónimos de eventos `D11`), se habilita el endpoint de solo lectura `GET /api/auditoria` y la pantalla `/auditoria` para `admin_empresa` y `responsable_sst`.

**Módulo:** Técnico · **Entrega:** E2 · **Dónde:** No aplica (registro transversal + consulta web `/auditoria`) · **Prioridad:** Should · **Depende de:** HU-093 · **Reglas:** ninguna

### HU-100 | Configurar el almacenamiento de archivos

**Como** equipo, **quiero** guardar fotos y evidencias en un servicio externo gratuito, **para** no perderlas al reiniciar el servidor.

**Criterios de aceptación:**

- El almacenamiento de archivos no genera costos para el proyecto.
- Solo se admiten archivos cuyo tipo MIME y tamaño correspondan al tipo de archivo configurado.
- Las fotos y evidencias siguen disponibles aunque el sistema se reinicie.
- Los archivos de una empresa solo pueden consultarlos personas autorizadas para esa misma empresa.
- La descarga se realiza únicamente con URL prefirmada de corta duración; sin URL no hay acceso al binario.
- El tipo de archivo, los formatos permitidos y el límite por recurso están en el catálogo global `TipoArchivo`.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-091, HU-093 · **Reglas:** RN-05, RN-88, RN-89, RN-90, RN-91, D14

### HU-101 | Crear el frontend web por funcionalidades

**Como** equipo, **quiero** organizar el proyecto React por funcionalidades, **para** evitar componentes gigantes.

**Criterios de aceptación:**

- Las personas usuarias pueden encontrar y utilizar las funciones correspondientes a su trabajo.
- Las funciones del sistema mantienen una presentación y comportamiento coherentes entre módulos.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-012 · **Reglas:** ninguna

### HU-102 | Proteger las rutas

**Como** equipo, **quiero** guardias con `react-router-dom`, **para** bloquear el acceso sin JWT válido.

**Criterios de aceptación:**

- Sin iniciar sesión, no se puede acceder a información privada de la empresa.
- Las funciones no autorizadas no están disponibles para la persona.
- Cuando el acceso deja de ser válido, se solicita volver a ingresar antes de continuar.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-101, HU-094 · **Reglas:** ninguna

### HU-103 | Validar con Zod y React Hook Form

**Como** equipo, **quiero** validar en vivo los campos de la interfaz, **para** dar respuesta inmediata.

**Criterios de aceptación:**

- Los errores de captura se muestran antes de enviar la información.
- Las mismas reglas se aplican al registrar información desde los distintos canales.
- Los mensajes indican cómo corregir los datos para continuar.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-101, HU-096 · **Reglas:** ninguna

### HU-104 | Centralizar las peticiones HTTP

**Como** equipo, **quiero** interceptores de Axios y un extractor universal de errores, **para** manejar token y fallos en un solo lugar.

**Criterios de aceptación:**

- El acceso de la persona se conserva de forma segura mientras utiliza el sistema.
- Los errores se presentan con mensajes claros y útiles.
- Mientras se completa una operación, el sistema indica que está trabajando.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-101 · **Reglas:** ninguna

### HU-105 | Crear la base de la app para teléfono

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** equipo, **quiero** crear la aplicación para teléfono, **para** hacer el trabajo de campo.

**Criterios de aceptación:**

- El equipo puede completar desde el teléfono las tareas de campo incluidas en el alcance.
- Se puede ingresar con la misma cuenta y conservar las autorizaciones de la empresa.
- Se pueden adjuntar fotografías tomadas con el teléfono.
- Las limitaciones de dispositivos compatibles se comunican con claridad.

**Módulo:** Técnico · **Entrega:** Fuera de alcance · **Dónde:** Teléfono · **Prioridad:** Must · **Depende de:** HU-094, HU-012 · **Reglas:** ninguna

### HU-106 | Crear el Dockerfile de la API

**Como** equipo, **quiero** un Dockerfile multi-stage, **para** compilar con el SDK y ejecutar en un runtime ligero de Alpine.

**Criterios de aceptación:**

- El servicio del sistema puede iniciarse en el entorno previsto para su publicación.
- Las funciones necesarias para generar y consultar documentos están disponibles en ese entorno.
- Una actualización del servicio no pierde la información del negocio.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-091 · **Reglas:** ninguna

### HU-107 | Levantar todo con Docker Compose

**Como** equipo, **quiero** un `docker-compose.yml`, **para** levantar el sistema local con un solo comando.

**Criterios de aceptación:**

- El equipo puede iniciar el sistema completo en un entorno nuevo siguiendo las instrucciones disponibles.
- Los datos de prueba y catálogos necesarios quedan disponibles para revisar los flujos principales.
- Los principales procesos pueden demostrarse sin configuración manual repetitiva.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-106 · **Reglas:** ninguna

### HU-108 | Desplegar la base de datos

**Como** equipo, **quiero** PostgreSQL en Neon o Supabase, **para** tener una base gratuita en la nube.

**Criterios de aceptación:**

- La información del negocio y los catálogos permanecen disponibles en el entorno publicado.
- Los datos de acceso al entorno se mantienen protegidos y fuera de los materiales compartidos.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-092, HU-097 · **Reglas:** ninguna

### HU-109 | Desplegar el backend

**Como** equipo, **quiero** publicar la API en Render o Fly.io, **para** exponerla con HTTPS.

**Criterios de aceptación:**

- Las funciones del sistema están disponibles en el entorno publicado mediante una conexión segura.
- La información registrada se conserva y puede consultarse durante la operación.
- Solo personas autorizadas pueden utilizar las funciones disponibles.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-106, HU-108 · **Reglas:** ninguna

### HU-110 | Desplegar el frontend web

**Como** equipo, **quiero** publicar el cliente en Vercel o Netlify, **para** tener el sistema completo en la nube.

**Criterios de aceptación:**

- Las personas usuarias pueden completar los procesos principales en el entorno publicado.
- La información y las funciones siguen disponibles al volver a una pantalla o actualizarla.
- El recorrido principal funciona de principio a fin.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Must · **Depende de:** HU-101, HU-109 · **Reglas:** ninguna

### HU-111 | Automatizar el despliegue

**Como** equipo, **quiero** que cada `git push` a `main` actualice producción, **para** cumplir la integración continua del curso.

**Criterios de aceptación:**

- Una actualización aprobada del producto se refleja en el entorno publicado sin repetir tareas manuales.
- El equipo puede comprobar que la nueva versión quedó disponible y que los procesos principales siguen funcionando.

**Módulo:** Técnico · **Entrega:** E1 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-109, HU-110 · **Reglas:** ninguna

### HU-112 | Distribuir la app para pruebas

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** equipo, **quiero** instalar la app en teléfonos reales, **para** probarla y demostrarla.

**Criterios de aceptación:**

- El equipo puede instalar la aplicación en sus teléfonos sin costo.
- La aplicación permite completar las tareas de campo previstas en el entorno publicado.

**Módulo:** Técnico · **Entrega:** Fuera de alcance · **Dónde:** Teléfono · **Prioridad:** Must · **Depende de:** HU-105, HU-109 · **Reglas:** ninguna

### HU-113 | Integrar con Google Calendar

> **Fuera de alcance (recorte del 13-11-2026).** Se conserva para no reutilizar su código; no se construye.

**Como** equipo, **quiero** conectar Norvia con Google Calendar, **para** reflejar las fechas importantes de las empresas.

**Criterios de aceptación:**

- Una persona autorizada puede conectar el calendario utilizado por la empresa.
- Las fechas y eventos de Norvia se reflejan en el calendario conectado, con sus invitados correspondientes.
- Los cambios o cancelaciones en Norvia se reflejan en el calendario.
- Si el calendario externo no está disponible, la información se conserva en Norvia y se sincroniza cuando sea posible.

**Módulo:** Técnico · **Entrega:** Fuera de alcance · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-091, HU-093 · **Reglas:** RN-05, RN-53, D16


### HU-118 | Configurar el envío de correos

**Como** equipo de desarrollo, **quiero** configurar un servicio de envío de correos con reintentos, **para** entregar las notificaciones y recuperar los envíos ante fallos temporales.

**Criterios de aceptación:**

- Las credenciales del servicio se configuran fuera del código y se almacenan de forma segura.
- Al crear la notificación se intenta enviar el correo de inmediato; si falla, un proceso automático reintenta los envíos pendientes según una política configurable, con una espera que crece en cada intento.
- Quien recibió la notificación puede pedir que se reintente el envío en ese momento (HU-117), sin esperar al proceso automático; los dos nunca procesan la misma notificación a la vez.
- Cada intento queda registrado; al agotar los reintentos, el correo queda marcado como fallido sin revertir la operación que originó la notificación.
- El envío de correos funciona en los entornos local y publicado mediante la configuración correspondiente.

**Módulo:** Técnico · **Entrega:** E2 · **Dónde:** No aplica · **Prioridad:** Must · **Depende de:** HU-091, HU-092 · **Reglas:** RN-78, D28

---

### HU-119 | Registrar mi empresa con Microsoft

**Como** representante de una empresa, **quiero** registrarla con mi cuenta de Microsoft, **para** no tener que crear ni recordar otra contraseña.

**Criterios de aceptación:**

- En el registro y en el inicio de sesión hay una pantalla previa para elegir cómo continuar: con Microsoft o con correo y contraseña (el flujo de siempre). Al elegir Microsoft y volver, al volver, se muestra el mismo formulario de HU-017 sin el campo de contraseña.
- El correo aparece ya completado y no se puede modificar.
- Los nombres y apellidos aparecen prellenados con lo que entrega Microsoft y se pueden corregir, incluido el segundo nombre y el segundo apellido.
- Los datos que no entrega Microsoft, como el documento o el teléfono, no se piden en este paso y se pueden completar después en el perfil.
- Antes de crear la cuenta, Norvia envía un código de 6 dígitos al correo de Microsoft y la persona lo escribe para confirmar que ese correo es suyo; si el código es incorrecto o venció se le avisa y puede pedir otro, y tras varios intentos fallidos debe esperar unos minutos.
- Si la persona ya existe, el formulario muestra los nombres que Norvia ya tiene, sin poder modificarlos; solo se completan los datos que estaban vacíos y nunca se sobrescribe lo ya guardado (se corrige desde el perfil).
- Si el correo ya tiene cuenta en Norvia (por ejemplo, de otra empresa), no se crea otra persona ni otra cuenta: se reutiliza y solo se agrega su vínculo como Administrador de la empresa nueva. Si esa cuenta tiene contraseña, se explica que debe confirmar su contraseña actual para vincular Microsoft (HU-120) y no se crea una cuenta duplicada.
- Al completar el registro, la empresa queda creada, la cuenta queda verificada y quien la registra obtiene acceso como Administrador de empresa, sin recibir una contraseña temporal.
- Un RTN repetido se rechaza con un mensaje claro, sin borrar los datos ingresados.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-017 · **Reglas:** RN-01, RN-81, RN-82, RN-84, RN-85, RN-86, D2, D29

### HU-120 | Iniciar sesión con Microsoft y vincularla a mi cuenta

**Como** operador de una empresa, **quiero** entrar con mi cuenta de Microsoft, **para** acceder sin escribir contraseña.

**Criterios de aceptación:**

- En la pantalla previa de inicio de sesión se puede elegir "Continuar con Microsoft" o "Continuar con correo"; con Microsoft se indica la empresa en la que se quiere entrar.
- Se permite el acceso solo si esa cuenta de Microsoft está vinculada a una cuenta de Norvia con autorización vigente en esa empresa; se aplican las mismas restricciones de HU-018 (cuenta desactivada, empresa suspendida o acceso retirado).
- Si la cuenta de Microsoft ya está vinculada a una cuenta de Norvia pero sin acceso a la empresa elegida, el mensaje es genérico y no revela datos de la empresa.
- Si el correo de Microsoft todavía no tiene cuenta en Norvia, se ofrece continuar al registro de empresa (HU-119) con el correo ya completado y bloqueado, y los nombres prellenados y editables. No se muestra nada de otras personas: quien llega ya demostró ser dueño de ese correo.
- Una persona que ya tiene cuenta con contraseña puede vincular Microsoft desde el inicio de sesión confirmando su contraseña actual; después puede entrar con cualquiera de las dos.
- Una cuenta de Microsoft no se puede vincular a dos cuentas de Norvia distintas.
- Las cuentas creadas solo con Microsoft ofrecen agregar una contraseña (HU-022) en vez de cambiarla; la política de HU-114 se les aplica cuando la agregan.
- Si la validación con Microsoft vence antes de terminar (por ejemplo, al tardar en escribir la contraseña), se explica qué pasó y se ofrece volver a entrar con Microsoft para continuar donde se iba.
- Si el correo pertenece a una cuenta de Norvia que todavía no se activó, se explica que primero hay que activarla con el código recibido por correo.

**Módulo:** M1 · **Entrega:** E1 · **Dónde:** Web · **Prioridad:** Should · **Depende de:** HU-018, HU-119 · **Reglas:** RN-57, RN-60, RN-81, RN-82, RN-83, D1, D29

---

## Resumen

Total: 121 historias. En alcance: 87 (68 Must y 19 Should). Por entrega: Diseño 16, E1 46, E2 25 y Fuera de alcance 34.

| ID | Historia | Módulo | Entrega | Dónde | Prioridad |
|---|---|---|---|---|---|
| HU-001 | Aprobar el alcance | Diseño | Diseño | No aplica | Must |
| HU-002 | Documentar los requerimientos funcionales | Diseño | Diseño | No aplica | Must |
| HU-003 | Documentar los requerimientos no funcionales | Diseño | Diseño | No aplica | Must |
| HU-004 | Validar las reglas de negocio | Diseño | Diseño | No aplica | Must |
| HU-005 | Priorizar el backlog | Diseño | Diseño | No aplica | Must |
| HU-006 | Elaborar casos de uso | Diseño | Diseño | No aplica | Must |
| HU-007 | Documentar los flujos principales | Diseño | Diseño | No aplica | Must |
| HU-008 | Elaborar el diccionario de datos | Diseño | Diseño | No aplica | Must |
| HU-009 | Definir el aislamiento multiempresa | Diseño | Diseño | No aplica | Must |
| HU-010 | Diseñar el diagrama entidad-relación | Diseño | Diseño | No aplica | Must |
| HU-011 | Definir restricciones e índices | Diseño | Diseño | No aplica | Must |
| HU-012 | Definir los contratos de la API | Diseño | Diseño | No aplica | Must |
| HU-013 | Diseñar la arquitectura del backend | Diseño | Diseño | No aplica | Must |
| HU-014 | Diseñar autenticación y autorización | Diseño | Diseño | No aplica | Must |
| HU-015 | Redactar el pitch de 1 página | Diseño | Diseño | No aplica | Must |
| HU-016 | Configurar el tablero Kanban | Diseño | Diseño | No aplica | Must |
| HU-017 | Registrar mi empresa | M1 | E1 | Web | Must |
| HU-018 | Iniciar y cerrar sesión | M1 | E1 | Web | Must |
| HU-019 | Acceder a otra empresa | M1 | E1 | Web | Must |
| HU-020 | Agregar personas a la empresa | M1 | E1 | Web | Must |
| HU-021 | Administrar el acceso de las personas | M1 | E1 | Web | Must |
| HU-022 | Cambiar mi contraseña | M1 | E1 | Web | Should |
| HU-023 | Administrar los catálogos | M1 | E2 | Web | Should |
| HU-024 | Consultar las empresas registradas | M1 | E2 | Web | Should |
| HU-025 | Conectar el calendario de la empresa | M1 | Fuera de alcance | Web | Must |
| HU-026 | Completar el perfil | M2 | E1 | Web | Must |
| HU-027 | Registrar áreas | M2 | Fuera de alcance | Web | Must |
| HU-028 | Calcular la composición de la comisión | M2 | E2 | Web | Should |
| HU-029 | Elegir categorías de riesgo | M3 | E1 | Web | Must |
| HU-030 | Crear y editar una encuesta | M3 | E1 | Web | Must |
| HU-031 | Responder una encuesta | M3 | E1 | Web | Must |
| HU-032 | Consultar gráficos y resultados anónimos | M3 | E1 | Web | Must |
| HU-033 | Obtener peligros sugeridos | M3 | E1 | Web | Must |
| HU-034 | Consultar encuestas anteriores | M3 | E2 | Web | Should |
| HU-035 | Confirmar los peligros sugeridos | M4 | E1 | Web | Must |
| HU-036 | Agregar riesgos | M4 | E1 | Web | Must |
| HU-037 | Evaluar un riesgo | M4 | E1 | Web | Must |
| HU-038 | Ver la matriz de riesgos | M4 | E1 | Web | Must |
| HU-039 | Definir controles | M4 | E1 | Web | Must |
| HU-040 | Evaluar el riesgo residual | M4 | E1 | Web | Should |
| HU-041 | Consultar el historial de un riesgo | M4 | E2 | Web | Should |
| HU-042 | Generar el plan | M5 | E1 | Web | Must |
| HU-043 | Asignar tareas | M5 | E1 | Web | Must |
| HU-044 | Atender mis tareas | M5 | E1 | Web | Must |
| HU-045 | Adjuntar evidencia | M5 | E1 | Web | Must |
| HU-046 | Filtrar el plan | M5 | E2 | Web | Should |
| HU-047 | Reportar un evento | M6 | E2 | Web | Must |
| HU-048 | Registrar a las personas afectadas | M6 | Fuera de alcance | Web | Must |
| HU-049 | Investigar un evento | M6 | E2 | Web | Must |
| HU-050 | Definir medidas correctivas | M6 | E2 | Web | Must |
| HU-051 | Actualizar la matriz tras un evento | M6 | E2 | Web | Should |
| HU-052 | Consultar estadísticas | M6 | E2 | Web | Should |
| HU-053 | Constituir la comisión | M7 | Fuera de alcance | Web | Must |
| HU-054 | Registrar los integrantes | M7 | Fuera de alcance | Web | Must |
| HU-055 | Programar reuniones | M7 | Fuera de alcance | Web | Must |
| HU-056 | Registrar asistencia y quórum | M7 | Fuera de alcance | Web | Must |
| HU-057 | Redactar el acta | M7 | Fuera de alcance | Web | Must |
| HU-058 | Aprobar y firmar el acta | M7 | Fuera de alcance | Web | Must |
| HU-059 | Convertir acuerdos en tareas | M7 | Fuera de alcance | Web | Should |
| HU-060 | Consultar el historial de actas | M7 | Fuera de alcance | Web | Must |
| HU-061 | Renovar la comisión | M7 | Fuera de alcance | Web | Should |
| HU-062 | Registrar equipos | M8 | Fuera de alcance | Web | Must |
| HU-063 | Registrar un mantenimiento o reparación | M8 | Fuera de alcance | Web | Must |
| HU-064 | Consultar el historial de un equipo | M8 | Fuera de alcance | Web | Must |
| HU-065 | Ver los mantenimientos vencidos | M8 | Fuera de alcance | Web | Should |
| HU-066 | Crear una tarea de reparación | M8 | Fuera de alcance | Web | Should |
| HU-067 | Registrar artículos e ingresos de EPP | M8 | Fuera de alcance | Web | Must |
| HU-068 | Registrar entregas de EPP | M8 | Fuera de alcance | Web | Must |
| HU-069 | Consultar inventario y entregas de EPP | M8 | Fuera de alcance | Web | Must |
| HU-070 | Generar un documento | M9 | E2 | Web | Must |
| HU-071 | Editar el borrador | M9 | E2 | Web | Must |
| HU-072 | Aprobar un documento | M9 | E2 | Web | Must |
| HU-073 | Crear una versión nueva | M9 | E2 | Web | Should |
| HU-074 | Consultar los documentos vigentes | M9 | E2 | Web | Should |
| HU-075 | Generar la matriz de riesgos en PDF | M10 | E1 | Web | Must |
| HU-076 | Generar las políticas en PDF | M10 | E2 | Web | Should |
| HU-077 | Generar el informe semestral | M10 | Fuera de alcance | Web | Must |
| HU-078 | Generar el informe anual | M10 | Fuera de alcance | Web | Must |
| HU-079 | Descargar un acta en PDF | M10 | Fuera de alcance | Web | Must |
| HU-080 | Consultar los informes generados | M10 | Fuera de alcance | Web | Should |
| HU-081 | Notificar tareas asignadas | M11 | E2 | Web | Must |
| HU-082 | Llevar las reuniones al calendario | M11 | Fuera de alcance | Web | Must |
| HU-083 | Llevar los mantenimientos al calendario | M11 | Fuera de alcance | Web | Should |
| HU-084 | Llevar informes y vencimientos al calendario | M11 | Fuera de alcance | Web | Should |
| HU-085 | Convocar tras un accidente grave | M11 | Fuera de alcance | Web | Must |
| HU-086 | Mantener el calendario actualizado | M11 | Fuera de alcance | Web | Must |
| HU-087 | Ver el avance general | M12 | E2 | Web | Should |
| HU-088 | Ver el estado de equipos y EPP | M12 | Fuera de alcance | Web | Should |
| HU-089 | Ver las obligaciones del mes | M12 | E2 | Web | Should |
| HU-090 | Ver la documentación lista | M12 | Fuera de alcance | Web | Should |
| HU-091 | Crear la solución con Clean Architecture | Técnico | E1 | No aplica | Must |
| HU-092 | Configurar EF Core Code-First | Técnico | E1 | No aplica | Must |
| HU-093 | Aplicar filtros globales por empresa | Técnico | E1 | No aplica | Must |
| HU-094 | Implementar autenticación JWT | Técnico | E1 | No aplica | Must |
| HU-095 | Implementar autorización por roles | Técnico | E1 | No aplica | Must |
| HU-096 | Validar con FluentValidation | Técnico | E1 | No aplica | Must |
| HU-097 | Cargar los catálogos iniciales | Técnico | E1 | No aplica | Must |
| HU-098 | Probar el aislamiento entre empresas | Técnico | E1 | No aplica | Must |
| HU-099 | Registrar la auditoría de acciones | Técnico | E2 | No aplica | Should |
| HU-100 | Configurar el almacenamiento de archivos | Técnico | E1 | No aplica | Must |
| HU-101 | Crear el frontend web por funcionalidades | Técnico | E1 | Web | Must |
| HU-102 | Proteger las rutas | Técnico | E1 | Web | Must |
| HU-103 | Validar con Zod y React Hook Form | Técnico | E1 | Web | Must |
| HU-104 | Centralizar las peticiones HTTP | Técnico | E1 | Web | Must |
| HU-105 | Crear la base de la app para teléfono | Técnico | Fuera de alcance | Teléfono | Must |
| HU-106 | Crear el Dockerfile de la API | Técnico | E1 | No aplica | Must |
| HU-107 | Levantar todo con Docker Compose | Técnico | E1 | No aplica | Must |
| HU-108 | Desplegar la base de datos | Técnico | E1 | No aplica | Must |
| HU-109 | Desplegar el backend | Técnico | E1 | No aplica | Must |
| HU-110 | Desplegar el frontend web | Técnico | E1 | Web | Must |
| HU-111 | Automatizar el despliegue | Técnico | E1 | No aplica | Must |
| HU-112 | Distribuir la app para pruebas | Técnico | Fuera de alcance | Teléfono | Must |
| HU-113 | Integrar con Google Calendar | Técnico | Fuera de alcance | No aplica | Must |
| HU-114 | Definir la política de contraseñas | M1 | E1 | Web | Must |
| HU-115 | Crear cuentas de encuestados | M1 | E1 | Web | Must |
| HU-116 | Notificar una política nueva | M11 | E2 | Web | Must |
| HU-117 | Ver mis notificaciones | M11 | E2 | Web | Must |
| HU-118 | Configurar el envío de correos | Técnico | E2 | No aplica | Must |
| HU-119 | Registrar mi empresa con Microsoft | M1 | E1 | Web | Should |
| HU-120 | Iniciar sesión con Microsoft y vincularla a mi cuenta | M1 | E1 | Web | Should |
| HU-121 | Personalizar el color y el logo de la empresa | M2 | E2 | Web | Should |

---

## Guía de sub-issues Frontend y Backend para el backlog priorizado

Esta guía ayuda a planificar por separado el trabajo de interfaz y el comportamiento del servidor. **No sustituye los criterios de aceptación de cada HU.** Crea los sub-issues cuando la HU entre a planificación y el trabajo se vaya a asignar o realizar por separado; no es necesario crearlos todos desde el inicio.

- Mantén la HU como issue padre y conserva allí el resultado completo que necesita la persona.
- Crea bajo ella un sub-issue `Frontend — ...` y otro `Backend — ...` cuando ambos trabajos sean necesarios.
- Redacta cada sub-issue como un resultado observable; no necesita formato «Como usuario...» ni detalles de implementación.
- GitHub asigna el número del issue automáticamente. No inventes códigos `HU` para los sub-issues.
- Asigna cada sub-issue al sprint en el que se trabajará. La HU padre permanece abierta hasta que se cumplan sus criterios de aceptación y se complete el flujo.
- Vincula la pull request con el sub-issue que implementa. No cierres la HU padre desde una PR si aún quedan partes pendientes.

Para reconocer con rapidez a qué historia pertenece cada sub-issue, usa el título `HU-xxx Front — ...` o `HU-xxx Back — ...`. `HU-xxx` en el título es una referencia a la HU padre; GitHub asigna al sub-issue su propio número `#`. En el cuerpo incluye solo **Criterios de aceptación**: condiciones verificables que indiquen cuándo se puede cerrar el sub-issue. No hace falta agregar un objetivo ni usar el formato «Como usuario...». Ajusta los criterios al alcance aprobado.

### HU-017 | Registrar mi empresa

- **Título:** `HU-017 Front — Registrar la empresa desde la web`
  - **Criterios de aceptación:**
    - El representante puede ingresar los datos requeridos para registrar la empresa y la cuenta inicial; los datos del perfil que corresponden a HU-026 no se solicitan en este paso.
    - Si falta un dato o tiene formato inválido, se identifica el campo y se explica qué debe corregirse. Si el RTN ya está registrado, se muestra un mensaje claro sin borrar los demás datos ingresados.
    - Cuando el registro termina correctamente, se confirma que la empresa quedó creada y que el representante recibió acceso como Administrador de empresa.
- **Título:** `HU-017 Back — Crear la empresa y el acceso de administrador`
  - **Criterios de aceptación:**
    - Con datos válidos, crea la empresa, la cuenta de quien la registra y su vínculo con rol Administrador de empresa como una sola operación.
    - Rechaza un RTN que ya pertenece a otra empresa y devuelve un resultado que permite mostrar el mensaje correspondiente en la web.
    - Protege la contraseña; no la almacena ni la devuelve en texto legible.

### HU-119 | Registrar mi empresa con Microsoft

- **Título:** `HU-119 Front — Registrar la empresa con Microsoft`
  - **Criterios de aceptación:**
    - Tras elegir Microsoft, se muestra el formulario de registro con el correo bloqueado, los nombres prellenados y editables, y sin campo de contraseña.
    - Si el correo ya tiene cuenta con contraseña, se orienta a confirmarla (HU-120) y no se intenta crear otra cuenta.
- **Título:** `HU-119 Back — Crear la empresa y la cuenta de administrador desde Microsoft`
  - **Criterios de aceptación:**
    - Crea la empresa, la persona, la cuenta verificada sin contraseña, el vínculo de Microsoft y el vínculo de Administrador de empresa como una sola operación.
    - Toma el correo del proveedor y nunca del formulario; rechaza un RTN repetido.

### HU-120 | Iniciar sesión con Microsoft y vincularla a mi cuenta

- **Título:** `HU-120 Front — Botón Continuar con Microsoft y confirmación de contraseña`
  - **Criterios de aceptación:**
    - El inicio de sesión ofrece Microsoft para la empresa elegida y los mensajes de error no revelan si el correo existe.
    - Quien ya tiene contraseña puede confirmarla para vincular Microsoft.
    - Si la validación con Microsoft vence a mitad del flujo, explica qué pasó y ofrece volver a Microsoft sin perder lo que se estaba haciendo.
- **Título:** `HU-120 Back — Validar la cuenta de Microsoft e iniciar sesión por empresa`
  - **Criterios de aceptación:**
    - Valida la identidad con Microsoft, busca la cuenta vinculada y aplica las mismas restricciones de HU-018.
    - Vincula Microsoft a una cuenta existente solo tras confirmar su contraseña; no permite vincularla a dos cuentas.

### HU-018 | Iniciar y cerrar sesión

- **Título:** `HU-018 Front — Ingresar y cerrar sesión desde la web`
  - **Criterios de aceptación:**
    - Presenta los campos para ingresar con correo institucional y contraseña y permite enviar las credenciales.
    - Si las credenciales son incorrectas o la cuenta no puede acceder, informa que no se pudo iniciar sesión sin revelar cuál dato falló.
    - Después del ingreso muestra las funciones disponibles para el grupo de la persona en la empresa elegida; al cerrar sesión, esa sesión deja de permitir el acceso.
- **Título:** `HU-018 Back — Validar credenciales y autorización de acceso`
  - **Criterios de aceptación:**
    - Concede sesión solo si la cuenta está activa, la empresa no está suspendida y el vínculo con esa empresa está vigente.
    - Limita las operaciones permitidas a la empresa de la sesión y a las funciones del grupo asignado a la persona.
    - Al cerrar sesión, deja de aceptar esa sesión como acceso válido.

### HU-020 | Agregar personas a la empresa

- **Título:** `HU-020 Front — Dar de alta personas y asignarlas a un grupo`
  - **Criterios de aceptación:**
    - Permite al administrador ingresar los datos de una persona y seleccionar el grupo de acceso que tendrá en su empresa.
    - Al completar el alta, confirma que la persona tiene acceso a la empresa y al grupo indicado.
    - Si esa persona ya tiene un vínculo activo en la empresa, informa que no se puede duplicar el acceso.
- **Título:** `HU-020 Back — Crear o reutilizar la cuenta y vincularla a la empresa`
  - **Criterios de aceptación:**
    - Si el correo corresponde a una cuenta existente, la reutiliza; si no existe, crea una cuenta para la persona, sin asignarle contraseña, y le envía un código de 6 dígitos para que la active y elija la suya.
    - Vincula la cuenta a la empresa solicitante con el grupo elegido, sin crear una segunda cuenta para la misma persona.
    - Rechaza un vínculo duplicado con la misma empresa y conserva la posibilidad de que la cuenta tenga acceso a otras empresas.

### HU-115 | Crear cuentas de encuestados

- **Título:** `HU-115 Front — Crear encuestados individualmente o en lote`
  - **Criterios de aceptación:**
    - Permite al administrador registrar un encuestado individualmente o enviar una lista de nombres y correos para dar de alta varias personas.
    - En el alta por lote, informa qué filas tienen correo inválido o acceso previo a la empresa y continúa procesando las demás.
    - Al finalizar, muestra cuáles cuentas recibieron acceso como encuestados y cuáles requieren corrección.
- **Título:** `HU-115 Back — Preparar el acceso de las cuentas de encuestados`
  - **Criterios de aceptación:**
    - Para cada trabajador crea una cuenta si no existe o reutiliza la existente, siguiendo el alta de persona de HU-020, y evita un segundo vínculo a la misma empresa.
    - Concede el grupo encuestado; si la cuenta es nueva, le envía un código de 6 dígitos para activarla y elegir su contraseña, que cumple la política de HU-114.
    - Limita las funciones de esa cuenta a responder encuestas, ver sus notificaciones, consultar las políticas vigentes y reportar eventos de forma anónima.

### HU-021 | Gestionar roles y membresías

- **Título:** `HU-021 Front — Administrar grupos y estados de acceso`
  - **Criterios de aceptación:**
    - Muestra las personas con acceso a la empresa y el grupo al que pertenece cada una.
    - Permite a una persona administradora conceder, suspender o dar de baja un vínculo, y asignar o cambiar su grupo.
    - Al suspender o dar de baja, solicita el motivo y confirma el cambio; no presenta como completada una operación que el usuario no puede realizar.
- **Título:** `HU-021 Back — Aplicar cambios de acceso autorizados`
  - **Criterios de aceptación:**
    - Acepta cambios de acceso solo de personas autorizadas y asigna funciones según los grupos definidos por la plataforma.
    - Registra el motivo para suspensiones y bajas, e impide retirar o suspender el último vínculo administrador activo de la empresa.
    - Limita cada cambio al vínculo de la empresa correspondiente; la suspensión o baja no afecta los accesos de la misma cuenta a otras empresas.

### HU-023 | Administrar los catálogos

- **Título:** `HU-023 Front — Mantener los catálogos desde la web`
  - **Criterios de aceptación:**
    - Permite al administrador de plataforma crear, editar y desactivar rubros, categorías, preguntas, peligros y plantillas.
    - Permite organizar las categorías dentro de un rubro y las preguntas dentro de una categoría; al editar preguntas, permite elegir su tipo.
    - Permite asociar una pregunta con un peligro y señalar cuál respuesta indica exposición; informa errores de relación y confirma los cambios válidos.
- **Título:** `HU-023 Back — Guardar cambios autorizados en los catálogos`
  - **Criterios de aceptación:**
    - Conserva las relaciones entre rubros, categorías, preguntas y peligros, junto con el tipo de pregunta y la opción que indica exposición.
    - Rechaza cambios de personas sin autorización para administrar los catálogos.
    - Los cambios del catálogo se aplican a nuevas encuestas y no alteran el contenido de encuestas que ya fueron generadas.

### HU-024 | Consultar las empresas registradas

- **Título:** `HU-024 Front — Consultar la lista de empresas`
  - **Criterios de aceptación:**
    - Presenta para cada empresa su nombre, rubro, fecha de registro y cantidad de personas con acceso vigente.
    - Cuando no hay empresas para mostrar, presenta un estado vacío claro en vez de una lista aparentemente incompleta.
- **Título:** `HU-024 Back — Entregar datos generales permitidos de las empresas`
  - **Criterios de aceptación:**
    - Devuelve nombre, rubro, fecha de registro, estado y cantidad de personas con acceso vigente para las empresas registradas.
    - La consulta no incluye información de SST de las empresas y solo está disponible para el staff de plataforma autorizado (`admin_plataforma` y `soporte_plataforma`).

### HU-026 | Completar el perfil

- **Título:** `HU-026 Front — Completar y actualizar el perfil empresarial`
  - **Criterios de aceptación:**
    - Muestra los campos de razón social, RTN, dirección, actividad económica y número de trabajadores permanentes, con errores junto al dato que la persona debe corregir.
    - Permite elegir uno de los cuatro rubros definidos y guardar el perfil de la empresa.
    - Al volver a consultar el perfil, muestra los datos guardados; permite actualizarlos y confirma si el cambio se completó.
- **Título:** `HU-026 Back — Validar y guardar el perfil de la empresa`
  - **Criterios de aceptación:**
    - Comprueba que estén presentes los datos requeridos y que el RTN no pertenezca ya a otra empresa; si no se cumple, informa el campo o la regla que impide guardar.
    - Guarda o actualiza el perfil únicamente para la empresa a la que la persona está autorizada.
    - Devuelve el perfil con los datos efectivamente guardados para que la web los muestre al volver a abrirlo.

### HU-028 | Calcular la composición de la comisión

- **Título:** `HU-028 Front — Mostrar la composición de la comisión en el perfil`
  - **Criterios de aceptación:**
    - El perfil muestra si la empresa está obligada a tener comisión y, si lo está, cuántos representantes y suplentes corresponden a cada parte.
    - Si falta el número de trabajadores permanentes, pide completarlo en lugar de mostrar un resultado.
    - Al guardar un número de trabajadores distinto, recuerda que el cambio debe comunicarse a la Secretaría de Trabajo.
- **Título:** `HU-028 Back — Calcular la composición según el número de trabajadores`
  - **Criterios de aceptación:**
    - El perfil devuelve el cálculo con la tabla del reglamento: menos de 10 trabajadores, sin obligación; de 10 a 49, 1 por parte; de 50 a 99, 2; de 100 a 499, 3; de 500 a 999, 4; 1000 o más, 5.
    - El resultado no se guarda: se recalcula cada vez con el dato vigente del perfil.

### HU-121 | Personalizar el color y el logo de la empresa

- **Título:** `HU-121 Front — Configurar y aplicar el color y el logo de la empresa`
  - **Criterios de aceptación:**
    - La pantalla sigue el orden logo, color y vista previa; sugiere los colores del logo, muestra la vista previa en vivo en claro y en oscuro, avisa cuando el color se ajusta o se parece a los de avisos o de riesgo, guarda todo con un solo botón y permite volver al tema de Norvia.
    - Al entrar, la web aplica el color y el logo de la empresa en todas las pantallas sin cambiar los avisos ni los colores de riesgo.
- **Título:** `HU-121 Back — Guardar el color y los logos de la empresa`
  - **Criterios de aceptación:**
    - Guarda el color solo si tiene un formato válido y acepta logos solo del tipo y tamaño permitidos; rechaza los cambios de quien no es Administrador de empresa.
    - Entrega el color y el logo vigentes a cualquier vínculo activo de la empresa, nunca los de otra empresa, y registra cada cambio en la auditoría.

### HU-029 | Elegir categorías de riesgo

- **Título:** `HU-029 Front — Elegir categorías para la encuesta`
  - **Criterios de aceptación:**
    - Muestra las categorías que corresponden al rubro de la empresa activa, sin presentar categorías de otros rubros.
    - Permite al Responsable SST seleccionar una o varias categorías y revisar cuáles quedarán incluidas.
    - Antes de crear la encuesta, muestra las preguntas que se incorporarán según la selección; informa claramente si no hay categorías disponibles.
- **Título:** `HU-029 Back — Consultar categorías según el rubro de la empresa`
  - **Criterios de aceptación:**
    - Devuelve las categorías asociadas al rubro de la empresa que se está gestionando y no mezcla categorías de otros rubros.
    - Permite la consulta solo dentro de una empresa a la que la persona tiene acceso y entrega las preguntas relacionadas para la vista previa.

### HU-030 | Crear y editar una encuesta

- **Título:** `HU-030 Front — Crear y editar la encuesta desde la web`
  - **Criterios de aceptación:**
    - El Responsable SST puede revisar las categorías y preguntas elegidas y confirmar que cada pregunta se muestra como texto, selección única o selección múltiple, según su tipo.
    - Puede guardar el borrador, editar el título, las instrucciones y las preguntas, y abrir una vista previa que representa lo que verá el encuestado.
    - Puede publicar la encuesta, distinguir el borrador de la versión vigente y cerrar la encuesta; la web informa que una encuesta cerrada ya no recibe respuestas.
    - Si la operación falla o la persona ya no tiene autorización para la empresa, muestra un mensaje claro y no presenta el cambio como guardado.
- **Título:** `HU-030 Back — Guardar y publicar encuestas por versión`
  - **Criterios de aceptación:**
    - Conserva el título, las instrucciones, las preguntas y sus tipos para cada borrador, junto con las categorías que eligió el Responsable SST.
    - Al editar una encuesta publicada, crea una versión nueva en borrador y mantiene disponible la versión vigente hasta que se publique la nueva.
    - Publicar hace disponible la versión vigente a los encuestados de la empresa; cerrar la encuesta impide registrar nuevas respuestas.
    - Cada respuesta enviada mantiene la versión y el contenido exacto que vio la persona al contestar.

### HU-031 | Responder una encuesta

- **Título:** `HU-031 Front — Responder la encuesta desde la web`
  - **Criterios de aceptación:**
    - muestra encuestas publicadas de la empresa que la persona aún no respondió
    - presenta cada pregunta según su tipo y marca las obligatorias
    - explica los errores antes del envío y confirma cuando la respuesta queda registrada.
- **Título:** `HU-031 Back — Registrar una respuesta anónima de la versión vigente`
  - **Criterios de aceptación:**
    - acepta respuestas solo de encuestados autorizados y una vez por encuesta
    - valida las preguntas obligatorias y registra aparte que la persona participó
    - conserva la versión respondida sin asociar la identidad con las respuestas.

### HU-032 | Consultar gráficos y resultados anónimos

- **Título:** `HU-032 Front — Consultar resultados y gráficos anónimos`
  - **Criterios de aceptación:**
    - muestra la cantidad de participantes y respuestas, junto con el periodo analizado
    - muestra gráficos con la distribución de respuestas por pregunta y las respuestas breves sin autor
    - no presenta información que permita identificar quién dio cada respuesta.
- **Título:** `HU-032 Back — Calcular resultados sin identificar respuestas`
  - **Criterios de aceptación:**
    - calcula la cantidad de participantes y respuestas, el periodo y la distribución de respuestas por pregunta
    - entrega las respuestas breves sin asociarlas a un autor
    - no devuelve información que permita identificar quién dio cada respuesta.

### HU-033 | Obtener peligros sugeridos

- **Título:** `HU-033 Front — Consultar peligros sugeridos`
  - **Criterios de aceptación:**
    - muestra cada peligro, la pregunta de origen y el número de respuestas que lo respaldan
    - presenta un estado vacío cuando no hay sugerencias.
- **Título:** `HU-033 Back — Generar peligros sugeridos desde las respuestas`
  - **Criterios de aceptación:**
    - aplica la regla de exposición definida
    - muestra pregunta de origen y cantidad de respuestas que respaldan cada peligro
    - actualiza sugerencias con nuevas respuestas sin duplicarlas
    - las mismas respuestas producen las mismas sugerencias y los cambios de relación pregunta-peligro se reflejan.

### HU-036 | Agregar riesgos

- **Título:** `HU-036 Front — Agregar riesgos a la matriz`
  - **Criterios de aceptación:**
    - permite seleccionar un peligro del catálogo o describirlo
    - permite indicar la actividad relacionada
    - muestra los riesgos agregados y confirma el resultado.
- **Título:** `HU-036 Back — Conservar los riesgos de la empresa`
  - **Criterios de aceptación:**
    - valida el peligro o descripción y la actividad relacionada
    - asocia el riesgo a la empresa activa
    - impide consultar o modificar riesgos de otra empresa.

### HU-037 | Evaluar un riesgo

- **Título:** `HU-037 Front — Ingresar la evaluación de un riesgo`
  - **Criterios de aceptación:**
    - permite elegir probabilidad y severidad del 1 al 5 con su explicación visible
    - muestra la clasificación calculada y mensajes claros ante datos inválidos
    - muestra quién evaluó y cuándo.
- **Título:** `HU-037 Back — Calcular y conservar la evaluación del riesgo`
  - **Criterios de aceptación:**
    - valida probabilidad y severidad del 1 al 5
    - calcula y clasifica el nivel de riesgo
    - conserva fecha y evaluador con la evaluación.

### HU-038 | Ver la matriz de riesgos

- **Título:** `HU-038 Front — Consultar la matriz de riesgos`
  - **Criterios de aceptación:**
    - muestra los riesgos en una matriz de probabilidad por severidad
    - ofrece una lista filtrable por peligro, clasificación, nivel y estado
    - permite abrir el detalle de cada riesgo.
- **Título:** `HU-038 Back — Entregar los riesgos de la empresa para la matriz`
  - **Criterios de aceptación:**
    - entrega riesgos y evaluaciones de la empresa activa para ubicarlos por probabilidad y severidad
    - permite los filtros por peligro, clasificación, nivel y estado
    - no incluye datos de otra empresa.

### HU-039 | Definir controles

- **Título:** `HU-039 Front — Revisar y definir controles de riesgo`
  - **Criterios de aceptación:**
    - muestra sugerencias del peligro ordenadas de mayor a menor efectividad
    - permite aceptar, editar o descartar sugerencias y agregar un control propio
    - muestra el tipo y descripción de cada control, y señala riesgos altos sin control.
- **Título:** `HU-039 Back — Conservar controles asociados a cada riesgo`
  - **Criterios de aceptación:**
    - conserva el tipo y descripción de cada control para el riesgo correspondiente
    - exige al menos un control para riesgos altos o críticos
    - permite consultar controles y riesgos altos que siguen sin control.

### HU-045 | Adjuntar evidencia

- **Título:** `HU-045 Front — Adjuntar y consultar evidencia de una tarea`
  - **Criterios de aceptación:**
    - permite adjuntar imágenes o PDF dentro del tamaño permitido
    - muestra fecha y autor de la evidencia
    - solo permite consultar el archivo a operadores vinculados a la empresa
    - impide completar una tarea que exige evidencia si aún no se adjuntó.
- **Título:** `HU-045 Back — Guardar y proteger la evidencia de la tarea`
  - **Criterios de aceptación:**
    - valida que el archivo sea imagen o PDF y respete el tamaño permitido
    - conserva fecha y autor
    - limita la consulta a operadores vinculados a la empresa y no permite completar sin evidencia cuando sea obligatoria.

### HU-047 | Reportar un evento

- **Título:** `HU-047 Front — Reportar un evento o condición insegura de forma anónima`
  - **Criterios de aceptación:**
    - permite seleccionar el tipo (`accidente`, `incidente`, `enfermedad_profesional` o `condicion_insegura`), fecha, hora, lugar opcional en texto libre y descripción obligatoria
    - permite marcar enfermedad sospechosa o diagnosticada, evento grave y adjuntar imágenes o PDF opcionales
    - confirma el registro anónimo del evento sin mostrar identidad del reportante.
- **Título:** `HU-047 Back — Validar y conservar el evento anónimo`
  - **Criterios de aceptación:**
    - registra la fecha de recepción en el servidor y los datos del evento sin guardar quién reportó ni quién subió los archivos adjuntos
    - acepta reportes de cualquier operador con vínculo activo en la empresa (incluido `encuestado`)
    - conserva el evento asociado únicamente a la empresa de la sesión correspondiente.

### HU-050 | Definir medidas correctivas

- **Título:** `HU-050 Front — Registrar medidas correctivas del evento`
  - **Criterios de aceptación:**
    - permite crear medidas correctivas desde el evento
    - muestra el avance de las medidas desde el evento.
- **Título:** `HU-050 Back — Conservar medidas vinculadas al evento`
  - **Criterios de aceptación:**
    - crea una tarea por cada medida correctiva con origen «accidente»
    - permite consultar desde el evento el avance de sus medidas.

### HU-070 | Generar un documento

- **Título:** `HU-070 Front — Solicitar y consultar el borrador del documento`
  - **Criterios de aceptación:**
    - muestra plantillas disponibles para el rubro de la empresa
    - presenta el borrador e indica que la empresa debe revisar su contenido
    - avisa qué datos del perfil faltaron y quedaron marcados para completar.
- **Título:** `HU-070 Back — Generar el borrador con datos de la empresa`
  - **Criterios de aceptación:**
    - genera el documento con la plantilla y datos de la empresa, y marca para completar los datos que falten
    - la política de SST y el procedimiento de investigación de accidentes vienen cargados desde el inicio
    - conserva el resultado como borrador e indica que requiere revisión de la empresa.

### HU-071 | Editar el borrador

- **Título:** `HU-071 Front — Editar y guardar el borrador`
  - **Criterios de aceptación:**
    - permite modificar el contenido del borrador con formato sencillo y ver cómo quedará
    - informa si los cambios se guardaron o si ocurrió un error.
- **Título:** `HU-071 Back — Conservar cambios del borrador`
  - **Criterios de aceptación:**
    - guarda los cambios realizados en el borrador
    - los cambios no modifican la plantilla original
    - rechaza cambios a una versión que ya no es borrador.

### HU-072 | Aprobar un documento

- **Título:** `HU-072 Front — Revisar y aprobar el documento`
  - **Criterios de aceptación:**
    - permite a la persona Responsable SST aprobar el documento cuando ya no le faltan datos por completar
    - muestra la confirmación del resultado
    - cuando se aprueba una política, informa que se avisará a las personas con acceso vigente.
- **Título:** `HU-072 Back — Registrar aprobación y versión vigente`
  - **Criterios de aceptación:**
    - registra quién aprobó y la fecha
    - rechaza la aprobación si quedan datos por completar
    - una versión aprobada no se puede editar
    - cada documento conserva una sola versión vigente y la aprobación de políticas genera el aviso previsto en HU-116.

### HU-074 | Consultar documentos vigentes

- **Título:** `HU-074 Front — Consultar documentos vigentes`
  - **Criterios de aceptación:**
    - muestra solo versiones vigentes
    - permite buscar por nombre y descargar el documento en PDF.
- **Título:** `HU-074 Back — Entregar documentos vigentes autorizados`
  - **Criterios de aceptación:**
    - entrega solo versiones vigentes autorizadas para el vínculo de la persona
    - permite buscarlo por nombre y entrega su contenido para verlo y descargarlo en PDF; el PDF no se guarda.

### HU-075 | Generar la matriz de riesgos en PDF

- **Título:** `HU-075 Front — Abrir o descargar la matriz en PDF`
  - **Criterios de aceptación:**
    - permite generar el PDF al solicitarlo, abrirlo o descargarlo
    - muestra la fecha de generación
    - el archivo puede imprimirse directamente.
- **Título:** `HU-075 Back — Generar el PDF de la matriz autorizada`
  - **Criterios de aceptación:**
    - incluye datos de la empresa, riesgos confirmados, peligro, actividad, evaluación inicial y residual, y controles
    - genera el PDF al solicitarlo e incluye la fecha de generación
    - no guarda el archivo generado y permite abrirlo o descargarlo solo con autorización.

### HU-076 | Generar las políticas en PDF

- **Título:** `HU-076 Front — Imprimir las políticas vigentes en un solo documento`
  - **Criterios de aceptación:**
    - Arma un solo documento con una portada (datos de la empresa, fecha de generación y lista de documentos) y cada documento vigente en una página nueva, con su versión, su fecha de aprobación y quién la aprobó.
    - Se imprime o se guarda en PDF desde el navegador, y avisa si no hay documentos vigentes.
- **Título:** `HU-076 Back — Entregar juntas las versiones vigentes`
  - **Criterios de aceptación:**
    - Entrega en una sola respuesta los datos de la empresa y el contenido de todas las versiones vigentes, sin borradores ni versiones reemplazadas.
    - Solo responde al Administrador de empresa y al Responsable SST de esa empresa, y no guarda ningún archivo.

### HU-087 | Ver el avance general

- **Título:** `HU-087 Front — Mostrar el panel de avance`
  - **Criterios de aceptación:**
    - Muestra los indicadores de riesgos, plan de trabajo, eventos del año y documentos, y cada uno lleva a su detalle.
    - Si una parte no carga, lo dice en su lugar y las demás se muestran igual.
- **Título:** `HU-087 Back — Calcular las cifras del panel`
  - **Criterios de aceptación:**
    - Calcula las cifras al pedirlas, solo con los datos de la empresa de quien consulta, y sin datos personales.
    - Los riesgos se cuentan con la misma evaluación que usa la matriz, las tareas canceladas no cuentan en el avance y los eventos descartados no cuentan.

### HU-089 | Ver las obligaciones del mes

- **Título:** `HU-089 Front — Mostrar lo que vence en el mes`
  - **Criterios de aceptación:**
    - En el panel muestra las tareas que vencen en el mes elegido, ordenadas por fecha, y permite pasar al mes siguiente y volver al anterior.
    - Muestra el recordatorio de la reunión mensual cuando la empresa está obligada a tener comisión y, en noviembre, el del informe anual.
- **Título:** `HU-089 Back — Entregar las tareas que vencen en un mes`
  - **Criterios de aceptación:**
    - Devuelve las tareas pendientes o en progreso cuya fecha límite cae en el mes pedido, con su responsable y su estado.
    - Indica si la empresa está obligada a tener comisión, según el cálculo de HU-028.

### Aclaración sobre HU-020 y HU-115

HU-020 contempla agregar una persona aunque todavía no tenga cuenta en Norvia: su criterio indica que se crea una cuenta nueva o se reutiliza una existente. HU-115 cubre específicamente las cuentas de encuestados, incluida la creación individual o en lote, el acceso temporal y las restricciones del rol. Por tanto, las personas sin cuenta sí están contempladas; no dupliques la misma tarea de crear o reutilizar cuentas en ambas HUs. HU-115 puede reutilizar ese comportamiento de HU-020 y añadir el flujo específico de encuestados.

### Exclusiones y dependencias

- No crear sub-issues de interfaz para HUs marcadas **Fuera de alcance**.
- Las HUs técnicas transversales (por ejemplo, HU-101 a HU-104) se planifican aparte; no las dupliques bajo cada HU funcional.
- HU-030 no debe incluir una pregunta de área mientras el alcance aprobado diga que no se registran áreas. Si se decide incluirlas, primero hay que actualizar el alcance y HU-027.
- La HU-030 escrita en este archivo no coincide completamente con la versión compartida para preparar las subtareas: la versión compartida menciona una pregunta de área y consultar respuestas; la del archivo incluye editar título e instrucciones y cerrar la encuesta. Antes de crear estos sub-issues, acuerden cuál versión es la vigente y actualicen la HU padre y este desglose. Mientras las áreas estén fuera de alcance, no incluyan la pregunta de área.
- HU-031 depende de que HU-030 tenga una versión publicada disponible.

