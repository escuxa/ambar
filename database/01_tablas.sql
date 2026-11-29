-- TABLAS
-- ============================================================
CREATE TABLE Carreras (
    id_carrera  INT PRIMARY KEY IDENTITY(1,1),
    clave       VARCHAR(20)  NOT NULL UNIQUE,
    nombre      VARCHAR(120) NOT NULL
);
CREATE TABLE Estudiantes (
    id_estudiante  INT PRIMARY KEY IDENTITY(1,1),
    numero_control VARCHAR(20)  NOT NULL UNIQUE,
    password_hash  VARCHAR(256) NOT NULL,
    nombre         VARCHAR(60)  NOT NULL,
    apellido_p     VARCHAR(40)  NOT NULL,
    apellido_m     VARCHAR(40),
    email          VARCHAR(100),
    id_carrera     INT NOT NULL REFERENCES Carreras(id_carrera),
    semestre       INT          DEFAULT 1,
    estatus        VARCHAR(20)  DEFAULT 'VIGENTE',
    ingreso        VARCHAR(20),
    creditos_acum  INT          DEFAULT 0,
    creditos_total INT          DEFAULT 260,
    prom_sin_rep   DECIMAL(5,2) DEFAULT 0,
    prom_con_rep   DECIMAL(5,2) DEFAULT 0,
    prom_ult_sem   DECIMAL(5,2) DEFAULT 0
);
CREATE TABLE Maestros (
    id_maestro   INT PRIMARY KEY IDENTITY(1,1),
    nombre       VARCHAR(100) NOT NULL,
    email        VARCHAR(100),
    departamento VARCHAR(80)
);
CREATE TABLE Materias (
    id_materia    INT PRIMARY KEY IDENTITY(1,1),
    clave         VARCHAR(20)  NOT NULL UNIQUE,
    nombre        VARCHAR(100) NOT NULL,
    creditos      INT          NOT NULL,
    horas_semana  INT          DEFAULT 5,
    id_carrera    INT REFERENCES Carreras(id_carrera),
    semestre_plan INT
);
CREATE TABLE Paquetes (
    id_paquete    INT PRIMARY KEY IDENTITY(1,1),
    clave_paquete VARCHAR(10)  NOT NULL,
    semestre      INT          NOT NULL,
    id_carrera    INT          NOT NULL REFERENCES Carreras(id_carrera),
    descripcion   VARCHAR(100)
);
CREATE TABLE PaqueteMaterias (
    id_paquete INT NOT NULL REFERENCES Paquetes(id_paquete),
    id_materia INT NOT NULL REFERENCES Materias(id_materia),
    PRIMARY KEY (id_paquete, id_materia)
);
CREATE TABLE Grupos (
    id_grupo    INT PRIMARY KEY IDENTITY(1,1),
    id_materia  INT NOT NULL REFERENCES Materias(id_materia),
    id_paquete  INT REFERENCES Paquetes(id_paquete),
    id_maestro  INT REFERENCES Maestros(id_maestro),
    dia_semana  VARCHAR(15)  NOT NULL,
    hora_inicio TIME         NOT NULL,
    hora_fin    TIME         NOT NULL,
    aula        VARCHAR(20),
    docente     VARCHAR(100),
    periodo     VARCHAR(20)
);
CREATE TABLE CargaAcademica (
    id_carga      INT PRIMARY KEY IDENTITY(1,1),
    id_estudiante INT NOT NULL REFERENCES Estudiantes(id_estudiante),
    id_grupo      INT NOT NULL REFERENCES Grupos(id_grupo),
    periodo       VARCHAR(20) NOT NULL,
    fecha_inscr   DATETIME    DEFAULT GETDATE(),
    UNIQUE (id_estudiante, id_grupo, periodo)
);
CREATE TABLE Kardex (
    id_kardex     INT PRIMARY KEY IDENTITY(1,1),
    id_estudiante INT NOT NULL REFERENCES Estudiantes(id_estudiante),
    id_materia    INT NOT NULL REFERENCES Materias(id_materia),
    periodo       VARCHAR(20) NOT NULL,
    calificacion  DECIMAL(5,2),
    estatus       VARCHAR(20) DEFAULT 'CURSANDO',
    es_optativa   BIT         DEFAULT 0
);
CREATE TABLE Unidades (
    id_unidad  INT PRIMARY KEY IDENTITY(1,1),
    id_materia INT NOT NULL REFERENCES Materias(id_materia),
    numero     INT NOT NULL,
    nombre     VARCHAR(150) NOT NULL
);
CREATE TABLE CalificacionesUnidad (
    id_cal        INT PRIMARY KEY IDENTITY(1,1),
    id_estudiante INT NOT NULL REFERENCES Estudiantes(id_estudiante),
    id_unidad     INT NOT NULL REFERENCES Unidades(id_unidad),
    periodo       VARCHAR(20) NOT NULL,
    calificacion  DECIMAL(5,2),
    UNIQUE (id_estudiante, id_unidad, periodo)
);
GO
