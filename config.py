import sys
from pathlib import Path

from dotenv import load_dotenv

FROZEN = getattr(sys, "frozen", False)
BUNDLE_DIR = Path(getattr(sys, "_MEIPASS", Path(__file__).resolve().parent))
CONFIG_DIR = Path(sys.executable).resolve().parent if FROZEN else Path(__file__).resolve().parent


def cargar_config():
    ruta = CONFIG_DIR / ".env"
    if FROZEN and not ruta.exists():
        plantilla = BUNDLE_DIR / ".env.example"
        if plantilla.exists():
            ruta.write_text(plantilla.read_text(encoding="utf-8"), encoding="utf-8")
    load_dotenv(ruta)
