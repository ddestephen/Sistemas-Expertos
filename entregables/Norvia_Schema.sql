CREATE TABLE IF NOT EXISTS "__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL,
    CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId")
);

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "Peligro" (
        "Id" uuid NOT NULL,
        "Codigo" character varying(20) NOT NULL,
        "Nombre" character varying(150) NOT NULL,
        "Descripcion" text,
        "Clasificacion" character varying(15) NOT NULL,
        "Activo" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_Peligro" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_Peligro_Clasificacion" CHECK ("Clasificacion" IN ('fisico', 'mecanico', 'electrico', 'quimico', 'biologico', 'ergonomico', 'psicosocial', 'locativo', 'otro'))
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "Permiso" (
        "Id" smallint NOT NULL,
        "Codigo" character varying(60) NOT NULL,
        "Nombre" character varying(120) NOT NULL,
        "Alcance" character varying(10) NOT NULL,
        "MetodoHttp" character varying(10) NOT NULL,
        "RutaPatron" character varying(200) NOT NULL,
        "Activo" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_Permiso" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_Permiso_Alcance" CHECK ("Alcance" IN ('empresa', 'plataforma')),
        CONSTRAINT "CK_Permiso_MetodoHttp" CHECK ("MetodoHttp" IN ('GET', 'POST', 'PUT', 'PATCH', 'DELETE'))
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "Persona" (
        "Id" uuid NOT NULL,
        "PrimerNombre" character varying(80) NOT NULL,
        "SegundoNombre" character varying(80),
        "PrimerApellido" character varying(80) NOT NULL,
        "SegundoApellido" character varying(80),
        "TipoDocumento" character varying(15),
        "NumeroDocumento" character varying(50),
        "Telefono" character varying(30),
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_Persona" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_Persona_TipoDocumento" CHECK ("TipoDocumento" IN ('dni', 'pasaporte', 'otro'))
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "Rol" (
        "Id" smallint NOT NULL,
        "Codigo" character varying(30) NOT NULL,
        "Nombre" character varying(60) NOT NULL,
        CONSTRAINT "PK_Rol" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "RolStaffPlataforma" (
        "Id" smallint NOT NULL,
        "Codigo" character varying(30) NOT NULL,
        "Nombre" character varying(60) NOT NULL,
        CONSTRAINT "PK_RolStaffPlataforma" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "Rubro" (
        "Id" smallint NOT NULL,
        "Codigo" character varying(30) NOT NULL,
        "Nombre" character varying(80) NOT NULL,
        "Activo" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_Rubro" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "Usuario" (
        "Id" uuid NOT NULL,
        "PersonaId" uuid NOT NULL,
        "Activo" boolean NOT NULL DEFAULT TRUE,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_Usuario" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Usuario_Persona_PersonaId" FOREIGN KEY ("PersonaId") REFERENCES "Persona" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "RolPermiso" (
        "RolId" smallint NOT NULL,
        "PermisoId" smallint NOT NULL,
        CONSTRAINT "PK_RolPermiso" PRIMARY KEY ("RolId", "PermisoId"),
        CONSTRAINT "FK_RolPermiso_Permiso_PermisoId" FOREIGN KEY ("PermisoId") REFERENCES "Permiso" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_RolPermiso_Rol_RolId" FOREIGN KEY ("RolId") REFERENCES "Rol" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "RolStaffPlataformaPermiso" (
        "RolStaffPlataformaId" smallint NOT NULL,
        "PermisoId" smallint NOT NULL,
        CONSTRAINT "PK_RolStaffPlataformaPermiso" PRIMARY KEY ("RolStaffPlataformaId", "PermisoId"),
        CONSTRAINT "FK_RolStaffPlataformaPermiso_Permiso_PermisoId" FOREIGN KEY ("PermisoId") REFERENCES "Permiso" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_RolStaffPlataformaPermiso_RolStaffPlataforma_RolStaffPlataf~" FOREIGN KEY ("RolStaffPlataformaId") REFERENCES "RolStaffPlataforma" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "StaffPlataforma" (
        "Id" uuid NOT NULL,
        "RolStaffPlataformaId" smallint NOT NULL,
        "Email" character varying(254) NOT NULL,
        "PasswordHash" character varying(255) NOT NULL,
        "DebeCambiarPassword" boolean NOT NULL DEFAULT FALSE,
        "Activo" boolean NOT NULL DEFAULT TRUE,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_StaffPlataforma" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_StaffPlataforma_EmailEnMinusculas" CHECK ("Email" = lower("Email")),
        CONSTRAINT "FK_StaffPlataforma_RolStaffPlataforma_RolStaffPlataformaId" FOREIGN KEY ("RolStaffPlataformaId") REFERENCES "RolStaffPlataforma" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "CategoriaRiesgo" (
        "Id" uuid NOT NULL,
        "RubroId" smallint NOT NULL,
        "Nombre" character varying(100) NOT NULL,
        "Descripcion" text,
        "Activa" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_CategoriaRiesgo" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_CategoriaRiesgo_Rubro_RubroId" FOREIGN KEY ("RubroId") REFERENCES "Rubro" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "Empresa" (
        "Id" uuid NOT NULL,
        "RazonSocial" character varying(200) NOT NULL,
        "RTN" character(14) NOT NULL,
        "Direccion" character varying(300),
        "ActividadEconomica" character varying(150),
        "RubroId" smallint,
        "TrabajadoresPermanentes" integer,
        "FechaInicioOperaciones" date,
        "Estado" character varying(12) NOT NULL,
        "CreadaEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_Empresa" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_Empresa_Estado" CHECK ("Estado" IN ('activa', 'suspendida', 'inactiva')),
        CONSTRAINT "CK_Empresa_RTN" CHECK ("RTN" ~ '^[0-9]{14}$'),
        CONSTRAINT "CK_Empresa_TrabajadoresPermanentes" CHECK ("TrabajadoresPermanentes" >= 0),
        CONSTRAINT "FK_Empresa_Rubro_RubroId" FOREIGN KEY ("RubroId") REFERENCES "Rubro" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "PreguntaExploratoria" (
        "Id" uuid NOT NULL,
        "CategoriaRiesgoId" uuid NOT NULL,
        "Texto" character varying(500) NOT NULL,
        "TipoRespuesta" character varying(15) NOT NULL,
        "Orden" smallint NOT NULL,
        "PeligroId" uuid,
        "Activa" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_PreguntaExploratoria" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_PreguntaExploratoria_TextoSinPeligro" CHECK ("TipoRespuesta" <> 'texto' OR "PeligroId" IS NULL),
        CONSTRAINT "CK_PreguntaExploratoria_TipoRespuesta" CHECK ("TipoRespuesta" IN ('si_no', 'opcion_unica', 'texto')),
        CONSTRAINT "FK_PreguntaExploratoria_CategoriaRiesgo_CategoriaRiesgoId" FOREIGN KEY ("CategoriaRiesgoId") REFERENCES "CategoriaRiesgo" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_PreguntaExploratoria_Peligro_PeligroId" FOREIGN KEY ("PeligroId") REFERENCES "Peligro" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "HistorialEstadoEmpresa" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "EstadoAnterior" character varying(12),
        "EstadoNuevo" character varying(12) NOT NULL,
        "MotivoCodigo" character varying(30) NOT NULL,
        "MotivoDetalle" text,
        "RegistradoPorId" uuid,
        "RegistradoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_HistorialEstadoEmpresa" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_HistorialEstadoEmpresa_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_HistorialEstadoEmpresa_EstadoAnterior" CHECK ("EstadoAnterior" IN ('activa', 'suspendida', 'inactiva')),
        CONSTRAINT "CK_HistorialEstadoEmpresa_EstadoNuevo" CHECK ("EstadoNuevo" IN ('activa', 'suspendida', 'inactiva')),
        CONSTRAINT "CK_HistorialEstadoEmpresa_MotivoCodigo" CHECK ("MotivoCodigo" IN ('falta_pago_plataforma', 'reactivacion', 'otro')),
        CONSTRAINT "FK_HistorialEstadoEmpresa_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_HistorialEstadoEmpresa_StaffPlataforma_RegistradoPorId" FOREIGN KEY ("RegistradoPorId") REFERENCES "StaffPlataforma" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "VinculoEmpresa" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "PersonaId" uuid NOT NULL,
        "RolId" smallint NOT NULL,
        "Email" character varying(254) NOT NULL,
        "PasswordHash" character varying(255) NOT NULL,
        "DebeCambiarPassword" boolean NOT NULL DEFAULT FALSE,
        "Estado" character varying(12) NOT NULL,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_VinculoEmpresa" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_VinculoEmpresa_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_VinculoEmpresa_EmailEnMinusculas" CHECK ("Email" = lower("Email")),
        CONSTRAINT "CK_VinculoEmpresa_Estado" CHECK ("Estado" IN ('activo', 'suspendido', 'baja')),
        CONSTRAINT "FK_VinculoEmpresa_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_VinculoEmpresa_Persona_PersonaId" FOREIGN KEY ("PersonaId") REFERENCES "Persona" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_VinculoEmpresa_Rol_RolId" FOREIGN KEY ("RolId") REFERENCES "Rol" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "OpcionPregunta" (
        "Id" uuid NOT NULL,
        "PreguntaExploratoriaId" uuid NOT NULL,
        "Texto" character varying(200) NOT NULL,
        "Orden" smallint NOT NULL,
        "IndicaExposicion" boolean NOT NULL DEFAULT FALSE,
        CONSTRAINT "PK_OpcionPregunta" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_OpcionPregunta_PreguntaExploratoria_PreguntaExploratoriaId" FOREIGN KEY ("PreguntaExploratoriaId") REFERENCES "PreguntaExploratoria" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "Area" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "Nombre" character varying(100) NOT NULL,
        "Descripcion" text,
        "EncargadoId" uuid,
        "Activa" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_Area" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_Area_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "FK_Area_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Area_VinculoEmpresa_EmpresaId_EncargadoId" FOREIGN KEY ("EmpresaId", "EncargadoId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "HistorialEstadoVinculo" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "VinculoEmpresaId" uuid NOT NULL,
        "EstadoAnterior" character varying(12),
        "EstadoNuevo" character varying(12) NOT NULL,
        "MotivoCodigo" character varying(30) NOT NULL,
        "MotivoDetalle" text,
        "RegistradoPorId" uuid NOT NULL,
        "RegistradoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_HistorialEstadoVinculo" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_HistorialEstadoVinculo_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_HistorialEstadoVinculo_EstadoAnterior" CHECK ("EstadoAnterior" IN ('activo', 'suspendido', 'baja')),
        CONSTRAINT "CK_HistorialEstadoVinculo_EstadoNuevo" CHECK ("EstadoNuevo" IN ('activo', 'suspendido', 'baja')),
        CONSTRAINT "CK_HistorialEstadoVinculo_MotivoCodigo" CHECK ("MotivoCodigo" IN ('decision_admin', 'baja_laboral', 'falta_pago_empresa', 'otro')),
        CONSTRAINT "FK_HistorialEstadoVinculo_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_HistorialEstadoVinculo_VinculoEmpresa_EmpresaId_RegistradoP~" FOREIGN KEY ("EmpresaId", "RegistradoPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_HistorialEstadoVinculo_VinculoEmpresa_EmpresaId_VinculoEmpr~" FOREIGN KEY ("EmpresaId", "VinculoEmpresaId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "RiesgoEmpresa" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "PeligroId" uuid,
        "DescripcionPeligro" character varying(300),
        "AreaId" uuid NOT NULL,
        "Actividad" character varying(200),
        "Estado" character varying(12) NOT NULL,
        "EncuestaId" uuid,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        "RevisadoPorId" uuid,
        "RevisadoEn" timestamp with time zone,
        CONSTRAINT "PK_RiesgoEmpresa" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_RiesgoEmpresa_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_RiesgoEmpresa_Estado" CHECK ("Estado" IN ('sugerido', 'confirmado', 'descartado')),
        CONSTRAINT "CK_RiesgoEmpresa_PeligroODescripcion" CHECK ("PeligroId" IS NOT NULL OR "DescripcionPeligro" IS NOT NULL),
        CONSTRAINT "CK_RiesgoEmpresa_SugeridoConOrigen" CHECK ("Estado" <> 'sugerido' OR ("EncuestaId" IS NOT NULL AND "PeligroId" IS NOT NULL)),
        CONSTRAINT "FK_RiesgoEmpresa_Area_EmpresaId_AreaId" FOREIGN KEY ("EmpresaId", "AreaId") REFERENCES "Area" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_RiesgoEmpresa_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_RiesgoEmpresa_Peligro_PeligroId" FOREIGN KEY ("PeligroId") REFERENCES "Peligro" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_RiesgoEmpresa_VinculoEmpresa_EmpresaId_RevisadoPorId" FOREIGN KEY ("EmpresaId", "RevisadoPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "Control" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "RiesgoEmpresaId" uuid NOT NULL,
        "Tipo" character varying(15) NOT NULL,
        "Descripcion" text NOT NULL,
        "Estado" character varying(12) NOT NULL,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_Control" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_Control_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "AK_Control_RiesgoEmpresaId_Id" UNIQUE ("RiesgoEmpresaId", "Id"),
        CONSTRAINT "CK_Control_Estado" CHECK ("Estado" IN ('propuesto', 'implementado')),
        CONSTRAINT "CK_Control_Tipo" CHECK ("Tipo" IN ('eliminacion', 'sustitucion', 'ingenieria', 'administrativo', 'epp')),
        CONSTRAINT "FK_Control_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Control_RiesgoEmpresa_EmpresaId_RiesgoEmpresaId" FOREIGN KEY ("EmpresaId", "RiesgoEmpresaId") REFERENCES "RiesgoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE TABLE "EvaluacionRiesgo" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "RiesgoEmpresaId" uuid NOT NULL,
        "Tipo" character varying(10) NOT NULL,
        "Probabilidad" smallint NOT NULL,
        "Severidad" smallint NOT NULL,
        "EvaluadoPorId" uuid NOT NULL,
        "EvaluadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_EvaluacionRiesgo" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_EvaluacionRiesgo_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_EvaluacionRiesgo_Probabilidad" CHECK ("Probabilidad" BETWEEN 1 AND 5),
        CONSTRAINT "CK_EvaluacionRiesgo_Severidad" CHECK ("Severidad" BETWEEN 1 AND 5),
        CONSTRAINT "CK_EvaluacionRiesgo_Tipo" CHECK ("Tipo" IN ('inicial', 'residual')),
        CONSTRAINT "FK_EvaluacionRiesgo_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EvaluacionRiesgo_RiesgoEmpresa_EmpresaId_RiesgoEmpresaId" FOREIGN KEY ("EmpresaId", "RiesgoEmpresaId") REFERENCES "RiesgoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EvaluacionRiesgo_VinculoEmpresa_EmpresaId_EvaluadoPorId" FOREIGN KEY ("EmpresaId", "EvaluadoPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_Area_EmpresaId_EncargadoId" ON "Area" ("EmpresaId", "EncargadoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_Area_EmpresaId_Nombre" ON "Area" ("EmpresaId", "Nombre");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_CategoriaRiesgo_RubroId_Nombre" ON "CategoriaRiesgo" ("RubroId", "Nombre");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_Control_EmpresaId_RiesgoEmpresaId" ON "Control" ("EmpresaId", "RiesgoEmpresaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_Empresa_RTN" ON "Empresa" ("RTN");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_Empresa_RubroId" ON "Empresa" ("RubroId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_EvaluacionRiesgo_EmpresaId_EvaluadoPorId" ON "EvaluacionRiesgo" ("EmpresaId", "EvaluadoPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_EvaluacionRiesgo_EmpresaId_RiesgoEmpresaId" ON "EvaluacionRiesgo" ("EmpresaId", "RiesgoEmpresaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_EvaluacionRiesgo_RiesgoEmpresaId_EvaluadoEn" ON "EvaluacionRiesgo" ("RiesgoEmpresaId", "EvaluadoEn" DESC);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_HistorialEstadoEmpresa_RegistradoPorId" ON "HistorialEstadoEmpresa" ("RegistradoPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_HistorialEstadoVinculo_EmpresaId_RegistradoPorId" ON "HistorialEstadoVinculo" ("EmpresaId", "RegistradoPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_HistorialEstadoVinculo_EmpresaId_VinculoEmpresaId" ON "HistorialEstadoVinculo" ("EmpresaId", "VinculoEmpresaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_OpcionPregunta_PreguntaExploratoriaId_Orden" ON "OpcionPregunta" ("PreguntaExploratoriaId", "Orden");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_Peligro_Codigo" ON "Peligro" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_Permiso_Codigo" ON "Permiso" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_Persona_TipoDocumento_NumeroDocumento" ON "Persona" ("TipoDocumento", "NumeroDocumento") WHERE "TipoDocumento" IS NOT NULL AND "NumeroDocumento" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_PreguntaExploratoria_CategoriaRiesgoId_Orden" ON "PreguntaExploratoria" ("CategoriaRiesgoId", "Orden");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_PreguntaExploratoria_PeligroId" ON "PreguntaExploratoria" ("PeligroId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_RiesgoEmpresa_EmpresaId_AreaId_Estado" ON "RiesgoEmpresa" ("EmpresaId", "AreaId", "Estado");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_RiesgoEmpresa_EmpresaId_RevisadoPorId" ON "RiesgoEmpresa" ("EmpresaId", "RevisadoPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_RiesgoEmpresa_EncuestaId_PeligroId_AreaId" ON "RiesgoEmpresa" ("EncuestaId", "PeligroId", "AreaId") WHERE "EncuestaId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_RiesgoEmpresa_PeligroId" ON "RiesgoEmpresa" ("PeligroId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_Rol_Codigo" ON "Rol" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_RolPermiso_PermisoId" ON "RolPermiso" ("PermisoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_RolStaffPlataforma_Codigo" ON "RolStaffPlataforma" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_RolStaffPlataformaPermiso_PermisoId" ON "RolStaffPlataformaPermiso" ("PermisoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_Rubro_Codigo" ON "Rubro" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_Rubro_Nombre" ON "Rubro" ("Nombre");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_StaffPlataforma_Email" ON "StaffPlataforma" ("Email");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_StaffPlataforma_RolStaffPlataformaId" ON "StaffPlataforma" ("RolStaffPlataformaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_Usuario_PersonaId" ON "Usuario" ("PersonaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_VinculoEmpresa_Email" ON "VinculoEmpresa" ("Email");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE UNIQUE INDEX "IX_VinculoEmpresa_EmpresaId_PersonaId" ON "VinculoEmpresa" ("EmpresaId", "PersonaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_VinculoEmpresa_PersonaId" ON "VinculoEmpresa" ("PersonaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    CREATE INDEX "IX_VinculoEmpresa_RolId" ON "VinculoEmpresa" ("RolId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109183225_Inicial') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261109183225_Inicial', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    DROP INDEX "IX_VinculoEmpresa_Email";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "VinculoEmpresa" DROP CONSTRAINT "CK_VinculoEmpresa_EmailEnMinusculas";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    DROP INDEX "IX_StaffPlataforma_Email";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "StaffPlataforma" DROP CONSTRAINT "CK_StaffPlataforma_EmailEnMinusculas";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "VinculoEmpresa" DROP COLUMN "DebeCambiarPassword";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "VinculoEmpresa" DROP COLUMN "Email";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "VinculoEmpresa" DROP COLUMN "PasswordHash";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "StaffPlataforma" DROP COLUMN "DebeCambiarPassword";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "StaffPlataforma" DROP COLUMN "Email";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "StaffPlataforma" DROP COLUMN "PasswordHash";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    CREATE TABLE "Acceso" (
        "Id" uuid NOT NULL,
        "Email" character varying(254) NOT NULL,
        "PasswordHash" character varying(255) NOT NULL,
        "DebeCambiarPassword" boolean NOT NULL DEFAULT FALSE,
        "Verificado" boolean NOT NULL DEFAULT FALSE,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_Acceso" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_Acceso_EmailEnMinusculas" CHECK ("Email" = lower("Email"))
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "VinculoEmpresa" ADD "AccesoId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "StaffPlataforma" ADD "AccesoId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    CREATE TABLE "RefreshToken" (
        "Id" uuid NOT NULL,
        "AccesoId" uuid NOT NULL,
        "VinculoEmpresaId" uuid,
        "TokenHash" character varying(64) NOT NULL,
        "TipoSesion" character varying(12) NOT NULL,
        "ExpiraEn" timestamp with time zone NOT NULL,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_RefreshToken" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_RefreshToken_TipoSesion" CHECK ("TipoSesion" IN ('empresa', 'plataforma')),
        CONSTRAINT "FK_RefreshToken_Acceso_AccesoId" FOREIGN KEY ("AccesoId") REFERENCES "Acceso" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_RefreshToken_VinculoEmpresa_VinculoEmpresaId" FOREIGN KEY ("VinculoEmpresaId") REFERENCES "VinculoEmpresa" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    CREATE INDEX "IX_VinculoEmpresa_AccesoId" ON "VinculoEmpresa" ("AccesoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    CREATE UNIQUE INDEX "IX_VinculoEmpresa_EmpresaId_AccesoId" ON "VinculoEmpresa" ("EmpresaId", "AccesoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    CREATE UNIQUE INDEX "IX_StaffPlataforma_AccesoId" ON "StaffPlataforma" ("AccesoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    CREATE UNIQUE INDEX "IX_Acceso_Email" ON "Acceso" ("Email");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    CREATE INDEX "IX_RefreshToken_AccesoId" ON "RefreshToken" ("AccesoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    CREATE UNIQUE INDEX "IX_RefreshToken_TokenHash" ON "RefreshToken" ("TokenHash");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    CREATE INDEX "IX_RefreshToken_VinculoEmpresaId" ON "RefreshToken" ("VinculoEmpresaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "StaffPlataforma" ADD CONSTRAINT "FK_StaffPlataforma_Acceso_AccesoId" FOREIGN KEY ("AccesoId") REFERENCES "Acceso" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "VinculoEmpresa" ADD CONSTRAINT "FK_VinculoEmpresa_Acceso_AccesoId" FOREIGN KEY ("AccesoId") REFERENCES "Acceso" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    ALTER TABLE "VinculoEmpresa" ALTER COLUMN "AccesoId" SET NOT NULL;
    ALTER TABLE "StaffPlataforma" ALTER COLUMN "AccesoId" SET NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109215033_AccesoYRefresh') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261109215033_AccesoYRefresh', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    ALTER TABLE "RiesgoEmpresa" DROP CONSTRAINT "FK_RiesgoEmpresa_Area_EmpresaId_AreaId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    DROP TABLE "Area";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    DROP INDEX "IX_RiesgoEmpresa_EmpresaId_AreaId_Estado";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    DROP INDEX "IX_RiesgoEmpresa_EncuestaId_PeligroId_AreaId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    ALTER TABLE "PreguntaExploratoria" DROP CONSTRAINT "CK_PreguntaExploratoria_TextoSinPeligro";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    ALTER TABLE "PreguntaExploratoria" DROP CONSTRAINT "CK_PreguntaExploratoria_TipoRespuesta";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    ALTER TABLE "RiesgoEmpresa" DROP COLUMN "AreaId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    ALTER TABLE "PreguntaExploratoria" ALTER COLUMN "TipoRespuesta" TYPE character varying(25);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    ALTER TABLE "PreguntaExploratoria" ADD "Obligatoria" boolean NOT NULL DEFAULT TRUE;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    CREATE INDEX "IX_RiesgoEmpresa_EmpresaId_Estado" ON "RiesgoEmpresa" ("EmpresaId", "Estado");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    CREATE UNIQUE INDEX "IX_RiesgoEmpresa_EncuestaId_PeligroId" ON "RiesgoEmpresa" ("EncuestaId", "PeligroId") WHERE "EncuestaId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    ALTER TABLE "PreguntaExploratoria" ADD CONSTRAINT "CK_PreguntaExploratoria_RespuestaBreveSinPeligro" CHECK ("TipoRespuesta" <> 'respuesta_breve' OR "PeligroId" IS NULL);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    ALTER TABLE "PreguntaExploratoria" ADD CONSTRAINT "CK_PreguntaExploratoria_TipoRespuesta" CHECK ("TipoRespuesta" IN ('respuesta_breve', 'seleccion_unica', 'seleccion_multiple'));
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114021628_AlcanceReducido') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261114021628_AlcanceReducido', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114022112_PlantillasCatalogo') THEN
    CREATE TABLE "PlantillaDocumento" (
        "Id" uuid NOT NULL,
        "Codigo" character varying(30) NOT NULL,
        "Titulo" character varying(200) NOT NULL,
        "TipoDocumento" character varying(15) NOT NULL,
        "RubroId" smallint,
        "Contenido" text NOT NULL,
        "Activa" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_PlantillaDocumento" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_PlantillaDocumento_TipoDocumento" CHECK ("TipoDocumento" IN ('politica', 'procedimiento')),
        CONSTRAINT "FK_PlantillaDocumento_Rubro_RubroId" FOREIGN KEY ("RubroId") REFERENCES "Rubro" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114022112_PlantillasCatalogo') THEN
    CREATE TABLE "PlantillaTarea" (
        "Id" uuid NOT NULL,
        "PeligroId" uuid,
        "TipoControl" character varying(15),
        "Titulo" character varying(200) NOT NULL,
        "Descripcion" text,
        "PrioridadSugerida" smallint NOT NULL,
        "RequiereEvidencia" boolean NOT NULL DEFAULT FALSE,
        "Activa" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_PlantillaTarea" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_PlantillaTarea_PrioridadSugerida" CHECK ("PrioridadSugerida" BETWEEN 1 AND 3),
        CONSTRAINT "CK_PlantillaTarea_TipoControl" CHECK ("TipoControl" IN ('eliminacion', 'sustitucion', 'ingenieria', 'administrativo', 'epp')),
        CONSTRAINT "FK_PlantillaTarea_Peligro_PeligroId" FOREIGN KEY ("PeligroId") REFERENCES "Peligro" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114022112_PlantillasCatalogo') THEN
    CREATE UNIQUE INDEX "IX_PlantillaDocumento_Codigo" ON "PlantillaDocumento" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114022112_PlantillasCatalogo') THEN
    CREATE INDEX "IX_PlantillaDocumento_RubroId" ON "PlantillaDocumento" ("RubroId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114022112_PlantillasCatalogo') THEN
    CREATE INDEX "IX_PlantillaTarea_PeligroId" ON "PlantillaTarea" ("PeligroId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114022112_PlantillasCatalogo') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261114022112_PlantillasCatalogo', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114041455_CatalogoBase') THEN
    INSERT INTO "Rol" ("Id", "Codigo", "Nombre")
    VALUES (1, 'admin_empresa', 'Administrador de empresa');
    INSERT INTO "Rol" ("Id", "Codigo", "Nombre")
    VALUES (2, 'responsable_sst', 'Responsable SST');
    INSERT INTO "Rol" ("Id", "Codigo", "Nombre")
    VALUES (3, 'colaborador', 'Colaborador');
    INSERT INTO "Rol" ("Id", "Codigo", "Nombre")
    VALUES (4, 'encuestado', 'Encuestado');
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114041455_CatalogoBase') THEN
    INSERT INTO "RolStaffPlataforma" ("Id", "Codigo", "Nombre")
    VALUES (1, 'admin_plataforma', 'Administrador de plataforma');
    INSERT INTO "RolStaffPlataforma" ("Id", "Codigo", "Nombre")
    VALUES (2, 'soporte_plataforma', 'Soporte de plataforma');
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114041455_CatalogoBase') THEN
    INSERT INTO "Rubro" ("Id", "Activo", "Codigo", "Nombre")
    VALUES (1, TRUE, 'oficina', 'Oficina administrativa');
    INSERT INTO "Rubro" ("Id", "Activo", "Codigo", "Nombre")
    VALUES (2, TRUE, 'comercio', 'Comercio o tienda');
    INSERT INTO "Rubro" ("Id", "Activo", "Codigo", "Nombre")
    VALUES (3, TRUE, 'maquila_fabrica', 'Maquila o fábrica');
    INSERT INTO "Rubro" ("Id", "Activo", "Codigo", "Nombre")
    VALUES (4, TRUE, 'construccion', 'Construcción');
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114041455_CatalogoBase') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261114041455_CatalogoBase', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115235102_PermisoIdUuid') THEN
    ALTER TABLE "RolPermiso" DROP CONSTRAINT "FK_RolPermiso_Permiso_PermisoId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115235102_PermisoIdUuid') THEN
    ALTER TABLE "RolStaffPlataformaPermiso" DROP CONSTRAINT "FK_RolStaffPlataformaPermiso_Permiso_PermisoId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115235102_PermisoIdUuid') THEN
    DELETE FROM "RolStaffPlataformaPermiso";
    DELETE FROM "RolPermiso";
    DELETE FROM "Permiso";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115235102_PermisoIdUuid') THEN
    ALTER TABLE "RolStaffPlataformaPermiso" ALTER COLUMN "PermisoId" TYPE uuid USING gen_random_uuid();
    ALTER TABLE "RolPermiso" ALTER COLUMN "PermisoId" TYPE uuid USING gen_random_uuid();
    ALTER TABLE "Permiso" ALTER COLUMN "Id" TYPE uuid USING gen_random_uuid();
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115235102_PermisoIdUuid') THEN
    CREATE UNIQUE INDEX "IX_Permiso_MetodoHttp_RutaPatron" ON "Permiso" ("MetodoHttp", "RutaPatron");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115235102_PermisoIdUuid') THEN
    ALTER TABLE "RolPermiso" ADD CONSTRAINT "FK_RolPermiso_Permiso_PermisoId" FOREIGN KEY ("PermisoId") REFERENCES "Permiso" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115235102_PermisoIdUuid') THEN
    ALTER TABLE "RolStaffPlataformaPermiso" ADD CONSTRAINT "FK_RolStaffPlataformaPermiso_Permiso_PermisoId" FOREIGN KEY ("PermisoId") REFERENCES "Permiso" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115235102_PermisoIdUuid') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261115235102_PermisoIdUuid', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116071013_PendienteModeloCorreoYPersona') THEN
    ALTER TABLE "Persona" ADD "TipoDocumentoEspecificacion" character varying(80);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116071013_PendienteModeloCorreoYPersona') THEN
    CREATE TABLE "PlantillaCorreo" (
        "Id" smallint NOT NULL,
        "Codigo" character varying(40) NOT NULL,
        "Nombre" character varying(80) NOT NULL,
        "Descripcion" character varying(300) NOT NULL,
        "Asunto" character varying(200) NOT NULL,
        "CuerpoHtml" text NOT NULL,
        "Activo" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_PlantillaCorreo" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116071013_PendienteModeloCorreoYPersona') THEN
    CREATE UNIQUE INDEX "IX_PlantillaCorreo_Codigo" ON "PlantillaCorreo" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116071013_PendienteModeloCorreoYPersona') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261116071013_PendienteModeloCorreoYPersona', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116171517_TipoDocumentoIdentidad') THEN
    CREATE TABLE "TipoDocumentoIdentidad" (
        "Id" uuid NOT NULL,
        "Codigo" character varying(15) NOT NULL,
        "Nombre" character varying(80) NOT NULL,
        CONSTRAINT "PK_TipoDocumentoIdentidad" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116171517_TipoDocumentoIdentidad') THEN
    CREATE UNIQUE INDEX "IX_TipoDocumentoIdentidad_Codigo" ON "TipoDocumentoIdentidad" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116171517_TipoDocumentoIdentidad') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261116171517_TipoDocumentoIdentidad', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE TABLE "Encuesta" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "Titulo" character varying(200) NOT NULL,
        "Estado" character varying(10) NOT NULL,
        "CreadaPorId" uuid NOT NULL,
        "CreadaEn" timestamp with time zone NOT NULL DEFAULT (now()),
        "CerradaEn" timestamp with time zone,
        CONSTRAINT "PK_Encuesta" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_Encuesta_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_Encuesta_CerradaEn" CHECK (("CerradaEn" IS NOT NULL) = ("Estado" = 'cerrada')),
        CONSTRAINT "CK_Encuesta_Estado" CHECK ("Estado" IN ('borrador', 'publicada', 'cerrada')),
        CONSTRAINT "FK_Encuesta_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Encuesta_VinculoEmpresa_EmpresaId_CreadaPorId" FOREIGN KEY ("EmpresaId", "CreadaPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE TABLE "EncuestaVersion" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "EncuestaId" uuid NOT NULL,
        "NumeroVersion" integer NOT NULL,
        "Instrucciones" text,
        "Estado" character varying(12) NOT NULL,
        "CreadaPorId" uuid NOT NULL,
        "CreadaEn" timestamp with time zone NOT NULL DEFAULT (now()),
        "PublicadaEn" timestamp with time zone,
        CONSTRAINT "PK_EncuestaVersion" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_EncuestaVersion_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_EncuestaVersion_Estado" CHECK ("Estado" IN ('borrador', 'publicada', 'reemplazada')),
        CONSTRAINT "CK_EncuestaVersion_NumeroVersion" CHECK ("NumeroVersion" >= 1),
        CONSTRAINT "CK_EncuestaVersion_PublicadaEn" CHECK ("Estado" = 'borrador' OR "PublicadaEn" IS NOT NULL),
        CONSTRAINT "FK_EncuestaVersion_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EncuestaVersion_Encuesta_EmpresaId_EncuestaId" FOREIGN KEY ("EmpresaId", "EncuestaId") REFERENCES "Encuesta" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EncuestaVersion_VinculoEmpresa_EmpresaId_CreadaPorId" FOREIGN KEY ("EmpresaId", "CreadaPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE TABLE "EncuestaCategoria" (
        "EncuestaVersionId" uuid NOT NULL,
        "CategoriaRiesgoId" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        CONSTRAINT "PK_EncuestaCategoria" PRIMARY KEY ("EncuestaVersionId", "CategoriaRiesgoId"),
        CONSTRAINT "FK_EncuestaCategoria_CategoriaRiesgo_CategoriaRiesgoId" FOREIGN KEY ("CategoriaRiesgoId") REFERENCES "CategoriaRiesgo" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EncuestaCategoria_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EncuestaCategoria_EncuestaVersion_EmpresaId_EncuestaVersion~" FOREIGN KEY ("EmpresaId", "EncuestaVersionId") REFERENCES "EncuestaVersion" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE TABLE "EncuestaPregunta" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "EncuestaVersionId" uuid NOT NULL,
        "PreguntaExploratoriaId" uuid,
        "Texto" character varying(500) NOT NULL,
        "TipoRespuesta" character varying(25) NOT NULL,
        "Obligatoria" boolean NOT NULL DEFAULT TRUE,
        "PeligroId" uuid,
        "Orden" smallint NOT NULL,
        CONSTRAINT "PK_EncuestaPregunta" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_EncuestaPregunta_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "AK_EncuestaPregunta_EncuestaVersionId_Id" UNIQUE ("EncuestaVersionId", "Id"),
        CONSTRAINT "CK_EncuestaPregunta_RespuestaBreveSinPeligro" CHECK ("TipoRespuesta" <> 'respuesta_breve' OR "PeligroId" IS NULL),
        CONSTRAINT "CK_EncuestaPregunta_TipoRespuesta" CHECK ("TipoRespuesta" IN ('respuesta_breve', 'seleccion_unica', 'seleccion_multiple')),
        CONSTRAINT "FK_EncuestaPregunta_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EncuestaPregunta_EncuestaVersion_EmpresaId_EncuestaVersionId" FOREIGN KEY ("EmpresaId", "EncuestaVersionId") REFERENCES "EncuestaVersion" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EncuestaPregunta_Peligro_PeligroId" FOREIGN KEY ("PeligroId") REFERENCES "Peligro" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EncuestaPregunta_PreguntaExploratoria_PreguntaExploratoriaId" FOREIGN KEY ("PreguntaExploratoriaId") REFERENCES "PreguntaExploratoria" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE TABLE "EncuestaOpcion" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "EncuestaPreguntaId" uuid NOT NULL,
        "Texto" character varying(200) NOT NULL,
        "Orden" smallint NOT NULL,
        "IndicaExposicion" boolean NOT NULL DEFAULT FALSE,
        CONSTRAINT "PK_EncuestaOpcion" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_EncuestaOpcion_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "AK_EncuestaOpcion_EncuestaPreguntaId_Id" UNIQUE ("EncuestaPreguntaId", "Id"),
        CONSTRAINT "FK_EncuestaOpcion_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EncuestaOpcion_EncuestaPregunta_EmpresaId_EncuestaPreguntaId" FOREIGN KEY ("EmpresaId", "EncuestaPreguntaId") REFERENCES "EncuestaPregunta" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_RiesgoEmpresa_EmpresaId_EncuestaId" ON "RiesgoEmpresa" ("EmpresaId", "EncuestaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_Encuesta_EmpresaId_CreadaPorId" ON "Encuesta" ("EmpresaId", "CreadaPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_Encuesta_EmpresaId_Estado" ON "Encuesta" ("EmpresaId", "Estado");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_EncuestaCategoria_CategoriaRiesgoId" ON "EncuestaCategoria" ("CategoriaRiesgoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_EncuestaCategoria_EmpresaId_EncuestaVersionId" ON "EncuestaCategoria" ("EmpresaId", "EncuestaVersionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_EncuestaOpcion_EmpresaId_EncuestaPreguntaId" ON "EncuestaOpcion" ("EmpresaId", "EncuestaPreguntaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE UNIQUE INDEX "IX_EncuestaOpcion_EncuestaPreguntaId_Orden" ON "EncuestaOpcion" ("EncuestaPreguntaId", "Orden");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_EncuestaPregunta_EmpresaId_EncuestaVersionId" ON "EncuestaPregunta" ("EmpresaId", "EncuestaVersionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE UNIQUE INDEX "IX_EncuestaPregunta_EncuestaVersionId_Orden" ON "EncuestaPregunta" ("EncuestaVersionId", "Orden");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_EncuestaPregunta_PeligroId" ON "EncuestaPregunta" ("PeligroId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_EncuestaPregunta_PreguntaExploratoriaId" ON "EncuestaPregunta" ("PreguntaExploratoriaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_EncuestaVersion_EmpresaId_CreadaPorId" ON "EncuestaVersion" ("EmpresaId", "CreadaPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE INDEX "IX_EncuestaVersion_EmpresaId_EncuestaId" ON "EncuestaVersion" ("EmpresaId", "EncuestaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE UNIQUE INDEX "IX_EncuestaVersion_EncuestaId_Borrador" ON "EncuestaVersion" ("EncuestaId") WHERE "Estado" = 'borrador';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE UNIQUE INDEX "IX_EncuestaVersion_EncuestaId_NumeroVersion" ON "EncuestaVersion" ("EncuestaId", "NumeroVersion");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    CREATE UNIQUE INDEX "IX_EncuestaVersion_EncuestaId_Publicada" ON "EncuestaVersion" ("EncuestaId") WHERE "Estado" = 'publicada';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    ALTER TABLE "RiesgoEmpresa" ADD CONSTRAINT "FK_RiesgoEmpresa_Encuesta_EmpresaId_EncuestaId" FOREIGN KEY ("EmpresaId", "EncuestaId") REFERENCES "Encuesta" ("EmpresaId", "Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116195548_EncuestasM3') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261116195548_EncuestasM3', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "PreguntaExploratoria" DROP CONSTRAINT "CK_PreguntaExploratoria_RespuestaBreveSinPeligro";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "PreguntaExploratoria" DROP CONSTRAINT "CK_PreguntaExploratoria_TipoRespuesta";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" DROP CONSTRAINT "CK_EncuestaPregunta_RespuestaBreveSinPeligro";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" DROP CONSTRAINT "CK_EncuestaPregunta_TipoRespuesta";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "PreguntaExploratoria" DROP COLUMN "TipoRespuesta";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" DROP COLUMN "TipoRespuesta";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "PreguntaExploratoria" ADD "TipoRespuestaPreguntaId" uuid NOT NULL DEFAULT '00000000-0000-0000-0000-000000000000';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" ADD "CategoriaRiesgoId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" ADD "EncuestaSeccionId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" ADD "TipoRespuestaPreguntaId" uuid NOT NULL DEFAULT '00000000-0000-0000-0000-000000000000';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    CREATE TABLE "EncuestaSeccion" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "EncuestaVersionId" uuid NOT NULL,
        "Titulo" character varying(200) NOT NULL,
        "Orden" smallint NOT NULL,
        CONSTRAINT "PK_EncuestaSeccion" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_EncuestaSeccion_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "AK_EncuestaSeccion_EncuestaVersionId_Id" UNIQUE ("EncuestaVersionId", "Id"),
        CONSTRAINT "FK_EncuestaSeccion_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_EncuestaSeccion_EncuestaVersion_EmpresaId_EncuestaVersionId" FOREIGN KEY ("EmpresaId", "EncuestaVersionId") REFERENCES "EncuestaVersion" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    CREATE TABLE "TipoRespuestaPregunta" (
        "Id" uuid NOT NULL,
        "Codigo" character varying(40) NOT NULL,
        "Nombre" character varying(80) NOT NULL,
        "InstruccionUi" character varying(300) NOT NULL,
        "RequiereOpciones" boolean NOT NULL,
        "MaxCaracteresRespuesta" smallint,
        "Activo" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_TipoRespuestaPregunta" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    CREATE INDEX "IX_PreguntaExploratoria_TipoRespuestaPreguntaId" ON "PreguntaExploratoria" ("TipoRespuestaPreguntaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "PreguntaExploratoria" ADD CONSTRAINT "CK_PreguntaExploratoria_RespuestaBreveSinPeligro" CHECK ("TipoRespuestaPreguntaId" <> '019b0000-0001-7000-8000-000000000001' OR "PeligroId" IS NULL);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    CREATE INDEX "IX_EncuestaPregunta_CategoriaRiesgoId" ON "EncuestaPregunta" ("CategoriaRiesgoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    CREATE INDEX "IX_EncuestaPregunta_EncuestaSeccionId" ON "EncuestaPregunta" ("EncuestaSeccionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    CREATE INDEX "IX_EncuestaPregunta_TipoRespuestaPreguntaId" ON "EncuestaPregunta" ("TipoRespuestaPreguntaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" ADD CONSTRAINT "CK_EncuestaPregunta_RespuestaBreveSinPeligro" CHECK ("TipoRespuestaPreguntaId" <> '019b0000-0001-7000-8000-000000000001' OR "PeligroId" IS NULL);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    CREATE INDEX "IX_EncuestaSeccion_EmpresaId_EncuestaVersionId" ON "EncuestaSeccion" ("EmpresaId", "EncuestaVersionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    CREATE UNIQUE INDEX "IX_EncuestaSeccion_EncuestaVersionId_Orden" ON "EncuestaSeccion" ("EncuestaVersionId", "Orden");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    CREATE UNIQUE INDEX "IX_TipoRespuestaPregunta_Codigo" ON "TipoRespuestaPregunta" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" ADD CONSTRAINT "FK_EncuestaPregunta_CategoriaRiesgo_CategoriaRiesgoId" FOREIGN KEY ("CategoriaRiesgoId") REFERENCES "CategoriaRiesgo" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" ADD CONSTRAINT "FK_EncuestaPregunta_EncuestaSeccion_EncuestaSeccionId" FOREIGN KEY ("EncuestaSeccionId") REFERENCES "EncuestaSeccion" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "EncuestaPregunta" ADD CONSTRAINT "FK_EncuestaPregunta_TipoRespuestaPregunta_TipoRespuestaPregunt~" FOREIGN KEY ("TipoRespuestaPreguntaId") REFERENCES "TipoRespuestaPregunta" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    ALTER TABLE "PreguntaExploratoria" ADD CONSTRAINT "FK_PreguntaExploratoria_TipoRespuestaPregunta_TipoRespuestaPre~" FOREIGN KEY ("TipoRespuestaPreguntaId") REFERENCES "TipoRespuestaPregunta" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221004_TipoRespuestaYSeccionesEncuesta') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261116221004_TipoRespuestaYSeccionesEncuesta', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221633_QuitarCheckTipoRespuestaFijo') THEN
    ALTER TABLE "PreguntaExploratoria" DROP CONSTRAINT "CK_PreguntaExploratoria_RespuestaBreveSinPeligro";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221633_QuitarCheckTipoRespuestaFijo') THEN
    ALTER TABLE "EncuestaPregunta" DROP CONSTRAINT "CK_EncuestaPregunta_RespuestaBreveSinPeligro";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116221633_QuitarCheckTipoRespuestaFijo') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261116221633_QuitarCheckTipoRespuestaFijo', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE TABLE "ParticipacionEncuesta" (
        "EncuestaId" uuid NOT NULL,
        "VinculoEmpresaId" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "ParticipoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_ParticipacionEncuesta" PRIMARY KEY ("EncuestaId", "VinculoEmpresaId"),
        CONSTRAINT "FK_ParticipacionEncuesta_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_ParticipacionEncuesta_Encuesta_EmpresaId_EncuestaId" FOREIGN KEY ("EmpresaId", "EncuestaId") REFERENCES "Encuesta" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_ParticipacionEncuesta_VinculoEmpresa_EmpresaId_VinculoEmpre~" FOREIGN KEY ("EmpresaId", "VinculoEmpresaId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE TABLE "RespuestaEncuesta" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "EncuestaVersionId" uuid NOT NULL,
        "FechaRespuesta" date NOT NULL,
        CONSTRAINT "PK_RespuestaEncuesta" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_RespuestaEncuesta_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "AK_RespuestaEncuesta_EncuestaVersionId_Id" UNIQUE ("EncuestaVersionId", "Id"),
        CONSTRAINT "FK_RespuestaEncuesta_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_RespuestaEncuesta_EncuestaVersion_EmpresaId_EncuestaVersion~" FOREIGN KEY ("EmpresaId", "EncuestaVersionId") REFERENCES "EncuestaVersion" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE TABLE "DetalleRespuesta" (
        "RespuestaEncuestaId" uuid NOT NULL,
        "EncuestaPreguntaId" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "EncuestaOpcionId" uuid,
        "TextoLibre" text,
        CONSTRAINT "PK_DetalleRespuesta" PRIMARY KEY ("RespuestaEncuestaId", "EncuestaPreguntaId"),
        CONSTRAINT "AK_DetalleRespuesta_EmpresaId_RespuestaEncuestaId_EncuestaPreg~" UNIQUE ("EmpresaId", "RespuestaEncuestaId", "EncuestaPreguntaId"),
        CONSTRAINT "CK_DetalleRespuesta_ValorUnico" CHECK (("EncuestaOpcionId" IS NULL OR "TextoLibre" IS NULL)),
        CONSTRAINT "FK_DetalleRespuesta_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_DetalleRespuesta_EncuestaOpcion_EncuestaPreguntaId_Encuesta~" FOREIGN KEY ("EncuestaPreguntaId", "EncuestaOpcionId") REFERENCES "EncuestaOpcion" ("EncuestaPreguntaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_DetalleRespuesta_EncuestaPregunta_EmpresaId_EncuestaPregunt~" FOREIGN KEY ("EmpresaId", "EncuestaPreguntaId") REFERENCES "EncuestaPregunta" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_DetalleRespuesta_RespuestaEncuesta_EmpresaId_RespuestaEncue~" FOREIGN KEY ("EmpresaId", "RespuestaEncuestaId") REFERENCES "RespuestaEncuesta" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE TABLE "DetalleRespuestaOpcion" (
        "RespuestaEncuestaId" uuid NOT NULL,
        "EncuestaPreguntaId" uuid NOT NULL,
        "EncuestaOpcionId" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        CONSTRAINT "PK_DetalleRespuestaOpcion" PRIMARY KEY ("RespuestaEncuestaId", "EncuestaPreguntaId", "EncuestaOpcionId"),
        CONSTRAINT "FK_DetalleRespuestaOpcion_DetalleRespuesta_EmpresaId_Respuesta~" FOREIGN KEY ("EmpresaId", "RespuestaEncuestaId", "EncuestaPreguntaId") REFERENCES "DetalleRespuesta" ("EmpresaId", "RespuestaEncuestaId", "EncuestaPreguntaId") ON DELETE RESTRICT,
        CONSTRAINT "FK_DetalleRespuestaOpcion_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_DetalleRespuestaOpcion_EncuestaOpcion_EncuestaPreguntaId_En~" FOREIGN KEY ("EncuestaPreguntaId", "EncuestaOpcionId") REFERENCES "EncuestaOpcion" ("EncuestaPreguntaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE INDEX "IX_DetalleRespuesta_EmpresaId_EncuestaPreguntaId" ON "DetalleRespuesta" ("EmpresaId", "EncuestaPreguntaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE INDEX "IX_DetalleRespuesta_EncuestaPreguntaId_EncuestaOpcionId" ON "DetalleRespuesta" ("EncuestaPreguntaId", "EncuestaOpcionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE INDEX "IX_DetalleRespuestaOpcion_EmpresaId_RespuestaEncuestaId_Encues~" ON "DetalleRespuestaOpcion" ("EmpresaId", "RespuestaEncuestaId", "EncuestaPreguntaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE INDEX "IX_DetalleRespuestaOpcion_EncuestaPreguntaId_EncuestaOpcionId" ON "DetalleRespuestaOpcion" ("EncuestaPreguntaId", "EncuestaOpcionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE INDEX "IX_ParticipacionEncuesta_EmpresaId_EncuestaId" ON "ParticipacionEncuesta" ("EmpresaId", "EncuestaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE INDEX "IX_ParticipacionEncuesta_EmpresaId_VinculoEmpresaId" ON "ParticipacionEncuesta" ("EmpresaId", "VinculoEmpresaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    CREATE INDEX "IX_RespuestaEncuesta_EmpresaId_EncuestaVersionId" ON "RespuestaEncuesta" ("EmpresaId", "EncuestaVersionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116224939_EncuestasRespuestasM3') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261116224939_EncuestasRespuestasM3', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122192425_EventosM6Hu047') THEN
    CREATE TABLE "Accidente" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "Tipo" character varying(25) NOT NULL,
        "EstadoEnfermedad" character varying(15),
        "EsGrave" boolean NOT NULL DEFAULT FALSE,
        "FechaHoraEvento" timestamp with time zone NOT NULL,
        "Lugar" character varying(200),
        "Descripcion" text NOT NULL,
        "RegistradoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        "Estado" character varying(16) NOT NULL,
        "CerradoEn" timestamp with time zone,
        "DescartadoPorId" uuid,
        "MotivoDescarte" text,
        "DescartadoEn" timestamp with time zone,
        CONSTRAINT "PK_Accidente" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_Accidente_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_Accidente_CerradoEn" CHECK (("CerradoEn" IS NOT NULL) = ("Estado" = 'cerrado')),
        CONSTRAINT "CK_Accidente_Descarte" CHECK (("DescartadoPorId" IS NOT NULL AND "DescartadoEn" IS NOT NULL) = ("Estado" = 'descartado')),
        CONSTRAINT "CK_Accidente_Estado" CHECK ("Estado" IN ('abierto', 'en_investigacion', 'cerrado', 'descartado')),
        CONSTRAINT "CK_Accidente_EstadoEnfermedad" CHECK ("EstadoEnfermedad" IN ('sospechosa', 'diagnosticada')),
        CONSTRAINT "CK_Accidente_EstadoEnfermedadSegunTipo" CHECK (("EstadoEnfermedad" IS NOT NULL) = ("Tipo" = 'enfermedad_profesional')),
        CONSTRAINT "CK_Accidente_MotivoDescarte" CHECK ("MotivoDescarte" IS NULL OR "Estado" = 'descartado'),
        CONSTRAINT "CK_Accidente_Tipo" CHECK ("Tipo" IN ('accidente', 'incidente', 'enfermedad_profesional', 'condicion_insegura')),
        CONSTRAINT "FK_Accidente_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Accidente_VinculoEmpresa_EmpresaId_DescartadoPorId" FOREIGN KEY ("EmpresaId", "DescartadoPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122192425_EventosM6Hu047') THEN
    CREATE INDEX "IX_Accidente_EmpresaId_DescartadoPorId" ON "Accidente" ("EmpresaId", "DescartadoPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122192425_EventosM6Hu047') THEN
    CREATE INDEX "IX_Accidente_EmpresaId_FechaHoraEvento" ON "Accidente" ("EmpresaId", "FechaHoraEvento");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122192425_EventosM6Hu047') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261122192425_EventosM6Hu047', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124045631_ControlPlantillaHu039') THEN
    ALTER TABLE "Control" ADD "PlantillaTareaId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124045631_ControlPlantillaHu039') THEN
    CREATE INDEX "IX_Control_PlantillaTareaId" ON "Control" ("PlantillaTareaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124045631_ControlPlantillaHu039') THEN
    CREATE UNIQUE INDEX "IX_Control_RiesgoEmpresaId_PlantillaTareaId" ON "Control" ("RiesgoEmpresaId", "PlantillaTareaId") WHERE "PlantillaTareaId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124045631_ControlPlantillaHu039') THEN
    ALTER TABLE "Control" ADD CONSTRAINT "FK_Control_PlantillaTarea_PlantillaTareaId" FOREIGN KEY ("PlantillaTareaId") REFERENCES "PlantillaTarea" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124045631_ControlPlantillaHu039') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261124045631_ControlPlantillaHu039', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE TABLE "Tarea" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "Titulo" character varying(200) NOT NULL,
        "Descripcion" text,
        "Estado" character varying(12) NOT NULL,
        "Prioridad" smallint NOT NULL,
        "ResponsableId" uuid,
        "FechaLimite" date,
        "RequiereEvidencia" boolean NOT NULL DEFAULT FALSE,
        "PlantillaTareaId" uuid,
        "RiesgoEmpresaId" uuid,
        "ControlId" uuid,
        "AccidenteId" uuid,
        "CreadaPorId" uuid NOT NULL,
        "CreadaEn" timestamp with time zone NOT NULL DEFAULT (now()),
        "CompletadaEn" timestamp with time zone,
        CONSTRAINT "PK_Tarea" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_Tarea_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_Tarea_CompletadaEn" CHECK (("CompletadaEn" IS NOT NULL) = ("Estado" = 'completada')),
        CONSTRAINT "CK_Tarea_ControlConRiesgo" CHECK ("ControlId" IS NULL OR "RiesgoEmpresaId" IS NOT NULL),
        CONSTRAINT "CK_Tarea_Estado" CHECK ("Estado" IN ('pendiente', 'en_progreso', 'completada', 'cancelada')),
        CONSTRAINT "CK_Tarea_IniciadaConResponsable" CHECK ("Estado" NOT IN ('en_progreso', 'completada') OR ("ResponsableId" IS NOT NULL AND "FechaLimite" IS NOT NULL)),
        CONSTRAINT "CK_Tarea_Prioridad" CHECK ("Prioridad" BETWEEN 1 AND 3),
        CONSTRAINT "CK_Tarea_UnOrigen" CHECK ("RiesgoEmpresaId" IS NULL OR "AccidenteId" IS NULL),
        CONSTRAINT "FK_Tarea_Accidente_EmpresaId_AccidenteId" FOREIGN KEY ("EmpresaId", "AccidenteId") REFERENCES "Accidente" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Tarea_Control_RiesgoEmpresaId_ControlId" FOREIGN KEY ("RiesgoEmpresaId", "ControlId") REFERENCES "Control" ("RiesgoEmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Tarea_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Tarea_PlantillaTarea_PlantillaTareaId" FOREIGN KEY ("PlantillaTareaId") REFERENCES "PlantillaTarea" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Tarea_RiesgoEmpresa_EmpresaId_RiesgoEmpresaId" FOREIGN KEY ("EmpresaId", "RiesgoEmpresaId") REFERENCES "RiesgoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Tarea_VinculoEmpresa_EmpresaId_CreadaPorId" FOREIGN KEY ("EmpresaId", "CreadaPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Tarea_VinculoEmpresa_EmpresaId_ResponsableId" FOREIGN KEY ("EmpresaId", "ResponsableId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE UNIQUE INDEX "IX_Tarea_ControlId" ON "Tarea" ("ControlId") WHERE "ControlId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE INDEX "IX_Tarea_EmpresaId_AccidenteId" ON "Tarea" ("EmpresaId", "AccidenteId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE INDEX "IX_Tarea_EmpresaId_CreadaPorId" ON "Tarea" ("EmpresaId", "CreadaPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE INDEX "IX_Tarea_EmpresaId_Estado_Prioridad" ON "Tarea" ("EmpresaId", "Estado", "Prioridad");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE INDEX "IX_Tarea_EmpresaId_ResponsableId" ON "Tarea" ("EmpresaId", "ResponsableId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE INDEX "IX_Tarea_EmpresaId_RiesgoEmpresaId" ON "Tarea" ("EmpresaId", "RiesgoEmpresaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE INDEX "IX_Tarea_PlantillaTareaId" ON "Tarea" ("PlantillaTareaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE INDEX "IX_Tarea_RiesgoEmpresaId_ControlId" ON "Tarea" ("RiesgoEmpresaId", "ControlId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    CREATE UNIQUE INDEX "IX_Tarea_RiesgoEmpresaId_PlantillaTareaId" ON "Tarea" ("RiesgoEmpresaId", "PlantillaTareaId") WHERE "RiesgoEmpresaId" IS NOT NULL AND "PlantillaTareaId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124055024_TareaPlanHu042') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261124055024_TareaPlanHu042', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124161012_InvestigacionAccidenteHu049') THEN
    CREATE TABLE "InvestigacionAccidente" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "AccidenteId" uuid NOT NULL,
        "CausasInmediatas" text NOT NULL,
        "CausasBasicas" text NOT NULL,
        "Conclusiones" text,
        "InvestigadaPorId" uuid NOT NULL,
        "FechaInvestigacion" date NOT NULL,
        CONSTRAINT "PK_InvestigacionAccidente" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_InvestigacionAccidente_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "FK_InvestigacionAccidente_Accidente_EmpresaId_AccidenteId" FOREIGN KEY ("EmpresaId", "AccidenteId") REFERENCES "Accidente" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_InvestigacionAccidente_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_InvestigacionAccidente_VinculoEmpresa_EmpresaId_Investigada~" FOREIGN KEY ("EmpresaId", "InvestigadaPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124161012_InvestigacionAccidenteHu049') THEN
    CREATE UNIQUE INDEX "IX_InvestigacionAccidente_EmpresaId_AccidenteId" ON "InvestigacionAccidente" ("EmpresaId", "AccidenteId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124161012_InvestigacionAccidenteHu049') THEN
    CREATE INDEX "IX_InvestigacionAccidente_EmpresaId_InvestigadaPorId" ON "InvestigacionAccidente" ("EmpresaId", "InvestigadaPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124161012_InvestigacionAccidenteHu049') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261124161012_InvestigacionAccidenteHu049', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124170242_RiesgoEventoHu051') THEN
    ALTER TABLE "RiesgoEmpresa" ADD "AccidenteId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124170242_RiesgoEventoHu051') THEN
    ALTER TABLE "EvaluacionRiesgo" ADD "AccidenteId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124170242_RiesgoEventoHu051') THEN
    CREATE INDEX "IX_RiesgoEmpresa_EmpresaId_AccidenteId" ON "RiesgoEmpresa" ("EmpresaId", "AccidenteId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124170242_RiesgoEventoHu051') THEN
    ALTER TABLE "RiesgoEmpresa" ADD CONSTRAINT "CK_RiesgoEmpresa_UnSoloOrigen" CHECK ("EncuestaId" IS NULL OR "AccidenteId" IS NULL);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124170242_RiesgoEventoHu051') THEN
    CREATE INDEX "IX_EvaluacionRiesgo_EmpresaId_AccidenteId" ON "EvaluacionRiesgo" ("EmpresaId", "AccidenteId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124170242_RiesgoEventoHu051') THEN
    ALTER TABLE "EvaluacionRiesgo" ADD CONSTRAINT "CK_EvaluacionRiesgo_AccidenteSoloInicial" CHECK ("AccidenteId" IS NULL OR "Tipo" = 'inicial');
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124170242_RiesgoEventoHu051') THEN
    ALTER TABLE "EvaluacionRiesgo" ADD CONSTRAINT "FK_EvaluacionRiesgo_Accidente_EmpresaId_AccidenteId" FOREIGN KEY ("EmpresaId", "AccidenteId") REFERENCES "Accidente" ("EmpresaId", "Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124170242_RiesgoEventoHu051') THEN
    ALTER TABLE "RiesgoEmpresa" ADD CONSTRAINT "FK_RiesgoEmpresa_Accidente_EmpresaId_AccidenteId" FOREIGN KEY ("EmpresaId", "AccidenteId") REFERENCES "Accidente" ("EmpresaId", "Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124170242_RiesgoEventoHu051') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261124170242_RiesgoEventoHu051', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124205604_AgregarNotificaciones') THEN
    CREATE TABLE "Notificacion" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "DestinatarioId" uuid NOT NULL,
        "Tipo" character varying(20) NOT NULL,
        "Titulo" character varying(200) NOT NULL,
        "Mensaje" text NOT NULL,
        "VersionDocumentoId" uuid,
        "TareaId" uuid,
        "CreadaEn" timestamp with time zone NOT NULL DEFAULT (now()),
        "LeidaEn" timestamp with time zone,
        "CorreoEstado" character varying(10) NOT NULL,
        "CorreoIntentos" smallint NOT NULL DEFAULT 0,
        "CorreoProximoIntentoEn" timestamp with time zone,
        "CorreoEnviadoEn" timestamp with time zone,
        "CorreoUltimoError" text,
        CONSTRAINT "PK_Notificacion" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_Notificacion_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_Notificacion_CorreoEnviadoEn" CHECK (("CorreoEnviadoEn" IS NOT NULL) = ("CorreoEstado" = 'enviado')),
        CONSTRAINT "CK_Notificacion_CorreoEstado" CHECK ("CorreoEstado" IN ('pendiente', 'enviado', 'fallido')),
        CONSTRAINT "CK_Notificacion_CorreoIntentos" CHECK ("CorreoIntentos" >= 0),
        CONSTRAINT "CK_Notificacion_Origen" CHECK (("Tipo" = 'politica_publicada' AND "VersionDocumentoId" IS NOT NULL AND "TareaId" IS NULL) OR ("Tipo" = 'tarea_asignada' AND "TareaId" IS NOT NULL AND "VersionDocumentoId" IS NULL)),
        CONSTRAINT "CK_Notificacion_Tipo" CHECK ("Tipo" IN ('politica_publicada', 'tarea_asignada')),
        CONSTRAINT "FK_Notificacion_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Notificacion_Tarea_EmpresaId_TareaId" FOREIGN KEY ("EmpresaId", "TareaId") REFERENCES "Tarea" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Notificacion_VinculoEmpresa_EmpresaId_DestinatarioId" FOREIGN KEY ("EmpresaId", "DestinatarioId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124205604_AgregarNotificaciones') THEN
    CREATE INDEX "IX_Notificacion_CorreoProximoIntentoEn" ON "Notificacion" ("CorreoProximoIntentoEn") WHERE "CorreoEstado" = 'pendiente';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124205604_AgregarNotificaciones') THEN
    CREATE INDEX "IX_Notificacion_EmpresaId_DestinatarioId_LeidaEn" ON "Notificacion" ("EmpresaId", "DestinatarioId", "LeidaEn");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124205604_AgregarNotificaciones') THEN
    CREATE INDEX "IX_Notificacion_EmpresaId_TareaId" ON "Notificacion" ("EmpresaId", "TareaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124205604_AgregarNotificaciones') THEN
    CREATE UNIQUE INDEX "IX_Notificacion_VersionDocumentoId_DestinatarioId" ON "Notificacion" ("VersionDocumentoId", "DestinatarioId") WHERE "VersionDocumentoId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261124205604_AgregarNotificaciones') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261124205604_AgregarNotificaciones', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125171318_AccesoProveedor') THEN
    ALTER TABLE "Acceso" ALTER COLUMN "PasswordHash" DROP NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125171318_AccesoProveedor') THEN
    CREATE TABLE "AccesoProveedor" (
        "Id" uuid NOT NULL,
        "AccesoId" uuid NOT NULL,
        "Proveedor" character varying(20) NOT NULL,
        "ProveedorUserId" character varying(255) NOT NULL,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_AccesoProveedor" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_AccesoProveedor_Proveedor" CHECK ("Proveedor" IN ('microsoft')),
        CONSTRAINT "FK_AccesoProveedor_Acceso_AccesoId" FOREIGN KEY ("AccesoId") REFERENCES "Acceso" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125171318_AccesoProveedor') THEN
    CREATE UNIQUE INDEX "IX_AccesoProveedor_AccesoId_Proveedor" ON "AccesoProveedor" ("AccesoId", "Proveedor");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125171318_AccesoProveedor') THEN
    CREATE UNIQUE INDEX "IX_AccesoProveedor_Proveedor_ProveedorUserId" ON "AccesoProveedor" ("Proveedor", "ProveedorUserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125171318_AccesoProveedor') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261125171318_AccesoProveedor', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125175232_VerificacionCorreoMicrosoft') THEN
    CREATE TABLE "VerificacionCorreoMicrosoft" (
        "Id" uuid NOT NULL,
        "Email" character varying(254) NOT NULL,
        "ProveedorUserId" character varying(255) NOT NULL,
        "CodigoHash" character varying(64) NOT NULL,
        "Intentos" smallint NOT NULL DEFAULT 0,
        "ExpiraEn" timestamp with time zone NOT NULL,
        "EnviosEnVentana" smallint NOT NULL DEFAULT 0,
        "VentanaEnviosExpiraEn" timestamp with time zone NOT NULL,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_VerificacionCorreoMicrosoft" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125175232_VerificacionCorreoMicrosoft') THEN
    CREATE UNIQUE INDEX "IX_VerificacionCorreoMicrosoft_Email_ProveedorUserId" ON "VerificacionCorreoMicrosoft" ("Email", "ProveedorUserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125175232_VerificacionCorreoMicrosoft') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261125175232_VerificacionCorreoMicrosoft', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE TABLE "Documento" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "PlantillaDocumentoId" uuid,
        "Titulo" character varying(200) NOT NULL,
        "TipoDocumento" character varying(15) NOT NULL,
        "CreadoPorId" uuid NOT NULL,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_Documento" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_Documento_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_Documento_TipoDocumento" CHECK ("TipoDocumento" IN ('politica', 'procedimiento')),
        CONSTRAINT "FK_Documento_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Documento_PlantillaDocumento_PlantillaDocumentoId" FOREIGN KEY ("PlantillaDocumentoId") REFERENCES "PlantillaDocumento" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Documento_VinculoEmpresa_EmpresaId_CreadoPorId" FOREIGN KEY ("EmpresaId", "CreadoPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE TABLE "VersionDocumento" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "DocumentoId" uuid NOT NULL,
        "NumeroVersion" integer NOT NULL,
        "Contenido" text NOT NULL,
        "Estado" character varying(11) NOT NULL,
        "CreadaPorId" uuid NOT NULL,
        "CreadaEn" timestamp with time zone NOT NULL DEFAULT (now()),
        "AprobadaPorId" uuid,
        "AprobadaEn" timestamp with time zone,
        CONSTRAINT "PK_VersionDocumento" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_VersionDocumento_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_VersionDocumento_Aprobacion" CHECK ("Estado" = 'borrador' OR ("AprobadaPorId" IS NOT NULL AND "AprobadaEn" IS NOT NULL)),
        CONSTRAINT "CK_VersionDocumento_Estado" CHECK ("Estado" IN ('borrador', 'vigente', 'reemplazada')),
        CONSTRAINT "CK_VersionDocumento_NumeroVersion" CHECK ("NumeroVersion" >= 1),
        CONSTRAINT "FK_VersionDocumento_Documento_EmpresaId_DocumentoId" FOREIGN KEY ("EmpresaId", "DocumentoId") REFERENCES "Documento" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_VersionDocumento_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_VersionDocumento_VinculoEmpresa_EmpresaId_AprobadaPorId" FOREIGN KEY ("EmpresaId", "AprobadaPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_VersionDocumento_VinculoEmpresa_EmpresaId_CreadaPorId" FOREIGN KEY ("EmpresaId", "CreadaPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE INDEX "IX_Notificacion_EmpresaId_VersionDocumentoId" ON "Notificacion" ("EmpresaId", "VersionDocumentoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE INDEX "IX_Documento_EmpresaId_CreadoPorId" ON "Documento" ("EmpresaId", "CreadoPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE INDEX "IX_Documento_PlantillaDocumentoId" ON "Documento" ("PlantillaDocumentoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE UNIQUE INDEX "IX_VersionDocumento_DocumentoId_Borrador" ON "VersionDocumento" ("DocumentoId") WHERE "Estado" = 'borrador';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE UNIQUE INDEX "IX_VersionDocumento_DocumentoId_NumeroVersion" ON "VersionDocumento" ("DocumentoId", "NumeroVersion");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE UNIQUE INDEX "IX_VersionDocumento_DocumentoId_Vigente" ON "VersionDocumento" ("DocumentoId") WHERE "Estado" = 'vigente';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE INDEX "IX_VersionDocumento_EmpresaId_AprobadaPorId" ON "VersionDocumento" ("EmpresaId", "AprobadaPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE INDEX "IX_VersionDocumento_EmpresaId_CreadaPorId" ON "VersionDocumento" ("EmpresaId", "CreadaPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    CREATE INDEX "IX_VersionDocumento_EmpresaId_DocumentoId" ON "VersionDocumento" ("EmpresaId", "DocumentoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    ALTER TABLE "Notificacion" ADD CONSTRAINT "FK_Notificacion_VersionDocumento_EmpresaId_VersionDocumentoId" FOREIGN KEY ("EmpresaId", "VersionDocumentoId") REFERENCES "VersionDocumento" ("EmpresaId", "Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125191543_DocumentosHu070') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261125191543_DocumentosHu070', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126154815_AgregarRegistroAuditoriaHu099') THEN
    CREATE TABLE "RegistroAuditoria" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "VinculoEmpresaId" uuid,
        "StaffPlataformaId" uuid,
        "Accion" character varying(50) NOT NULL,
        "Entidad" character varying(60) NOT NULL,
        "EntidadId" uuid NOT NULL,
        "Fecha" timestamp with time zone NOT NULL DEFAULT (now()),
        "Detalle" jsonb,
        CONSTRAINT "PK_RegistroAuditoria" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_RegistroAuditoria_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "CK_RegistroAuditoria_AutorExcluyente" CHECK ("VinculoEmpresaId" IS NULL OR "StaffPlataformaId" IS NULL),
        CONSTRAINT "FK_RegistroAuditoria_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_RegistroAuditoria_StaffPlataforma_StaffPlataformaId" FOREIGN KEY ("StaffPlataformaId") REFERENCES "StaffPlataforma" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_RegistroAuditoria_VinculoEmpresa_EmpresaId_VinculoEmpresaId" FOREIGN KEY ("EmpresaId", "VinculoEmpresaId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126154815_AgregarRegistroAuditoriaHu099') THEN
    CREATE INDEX "IX_RegistroAuditoria_EmpresaId_Fecha" ON "RegistroAuditoria" ("EmpresaId", "Fecha" DESC);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126154815_AgregarRegistroAuditoriaHu099') THEN
    CREATE INDEX "IX_RegistroAuditoria_EmpresaId_VinculoEmpresaId" ON "RegistroAuditoria" ("EmpresaId", "VinculoEmpresaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126154815_AgregarRegistroAuditoriaHu099') THEN
    CREATE INDEX "IX_RegistroAuditoria_Entidad_EntidadId" ON "RegistroAuditoria" ("Entidad", "EntidadId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126154815_AgregarRegistroAuditoriaHu099') THEN
    CREATE INDEX "IX_RegistroAuditoria_StaffPlataformaId" ON "RegistroAuditoria" ("StaffPlataformaId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126154815_AgregarRegistroAuditoriaHu099') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261126154815_AgregarRegistroAuditoriaHu099', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261127091516_GeneralizarVerificacionCorreoYNotificacionesInmediatas') THEN
    DROP TABLE "VerificacionCorreoMicrosoft";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261127091516_GeneralizarVerificacionCorreoYNotificacionesInmediatas') THEN
    ALTER TABLE "Notificacion" DROP CONSTRAINT "CK_Notificacion_CorreoEstado";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261127091516_GeneralizarVerificacionCorreoYNotificacionesInmediatas') THEN
    ALTER TABLE "Acceso" DROP COLUMN "DebeCambiarPassword";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261127091516_GeneralizarVerificacionCorreoYNotificacionesInmediatas') THEN
    CREATE TABLE "VerificacionCorreo" (
        "Id" uuid NOT NULL,
        "Proposito" character varying(20) NOT NULL,
        "Email" character varying(254) NOT NULL,
        "ProveedorUserId" character varying(255),
        "AccesoId" uuid,
        "CodigoHash" character varying(64) NOT NULL,
        "Intentos" smallint NOT NULL DEFAULT 0,
        "ExpiraEn" timestamp with time zone NOT NULL,
        "EnviosEnVentana" smallint NOT NULL DEFAULT 0,
        "VentanaEnviosExpiraEn" timestamp with time zone NOT NULL,
        "CreadoEn" timestamp with time zone NOT NULL DEFAULT (now()),
        CONSTRAINT "PK_VerificacionCorreo" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_VerificacionCorreo_Proposito" CHECK (("Proposito" = 'microsoft' AND "ProveedorUserId" IS NOT NULL AND "AccesoId" IS NULL) OR ("Proposito" = 'activacion_cuenta' AND "AccesoId" IS NOT NULL AND "ProveedorUserId" IS NULL)),
        CONSTRAINT "FK_VerificacionCorreo_Acceso_AccesoId" FOREIGN KEY ("AccesoId") REFERENCES "Acceso" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261127091516_GeneralizarVerificacionCorreoYNotificacionesInmediatas') THEN
    ALTER TABLE "Notificacion" ADD CONSTRAINT "CK_Notificacion_CorreoEstado" CHECK ("CorreoEstado" IN ('pendiente', 'enviado', 'fallido', 'en_proceso'));
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261127091516_GeneralizarVerificacionCorreoYNotificacionesInmediatas') THEN
    CREATE UNIQUE INDEX "IX_VerificacionCorreo_AccesoId" ON "VerificacionCorreo" ("AccesoId") WHERE "AccesoId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261127091516_GeneralizarVerificacionCorreoYNotificacionesInmediatas') THEN
    CREATE UNIQUE INDEX "IX_VerificacionCorreo_Email_ProveedorUserId" ON "VerificacionCorreo" ("Email", "ProveedorUserId") WHERE "ProveedorUserId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261127091516_GeneralizarVerificacionCorreoYNotificacionesInmediatas') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261127091516_GeneralizarVerificacionCorreoYNotificacionesInmediatas', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE TABLE "TipoArchivo" (
        "Id" uuid NOT NULL,
        "Codigo" character varying(50) NOT NULL,
        "Nombre" character varying(100) NOT NULL,
        "Recurso" character varying(15) NOT NULL,
        "TiposContenido" text[] NOT NULL,
        "TamanoMaximoMb" integer NOT NULL,
        "MaximoPorRecurso" integer,
        "Activo" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_TipoArchivo" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_TipoArchivoCatalogo_Recurso" CHECK ("Recurso" IN ('tarea', 'accidente', 'documento', 'vinculo'))
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE TABLE "Archivo" (
        "Id" uuid NOT NULL,
        "EmpresaId" uuid NOT NULL,
        "TipoArchivoId" uuid NOT NULL,
        "ClaveObjeto" character varying(500) NOT NULL,
        "NombreOriginal" character varying(260) NOT NULL,
        "TipoContenido" character varying(100) NOT NULL,
        "TamanoBytes" bigint NOT NULL,
        "HashSha256" character varying(64) NOT NULL,
        "SubidoPorId" uuid,
        "FechaSubida" timestamp with time zone NOT NULL DEFAULT (now()),
        "Activo" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_Archivo" PRIMARY KEY ("Id"),
        CONSTRAINT "AK_Archivo_EmpresaId_Id" UNIQUE ("EmpresaId", "Id"),
        CONSTRAINT "FK_Archivo_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Archivo_TipoArchivo_TipoArchivoId" FOREIGN KEY ("TipoArchivoId") REFERENCES "TipoArchivo" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Archivo_VinculoEmpresa_EmpresaId_SubidoPorId" FOREIGN KEY ("EmpresaId", "SubidoPorId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE TABLE "ArchivoAccidente" (
        "EmpresaId" uuid NOT NULL,
        "AccidenteId" uuid NOT NULL,
        "ArchivoId" uuid NOT NULL,
        CONSTRAINT "PK_ArchivoAccidente" PRIMARY KEY ("EmpresaId", "AccidenteId", "ArchivoId"),
        CONSTRAINT "FK_ArchivoAccidente_Accidente_EmpresaId_AccidenteId" FOREIGN KEY ("EmpresaId", "AccidenteId") REFERENCES "Accidente" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_ArchivoAccidente_Archivo_EmpresaId_ArchivoId" FOREIGN KEY ("EmpresaId", "ArchivoId") REFERENCES "Archivo" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE TABLE "ArchivoDocumento" (
        "EmpresaId" uuid NOT NULL,
        "DocumentoId" uuid NOT NULL,
        "ArchivoId" uuid NOT NULL,
        CONSTRAINT "PK_ArchivoDocumento" PRIMARY KEY ("EmpresaId", "DocumentoId", "ArchivoId"),
        CONSTRAINT "FK_ArchivoDocumento_Archivo_EmpresaId_ArchivoId" FOREIGN KEY ("EmpresaId", "ArchivoId") REFERENCES "Archivo" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_ArchivoDocumento_Documento_EmpresaId_DocumentoId" FOREIGN KEY ("EmpresaId", "DocumentoId") REFERENCES "Documento" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE TABLE "ArchivoTarea" (
        "EmpresaId" uuid NOT NULL,
        "TareaId" uuid NOT NULL,
        "ArchivoId" uuid NOT NULL,
        CONSTRAINT "PK_ArchivoTarea" PRIMARY KEY ("EmpresaId", "TareaId", "ArchivoId"),
        CONSTRAINT "FK_ArchivoTarea_Archivo_EmpresaId_ArchivoId" FOREIGN KEY ("EmpresaId", "ArchivoId") REFERENCES "Archivo" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_ArchivoTarea_Tarea_EmpresaId_TareaId" FOREIGN KEY ("EmpresaId", "TareaId") REFERENCES "Tarea" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE TABLE "ArchivoVinculo" (
        "EmpresaId" uuid NOT NULL,
        "VinculoEmpresaId" uuid NOT NULL,
        "ArchivoId" uuid NOT NULL,
        CONSTRAINT "PK_ArchivoVinculo" PRIMARY KEY ("EmpresaId", "VinculoEmpresaId", "ArchivoId"),
        CONSTRAINT "FK_ArchivoVinculo_Archivo_EmpresaId_ArchivoId" FOREIGN KEY ("EmpresaId", "ArchivoId") REFERENCES "Archivo" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_ArchivoVinculo_VinculoEmpresa_EmpresaId_VinculoEmpresaId" FOREIGN KEY ("EmpresaId", "VinculoEmpresaId") REFERENCES "VinculoEmpresa" ("EmpresaId", "Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE INDEX "IX_Archivo_EmpresaId_SubidoPorId" ON "Archivo" ("EmpresaId", "SubidoPorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE INDEX "IX_Archivo_EmpresaId_TipoArchivoId_Activo" ON "Archivo" ("EmpresaId", "TipoArchivoId", "Activo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE INDEX "IX_Archivo_TipoArchivoId" ON "Archivo" ("TipoArchivoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE INDEX "IX_ArchivoAccidente_EmpresaId_ArchivoId" ON "ArchivoAccidente" ("EmpresaId", "ArchivoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE INDEX "IX_ArchivoDocumento_EmpresaId_ArchivoId" ON "ArchivoDocumento" ("EmpresaId", "ArchivoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE INDEX "IX_ArchivoTarea_EmpresaId_ArchivoId" ON "ArchivoTarea" ("EmpresaId", "ArchivoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE INDEX "IX_ArchivoVinculo_EmpresaId_ArchivoId" ON "ArchivoVinculo" ("EmpresaId", "ArchivoId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    CREATE UNIQUE INDEX "IX_TipoArchivo_Codigo" ON "TipoArchivo" ("Codigo");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128173727_ArchivosYEnlaces') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261128173727_ArchivosYEnlaces', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128235152_IndiceTareasPorFechaLimite') THEN
    CREATE INDEX "IX_Tarea_EmpresaId_FechaLimite" ON "Tarea" ("EmpresaId", "FechaLimite") WHERE "Estado" IN ('pendiente', 'en_progreso');
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128235152_IndiceTareasPorFechaLimite') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261128235152_IndiceTareasPorFechaLimite', '10.0.14');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261129203918_MarcaEmpresa') THEN
    ALTER TABLE "TipoArchivo" DROP CONSTRAINT "CK_TipoArchivoCatalogo_Recurso";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261129203918_MarcaEmpresa') THEN
    ALTER TABLE "Empresa" ADD "ColorMarca" character(7);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261129203918_MarcaEmpresa') THEN
    CREATE TABLE "ArchivoEmpresa" (
        "EmpresaId" uuid NOT NULL,
        "ArchivoId" uuid NOT NULL,
        CONSTRAINT "PK_ArchivoEmpresa" PRIMARY KEY ("EmpresaId", "ArchivoId"),
        CONSTRAINT "FK_ArchivoEmpresa_Archivo_EmpresaId_ArchivoId" FOREIGN KEY ("EmpresaId", "ArchivoId") REFERENCES "Archivo" ("EmpresaId", "Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_ArchivoEmpresa_Empresa_EmpresaId" FOREIGN KEY ("EmpresaId") REFERENCES "Empresa" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261129203918_MarcaEmpresa') THEN
    ALTER TABLE "TipoArchivo" ADD CONSTRAINT "CK_TipoArchivoCatalogo_Recurso" CHECK ("Recurso" IN ('tarea', 'accidente', 'documento', 'vinculo', 'empresa'));
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261129203918_MarcaEmpresa') THEN
    ALTER TABLE "Empresa" ADD CONSTRAINT "CK_Empresa_ColorMarca" CHECK ("ColorMarca" ~ '^#[0-9A-F]{6}$');
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261129203918_MarcaEmpresa') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261129203918_MarcaEmpresa', '10.0.14');
    END IF;
END $EF$;
COMMIT;

