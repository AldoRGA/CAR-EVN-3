from flask import Flask, render_template, request, redirect, url_for, flash, session
import os
from werkzeug.utils import secure_filename
from datetime import datetime, date
import psycopg2
import psycopg2.extras # <-- Importante para manejar los datos como diccionarios
import calendar

app = Flask(__name__)

# OBLIGATORIO para usar flash messages
app.secret_key = 'alguna_clave_super_secreta'

# Carpeta donde se guardarán los justificantes
app.config['UPLOAD_FOLDER'] = 'static/archivos'

# Configuración de conexión a PostgreSQL
DB_HOST = "localhost"
DB_NAME = "car_db"
DB_USER = "postgres"
DB_PASS = "contraseña" #<-------- Modificar según tu configuración

def get_db_connection():
    conn = psycopg2.connect(
        host=DB_HOST,
        database=DB_NAME,
        user=DB_USER,
        password=DB_PASS
    )
    return conn

# -------------------------------------------------------------
# RUTAS DE LA APLICACIÓN
# -------------------------------------------------------------

@app.route('/alumno')
def vista_alumno():
    conn = get_db_connection()
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)

    # Obtenemos el ID dinámico de la sesión activa
    id_actual = session.get('id_usuario')

    # 1. Datos del alumno (IDs de alumnos:
                            #8	"Aldo García"
                            #9	"Ernesto López"
                            #10	"Yovani Cástulo"
                            #11	"Arely González"
                            #12	"Vicente Cedillo"
                            #13	"Mateo Ramírez"
                            #14	"Sofía Mendoza"
                            #15	"Diego Hernández"
                            #16	"Camila Torres"
                            #17	"Javier Espinoza")

    #Nota: Cambiar todos los IDs de la funcion para cambiar al alumno seleccionado

    cur.execute("SELECT * FROM usuarios_mock WHERE id_usuario = 8 AND rol = 'alumno'")
    datos_alumno = cur.fetchone()
    
    # 2. Desglose de materias y faltas (Consulta SQL de totalización)
    query_materias = """
        SELECT 
            m.nombre AS materia,
            u.nombre AS docente,
            COUNT(a.id_asistencia) FILTER (WHERE a.estado = 'asistencia') AS asistencias,
            COUNT(a.id_asistencia) FILTER (WHERE a.estado = 'falta') AS faltas
        FROM inscripciones i
        JOIN asignaciones_clases ac ON i.id_grupo = ac.id_grupo
        JOIN materias m ON ac.id_materia = m.id_materia
        JOIN usuarios_mock u ON ac.id_docente = u.id_usuario
        LEFT JOIN asistencias a ON ac.id_asignacion = a.id_asignacion AND a.id_alumno = i.id_alumno
        WHERE i.id_alumno = 8
        GROUP BY m.nombre, u.nombre;
    """
    cur.execute(query_materias)
    lista_materias = cur.fetchall()
    
    # 3. Calcular totales globales para la tarjeta de resumen
    total_asistencias = sum(materia['asistencias'] for materia in lista_materias)
    total_faltas = sum(materia['faltas'] for materia in lista_materias)

    # 4. Estatus del último justificante
    # Ordenamos por id_justificante DESC para traer siempre el más reciente
    cur.execute("""
        SELECT estado 
        FROM justificantes 
        WHERE id_alumno = 8
        ORDER BY id_justificante DESC 
        LIMIT 1
    """)
    ultimo_justificante = cur.fetchone()
    
    # Si tiene justificantes toma el estado, si no, dice "Sin solicitudes"
    estatus = ultimo_justificante['estado'] if ultimo_justificante else 'Sin solicitudes'

    # ---------------------------------------------------------
    # 5. Historial de registros individuales con observaciones
    # ---------------------------------------------------------
    cur.execute("""
        SELECT m.nombre AS materia, a.fecha, a.estado, a.observaciones
        FROM asistencias a
        JOIN asignaciones_clases ac ON a.id_asignacion = ac.id_asignacion
        JOIN materias m ON ac.id_materia = m.id_materia
        WHERE a.id_alumno = 8
        ORDER BY a.fecha DESC
        LIMIT 15
    """)
    historial_detallado = cur.fetchall()
    
    # ---------------------------------------------------------
    # 6. Obtener el grupo del alumno (NUEVO)
    # ---------------------------------------------------------
    cur.execute("""
        SELECT g.nombre_grupo 
        FROM inscripciones i
        JOIN grupos g ON i.id_grupo = g.id_grupo
        WHERE i.id_alumno = 8
        LIMIT 1
    """)
    grupo_bd = cur.fetchone()
    nombre_grupo = grupo_bd['nombre_grupo'] if grupo_bd else 'Sin asignar'

    # ---------------------------------------------------------
    # 7. Calcular el porcentaje general (NUEVO)
    # ---------------------------------------------------------
    total_clases = total_asistencias + total_faltas
    if total_clases > 0:
        porcentaje_total = round((total_asistencias / total_clases) * 100)
    else:
        porcentaje_total = 0 
    
    cur.close()
    conn.close()
    
    # Mandamos TODAS las variables al HTML (Actualizado)
    return render_template(
        'asistencia_vista_alumnos.html', 
        alumno=datos_alumno, 
        materias=lista_materias,
        total_asistencias=total_asistencias,
        total_faltas=total_faltas,
        estatus_justificante=estatus,
        historial=historial_detallado,
        nombre_grupo=nombre_grupo,
        porcentaje_total=porcentaje_total
    )

