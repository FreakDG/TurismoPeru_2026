from pathlib import Path

# Ruta Carpetas
carpetas = ["database", "models", "controllers", "templates", "static", "procedures"]

for carpeta in carpetas:
    # Crear carpeta si no existe
    ruta = Path.cwd() / f"./{carpeta}" #Indicamos la ruta para las carpetas
    ruta.mkdir(parents=True, exist_ok=True) #Creamos la carpeta
    print (f'{carpeta} lista en {ruta}') #Mensaje de confirmación