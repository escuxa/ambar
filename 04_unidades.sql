-- UNIDADES (7mo semestre)
-- ============================================================
INSERT INTO Unidades (id_materia,numero,nombre)
SELECT id_materia,u.num,u.nom FROM Materias,
(VALUES(1,'Modelado Avanzado de BD'),(2,'Procedimientos Almacenados'),
       (3,'Optimizacion de Consultas'),(4,'BD Distribuidas'),(5,'NoSQL y Big Data')) u(num,nom)
WHERE clave='SCD-1008';

INSERT INTO Unidades (id_materia,numero,nombre)
SELECT id_materia,u.num,u.nom FROM Materias,
(VALUES(1,'Arquitectura Distribuida'),(2,'RPC y Web Services'),
       (3,'Middleware y Colas de Mensajes'),(4,'Tolerancia a Fallos'),(5,'Microservicios')) u(num,nom)
WHERE clave='SCC-1014';

INSERT INTO Unidades (id_materia,numero,nombre)
SELECT id_materia,u.num,u.nom FROM Materias,
(VALUES(1,'Fundamentos de Seguridad'),(2,'Criptografia'),
       (3,'Seguridad en Redes'),(4,'Hacking Etico'),(5,'Politicas y Normativas')) u(num,nom)
WHERE clave='SCD-1019';

INSERT INTO Unidades (id_materia,numero,nombre)
SELECT id_materia,u.num,u.nom FROM Materias,
(VALUES(1,'Introduccion al Desarrollo Movil'),(2,'Android Nativo'),
       (3,'iOS Nativo'),(4,'Frameworks Hibridos'),(5,'Publicacion y Monetizacion')) u(num,nom)
WHERE clave='AEB-1060';

INSERT INTO Unidades (id_materia,numero,nombre)
SELECT id_materia,u.num,u.nom FROM Materias,
(VALUES(1,'Gobierno Corporativo de TI'),(2,'COBIT y ITIL'),
       (3,'Gestion de Riesgos TI'),(4,'Alineacion Estrategica')) u(num,nom)
WHERE clave='SCA-1030';

INSERT INTO Unidades (id_materia,numero,nombre)
SELECT id_materia,u.num,u.nom FROM Materias,
(VALUES(1,'Modelos de Calidad'),(2,'Metricas de Software'),
       (3,'Pruebas de Software'),(4,'CMMI e ISO 9001'),(5,'Mejora de Procesos')) u(num,nom)
WHERE clave='SCG-1012';
GO

-- UNIDADES para materias de 5to semestre
-- ============================================================

-- Unidades para SCD-1015 (LENG Y AUTOMATAS I)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Introduccion a Automatas'),(2,'Lenguajes Regulares'),
       (3,'Gramaticas Libres de Contexto'),(4,'Maquinas de Turing'),(5,'Complejidad Computacional')) u(num,nom)
WHERE clave='SCD-1015';

-- Unidades para SCC-1007 (FUNDAM D ING SOFTW)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Proceso de Software'),(2,'Ciclo de Vida del Software'),
       (3,'Ingenieria de Requisitos'),(4,'Diseno de Software'),(5,'Pruebas de Software')) u(num,nom)
WHERE clave='SCC-1007';

-- Unidades para SCD-1011 (ING DE SOFTWARE)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Modelos de Desarrollo'),(2,'Gestion de Configuracion'),
       (3,'Metricas del Software'),(4,'Calidad del Software'),(5,'Mantenimiento')) u(num,nom)
WHERE clave='SCD-1011';

-- Unidades para SCA-1025 (TALL D BASES D DATOS)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Modelo Relacional'),(2,'SQL Avanzado'),
       (3,'Procedimientos y Funciones'),(4,'Disparadores'),(5,'Optimizacion')) u(num,nom)
WHERE clave='SCA-1025';

