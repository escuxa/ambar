# AMBAR ITT Tijuana – Portal Estudiantil
Sistema web que simula la plataforma AMBAR del Tecnológico Nacional de México (Tijuana).

## Stack
- **Backend**: Python 3.10+ · Flask
- **Base de datos**: SQL Server (local o remoto)
- **Frontend**: HTML · CSS · JavaScript puro

---

## Release de Windows (.exe)

El release `latest` publica `AmbarITT-win64.zip`. El ZIP contiene **solo** `AmbarITT.exe` y `.env.example`; los 8 archivos `.sql` **no** van dentro: se descargan desde GitHub únicamente si respondes `s` a la pregunta de carga de la base de datos.

### 1. Usuario de Windows que ejecuta el exe

| Requisito | Detalle |
|-----------|---------|
| Permisos de carpeta | El exe crea y actualiza `.env` **en la misma carpeta donde está el exe**. Descomprímelo en un lugar escribible, por ejemplo `C:\AmbarITT\` o `%USERPROFILE%\Documents\AmbarITT\`. Evita `C:\Program Files\` a menos que ejecutes como administrador. |
| Mismo usuario que en SQL | Si eliges autenticación de Windows, SQL Server ve al usuario de Windows que ejecuta el exe. Da los permisos de SQL a **ese mismo usuario** y no lo ejecutes como otro usuario. |
| Acceso a internet | Necesario solo si respondes `s`: el exe descarga los `.sql` desde `raw.githubusercontent.com`. |
| Red y puerto | El puerto `5000` debe estar libre. El exe abre solo `http://localhost:5000` en el navegador. |

> "Ejecutar como administrador" no cambia automáticamente los permisos de SQL: si tu login de SQL es tu usuario normal, ejecuta el exe con ese usuario normal.

### 2. Requisitos previos (los instala el administrador una sola vez)

- **SQL Server** instalado y en ejecución (Express funciona), o un SQL Server remoto accesible.
- **ODBC Driver 17 for SQL Server** instalado. Si el servidor tiene ODBC Driver 18, responde `{ODBC Driver 18 for SQL Server}` en la pregunta de driver.
- **Permisos en SQL Server**:

| Lo que haces | Permiso necesario |
|--------------|-------------------|
| Responder `s` (crear la BD) | Rol `dbcreator` o `sysadmin` en el servidor. El primer script **borra y vuelve a crear** la base de datos. |
| Responder `n` con la BD ya cargada | `db_datareader` + `db_datawriter` sobre la base `AmbarITT`. |
| Autenticación de Windows | La cuenta de Windows del exe debe existir como login de SQL con los roles anteriores. |

`sa` es un **usuario de SQL Server**, no un usuario de Windows. Para usarlo debes responder `n` a "Usar autenticación de Windows" y escribir su contraseña.

### 3. Flujo al ejecutar `AmbarITT.exe`

Aparece un menú en la terminal:

```text
===== AMBAR ITT =====
1) Instalar / ejecutar
2) Desinstalar
3) Salir
Elige una opcion [1]:
```

1. **Opción 1** (o Enter): el exe crea `.env` junto a él si no existe (copia de `.env.example`) y pregunta `¿Cargar la base de datos desde GitHub? [s/N]:`.
2. Si respondes `s`, pide servidor, nombre de BD, driver, tipo de autenticación y —si no es Windows Auth— usuario y contraseña; luego pide confirmación porque **borrará la BD existente**.
3. Descarga los 8 `.sql`, los aplica en orden y crea las contraseñas de los usuarios demo.
4. Si respondes `n`, solo usa el `.env` existente y arranca el servidor; la BD debe estar cargada de antemano.
5. **Opción 2**: abre el desinstalador (pregunta si borrar la BD). **Opción 3**: cierra sin hacer nada.

`AMBAR_NO_PROMPT=1` omite el menú y arranca directo.

### 4. Ejemplos de la respuesta `s`

**Ejemplo A — SQL Server Express local con `sa`:**

```text
Elige una opcion [1]: 1
¿Cargar la base de datos desde GitHub? [s/N]: s
Servidor SQL [localhost\SQLEXPRESS]: .\SQLEXPRESS
Nombre de la BD [AmbarITT]:
Driver ODBC [{ODBC Driver 17 for SQL Server}]:
Usar autenticación de Windows? [s/N]: n
Usuario SQL [sa]: sa
Contrasena SQL (Enter = mantener actual): MiPasswordReal123!

ADVERTENCIA: se BORRARA la base de datos 'AmbarITT' si existe y se creara de nuevo.
Continuar? [s/N]: s

Descargando esquema desde GitHub...
Descargado 00_create_database.sql
...
Aplicando esquema...
Esquema aplicado correctamente
Creando usuarios demo...
Base de datos lista.
```

Una línea en blanco después de `:` significa **presionar Enter** para aceptar el valor entre corchetes.

**Ejemplo B — Autenticación de Windows (instancia por defecto):**

```text
Elige una opcion [1]: 1
¿Cargar la base de datos desde GitHub? [s/N]: s
Servidor SQL [localhost\SQLEXPRESS]: localhost
Nombre de la BD [AmbarITT]:
Driver ODBC [{ODBC Driver 17 for SQL Server}]:
Usar autenticación de Windows? [s/N]: s
ADVERTENCIA: ...
Continuar? [s/N]: s
```

