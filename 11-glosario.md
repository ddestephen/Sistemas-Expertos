# Glosario

**Para qué sirve:** explica los términos y siglas usados en esta documentación.

## Seguridad y salud en el trabajo

| Término | Significado |
|---|---|
| Accidente | Suceso del trabajo que causa una lesión o daño a la salud |
| Acta | Documento que deja constancia de lo tratado en una reunión de la comisión. Fuera de alcance desde el 13-11-2026 (M7). |
| Acta de constitución | Documento que registra la creación de la Comisión Mixta. Fuera de alcance desde el 13-11-2026 (M7). |
| Ausentismo | Ausencias del trabajo por accidentes o enfermedades. Norvia no lo registra desde el 13-11-2026 |
| Categoría de riesgo | Grupo de riesgos de un rubro, como trabajo en alturas o alto voltaje |
| Comisión Mixta | Comisión Mixta de Higiene y Seguridad: grupo con representantes del empleador y de los trabajadores que vigila la SST en la empresa. Su registro, reuniones y actas (M7) están fuera de alcance desde el 13-11-2026. Desde el 28-11-2026, Norvia solo calcula cuántos representantes exige según el número de trabajadores (HU-028). |
| Condición insegura | Situación o elemento físico del entorno de trabajo que representa un riesgo potencial antes de causar un accidente |
| Control | Medida para reducir un riesgo |
| Días de incapacidad | Días que una persona no puede trabajar por un accidente o enfermedad. Norvia no los registra desde el 13-11-2026 |
| Enfermedad profesional | Enfermedad causada por el trabajo. Puede estar sospechosa o diagnosticada |
| EPP | Equipo de protección personal: casco, guantes, arnés y otros elementos que usa el trabajador. Sigue siendo un tipo de control en la matriz; su inventario y entregas (M8) quedaron fuera de alcance |
| Equipo de emergencia | Equipo que se usa ante una emergencia, como un extintor o una lámpara de emergencia. Fuera de alcance desde el 13-11-2026 (M8) |
| Evidencia | Archivo o registro que demuestra que algo se hizo |
| IHSS | Instituto Hondureño de Seguridad Social |
| Incidente | Suceso que pudo causar daño, pero no lo causó |
| ISO 45001 | Norma internacional para gestionar la seguridad y salud en el trabajo |
| Mantenimiento correctivo | Reparación de un equipo que falló o tiene un problema. Fuera de alcance desde el 13-11-2026 (M8) |
| Mantenimiento preventivo | Revisión programada para evitar que un equipo falle. Fuera de alcance desde el 13-11-2026 (M8) |
| Matriz de riesgos | Tabla con los riesgos de la empresa, su nivel y sus controles |
| Peligro | Algo que puede causar daño, como una escalera en mal estado |
| Pregunta exploratoria | Pregunta de la encuesta que ayuda a detectar si existe un peligro |
| Propietario | Integrante titular de la comisión. Fuera de alcance desde el 13-11-2026 (M7). |
| Quórum | Número mínimo de miembros presentes para que una reunión sea válida. Fuera de alcance desde el 13-11-2026 (M7). |
| Riesgo | Combinación de qué tan probable es un daño y qué tan grave sería |
| Riesgo residual | Riesgo que queda después de aplicar los controles |
| Secretaría de Trabajo | Secretaría de Trabajo y Seguridad Social de Honduras, también llamada STSS o SETRASS |
| Severidad | Qué tan grave sería el daño |
| SG-SST | Sistema de gestión de la seguridad y salud en el trabajo |
| Siniestralidad | Cantidad de accidentes y enfermedades del trabajo en un periodo |
| SST | Seguridad y salud en el trabajo |
| Suplente | Integrante que reemplaza al propietario cuando este falta. No se registra desde el 13-11-2026 (M7); el cálculo de la comisión (HU-028) solo indica cuántos corresponden. |

## Producto y gestión

