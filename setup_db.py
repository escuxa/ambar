import getpass
import os
import tempfile
import urllib.request
from pathlib import Path

from werkzeug.security import generate_password_hash

from config import CONFIG_DIR, SCHEMA_FILES
from database.db import aplicar_schema, get_conn

USUARIOS = (
    ("23212051", "12345"),
    ("23212030", "12345"),
    ("23212075", "12345"),
)


def _leer_env():
    valores = {}
    ruta = CONFIG_DIR / ".env"
    if ruta.is_file():
        for linea in ruta.read_text(encoding="utf-8").splitlines():
            if "=" in linea and not linea.lstrip().startswith("#"):
                clave, valor = linea.split("=", 1)
                valores[clave.strip()] = valor.strip()
    return valores


def _guardar_env(valores):
    actuales = _leer_env()
    actuales.update(valores)
    ruta = CONFIG_DIR / ".env"
    ruta.write_text("\n".join(f"{clave}={valor}" for clave, valor in actuales.items()) + "\n", encoding="utf-8")
    os.environ.update(valores)


def _url(nombre):
    repo = os.environ.get("AMBAR_REPO", "escuxa/ambar")
    ref = os.environ.get("AMBAR_REF", "main")
    return f"https://raw.githubusercontent.com/{repo}/{ref}/database/{nombre}"


def _descargar(destino, base):
    for nombre in SCHEMA_FILES:
        with urllib.request.urlopen(_url(nombre), timeout=30) as respuesta:
            texto = respuesta.read().decode("utf-8")
        if base != "AmbarITT":
            texto = texto.replace("AmbarITT", base)
        (destino / nombre).write_text(texto, encoding="utf-8")
        print(f"Descargado {nombre}")


def _crear_usuarios():
    conn = get_conn()
    try:
        cursor = conn.cursor()
        for numero_control, password in USUARIOS:
            cursor.execute(
                "UPDATE Estudiantes SET password_hash = ? WHERE numero_control = ?",
                (generate_password_hash(password), numero_control),
            )
            print(f"Contrasena lista: {numero_control}")
        conn.commit()
    finally:
        conn.close()


def ejecutar():
    actuales = _leer_env()
    servidor_default = actuales.get("DB_SERVER") or r"localhost\SQLEXPRESS"
    base_default = actuales.get("DB_NAME") or "AmbarITT"
    driver_default = actuales.get("DB_DRIVER") or "{ODBC Driver 17 for SQL Server}"
    usuario_default = actuales.get("DB_USER", "")
    contrasena_default = actuales.get("DB_PASS", "")

    print("\nConfiguracion de SQL Server")
    servidor = input(f"Servidor SQL [{servidor_default}]: ").strip() or servidor_default
    base = input(f"Nombre de la BD [{base_default}]: ").strip() or base_default
    driver = input(f"Driver ODBC [{driver_default}]: ").strip() or driver_default
    if input("Usar autenticacion de Windows? [s/N]: ").strip().lower() in ("s", "si", "sí", "y", "yes"):
        usuario = ""
        contrasena = ""
    else:
        usuario = input(f"Usuario SQL [{usuario_default}]: ").strip() or usuario_default
        while True:
            contrasena = getpass.getpass("Contrasena SQL (Enter = mantener actual): ").strip()
            if not contrasena:
                contrasena = contrasena_default
            if contrasena and contrasena != "TuPassword123!":
                break
            print("Escribe la contrasena real; 'TuPassword123!' es solo un ejemplo.")

    print(f"\nADVERTENCIA: se BORRARA la base de datos '{base}' si existe y se creara de nuevo.")
    if input("Continuar? [s/N]: ").strip().lower() not in ("s", "si", "sí", "y", "yes"):
        print("Operacion cancelada")
        return

    _guardar_env({
        "DB_SERVER": servidor,
        "DB_NAME": base,
        "DB_DRIVER": driver,
        "DB_USER": usuario,
        "DB_PASS": contrasena,
    })

    try:
        prueba = get_conn("master", autocommit=True)
        prueba.close()
    except Exception as ex:
        print(f"\nNo se pudo conectar a SQL Server: {ex}")
        print("Revisa servidor, usuario/contraseña o elige autenticación de Windows con permisos dbcreator/sysadmin.")
        return

    with tempfile.TemporaryDirectory() as temporal:
        destino = Path(temporal)
        print("\nDescargando esquema desde GitHub...")
        _descargar(destino, base)
        print("\nAplicando esquema...")
        try:
            aplicar_schema(destino)
        except Exception as ex:
            print(f"\nNo se pudo aplicar el esquema: {ex}")
            print("El usuario necesita rol dbcreator o sysadmin en SQL Server.")
            return

    print("Creando usuarios demo...")
    _crear_usuarios()
    print("\nBase de datos lista.")
