--
-- PostgreSQL database dump
--

\restrict eILCWhrJbQaW4Uys9B7selG67iP8uElqM1QFRXZVd2Enmq46dGETAY4F8wcyiFM

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-08-10 20:30:12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 226 (class 1259 OID 24674)
-- Name: asignaciones_clases; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.asignaciones_clases (
    id_asignacion integer NOT NULL,
    id_docente integer,
    id_materia integer,
    id_grupo integer
);


--
-- TOC entry 225 (class 1259 OID 24673)
-- Name: asignaciones_clases_id_asignacion_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asignaciones_clases_id_asignacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5131 (class 0 OID 0)
-- Dependencies: 225
-- Name: asignaciones_clases_id_asignacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asignaciones_clases_id_asignacion_seq OWNED BY public.asignaciones_clases.id_asignacion;


--
-- TOC entry 232 (class 1259 OID 24735)
-- Name: asistencias; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.asistencias (
    id_asistencia integer NOT NULL,
    id_asignacion integer,
    id_alumno integer,
    fecha date DEFAULT CURRENT_DATE NOT NULL,
    estado character varying(15) NOT NULL,
    observaciones text
);


--
-- TOC entry 231 (class 1259 OID 24734)
-- Name: asistencias_id_asistencia_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asistencias_id_asistencia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5132 (class 0 OID 0)
-- Dependencies: 231
-- Name: asistencias_id_asistencia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asistencias_id_asistencia_seq OWNED BY public.asistencias.id_asistencia;


--
-- TOC entry 238 (class 1259 OID 24806)
-- Name: avisos_tutores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.avisos_tutores (
    id_aviso integer NOT NULL,
    id_admin integer,
    mensaje text NOT NULL,
    fecha_publicacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    activo boolean DEFAULT true
);


--
-- TOC entry 237 (class 1259 OID 24805)
-- Name: avisos_tutores_id_aviso_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.avisos_tutores_id_aviso_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5133 (class 0 OID 0)
-- Dependencies: 237
-- Name: avisos_tutores_id_aviso_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.avisos_tutores_id_aviso_seq OWNED BY public.avisos_tutores.id_aviso;


--
-- TOC entry 224 (class 1259 OID 24663)
-- Name: grupos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.grupos (
    id_grupo integer NOT NULL,
    nombre_grupo character varying(20) NOT NULL
);


--
-- TOC entry 223 (class 1259 OID 24662)
-- Name: grupos_id_grupo_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.grupos_id_grupo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5134 (class 0 OID 0)
-- Dependencies: 223
-- Name: grupos_id_grupo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.grupos_id_grupo_seq OWNED BY public.grupos.id_grupo;


--
-- TOC entry 228 (class 1259 OID 24697)
-- Name: inscripciones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inscripciones (
    id_inscripcion integer NOT NULL,
    id_alumno integer,
    id_grupo integer
);


--
-- TOC entry 227 (class 1259 OID 24696)
-- Name: inscripciones_id_inscripcion_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inscripciones_id_inscripcion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5135 (class 0 OID 0)
-- Dependencies: 227
-- Name: inscripciones_id_inscripcion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inscripciones_id_inscripcion_seq OWNED BY public.inscripciones.id_inscripcion;


--
-- TOC entry 234 (class 1259 OID 24758)
-- Name: justificantes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.justificantes (
    id_justificante integer NOT NULL,
    id_alumno integer,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    motivo text NOT NULL,
    ruta_archivo character varying(255) NOT NULL,
    estado character varying(20) DEFAULT 'pendiente'::character varying,
    id_admin_revisor integer,
    fecha_solicitud timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    fecha_revision timestamp without time zone
);


--
-- TOC entry 233 (class 1259 OID 24757)
-- Name: justificantes_id_justificante_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.justificantes_id_justificante_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5136 (class 0 OID 0)
-- Dependencies: 233
-- Name: justificantes_id_justificante_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.justificantes_id_justificante_seq OWNED BY public.justificantes.id_justificante;


--
-- TOC entry 222 (class 1259 OID 24654)
-- Name: materias; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.materias (
    id_materia integer NOT NULL,
    nombre character varying(100) NOT NULL
);


--
-- TOC entry 221 (class 1259 OID 24653)
-- Name: materias_id_materia_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.materias_id_materia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5137 (class 0 OID 0)
-- Dependencies: 221
-- Name: materias_id_materia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.materias_id_materia_seq OWNED BY public.materias.id_materia;