Aquí el usuario de Windows que ejecuta el exe debe tener `dbcreator` (o `sysadmin`) en SQL Server. No se piden usuario ni contraseña.

**Ejemplo C — SQL Server remoto con usuario propio:**

```text
Elige una opcion [1]: 1
¿Cargar la base de datos desde GitHub? [s/N]: s
Servidor SQL [localhost\SQLEXPRESS]: 192.168.0.10\SQLEXPRESS
Nombre de la BD [AmbarITT]:
Usar autenticación de Windows? [s/N]: n
Usuario SQL [sa]: ambar_app
Contrasena SQL (Enter = mantener actual): PasswordDelCliente123!
```

El servidor remoto debe permitir conexiones y tener abierto el puerto correspondiente (1433 para la instancia por defecto).

### 5. Después de cargar la BD

Inicia sesión con número de control `23212051` y contraseña `12345` (también `23212030` y `23212075`).

Los `INSERT` de `database/02_catalogos.sql` ya incluyen el hash de `12345`, y el asistente del exe lo vuelve a asignar al final de la carga (`setup_db.py:54`). Si cargaste el esquema a mano con una versión anterior de los `.sql`, el campo `password_hash` quedó en `placeholder`: vuelve a ejecutar el exe, elige la opción 1 y responde `s`, o ejecuta `python crear_usuario.py` desde el código fuente.

### 6. Variables opcionales

| Variable | Uso |
|----------|-----|
| `AMBAR_NO_PROMPT=1` | Omite la pregunta inicial y arranca directo (útil para servicios o CI). |
| `AMBAR_REPO` | Repositorio del cual descargar los `.sql` (por defecto `escuxa/ambar`). |
| `AMBAR_REF` | Rama o tag de ese repositorio (por defecto `main`). |

Se pueden poner en el `.env` junto al exe o como variables de entorno de Windows.

### 7. Desinstalar

En el menú principal elige la **opción 2**, o ejecuta el exe con el argumento `--uninstall`:

```text
Elige una opcion [1]: 2
```

```text
AmbarITT.exe --uninstall
```

También puedes crear un acceso directo con ese argumento. El asistente pregunta:

```text
¿Desinstalar AMBAR ITT? [s/N]: s
¿Borrar tambien la base de datos 'AmbarITT'? [s/N]: s
Base de datos 'AmbarITT' eliminada
Eliminado .env
El ejecutable se borrara al cerrar esta ventana.
Desinstalacion terminada.
```

- Responder `n` a la segunda pregunta conserva la base de datos y solo elimina `.env` y el exe.
- Responder `s` borra la BD indicada en `DB_NAME` del `.env`; necesitas los mismos permisos de SQL que para cargarla (`dbcreator`/`sysadmin`).
- El exe se elimina solo porque Windows no permite borrarlo mientras está en ejecución: se agenda un pequeño script en `%TEMP%` que lo borra 2 segundos después de cerrar la ventana.
- Si cambiaste el `sa` o la autenticación de Windows, el borrado de BD puede fallar; el exe y el `.env` se eliminan de todos modos.

### 8. Problemas comunes

- **`Named Pipes Provider: Could not open a connection ... [53]`**: el servidor o la instancia no son correctos, o SQL Server no está iniciado. Revisa `services.msc` → `SQL Server (SQLEXPRESS)`, prueba `.\SQLEXPRESS`, `localhost\SQLEXPRESS` o solo `localhost` si es instancia por defecto. Si es remoto, habilita TCP/IP en *SQL Server Configuration Manager* y revisa el firewall.
- **`Login failed for user 'sa' (18456)`**: la contraseña es incorrecta. `TuPassword123!` es solo un ejemplo: el asistente no la acepta y debes escribir la contraseña real de `sa`. Para recuperarla, entra a SSMS con autenticación de Windows, abre *Seguridad → Inicios de sesión → sa → Propiedades* y asigna una contraseña; si `sa` está deshabilitado, actívalo en la pestaña *Estado* y cambia *Propiedades del servidor → Seguridad* a **Modo de autenticación de SQL Server y Windows**, reiniciando el servicio. Otra opción es responder `s` a "Usar autenticación de Windows" y dar permisos `dbcreator`/`sysadmin` a tu usuario de Windows.
- **`Contrasena incorrecta` con `12345`**: la BD se cargó con la versión anterior de `02_catalogos.sql`, donde los hashes decían `placeholder`. Vuelve a cargar la BD con el exe (opción 1, responder `s`) para que se asignen los hashes reales.
- **`POST /api/login HTTP/1.1` 500**: la app inició pero no conectó con SQL Server; revisa el `.env` junto al exe y vuelve a responder `s`.
- **No aparece `.env`**: estás ejecutando el exe desde una carpeta de solo lectura; muévelo a `Documentos\AmbarITT` o ejecútalo como administrador.

---

## Estructura del proyecto (desarrollo)

```
ambar_itt/
├── app.py                  ← Servidor Flask + todas las rutas API
├── config.py               ← Rutas del bundle y carga de .env
├── setup_db.py             ← Asistente del exe: descarga y aplica la BD
├── desinstalar.py          ← Asistente del exe: borra BD, .env y el exe
├── crear_usuario.py        ← Script para generar password hash en BD
├── AmbarITT.spec           ← Configuración de PyInstaller
├── requirements.txt
├── .env.example            ← Copia como .env y configura
├── .github/workflows/build-exe.yml ← CI que compila y publica el ZIP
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

## Instalación desde código fuente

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