-- Unidades para SOC-1019 (PROGRAM LOG Y FUNC)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Programacion Funcional'),(2,'Recursion'),
       (3,'Listas y Patrones'),(4,'Funciones de Orden Superior'),(5,'Evaluacion Perezosa')) u(num,nom)
WHERE clave='SOC-1019';

-- Unidades para ACA-0910 (TALL DE INVESTIG II)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Metodologia Cuantitativa'),(2,'Analisis Estadistico'),
       (3,'Articulo Cientifico'),(4,'Presentacion Oral'),(5,'Defensa Final')) u(num,nom)
WHERE clave='ACA-0910';

-- Unidades para SCC-1010 (GRAFICACION)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Fundamentos Graficos'),(2,'Geometria 2D y 3D'),
       (3,'Transformaciones'),(4,'Iluminacion y Texturas'),(5,'Animacion')) u(num,nom)
WHERE clave='SCC-1010';

-- Unidades para SCG-1009 (GEST D PROY D SOFTW)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Iniciacion del Proyecto'),(2,'Planificacion'),
       (3,'Ejecucion y Control'),(4,'Gestion de Riesgos'),(5,'Cierre')) u(num,nom)
WHERE clave='SCG-1009';

-- UNIDADES para materias de 6to semestre
-- ============================================================

-- Unidades para SCD-1021 (REDES D COMPUTADORAS)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Introduccion a Redes'),(2,'Modelo OSI y TCP/IP'),
       (3,'Capa Fisica y Enlace'),(4,'Capa de Red'),(5,'Capa de Transporte')) u(num,nom)
WHERE clave='SCD-1021';

-- Unidades para SCD-1016 (LENG Y AUTOMATAS II)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Automatas de Pila'),(2,'Gramaticas Avanzadas'),
       (3,'Analisis Lexico'),(4,'Analisis Sintactico'),(5,'Compiladores')) u(num,nom)
WHERE clave='SCD-1016';

-- Unidades para AEB-1055 (PROGRAMACION WEB)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'HTML5 y CSS3'),(2,'JavaScript Avanzado'),
       (3,'Backend con NodeJS'),(4,'Bases de Datos Web'),(5,'Seguridad Web')) u(num,nom)
WHERE clave='AEB-1055';

-- Unidades para SCD-1004 (CONMUT Y ENRUT EN RD)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Fundamentos de Conmutacion'),(2,'VLAN y Trunking'),
       (3,'Enrutamiento Estatico'),(4,'Enrutamiento Dinamico'),(5,'NAT y ACL')) u(num,nom)
WHERE clave='SCD-1004';

-- Unidades para SCA-1002 (ADMON DE REDES)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Gestion de Redes'),(2,'SNMP'),
       (3,'Monitoreo y Analisis'),(4,'Seguridad en Redes'),(5,'Troubleshooting')) u(num,nom)
WHERE clave='SCA-1002';

-- Unidades para AEC-1061 (SISTEMAS OPERATIVOS I)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Introduccion a SO'),(2,'Procesos y Threads'),
       (3,'Planificacion'),(4,'Sincronizacion'),(5,'Memoria')) u(num,nom)
WHERE clave='AEC-1061';

-- Unidades para SOC-1023 (SIST PROGRAMABLES)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Arquitectura de PLC'),(2,'Programacion IEC 61131'),
       (3,'Sensores y Actuadores'),(4,'SCADA'),(5,'Automatizacion Industrial')) u(num,nom)
WHERE clave='SOC-1023';

-- Unidades para SCA-1026 (TALL DE SIST OPERA)
INSERT INTO Unidades (id_materia, numero, nombre)
SELECT id_materia, u.num, u.nom FROM Materias,
(VALUES(1,'Administracion de SO'),(2,'Scripting en Bash'),
       (3,'PowerShell'),(4,'Virtualizacion'),(5,'Contenedores')) u(num,nom)
WHERE clave='SCA-1026';
GO
