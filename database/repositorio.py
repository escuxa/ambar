from contextlib import contextmanager

from .db import get_conn


class ConflictoHorario(Exception):
    pass


class SinGrupos(Exception):
    pass


def _filas(sql, params=()):
    conn = get_conn()
    try:
        cursor = conn.cursor()
        cursor.execute(sql, params)
        columnas = [columna[0] for columna in cursor.description]
        return [dict(zip(columnas, fila)) for fila in cursor.fetchall()]
    finally:
        conn.close()


def _uno(sql, params=()):
    conn = get_conn()
    try:
        cursor = conn.cursor()
        cursor.execute(sql, params)
        fila = cursor.fetchone()
        if fila is None:
            return None
        columnas = [columna[0] for columna in cursor.description]
        return dict(zip(columnas, fila))
    finally:
        conn.close()


@contextmanager
def _cursor():
    conn = get_conn()
    cursor = conn.cursor()
    try:
        yield cursor
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()


def credenciales(numero_control):
    return _uno("""
        SELECT e.id_estudiante,e.password_hash,e.nombre,e.apellido_p,e.apellido_m,
               e.email,e.semestre,e.estatus,e.ingreso,e.creditos_acum,e.creditos_total,
               e.prom_sin_rep,e.prom_con_rep,e.prom_ult_sem,e.numero_control,
               c.nombre AS carrera
        FROM Estudiantes e JOIN Carreras c ON e.id_carrera=c.id_carrera
        WHERE e.numero_control=?
    """, (numero_control,))


def perfil(id_estudiante):
    fila = _uno("""
        SELECT e.nombre,e.apellido_p,e.apellido_m,e.email,e.numero_control,
               e.semestre,e.estatus,e.ingreso,e.creditos_acum,e.creditos_total,
               e.prom_sin_rep,e.prom_con_rep,e.prom_ult_sem,c.nombre AS carrera
        FROM Estudiantes e JOIN Carreras c ON e.id_carrera=c.id_carrera
        WHERE e.id_estudiante=?
    """, (id_estudiante,))
    if not fila:
        return None
    return {
        "nombre": f"{fila['nombre']} {fila['apellido_p']} {fila['apellido_m'] or ''}".strip(),
        "email": fila["email"],
        "numero_control": fila["numero_control"],
        "semestre": fila["semestre"],
        "estatus": fila["estatus"],
        "ingreso": fila["ingreso"],
        "creditos_acum": fila["creditos_acum"],
        "creditos_total": fila["creditos_total"],
        "prom_sin_rep": float(fila["prom_sin_rep"]),
        "prom_con_rep": float(fila["prom_con_rep"]),
        "prom_ult_sem": float(fila["prom_ult_sem"]),
        "carrera": fila["carrera"],
        "porcentaje": round((fila["creditos_acum"] / fila["creditos_total"]) * 100, 2),
    }


def horario(id_estudiante, periodo):
    filas = _filas("""
        SELECT DISTINCT m.nombre AS materia, m.clave,
            g.dia_semana AS dia,
            CONVERT(VARCHAR(5), g.hora_inicio, 108) AS inicio,
            CONVERT(VARCHAR(5), g.hora_fin,    108) AS fin,
            g.aula,
            ISNULL(mae.nombre,g.docente) AS docente,
            p.clave_paquete AS paquete
        FROM CargaAcademica ca
        JOIN Grupos   g   ON ca.id_grupo  =g.id_grupo
        JOIN Materias m   ON g.id_materia =m.id_materia
        LEFT JOIN Maestros mae ON g.id_maestro=mae.id_maestro
        LEFT JOIN Paquetes p   ON g.id_paquete=p.id_paquete
        WHERE ca.id_estudiante=? AND ca.periodo=?
        ORDER BY dia, inicio
    """, (id_estudiante, periodo))
    return [{"materia": fila["materia"], "clave": fila["clave"], "dia": fila["dia"],
             "inicio": fila["inicio"], "fin": fila["fin"], "aula": fila["aula"],
             "docente": fila["docente"], "paquete": fila["paquete"]} for fila in filas]


