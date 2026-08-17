# Sistema CAR (Control de Asistencias y Reportes)

Plataforma web modular desarrollada con Flask y PostgreSQL para la gestión y control escolar de asistencias, justificantes y reportes académicos.

## 🚀 Tecnologías utilizadas
* **Backend:** Python con Flask
* **Frontend:** HTML5, CSS3 y Jinja2
* **Base de Datos:** PostgreSQL

## 📋 Requisitos previos
Asegúrate de tener instalado en tu computadora:
* Python (3.8 o superior)
* PostgreSQL / pgAdmin

## 📝Nota:
Asegúrate de usar la versión neto para no tener que modificar nada

---

## ⚙️ Instrucciones de instalación y ejecución

### 1. Clonar el repositorio
Clona este repositorio en tu máquina local:
```bash
git clone <url-de-tu-repositorio>
cd <nombre-de-la-carpeta>
```

2. Instalar las dependencias de Python
Instala las librerías necesarias ejecutando el siguiente comando en tu terminal:

```bash
pip install -r requirements.txt
```

3. Configurar la Base de Datos
Abre pgAdmin y crea una base de datos vacía llamada car_db.

Restaura o importa el archivo de respaldo respaldo_car.sql con el formato Plain para cargar las tablas, relaciones y los usuarios mock precargados.

Verifica en tu archivo app.py que las credenciales de conexión a PostgreSQL (DB_USER y DB_PASS) coincidan con las de tu entorno local.

4. Ejecutar la aplicación
Inicia el servidor local de Flask ejecutando:

```bash
python app.py
```
Abre tu navegador web e ingresa a las siguientes direcciones para probar el sistema:
👉 http://127.0.0.1:5000/alumno
👉 http://127.0.0.1:5000/docente
👉 http://127.0.0.1:5000/admin

Para modificar el usurio se hace desde el archivo de app.py
