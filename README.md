# AMBAR ITT Tijuana – Portal Estudiantil
Sistema web que simula la plataforma AMBAR del Tecnológico Nacional de México (Tijuana).

## Stack
- **Backend**: Python 3.10+ · Flask
- **Base de datos**: SQL Server (local o remoto)
- **Frontend**: HTML · CSS · JavaScript puro

---

## Estructura del proyecto

```
ambar_itt/
├── app.py                  ← Servidor Flask + todas las rutas API
├── crear_usuario.py        ← Script para generar password hash en BD
├── requirements.txt
├── .env.example            ← Copia como .env y configura
├── database/
│   ├── 00_create_database.sql
│   ├── 01_tablas.sql
│   ├── 02_catalogos.sql
│   ├── 03_grupos.sql
│   ├── 04_unidades.sql
│   ├── 05_kardex.sql
│   ├── 06_calificaciones_unidad.sql
│   ├── 07_funciones.sql
│   ├── db.py               ← Conexión, driver ODBC y aplicador del esquema
│   └── repositorio.py      ← Consultas por dominio usadas por app.py
├── templates/
│   ├── login.html          ← Pantalla de inicio de sesión
│   └── app.html            ← Shell principal (todas las secciones)
└── static/
    ├── css/style.css       ← Estilos (tema azul marino AMBAR)
    └── js/app.js           ← Lógica frontend (navegación, fetch API)
```

---

## Pasos de instalación

### 1. Clonar / abrir en VS Code
Abre la carpeta `ambar_itt` en VS Code.

### 2. Crear entorno virtual
```bash
python -m venv .venv
# Windows:
.venv\Scripts\activate
# Mac/Linux:
source .venv/bin/activate
```

### 3. Instalar dependencias
```bash
pip install -r requirements.txt
```

### 4. Instalar ODBC Driver (si no lo tienes)
Descarga **ODBC Driver 17 for SQL Server** desde:
https://docs.microsoft.com/en-us/sql/connect/odbc/download-odbc-driver-for-sql-server

En Linux también se necesita `unixodbc` (provee `libodbc.so.2`).

### 5. Configurar variables de entorno
```bash
copy .env.example .env   # Windows
cp .env.example .env     # Mac/Linux
```
Edita `.env` con tus credenciales de SQL Server:
```
DB_SERVER=localhost\SQLEXPRESS
DB_NAME=AmbarITT
DB_USER=sa
DB_PASS=TuPassword123!
```
Si `DB_USER`/`DB_PASS` están vacíos se usa autenticación de Windows (`Trusted_Connection`).

### 6. Aplicar el esquema modular
```bash
python -m database.db
```
Ejecuta en orden los 8 archivos de `database/`: base de datos, tablas, catálogos,
grupos, unidades, kardex, calificaciones por unidad y funciones.

### 7. Crear contraseña del usuario demo
```bash
python crear_usuario.py
```
Esto hashea la contraseña `12345` para los números de control `23212051`, `23212030` y `23212075`.

### 8. Ejecutar el servidor
```bash
python app.py
```
Abre el navegador en: **http://localhost:5000**

---

## Credenciales de prueba
| Campo           | Valor      |
|-----------------|------------|
| Número Control  | 23212051   |
| Contraseña      | 12345      |

---

## Secciones implementadas

| Sección          | Descripción                                               |
|------------------|-----------------------------------------------------------|
| **Inicio**       | Identificación del estudiante, créditos y promedios       |
| **Horario**      | Tabla visual por día y hora con colores por materia       |
| **Kárdex**       | Historial completo agrupado por semestre con colores       |
| **Carga de Materias** | Selección de paquetes e inscripción                 |
| **Calificaciones** | Próximamente                                           |

---

## API Endpoints

| Método | Ruta                     | Descripción                        |
|--------|--------------------------|------------------------------------|
| POST   | `/api/login`             | Autenticar estudiante              |
| POST   | `/api/logout`            | Cerrar sesión                      |
| GET    | `/api/perfil`            | Datos del estudiante en sesión     |
| GET    | `/api/horario`           | Horario semestral inscrito         |
| GET    | `/api/kardex`            | Historial académico completo       |
| GET    | `/api/paquetes`          | Paquetes disponibles por semestre  |
| POST   | `/api/inscribir-paquete` | Inscribir un paquete de materias   |
