-- ============================================================
-- FUNCIONES DE BASE DE DATOS
-- ============================================================

-- FUNCION 1: Generar de forma aleatoria los paquetes(por cursar o reprobada)
CREATE FUNCTION dbo.fn_GenerarPaqueteAleatorio(
    @id_estudiante INT, @num_materias INT
)
RETURNS @resultado TABLE (
    orden INT, id_materia INT, clave VARCHAR(20),
    nombre VARCHAR(100), creditos INT, semestre_plan INT
)
AS
BEGIN
    INSERT INTO @resultado (orden,id_materia,clave,nombre,creditos,semestre_plan)
    SELECT TOP (@num_materias)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
        m.id_materia, m.clave, m.nombre, m.creditos, m.semestre_plan
    FROM (
        SELECT m.id_materia,m.clave,m.nombre,m.creditos,m.semestre_plan,
               ABS(CHECKSUM(NEWID())) AS rand_order
        FROM Kardex k JOIN Materias m ON k.id_materia=m.id_materia
        WHERE k.id_estudiante=@id_estudiante AND k.estatus IN ('POR_CURSAR', 'REPROBADA')
    ) m ORDER BY m.rand_order;
    RETURN;
END;
GO

-- FUNCION 2: clasificar para tener las materias por cursar
CREATE FUNCTION dbo.fn_MateriasDisponiblesPorEstudiante(
    @id_estudiante INT, @periodo VARCHAR(20)
)
RETURNS TABLE AS RETURN (
    SELECT m.id_materia,m.clave,m.nombre,m.creditos,m.semestre_plan,
           g.id_grupo,g.dia_semana,
           FORMAT(g.hora_inicio,'HH:mm') AS hora_inicio,
           FORMAT(g.hora_fin,'HH:mm') AS hora_fin,
           g.aula, mae.nombre AS nombre_maestro, p.clave_paquete
    FROM Kardex k
    JOIN Materias m ON k.id_materia=m.id_materia
    LEFT JOIN Grupos g ON g.id_materia=m.id_materia AND g.periodo=@periodo
    LEFT JOIN Maestros mae ON g.id_maestro=mae.id_maestro
    LEFT JOIN Paquetes p ON g.id_paquete=p.id_paquete
    WHERE k.id_estudiante=@id_estudiante AND k.estatus='POR_CURSAR'
);
GO

-- FUNCION 3: Sumar promedios para tener el promedio general
CREATE FUNCTION dbo.fn_PromedioEstudiante(@id_estudiante INT)
RETURNS DECIMAL(5,2) AS
BEGIN
    DECLARE @promedio DECIMAL(5,2);
    SELECT @promedio=AVG(CAST(calificacion AS DECIMAL(5,2)))
    FROM Kardex WHERE id_estudiante=@id_estudiante
      AND estatus='APROBADA' AND calificacion IS NOT NULL;
    RETURN ISNULL(@promedio,0.00);
END;
GO

-- FUNCION 4: Sumar los creditos por materia
CREATE FUNCTION dbo.fn_CreditosAcumulados(@id_estudiante INT)
RETURNS INT AS
BEGIN
    DECLARE @creditos INT;
    SELECT @creditos=SUM(m.creditos)
    FROM Kardex k JOIN Materias m ON k.id_materia=m.id_materia
    WHERE k.id_estudiante=@id_estudiante AND k.estatus='APROBADA';
    RETURN ISNULL(@creditos,0);
END;
GO

-- FUNCION 5: para valida paquetes para que no se repitan
CREATE FUNCTION dbo.fn_ValidarPaqueteSinRepeticion(
    @id_estudiante INT, @id_paquete INT
)
RETURNS BIT AS
BEGIN
    DECLARE @conflictos INT;
    SELECT @conflictos=COUNT(*) FROM PaqueteMaterias pm
    JOIN Kardex k ON pm.id_materia=k.id_materia
    WHERE pm.id_paquete=@id_paquete AND k.id_estudiante=@id_estudiante
      AND k.estatus='APROBADA';
    IF @conflictos>0 RETURN 0;
    RETURN 1;
END;
GO

PRINT '=========================================================';
PRINT 'AmbarITT v8.3 MODULAR OK';
PRINT 'Andres | Angel | Joel - 7mo semestre';
PRINT 'Kardex: APROBADAS/REPROBADAS/POR_CURSAR';
PRINT 'GRUPOS: 5to y 6to semestre con maestro/horario/aula';
PRINT 'UNIDADES: 5to y 6to semestre agregadas';
PRINT 'CALIFICACIONES POR UNIDAD: para materias aprobadas';
PRINT '5 funciones BD creadas';
PRINT '=========================================================';
GO
