-- CALIFICACIONES POR UNIDAD PARA MATERIAS APROBADAS
-- ============================================================

-- Calificaciones para Andres - Materias aprobadas de 5to y 6to
INSERT INTO CalificacionesUnidad (id_estudiante, id_unidad, periodo, calificacion)
SELECT e.id_estudiante, u.id_unidad, '2025SEM2',
       CASE u.numero WHEN 1 THEN 85 WHEN 2 THEN 88 WHEN 3 THEN 90 WHEN 4 THEN 86 WHEN 5 THEN 91 END
FROM Unidades u
JOIN Materias m ON u.id_materia = m.id_materia
CROSS JOIN (SELECT id_estudiante FROM Estudiantes WHERE numero_control='23212051') e
WHERE m.clave IN ('SCC-1010', 'SCG-1009', 'SCB-1001', 'SOC-1002', 'ACA-0909', 'SCA-1026', 'ACA-1034', 'SOC-1023');

-- Calificaciones para Angel - Materias aprobadas
INSERT INTO CalificacionesUnidad (id_estudiante, id_unidad, periodo, calificacion)
SELECT e.id_estudiante, u.id_unidad, '2025SEM2',
       CASE u.numero WHEN 1 THEN 92 WHEN 2 THEN 95 WHEN 3 THEN 98 WHEN 4 THEN 94 WHEN 5 THEN 97 END
FROM Unidades u
JOIN Materias m ON u.id_materia = m.id_materia
CROSS JOIN (SELECT id_estudiante FROM Estudiantes WHERE numero_control='23212030') e
WHERE m.clave IN ('SCC-1010', 'SCB-1001', 'SOC-1002', 'ACA-0909', 'SCD-1016', 'ACA-1034', 'SCA-1002');

-- Calificaciones para Joel - Materias aprobadas
INSERT INTO CalificacionesUnidad (id_estudiante, id_unidad, periodo, calificacion)
SELECT e.id_estudiante, u.id_unidad, '2025SEM2',
       CASE u.numero WHEN 1 THEN 75 WHEN 2 THEN 78 WHEN 3 THEN 80 WHEN 4 THEN 76 WHEN 5 THEN 79 END
FROM Unidades u
JOIN Materias m ON u.id_materia = m.id_materia
CROSS JOIN (SELECT id_estudiante FROM Estudiantes WHERE numero_control='23212075') e
WHERE m.clave IN ('SCC-1007', 'SCG-1009', 'SCB-1001', 'SCD-1016');
GO
