import sys
from pathlib import Path

from dotenv import load_dotenv

FROZEN = getattr(sys, "frozen", False)
BUNDLE_DIR = Path(getattr(sys, "_MEIPASS", Path(__file__).resolve().parent))
CONFIG_DIR = Path(sys.executable).resolve().parent if FROZEN else Path(__file__).resolve().parent

SCHEMA_FILES = (
    "00_create_database.sql",
    "01_tablas.sql",
    "02_catalogos.sql",
    "03_grupos.sql",
    "04_unidades.sql",
    "05_kardex.sql",
    "06_calificaciones_unidad.sql",
    "07_funciones.sql",
)


def cargar_config():
    ruta = CONFIG_DIR / ".env"
    if FROZEN and not ruta.exists():
        plantilla = BUNDLE_DIR / ".env.example"
        if plantilla.exists():
            ruta.write_text(plantilla.read_text(encoding="utf-8"), encoding="utf-8")
    load_dotenv(ruta)