@app.route('/subir_justificante', methods=['POST'])
def subir_justificante():
    try:
        # Usamos .get() para evitar errores si el campo no existe
        fecha_inicio = request.form.get('fecha_inicio')
        fecha_fin = request.form.get('fecha_fin')
        motivo = request.form.get('motivo')
        archivo = request.files.get('archivo_pdf')
        
        # VALIDACIÓN MANUAL: Dispara la ventana de error si falta algo
        if not fecha_inicio or not fecha_fin or not motivo or not archivo or archivo.filename == '':
            flash('Ocurrió un error al procesar la solicitud.', 'error')
            return redirect(url_for('vista_alumno'))
            
        # Si todo está bien, continuamos guardando
        if archivo.filename.endswith('.pdf'):
            nombre_seguro = secure_filename(archivo.filename)
            ruta_guardado = os.path.join(app.config['UPLOAD_FOLDER'], nombre_seguro)
            archivo.save(ruta_guardado)
            
            conn = get_db_connection()
            cur = conn.cursor()
            
            cur.execute("""
                INSERT INTO justificantes (id_alumno, fecha_inicio, fecha_fin, motivo, ruta_archivo, estado)
                VALUES (%s, %s, %s, %s, %s, 'pendiente')
            """, (1, fecha_inicio, fecha_fin, motivo, nombre_seguro))
            
            conn.commit()
            cur.close()
            conn.close()
            
            # Mensaje de ÉXITO
            flash('El proceso se completó correctamente.', 'success')
        else:
            flash('Ocurrió un error al procesar la solicitud (Formato no válido).', 'error')
            
    except Exception as e:
        flash('Ocurrió un error al procesar la solicitud.', 'error')
        
    return redirect(url_for('vista_alumno'))

