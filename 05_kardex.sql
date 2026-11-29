-- KARDEX COMPLETO CON CALIFICACIONES POR UNIDAD
-- KARDEX: ANDRES (23212051) - MODIFICADO con más POR_CURSAR
-- ============================================================
DECLARE @a INT = (SELECT id_estudiante FROM Estudiantes WHERE numero_control='23212051');

DELETE FROM Kardex WHERE id_estudiante = @a;

INSERT INTO Kardex (id_estudiante,id_materia,periodo,calificacion,estatus) VALUES
-- Semestre 1
(@a,(SELECT id_materia FROM Materias WHERE clave='ACF-0901'),'2023SEM2',80,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='ACF-0902'),'2023SEM2',92,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='ACF-0903'),'2023SEM2',77,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='AED-1285'),'2023SEM2',95,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='AEC-1058'),'2023SEM2',74,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='ACC-0906'),'2023SEM2',88,'APROBADA'),
-- Semestre 2
(@a,(SELECT id_materia FROM Materias WHERE clave='ACF-0904'),'2024SEM1',71,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='ACF-0905'),'2024SEM1',81,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='AED-1286'),'2024SEM1',90,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='AEF-1041'),'2024SEM1',85,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCF-1006'),'2024SEM1',78,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCH-1024'),'2024SEM1',88,'APROBADA'),
-- Semestre 3
(@a,(SELECT id_materia FROM Materias WHERE clave='AED-1026'),'2024SEM2',82,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCC-1017'),'2024SEM2',100,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='AEF-1052'),'2024SEM2',92,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCC-1005'),'2024SEM2',86,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='AEC-1006'),'2024SEM2',91,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='ACA-0907'),'2024SEM2',83,'APROBADA'),
-- Semestre 4
(@a,(SELECT id_materia FROM Materias WHERE clave='SCD-1027'),'2025SEM1',100,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='AEC-1034'),'2025SEM1',78,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCC-1013'),'2025SEM1',85,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCD-1022'),'2025SEM1',83,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCD-1018'),'2025SEM1',74,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCD-1003'),'2025SEM1',95,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='ACD-0908'),'2025SEM1',87,'APROBADA'),
-- SEMESTRE 5 - POR_CURSAR
(@a,(SELECT id_materia FROM Materias WHERE clave='SCD-1015'),'2025SEM2',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCC-1010'),'2025SEM2',88,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCC-1007'),'2025SEM2',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCD-1011'),'2025SEM2',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCG-1009'),'2025SEM2',91,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCA-1025'),'2025SEM2',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCB-1001'),'2025SEM2',85,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SOC-1019'),'2025SEM2',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SOC-1002'),'2025SEM2',86,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='ACA-0909'),'2025SEM2',80,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='ACA-0910'),'2025SEM2',NULL,'POR_CURSAR'),
-- SEMESTRE 6 - POR_CURSAR
(@a,(SELECT id_materia FROM Materias WHERE clave='SCD-1021'),'2026SEM1',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCD-1016'),'2026SEM1',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='AEB-1055'),'2026SEM1',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCA-1026'),'2026SEM1',84,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='ACA-1034'),'2026SEM1',96,'APROBADA'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCD-1004'),'2026SEM1',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SCA-1002'),'2026SEM1',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='AEC-1061'),'2026SEM1',NULL,'POR_CURSAR'),
(@a,(SELECT id_materia FROM Materias WHERE clave='SOC-1023'),'2026SEM1',90,'APROBADA');
GO

-- KARDEX: ANGEL (23212030)
-- ============================================================
DECLARE @b INT = (SELECT id_estudiante FROM Estudiantes WHERE numero_control='23212030');

DELETE FROM Kardex WHERE id_estudiante = @b;

