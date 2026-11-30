# Diagramas Exportables para Draw.io: Modelo ERD y Relacional

**Para qué sirve:** este documento proporciona las especificaciones completas en sintaxis **Mermaid** para generar e importar directamente en **draw.io** tanto el **Diagrama Entidad-Relación (Conceptual / Negocio)** como el **Diagrama Relacional (Físico para PostgreSQL)** de la plataforma **Norvia**, con cardinalidades y tipos de datos normalizados en tercera forma normal (3FN).

> [!TIP]
> **Archivo `.drawio` nativo disponible:** El archivo nativo [Diagramas.drawio](Diagramas.drawio) ubicado en esta misma carpeta ya está sincronizado con el modelo vigente de **53 tablas** e incluye dos páginas maquetadas: **Entidad-Relación** y **Relacional**. Puedes abrirlo y editarlo directamente sin tener que importar los bloques Mermaid uno a uno.

---

## Cómo importar estos diagramas en Draw.io

Draw.io admite código Mermaid de forma nativa:

1. Abre [draw.io](https://app.diagrams.net/) (en el navegador o en la aplicación de escritorio).
2. En el menú superior, ve a:
   $$\text{Organizar (Arrange)} \longrightarrow \text{Insertar (Insert)} \longrightarrow \text{Avanzado (Advanced)} \longrightarrow \text{Mermaid}$$
   *(O haz clic en el icono **`+`** de la barra de herramientas $\rightarrow$ **Avanzado** $\rightarrow$ **Mermaid**).*
3. Borra el código de ejemplo, **copia y pega** el bloque de código Mermaid del diagrama que deseas generar y presiona **Insertar**.
4. Draw.io generará automáticamente los nodos vectoriales, atributos, tablas y líneas conectoras con sus patas de gallo (*Crow's Foot*), los cuales puedes reorganizar, cambiar de color o exportar a PNG, SVG o PDF.

---

## Sobre la Cardinalidad en ambos diagramas

> [!NOTE]
> **¿Cómo se interpreta la cardinalidad en cada diagrama?**
> 
> - **En el Diagrama Entidad-Relación (Conceptual):** Representa las relaciones a nivel de negocio (semánticas). Admite cardinalidades **1 a 1 (1:1)**, **1 a Muchos (1:N)** y **Muchos a Muchos (N:M)** directamente. Por ejemplo, un `Rol` tiene muchos `Permiso` y un `Permiso` pertenece a muchos `Rol` (N:M directa).
> - **En el Diagrama Relacional (Físico PostgreSQL):** Representa la implementación física en tablas relacionales. **Todas las relaciones N:M se descomponen obligatoriamente en tablas asociativas/puente** (`RolPermiso`, `VinculoEmpresa`, `EncuestaCategoria`, `ParticipacionEncuesta`, `DetalleRespuestaOpcion`), por lo que todas las relaciones físicas son pares de **1:N**.
> 
> **Simbología de cardinalidad Crow's Foot utilizada:**
> - `||` : Exactamente uno (obligatorio, `NOT NULL`).
> - `o|` : Cero o uno (opcional, anulable `NULL`).
> - `}|` o `|{` : Uno o muchos (obligatorio).
> - `}o` o `o{` : Cero o muchos (opcional).

---

# PARTE 1: Diagramas Entidad-Relación (Conceptuales / Negocio)

Estos diagramas muestran las entidades y sus relaciones con verbos y cardinalidades. Son los mismos de la sección 3 de [modelo de datos](12-modelo-datos.md), que es la fuente de verdad. Modelo vigente: **53 tablas**, sin áreas, sin Google, sin comisión, sin equipos ni EPP, sin personas afectadas y sin informes (recorte del 13-11-2026).

## 1.1 Acceso, empresa y catálogos

```mermaid
erDiagram
    Persona ||--o| Usuario : "registro Activo"
    Acceso ||--o{ VinculoEmpresa : "autentica"
    Acceso ||--o| StaffPlataforma : "autentica staff"
    Acceso ||--o{ AccesoProveedor : "proveedores vinculados"
    Acceso |o--o| VerificacionCorreo : "activa cuenta"
    Acceso ||--o{ RefreshToken : "sesiones refresh"
    VinculoEmpresa ||--o{ RefreshToken : "sesión empresa"
    Persona ||--o{ VinculoEmpresa : "tiene"
    Empresa ||--o{ VinculoEmpresa : "acoge"
    Empresa ||--o{ HistorialEstadoEmpresa : "audita estado"
    VinculoEmpresa ||--o{ HistorialEstadoVinculo : "audita estado"
    StaffPlataforma ||--o{ HistorialEstadoEmpresa : "registra suspensión SaaS"
    RolStaffPlataforma ||--o{ StaffPlataforma : "autoriza"
    RolStaffPlataforma ||--o{ RolStaffPlataformaPermiso : "tiene"
    Rol ||--o{ VinculoEmpresa : "define permisos de"
    Rol ||--o{ RolPermiso : "tiene"
    Permiso ||--o{ RolPermiso : "concede empresa"
    Permiso ||--o{ RolStaffPlataformaPermiso : "concede plataforma"
    StaffPlataforma ||--o{ RegistroAuditoria : "acciones plataforma"
    VinculoEmpresa ||--o{ RegistroAuditoria : "acciones en empresa"
    Rubro ||--o{ Empresa : "clasifica"
    Rubro ||--o{ CategoriaRiesgo : "agrupa"
    CategoriaRiesgo ||--o{ PreguntaExploratoria : "contiene"
    TipoRespuestaPregunta ||--o{ PreguntaExploratoria : "tipifica"
    PreguntaExploratoria ||--o{ OpcionPregunta : "ofrece"
    Peligro |o--o{ PreguntaExploratoria : "detecta"
    Peligro |o--o{ PlantillaTarea : "sugiere"
    Rubro |o--o{ PlantillaDocumento : "aplica a"
    TipoDocumentoIdentidad {}
    PlantillaCorreo {}
```

*Nota:* `TipoDocumentoIdentidad` y `PlantillaCorreo` se muestran como cajas aisladas porque son catálogos globales sin claves foráneas en la base de datos (`Persona.TipoDocumento` valida los códigos con `CHECK` y el envío de correos consulta `PlantillaCorreo` por `Codigo`).

---

## 1.2 Encuestas dinámicas

```mermaid
erDiagram
    Encuesta ||--|{ EncuestaVersion : "versiona"
    EncuestaVersion ||--|{ EncuestaCategoria : "explora"
    CategoriaRiesgo ||--o{ EncuestaCategoria : "elegida en"
    EncuestaVersion ||--o{ EncuestaSeccion : "organiza en"
    EncuestaVersion ||--|{ EncuestaPregunta : "contiene"
    EncuestaSeccion |o--o{ EncuestaPregunta : "agrupa"
    CategoriaRiesgo |o--o{ EncuestaPregunta : "clasifica"
    TipoRespuestaPregunta ||--o{ PreguntaExploratoria : "tipifica"
    TipoRespuestaPregunta ||--o{ EncuestaPregunta : "tipifica"
    PreguntaExploratoria |o--o{ EncuestaPregunta : "copiada en"
    EncuestaPregunta ||--o{ EncuestaOpcion : "ofrece"
    Encuesta ||--o{ ParticipacionEncuesta : "registra quién participó"
    VinculoEmpresa ||--o{ ParticipacionEncuesta : "participa"
    EncuestaVersion ||--o{ RespuestaEncuesta : "recibe (anónima)"
    RespuestaEncuesta ||--|{ DetalleRespuesta : "contiene"
    EncuestaPregunta ||--o{ DetalleRespuesta : "respondida en"
    EncuestaOpcion |o--o{ DetalleRespuesta : "elegida en"
    DetalleRespuesta ||--o{ DetalleRespuestaOpcion : "elige varias"
    EncuestaOpcion ||--o{ DetalleRespuestaOpcion : "elegida en"
```

---

## 1.3 Riesgos, plan de trabajo y accidentes

```mermaid
erDiagram
    Encuesta |o--o{ RiesgoEmpresa : "sugiere"
    Accidente |o--o{ RiesgoEmpresa : "revela"
    Peligro |o--o{ RiesgoEmpresa : "origina"
    RiesgoEmpresa ||--o{ EvaluacionRiesgo : "se evalúa en"
    Accidente |o--o{ EvaluacionRiesgo : "hace reevaluar"
    RiesgoEmpresa ||--o{ Control : "se controla con"
    RiesgoEmpresa |o--o{ Tarea : "genera"
    Control |o--o{ Tarea : "se implementa con"
    PlantillaTarea |o--o{ Tarea : "modela"
    PlantillaTarea |o--o{ Control : "sugiere"
    Accidente ||--o| InvestigacionAccidente : "se investiga en"
    Accidente |o--o{ Tarea : "genera medidas"
```

---

## 1.4 Documentos y notificaciones

```mermaid
erDiagram
    PlantillaDocumento |o--o{ Documento : "modela"
    Documento ||--|{ VersionDocumento : "tiene"
    VersionDocumento |o--o{ Notificacion : "avisa política"
    Tarea |o--o{ Notificacion : "avisa asignación"
    VinculoEmpresa ||--o{ Notificacion : "recibe"
```

---

## 1.5 Archivos adjuntos y logo de la empresa

```mermaid
erDiagram
    TipoArchivo ||--o{ Archivo : "clasifica"
    VinculoEmpresa |o--o{ Archivo : "sube"
    Archivo ||--o| ArchivoTarea : "se enlaza en"
    Archivo ||--o| ArchivoAccidente : "se enlaza en"
    Archivo ||--o| ArchivoDocumento : "se enlaza en"
    Archivo ||--o| ArchivoVinculo : "se enlaza en"
    Archivo ||--o| ArchivoEmpresa : "se enlaza en"
    Tarea ||--o{ ArchivoTarea : "tiene evidencia"
    Accidente ||--o{ ArchivoAccidente : "tiene evidencia"
    Documento ||--o{ ArchivoDocumento : "tiene anexos"
    VinculoEmpresa ||--o{ ArchivoVinculo : "tiene foto o documento"
    Empresa ||--o{ ArchivoEmpresa : "tiene logo"
```

---

## 1.6 Diagrama ERD Conceptual Maestro Completo

```mermaid
erDiagram
    Persona ||--o| Usuario : "registro Activo"
    Acceso ||--o{ VinculoEmpresa : "autentica"
    Acceso ||--o| StaffPlataforma : "autentica staff"
    Acceso ||--o{ AccesoProveedor : "proveedores vinculados"
    Acceso |o--o| VerificacionCorreo : "activa cuenta"
    Acceso ||--o{ RefreshToken : "sesiones refresh"
    VinculoEmpresa ||--o{ RefreshToken : "sesión empresa"
    Persona ||--o{ VinculoEmpresa : "tiene"
    Empresa ||--o{ VinculoEmpresa : "acoge"
    Empresa ||--o{ HistorialEstadoEmpresa : "audita estado"
    VinculoEmpresa ||--o{ HistorialEstadoVinculo : "audita estado"
    StaffPlataforma ||--o{ HistorialEstadoEmpresa : "registra suspensión SaaS"
    RolStaffPlataforma ||--o{ StaffPlataforma : "autoriza"
    RolStaffPlataforma ||--o{ RolStaffPlataformaPermiso : "tiene"
    Rol ||--o{ VinculoEmpresa : "define permisos de"
    Rol ||--o{ RolPermiso : "tiene"
    Permiso ||--o{ RolPermiso : "concede empresa"
    Permiso ||--o{ RolStaffPlataformaPermiso : "concede plataforma"
    StaffPlataforma ||--o{ RegistroAuditoria : "acciones plataforma"
    VinculoEmpresa ||--o{ RegistroAuditoria : "acciones en empresa"
    Rubro ||--o{ Empresa : "clasifica"
    Rubro ||--o{ CategoriaRiesgo : "agrupa"
    CategoriaRiesgo ||--o{ PreguntaExploratoria : "contiene"
    TipoRespuestaPregunta ||--o{ PreguntaExploratoria : "tipifica"
    PreguntaExploratoria ||--o{ OpcionPregunta : "ofrece"
    Peligro |o--o{ PreguntaExploratoria : "detecta"
    Peligro |o--o{ PlantillaTarea : "sugiere"
    Rubro |o--o{ PlantillaDocumento : "aplica a"
    TipoDocumentoIdentidad {}
    PlantillaCorreo {}
    Encuesta ||--|{ EncuestaVersion : "versiona"
    EncuestaVersion ||--|{ EncuestaCategoria : "explora"
    CategoriaRiesgo ||--o{ EncuestaCategoria : "elegida en"
    EncuestaVersion ||--o{ EncuestaSeccion : "organiza en"
    EncuestaVersion ||--|{ EncuestaPregunta : "contiene"
    EncuestaSeccion |o--o{ EncuestaPregunta : "agrupa"
    CategoriaRiesgo |o--o{ EncuestaPregunta : "clasifica"
    TipoRespuestaPregunta ||--o{ EncuestaPregunta : "tipifica"
    PreguntaExploratoria |o--o{ EncuestaPregunta : "copiada en"
    EncuestaPregunta ||--o{ EncuestaOpcion : "ofrece"
    Encuesta ||--o{ ParticipacionEncuesta : "registra quién participó"
    VinculoEmpresa ||--o{ ParticipacionEncuesta : "participa"
    EncuestaVersion ||--o{ RespuestaEncuesta : "recibe (anónima)"
    RespuestaEncuesta ||--|{ DetalleRespuesta : "contiene"
    EncuestaPregunta ||--o{ DetalleRespuesta : "respondida en"
    EncuestaOpcion |o--o{ DetalleRespuesta : "elegida en"
    DetalleRespuesta ||--o{ DetalleRespuestaOpcion : "elige varias"
    EncuestaOpcion ||--o{ DetalleRespuestaOpcion : "elegida en"
    Encuesta |o--o{ RiesgoEmpresa : "sugiere"
    Accidente |o--o{ RiesgoEmpresa : "revela"
    Peligro |o--o{ RiesgoEmpresa : "origina"
    RiesgoEmpresa ||--o{ EvaluacionRiesgo : "se evalúa en"
    Accidente |o--o{ EvaluacionRiesgo : "hace reevaluar"
    RiesgoEmpresa ||--o{ Control : "se controla con"
    RiesgoEmpresa |o--o{ Tarea : "genera"
    Control |o--o{ Tarea : "se implementa con"
    PlantillaTarea |o--o{ Tarea : "modela"
    PlantillaTarea |o--o{ Control : "sugiere"
    Accidente ||--o| InvestigacionAccidente : "se investiga en"
    Accidente |o--o{ Tarea : "genera medidas"
    TipoArchivo ||--o{ Archivo : "clasifica"
    VinculoEmpresa |o--o{ Archivo : "sube"
    Archivo ||--o| ArchivoTarea : "se enlaza en"
    Archivo ||--o| ArchivoAccidente : "se enlaza en"
    Archivo ||--o| ArchivoDocumento : "se enlaza en"
    Archivo ||--o| ArchivoVinculo : "se enlaza en"
    Archivo ||--o| ArchivoEmpresa : "se enlaza en"
    Tarea ||--o{ ArchivoTarea : "tiene evidencia"
    Accidente ||--o{ ArchivoAccidente : "tiene evidencia"
    Documento ||--o{ ArchivoDocumento : "tiene anexos"
    VinculoEmpresa ||--o{ ArchivoVinculo : "tiene foto o documento"
    Empresa ||--o{ ArchivoEmpresa : "tiene logo"
    PlantillaDocumento |o--o{ Documento : "modela"
    Documento ||--|{ VersionDocumento : "tiene"
    VersionDocumento |o--o{ Notificacion : "avisa política"
    Tarea |o--o{ Notificacion : "avisa asignación"
    VinculoEmpresa ||--o{ Notificacion : "recibe"
```

*Nota:* `TipoDocumentoIdentidad` y `PlantillaCorreo` aparecen sin líneas porque son catálogos globales independientes sin claves foráneas en base de datos.

---

# PARTE 2: Diagramas Relacionales (Físicos para PostgreSQL)

Estos diagramas se generan a partir del diccionario de datos de [modelo de datos](12-modelo-datos.md) §4 y muestran las **tablas con tipos de PostgreSQL**, columnas obligatorias (`NOT NULL`), claves primarias (`PK`), claves foráneas simples y compuestas (`FK`), unicidad (`UK`) y notación *Crow's Foot*. Las restricciones compuestas y los CHECK detallados están en el diccionario.

## 2.1 Dominio 1: Identidad, Multi-tenant, Acceso y RBAC (17 Tablas)

```mermaid
erDiagram
    Persona ||--o| Usuario : "PersonaId"
    Acceso ||--o{ AccesoProveedor : "AccesoId"
    Acceso |o--o| VerificacionCorreo : "AccesoId"
    Acceso ||--o{ RefreshToken : "AccesoId"
    VinculoEmpresa |o--o{ RefreshToken : "VinculoEmpresaId"
    Acceso ||--o| StaffPlataforma : "AccesoId"
    RolStaffPlataforma ||--o{ StaffPlataforma : "RolStaffPlataformaId"
    Rol ||--o{ RolPermiso : "RolId"
    Permiso ||--o{ RolPermiso : "PermisoId"
    RolStaffPlataforma ||--o{ RolStaffPlataformaPermiso : "RolStaffPlataformaId"
    Permiso ||--o{ RolStaffPlataformaPermiso : "PermisoId"
    Rubro |o--o{ Empresa : "RubroId"
    Empresa ||--o{ VinculoEmpresa : "EmpresaId"
    Persona ||--o{ VinculoEmpresa : "PersonaId"
    Acceso ||--o{ VinculoEmpresa : "AccesoId"
    Rol ||--o{ VinculoEmpresa : "RolId"
    Empresa ||--o{ HistorialEstadoVinculo : "EmpresaId"
    VinculoEmpresa ||--o{ HistorialEstadoVinculo : "EmpresaId + VinculoEmpresaId"
    VinculoEmpresa ||--o{ HistorialEstadoVinculo : "EmpresaId + RegistradoPorId"
    Empresa ||--o{ HistorialEstadoEmpresa : "EmpresaId"
    StaffPlataforma |o--o{ HistorialEstadoEmpresa : "RegistradoPorId"
    Empresa ||--o{ RegistroAuditoria : "EmpresaId"
    VinculoEmpresa |o--o{ RegistroAuditoria : "EmpresaId + VinculoEmpresaId"
    StaffPlataforma |o--o{ RegistroAuditoria : "StaffPlataformaId"

    Persona {
        uuid Id PK
        varchar_80 PrimerNombre "NOT NULL"
        varchar_80 SegundoNombre
        varchar_80 PrimerApellido "NOT NULL"
        varchar_80 SegundoApellido
        varchar_15 TipoDocumento "valores: dni, pasaporte, otro"
        varchar_80 TipoDocumentoEspecificacion "cuando TipoDocumento = otro"
        varchar_50 NumeroDocumento
        varchar_30 Telefono
        timestamptz CreadoEn "NOT NULL"
    }

    Usuario {
        uuid Id PK
        uuid PersonaId FK, UK "NOT NULL; → Persona"
        boolean Activo "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    Acceso {
        uuid Id PK
        varchar_254 Email UK "NOT NULL"
        varchar_255 PasswordHash "NULL si hay proveedor (D29) o cuenta sin activar (D30)"
        boolean Verificado "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    AccesoProveedor {
        uuid Id PK
        uuid AccesoId FK "NOT NULL; → Acceso"
        varchar_20 Proveedor "NOT NULL; microsoft"
        varchar_255 ProveedorUserId "NOT NULL; UK con Proveedor"
        timestamptz CreadoEn "NOT NULL"
    }

    VerificacionCorreo {
        uuid Id PK
        varchar_20 Proposito "NOT NULL; microsoft, activacion_cuenta"
        varchar_254 Email "NOT NULL; UK con ProveedorUserId"
        varchar_255 ProveedorUserId "NULL; solo Proposito=microsoft"
        uuid AccesoId FK "NULL; solo Proposito=activacion_cuenta; → Acceso; UK"
        varchar_64 CodigoHash "NOT NULL"
        smallint Intentos "NOT NULL"
        timestamptz ExpiraEn "NOT NULL"
        smallint EnviosEnVentana "NOT NULL"
        timestamptz VentanaEnviosExpiraEn "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    RefreshToken {
        uuid Id PK
        uuid AccesoId FK "NOT NULL; → Acceso"
        uuid VinculoEmpresaId FK "→ VinculoEmpresa"
        varchar_64 TokenHash UK "NOT NULL"
        varchar_12 TipoSesion "NOT NULL; valores: empresa, plataforma"
        timestamptz ExpiraEn "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    StaffPlataforma {
        uuid Id PK
        uuid AccesoId FK, UK "NOT NULL; → Acceso"
        smallint RolStaffPlataformaId FK "NOT NULL; → RolStaffPlataforma"
        boolean Activo "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    RolStaffPlataforma {
        smallint Id PK
        varchar_30 Codigo UK "NOT NULL; valores: admin_plataforma, soporte_plataforma"
        varchar_60 Nombre "NOT NULL"
    }

    Rol {
        smallint Id PK
        varchar_30 Codigo UK "NOT NULL; valores: admin_empresa, responsable_sst, colaborador, encuestado"
        varchar_60 Nombre "NOT NULL"
    }

    Permiso {
        uuid Id PK
        varchar_60 Codigo UK "NOT NULL"
        varchar_120 Nombre "NOT NULL"
        varchar_10 Alcance "NOT NULL; valores: empresa, plataforma"
        varchar_10 MetodoHttp "NOT NULL"
        varchar_200 RutaPatron "NOT NULL"
        boolean Activo "NOT NULL"
    }

    RolPermiso {
        smallint RolId PK, FK "→ Rol"
        uuid PermisoId PK, FK "→ Permiso"
    }

    RolStaffPlataformaPermiso {
        smallint RolStaffPlataformaId PK, FK "→ RolStaffPlataforma"
        uuid PermisoId PK, FK "→ Permiso"
    }

    Empresa {
        uuid Id PK
        varchar_200 RazonSocial "NOT NULL"
        char_14 RTN UK "NOT NULL"
        varchar_300 Direccion
        varchar_150 ActividadEconomica
        smallint RubroId FK "→ Rubro"
        integer TrabajadoresPermanentes
        date FechaInicioOperaciones
        varchar_12 Estado "NOT NULL; valores: activa, suspendida, inactiva"
        char_7 ColorMarca "nulo = tema de Norvia (D31)"
        timestamptz CreadaEn "NOT NULL"
    }

    VinculoEmpresa {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid PersonaId FK "NOT NULL; → Persona"
        uuid AccesoId FK "NOT NULL; → Acceso"
        smallint RolId FK "NOT NULL; → Rol"
        varchar_12 Estado "NOT NULL; valores: activo, suspendido, baja"
        timestamptz CreadoEn "NOT NULL"
    }

    HistorialEstadoVinculo {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid VinculoEmpresaId FK "NOT NULL; FK comp → VinculoEmpresa"
        varchar_12 EstadoAnterior
        varchar_12 EstadoNuevo "NOT NULL"
        varchar_30 MotivoCodigo "NOT NULL; valores: decision_admin, baja_laboral, falta_pago_empresa, otro"
        text MotivoDetalle
        uuid RegistradoPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz RegistradoEn "NOT NULL"
    }

    HistorialEstadoEmpresa {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        varchar_12 EstadoAnterior
        varchar_12 EstadoNuevo "NOT NULL"
        varchar_30 MotivoCodigo "NOT NULL; valores: falta_pago_plataforma, reactivacion, otro"
        text MotivoDetalle
        uuid RegistradoPorId FK "→ StaffPlataforma"
        timestamptz RegistradoEn "NOT NULL"
    }

    RegistroAuditoria {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid VinculoEmpresaId FK "FK comp → VinculoEmpresa"
        uuid StaffPlataformaId FK "→ StaffPlataforma"
        varchar_50 Accion "NOT NULL"
        varchar_60 Entidad "NOT NULL"
        uuid EntidadId "NOT NULL"
        timestamptz Fecha "NOT NULL"
        jsonb Detalle
    }
```

---

## 2.2 Dominio 2: Catálogos Globales de Seguridad y Salud (SST) y Sistema (11 Tablas)

```mermaid
erDiagram
    Rubro ||--o{ CategoriaRiesgo : "RubroId"
    CategoriaRiesgo ||--o{ PreguntaExploratoria : "CategoriaRiesgoId"
    TipoRespuestaPregunta ||--o{ PreguntaExploratoria : "TipoRespuestaPreguntaId"
    Peligro |o--o{ PreguntaExploratoria : "PeligroId"
    PreguntaExploratoria ||--o{ OpcionPregunta : "PreguntaExploratoriaId"
    Peligro |o--o{ PlantillaTarea : "PeligroId"
    Rubro |o--o{ PlantillaDocumento : "RubroId"

    Rubro {
        smallint Id PK
        varchar_30 Codigo UK "NOT NULL; valores: oficina, comercio, maquila_fabrica, construccion"
        varchar_80 Nombre UK "NOT NULL"
        boolean Activo "NOT NULL"
    }

    CategoriaRiesgo {
        uuid Id PK
        smallint RubroId FK "NOT NULL; → Rubro"
        varchar_100 Nombre "NOT NULL"
        text Descripcion
        boolean Activa "NOT NULL"
    }

    Peligro {
        uuid Id PK
        varchar_20 Codigo UK "NOT NULL"
        varchar_150 Nombre "NOT NULL"
        text Descripcion
        varchar_15 Clasificacion "NOT NULL; valores: fisico, mecanico, electrico, quimico, biologico, ergonomico, psicosocial, locativo, otro"
        boolean Activo "NOT NULL"
    }

    PreguntaExploratoria {
        uuid Id PK
        uuid CategoriaRiesgoId FK "NOT NULL; → CategoriaRiesgo"
        varchar_500 Texto "NOT NULL"
        uuid TipoRespuestaPreguntaId FK "NOT NULL; → TipoRespuestaPregunta"
        boolean Obligatoria "NOT NULL"
        smallint Orden "NOT NULL"
        uuid PeligroId FK "→ Peligro"
        boolean Activa "NOT NULL"
    }

    OpcionPregunta {
        uuid Id PK
        uuid PreguntaExploratoriaId FK "NOT NULL; → PreguntaExploratoria"
        varchar_200 Texto "NOT NULL"
        smallint Orden "NOT NULL"
        boolean IndicaExposicion "NOT NULL"
    }

    PlantillaTarea {
        uuid Id PK
        uuid PeligroId FK "→ Peligro"
        varchar_15 TipoControl
        varchar_200 Titulo "NOT NULL"
        text Descripcion
        smallint PrioridadSugerida "NOT NULL"
        boolean RequiereEvidencia "NOT NULL"
        boolean Activa "NOT NULL"
    }

    PlantillaDocumento {
        uuid Id PK
        varchar_30 Codigo UK "NOT NULL"
        varchar_200 Titulo "NOT NULL"
        varchar_15 TipoDocumento "NOT NULL; valores: politica, procedimiento"
        smallint RubroId FK "→ Rubro"
        text Contenido "NOT NULL"
        boolean Activa "NOT NULL"
    }

    TipoArchivo {
        uuid Id PK
        varchar_50 Codigo UK "NOT NULL"
        varchar_100 Nombre "NOT NULL"
        varchar_15 Recurso "NOT NULL; valores: tarea, accidente, documento, vinculo, empresa"
        text_array TiposContenido "NOT NULL; lista blanca de MIME"
        integer TamanoMaximoMb "NOT NULL"
        integer MaximoPorRecurso "nulo = sin límite"
        boolean Activo "NOT NULL"
    }

    TipoDocumentoIdentidad {
        uuid Id PK
        varchar_15 Codigo UK "NOT NULL; valores: dni, pasaporte, otro"
        varchar_80 Nombre "NOT NULL"
    }

    TipoRespuestaPregunta {
        uuid Id PK
        varchar_40 Codigo UK "NOT NULL; valores: respuesta_breve, seleccion_unica, seleccion_multiple"
        varchar_80 Nombre "NOT NULL"
        varchar_300 InstruccionUi "NOT NULL"
        boolean RequiereOpciones "NOT NULL"
        smallint MaxCaracteresRespuesta "500 en respuesta_breve"
        boolean Activo "NOT NULL"
    }

    PlantillaCorreo {
        smallint Id PK
        varchar_40 Codigo UK "NOT NULL"
        varchar_80 Nombre "NOT NULL"
        varchar_300 Descripcion "NOT NULL"
        varchar_200 Asunto "NOT NULL"
        text CuerpoHtml "NOT NULL"
        boolean Activo "NOT NULL"
    }
```

---

## 2.3 Dominio 3: Encuestas Dinámicas y Matriz de Riesgos (13 Tablas)

```mermaid
erDiagram
    Empresa ||--o{ Encuesta : "EmpresaId"
    VinculoEmpresa ||--o{ Encuesta : "EmpresaId + CreadaPorId"
    Empresa ||--o{ EncuestaVersion : "EmpresaId"
    Encuesta ||--o{ EncuestaVersion : "EmpresaId + EncuestaId"
    VinculoEmpresa ||--o{ EncuestaVersion : "EmpresaId + CreadaPorId"
    EncuestaVersion ||--o{ EncuestaCategoria : "EmpresaId + EncuestaVersionId"
    CategoriaRiesgo ||--o{ EncuestaCategoria : "CategoriaRiesgoId"
    Empresa ||--o{ EncuestaCategoria : "EmpresaId"
    Empresa ||--o{ EncuestaSeccion : "EmpresaId"
    EncuestaVersion ||--o{ EncuestaSeccion : "EmpresaId + EncuestaVersionId"
    Empresa ||--o{ EncuestaPregunta : "EmpresaId"
    EncuestaVersion ||--o{ EncuestaPregunta : "EmpresaId + EncuestaVersionId"
    EncuestaSeccion |o--o{ EncuestaPregunta : "EncuestaSeccionId"
    CategoriaRiesgo |o--o{ EncuestaPregunta : "CategoriaRiesgoId"
    TipoRespuestaPregunta ||--o{ EncuestaPregunta : "TipoRespuestaPreguntaId"
    PreguntaExploratoria |o--o{ EncuestaPregunta : "PreguntaExploratoriaId"
    Peligro |o--o{ EncuestaPregunta : "PeligroId"
    Empresa ||--o{ EncuestaOpcion : "EmpresaId"
    EncuestaPregunta ||--o{ EncuestaOpcion : "EmpresaId + EncuestaPreguntaId"
    Encuesta ||--o{ ParticipacionEncuesta : "EmpresaId + EncuestaId"
    VinculoEmpresa ||--o{ ParticipacionEncuesta : "EmpresaId + VinculoEmpresaId"
    Empresa ||--o{ ParticipacionEncuesta : "EmpresaId"
    Empresa ||--o{ RespuestaEncuesta : "EmpresaId"
    EncuestaVersion ||--o{ RespuestaEncuesta : "EmpresaId + EncuestaVersionId"
    RespuestaEncuesta ||--o{ DetalleRespuesta : "EmpresaId + RespuestaEncuestaId"
    EncuestaPregunta ||--o{ DetalleRespuesta : "EmpresaId + EncuestaPreguntaId"
    Empresa ||--o{ DetalleRespuesta : "EmpresaId"
    Empresa ||--o{ DetalleRespuestaOpcion : "EmpresaId"
    Empresa ||--o{ RiesgoEmpresa : "EmpresaId"
    Peligro |o--o{ RiesgoEmpresa : "PeligroId"
    Encuesta |o--o{ RiesgoEmpresa : "EmpresaId + EncuestaId"
    Accidente |o--o{ RiesgoEmpresa : "EmpresaId + AccidenteId"
    VinculoEmpresa |o--o{ RiesgoEmpresa : "EmpresaId + RevisadoPorId"
    Empresa ||--o{ EvaluacionRiesgo : "EmpresaId"
    RiesgoEmpresa ||--o{ EvaluacionRiesgo : "EmpresaId + RiesgoEmpresaId"
    VinculoEmpresa ||--o{ EvaluacionRiesgo : "EmpresaId + EvaluadoPorId"
    Accidente |o--o{ EvaluacionRiesgo : "EmpresaId + AccidenteId"
    Empresa ||--o{ Control : "EmpresaId"
    RiesgoEmpresa ||--o{ Control : "EmpresaId + RiesgoEmpresaId"
    EncuestaOpcion |o--o{ DetalleRespuesta : "EncuestaPreguntaId + EncuestaOpcionId"
    DetalleRespuesta ||--o{ DetalleRespuestaOpcion : "EmpresaId + RespuestaEncuestaId + EncuestaPreguntaId"
    EncuestaOpcion ||--o{ DetalleRespuestaOpcion : "EncuestaPreguntaId + EncuestaOpcionId"

    Encuesta {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        varchar_200 Titulo "NOT NULL"
        varchar_10 Estado "NOT NULL; valores: borrador, publicada, cerrada"
        uuid CreadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadaEn "NOT NULL"
        timestamptz CerradaEn
    }

    EncuestaVersion {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaId FK "NOT NULL; FK comp → Encuesta"
        integer NumeroVersion "NOT NULL"
        text Instrucciones
        varchar_12 Estado "NOT NULL; valores: borrador, publicada, reemplazada"
        uuid CreadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadaEn "NOT NULL"
        timestamptz PublicadaEn
    }

    EncuestaCategoria {
        uuid EncuestaVersionId PK, FK "FK comp → EncuestaVersion"
        uuid CategoriaRiesgoId PK, FK "→ CategoriaRiesgo"
        uuid EmpresaId FK "NOT NULL; → Empresa"
    }

    EncuestaSeccion {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaVersionId FK "NOT NULL; FK comp → EncuestaVersion"
        varchar_200 Titulo "NOT NULL"
        smallint Orden "NOT NULL"
    }

    EncuestaPregunta {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaVersionId FK "NOT NULL; FK comp → EncuestaVersion"
        uuid EncuestaSeccionId FK "→ EncuestaSeccion"
        uuid CategoriaRiesgoId FK "→ CategoriaRiesgo"
        uuid PreguntaExploratoriaId FK "→ PreguntaExploratoria"
        varchar_500 Texto "NOT NULL"
        uuid TipoRespuestaPreguntaId FK "NOT NULL; → TipoRespuestaPregunta"
        boolean Obligatoria "NOT NULL"
        uuid PeligroId FK "→ Peligro"
        smallint Orden "NOT NULL"
    }

    EncuestaOpcion {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaPreguntaId FK "NOT NULL; FK comp → EncuestaPregunta"
        varchar_200 Texto "NOT NULL"
        smallint Orden "NOT NULL"
        boolean IndicaExposicion "NOT NULL"
    }

    ParticipacionEncuesta {
        uuid EncuestaId PK, FK "FK comp → Encuesta"
        uuid VinculoEmpresaId PK, FK "FK comp → VinculoEmpresa"
        uuid EmpresaId FK "NOT NULL; → Empresa"
        timestamptz ParticipoEn "NOT NULL"
    }

    RespuestaEncuesta {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaVersionId FK "NOT NULL; FK comp → EncuestaVersion"
        date FechaRespuesta "NOT NULL"
    }

    DetalleRespuesta {
        uuid RespuestaEncuestaId PK, FK "FK comp → RespuestaEncuesta"
        uuid EncuestaPreguntaId PK, FK "FK comp → EncuestaPregunta"
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaOpcionId FK "FK comp → EncuestaOpcion"
        text TextoLibre
    }

    DetalleRespuestaOpcion {
        uuid RespuestaEncuestaId PK, FK "FK comp → DetalleRespuesta"
        uuid EncuestaPreguntaId PK, FK "FK comp → DetalleRespuesta / EncuestaOpcion"
        uuid EncuestaOpcionId PK, FK "FK comp → EncuestaOpcion"
        uuid EmpresaId FK "NOT NULL; → Empresa"
    }

    RiesgoEmpresa {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid PeligroId FK "→ Peligro"
        varchar_300 DescripcionPeligro
        varchar_200 Actividad
        varchar_12 Estado "NOT NULL; valores: sugerido, confirmado, descartado"
        uuid EncuestaId FK "FK comp → Encuesta"
        uuid AccidenteId FK "FK comp → Accidente"
        timestamptz CreadoEn "NOT NULL"
        uuid RevisadoPorId FK "FK comp → VinculoEmpresa"
        timestamptz RevisadoEn
    }

    EvaluacionRiesgo {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid RiesgoEmpresaId FK "NOT NULL; FK comp → RiesgoEmpresa"
        varchar_10 Tipo "NOT NULL; valores: inicial, residual"
        smallint Probabilidad "NOT NULL"
        smallint Severidad "NOT NULL"
        uuid EvaluadoPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz EvaluadoEn "NOT NULL"
        uuid AccidenteId FK "FK comp → Accidente; solo si Tipo = inicial"
    }

    Control {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid RiesgoEmpresaId FK "NOT NULL; FK comp → RiesgoEmpresa"
        uuid PlantillaTareaId FK "NULL; → PlantillaTarea"
        varchar_15 Tipo "NOT NULL; valores: eliminacion, sustitucion, ingenieria, administrativo, epp"
        text Descripcion "NOT NULL"
        varchar_12 Estado "NOT NULL; valores: propuesto, implementado"
        timestamptz CreadoEn "NOT NULL"
    }
```

---

## 2.4 Dominio 4: Plan de Trabajo, Archivos, Accidentes, Documentos y Notificaciones (12 Tablas)

```mermaid
erDiagram
    Empresa ||--o{ Tarea : "EmpresaId"
    VinculoEmpresa |o--o{ Tarea : "EmpresaId + ResponsableId"
    PlantillaTarea |o--o{ Tarea : "PlantillaTareaId"
    PlantillaTarea |o--o{ Control : "PlantillaTareaId"
    RiesgoEmpresa |o--o{ Tarea : "EmpresaId + RiesgoEmpresaId"
    Accidente |o--o{ Tarea : "EmpresaId + AccidenteId"
    VinculoEmpresa ||--o{ Tarea : "EmpresaId + CreadaPorId"
    Empresa ||--o{ Archivo : "EmpresaId"
    TipoArchivo ||--o{ Archivo : "TipoArchivoId"
    VinculoEmpresa |o--o{ Archivo : "EmpresaId + SubidoPorId"
    Archivo ||--o| ArchivoTarea : "EmpresaId + ArchivoId"
    Tarea ||--o{ ArchivoTarea : "EmpresaId + TareaId"
    Archivo ||--o| ArchivoAccidente : "EmpresaId + ArchivoId"
    Accidente ||--o{ ArchivoAccidente : "EmpresaId + AccidenteId"
    Archivo ||--o| ArchivoDocumento : "EmpresaId + ArchivoId"
    Documento ||--o{ ArchivoDocumento : "EmpresaId + DocumentoId"
    Archivo ||--o| ArchivoVinculo : "EmpresaId + ArchivoId"
    VinculoEmpresa ||--o{ ArchivoVinculo : "EmpresaId + VinculoEmpresaId"
    Archivo ||--o| ArchivoEmpresa : "EmpresaId + ArchivoId"
    Empresa ||--o{ ArchivoEmpresa : "EmpresaId"
    Empresa ||--o{ Accidente : "EmpresaId"
    VinculoEmpresa |o--o{ Accidente : "EmpresaId + DescartadoPorId"
    Empresa ||--o{ InvestigacionAccidente : "EmpresaId"
    Accidente ||--o| InvestigacionAccidente : "EmpresaId + AccidenteId"
    VinculoEmpresa ||--o{ InvestigacionAccidente : "EmpresaId + InvestigadaPorId"
    Empresa ||--o{ Documento : "EmpresaId"
    PlantillaDocumento |o--o{ Documento : "PlantillaDocumentoId"
    VinculoEmpresa ||--o{ Documento : "EmpresaId + CreadoPorId"
    Empresa ||--o{ VersionDocumento : "EmpresaId"
    Documento ||--o{ VersionDocumento : "EmpresaId + DocumentoId"
    VinculoEmpresa ||--o{ VersionDocumento : "EmpresaId + CreadaPorId"
    VinculoEmpresa |o--o{ VersionDocumento : "EmpresaId + AprobadaPorId"
    Empresa ||--o{ Notificacion : "EmpresaId"
    VinculoEmpresa ||--o{ Notificacion : "EmpresaId + DestinatarioId"
    VersionDocumento |o--o{ Notificacion : "EmpresaId + VersionDocumentoId"
    Tarea |o--o{ Notificacion : "EmpresaId + TareaId"
    Control |o--o{ Tarea : "RiesgoEmpresaId + ControlId"

    Tarea {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        varchar_200 Titulo "NOT NULL"
        text Descripcion
        varchar_12 Estado "NOT NULL; valores: pendiente, en_progreso, completada, cancelada"
        smallint Prioridad "NOT NULL"
        uuid ResponsableId FK "FK comp → VinculoEmpresa"
        date FechaLimite
        boolean RequiereEvidencia "NOT NULL"
        uuid PlantillaTareaId FK "→ PlantillaTarea"
        uuid RiesgoEmpresaId FK "FK comp → RiesgoEmpresa"
        uuid ControlId FK "FK comp → Control"
        uuid AccidenteId FK "FK comp → Accidente"
        uuid CreadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadaEn "NOT NULL"
        timestamptz CompletadaEn
    }

    Archivo {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid TipoArchivoId FK "NOT NULL; → TipoArchivo"
        varchar_500 ClaveObjeto "NOT NULL; la genera el servidor"
        varchar_260 NombreOriginal "NOT NULL"
        varchar_100 TipoContenido "NOT NULL"
        bigint TamanoBytes "NOT NULL"
        varchar_64 HashSha256 "NOT NULL"
        uuid SubidoPorId FK "FK comp → VinculoEmpresa (nulo en evidencias anónimas)"
        timestamptz FechaSubida "NOT NULL"
        boolean Activo "NOT NULL"
    }

    ArchivoTarea {
        uuid EmpresaId PK "NOT NULL; → Empresa"
        uuid TareaId PK, FK "FK comp → Tarea"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    ArchivoAccidente {
        uuid EmpresaId PK "NOT NULL; → Empresa"
        uuid AccidenteId PK, FK "FK comp → Accidente"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    ArchivoDocumento {
        uuid EmpresaId PK "NOT NULL; → Empresa"
        uuid DocumentoId PK, FK "FK comp → Documento"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    ArchivoVinculo {
        uuid EmpresaId PK "NOT NULL; → Empresa"
        uuid VinculoEmpresaId PK, FK "FK comp → VinculoEmpresa"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    ArchivoEmpresa {
        uuid EmpresaId PK, FK "NOT NULL; → Empresa (el recurso)"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    Accidente {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        varchar_25 Tipo "NOT NULL; valores: accidente, incidente, enfermedad_profesional, condicion_insegura"
        varchar_15 EstadoEnfermedad "valores: sospechosa, diagnosticada"
        boolean EsGrave "NOT NULL"
        timestamptz FechaHoraEvento "NOT NULL"
        varchar_200 Lugar
        text Descripcion "NOT NULL"
        timestamptz RegistradoEn "NOT NULL"
        varchar_16 Estado "NOT NULL; valores: abierto, en_investigacion, cerrado, descartado"
        timestamptz CerradoEn
        uuid DescartadoPorId FK "FK comp → VinculoEmpresa"
        text MotivoDescarte
        timestamptz DescartadoEn
    }

    InvestigacionAccidente {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid AccidenteId FK, UK "NOT NULL; FK comp → Accidente"
        text CausasInmediatas "NOT NULL"
        text CausasBasicas "NOT NULL"
        text Conclusiones
        uuid InvestigadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        date FechaInvestigacion "NOT NULL"
    }

    Documento {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid PlantillaDocumentoId FK "→ PlantillaDocumento"
        varchar_200 Titulo "NOT NULL"
        varchar_15 TipoDocumento "NOT NULL; valores: politica, procedimiento"
        uuid CreadoPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadoEn "NOT NULL"
    }

    VersionDocumento {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid DocumentoId FK "NOT NULL; FK comp → Documento"
        integer NumeroVersion "NOT NULL"
        text Contenido "NOT NULL"
        varchar_11 Estado "NOT NULL; valores: borrador, vigente, reemplazada"
        uuid CreadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadaEn "NOT NULL"
        uuid AprobadaPorId FK "FK comp → VinculoEmpresa"
        timestamptz AprobadaEn
    }

    Notificacion {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid DestinatarioId FK "NOT NULL; FK comp → VinculoEmpresa"
        varchar_20 Tipo "NOT NULL; valores: politica_publicada, tarea_asignada"
        varchar_200 Titulo "NOT NULL"
        text Mensaje "NOT NULL"
        uuid VersionDocumentoId FK "FK comp → VersionDocumento"
        uuid TareaId FK "FK comp → Tarea"
        timestamptz CreadaEn "NOT NULL"
        timestamptz LeidaEn
        varchar_10 CorreoEstado "NOT NULL; valores: pendiente, en_proceso, enviado, fallido"
        smallint CorreoIntentos "NOT NULL"
        timestamptz CorreoProximoIntentoEn
        timestamptz CorreoEnviadoEn
        text CorreoUltimoError
    }
```

---

## 2.5 Diagrama Relacional Físico Maestro Completo (53 Tablas)

*(Copia el bloque siguiente si deseas importar las 53 tablas de Norvia con todas sus relaciones foráneas en un solo lienzo de draw.io).*

```mermaid
erDiagram
    Persona ||--o| Usuario : "PersonaId"
    Acceso ||--o{ AccesoProveedor : "AccesoId"
    Acceso |o--o| VerificacionCorreo : "AccesoId"
    Acceso ||--o{ RefreshToken : "AccesoId"
    VinculoEmpresa |o--o{ RefreshToken : "VinculoEmpresaId"
    Acceso ||--o| StaffPlataforma : "AccesoId"
    RolStaffPlataforma ||--o{ StaffPlataforma : "RolStaffPlataformaId"
    Rol ||--o{ RolPermiso : "RolId"
    Permiso ||--o{ RolPermiso : "PermisoId"
    RolStaffPlataforma ||--o{ RolStaffPlataformaPermiso : "RolStaffPlataformaId"
    Permiso ||--o{ RolStaffPlataformaPermiso : "PermisoId"
    Rubro |o--o{ Empresa : "RubroId"
    Empresa ||--o{ VinculoEmpresa : "EmpresaId"
    Persona ||--o{ VinculoEmpresa : "PersonaId"
    Acceso ||--o{ VinculoEmpresa : "AccesoId"
    Rol ||--o{ VinculoEmpresa : "RolId"
    Empresa ||--o{ HistorialEstadoVinculo : "EmpresaId"
    VinculoEmpresa ||--o{ HistorialEstadoVinculo : "EmpresaId + VinculoEmpresaId"
    VinculoEmpresa ||--o{ HistorialEstadoVinculo : "EmpresaId + RegistradoPorId"
    Empresa ||--o{ HistorialEstadoEmpresa : "EmpresaId"
    StaffPlataforma |o--o{ HistorialEstadoEmpresa : "RegistradoPorId"
    Empresa ||--o{ RegistroAuditoria : "EmpresaId"
    VinculoEmpresa |o--o{ RegistroAuditoria : "EmpresaId + VinculoEmpresaId"
    StaffPlataforma |o--o{ RegistroAuditoria : "StaffPlataformaId"
    Rubro ||--o{ CategoriaRiesgo : "RubroId"
    CategoriaRiesgo ||--o{ PreguntaExploratoria : "CategoriaRiesgoId"
    TipoRespuestaPregunta ||--o{ PreguntaExploratoria : "TipoRespuestaPreguntaId"
    Peligro |o--o{ PreguntaExploratoria : "PeligroId"
    PreguntaExploratoria ||--o{ OpcionPregunta : "PreguntaExploratoriaId"
    Peligro |o--o{ PlantillaTarea : "PeligroId"
    Rubro |o--o{ PlantillaDocumento : "RubroId"
    Empresa ||--o{ Encuesta : "EmpresaId"
    VinculoEmpresa ||--o{ Encuesta : "EmpresaId + CreadaPorId"
    Empresa ||--o{ EncuestaVersion : "EmpresaId"
    Encuesta ||--o{ EncuestaVersion : "EmpresaId + EncuestaId"
    VinculoEmpresa ||--o{ EncuestaVersion : "EmpresaId + CreadaPorId"
    EncuestaVersion ||--o{ EncuestaCategoria : "EmpresaId + EncuestaVersionId"
    CategoriaRiesgo ||--o{ EncuestaCategoria : "CategoriaRiesgoId"
    Empresa ||--o{ EncuestaCategoria : "EmpresaId"
    Empresa ||--o{ EncuestaSeccion : "EmpresaId"
    EncuestaVersion ||--o{ EncuestaSeccion : "EmpresaId + EncuestaVersionId"
    Empresa ||--o{ EncuestaPregunta : "EmpresaId"
    EncuestaVersion ||--o{ EncuestaPregunta : "EmpresaId + EncuestaVersionId"
    EncuestaSeccion |o--o{ EncuestaPregunta : "EncuestaSeccionId"
    CategoriaRiesgo |o--o{ EncuestaPregunta : "CategoriaRiesgoId"
    TipoRespuestaPregunta ||--o{ EncuestaPregunta : "TipoRespuestaPreguntaId"
    PreguntaExploratoria |o--o{ EncuestaPregunta : "PreguntaExploratoriaId"
    Peligro |o--o{ EncuestaPregunta : "PeligroId"
    Empresa ||--o{ EncuestaOpcion : "EmpresaId"
    EncuestaPregunta ||--o{ EncuestaOpcion : "EmpresaId + EncuestaPreguntaId"
    Encuesta ||--o{ ParticipacionEncuesta : "EmpresaId + EncuestaId"
    VinculoEmpresa ||--o{ ParticipacionEncuesta : "EmpresaId + VinculoEmpresaId"
    Empresa ||--o{ ParticipacionEncuesta : "EmpresaId"
    Empresa ||--o{ RespuestaEncuesta : "EmpresaId"
    EncuestaVersion ||--o{ RespuestaEncuesta : "EmpresaId + EncuestaVersionId"
    RespuestaEncuesta ||--o{ DetalleRespuesta : "EmpresaId + RespuestaEncuestaId"
    EncuestaPregunta ||--o{ DetalleRespuesta : "EmpresaId + EncuestaPreguntaId"
    Empresa ||--o{ DetalleRespuesta : "EmpresaId"
    Empresa ||--o{ DetalleRespuestaOpcion : "EmpresaId"
    Empresa ||--o{ RiesgoEmpresa : "EmpresaId"
    Peligro |o--o{ RiesgoEmpresa : "PeligroId"
    Encuesta |o--o{ RiesgoEmpresa : "EmpresaId + EncuestaId"
    Accidente |o--o{ RiesgoEmpresa : "EmpresaId + AccidenteId"
    VinculoEmpresa |o--o{ RiesgoEmpresa : "EmpresaId + RevisadoPorId"
    Empresa ||--o{ EvaluacionRiesgo : "EmpresaId"
    RiesgoEmpresa ||--o{ EvaluacionRiesgo : "EmpresaId + RiesgoEmpresaId"
    VinculoEmpresa ||--o{ EvaluacionRiesgo : "EmpresaId + EvaluadoPorId"
    Accidente |o--o{ EvaluacionRiesgo : "EmpresaId + AccidenteId"
    Empresa ||--o{ Control : "EmpresaId"
    RiesgoEmpresa ||--o{ Control : "EmpresaId + RiesgoEmpresaId"
    Empresa ||--o{ Tarea : "EmpresaId"
    VinculoEmpresa |o--o{ Tarea : "EmpresaId + ResponsableId"
    PlantillaTarea |o--o{ Tarea : "PlantillaTareaId"
    PlantillaTarea |o--o{ Control : "PlantillaTareaId"
    RiesgoEmpresa |o--o{ Tarea : "EmpresaId + RiesgoEmpresaId"
    Accidente |o--o{ Tarea : "EmpresaId + AccidenteId"
    VinculoEmpresa ||--o{ Tarea : "EmpresaId + CreadaPorId"
    Empresa ||--o{ Archivo : "EmpresaId"
    TipoArchivo ||--o{ Archivo : "TipoArchivoId"
    VinculoEmpresa |o--o{ Archivo : "EmpresaId + SubidoPorId"
    Archivo ||--o| ArchivoTarea : "EmpresaId + ArchivoId"
    Tarea ||--o{ ArchivoTarea : "EmpresaId + TareaId"
    Archivo ||--o| ArchivoAccidente : "EmpresaId + ArchivoId"
    Accidente ||--o{ ArchivoAccidente : "EmpresaId + AccidenteId"
    Archivo ||--o| ArchivoDocumento : "EmpresaId + ArchivoId"
    Documento ||--o{ ArchivoDocumento : "EmpresaId + DocumentoId"
    Archivo ||--o| ArchivoVinculo : "EmpresaId + ArchivoId"
    VinculoEmpresa ||--o{ ArchivoVinculo : "EmpresaId + VinculoEmpresaId"
    Archivo ||--o| ArchivoEmpresa : "EmpresaId + ArchivoId"
    Empresa ||--o{ ArchivoEmpresa : "EmpresaId"
    Empresa ||--o{ Accidente : "EmpresaId"
    VinculoEmpresa |o--o{ Accidente : "EmpresaId + DescartadoPorId"
    Empresa ||--o{ InvestigacionAccidente : "EmpresaId"
    Accidente ||--o| InvestigacionAccidente : "EmpresaId + AccidenteId"
    VinculoEmpresa ||--o{ InvestigacionAccidente : "EmpresaId + InvestigadaPorId"
    Empresa ||--o{ Documento : "EmpresaId"
    PlantillaDocumento |o--o{ Documento : "PlantillaDocumentoId"
    VinculoEmpresa ||--o{ Documento : "EmpresaId + CreadoPorId"
    Empresa ||--o{ VersionDocumento : "EmpresaId"
    Documento ||--o{ VersionDocumento : "EmpresaId + DocumentoId"
    VinculoEmpresa ||--o{ VersionDocumento : "EmpresaId + CreadaPorId"
    VinculoEmpresa |o--o{ VersionDocumento : "EmpresaId + AprobadaPorId"
    Empresa ||--o{ Notificacion : "EmpresaId"
    VinculoEmpresa ||--o{ Notificacion : "EmpresaId + DestinatarioId"
    VersionDocumento |o--o{ Notificacion : "EmpresaId + VersionDocumentoId"
    Tarea |o--o{ Notificacion : "EmpresaId + TareaId"
    EncuestaOpcion |o--o{ DetalleRespuesta : "EncuestaPreguntaId + EncuestaOpcionId"
    DetalleRespuesta ||--o{ DetalleRespuestaOpcion : "EmpresaId + RespuestaEncuestaId + EncuestaPreguntaId"
    EncuestaOpcion ||--o{ DetalleRespuestaOpcion : "EncuestaPreguntaId + EncuestaOpcionId"
    Control |o--o{ Tarea : "RiesgoEmpresaId + ControlId"

    Persona {
        uuid Id PK
        varchar_80 PrimerNombre "NOT NULL"
        varchar_80 SegundoNombre
        varchar_80 PrimerApellido "NOT NULL"
        varchar_80 SegundoApellido
        varchar_15 TipoDocumento "valores: dni, pasaporte, otro"
        varchar_80 TipoDocumentoEspecificacion "cuando TipoDocumento = otro"
        varchar_50 NumeroDocumento
        varchar_30 Telefono
        timestamptz CreadoEn "NOT NULL"
    }

    Usuario {
        uuid Id PK
        uuid PersonaId FK, UK "NOT NULL; → Persona"
        boolean Activo "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    Acceso {
        uuid Id PK
        varchar_254 Email UK "NOT NULL"
        varchar_255 PasswordHash "NULL si hay proveedor (D29) o cuenta sin activar (D30)"
        boolean Verificado "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    AccesoProveedor {
        uuid Id PK
        uuid AccesoId FK "NOT NULL; → Acceso"
        varchar_20 Proveedor "NOT NULL; microsoft"
        varchar_255 ProveedorUserId "NOT NULL; UK con Proveedor"
        timestamptz CreadoEn "NOT NULL"
    }

    VerificacionCorreo {
        uuid Id PK
        varchar_20 Proposito "NOT NULL; microsoft, activacion_cuenta"
        varchar_254 Email "NOT NULL; UK con ProveedorUserId"
        varchar_255 ProveedorUserId "NULL; solo Proposito=microsoft"
        uuid AccesoId FK "NULL; solo Proposito=activacion_cuenta; → Acceso; UK"
        varchar_64 CodigoHash "NOT NULL"
        smallint Intentos "NOT NULL"
        timestamptz ExpiraEn "NOT NULL"
        smallint EnviosEnVentana "NOT NULL"
        timestamptz VentanaEnviosExpiraEn "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    RefreshToken {
        uuid Id PK
        uuid AccesoId FK "NOT NULL; → Acceso"
        uuid VinculoEmpresaId FK "→ VinculoEmpresa"
        varchar_64 TokenHash UK "NOT NULL"
        varchar_12 TipoSesion "NOT NULL; valores: empresa, plataforma"
        timestamptz ExpiraEn "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    StaffPlataforma {
        uuid Id PK
        uuid AccesoId FK, UK "NOT NULL; → Acceso"
        smallint RolStaffPlataformaId FK "NOT NULL; → RolStaffPlataforma"
        boolean Activo "NOT NULL"
        timestamptz CreadoEn "NOT NULL"
    }

    RolStaffPlataforma {
        smallint Id PK
        varchar_30 Codigo UK "NOT NULL; valores: admin_plataforma, soporte_plataforma"
        varchar_60 Nombre "NOT NULL"
    }

    Rol {
        smallint Id PK
        varchar_30 Codigo UK "NOT NULL; valores: admin_empresa, responsable_sst, colaborador, encuestado"
        varchar_60 Nombre "NOT NULL"
    }

    Permiso {
        uuid Id PK
        varchar_60 Codigo UK "NOT NULL"
        varchar_120 Nombre "NOT NULL"
        varchar_10 Alcance "NOT NULL; valores: empresa, plataforma"
        varchar_10 MetodoHttp "NOT NULL"
        varchar_200 RutaPatron "NOT NULL"
        boolean Activo "NOT NULL"
    }

    RolPermiso {
        smallint RolId PK, FK "→ Rol"
        uuid PermisoId PK, FK "→ Permiso"
    }

    RolStaffPlataformaPermiso {
        smallint RolStaffPlataformaId PK, FK "→ RolStaffPlataforma"
        uuid PermisoId PK, FK "→ Permiso"
    }

    Empresa {
        uuid Id PK
        varchar_200 RazonSocial "NOT NULL"
        char_14 RTN UK "NOT NULL"
        varchar_300 Direccion
        varchar_150 ActividadEconomica
        smallint RubroId FK "→ Rubro"
        integer TrabajadoresPermanentes
        date FechaInicioOperaciones
        varchar_12 Estado "NOT NULL; valores: activa, suspendida, inactiva"
        char_7 ColorMarca "nulo = tema de Norvia (D31)"
        timestamptz CreadaEn "NOT NULL"
    }

    VinculoEmpresa {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid PersonaId FK "NOT NULL; → Persona"
        uuid AccesoId FK "NOT NULL; → Acceso"
        smallint RolId FK "NOT NULL; → Rol"
        varchar_12 Estado "NOT NULL; valores: activo, suspendido, baja"
        timestamptz CreadoEn "NOT NULL"
    }

    HistorialEstadoVinculo {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid VinculoEmpresaId FK "NOT NULL; FK comp → VinculoEmpresa"
        varchar_12 EstadoAnterior
        varchar_12 EstadoNuevo "NOT NULL"
        varchar_30 MotivoCodigo "NOT NULL; valores: decision_admin, baja_laboral, falta_pago_empresa, otro"
        text MotivoDetalle
        uuid RegistradoPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz RegistradoEn "NOT NULL"
    }

    HistorialEstadoEmpresa {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        varchar_12 EstadoAnterior
        varchar_12 EstadoNuevo "NOT NULL"
        varchar_30 MotivoCodigo "NOT NULL; valores: falta_pago_plataforma, reactivacion, otro"
        text MotivoDetalle
        uuid RegistradoPorId FK "→ StaffPlataforma"
        timestamptz RegistradoEn "NOT NULL"
    }

    RegistroAuditoria {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid VinculoEmpresaId FK "FK comp → VinculoEmpresa"
        uuid StaffPlataformaId FK "→ StaffPlataforma"
        varchar_50 Accion "NOT NULL"
        varchar_60 Entidad "NOT NULL"
        uuid EntidadId "NOT NULL"
        timestamptz Fecha "NOT NULL"
        jsonb Detalle
    }

    Rubro {
        smallint Id PK
        varchar_30 Codigo UK "NOT NULL; valores: oficina, comercio, maquila_fabrica, construccion"
        varchar_80 Nombre UK "NOT NULL"
        boolean Activo "NOT NULL"
    }

    CategoriaRiesgo {
        uuid Id PK
        smallint RubroId FK "NOT NULL; → Rubro"
        varchar_100 Nombre "NOT NULL"
        text Descripcion
        boolean Activa "NOT NULL"
    }

    Peligro {
        uuid Id PK
        varchar_20 Codigo UK "NOT NULL"
        varchar_150 Nombre "NOT NULL"
        text Descripcion
        varchar_15 Clasificacion "NOT NULL; valores: fisico, mecanico, electrico, quimico, biologico, ergonomico, psicosocial, locativo, otro"
        boolean Activo "NOT NULL"
    }

    PreguntaExploratoria {
        uuid Id PK
        uuid CategoriaRiesgoId FK "NOT NULL; → CategoriaRiesgo"
        varchar_500 Texto "NOT NULL"
        uuid TipoRespuestaPreguntaId FK "NOT NULL; → TipoRespuestaPregunta"
        boolean Obligatoria "NOT NULL"
        smallint Orden "NOT NULL"
        uuid PeligroId FK "→ Peligro"
        boolean Activa "NOT NULL"
    }

    OpcionPregunta {
        uuid Id PK
        uuid PreguntaExploratoriaId FK "NOT NULL; → PreguntaExploratoria"
        varchar_200 Texto "NOT NULL"
        smallint Orden "NOT NULL"
        boolean IndicaExposicion "NOT NULL"
    }

    PlantillaTarea {
        uuid Id PK
        uuid PeligroId FK "→ Peligro"
        varchar_15 TipoControl
        varchar_200 Titulo "NOT NULL"
        text Descripcion
        smallint PrioridadSugerida "NOT NULL"
        boolean RequiereEvidencia "NOT NULL"
        boolean Activa "NOT NULL"
    }

    PlantillaDocumento {
        uuid Id PK
        varchar_30 Codigo UK "NOT NULL"
        varchar_200 Titulo "NOT NULL"
        varchar_15 TipoDocumento "NOT NULL; valores: politica, procedimiento"
        smallint RubroId FK "→ Rubro"
        text Contenido "NOT NULL"
        boolean Activa "NOT NULL"
    }

    TipoArchivo {
        uuid Id PK
        varchar_50 Codigo UK "NOT NULL"
        varchar_100 Nombre "NOT NULL"
        varchar_15 Recurso "NOT NULL; valores: tarea, accidente, documento, vinculo, empresa"
        text_array TiposContenido "NOT NULL; lista blanca de MIME"
        integer TamanoMaximoMb "NOT NULL"
        integer MaximoPorRecurso "nulo = sin límite"
        boolean Activo "NOT NULL"
    }

    TipoDocumentoIdentidad {
        uuid Id PK
        varchar_15 Codigo UK "NOT NULL; valores: dni, pasaporte, otro"
        varchar_80 Nombre "NOT NULL"
    }

    TipoRespuestaPregunta {
        uuid Id PK
        varchar_40 Codigo UK "NOT NULL; valores: respuesta_breve, seleccion_unica, seleccion_multiple"
        varchar_80 Nombre "NOT NULL"
        varchar_300 InstruccionUi "NOT NULL"
        boolean RequiereOpciones "NOT NULL"
        smallint MaxCaracteresRespuesta "500 en respuesta_breve"
        boolean Activo "NOT NULL"
    }

    PlantillaCorreo {
        smallint Id PK
        varchar_40 Codigo UK "NOT NULL"
        varchar_80 Nombre "NOT NULL"
        varchar_300 Descripcion "NOT NULL"
        varchar_200 Asunto "NOT NULL"
        text CuerpoHtml "NOT NULL"
        boolean Activo "NOT NULL"
    }

    Encuesta {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        varchar_200 Titulo "NOT NULL"
        varchar_10 Estado "NOT NULL; valores: borrador, publicada, cerrada"
        uuid CreadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadaEn "NOT NULL"
        timestamptz CerradaEn
    }

    EncuestaVersion {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaId FK "NOT NULL; FK comp → Encuesta"
        integer NumeroVersion "NOT NULL"
        text Instrucciones
        varchar_12 Estado "NOT NULL; valores: borrador, publicada, reemplazada"
        uuid CreadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadaEn "NOT NULL"
        timestamptz PublicadaEn
    }

    EncuestaCategoria {
        uuid EncuestaVersionId PK, FK "FK comp → EncuestaVersion"
        uuid CategoriaRiesgoId PK, FK "→ CategoriaRiesgo"
        uuid EmpresaId FK "NOT NULL; → Empresa"
    }

    EncuestaSeccion {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaVersionId FK "NOT NULL; FK comp → EncuestaVersion"
        varchar_200 Titulo "NOT NULL"
        smallint Orden "NOT NULL"
    }

    EncuestaPregunta {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaVersionId FK "NOT NULL; FK comp → EncuestaVersion"
        uuid EncuestaSeccionId FK "→ EncuestaSeccion"
        uuid CategoriaRiesgoId FK "→ CategoriaRiesgo"
        uuid PreguntaExploratoriaId FK "→ PreguntaExploratoria"
        varchar_500 Texto "NOT NULL"
        uuid TipoRespuestaPreguntaId FK "NOT NULL; → TipoRespuestaPregunta"
        boolean Obligatoria "NOT NULL"
        uuid PeligroId FK "→ Peligro"
        smallint Orden "NOT NULL"
    }

    EncuestaOpcion {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaPreguntaId FK "NOT NULL; FK comp → EncuestaPregunta"
        varchar_200 Texto "NOT NULL"
        smallint Orden "NOT NULL"
        boolean IndicaExposicion "NOT NULL"
    }

    ParticipacionEncuesta {
        uuid EncuestaId PK, FK "FK comp → Encuesta"
        uuid VinculoEmpresaId PK, FK "FK comp → VinculoEmpresa"
        uuid EmpresaId FK "NOT NULL; → Empresa"
        timestamptz ParticipoEn "NOT NULL"
    }

    RespuestaEncuesta {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaVersionId FK "NOT NULL; FK comp → EncuestaVersion"
        date FechaRespuesta "NOT NULL"
    }

    DetalleRespuesta {
        uuid RespuestaEncuestaId PK, FK "FK comp → RespuestaEncuesta"
        uuid EncuestaPreguntaId PK, FK "FK comp → EncuestaPregunta"
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid EncuestaOpcionId FK "FK comp → EncuestaOpcion"
        text TextoLibre
    }

    DetalleRespuestaOpcion {
        uuid RespuestaEncuestaId PK, FK "FK comp → DetalleRespuesta"
        uuid EncuestaPreguntaId PK, FK "FK comp → DetalleRespuesta / EncuestaOpcion"
        uuid EncuestaOpcionId PK, FK "FK comp → EncuestaOpcion"
        uuid EmpresaId FK "NOT NULL; → Empresa"
    }

    RiesgoEmpresa {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid PeligroId FK "→ Peligro"
        varchar_300 DescripcionPeligro
        varchar_200 Actividad
        varchar_12 Estado "NOT NULL; valores: sugerido, confirmado, descartado"
        uuid EncuestaId FK "FK comp → Encuesta"
        uuid AccidenteId FK "FK comp → Accidente"
        timestamptz CreadoEn "NOT NULL"
        uuid RevisadoPorId FK "FK comp → VinculoEmpresa"
        timestamptz RevisadoEn
    }

    EvaluacionRiesgo {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid RiesgoEmpresaId FK "NOT NULL; FK comp → RiesgoEmpresa"
        varchar_10 Tipo "NOT NULL; valores: inicial, residual"
        smallint Probabilidad "NOT NULL"
        smallint Severidad "NOT NULL"
        uuid EvaluadoPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz EvaluadoEn "NOT NULL"
        uuid AccidenteId FK "FK comp → Accidente; solo si Tipo = inicial"
    }

    Control {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid RiesgoEmpresaId FK "NOT NULL; FK comp → RiesgoEmpresa"
        uuid PlantillaTareaId FK "NULL; → PlantillaTarea"
        varchar_15 Tipo "NOT NULL; valores: eliminacion, sustitucion, ingenieria, administrativo, epp"
        text Descripcion "NOT NULL"
        varchar_12 Estado "NOT NULL; valores: propuesto, implementado"
        timestamptz CreadoEn "NOT NULL"
    }

    Tarea {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        varchar_200 Titulo "NOT NULL"
        text Descripcion
        varchar_12 Estado "NOT NULL; valores: pendiente, en_progreso, completada, cancelada"
        smallint Prioridad "NOT NULL"
        uuid ResponsableId FK "FK comp → VinculoEmpresa"
        date FechaLimite
        boolean RequiereEvidencia "NOT NULL"
        uuid PlantillaTareaId FK "→ PlantillaTarea"
        uuid RiesgoEmpresaId FK "FK comp → RiesgoEmpresa"
        uuid ControlId FK "FK comp → Control"
        uuid AccidenteId FK "FK comp → Accidente"
        uuid CreadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadaEn "NOT NULL"
        timestamptz CompletadaEn
    }

    Archivo {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid TipoArchivoId FK "NOT NULL; → TipoArchivo"
        varchar_500 ClaveObjeto "NOT NULL; la genera el servidor"
        varchar_260 NombreOriginal "NOT NULL"
        varchar_100 TipoContenido "NOT NULL"
        bigint TamanoBytes "NOT NULL"
        varchar_64 HashSha256 "NOT NULL"
        uuid SubidoPorId FK "FK comp → VinculoEmpresa (nulo en evidencias anónimas)"
        timestamptz FechaSubida "NOT NULL"
        boolean Activo "NOT NULL"
    }

    ArchivoTarea {
        uuid EmpresaId PK "NOT NULL; → Empresa"
        uuid TareaId PK, FK "FK comp → Tarea"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    ArchivoAccidente {
        uuid EmpresaId PK "NOT NULL; → Empresa"
        uuid AccidenteId PK, FK "FK comp → Accidente"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    ArchivoDocumento {
        uuid EmpresaId PK "NOT NULL; → Empresa"
        uuid DocumentoId PK, FK "FK comp → Documento"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    ArchivoVinculo {
        uuid EmpresaId PK "NOT NULL; → Empresa"
        uuid VinculoEmpresaId PK, FK "FK comp → VinculoEmpresa"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    ArchivoEmpresa {
        uuid EmpresaId PK, FK "NOT NULL; → Empresa (el recurso)"
        uuid ArchivoId PK, FK "FK comp → Archivo"
    }

    Accidente {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        varchar_25 Tipo "NOT NULL; valores: accidente, incidente, enfermedad_profesional, condicion_insegura"
        varchar_15 EstadoEnfermedad "valores: sospechosa, diagnosticada"
        boolean EsGrave "NOT NULL"
        timestamptz FechaHoraEvento "NOT NULL"
        varchar_200 Lugar
        text Descripcion "NOT NULL"
        timestamptz RegistradoEn "NOT NULL"
        varchar_16 Estado "NOT NULL; valores: abierto, en_investigacion, cerrado, descartado"
        timestamptz CerradoEn
        uuid DescartadoPorId FK "FK comp → VinculoEmpresa"
        text MotivoDescarte
        timestamptz DescartadoEn
    }

    InvestigacionAccidente {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid AccidenteId FK, UK "NOT NULL; FK comp → Accidente"
        text CausasInmediatas "NOT NULL"
        text CausasBasicas "NOT NULL"
        text Conclusiones
        uuid InvestigadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        date FechaInvestigacion "NOT NULL"
    }

    Documento {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid PlantillaDocumentoId FK "→ PlantillaDocumento"
        varchar_200 Titulo "NOT NULL"
        varchar_15 TipoDocumento "NOT NULL; valores: politica, procedimiento"
        uuid CreadoPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadoEn "NOT NULL"
    }

    VersionDocumento {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid DocumentoId FK "NOT NULL; FK comp → Documento"
        integer NumeroVersion "NOT NULL"
        text Contenido "NOT NULL"
        varchar_11 Estado "NOT NULL; valores: borrador, vigente, reemplazada"
        uuid CreadaPorId FK "NOT NULL; FK comp → VinculoEmpresa"
        timestamptz CreadaEn "NOT NULL"
        uuid AprobadaPorId FK "FK comp → VinculoEmpresa"
        timestamptz AprobadaEn
    }

    Notificacion {
        uuid Id PK
        uuid EmpresaId FK "NOT NULL; → Empresa"
        uuid DestinatarioId FK "NOT NULL; FK comp → VinculoEmpresa"
        varchar_20 Tipo "NOT NULL; valores: politica_publicada, tarea_asignada"
        varchar_200 Titulo "NOT NULL"
        text Mensaje "NOT NULL"
        uuid VersionDocumentoId FK "FK comp → VersionDocumento"
        uuid TareaId FK "FK comp → Tarea"
        timestamptz CreadaEn "NOT NULL"
        timestamptz LeidaEn
        varchar_10 CorreoEstado "NOT NULL; valores: pendiente, en_proceso, enviado, fallido"
        smallint CorreoIntentos "NOT NULL"
        timestamptz CorreoProximoIntentoEn
        timestamptz CorreoEnviadoEn
        text CorreoUltimoError
    }
```
