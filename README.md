
El siguiente proyecto es de caracter académico y consiste en una aplicación web para el registro y consulta de personas y clientes, pensada como base de un sistema orientado al sector turismo. Está construida en Python con Flask para la parte web y Microsoft SQL Server como motor de base de datos, siguiendo una organización de tipo MVC (Modelo - Vista - Controlador) para separar la conexión a datos, la lógica de negocio y las vistas.

La idea central del proyecto es practicar la integración entre una aplicación Flask y una base de datos relacional: desde el diseño de las tablas y los procedimientos almacenados en SQL Server, hasta el consumo de esos procedimientos desde Python y su presentación en una interfaz web sencilla con Bootstrap.

## Fases del proyecto

El desarrollo se fue dando en etapas:

- **Diseño de la base de datos.** Se definió el esquema ADJG con las tablas persona y cliente, y se crearon los procedimientos almacenados (sp_insertarPersona, sp_ListarPersonas, sp_ListarClientes) que concentran la lógica de acceso a los datos.
- **Preparación del entorno.** Configuración del entorno virtual, definición de dependencias en requirements.txt, y manejo de credenciales mediante variables de entorno (.env / .env.example) para no exponer datos sensibles de conexión.
- **Construcción del backend.** Implementación de la capa de conexión (database/conexion.py), los modelos de datos (models/) y los controladores (controllers/) que ejecutan los stored procedures.
- **Vistas y rutas iniciales.** Desarrollo de las plantillas HTML y las rutas en app.py para listar personas/clientes y registrar nuevas personas.
- **Ampliación del CRUD (en desarrollo).** Falta completar las opciones de editar y eliminar registros, que ya están contempladas en la interfaz pero aún no funcionan del todo.

## Competencias que se van a desarrollar

- Desarrollo backend con Python y Flask (rutas, formularios, renderizado de plantillas).
- Diseño de bases de datos relacionales y modelado de tablas en SQL Server.
- Escritura de pr
- Manejo de configuración y credenciales de forma segura con variables de entorno.
- Maquetado de interfaces con HTML, Jinja2 y Bootstrap.
- Uso de Git para el control de versiones del proyecto.

## Estructura del proyecto

```
TurismoPeru_2026/
│
├── controllers/
│   ├── listar_controller.py    # Listado de personas y clientes
│   └── persona_controller.py   # Registro de nuevas personas
│
├── database/
│   └── conexion.py             # Conexión a SQL Server con pyodbc
│
├── models/
│   ├── cliente.py
│   └── persona.py
│
├── procedures/
│   ├── sp_InsertarPersona.sql
│   ├── sp_ListarCliente.sql
│   └── sp_ListarPersona.sql
│
├── scripts/
│   └── create_files.py         # Script para generar la estructura de carpetas
│
├── static/                     # Archivos estáticos (CSS, JS, imágenes)
│
├── templates/
│   ├── index.html               # Vista con el listado de personas
│   ├── clientes.html            # Vista con el listado de clientes
│   └── insertar.html            # Formulario de registro
├── .env.example                # Plantilla de variables de entorno
├── .gitignore
├── app.py                      # Rutas principales de la aplicación Flask
├── config.py                   # Carga de variables de entorno para la conexión a la BD
└── requirements.txt            # Dependencias del proyecto
```

## Tecnologías
```
Python y Flask para el backend, SQL Server como base de datos, pyodbc como conector, python-dotenv para el
manejo de variables de entorno, y HTML con Jinja2 y Bootstrap para las vistas.
```

## Requisitos
Para ejecutar el proyecto se necesita tener instalado:
- **Python 3.10 o superior**.
- **Microsoft ODBC Driver 18 for SQL Server**, requerido por pyodbc para poder conectarse a la base de datos.
- Acceso a una instancia de **SQL Server** (local o remota) con el esquema ADJG y sus tablas (persona, cliente) ya creadas.
- Las dependencias listadas en requirements.txt: flask, pyodbc, python-dotenv.

## Cómo ejecutarlo
1. Crear un entorno virtual e instalar las dependencias con pip install -r requirements.txt.
2. Copiar .env.example como .env y completar los datos de conexión a la base de datos.
3. Ejecutar los scripts de la carpeta procedures/ sobre la base de datos para crear los stored procedures.
4. Levantar la aplicación con python app.py.

## Estado actual
Por ahora funcionan el listado y el registro de personas/clientes. Las funciones de editar y eliminar todavía
están en desarrollo.Proyecto desarrollado aplicando conceptos de Big Data, Python y bases de datos NoSQL.

## AUTOR
```
Antony David Julcamoro Gutty -- Fecha: 10.08.2026
