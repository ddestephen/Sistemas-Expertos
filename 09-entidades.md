# Entidades candidatas

**Para qué sirve:** lista los datos principales que guardará **Norvia**. Es el punto de partida del diccionario de datos.

Es una lista conceptual: todavía no incluye atributos ni relaciones. Puede cambiar durante el diseño.

## Tipos de entidad

- **Raíz:** la empresa, de la que depende toda la información.
- **Global:** común a toda la plataforma, sin `EmpresaId`.
- **Con `EmpresaId`:** pertenece a una empresa.

El curso exige `EmpresaId` en las tablas transaccionales principales. Aquí se incluye en todas las de empresa, para que el filtro automático funcione igual en todas y se pueda aplicar la decisión D15.

## Lista

| Tipo | Entidad | Qué guarda | Módulo |
|---|---|---|---|
| Raíz | Empresa | Cada empresa cliente: razón social, RTN, dirección, actividad, rubro, trabajadores, estado del tenant y su color de marca (D31) | M1, M2 |
| Global | Persona | Identidad humana (nombres, teléfono y documento con especificación si es `otro`), sin correo ni contraseña | M1 |
| Global | TipoDocumentoIdentidad | Catálogo de tipos de documento de identidad (`dni`, `pasaporte`, `otro`) | M1 |
| Global | Usuario | Registro de persona en la plataforma: `Activo` (sin credenciales; login vía **Acceso**) | M1 |
| Global | Acceso | Correo (único) y contraseña (opcional si la cuenta usa un proveedor) compartidos por vínculos y/o staff que usen ese correo | M1 |
| Global | AccesoProveedor | Proveedor de identidad vinculado a un **Acceso** (hoy Microsoft) y el identificador de la cuenta en ese proveedor (D29) | M1 |
| Global | VerificacionCorreo | Código de 6 dígitos para confirmar un correo de Microsoft antes de crear la cuenta (D29, RN-86) o para activar una cuenta local nueva (D30, RN-87) | M1 |
| Global | RefreshToken | Hash del refresh, tipo de sesión y vínculo opcional; el JWT de access no se guarda | M1 |
| Global | StaffPlataforma | Fila de staff Norvia (`AccesoId`, rol de plataforma, `Activo`); credenciales en **Acceso** | M1 |
| Global | RolStaffPlataforma | Rol del staff (p. ej. admin catálogos, soporte); no gestiona `Rol` de empresas | M1 |
| Global | Rol | Rol **de empresa** asignado en cada `VinculoEmpresa` (`admin_empresa`, `responsable_sst`, `colaborador`, `encuestado`) | M1 |
| Global | Permiso | Catálogo de operaciones HTTP (`Codigo`, ruta, método) y **`Alcance`**: `empresa` (tenant) o `plataforma` (operación global vía **StaffPlataforma**; el alcance no se llama `staff`) | M1 |
| Global | RolPermiso | Permisos de cada **Rol** de empresa | M1 |
| Global | RolStaffPlataformaPermiso | Permisos de cada **RolStaffPlataforma** | M1 |
| Global | Rubro | Los 4 rubros | M2 |
| Global | CategoriaRiesgo | Categorías de riesgo de cada rubro | M3 |
| Global | TipoRespuestaPregunta | Catálogo de tipos de respuesta (`respuesta_breve`, `seleccion_unica`, `seleccion_multiple`), límite de texto e instrucción de UI (D26) | M3 |
| Global | PreguntaExploratoria | Preguntas de cada categoría, enlazadas a **TipoRespuestaPregunta** y a su peligro asociado | M3 |
| Global | OpcionPregunta | Opciones de las preguntas de selección, indicando cuál revela exposición | M3 |
| Global | Peligro | Catálogo de peligros | M3, M4 |
| Global | PlantillaTarea | Tareas modelo | M4, M5 |
| Global | PlantillaDocumento | Políticas y procedimientos modelo | M9 |
| Global | PlantillaCorreo | Plantillas HTML de correos transaccionales (activación, cambio de contraseña, verificación y notificaciones) | M1, M11 |
| Global | TipoArchivo | Tipos de archivo permitidos: formatos MIME, tamaño máximo, máximo por recurso y recurso al que aplican (`tarea`, `accidente`, `documento`, `vinculo`, `empresa`) | M5, M6, M9, M2 |
| Con `EmpresaId` | VinculoEmpresa | Persona en la empresa: rol, `AccesoId` y estado del vínculo (credenciales en **Acceso**) | M1 |
| Con `EmpresaId` | HistorialEstadoVinculo | Cambios de estado del vínculo con motivo | M1 |
| Con `EmpresaId` | HistorialEstadoEmpresa | Cambios de estado del tenant (p. ej. mora) | M1 |
| Con `EmpresaId` | RegistroAuditoria | Acciones importantes | Todos |
| Con `EmpresaId` | Encuesta | Cada encuesta propia de Norvia y su estado | M3 |
| Con `EmpresaId` | EncuestaVersion | Versión editable o publicada de una encuesta | M3 |
| Con `EmpresaId` | EncuestaCategoria | Categorías elegidas para cada versión de encuesta | M3 |
| Con `EmpresaId` | EncuestaSeccion | Bloques o títulos de sección dentro de una versión de encuesta | M3 |
| Con `EmpresaId` | EncuestaPregunta | Copia de las preguntas de una versión, con su tipo (**TipoRespuestaPregunta**), sección y categoría opcionales | M3 |
| Con `EmpresaId` | EncuestaOpcion | Copia de las opciones enviadas | M3 |
| Con `EmpresaId` | ParticipacionEncuesta | Qué vínculo ya respondió cada encuesta, sin enlazarlo a su respuesta | M3 |
| Con `EmpresaId` | RespuestaEncuesta | Cada respuesta recibida, anónima, con la versión contestada | M3 |
| Con `EmpresaId` | DetalleRespuesta | Respuesta a cada pregunta | M3 |
| Con `EmpresaId` | DetalleRespuestaOpcion | Opciones elegidas en preguntas de opción múltiple | M3 |
| Con `EmpresaId` | RiesgoEmpresa | Riesgos de la empresa | M4 |
| Con `EmpresaId` | EvaluacionRiesgo | Evaluaciones inicial y residual; una inicial puede indicar el evento que la motivó | M4 |
| Con `EmpresaId` | Control | Medidas de cada riesgo | M4 |
| Con `EmpresaId` | Tarea | Tareas de todos los orígenes | M5 |
| Con `EmpresaId` | Archivo | Metadatos de un archivo en el almacenamiento externo: tipo, clave de objeto, nombre, MIME, tamaño, hash SHA-256, quién lo subió y si está activo | M5, M6, M9, M2 |
| Con `EmpresaId` | ArchivoTarea | Enlace entre un archivo y una tarea | M5 |
| Con `EmpresaId` | ArchivoAccidente | Enlace entre un archivo y un accidente/evento | M6 |
| Con `EmpresaId` | ArchivoDocumento | Enlace entre un archivo y un documento | M9 |
| Con `EmpresaId` | ArchivoVinculo | Enlace entre un archivo y un vínculo de empresa (fotografía o documento de identidad) | M2 |
| Con `EmpresaId` | ArchivoEmpresa | Enlace entre un archivo y la propia empresa: su logo para fondo claro y para fondo oscuro (D31) | M2 |
| Con `EmpresaId` | Accidente | Reportes anónimos de accidentes, incidentes, enfermedades profesionales y condiciones inseguras | M6 |
| Con `EmpresaId` | InvestigacionAccidente | Causas y conclusiones | M6 |
| Con `EmpresaId` | Documento | Políticas y procedimientos de la empresa | M9 |
| Con `EmpresaId` | VersionDocumento | Cada versión | M9 |
| Con `EmpresaId` | Notificacion | Aviso a un vínculo, con su lectura y el estado del correo | M11 |