--
-- TOC entry 236 (class 1259 OID 24784)
-- Name: observaciones_docentes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.observaciones_docentes (
    id_observacion integer NOT NULL,
    id_docente integer,
    id_grupo integer,
    observacion text NOT NULL,
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- TOC entry 235 (class 1259 OID 24783)
-- Name: observaciones_docentes_id_observacion_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.observaciones_docentes_id_observacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5138 (class 0 OID 0)
-- Dependencies: 235
-- Name: observaciones_docentes_id_observacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.observaciones_docentes_id_observacion_seq OWNED BY public.observaciones_docentes.id_observacion;


--
-- TOC entry 230 (class 1259 OID 24715)
-- Name: tutores_grupos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tutores_grupos (
    id_asignacion_tutor integer NOT NULL,
    id_tutor integer,
    id_grupo integer
);


--
-- TOC entry 229 (class 1259 OID 24714)
-- Name: tutores_grupos_id_asignacion_tutor_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tutores_grupos_id_asignacion_tutor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5139 (class 0 OID 0)
-- Dependencies: 229
-- Name: tutores_grupos_id_asignacion_tutor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tutores_grupos_id_asignacion_tutor_seq OWNED BY public.tutores_grupos.id_asignacion_tutor;


--
-- TOC entry 220 (class 1259 OID 24641)
-- Name: usuarios_mock; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.usuarios_mock (
    id_usuario integer NOT NULL,
    nombre character varying(100) NOT NULL,
    matricula_empleado character varying(20) NOT NULL,
    rol character varying(20) NOT NULL
);


--
-- TOC entry 219 (class 1259 OID 24640)
-- Name: usuarios_mock_id_usuario_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.usuarios_mock_id_usuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5140 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_mock_id_usuario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.usuarios_mock_id_usuario_seq OWNED BY public.usuarios_mock.id_usuario;


--
-- TOC entry 4904 (class 2604 OID 24677)
-- Name: asignaciones_clases id_asignacion; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asignaciones_clases ALTER COLUMN id_asignacion SET DEFAULT nextval('public.asignaciones_clases_id_asignacion_seq'::regclass);


--
-- TOC entry 4907 (class 2604 OID 24738)
-- Name: asistencias id_asistencia; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias ALTER COLUMN id_asistencia SET DEFAULT nextval('public.asistencias_id_asistencia_seq'::regclass);


--
-- TOC entry 4914 (class 2604 OID 24809)
-- Name: avisos_tutores id_aviso; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avisos_tutores ALTER COLUMN id_aviso SET DEFAULT nextval('public.avisos_tutores_id_aviso_seq'::regclass);


--
-- TOC entry 4903 (class 2604 OID 24666)
-- Name: grupos id_grupo; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grupos ALTER COLUMN id_grupo SET DEFAULT nextval('public.grupos_id_grupo_seq'::regclass);


--
-- TOC entry 4905 (class 2604 OID 24700)
-- Name: inscripciones id_inscripcion; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inscripciones ALTER COLUMN id_inscripcion SET DEFAULT nextval('public.inscripciones_id_inscripcion_seq'::regclass);


--
-- TOC entry 4909 (class 2604 OID 24761)
-- Name: justificantes id_justificante; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.justificantes ALTER COLUMN id_justificante SET DEFAULT nextval('public.justificantes_id_justificante_seq'::regclass);


--
-- TOC entry 4902 (class 2604 OID 24657)
-- Name: materias id_materia; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.materias ALTER COLUMN id_materia SET DEFAULT nextval('public.materias_id_materia_seq'::regclass);


--
-- TOC entry 4912 (class 2604 OID 24787)
-- Name: observaciones_docentes id_observacion; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.observaciones_docentes ALTER COLUMN id_observacion SET DEFAULT nextval('public.observaciones_docentes_id_observacion_seq'::regclass);


--
-- TOC entry 4906 (class 2604 OID 24718)
-- Name: tutores_grupos id_asignacion_tutor; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tutores_grupos ALTER COLUMN id_asignacion_tutor SET DEFAULT nextval('public.tutores_grupos_id_asignacion_tutor_seq'::regclass);


--
-- TOC entry 4901 (class 2604 OID 24644)
-- Name: usuarios_mock id_usuario; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios_mock ALTER COLUMN id_usuario SET DEFAULT nextval('public.usuarios_mock_id_usuario_seq'::regclass);


--
-- TOC entry 5113 (class 0 OID 24674)
-- Dependencies: 226
-- Data for Name: asignaciones_clases; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.asignaciones_clases (id_asignacion, id_docente, id_materia, id_grupo) FROM stdin;
1	1	1	1
2	2	2	1
3	3	3	1
4	4	4	1
5	5	5	1
6	6	6	1
7	2	7	1
8	1	1	2
9	2	2	2
10	3	3	2
11	4	4	2
12	3	5	2
13	7	6	2
14	2	7	2
\.


--
-- TOC entry 5119 (class 0 OID 24735)
-- Dependencies: 232
-- Data for Name: asistencias; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.asistencias (id_asistencia, id_asignacion, id_alumno, fecha, estado, observaciones) FROM stdin;
1	2	8	2026-08-10	asistencia	
2	2	11	2026-08-10	asistencia	
3	2	9	2026-08-10	asistencia	
4	2	12	2026-08-10	asistencia	
5	2	10	2026-08-10	asistencia	
6	2	8	2026-08-07	asistencia	HOLAAAA
7	2	11	2026-08-07	asistencia	HOLAAAA
8	2	9	2026-08-07	asistencia	HOLAAAA
9	2	12	2026-08-07	asistencia	HOLAAAA
10	2	10	2026-08-07	asistencia	HOLAAAA
\.


--
-- TOC entry 5125 (class 0 OID 24806)
-- Dependencies: 238
-- Data for Name: avisos_tutores; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.avisos_tutores (id_aviso, id_admin, mensaje, fecha_publicacion, activo) FROM stdin;
\.


--
-- TOC entry 5111 (class 0 OID 24663)
-- Dependencies: 224
-- Data for Name: grupos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.grupos (id_grupo, nombre_grupo) FROM stdin;
1	EVN-3
2	DSM-3
\.


--
-- TOC entry 5115 (class 0 OID 24697)
-- Dependencies: 228
-- Data for Name: inscripciones; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inscripciones (id_inscripcion, id_alumno, id_grupo) FROM stdin;
1	8	1
2	9	1
3	10	1
4	11	1
5	12	1
6	13	2
7	14	2
8	15	2
9	16	2
10	17	2
\.


--
-- TOC entry 5121 (class 0 OID 24758)
-- Dependencies: 234
-- Data for Name: justificantes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.justificantes (id_justificante, id_alumno, fecha_inicio, fecha_fin, motivo, ruta_archivo, estado, id_admin_revisor, fecha_solicitud, fecha_revision) FROM stdin;
\.


--
-- TOC entry 5109 (class 0 OID 24654)
-- Dependencies: 222
-- Data for Name: materias; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.materias (id_materia, nombre) FROM stdin;
1	Inglés III
2	Desarrollo del Pensamiento y Toma de Decisiones
3	Cálculo Integral
4	Tópicos de Calidad para el Diseño de Software
5	Bases de Datos
6	Proyecto Integrador I
7	Tutoría
\.


--
-- TOC entry 5123 (class 0 OID 24784)
-- Dependencies: 236
-- Data for Name: observaciones_docentes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.observaciones_docentes (id_observacion, id_docente, id_grupo, observacion, fecha_registro) FROM stdin;
\.


--
-- TOC entry 5117 (class 0 OID 24715)
-- Dependencies: 230
-- Data for Name: tutores_grupos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.tutores_grupos (id_asignacion_tutor, id_tutor, id_grupo) FROM stdin;
1	2	1
2	2	2
\.


--
-- TOC entry 5107 (class 0 OID 24641)
-- Dependencies: 220
-- Data for Name: usuarios_mock; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.usuarios_mock (id_usuario, nombre, matricula_empleado, rol) FROM stdin;
1	Janet Díaz	DOC001	docente
2	Michelle Colín	DOC002	docente
3	Alfredo Dorado	DOC003	docente
4	Daniel Bravo	DOC004	docente
5	Alfredo Paz	DOC005	docente
6	Dhamary González	DOC006	docente
7	Fabiola González	DOC007	docente
8	Aldo García	ALU2601	alumno
9	Ernesto López	ALU2602	alumno
10	Yovani Cástulo	ALU2603	alumno
11	Arely González	ALU2604	alumno
12	Vicente Cedillo	ALU2605	alumno
13	Mateo Ramírez	ALU2606	alumno
14	Sofía Mendoza	ALU2607	alumno
15	Diego Hernández	ALU2608	alumno
16	Camila Torres	ALU2609	alumno
17	Javier Espinoza	ALU2610	alumno
18	Beatriz Adriana Morales	ADM1001	administrativo
19	Carlos Eduardo Salgado	ADM1002	administrativo
20	Laura Estefanía Vega	ADM1003	administrativo
\.


--
-- TOC entry 5141 (class 0 OID 0)
-- Dependencies: 225
-- Name: asignaciones_clases_id_asignacion_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.asignaciones_clases_id_asignacion_seq', 14, true);


--
-- TOC entry 5142 (class 0 OID 0)
-- Dependencies: 231
-- Name: asistencias_id_asistencia_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.asistencias_id_asistencia_seq', 10, true);


--
-- TOC entry 5143 (class 0 OID 0)
-- Dependencies: 237
-- Name: avisos_tutores_id_aviso_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.avisos_tutores_id_aviso_seq', 1, false);


--
-- TOC entry 5144 (class 0 OID 0)
-- Dependencies: 223
-- Name: grupos_id_grupo_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.grupos_id_grupo_seq', 2, true);


--
-- TOC entry 5145 (class 0 OID 0)
-- Dependencies: 227
-- Name: inscripciones_id_inscripcion_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.inscripciones_id_inscripcion_seq', 10, true);


--
-- TOC entry 5146 (class 0 OID 0)
-- Dependencies: 233
-- Name: justificantes_id_justificante_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.justificantes_id_justificante_seq', 1, false);


--
-- TOC entry 5147 (class 0 OID 0)
-- Dependencies: 221
-- Name: materias_id_materia_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.materias_id_materia_seq', 7, true);


--
-- TOC entry 5148 (class 0 OID 0)
-- Dependencies: 235
-- Name: observaciones_docentes_id_observacion_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.observaciones_docentes_id_observacion_seq', 1, false);


--
-- TOC entry 5149 (class 0 OID 0)
-- Dependencies: 229
-- Name: tutores_grupos_id_asignacion_tutor_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.tutores_grupos_id_asignacion_tutor_seq', 2, true);


--
-- TOC entry 5150 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_mock_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.usuarios_mock_id_usuario_seq', 20, true);


--
-- TOC entry 4928 (class 2606 OID 24680)
-- Name: asignaciones_clases asignaciones_clases_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asignaciones_clases
    ADD CONSTRAINT asignaciones_clases_pkey PRIMARY KEY (id_asignacion);


--
-- TOC entry 4936 (class 2606 OID 24746)
-- Name: asistencias asistencias_id_asignacion_id_alumno_fecha_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias
    ADD CONSTRAINT asistencias_id_asignacion_id_alumno_fecha_key UNIQUE (id_asignacion, id_alumno, fecha);


--
-- TOC entry 4938 (class 2606 OID 24744)
-- Name: asistencias asistencias_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias
    ADD CONSTRAINT asistencias_pkey PRIMARY KEY (id_asistencia);


--
-- TOC entry 4944 (class 2606 OID 24817)
-- Name: avisos_tutores avisos_tutores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avisos_tutores
    ADD CONSTRAINT avisos_tutores_pkey PRIMARY KEY (id_aviso);


--
-- TOC entry 4924 (class 2606 OID 24672)
-- Name: grupos grupos_nombre_grupo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grupos
    ADD CONSTRAINT grupos_nombre_grupo_key UNIQUE (nombre_grupo);


--
-- TOC entry 4926 (class 2606 OID 24670)
-- Name: grupos grupos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grupos
    ADD CONSTRAINT grupos_pkey PRIMARY KEY (id_grupo);


--
-- TOC entry 4930 (class 2606 OID 24703)
-- Name: inscripciones inscripciones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_pkey PRIMARY KEY (id_inscripcion);


--
-- TOC entry 4940 (class 2606 OID 24772)
-- Name: justificantes justificantes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.justificantes
    ADD CONSTRAINT justificantes_pkey PRIMARY KEY (id_justificante);


--
-- TOC entry 4922 (class 2606 OID 24661)
-- Name: materias materias_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.materias
    ADD CONSTRAINT materias_pkey PRIMARY KEY (id_materia);


--
-- TOC entry 4942 (class 2606 OID 24794)
-- Name: observaciones_docentes observaciones_docentes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.observaciones_docentes
    ADD CONSTRAINT observaciones_docentes_pkey PRIMARY KEY (id_observacion);


--
-- TOC entry 4932 (class 2606 OID 24723)
-- Name: tutores_grupos tutores_grupos_id_grupo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tutores_grupos
    ADD CONSTRAINT tutores_grupos_id_grupo_key UNIQUE (id_grupo);


--
-- TOC entry 4934 (class 2606 OID 24721)
-- Name: tutores_grupos tutores_grupos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tutores_grupos
    ADD CONSTRAINT tutores_grupos_pkey PRIMARY KEY (id_asignacion_tutor);


--
-- TOC entry 4918 (class 2606 OID 24652)
-- Name: usuarios_mock usuarios_mock_matricula_empleado_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios_mock
    ADD CONSTRAINT usuarios_mock_matricula_empleado_key UNIQUE (matricula_empleado);


--
-- TOC entry 4920 (class 2606 OID 24650)
-- Name: usuarios_mock usuarios_mock_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuarios_mock
    ADD CONSTRAINT usuarios_mock_pkey PRIMARY KEY (id_usuario);


--
-- TOC entry 4945 (class 2606 OID 24681)
-- Name: asignaciones_clases asignaciones_clases_id_docente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asignaciones_clases
    ADD CONSTRAINT asignaciones_clases_id_docente_fkey FOREIGN KEY (id_docente) REFERENCES public.usuarios_mock(id_usuario);


--
-- TOC entry 4946 (class 2606 OID 24691)
-- Name: asignaciones_clases asignaciones_clases_id_grupo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asignaciones_clases
    ADD CONSTRAINT asignaciones_clases_id_grupo_fkey FOREIGN KEY (id_grupo) REFERENCES public.grupos(id_grupo);


--
-- TOC entry 4947 (class 2606 OID 24686)
-- Name: asignaciones_clases asignaciones_clases_id_materia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asignaciones_clases
    ADD CONSTRAINT asignaciones_clases_id_materia_fkey FOREIGN KEY (id_materia) REFERENCES public.materias(id_materia);


--
-- TOC entry 4952 (class 2606 OID 24752)
-- Name: asistencias asistencias_id_alumno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias
    ADD CONSTRAINT asistencias_id_alumno_fkey FOREIGN KEY (id_alumno) REFERENCES public.usuarios_mock(id_usuario);


--
-- TOC entry 4953 (class 2606 OID 24747)
-- Name: asistencias asistencias_id_asignacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asistencias
    ADD CONSTRAINT asistencias_id_asignacion_fkey FOREIGN KEY (id_asignacion) REFERENCES public.asignaciones_clases(id_asignacion);


--
-- TOC entry 4958 (class 2606 OID 24818)
-- Name: avisos_tutores avisos_tutores_id_admin_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.avisos_tutores
    ADD CONSTRAINT avisos_tutores_id_admin_fkey FOREIGN KEY (id_admin) REFERENCES public.usuarios_mock(id_usuario);


--
-- TOC entry 4948 (class 2606 OID 24704)
-- Name: inscripciones inscripciones_id_alumno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_id_alumno_fkey FOREIGN KEY (id_alumno) REFERENCES public.usuarios_mock(id_usuario);


--
-- TOC entry 4949 (class 2606 OID 24709)
-- Name: inscripciones inscripciones_id_grupo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_id_grupo_fkey FOREIGN KEY (id_grupo) REFERENCES public.grupos(id_grupo);


--
-- TOC entry 4954 (class 2606 OID 24778)
-- Name: justificantes justificantes_id_admin_revisor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.justificantes
    ADD CONSTRAINT justificantes_id_admin_revisor_fkey FOREIGN KEY (id_admin_revisor) REFERENCES public.usuarios_mock(id_usuario);


--
-- TOC entry 4955 (class 2606 OID 24773)
-- Name: justificantes justificantes_id_alumno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.justificantes
    ADD CONSTRAINT justificantes_id_alumno_fkey FOREIGN KEY (id_alumno) REFERENCES public.usuarios_mock(id_usuario);


--
-- TOC entry 4956 (class 2606 OID 24795)
-- Name: observaciones_docentes observaciones_docentes_id_docente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.observaciones_docentes
    ADD CONSTRAINT observaciones_docentes_id_docente_fkey FOREIGN KEY (id_docente) REFERENCES public.usuarios_mock(id_usuario);


--
-- TOC entry 4957 (class 2606 OID 24800)
-- Name: observaciones_docentes observaciones_docentes_id_grupo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.observaciones_docentes
    ADD CONSTRAINT observaciones_docentes_id_grupo_fkey FOREIGN KEY (id_grupo) REFERENCES public.grupos(id_grupo);


--
-- TOC entry 4950 (class 2606 OID 24729)
-- Name: tutores_grupos tutores_grupos_id_grupo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tutores_grupos
    ADD CONSTRAINT tutores_grupos_id_grupo_fkey FOREIGN KEY (id_grupo) REFERENCES public.grupos(id_grupo);


--
-- TOC entry 4951 (class 2606 OID 24724)
-- Name: tutores_grupos tutores_grupos_id_tutor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tutores_grupos
    ADD CONSTRAINT tutores_grupos_id_tutor_fkey FOREIGN KEY (id_tutor) REFERENCES public.usuarios_mock(id_usuario);


-- Completed on 2026-08-10 20:30:12

--
-- PostgreSQL database dump complete
--

\unrestrict eILCWhrJbQaW4Uys9B7selG67iP8uElqM1QFRXZVd2Enmq46dGETAY4F8wcyiFM

