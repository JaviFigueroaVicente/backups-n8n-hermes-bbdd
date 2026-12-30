--
-- PostgreSQL database dump
--

\restrict 8jvH1tJ2GxaP3gWZXFJKyfyf5x7uh5l1IL1nBGYadLericThQDhOrUu1GFqbH0d

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: homelab_backups; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.homelab_backups (
    id integer NOT NULL,
    ts timestamp with time zone DEFAULT now() NOT NULL,
    host text NOT NULL,
    status text NOT NULL,
    commit_hash text,
    msg text
);


--
-- Name: homelab_backups_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.homelab_backups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: homelab_backups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.homelab_backups_id_seq OWNED BY public.homelab_backups.id;


--
-- Name: homelab_health_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.homelab_health_logs (
    id integer NOT NULL,
    checked_at timestamp with time zone NOT NULL,
    overall_ok boolean NOT NULL,
    metabase_ok boolean NOT NULL,
    postgres_ok boolean NOT NULL,
    failures text[] DEFAULT '{}'::text[] NOT NULL
);


--
-- Name: homelab_health_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.homelab_health_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: homelab_health_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.homelab_health_logs_id_seq OWNED BY public.homelab_health_logs.id;


--
-- Name: homelab_backups id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.homelab_backups ALTER COLUMN id SET DEFAULT nextval('public.homelab_backups_id_seq'::regclass);


--
-- Name: homelab_health_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.homelab_health_logs ALTER COLUMN id SET DEFAULT nextval('public.homelab_health_logs_id_seq'::regclass);


--
-- Name: homelab_backups homelab_backups_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.homelab_backups
    ADD CONSTRAINT homelab_backups_pkey PRIMARY KEY (id);


--
-- Name: homelab_health_logs homelab_health_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.homelab_health_logs
    ADD CONSTRAINT homelab_health_logs_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict 8jvH1tJ2GxaP3gWZXFJKyfyf5x7uh5l1IL1nBGYadLericThQDhOrUu1GFqbH0d