@app.route('/docente')
def vista_docente():
    # Revisamos si el docente seleccionó un grupo en el menú desplegable
    id_asignacion_seleccionada = request.args.get('id_asignacion')
    
    # Capturamos la fecha del calendario o ponemos la de hoy por defecto
    fecha_calendario = request.args.get('fecha')
    if not fecha_calendario:
        fecha_calendario = date.today().isoformat()

    # Detectar fin de semana ---
    fecha_obj = datetime.strptime(fecha_calendario, '%Y-%m-%d').date()
    es_fin_de_semana = fecha_obj.weekday() >= 5 # 5 es Sábado, 6 es Domingo
        
    conn = get_db_connection()
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)
    
    # 1. Traer datos del docente 
    # IDs del Docente: 
    # 1	    "Janet Díaz"
    # 2	    "Michelle Colín"
    # 3	    "Alfredo Dorado"
    # 4	    "Daniel Bravo"
    # 5	    "Alfredo Paz"
    # 6	    "Dhamary González"
    # 7	    "Fabiola González")

    cur.execute("SELECT * FROM usuarios_mock WHERE id_usuario = 4 AND rol = 'docente'")
    datos_docente = cur.fetchone()
    
    # 2. Traer las clases (materias y grupos) que imparte este docente
    cur.execute("""
        SELECT ac.id_asignacion, m.nombre AS materia, g.nombre_grupo 
        FROM asignaciones_clases ac
        JOIN materias m ON ac.id_materia = m.id_materia
        JOIN grupos g ON ac.id_grupo = g.id_grupo
        WHERE ac.id_docente = 4
    """)
    clases_docente = cur.fetchall()
    
    # 3. Si ya seleccionó una clase
    alumnos_db = []
    fechas_historial = []
    matriz_asistencia = {}
    ya_paso_lista = False # Bandera de bloqueo
    
    # Variables para la navegación (Paginación de 10 en 10)
    offset = int(request.args.get('offset', 0))
    hay_mas_anteriores = False
    hay_mas_recientes = offset > 0
    
    if id_asignacion_seleccionada:
        # A) Extraer las últimas 10 fechas únicas de clase (con el salto del offset)
        cur.execute("""
            SELECT DISTINCT fecha 
            FROM asistencias 
            WHERE id_asignacion = %s 
            ORDER BY fecha DESC 
            LIMIT 10 OFFSET %s
        """, (id_asignacion_seleccionada, offset))
        fechas_db = cur.fetchall()
        
        # Invertimos las fechas para que se lean cronológicamente de izquierda a derecha en la tabla
        fechas_historial = [f['fecha'] for f in fechas_db]
        fechas_historial.reverse()
        
        # B) Saber si hay MÁS fechas hacia atrás para activar el botón "Anterior"
        cur.execute("SELECT COUNT(DISTINCT fecha) FROM asistencias WHERE id_asignacion = %s", (id_asignacion_seleccionada,))
        total_fechas = cur.fetchone()[0]
        if (offset + 10) < total_fechas:
            hay_mas_anteriores = True

        # C) Traer a TODOS los alumnos del grupo
        cur.execute("""
            SELECT u.id_usuario AS id_alumno, u.nombre, u.matricula_empleado 
            FROM inscripciones i
            JOIN usuarios_mock u ON i.id_alumno = u.id_usuario
            JOIN asignaciones_clases ac ON i.id_grupo = ac.id_grupo
            WHERE ac.id_asignacion = %s
            ORDER BY u.nombre ASC
        """, (id_asignacion_seleccionada,))
        alumnos_db = cur.fetchall()
        
        # D) Construir la estructura de la Sábana (Matriz)
        for al in alumnos_db:
            matriz_asistencia[al['id_alumno']] = {
                'nombre': al['nombre'],
                'matricula': al['matricula_empleado'],
                'asistencias': {} # Aquí guardaremos qué pasó cada día
            }

        # Validación nueva: ¿Ya hay lista de este grupo en esta fecha?
        cur.execute("""
            SELECT COUNT(*) FROM asistencias 
            WHERE id_asignacion = %s AND fecha = %s
        """, (id_asignacion_seleccionada, fecha_calendario))
        
        if cur.fetchone()[0] > 0:
            ya_paso_lista = True
            
        # E) Llenar la matriz solo si hay fechas en este bloque
        if fechas_historial:
            # Pedimos los registros solo de los 10 días que estamos viendo
            cur.execute("""
                SELECT id_alumno, fecha, estado
                FROM asistencias
                WHERE id_asignacion = %s AND fecha = ANY(%s)
            """, (id_asignacion_seleccionada, fechas_historial))
            registros = cur.fetchall()
            
            for reg in registros:
                if reg['id_alumno'] in matriz_asistencia:
                    matriz_asistencia[reg['id_alumno']]['asistencias'][reg['fecha']] = reg['estado']
                    
    cur.close()
    conn.close()
    
    return render_template('asistencia_vista_docentes.html', 
                           docente=datos_docente, 
                           clases=clases_docente, 
                           alumnos=alumnos_db if id_asignacion_seleccionada else [],
                           id_asignacion_seleccionada=id_asignacion_seleccionada,
                           fechas_historial=fechas_historial,
                           matriz_asistencia=matriz_asistencia,
                           offset=offset,
                           hay_mas_anteriores=hay_mas_anteriores,
                           hay_mas_recientes=hay_mas_recientes,
                           fecha_calendario=fecha_calendario,
                           ya_paso_lista=ya_paso_lista, # Enviamos la bandera al HTML
                           es_fin_de_semana=es_fin_de_semana) 


