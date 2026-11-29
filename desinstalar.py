import subprocess
import sys
import tempfile
from pathlib import Path

from config import CONFIG_DIR, FROZEN
from database.db import get_conn
from setup_db import _leer_env


def _borrar_bd(nombre):
    seguro = nombre.replace("]", "]]")
    conn = get_conn("master", autocommit=True)
    try:
        cursor = conn.cursor()
        cursor.execute("SELECT 1 FROM sys.databases WHERE name = ?", (nombre,))
        if cursor.fetchone() is None:
            print(f"La base de datos '{nombre}' no existe")
            return
        cursor.execute(f"ALTER DATABASE [{seguro}] SET SINGLE_USER WITH ROLLBACK IMMEDIATE")
        cursor.execute(f"DROP DATABASE [{seguro}]")
        print(f"Base de datos '{nombre}' eliminada")
    finally:
        conn.close()


def _eliminar_archivos():
    ruta_env = CONFIG_DIR / ".env"
    if ruta_env.is_file():
        ruta_env.unlink()
        print("Eliminado .env")
    exe = Path(sys.executable)
    lot = Path(tempfile.gettempdir()) / "ambar_uninstall.bat"
    lot.write_text(
        "@echo off\n"
        "timeout /t 2 /nobreak >nul\n"
        f'del /f /q "{exe}"\n'
        f'del /f /q "{lot}"\n',
        encoding="ascii",
    )
    subprocess.Popen(["cmd", "/c", str(lot)], creationflags=0x00000008 | 0x08000000)
    print("El ejecutable se borrara al cerrar esta ventana.")


def ejecutar():
    if not FROZEN:
        print("El desinstalador solo esta disponible en el ejecutable.")
        return
    if input("¿Desinstalar AMBAR ITT? [s/N]: ").strip().lower() not in ("s", "si", "sí", "y", "yes"):
        print("Operacion cancelada")
        return

    base = _leer_env().get("DB_NAME") or "AmbarITT"
    if input(f"¿Borrar tambien la base de datos '{base}'? [s/N]: ").strip().lower() in ("s", "si", "sí", "y", "yes"):
        try:
            _borrar_bd(base)
        except Exception as ex:
            print(f"No se pudo borrar la base de datos: {ex}")

    _eliminar_archivos()
    print("Desinstalacion terminada.")
    sys.exit(0)
