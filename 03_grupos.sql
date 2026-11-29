-- GRUPOS semestre 7
-- ============================================================

-- TOPICOS AVANZADOS BD (SCD-1008)
INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,1,d,'07:00','08:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','91L2'),('Martes','91L2'),('Miercoles','91L2'),('Jueves','91L2'),('Viernes','91L2')) v(d,a)
WHERE m.clave='SCD-1008' AND p.clave_paquete='07A';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,2,d,'13:00','14:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','9202'),('Martes','9202'),('Miercoles','9202'),('Jueves','9202'),('Viernes','9202')) v(d,a)
WHERE m.clave='SCD-1008' AND p.clave_paquete='07B';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,3,d,'18:00','19:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','LAB-D'),('Miercoles','LAB-D'),('Viernes','LAB-D')) v(d,a)
WHERE m.clave='SCD-1008' AND p.clave_paquete='07C';

-- PROG DISTRIBUIDA (SCC-1014)
INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,4,d,'08:00','09:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','LAB-A'),('Martes','LAB-A'),('Miercoles','LAB-A'),('Jueves','LAB-A'),('Viernes','LAB-A')) v(d,a)
WHERE m.clave='SCC-1014' AND p.clave_paquete='07A';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,5,d,'14:00','15:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','91L3'),('Martes','91L3'),('Miercoles','91L3'),('Jueves','91L3'),('Viernes','91L3')) v(d,a)
WHERE m.clave='SCC-1014' AND p.clave_paquete='07B';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,6,d,'18:00','19:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Martes','91L6'),('Jueves','91L6'),('Viernes','91L6')) v(d,a)
WHERE m.clave='SCC-1014' AND p.clave_paquete='07C';

-- SEGURIDAD INFORMATICA (SCD-1019)
INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,7,d,'09:00','10:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','91L6'),('Martes','91L6'),('Miercoles','91L6'),('Jueves','91L6'),('Viernes','91L6')) v(d,a)
WHERE m.clave='SCD-1019' AND p.clave_paquete='07A';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,8,d,'15:00','16:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','LAB-I'),('Martes','LAB-I'),('Miercoles','LAB-I'),('Jueves','LAB-I')) v(d,a)
WHERE m.clave='SCD-1019' AND p.clave_paquete='07B';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,9,d,'19:00','20:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','91L3'),('Miercoles','91L3'),('Viernes','91L3')) v(d,a)
WHERE m.clave='SCD-1019' AND p.clave_paquete='07C';

-- DESARR MOVIL (AEB-1060)
INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,10,d,'10:00','11:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','LAB-D'),('Martes','LAB-D'),('Miercoles','LAB-D'),('Jueves','LAB-D'),('Viernes','LAB-D')) v(d,a)
WHERE m.clave='AEB-1060' AND p.clave_paquete='07A';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,1,d,'15:00','16:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','9202'),('Martes','9202'),('Jueves','9202'),('Viernes','9202')) v(d,a)
WHERE m.clave='AEB-1060' AND p.clave_paquete='07B';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,2,d,'19:00','20:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Martes','LAB-A'),('Miercoles','LAB-A'),('Jueves','LAB-A')) v(d,a)
WHERE m.clave='AEB-1060' AND p.clave_paquete='07C';

-- GOBIERNO DE TI (SCA-1030)
INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,3,d,'11:00','12:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','9202'),('Miercoles','9202'),('Viernes','9202'),('Martes','9202')) v(d,a)
WHERE m.clave='SCA-1030' AND p.clave_paquete='07A';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,4,d,'16:00','17:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','91L2'),('Miercoles','91L2'),('Viernes','91L2')) v(d,a)
WHERE m.clave='SCA-1030' AND p.clave_paquete='07B';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,5,d,'18:00','19:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','9202'),('Jueves','9202'),('Viernes','9202')) v(d,a)
WHERE m.clave='SCA-1030' AND p.clave_paquete='07C';

-- CALIDAD DE SOFTWARE (SCG-1012)
INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,6,d,'12:00','13:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','91L3'),('Martes','91L3'),('Miercoles','91L3'),('Jueves','91L3'),('Viernes','91L3')) v(d,a)
WHERE m.clave='SCG-1012' AND p.clave_paquete='07A';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,7,d,'17:00','18:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','LAB-D'),('Martes','LAB-D'),('Jueves','LAB-D'),('Viernes','LAB-D')) v(d,a)
WHERE m.clave='SCG-1012' AND p.clave_paquete='07B';

INSERT INTO Grupos (id_materia,id_paquete,id_maestro,dia_semana,hora_inicio,hora_fin,aula,periodo)
SELECT m.id_materia,p.id_paquete,8,d,'19:00','20:00',a,'2026SEM1'
FROM Materias m, Paquetes p,
(VALUES('Lunes','LAB-I'),('Miercoles','LAB-I'),('Viernes','LAB-I')) v(d,a)
WHERE m.clave='SCG-1012' AND p.clave_paquete='07C';
GO

-- MATERIAS DE 5TO SEMESTRE
-- ============================================================

-- SCD-1015 (LENG Y AUTOMATAS I) - Maestro 1
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 1, 'Lunes', '07:00', '08:00', '9101', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1015';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 1, 'Miercoles', '07:00', '08:00', '9101', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1015';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 1, 'Viernes', '07:00', '08:00', '9101', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1015';