@app.route('/guardar_asistencia', methods=['POST'])
def guardar_asistencia():
    id_asignacion = request.form.get('id_asignacion')
    fecha = request.form.get('fecha')
    observaciones = request.form.get('observaciones', '')
    
    conn = get_db_connection()
    cur = conn.cursor()
    
    try:
        # Recorremos todos los datos que llegaron del formulario HTML
        for key, value in request.form.items():
            # Buscamos los campos que se llaman "estado_ID"
            if key.startswith('estado_'):
                # Extraemos el ID del alumno cortando el texto
                id_alumno = key.split('_')[1]
                estado = value
                
                # Insertamos el registro en la base de datos
                cur.execute("""
                    INSERT INTO asistencias (id_alumno, id_asignacion, fecha, estado, observaciones)
                    VALUES (%s, %s, %s, %s, %s)
                """, (id_alumno, id_asignacion, fecha, estado, observaciones))
        
        # Guardamos los cambios
        conn.commit()
        
    except Exception as e:
        conn.rollback()
        print(f"Error al guardar la asistencia: {e}")
        
    finally:
        cur.close()
        conn.close()
        
    # Recargamos la vista del docente manteniendo el grupo seleccionado
    return redirect(url_for('vista_docente', id_asignacion=id_asignacion, fecha=fecha))


@app.route('/admin')
def vista_admin():
    conn = get_db_connection()
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)
    
    # 1. Traer datos del empleado administrativo (IDs de administrativos:
                                                  #18	"Beatriz Adriana Morales"
                                                  #19	"Carlos Eduardo Salgado"
                                                  #20	"Laura Estefanía Vega")

    cur.execute("SELECT * FROM usuarios_mock WHERE id_usuario = 18 AND rol = 'administrativo'")
    datos_admin = cur.fetchone()
    
    # 2. Consultar los justificantes pendientes con los nuevos detalles
    query_justificantes = """
        SELECT 
            j.id_justificante, 
            u.nombre, 
            u.matricula_empleado, 
            g.nombre_grupo, 
            j.ruta_archivo,
            j.motivo,
            j.fecha_inicio,
            j.fecha_fin
        FROM justificantes j
        JOIN usuarios_mock u ON j.id_alumno = u.id_usuario
        JOIN inscripciones i ON u.id_usuario = i.id_alumno
        JOIN grupos g ON i.id_grupo = g.id_grupo
        WHERE j.estado = 'pendiente';
    """
    cur.execute(query_justificantes)
    lista_justificantes = cur.fetchall()

    # 3. NUEVO: Consultar todas las materias y grupos activos para el menú desplegable
    cur.execute("""
        SELECT ac.id_asignacion, m.nombre AS materia, g.nombre_grupo
        FROM asignaciones_clases ac
        JOIN materias m ON ac.id_materia = m.id_materia
        JOIN grupos g ON ac.id_grupo = g.id_grupo
        ORDER BY g.nombre_grupo, m.nombre
    """)
    clases_activas = cur.fetchall()


    cur.close()
    conn.close()
    
    # Mandamos las variables al HTML, incluyendo clases_activas
    return render_template('asistencia_vista_admin.html', 
                           admin=datos_admin, 
                           justificantes=lista_justificantes, 
                           clases_activas=clases_activas)