def kardex(id_estudiante):
    filas = _filas("""
        SELECT m.clave,m.nombre,m.creditos,m.semestre_plan,
               k.periodo,k.calificacion,k.estatus,k.es_optativa
        FROM Kardex k JOIN Materias m ON k.id_materia=m.id_materia
        WHERE k.id_estudiante=?
        ORDER BY m.semestre_plan, m.clave, k.periodo
    """, (id_estudiante,))
    return [{"clave": fila["clave"], "nombre": fila["nombre"],
             "creditos": fila["creditos"], "semestre": fila["semestre_plan"],
             "periodo": fila["periodo"],
             "calificacion": float(fila["calificacion"]) if fila["calificacion"] is not None else None,
             "estatus": fila["estatus"], "optativa": bool(fila["es_optativa"])} for fila in filas]


def calificaciones(id_estudiante, periodo):
    filas = _filas("""
        SELECT m.id_materia, m.clave, m.nombre, m.creditos,
               m.semestre_plan,
               u.id_unidad, u.numero, u.nombre AS nombre_unidad,
               cu.calificacion
        FROM (
            SELECT DISTINCT g.id_materia
            FROM CargaAcademica ca
            JOIN Grupos g ON ca.id_grupo=g.id_grupo
            WHERE ca.id_estudiante=? AND ca.periodo=?
        ) AS ins
        JOIN Materias m ON m.id_materia=ins.id_materia
        JOIN Unidades u ON u.id_materia=m.id_materia
        LEFT JOIN CalificacionesUnidad cu
            ON cu.id_unidad=u.id_unidad
           AND cu.id_estudiante=?
           AND cu.periodo=?
        ORDER BY m.semestre_plan, m.nombre, u.numero
    """, (id_estudiante, periodo, id_estudiante, periodo))

    materias = {}
    for fila in filas:
        id_materia = fila["id_materia"]
        if id_materia not in materias:
            materias[id_materia] = {"clave": fila["clave"], "nombre": fila["nombre"],
                                    "creditos": fila["creditos"], "unidades": []}
        materias[id_materia]["unidades"].append({
            "numero": fila["numero"], "nombre": fila["nombre_unidad"],
            "calificacion": float(fila["calificacion"]) if fila["calificacion"] is not None else None,
        })
    return list(materias.values())


def paquetes(id_estudiante, periodo):
    estudiante = _uno("SELECT semestre,id_carrera FROM Estudiantes WHERE id_estudiante=?",
                      (id_estudiante,))
    if not estudiante:
        return []
    filas = _filas("""
        SELECT p.id_paquete,p.clave_paquete,p.descripcion,
               m.clave AS m_clave,m.nombre AS m_nombre,m.creditos,
               g.dia_semana,
                CONVERT(VARCHAR(5), g.hora_inicio, 108) AS hi,
                CONVERT(VARCHAR(5), g.hora_fin,    108) AS hf,
               g.aula,
               ISNULL(mae.nombre,g.docente) AS docente
        FROM Paquetes p
        JOIN PaqueteMaterias pm ON p.id_paquete=pm.id_paquete
        JOIN Materias m         ON pm.id_materia=m.id_materia
        LEFT JOIN Grupos g      ON g.id_paquete=p.id_paquete
                               AND g.id_materia=m.id_materia
                               AND g.periodo=?
        LEFT JOIN Maestros mae  ON g.id_maestro=mae.id_maestro
        WHERE p.semestre=? AND p.id_carrera=?
        ORDER BY p.clave_paquete, m.nombre, g.dia_semana
    """, (periodo, estudiante["semestre"], estudiante["id_carrera"]))

    paquetes = {}
    for fila in filas:
        id_paquete = fila["id_paquete"]
        if id_paquete not in paquetes:
            paquetes[id_paquete] = {"id": id_paquete, "clave": fila["clave_paquete"],
                                    "descripcion": fila["descripcion"], "materias": {}}
        clave = fila["m_clave"]
        if clave not in paquetes[id_paquete]["materias"]:
            paquetes[id_paquete]["materias"][clave] = {
                "clave": fila["m_clave"], "nombre": fila["m_nombre"],
                "creditos": fila["creditos"], "docente": fila["docente"], "horarios": []}
        if fila["dia_semana"]:
            paquetes[id_paquete]["materias"][clave]["horarios"].append(
                {"dia": fila["dia_semana"], "inicio": fila["hi"],
                 "fin": fila["hf"], "aula": fila["aula"]})
    resultado = []
    for paquete in paquetes.values():
        paquete["materias"] = list(paquete["materias"].values())
        resultado.append(paquete)
    return resultado


