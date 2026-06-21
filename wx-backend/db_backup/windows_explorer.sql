--
-- PostgreSQL database dump
--

\restrict QAXyOWAPTcVY7hBC7LpX4a5avePYa016brtZgYiGlj8Hflvrhzgi5qms4kid86t

-- Dumped from database version 18.2
-- Dumped by pg_dump version 18.2

-- Started on 2026-06-21 07:58:18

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
-- TOC entry 222 (class 1259 OID 49157)
-- Name: files; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.files (
    id bigint NOT NULL,
    folder_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.files OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 49156)
-- Name: files_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.files_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.files_id_seq OWNER TO postgres;

--
-- TOC entry 5028 (class 0 OID 0)
-- Dependencies: 221
-- Name: files_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.files_id_seq OWNED BY public.files.id;


--
-- TOC entry 220 (class 1259 OID 40966)
-- Name: folders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.folders (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    parent_id bigint,
    created_at timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.folders OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 40965)
-- Name: folders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.folders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.folders_id_seq OWNER TO postgres;

--
-- TOC entry 5029 (class 0 OID 0)
-- Dependencies: 219
-- Name: folders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.folders_id_seq OWNED BY public.folders.id;


--
-- TOC entry 4863 (class 2604 OID 49160)
-- Name: files id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.files ALTER COLUMN id SET DEFAULT nextval('public.files_id_seq'::regclass);


--
-- TOC entry 4861 (class 2604 OID 40969)
-- Name: folders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.folders ALTER COLUMN id SET DEFAULT nextval('public.folders_id_seq'::regclass);


--
-- TOC entry 5022 (class 0 OID 49157)
-- Dependencies: 222
-- Data for Name: files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.files (id, folder_id, name, created_at) FROM stdin;
1	3	README.md	2026-06-15 08:08:10.709175
2	3	package.json	2026-06-15 08:08:10.709175
3	5	App.jsx	2026-06-15 08:08:10.709175
4	5	vite.config.ts	2026-06-15 08:08:10.709175
\.


--
-- TOC entry 5020 (class 0 OID 40966)
-- Dependencies: 220
-- Data for Name: folders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.folders (id, name, parent_id, created_at) FROM stdin;
1	Documents	\N	2026-06-13 22:29:14.273897
2	Downloads	\N	2026-06-13 22:29:14.273897
3	Projects	1	2026-06-13 22:29:33.902629
4	Reports	1	2026-06-13 22:29:33.902629
5	React	3	2026-06-13 22:29:58.548396
6	Vue	3	2026-06-13 22:29:58.548396
\.


--
-- TOC entry 5030 (class 0 OID 0)
-- Dependencies: 221
-- Name: files_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.files_id_seq', 4, true);


--
-- TOC entry 5031 (class 0 OID 0)
-- Dependencies: 219
-- Name: folders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.folders_id_seq', 6, true);


--
-- TOC entry 4869 (class 2606 OID 49166)
-- Name: files files_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_pkey PRIMARY KEY (id);


--
-- TOC entry 4866 (class 2606 OID 40975)
-- Name: folders folders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.folders
    ADD CONSTRAINT folders_pkey PRIMARY KEY (id);


--
-- TOC entry 4867 (class 1259 OID 40982)
-- Name: idx_folders_parent_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_folders_parent_id ON public.folders USING btree (parent_id);


--
-- TOC entry 4871 (class 2606 OID 49167)
-- Name: files fk_file_folder; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT fk_file_folder FOREIGN KEY (folder_id) REFERENCES public.folders(id) ON DELETE CASCADE;


--
-- TOC entry 4870 (class 2606 OID 40976)
-- Name: folders fk_folder_parent; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.folders
    ADD CONSTRAINT fk_folder_parent FOREIGN KEY (parent_id) REFERENCES public.folders(id) ON DELETE CASCADE;


-- Completed on 2026-06-21 07:58:19

--
-- PostgreSQL database dump complete
--

\unrestrict QAXyOWAPTcVY7hBC7LpX4a5avePYa016brtZgYiGlj8Hflvrhzgi5qms4kid86t