INSERT INTO Kardex (id_estudiante,id_materia,periodo,calificacion,estatus) VALUES
-- Semestre 1
(@b,(SELECT id_materia FROM Materias WHERE clave='ACF-0901'),'2023SEM2',95,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='ACF-0902'),'2023SEM2',88,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='ACF-0903'),'2023SEM2',91,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='AED-1285'),'2023SEM2',100,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='AEC-1058'),'2023SEM2',82,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='ACC-0906'),'2023SEM2',93,'APROBADA'),
-- Semestre 2
(@b,(SELECT id_materia FROM Materias WHERE clave='ACF-0904'),'2024SEM1',89,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='ACF-0905'),'2024SEM1',94,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='AED-1286'),'2024SEM1',97,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='AEF-1041'),'2024SEM1',91,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCF-1006'),'2024SEM1',86,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCH-1024'),'2024SEM1',90,'APROBADA'),
-- Semestre 3
(@b,(SELECT id_materia FROM Materias WHERE clave='AED-1026'),'2024SEM2',92,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCC-1017'),'2024SEM2',98,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='AEF-1052'),'2024SEM2',95,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCC-1005'),'2024SEM2',88,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='AEC-1006'),'2024SEM2',91,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='ACA-0907'),'2024SEM2',87,'APROBADA'),
-- Semestre 4 (SCD-1018 reprobada y repetida)
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1027'),'2025SEM1',100,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='AEC-1034'),'2025SEM1',84,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCC-1013'),'2025SEM1',90,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1022'),'2025SEM1',88,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1018'),'2025SEM1',65,'REPROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1018'),'2025SEM2',79,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1003'),'2025SEM1',96,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='ACD-0908'),'2025SEM1',88,'APROBADA'),
-- SEMESTRE 5 - POR_CURSAR
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1015'),'2025SEM2',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCC-1010'),'2025SEM2',97,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCC-1007'),'2025SEM2',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1011'),'2025SEM2',89,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCG-1009'),'2025SEM2',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCA-1025'),'2025SEM2',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCB-1001'),'2025SEM2',88,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SOC-1019'),'2025SEM2',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SOC-1002'),'2025SEM2',90,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='ACA-0909'),'2025SEM2',85,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='ACA-0910'),'2025SEM2',NULL,'POR_CURSAR'),
-- SEMESTRE 6 - POR_CURSAR
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1021'),'2026SEM1',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1016'),'2026SEM1',88,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='AEB-1055'),'2026SEM1',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCA-1026'),'2026SEM1',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='ACA-1034'),'2026SEM1',97,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCD-1004'),'2026SEM1',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SCA-1002'),'2026SEM1',93,'APROBADA'),
(@b,(SELECT id_materia FROM Materias WHERE clave='AEC-1061'),'2026SEM1',NULL,'POR_CURSAR'),
(@b,(SELECT id_materia FROM Materias WHERE clave='SOC-1023'),'2026SEM1',NULL,'POR_CURSAR');
GO

-- KARDEX: JOEL (23212075)
-- ============================================================
DECLARE @c INT = (SELECT id_estudiante FROM Estudiantes WHERE numero_control='23212075');

DELETE FROM Kardex WHERE id_estudiante = @c;

INSERT INTO Kardex (id_estudiante,id_materia,periodo,calificacion,estatus) VALUES
-- Semestre 1
(@c,(SELECT id_materia FROM Materias WHERE clave='ACF-0901'),'2023SEM2',72,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACF-0902'),'2023SEM2',78,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACF-0903'),'2023SEM2',75,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='AED-1285'),'2023SEM2',88,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='AEC-1058'),'2023SEM2',79,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACC-0906'),'2023SEM2',91,'APROBADA'),
-- Semestre 2 (ACF-0904 reprobada y repetida)
(@c,(SELECT id_materia FROM Materias WHERE clave='ACF-0904'),'2024SEM1',68,'REPROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACF-0904'),'2024SEM2',76,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACF-0905'),'2024SEM1',76,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='AED-1286'),'2024SEM1',80,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='AEF-1041'),'2024SEM1',85,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCF-1006'),'2024SEM1',78,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCH-1024'),'2024SEM1',82,'APROBADA'),
-- Semestre 3
(@c,(SELECT id_materia FROM Materias WHERE clave='AED-1026'),'2024SEM2',79,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCC-1017'),'2024SEM2',88,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='AEF-1052'),'2024SEM2',84,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCC-1005'),'2024SEM2',77,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='AEC-1006'),'2024SEM2',NULL,'REPROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACA-0907'),'2024SEM2',90,'APROBADA'),
-- Semestre 4
(@c,(SELECT id_materia FROM Materias WHERE clave='SCD-1027'),'2025SEM1',91,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='AEC-1034'),'2025SEM1',73,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCC-1013'),'2025SEM1',NULL,'REPROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCD-1022'),'2025SEM1',78,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCD-1018'),'2025SEM1',70,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCD-1003'),'2025SEM1',85,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACD-0908'),'2025SEM1',82,'APROBADA'),
-- SEMESTRE 5 - POR_CURSAR
(@c,(SELECT id_materia FROM Materias WHERE clave='SCD-1015'),'2025SEM2',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCC-1010'),'2025SEM2',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCC-1007'),'2025SEM2',79,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCD-1011'),'2025SEM2',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCG-1009'),'2025SEM2',83,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCA-1025'),'2025SEM2',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCB-1001'),'2025SEM2',81,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SOC-1019'),'2025SEM2',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SOC-1002'),'2025SEM2',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACA-0909'),'2025SEM2',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACA-0910'),'2025SEM2',NULL,'POR_CURSAR'),
-- SEMESTRE 6 - POR_CURSAR
(@c,(SELECT id_materia FROM Materias WHERE clave='SCD-1021'),'2026SEM1',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCD-1016'),'2026SEM1',79,'APROBADA'),
(@c,(SELECT id_materia FROM Materias WHERE clave='AEB-1055'),'2026SEM1',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCA-1026'),'2026SEM1',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='ACA-1034'),'2026SEM1',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCD-1004'),'2026SEM1',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SCA-1002'),'2026SEM1',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='AEC-1061'),'2026SEM1',NULL,'POR_CURSAR'),
(@c,(SELECT id_materia FROM Materias WHERE clave='SOC-1023'),'2026SEM1',NULL,'POR_CURSAR');
GO