**M12 (panel) no tiene tablas propias:** volvió al alcance el 28-11-2026 y calcula sus cifras a partir de las tablas de M4, M5, M6 y M9, sin guardarlas. Tampoco guardan nada el cálculo de la comisión (HU-028), que sale de `Empresa.TrabajadoresPermanentes`, ni las políticas vigentes impresas (HU-076).

## Recortadas (13-11-2026)

Estas entidades salieron del modelo al reducir el alcance (sin áreas, sin Google y sin M7, M8 ni la parte de personas afectadas de M6). Se listan para entender documentos anteriores.

| Entidad | Qué guardaba | Módulo | Motivo |
|---|---|---|---|
| ConexionGoogle | Cuenta de Google conectada y sus credenciales cifradas | M1 | Sin integración con Google (D16) |
| Area | Áreas de la empresa | M2 | Todo se trabaja a nivel de empresa (D4) |
| PersonaAfectada | Personas afectadas y días de incapacidad | M6 | Sin personas afectadas (D11) |
| Comision | Comisión de la empresa y su acta de constitución | M7 | Módulo fuera de alcance |
| IntegranteComision | Miembros, cargos y periodos | M7 | Módulo fuera de alcance |
| Reunion | Reuniones | M7 | Módulo fuera de alcance |
| Asistencia | Asistencia por reunión | M7 | Módulo fuera de alcance |
| Acta | Actas | M7 | Módulo fuera de alcance |
| FirmaActa | Firmas de cada acta | M7 | Módulo fuera de alcance |
| Equipo | Equipos y productos con su identificador | M8 | Módulo fuera de alcance |
| Mantenimiento | Mantenimientos y reparaciones | M8 | Módulo fuera de alcance |
| ArticuloEPP | Artículos de equipo de protección personal | M8 | Módulo fuera de alcance |
| IngresoEPP | Ingresos al inventario | M8 | Módulo fuera de alcance |
| EntregaEPP | Entregas a trabajadores | M8 | Módulo fuera de alcance |
| Informe | Reportes generados | M10 | M10 se reduce a imprimir la matriz, sin historial |
| EventoCalendario | Evento de Google Calendar y el registro que lo originó | M11 | Sin integración con Google (D16) |

El detalle de cada tabla está en el [modelo de datos](12-modelo-datos.md).

**Nota:** *Membresia* fue el nombre anterior de **VinculoEmpresa** (ver [glosario](11-glosario.md)).