def _limpiar_carga(cursor, id_estudiante, periodo):
    cursor.execute("DELETE FROM CargaAcademica WHERE id_estudiante=? AND periodo=?",
                   id_estudiante, periodo)
    cursor.execute("DELETE FROM Kardex WHERE id_estudiante=? AND periodo=? AND estatus='CURSANDO'",
                   id_estudiante, periodo)
    cursor.execute("DELETE FROM CalificacionesUnidad WHERE id_estudiante=? AND periodo=?",
                   id_estudiante, periodo)


def inscribir_paquete(id_estudiante, id_paquete, periodo):
    with _cursor() as cursor:
        _limpiar_carga(cursor, id_estudiante, periodo)
        cursor.execute("SELECT id_grupo FROM Grupos WHERE id_paquete=? AND periodo=?",
                       id_paquete, periodo)
        grupos = [fila[0] for fila in cursor.fetchall()]
        if not grupos:
            raise SinGrupos("No hay grupos para este paquete en el periodo actual")
        for id_grupo in grupos:
            cursor.execute("INSERT INTO CargaAcademica (id_estudiante,id_grupo,periodo) VALUES(?,?,?)",
                           id_estudiante, id_grupo, periodo)
        cursor.execute("""
            SELECT DISTINCT m.id_materia FROM PaqueteMaterias pm
            JOIN Materias m ON pm.id_materia=m.id_materia
            WHERE pm.id_paquete=?
        """, id_paquete)
        materias = [fila[0] for fila in cursor.fetchall()]
        for id_materia in materias:
            cursor.execute("INSERT INTO Kardex (id_estudiante,id_materia,periodo,calificacion,estatus) VALUES(?,?,?,NULL,'CURSANDO')",
                           id_estudiante, id_materia, periodo)
        cursor.execute("""
            SELECT u.id_unidad FROM Unidades u
            JOIN PaqueteMaterias pm ON u.id_materia=pm.id_materia
            WHERE pm.id_paquete=?
        """, id_paquete)
        unidades = [fila[0] for fila in cursor.fetchall()]
        for id_unidad in unidades:
            cursor.execute("INSERT INTO CalificacionesUnidad (id_estudiante,id_unidad,periodo,calificacion) VALUES(?,?,?,NULL)",
                           id_estudiante, id_unidad, periodo)
    return {"ok": True,
            "mensaje": f"Paquete inscrito correctamente. {len(materias)} materias registradas."}


