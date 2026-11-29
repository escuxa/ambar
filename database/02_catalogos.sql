-- CARRERA
-- ============================================================
INSERT INTO Carreras (clave, nombre) VALUES
('ISC','INGENIERIA EN SISTEMAS COMPUTACIONALES');
GO

-- MAESTROS
-- ============================================================
INSERT INTO Maestros (nombre, email, departamento) VALUES
('DR. CARLOS MENDOZA RUIZ',        'cmendoza@tijuana.tecnm.mx',    'Sistemas y Computacion'),
('ING. PATRICIA LUNA FLORES',      'pluna@tijuana.tecnm.mx',       'Sistemas y Computacion'),
('DR. ROBERTO SANCHEZ IBARRA',     'rsanchez@tijuana.tecnm.mx',    'Sistemas y Computacion'),
('ING. DIANA TORRES VEGA',         'dtorres@tijuana.tecnm.mx',     'Ciencias Basicas'),
('DR. MIGUEL ANGEL REYES MORA',    'mreyes@tijuana.tecnm.mx',      'Sistemas y Computacion'),
('ING. LAURA ESPINOZA CASTILLO',   'lespinoza@tijuana.tecnm.mx',   'Sistemas y Computacion'),
('DR. FERNANDO GOMEZ PERALTA',     'fgomez@tijuana.tecnm.mx',      'Ciencias Basicas'),
('ING. ALEJANDRO NUNEZ BARRERA',   'anunez@tijuana.tecnm.mx',      'Sistemas y Computacion'),
('M.C. VERONICA SALINAS RIOS',     'vsalinas@tijuana.tecnm.mx',    'Sistemas y Computacion'),
('DR. HUMBERTO CASTELLANOS PEREZ', 'hcastellanos@tijuana.tecnm.mx','Ciencias Basicas');
GO

-- ESTUDIANTES
-- ============================================================
INSERT INTO Estudiantes (numero_control, password_hash, nombre, apellido_p, apellido_m,
    email, id_carrera, semestre, estatus, ingreso,
    creditos_acum, creditos_total, prom_sin_rep, prom_con_rep, prom_ult_sem)
VALUES
('23212051','scrypt:32768:8:1$vvzajPujjUhKz02W$d4e2e4d90e5c11c6349af7ae8395bb0ac077b0b4f92cd050951ea112eab906aca6d40bf1835294f6078a343e9e4a28ec932383768cb5eb40886c05776c5b633d','ANDRES LEONARDO','RAMIREZ','GONZALEZ',
 'L23212051@TIJUANA.TECNM.MX',1,7,'VIGENTE','2023SEM3',155,260,87.20,87.20,88.50),
('23212030','scrypt:32768:8:1$vvzajPujjUhKz02W$d4e2e4d90e5c11c6349af7ae8395bb0ac077b0b4f92cd050951ea112eab906aca6d40bf1835294f6078a343e9e4a28ec932383768cb5eb40886c05776c5b633d','ANGEL CASSIEL','NEYRA','MENDEZ',
 'L23212030@TIJUANA.TECNM.MX',1,7,'VIGENTE','2023SEM3',160,260,90.10,90.10,91.40),
('23212075','scrypt:32768:8:1$vvzajPujjUhKz02W$d4e2e4d90e5c11c6349af7ae8395bb0ac077b0b4f92cd050951ea112eab906aca6d40bf1835294f6078a343e9e4a28ec932383768cb5eb40886c05776c5b633d','JOEL','CARRERA','AGUIRRE',
 'L23212075@TIJUANA.TECNM.MX',1,7,'VIGENTE','2023SEM3',140,260,83.60,81.20,85.30);
GO

