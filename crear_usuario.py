"""
Script para crear/actualizar contraseñas de estudiantes en AmbarITT.
Uso: python crear_usuario.py
"""

from werkzeug.security import generate_password_hash

from database.db import get_conn

# ── Estudiantes a registrar ───────────────────────────────────────────────────
USUARIOS = [
    ("23212051", "12345"),   # Andres Leonardo Ramirez Gonzalez
    ("23212030", "12345"),   # Angel Cassiel Neyra Mendez
    ("23212075", "12345"),   # Joel Carrera Aguirre
]

conn = get_conn()
cur  = conn.cursor()

for numero_control, password in USUARIOS:
    hash_pwd = generate_password_hash(password)
    cur.execute(
        "UPDATE Estudiantes SET password_hash = ? WHERE numero_control = ?",
        hash_pwd, numero_control
    )
    if cur.rowcount > 0:
        print(f"✓ Contraseña actualizada: {numero_control}")
    else:
        print(f"✗ No encontrado:          {numero_control}")

conn.commit()
conn.close()
print("\nListo.")