@app.route('/admin/editar_grupo')
def editar_grupo_admin():
    id_asignacion = request.args.get('id_asignacion')
    
    if not id_asignacion:
        return redirect('/admin')
    
    # --- NUEVO: Capturamos el mes y año (si no existen, usamos el actual) ---
    try:
        mes = int(request.args.get('mes', date.today().month))
        anio = int(request.args.get('anio', date.today().year))
    except ValueError:
        mes = date.today().month
        anio = date.today().year
        
    # Calcular mes anterior
    if mes == 1:
        prev_mes, prev_anio = 12, anio - 1
    else:
        prev_mes, prev_anio = mes - 1, anio
        
    # Calcular mes siguiente
    if mes == 12:
        next_mes, next_anio = 1, anio + 1
    else:
        next_mes, next_anio = mes + 1, anio
        
    nombres_meses = ["Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"]
    nombre_mes_actual = f"{nombres_meses[mes-1]} {anio}"
    # -------------------------------------------------------------------------
        
    conn = get_db_connection()
    cur = conn.cursor(cursor_factory=psycopg2.extras.DictCursor)
    
    try:
        cur.execute("""
            SELECT m.nombre AS materia, g.nombre_grupo 
            FROM asignaciones_clases ac
            JOIN materias m ON ac.id_materia = m.id_materia
            JOIN grupos g ON ac.id_grupo = g.id_grupo
            WHERE ac.id_asignacion = %s
        """, (id_asignacion,))
        info_clase = cur.fetchone()
        nombre_completo_grupo = f"{info_clase['materia']} - {info_clase['nombre_grupo']}" if info_clase else "Grupo Desconocido"

        cur.execute("""
            SELECT u.id_usuario AS id, u.nombre, u.matricula_empleado AS matricula
            FROM inscripciones i
            JOIN usuarios_mock u ON i.id_alumno = u.id_usuario
            JOIN asignaciones_clases ac ON i.id_grupo = ac.id_grupo
            WHERE ac.id_asignacion = %s
            ORDER BY u.nombre
        """, (id_asignacion,))
        alumnos = cur.fetchall()

        # Generar los días basados en el mes y año seleccionados
        num_dias = calendar.monthrange(anio, mes)[1]
        dias_del_mes = [
            {'day': dia, 'fecha': f"{anio}-{mes:02d}-{dia:02d}"}
            for dia in range(1, num_dias + 1)
        ]

        # Extraemos las asistencias del mes exacto que estamos consultando
        cur.execute("""
            SELECT id_alumno, fecha, 
                   CASE 
                       WHEN estado = 'asistencia' THEN 'A'
                       WHEN estado = 'falta' THEN 'F'
                       WHEN estado = 'retardo' THEN 'R'
                       WHEN estado = 'justificado' THEN 'J'
                       ELSE ''
                   END as inicial_estado
            FROM asistencias 
            WHERE id_asignacion = %s 
              AND EXTRACT(MONTH FROM fecha) = %s 
              AND EXTRACT(YEAR FROM fecha) = %s
        """, (id_asignacion, mes, anio))
        
        matriz_asistencia = {}
        for fila in cur.fetchall():
            id_al = fila['id_alumno']
            fecha_str = str(fila['fecha'])
            estado = fila['inicial_estado']
            
            if id_al not in matriz_asistencia:
                matriz_asistencia[id_al] = {}
            matriz_asistencia[id_al][fecha_str] = estado

    finally:
        cur.close()
        conn.close()

    return render_template('asistencia_editar_grupo.html',
                           id_asignacion_seleccionada=id_asignacion,
                           nombre_grupo=nombre_completo_grupo,
                           alumnos=alumnos,
                           dias_del_mes=dias_del_mes,
                           matriz_asistencia=matriz_asistencia,
                           mes_actual=mes,
                           anio_actual=anio,
                           nombre_mes_actual=nombre_mes_actual,
                           prev_mes=prev_mes, prev_anio=prev_anio,
                           next_mes=next_mes, next_anio=next_anio)

# --- NUEVA RUTA PARA BORRAR EL MES COMPLETO ---
@app.route('/admin/borrar_mes', methods=['POST'])
def borrar_mes_admin():
    id_asignacion = request.form.get('id_asignacion')
    mes = request.form.get('mes')
    anio = request.form.get('anio')
    
    conn = get_db_connection()
    cur = conn.cursor()
    try:
        cur.execute("""
            DELETE FROM asistencias 
            WHERE id_asignacion = %s 
              AND EXTRACT(MONTH FROM fecha) = %s 
              AND EXTRACT(YEAR FROM fecha) = %s
        """, (id_asignacion, mes, anio))
        conn.commit()
    finally:
        cur.close()
        conn.close()
    
    # Recargamos la sábana en el mismo mes después de borrar
    return redirect(url_for('editar_grupo_admin', id_asignacion=id_asignacion, mes=mes, anio=anio))