| Término | Significado |
|---|---|
| Norvia | Plataforma SaaS de SST multiempresa; nombre oficial del producto (Normativa + Vía) |
| SST360 | Nombre de trabajo anterior; usar **Norvia** en documentación nueva |
| Persona | Identidad humana sin credenciales; nombres en cuatro columnas |
| Acceso | Credenciales globales: correo único, hash de contraseña (opcional mientras no tiene contraseña: cuenta con proveedor o cuenta nueva sin activar), `Verificado` (D21, D25, D29, D30) |
| AccesoProveedor | Proveedor de identidad (hoy Microsoft) vinculado a un **Acceso**: permite entrar sin contraseña. Guarda el proveedor y el identificador de la cuenta en él (D29) |
| Proveedor de identidad | Servicio externo que confirma quién es la persona (Microsoft; Google u otros a futuro). Entrega el correo verificado y los nombres, que en el registro se prellenan y se pueden editar |
| VerificacionCorreo | Código de 6 dígitos que confirma un correo antes de dar acceso: al registrarse con un proveedor de identidad (D29, RN-86) o al activar una cuenta local nueva (D30, RN-87). Antes se llamaba **VerificacionCorreoMicrosoft**, solo para Microsoft |
| Activación de cuenta | Paso con el que una cuenta local nueva (registro de empresa, alta de vínculo o de encuestado) queda lista para entrar: la persona recibe el código de 6 dígitos de **VerificacionCorreo** y elige su propia contraseña (D30, RN-87). Reemplaza la contraseña temporal que antes asignaba quien daba el alta |
| RefreshToken | Sesión de refresh persistida solo como hash; opcional `VinculoEmpresaId` |
| VinculoEmpresa | Relación persona–empresa: rol, `AccesoId`, estado del vínculo |
| Operador (con vínculo) | Persona que inicia sesión en una empresa mediante su `VinculoEmpresa`; en HUs sustituye “usuario de la empresa” |
| StaffPlataforma | Fila del **equipo Norvia** (`AccesoId`, **RolStaffPlataforma**, `Activo`); credenciales en **Acceso** |
| RolStaffPlataforma | Rol del staff (`admin_plataforma`, `soporte_plataforma`); distinto de **Rol** en vínculos |
| CuentaPlataforma | Nombre anterior de **StaffPlataforma**; no usar en diseño nuevo |
| Usuario | Registro global por **Persona** con `Activo` (sin correo/clave). Login en **Acceso**; rol de empresa en **VinculoEmpresa** |
| Membresia | Nombre anterior de **VinculoEmpresa**; no usar en diseño nuevo |
| Cargo (comisión) | Función en la Comisión Mixta (`presidente`, `secretario`, `miembro`); no es rol del sistema. Fuera de alcance desde el 13-11-2026 (M7). |
| Rol (sistema) | Permisos en Norvia para un vínculo (`admin_empresa`, `responsable_sst`, `colaborador`, `encuestado`) |
| Permiso | Fila del catálogo RBAC: código, ruta y método HTTP de una operación protegida |
| Alcance (de permiso) | Columna **`Permiso.Alcance`**: `empresa` (sesión de **vínculo**, tenant) o `plataforma` (sesión **StaffPlataforma**, operaciones globales). No es el nombre de la tabla de login |
| Área | Parte de una empresa. Se usó hasta el 13-11-2026; ahora todo se trabaja a nivel de empresa |
| Encargado de área | Responsable de un área. Dejó de usarse junto con las áreas (13-11-2026) |
| Encuesta | Cuestionario dinámico de Norvia que responden los encuestados para identificar peligros. Estados: `borrador`, `publicada`, `cerrada`. Se edita mediante versiones |
| Versión de encuesta | Copia de las preguntas de una encuesta en un momento dado. Solo una está publicada a la vez; cada respuesta guarda la versión que se contestó |
| Encuestado | Trabajador con vínculo y rol `encuestado`: responde encuestas, ve sus notificaciones, consulta políticas vigentes y puede reportar eventos de forma anónima |
| Encuestador | Quien crea, publica y aplica la encuesta. En Norvia es el Responsable SST; no es un rol aparte |
| Formulario dinámico | Formulario que Norvia arma con los datos de la encuesta: cada pregunta se muestra con el control de su tipo |
| Entrega | Etapa de construcción que deja algo demostrable |
| Google Calendar | Calendario de Google. Se usaba para los recordatorios; se retiró el 13-11-2026 y lo reemplazan las notificaciones |
| Google Forms | Formularios de Google. Se usaban para las encuestas; se retiraron el 13-11-2026 y los reemplaza el formulario dinámico |
| Historia de usuario (HU) | Descripción breve de lo que alguien necesita y para qué |
| Inventario | Cantidad disponible de cada artículo de EPP. Fuera de alcance desde el 13-11-2026 (M8) |
| Kanban | Tablero para visualizar el trabajo por estados |
| Must | Prioridad: sin esto el MVP o la calificación quedan incompletos |
| Notificación | Aviso para un operador con vínculo, visible en Norvia y enviado por correo; por ejemplo, una política nueva o una tarea asignada |
| Participación | Registro de que un vínculo ya respondió una encuesta, sin enlazarlo con lo que respondió |
| Panel de avance | Pantalla del Administrador de empresa y del Responsable SST con las cifras de la empresa (riesgos, plan, eventos y documentos) y lo que vence en el mes (M12). No guarda datos propios. Se distingue del **inicio**, que lista lo que cada persona tiene por atender |
| Reporte anónimo | Resumen de las respuestas de una encuesta que no permite saber quién respondió qué; se muestra con al menos 3 respuestas |
| Tipo de pregunta | Forma de responder una pregunta: `respuesta_breve` (texto), `seleccion_unica` (una opción) o `seleccion_multiple` (varias opciones) |
| Multiempresa | Varias empresas usan la misma plataforma con su información aislada |
| Color de marca | El único color que elige una empresa para que Norvia se vea como suya (HU-121, D31). Cambia botones, enlaces, menú y selección; nunca los avisos, el riesgo, los textos ni los fondos. Solo se guarda el color: sus tonos se calculan |
| Logo de la empresa | Imagen que la empresa sube para fondo claro y, si quiere, para fondo oscuro; la ven todas las personas con vínculo activo (HU-121, RN-97) |
| Tema de Norvia | Apariencia por defecto, con el violeta de Norvia: la ven las empresas sin color de marca, el inicio de sesión y los correos |
| MVP | Producto mínimo viable: versión más pequeña que ya resuelve el problema |
| Pitch | Presentación breve de una idea de negocio |
| Razón social | Nombre legal de la empresa |
| RTN | Registro Tributario Nacional de Honduras |
| Rubro | Tipo de actividad de la empresa. Norvia trabaja con 4: oficina administrativa, comercio o tienda, maquila o fábrica, y construcción |
| SaaS | Software como servicio: se usa por internet sin instalarlo en servidores propios |
| Should | Prioridad: aporta valor, pero se puede recortar |