-- MATERIAS (9 semestres)
-- ============================================================
-- Semestre 1
INSERT INTO Materias (clave,nombre,creditos,id_carrera,semestre_plan) VALUES
('ACF-0901','CALC. DIFERENCIAL',    5,1,1),
('ACF-0902','CALC. INTEGRAL',       5,1,1),
('ACF-0903','ALGEBRA LINEAL',       5,1,1),
('AED-1285','FUND DE PROGRAMACION', 5,1,1),
('AEC-1058','QUIMICA',              4,1,1),
('ACC-0906','FUNDAM D INVESTIG',    4,1,1);
-- Semestre 2
INSERT INTO Materias (clave,nombre,creditos,id_carrera,semestre_plan) VALUES
('ACF-0904','CALC. VECTORIAL',      5,1,2),
('ACF-0905','EC. DIFERENCIALES',    5,1,2),
('AED-1286','PROG ORIENTADA A OBJ', 5,1,2),
('AEF-1041','MATEM DISCRETAS',      5,1,2),
('SCF-1006','FISICA GENERAL',       5,1,2),
('SCH-1024','TALL DE ADMINISTRAC',  4,1,2);
-- Semestre 3
INSERT INTO Materias (clave,nombre,creditos,id_carrera,semestre_plan) VALUES
('AED-1026','ESTRUCTURA DE DATOS',  5,1,3),
('SCC-1017','METODOS NUMERICOS',    4,1,3),
('AEF-1052','PROB Y ESTAD',         5,1,3),
('SCC-1005','CULTURA EMPRESARIAL',  4,1,3),
('AEC-1006','CONTAB FINANCIERA',    4,1,3),
('ACA-0907','TALL DE ETICA',        4,1,3);
-- Semestre 4
INSERT INTO Materias (clave,nombre,creditos,id_carrera,semestre_plan) VALUES
('SCD-1027','TOP AVAN DE PROGRAM',  5,1,4),
('AEC-1034','FUNDAM D TELECOMUNIC', 4,1,4),
('SCC-1013','INVEST. DE OPER.',     4,1,4),
('SCD-1022','SIMULACION',           5,1,4),
('SCD-1018','PRINC ELECT Y AP DIG', 5,1,4),
('SCD-1003','ARQ. DE COMPUTADORAS', 5,1,4),
('ACD-0908','DES SUSTENTABLE',      5,1,4);
-- Semestre 5
INSERT INTO Materias (clave,nombre,creditos,id_carrera,semestre_plan) VALUES
('SCD-1015','LENG Y AUTOMATAS I',   5,1,5),
('SCC-1010','GRAFICACION',          4,1,5),
('SCC-1007','FUNDAM D ING SOFTW',   4,1,5),
('SCD-1011','ING DE SOFTWARE',      5,1,5),
('SCG-1009','GEST D PROY D SOFTW',  6,1,5),
('SCA-1025','TALL D BASES D DATOS', 4,1,5),
('SCB-1001','ADMON DE BASE DE DAT', 5,1,5),
('SOC-1019','PROGRAM LOG Y FUNC',   4,1,5),
('SOC-1002','INTELIGENCIA ARTIFIC', 4,1,5),
('ACA-0909','TALL DE INVESTIG I',   4,1,5),
('ACA-0910','TALL DE INVESTIG II',  4,1,5);
-- Semestre 6
INSERT INTO Materias (clave,nombre,creditos,id_carrera,semestre_plan) VALUES
('SCD-1021','REDES D COMPUTADORAS', 5,1,6),
('SCD-1016','LENG Y AUTOMATAS II',  5,1,6),
('AEB-1055','PROGRAMACION WEB',     5,1,6),
('SCA-1026','TALL DE SIST OPERA',   4,1,6),
('ACA-1034','LENGUAJES DE INTERFA', 4,1,6),
('SCD-1004','CONMUT Y ENRUT EN RD', 5,1,6),
('SCA-1002','ADMON DE REDES',       4,1,6),
('AEC-1061','SITEMAS OPERATIVOS I', 4,1,6),
('SOC-1023','SIST PROGRAMABLES',    4,1,6);
-- Semestre 7
INSERT INTO Materias (clave,nombre,creditos,id_carrera,semestre_plan) VALUES
('SCD-1008','TOPICOS AVANZADOS BD', 5,1,7),
('SCC-1014','PROG DISTRIBUIDA',     5,1,7),
('SCD-1019','SEGURIDAD INFORMATICA',5,1,7),
('AEB-1060','DESARR MOVIL',         5,1,7),
('SCA-1030','GOBIERNO DE TI',       4,1,7),
('SCG-1012','CALIDAD DE SOFTWARE',  5,1,7);
-- Semestre 8
INSERT INTO Materias (clave,nombre,creditos,id_carrera,semestre_plan) VALUES
('SCD-1024','INTELIGENCIA ARTIF II',5,1,8),
('SCC-1020','COMPUTO EN LA NUBE',   5,1,8),
('AEB-1065','CIBERSEGURIDAD',       5,1,8),
('SCA-1035','AUDITORIA DE SISTEMAS',4,1,8),
('SCG-1015','ARQUITECTURA SW',      5,1,8);
-- Semestre 9
INSERT INTO Materias (clave,nombre,creditos,id_carrera,semestre_plan) VALUES
('3SC9','RESIDENCIA PROFESIONAL',  10,1,9),
('ASC9','SERVICIO SOCIAL',         10,1,9),
('ACSC','ACTIVIDADES COMPLEMENTARIAS',5,1,9);
GO

-- PAQUETES semestre 7
-- ============================================================
INSERT INTO Paquetes (clave_paquete,semestre,id_carrera,descripcion) VALUES
('07A',7,1,'Paquete A - Turno Manana (07:00-13:00)'),
('07B',7,1,'Paquete B - Turno Tarde (13:00-18:00)'),
('07C',7,1,'Paquete C - Turno Noche (18:00-20:00)');
GO

-- Materias del Paquete 07A
INSERT INTO PaqueteMaterias (id_paquete,id_materia)
SELECT p.id_paquete, m.id_materia FROM Paquetes p, Materias m
WHERE p.clave_paquete='07A'
  AND m.clave IN ('SCD-1008','SCC-1014','SCD-1019','AEB-1060','SCA-1030','SCG-1012');

-- Materias del Paquete 07B
INSERT INTO PaqueteMaterias (id_paquete,id_materia)
SELECT p.id_paquete, m.id_materia FROM Paquetes p, Materias m
WHERE p.clave_paquete='07B'
  AND m.clave IN ('SCD-1008','SCC-1014','SCD-1019','AEB-1060','SCA-1030','SCG-1012');

-- Materias del Paquete 07C
INSERT INTO PaqueteMaterias (id_paquete,id_materia)
SELECT p.id_paquete, m.id_materia FROM Paquetes p, Materias m
WHERE p.clave_paquete='07C'
  AND m.clave IN ('SCD-1008','SCC-1014','SCD-1019','AEB-1060','SCA-1030','SCG-1012');
GO
