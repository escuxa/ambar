"""
AMBAR ITT Tijuana - Backend Flask v8.2
Periodo activo: 2026SEM1
Kardex inicial: solo APROBADAS/REPROBADAS/POR_CURSAR
Al inscribir paquete: agrega CURSANDO al kardex + CargaAcademica
"""
import os
import sys
import threading
import webbrowser
from functools import wraps

from flask import Flask, redirect, render_template, request, jsonify, session, url_for
from werkzeug.security import check_password_hash

from config import BUNDLE_DIR, FROZEN, cargar_config
from database import repositorio as repo

cargar_config()
app = Flask(__name__, template_folder=str(BUNDLE_DIR / "templates"), static_folder=str(BUNDLE_DIR / "static"))
app.secret_key = os.environ.get("SECRET_KEY", "ambar-itt-secret-2025")

PERIODO = "2026SEM1"


def login_required(f):
    @wraps(f)
    def dec(*args, **kwargs):
        if "estudiante_id" not in session:
            return redirect(url_for("login_page"))
        return f(*args, **kwargs)
    return dec


@app.route("/")
def index():
    return redirect(url_for("inicio") if "estudiante_id" in session else url_for("login_page"))


@app.route("/login")
def login_page():
    return render_template("login.html")


@app.route("/inicio")
@login_required
def inicio():
    return render_template("app.html", seccion="inicio")


@app.route("/horario")
@login_required
def horario():
    return render_template("app.html", seccion="horario")


@app.route("/kardex")
@login_required
def kardex():
    return render_template("app.html", seccion="kardex")


@app.route("/carga-academica")
@login_required
def carga_academica():
    return render_template("app.html", seccion="carga")


@app.route("/calificaciones")
@login_required
def calificaciones_page():
    return render_template("app.html", seccion="calificaciones")


@app.route("/api/login", methods=["POST"])
def api_login():
    datos = request.get_json()
    nc = datos.get("numero_control", "").strip()
    pw = datos.get("password", "").strip()
    if not nc or not pw:
        return jsonify({"error": "Ingresa tu numero de control y contrasena"}), 400
    try:
        fila = repo.credenciales(nc)
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500
    if not fila:
        return jsonify({"error": "Numero de control no encontrado"}), 401
    if fila["password_hash"] == "placeholder":
        return jsonify({"error": "La BD no tiene contraseñas asignadas. Elige la opcion 1 en el exe y responde s para cargarla."}), 409
    if not check_password_hash(fila["password_hash"], pw):
        return jsonify({"error": "Contrasena incorrecta"}), 401
    session["estudiante_id"] = fila["id_estudiante"]
    session["nombre_completo"] = f"{fila['nombre']} {fila['apellido_p']} {fila['apellido_m'] or ''}".strip()
    session["carrera"] = fila["carrera"]
    session["numero_control"] = fila["numero_control"]
    return jsonify({
        "ok": True,
        "nombre": session["nombre_completo"],
        "carrera": fila["carrera"],
        "semestre": fila["semestre"],
        "estatus": fila["estatus"],
        "ingreso": fila["ingreso"],
        "creditos_acum": fila["creditos_acum"],
        "creditos_total": fila["creditos_total"],
        "prom_sin_rep": float(fila["prom_sin_rep"]),
        "prom_con_rep": float(fila["prom_con_rep"]),
        "prom_ult_sem": float(fila["prom_ult_sem"]),
        "numero_control": fila["numero_control"],
        "email": fila["email"],
    })


@app.route("/api/logout", methods=["POST"])
def api_logout():
    session.clear()
    return jsonify({"ok": True})


@app.route("/api/perfil")
@login_required
def api_perfil():
    try:
        perfil = repo.perfil(session["estudiante_id"])
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500
    if not perfil:
        return jsonify({"error": "No encontrado"}), 404
    return jsonify(perfil)


@app.route("/api/horario")
@login_required
def api_horario():
    try:
        return jsonify(repo.horario(session["estudiante_id"], PERIODO))
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500


@app.route("/api/kardex")
@login_required
def api_kardex():
    try:
        return jsonify(repo.kardex(session["estudiante_id"]))
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500


@app.route("/api/calificaciones")
@login_required
def api_calificaciones():
    try:
        return jsonify(repo.calificaciones(session["estudiante_id"], PERIODO))
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500


@app.route("/api/paquetes")
@login_required
def api_paquetes():
    try:
        return jsonify(repo.paquetes(session["estudiante_id"], PERIODO))
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500


@app.route("/api/inscribir-paquete", methods=["POST"])
@login_required
def api_inscribir_paquete():
    datos = request.get_json()
    id_paquete = datos.get("id_paquete")
    if not id_paquete:
        return jsonify({"error": "Falta id_paquete"}), 400
    try:
        return jsonify(repo.inscribir_paquete(session["estudiante_id"], id_paquete, PERIODO))
    except repo.SinGrupos as ex:
        return jsonify({"error": str(ex)}), 404
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500


@app.route("/api/materias-disponibles")
@login_required
def api_materias_disponibles():
    try:
        return jsonify(repo.materias_disponibles(session["estudiante_id"], PERIODO))
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500


@app.route("/api/cargar-materias", methods=["POST"])
@login_required
def api_cargar_materias():
    datos = request.get_json()
    grupos_ids = datos.get("grupos", [])
    if not grupos_ids:
        return jsonify({"error": "No seleccionaste ninguna materia"}), 400
    try:
        return jsonify(repo.cargar_grupos(session["estudiante_id"], grupos_ids, PERIODO))
    except repo.ConflictoHorario as ex:
        return jsonify({"error": str(ex)}), 409
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500


@app.route("/api/estadisticas-bd")
@login_required
def api_estadisticas_bd():
    try:
        return jsonify(repo.estadisticas(session["estudiante_id"]))
    except Exception as ex:
        return jsonify({"error": str(ex)}), 500


if __name__ == "__main__":
    if FROZEN and os.environ.get("AMBAR_NO_PROMPT") != "1":
        if "--uninstall" in sys.argv:
            opcion = "2"
        else:
            print("\n===== AMBAR ITT =====")
            print("1) Instalar / ejecutar")
            print("2) Desinstalar")
            print("3) Salir")
            opcion = input("Elige una opcion [1]: ").strip() or "1"
        if opcion == "2":
            from desinstalar import ejecutar as desinstalar_app
            desinstalar_app()
            sys.exit(0)
        elif opcion in ("3", "salir"):
            sys.exit(0)
        elif opcion != "1":
            print("Opcion no valida; continuando con instalar/ejecutar.")
        if input("¿Cargar la base de datos desde GitHub? [s/N]: ").strip().lower() in ("s", "si", "sí", "y", "yes"):
            try:
                from setup_db import ejecutar as cargar_database
                cargar_database()
            except Exception as ex:
                print(f"No se pudo cargar la base de datos: {ex}")
    puerto = int(os.environ.get("PORT", "5000"))
    if FROZEN:
        threading.Timer(1.0, lambda: webbrowser.open(f"http://localhost:{puerto}")).start()
    app.run(host="0.0.0.0", port=puerto, debug=not FROZEN and os.environ.get("FLASK_DEBUG") == "1")