## Técnicos

| Término | Significado |
|---|---|
| 3FN | Tercera forma normal: forma de organizar tablas para evitar datos repetidos |
| API | Interfaz por la que un sistema se comunica con otro, como el frontend con el backend |
| Backend | Parte del sistema que corre en el servidor |
| Claim | Dato incluido dentro de un token |
| Cascada | Borrar o cambiar automáticamente los registros hijos al borrar o cambiar el padre. Norvia no la usa |
| Clean Architecture | Forma de separar el código en capas con dependencias controladas |
| Disparador | Código que la base de datos ejecuta automáticamente ante un cambio; en inglés, trigger. Norvia no los usa (acuerdo del 25-11-2026) |
| DTO | Objeto que define los datos que entran y salen de la API |
| EF Core | Entity Framework Core: herramienta de .NET para trabajar con bases de datos |
| `EmpresaId` | Columna y dato que identifica a qué empresa pertenece un registro |
| Endpoint | Dirección de la API que atiende una operación |
| ERD | Diagrama entidad-relación: dibujo de las tablas y sus relaciones |
| FK | Llave foránea: columna que apunta a otra tabla |
| Frontend | Parte del sistema que ve y usa la persona |
| Global Query Filter | Filtro automático de EF Core que se aplica a todas las consultas |
| HTTP y HTTPS | Protocolos con los que se comunican clientes y servidores. HTTPS es la versión cifrada |
| Hash | Huella digital de un contenido; cambia si el contenido cambia |
| Hash SHA-256 | Huella de 64 caracteres hexadecimales que identifica de forma única el contenido de un archivo; se calcula al subirlo para detectar duplicados o alteraciones |
| Índice | Estructura que acelera las búsquedas en una tabla |
| Índice parcial | Índice que solo incluye las filas que cumplen una condición |
| JWE | Token JWT con el contenido cifrado |
| JWT | Token firmado que identifica el vínculo (`VinculoEmpresaId`) y la empresa de la sesión |
| Markdown | Formato de texto sencillo con títulos, listas y negritas; es el formato de las plantillas y los documentos (D13) |
| Marcador | Texto entre llaves dobles, como `{{RazonSocial}}`, que se reemplaza por un dato de la empresa al generar un documento (D13) |
| Middleware | Componente que procesa todas las peticiones del backend |
| Outbox | Bandeja de salida: tabla donde quedan los correos pendientes para enviarlos y reintentarlos |
| OKLCH | Forma de describir un color por luminosidad (L), intensidad (C) y tono (H) que coincide con cómo se percibe; con ella se calculan los tonos del color de marca (design system) |
| Llave compuesta | Llave formada por dos o más columnas |
| PDF | Formato de documento para descargar e imprimir |
| PK | Llave primaria: columna que identifica cada fila |
| RBAC | Control de acceso basado en roles |
| Restricción CHECK | Condición que la base de datos verifica en cada fila antes de guardarla |
| Token | Credencial de sesión: vínculo de empresa o `StaffPlataforma` |
| Transacción | Grupo de cambios que se guardan todos juntos o ninguno |
| URL prefirmada | Enlace temporal que da acceso de descarga a un objeto del bucket privado sin credenciales; vence en minutos (D14, RN-91) |
| UUID | Identificador único de 128 bits generado al azar |
| Vertical Slicing | Organizar el código por funcionalidad y no por tipo de archivo |