-- SCC-1007 (FUNDAM D ING SOFTW) - Maestro 2
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 2, 'Lunes', '08:00', '09:00', '9201', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCC-1007';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 2, 'Martes', '08:00', '09:00', '9201', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCC-1007';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 2, 'Jueves', '08:00', '09:00', '9201', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCC-1007';

-- SCD-1011 (ING DE SOFTWARE) - Maestro 3
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 3, 'Martes', '09:00', '10:00', 'LAB-A', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1011';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 3, 'Jueves', '09:00', '10:00', 'LAB-A', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1011';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 3, 'Viernes', '09:00', '10:00', 'LAB-A', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1011';

-- SCA-1025 (TALL D BASES D DATOS) - Maestro 4
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 4, 'Lunes', '10:00', '11:00', 'LAB-D', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCA-1025';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 4, 'Miercoles', '10:00', '11:00', 'LAB-D', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCA-1025';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 4, 'Viernes', '10:00', '11:00', 'LAB-D', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCA-1025';

-- SOC-1019 (PROGRAM LOG Y FUNC) - Maestro 5
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 5, 'Lunes', '11:00', '12:00', '91L2', '2026SEM1'
FROM Materias m WHERE m.clave = 'SOC-1019';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 5, 'Miercoles', '11:00', '12:00', '91L2', '2026SEM1'
FROM Materias m WHERE m.clave = 'SOC-1019';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 5, 'Viernes', '11:00', '12:00', '91L2', '2026SEM1'
FROM Materias m WHERE m.clave = 'SOC-1019';

-- ACA-0910 (TALL DE INVESTIG II) - Maestro 6
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 6, 'Martes', '12:00', '13:00', '9103', '2026SEM1'
FROM Materias m WHERE m.clave = 'ACA-0910';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 6, 'Jueves', '12:00', '13:00', '9103', '2026SEM1'
FROM Materias m WHERE m.clave = 'ACA-0910';

-- SCC-1010 (GRAFICACION) - Maestro 7
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 7, 'Lunes', '08:00', '09:00', 'LAB-G', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCC-1010';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 7, 'Miercoles', '08:00', '09:00', 'LAB-G', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCC-1010';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 7, 'Viernes', '08:00', '09:00', 'LAB-G', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCC-1010';

-- SCG-1009 (GEST D PROY D SOFTW) - Maestro 8
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 8, 'Martes', '09:00', '10:00', '9108', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCG-1009';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 8, 'Jueves', '09:00', '10:00', '9108', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCG-1009';

-- MATERIAS DE 6TO SEMESTRE
-- ============================================================

-- SCD-1021 (REDES D COMPUTADORAS) - Maestro 1 (otro horario)
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 1, 'Lunes', '13:00', '14:00', 'LAB-R', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1021';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 1, 'Martes', '13:00', '14:00', 'LAB-R', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1021';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 1, 'Miercoles', '13:00', '14:00', 'LAB-R', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1021';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 1, 'Jueves', '13:00', '14:00', 'LAB-R', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1021';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 1, 'Viernes', '13:00', '14:00', 'LAB-R', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1021';

-- SCD-1016 (LENG Y AUTOMATAS II) - Maestro 2
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 2, 'Lunes', '14:00', '15:00', '9105', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1016';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 2, 'Miercoles', '14:00', '15:00', '9105', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1016';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 2, 'Viernes', '14:00', '15:00', '9105', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1016';

-- AEB-1055 (PROGRAMACION WEB) - Maestro 3
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 3, 'Martes', '15:00', '16:00', 'LAB-W', '2026SEM1'
FROM Materias m WHERE m.clave = 'AEB-1055';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 3, 'Jueves', '15:00', '16:00', 'LAB-W', '2026SEM1'
FROM Materias m WHERE m.clave = 'AEB-1055';

-- SCD-1004 (CONMUT Y ENRUT EN RD) - Maestro 4
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 4, 'Lunes', '16:00', '17:00', 'LAB-R', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1004';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 4, 'Miercoles', '16:00', '17:00', 'LAB-R', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1004';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 4, 'Viernes', '16:00', '17:00', 'LAB-R', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCD-1004';

-- SCA-1002 (ADMON DE REDES) - Maestro 5
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 5, 'Martes', '17:00', '18:00', '9205', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCA-1002';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 5, 'Jueves', '17:00', '18:00', '9205', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCA-1002';

-- AEC-1061 (SISTEMAS OPERATIVOS I) - Maestro 6
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 6, 'Lunes', '18:00', '19:00', 'LAB-SO', '2026SEM1'
FROM Materias m WHERE m.clave = 'AEC-1061';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 6, 'Miercoles', '18:00', '19:00', 'LAB-SO', '2026SEM1'
FROM Materias m WHERE m.clave = 'AEC-1061';

-- SOC-1023 (SIST PROGRAMABLES) - Maestro 7
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 7, 'Martes', '19:00', '20:00', 'LAB-P', '2026SEM1'
FROM Materias m WHERE m.clave = 'SOC-1023';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 7, 'Jueves', '19:00', '20:00', 'LAB-P', '2026SEM1'
FROM Materias m WHERE m.clave = 'SOC-1023';

-- SCA-1026 (TALL DE SIST OPERA) - Maestro 8
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 8, 'Martes', '10:00', '11:00', 'LAB-SO', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCA-1026';
INSERT INTO Grupos (id_materia, id_maestro, dia_semana, hora_inicio, hora_fin, aula, periodo)
SELECT m.id_materia, 8, 'Jueves', '10:00', '11:00', 'LAB-SO', '2026SEM1'
FROM Materias m WHERE m.clave = 'SCA-1026';
GO