@app.route('/admin/guardar_matriz', methods=['POST'])
def guardar_matriz_admin():
    # 1. Recibimos los datos básicos de dónde estamos parados
    id_asignacion = request.form.get('id_asignacion')
    mes = request.form.get('mes')
    anio = request.form.get('anio')
    
    conn = get_db_connection()
    cur = conn.cursor()
    
    try:
        # 2. request.form contiene TODAS las casillas de la tabla. Las recorremos una por una.
        for clave, valor in request.form.items():
            
            # Solo procesamos las casillas de texto (ignoramos los hidden inputs)
            if clave.startswith('estado_'):
                # La clave viene en formato: estado_{id_alumno}_{fecha} (Ej: estado_5_2026-07-25)
                partes = clave.split('_')
                id_alumno = partes[1]
                fecha = partes[2]
                letra = valor.strip().upper()
                
                # Convertimos la inicial a la palabra completa que espera tu base de datos
                estado_db = None
                if letra == 'A': estado_db = 'asistencia'
                elif letra == 'F': estado_db = 'falta'
                elif letra == 'R': estado_db = 'retardo'
                elif letra == 'J': estado_db = 'justificado'
                
                if estado_db:
                    # Intentamos ACTUALIZAR el registro si el alumno ya tenía algo ese día
                    cur.execute("""
                        UPDATE asistencias 
                        SET estado = %s 
                        WHERE id_alumno = %s AND id_asignacion = %s AND fecha = %s
                    """, (estado_db, id_alumno, id_asignacion, fecha))
                    
                    # Si no se actualizó nada (rowcount == 0), significa que la casilla estaba vacía antes, así que INSERTAMOS
                    if cur.rowcount == 0:
                        cur.execute("""
                            INSERT INTO asistencias (id_alumno, id_asignacion, fecha, estado)
                            VALUES (%s, %s, %s, %s)
                        """, (id_alumno, id_asignacion, fecha, estado_db))
                        
                elif letra == '':
                    # Si el administrador borró la letra y dejó la casilla en blanco, ELIMINAMOS el registro
                    cur.execute("""
                        DELETE FROM asistencias 
                        WHERE id_alumno = %s AND id_asignacion = %s AND fecha = %s
                    """, (id_alumno, id_asignacion, fecha))
                    
        conn.commit()
        
        # Activamos tu ventana emergente verde de éxito (que ya tenías configurada en tu HTML base)
        flash('La sábana de asistencias se actualizó correctamente.', 'success')
        
    except Exception as e:
        conn.rollback()
        flash('Hubo un error al guardar los cambios.', 'error')
        print("Error en guardado masivo:", e)
    finally:
        cur.close()
        conn.close()
        
    # 3. Recargamos la misma pantalla, en el mismo mes y grupo para que el admin vea sus cambios reflejados
    return redirect(url_for('editar_grupo_admin', id_asignacion=id_asignacion, mes=mes, anio=anio))

@app.route('/procesar_justificante/<int:id_justificante>/<accion>', methods=['POST'])
def procesar_justificante(id_justificante, accion):
    try:
        # Validamos que la acción sea correcta
        if accion not in ['aprobar', 'rechazar']:
            flash('Acción no válida.', 'error')
            return redirect(url_for('vista_admin'))
            
        nuevo_estado = 'aprobado' if accion == 'aprobar' else 'rechazado'
        id_admin = 3 # ID simulado de Carlos Ruiz (el admin)
        
        conn = get_db_connection()
        cur = conn.cursor()
        
        # Actualizamos el estado, registramos quién lo revisó y la fecha exacta
        cur.execute("""
            UPDATE justificantes 
            SET estado = %s, id_admin_revisor = %s, fecha_revision = CURRENT_TIMESTAMP
            WHERE id_justificante = %s
        """, (nuevo_estado, id_admin, id_justificante))
        
        conn.commit()
        cur.close()
        conn.close()
        
        flash(f'El justificante ha sido {nuevo_estado} correctamente.', 'success')
        
    except Exception as e:
        flash('Ocurrió un error al procesar el justificante.', 'error')
        print(f"Error: {e}")
        
    return redirect(url_for('vista_admin'))

@app.route('/tutor')
def vista_tutor():
    return render_template('asistencia_vista_tutores.html')

if __name__ == '__main__':
    app.run(debug=True)