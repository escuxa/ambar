import os
import re
from pathlib import Path

import pyodbc
from dotenv import load_dotenv

load_dotenv()

BASE_DIR = Path(__file__).resolve().parent
ARCHIVOS = (
    "00_create_database.sql",
    "01_tablas.sql",
    "02_catalogos.sql",
    "03_grupos.sql",
    "04_unidades.sql",
    "05_kardex.sql",
    "06_calificaciones_unidad.sql",
    "07_funciones.sql",
)


def _cadena_conexion(base_datos=None):
    driver = os.environ.get("DB_DRIVER", "{ODBC Driver 17 for SQL Server}")
    servidor = os.environ.get("DB_SERVER", "DESKTOP-V8N09SK")
    base = base_datos or os.environ.get("DB_NAME", "AmbarITT")
    cadena = (f"DRIVER={driver};SERVER={servidor};DATABASE={base};"
              "TrustServerCertificate=yes;")
    usuario = os.environ.get("DB_USER")
    contrasena = os.environ.get("DB_PASS")
    if usuario and contrasena:
        return cadena + f"UID={usuario};PWD={contrasena};"
    return cadena + "Trusted_Connection=yes;"


def get_conn(base_datos=None, autocommit=False):
    return pyodbc.connect(_cadena_conexion(base_datos), autocommit=autocommit)


def _batches(ruta):
    texto = Path(ruta).read_text(encoding="utf-8")
    batches = []
    actual = []
    for linea in texto.splitlines():
        if re.fullmatch(r"\s*GO(?:\s+\d+)?\s*", linea, re.IGNORECASE):
            if any(parte.strip() for parte in actual):
                batches.append("\n".join(actual))
            actual = []
        else:
            actual.append(linea)
    if any(parte.strip() for parte in actual):
        batches.append("\n".join(actual))
    return batches


def ejecutar_archivo(ruta, conn=None):
    propia = conn is None
    if propia:
        conn = get_conn(autocommit=True)
    try:
        cursor = conn.cursor()
        for batch in _batches(ruta):
            cursor.execute(batch)
    finally:
        if propia:
            conn.close()


def aplicar_schema():
    maestro = get_conn("master", autocommit=True)
    try:
        ejecutar_archivo(BASE_DIR / ARCHIVOS[0], maestro)
    finally:
        maestro.close()
    for nombre in ARCHIVOS[1:]:
        conn = get_conn(autocommit=True)
        try:
            ejecutar_archivo(BASE_DIR / nombre, conn)
        finally:
            conn.close()
    print("Esquema AmbarITT aplicado correctamente")


if __name__ == "__main__":
    aplicar_schema()