def materias_disponibles(id_estudiante, periodo):
    estudiante = _uno("SELECT semestre,id_carrera FROM Estudiantes WHERE id_estudiante=?",
                      (id_estudiante,))
    if not estudiante:
        return []
    filas = _filas("""
        SELECT m.id_materia,m.clave,m.nombre,m.creditos,
               g.id_grupo,g.dia_semana,
                CONVERT(VARCHAR(5), g.hora_inicio, 108) AS hora_inicio,
                CONVERT(VARCHAR(5), g.hora_fin,    108) AS hora_fin,
               g.aula,ISNULL(mae.nombre,g.docente) AS nombre_maestro,
               mae.email AS email_maestro, mae.departamento
        FROM Materias m
        JOIN Grupos g      ON g.id_materia=m.id_materia AND g.periodo=?
        LEFT JOIN Maestros mae ON g.id_maestro=mae.id_maestro
        WHERE m.semestre_plan=? AND m.id_carrera=?
        ORDER BY m.nombre, g.id_grupo, g.dia_semana
    """, (periodo, estudiante["semestre"], estudiante["id_carrera"]))
    inscritos = {fila["id_grupo"] for fila in _filas(
        "SELECT id_grupo FROM CargaAcademica WHERE id_estudiante=? AND periodo=?",
        (id_estudiante, periodo))}

    materias = {}
    for fila in filas:
        id_materia = fila["id_materia"]
        if id_materia not in materias:
            materias[id_materia] = {"id_materia": id_materia, "clave": fila["clave"],
                                    "nombre": fila["nombre"], "creditos": fila["creditos"],
                                    "grupos": {}}
        id_grupo = fila["id_grupo"]
        if id_grupo not in materias[id_materia]["grupos"]:
            materias[id_materia]["grupos"][id_grupo] = {
                "id_grupo": id_grupo, "maestro": fila["nombre_maestro"] or "–",
                "email": fila["email_maestro"], "depto": fila["departamento"],
                "aula": fila["aula"], "hora_inicio": fila["hora_inicio"],
                "hora_fin": fila["hora_fin"], "dias": [],
                "inscrito": id_grupo in inscritos}
        materias[id_materia]["grupos"][id_grupo]["dias"].append(fila["dia_semana"])

    resultado = []
    for materia in materias.values():
        materia["grupos"] = list(materia["grupos"].values())
        resultado.append(materia)
    return resultado


def cargar_grupos(id_estudiante, grupos_ids, periodo):
    with _cursor() as cursor:
        _limpiar_carga(cursor, id_estudiante, periodo)
        placeholders = ",".join(["?"] * len(grupos_ids))
        cursor.execute(f"""
            SELECT g.id_grupo,g.dia_semana,g.hora_inicio,g.hora_fin,m.nombre
            FROM Grupos g JOIN Materias m ON g.id_materia=m.id_materia
            WHERE g.id_grupo IN ({placeholders})
        """, *grupos_ids)
        filas = cursor.fetchall()
        for i, a in enumerate(filas):
            for b in filas[i + 1:]:
                if a[1] == b[1] and not (a[3] <= b[2] or a[2] >= b[3]):
                    raise ConflictoHorario(f"Choque entre {a[4]} y {b[4]} el {a[1]}")
        for id_grupo in grupos_ids:
            cursor.execute("INSERT INTO CargaAcademica (id_estudiante,id_grupo,periodo) VALUES(?,?,?)",
                           id_estudiante, id_grupo, periodo)
        cursor.execute(f"""
            SELECT DISTINCT id_materia FROM Grupos WHERE id_grupo IN ({placeholders})
        """, *grupos_ids)
        materias = [fila[0] for fila in cursor.fetchall()]
        for id_materia in materias:
            cursor.execute("INSERT INTO Kardex (id_estudiante,id_materia,periodo,calificacion,estatus) VALUES(?,?,?,NULL,'CURSANDO')",
                           id_estudiante, id_materia, periodo)
            cursor.execute("SELECT id_unidad FROM Unidades WHERE id_materia=?", id_materia)
            for fila in cursor.fetchall():
                cursor.execute("INSERT INTO CalificacionesUnidad (id_estudiante,id_unidad,periodo,calificacion) VALUES(?,?,?,NULL)",
                               id_estudiante, fila[0], periodo)
    return {"ok": True, "mensaje": f"{len(materias)} materia(s) cargadas correctamente."}


def estadisticas(id_estudiante):
    promedio = _uno("SELECT dbo.fn_PromedioEstudiante(?) AS promedio", (id_estudiante,))["promedio"]
    creditos = _uno("SELECT dbo.fn_CreditosAcumulados(?) AS creditos", (id_estudiante,))["creditos"]
    return {"promedio_bd": float(promedio) if promedio else 0.0,
            "creditos_bd": creditos or 0}
