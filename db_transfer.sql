--
-- PostgreSQL database dump
--

\restrict 3XQf35PFAnXmkVGh04b17c66IlYo9eGmh4jaRKXtx2k3FWvmOCFKkIRjoazmwIv

-- Dumped from database version 15.16
-- Dumped by pg_dump version 15.16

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
-- Name: admin_permissions; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.admin_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    action_parameters jsonb,
    subject character varying(255),
    properties jsonb,
    conditions jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.admin_permissions OWNER TO strapi;

--
-- Name: admin_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.admin_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_permissions_id_seq OWNER TO strapi;

--
-- Name: admin_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.admin_permissions_id_seq OWNED BY public.admin_permissions.id;


--
-- Name: admin_permissions_role_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.admin_permissions_role_lnk (
    id integer NOT NULL,
    permission_id integer,
    role_id integer,
    permission_ord double precision
);


ALTER TABLE public.admin_permissions_role_lnk OWNER TO strapi;

--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.admin_permissions_role_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_permissions_role_lnk_id_seq OWNER TO strapi;

--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.admin_permissions_role_lnk_id_seq OWNED BY public.admin_permissions_role_lnk.id;


--
-- Name: admin_roles; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.admin_roles (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    code character varying(255),
    description character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.admin_roles OWNER TO strapi;

--
-- Name: admin_roles_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.admin_roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_roles_id_seq OWNER TO strapi;

--
-- Name: admin_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.admin_roles_id_seq OWNED BY public.admin_roles.id;


--
-- Name: admin_users; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.admin_users (
    id integer NOT NULL,
    document_id character varying(255),
    firstname character varying(255),
    lastname character varying(255),
    username character varying(255),
    email character varying(255),
    password character varying(255),
    reset_password_token character varying(255),
    registration_token character varying(255),
    is_active boolean,
    blocked boolean,
    prefered_language character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.admin_users OWNER TO strapi;

--
-- Name: admin_users_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.admin_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_users_id_seq OWNER TO strapi;

--
-- Name: admin_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.admin_users_id_seq OWNED BY public.admin_users.id;


--
-- Name: admin_users_roles_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.admin_users_roles_lnk (
    id integer NOT NULL,
    user_id integer,
    role_id integer,
    role_ord double precision,
    user_ord double precision
);


ALTER TABLE public.admin_users_roles_lnk OWNER TO strapi;

--
-- Name: admin_users_roles_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.admin_users_roles_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.admin_users_roles_lnk_id_seq OWNER TO strapi;

--
-- Name: admin_users_roles_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.admin_users_roles_lnk_id_seq OWNED BY public.admin_users_roles_lnk.id;


--
-- Name: components_seo_seos; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.components_seo_seos (
    id integer NOT NULL,
    meta_title character varying(255),
    meta_description character varying(255),
    canonical_url character varying(255)
);


ALTER TABLE public.components_seo_seos OWNER TO strapi;

--
-- Name: components_seo_seos_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.components_seo_seos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.components_seo_seos_id_seq OWNER TO strapi;

--
-- Name: components_seo_seos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.components_seo_seos_id_seq OWNED BY public.components_seo_seos.id;


--
-- Name: contacts; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.contacts (
    id integer NOT NULL,
    document_id character varying(255),
    contact_person character varying(255),
    adress_line text,
    phone_number character varying(255),
    email_address character varying(255),
    directions_text jsonb,
    maps_link text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.contacts OWNER TO strapi;

--
-- Name: contacts_cmps; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.contacts_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.contacts_cmps OWNER TO strapi;

--
-- Name: contacts_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.contacts_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.contacts_cmps_id_seq OWNER TO strapi;

--
-- Name: contacts_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.contacts_cmps_id_seq OWNED BY public.contacts_cmps.id;


--
-- Name: contacts_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.contacts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.contacts_id_seq OWNER TO strapi;

--
-- Name: contacts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.contacts_id_seq OWNED BY public.contacts.id;


--
-- Name: files; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.files (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    alternative_text text,
    caption text,
    focal_point jsonb,
    width integer,
    height integer,
    formats jsonb,
    hash character varying(255),
    ext character varying(255),
    mime character varying(255),
    size numeric(10,2),
    url text,
    preview_url text,
    provider character varying(255),
    provider_metadata jsonb,
    folder_path character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.files OWNER TO strapi;

--
-- Name: files_folder_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.files_folder_lnk (
    id integer NOT NULL,
    file_id integer,
    folder_id integer,
    file_ord double precision
);


ALTER TABLE public.files_folder_lnk OWNER TO strapi;

--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.files_folder_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.files_folder_lnk_id_seq OWNER TO strapi;

--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.files_folder_lnk_id_seq OWNED BY public.files_folder_lnk.id;


--
-- Name: files_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.files_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.files_id_seq OWNER TO strapi;

--
-- Name: files_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.files_id_seq OWNED BY public.files.id;


--
-- Name: files_related_mph; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.files_related_mph (
    id integer NOT NULL,
    file_id integer,
    related_id integer,
    related_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.files_related_mph OWNER TO strapi;

--
-- Name: files_related_mph_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.files_related_mph_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.files_related_mph_id_seq OWNER TO strapi;

--
-- Name: files_related_mph_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.files_related_mph_id_seq OWNED BY public.files_related_mph.id;


--
-- Name: global_seos; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.global_seos (
    id integer NOT NULL,
    document_id character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255),
    slug character varying(255)
);


ALTER TABLE public.global_seos OWNER TO strapi;

--
-- Name: global_seos_cmps; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.global_seos_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.global_seos_cmps OWNER TO strapi;

--
-- Name: global_seos_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.global_seos_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.global_seos_cmps_id_seq OWNER TO strapi;

--
-- Name: global_seos_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.global_seos_cmps_id_seq OWNED BY public.global_seos_cmps.id;


--
-- Name: global_seos_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.global_seos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.global_seos_id_seq OWNER TO strapi;

--
-- Name: global_seos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.global_seos_id_seq OWNED BY public.global_seos.id;


--
-- Name: homepages; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.homepages (
    id integer NOT NULL,
    document_id character varying(255),
    hero_title character varying(255),
    hero_subtitle character varying(255),
    section_about_text jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255),
    section_about_headline character varying(255)
);


ALTER TABLE public.homepages OWNER TO strapi;

--
-- Name: homepages_cmps; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.homepages_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.homepages_cmps OWNER TO strapi;

--
-- Name: homepages_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.homepages_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.homepages_cmps_id_seq OWNER TO strapi;

--
-- Name: homepages_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.homepages_cmps_id_seq OWNED BY public.homepages_cmps.id;


--
-- Name: homepages_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.homepages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.homepages_id_seq OWNER TO strapi;

--
-- Name: homepages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.homepages_id_seq OWNED BY public.homepages.id;


--
-- Name: i18n_locale; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.i18n_locale (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    code character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.i18n_locale OWNER TO strapi;

--
-- Name: i18n_locale_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.i18n_locale_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.i18n_locale_id_seq OWNER TO strapi;

--
-- Name: i18n_locale_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.i18n_locale_id_seq OWNED BY public.i18n_locale.id;


--
-- Name: imprints; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.imprints (
    id integer NOT NULL,
    document_id character varying(255),
    content jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.imprints OWNER TO strapi;

--
-- Name: imprints_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.imprints_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.imprints_id_seq OWNER TO strapi;

--
-- Name: imprints_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.imprints_id_seq OWNED BY public.imprints.id;


--
-- Name: privacies; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.privacies (
    id integer NOT NULL,
    document_id character varying(255),
    content jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.privacies OWNER TO strapi;

--
-- Name: privacies_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.privacies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.privacies_id_seq OWNER TO strapi;

--
-- Name: privacies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.privacies_id_seq OWNED BY public.privacies.id;


--
-- Name: schedule_entries; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.schedule_entries (
    id integer NOT NULL,
    document_id character varying(255),
    day character varying(255),
    time_start time without time zone,
    time_end time without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255),
    audience character varying(255)
);


ALTER TABLE public.schedule_entries OWNER TO strapi;

--
-- Name: schedule_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.schedule_entries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.schedule_entries_id_seq OWNER TO strapi;

--
-- Name: schedule_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.schedule_entries_id_seq OWNED BY public.schedule_entries.id;


--
-- Name: schedule_entries_service_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.schedule_entries_service_lnk (
    id integer NOT NULL,
    schedule_entry_id integer,
    service_id integer
);


ALTER TABLE public.schedule_entries_service_lnk OWNER TO strapi;

--
-- Name: schedule_entries_service_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.schedule_entries_service_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.schedule_entries_service_lnk_id_seq OWNER TO strapi;

--
-- Name: schedule_entries_service_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.schedule_entries_service_lnk_id_seq OWNED BY public.schedule_entries_service_lnk.id;


--
-- Name: schedule_entries_teacher_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.schedule_entries_teacher_lnk (
    id integer NOT NULL,
    schedule_entry_id integer,
    team_id integer
);


ALTER TABLE public.schedule_entries_teacher_lnk OWNER TO strapi;

--
-- Name: schedule_entries_teacher_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.schedule_entries_teacher_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.schedule_entries_teacher_lnk_id_seq OWNER TO strapi;

--
-- Name: schedule_entries_teacher_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.schedule_entries_teacher_lnk_id_seq OWNED BY public.schedule_entries_teacher_lnk.id;


--
-- Name: services; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.services (
    id integer NOT NULL,
    document_id character varying(255),
    service_title character varying(255),
    service_short_teaser text,
    service_description jsonb,
    service_slug character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255),
    service_order integer
);


ALTER TABLE public.services OWNER TO strapi;

--
-- Name: services_cmps; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.services_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.services_cmps OWNER TO strapi;

--
-- Name: services_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.services_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.services_cmps_id_seq OWNER TO strapi;

--
-- Name: services_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.services_cmps_id_seq OWNED BY public.services_cmps.id;


--
-- Name: services_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.services_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.services_id_seq OWNER TO strapi;

--
-- Name: services_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.services_id_seq OWNED BY public.services.id;


--
-- Name: services_instructor_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.services_instructor_lnk (
    id integer NOT NULL,
    service_id integer,
    team_id integer,
    team_ord double precision,
    service_ord double precision
);


ALTER TABLE public.services_instructor_lnk OWNER TO strapi;

--
-- Name: services_instructor_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.services_instructor_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.services_instructor_lnk_id_seq OWNER TO strapi;

--
-- Name: services_instructor_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.services_instructor_lnk_id_seq OWNED BY public.services_instructor_lnk.id;


--
-- Name: strapi_ai_localization_jobs; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_ai_localization_jobs (
    id integer NOT NULL,
    content_type character varying(255) NOT NULL,
    related_document_id character varying(255) NOT NULL,
    source_locale character varying(255) NOT NULL,
    target_locales jsonb NOT NULL,
    status character varying(255) NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.strapi_ai_localization_jobs OWNER TO strapi;

--
-- Name: strapi_ai_localization_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_ai_localization_jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_ai_localization_jobs_id_seq OWNER TO strapi;

--
-- Name: strapi_ai_localization_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_ai_localization_jobs_id_seq OWNED BY public.strapi_ai_localization_jobs.id;


--
-- Name: strapi_ai_metadata_jobs; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_ai_metadata_jobs (
    id integer NOT NULL,
    status character varying(255) NOT NULL,
    created_at timestamp(6) without time zone,
    completed_at timestamp(6) without time zone
);


ALTER TABLE public.strapi_ai_metadata_jobs OWNER TO strapi;

--
-- Name: strapi_ai_metadata_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_ai_metadata_jobs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_ai_metadata_jobs_id_seq OWNER TO strapi;

--
-- Name: strapi_ai_metadata_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_ai_metadata_jobs_id_seq OWNED BY public.strapi_ai_metadata_jobs.id;


--
-- Name: strapi_api_token_permissions; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_api_token_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_api_token_permissions OWNER TO strapi;

--
-- Name: strapi_api_token_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_api_token_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_api_token_permissions_id_seq OWNER TO strapi;

--
-- Name: strapi_api_token_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_api_token_permissions_id_seq OWNED BY public.strapi_api_token_permissions.id;


--
-- Name: strapi_api_token_permissions_token_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_api_token_permissions_token_lnk (
    id integer NOT NULL,
    api_token_permission_id integer,
    api_token_id integer,
    api_token_permission_ord double precision
);


ALTER TABLE public.strapi_api_token_permissions_token_lnk OWNER TO strapi;

--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_api_token_permissions_token_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_api_token_permissions_token_lnk_id_seq OWNER TO strapi;

--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_api_token_permissions_token_lnk_id_seq OWNED BY public.strapi_api_token_permissions_token_lnk.id;


--
-- Name: strapi_api_tokens; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_api_tokens (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    description character varying(255),
    type character varying(255),
    access_key character varying(255),
    encrypted_key text,
    last_used_at timestamp(6) without time zone,
    expires_at timestamp(6) without time zone,
    lifespan bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_api_tokens OWNER TO strapi;

--
-- Name: strapi_api_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_api_tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_api_tokens_id_seq OWNER TO strapi;

--
-- Name: strapi_api_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_api_tokens_id_seq OWNED BY public.strapi_api_tokens.id;


--
-- Name: strapi_core_store_settings; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_core_store_settings (
    id integer NOT NULL,
    key character varying(255),
    value text,
    type character varying(255),
    environment character varying(255),
    tag character varying(255)
);


ALTER TABLE public.strapi_core_store_settings OWNER TO strapi;

--
-- Name: strapi_core_store_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_core_store_settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_core_store_settings_id_seq OWNER TO strapi;

--
-- Name: strapi_core_store_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_core_store_settings_id_seq OWNED BY public.strapi_core_store_settings.id;


--
-- Name: strapi_database_schema; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_database_schema (
    id integer NOT NULL,
    schema json,
    "time" timestamp without time zone,
    hash character varying(255)
);


ALTER TABLE public.strapi_database_schema OWNER TO strapi;

--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_database_schema_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_database_schema_id_seq OWNER TO strapi;

--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_database_schema_id_seq OWNED BY public.strapi_database_schema.id;


--
-- Name: strapi_history_versions; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_history_versions (
    id integer NOT NULL,
    content_type character varying(255) NOT NULL,
    related_document_id character varying(255),
    locale character varying(255),
    status character varying(255),
    data jsonb,
    schema jsonb,
    created_at timestamp(6) without time zone,
    created_by_id integer
);


ALTER TABLE public.strapi_history_versions OWNER TO strapi;

--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_history_versions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_history_versions_id_seq OWNER TO strapi;

--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_history_versions_id_seq OWNED BY public.strapi_history_versions.id;


--
-- Name: strapi_migrations; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_migrations (
    id integer NOT NULL,
    name character varying(255),
    "time" timestamp without time zone
);


ALTER TABLE public.strapi_migrations OWNER TO strapi;

--
-- Name: strapi_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_migrations_id_seq OWNER TO strapi;

--
-- Name: strapi_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_migrations_id_seq OWNED BY public.strapi_migrations.id;


--
-- Name: strapi_migrations_internal; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_migrations_internal (
    id integer NOT NULL,
    name character varying(255),
    "time" timestamp without time zone
);


ALTER TABLE public.strapi_migrations_internal OWNER TO strapi;

--
-- Name: strapi_migrations_internal_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_migrations_internal_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_migrations_internal_id_seq OWNER TO strapi;

--
-- Name: strapi_migrations_internal_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_migrations_internal_id_seq OWNED BY public.strapi_migrations_internal.id;


--
-- Name: strapi_release_actions; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_release_actions (
    id integer NOT NULL,
    document_id character varying(255),
    type character varying(255),
    content_type character varying(255),
    entry_document_id character varying(255),
    locale character varying(255),
    is_entry_valid boolean,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer
);


ALTER TABLE public.strapi_release_actions OWNER TO strapi;

--
-- Name: strapi_release_actions_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_release_actions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_release_actions_id_seq OWNER TO strapi;

--
-- Name: strapi_release_actions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_release_actions_id_seq OWNED BY public.strapi_release_actions.id;


--
-- Name: strapi_release_actions_release_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_release_actions_release_lnk (
    id integer NOT NULL,
    release_action_id integer,
    release_id integer,
    release_action_ord double precision
);


ALTER TABLE public.strapi_release_actions_release_lnk OWNER TO strapi;

--
-- Name: strapi_release_actions_release_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_release_actions_release_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_release_actions_release_lnk_id_seq OWNER TO strapi;

--
-- Name: strapi_release_actions_release_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_release_actions_release_lnk_id_seq OWNED BY public.strapi_release_actions_release_lnk.id;


--
-- Name: strapi_releases; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_releases (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    released_at timestamp(6) without time zone,
    scheduled_at timestamp(6) without time zone,
    timezone character varying(255),
    status character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_releases OWNER TO strapi;

--
-- Name: strapi_releases_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_releases_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_releases_id_seq OWNER TO strapi;

--
-- Name: strapi_releases_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_releases_id_seq OWNED BY public.strapi_releases.id;


--
-- Name: strapi_sessions; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_sessions (
    id integer NOT NULL,
    document_id character varying(255),
    user_id character varying(255),
    session_id character varying(255),
    child_id character varying(255),
    device_id character varying(255),
    origin character varying(255),
    expires_at timestamp(6) without time zone,
    absolute_expires_at timestamp(6) without time zone,
    status character varying(255),
    type character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_sessions OWNER TO strapi;

--
-- Name: strapi_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_sessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_sessions_id_seq OWNER TO strapi;

--
-- Name: strapi_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_sessions_id_seq OWNED BY public.strapi_sessions.id;


--
-- Name: strapi_transfer_token_permissions; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_transfer_token_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_transfer_token_permissions OWNER TO strapi;

--
-- Name: strapi_transfer_token_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_transfer_token_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_transfer_token_permissions_id_seq OWNER TO strapi;

--
-- Name: strapi_transfer_token_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_transfer_token_permissions_id_seq OWNED BY public.strapi_transfer_token_permissions.id;


--
-- Name: strapi_transfer_token_permissions_token_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_transfer_token_permissions_token_lnk (
    id integer NOT NULL,
    transfer_token_permission_id integer,
    transfer_token_id integer,
    transfer_token_permission_ord double precision
);


ALTER TABLE public.strapi_transfer_token_permissions_token_lnk OWNER TO strapi;

--
-- Name: strapi_transfer_token_permissions_token_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_transfer_token_permissions_token_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_transfer_token_permissions_token_lnk_id_seq OWNER TO strapi;

--
-- Name: strapi_transfer_token_permissions_token_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_transfer_token_permissions_token_lnk_id_seq OWNED BY public.strapi_transfer_token_permissions_token_lnk.id;


--
-- Name: strapi_transfer_tokens; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_transfer_tokens (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    description character varying(255),
    access_key character varying(255),
    last_used_at timestamp(6) without time zone,
    expires_at timestamp(6) without time zone,
    lifespan bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_transfer_tokens OWNER TO strapi;

--
-- Name: strapi_transfer_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_transfer_tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_transfer_tokens_id_seq OWNER TO strapi;

--
-- Name: strapi_transfer_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_transfer_tokens_id_seq OWNED BY public.strapi_transfer_tokens.id;


--
-- Name: strapi_webhooks; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_webhooks (
    id integer NOT NULL,
    name character varying(255),
    url text,
    headers jsonb,
    events jsonb,
    enabled boolean
);


ALTER TABLE public.strapi_webhooks OWNER TO strapi;

--
-- Name: strapi_webhooks_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_webhooks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_webhooks_id_seq OWNER TO strapi;

--
-- Name: strapi_webhooks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_webhooks_id_seq OWNED BY public.strapi_webhooks.id;


--
-- Name: strapi_workflows; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_workflows (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    content_types jsonb,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_workflows OWNER TO strapi;

--
-- Name: strapi_workflows_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_workflows_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_workflows_id_seq OWNER TO strapi;

--
-- Name: strapi_workflows_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_workflows_id_seq OWNED BY public.strapi_workflows.id;


--
-- Name: strapi_workflows_stage_required_to_publish_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_workflows_stage_required_to_publish_lnk (
    id integer NOT NULL,
    workflow_id integer,
    workflow_stage_id integer
);


ALTER TABLE public.strapi_workflows_stage_required_to_publish_lnk OWNER TO strapi;

--
-- Name: strapi_workflows_stage_required_to_publish_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_workflows_stage_required_to_publish_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_workflows_stage_required_to_publish_lnk_id_seq OWNER TO strapi;

--
-- Name: strapi_workflows_stage_required_to_publish_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_workflows_stage_required_to_publish_lnk_id_seq OWNED BY public.strapi_workflows_stage_required_to_publish_lnk.id;


--
-- Name: strapi_workflows_stages; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_workflows_stages (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    color character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.strapi_workflows_stages OWNER TO strapi;

--
-- Name: strapi_workflows_stages_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_workflows_stages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_workflows_stages_id_seq OWNER TO strapi;

--
-- Name: strapi_workflows_stages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_workflows_stages_id_seq OWNED BY public.strapi_workflows_stages.id;


--
-- Name: strapi_workflows_stages_permissions_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_workflows_stages_permissions_lnk (
    id integer NOT NULL,
    workflow_stage_id integer,
    permission_id integer,
    permission_ord double precision
);


ALTER TABLE public.strapi_workflows_stages_permissions_lnk OWNER TO strapi;

--
-- Name: strapi_workflows_stages_permissions_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_workflows_stages_permissions_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_workflows_stages_permissions_lnk_id_seq OWNER TO strapi;

--
-- Name: strapi_workflows_stages_permissions_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_workflows_stages_permissions_lnk_id_seq OWNED BY public.strapi_workflows_stages_permissions_lnk.id;


--
-- Name: strapi_workflows_stages_workflow_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.strapi_workflows_stages_workflow_lnk (
    id integer NOT NULL,
    workflow_stage_id integer,
    workflow_id integer,
    workflow_stage_ord double precision
);


ALTER TABLE public.strapi_workflows_stages_workflow_lnk OWNER TO strapi;

--
-- Name: strapi_workflows_stages_workflow_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.strapi_workflows_stages_workflow_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.strapi_workflows_stages_workflow_lnk_id_seq OWNER TO strapi;

--
-- Name: strapi_workflows_stages_workflow_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.strapi_workflows_stages_workflow_lnk_id_seq OWNED BY public.strapi_workflows_stages_workflow_lnk.id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.teams (
    id integer NOT NULL,
    document_id character varying(255),
    team_name character varying(255),
    team_description jsonb,
    team_order integer,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255),
    team_telefon character varying(255),
    team_email character varying(255),
    team_website character varying(255),
    team_slug character varying(255)
);


ALTER TABLE public.teams OWNER TO strapi;

--
-- Name: teams_cmps; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.teams_cmps (
    id integer NOT NULL,
    entity_id integer,
    cmp_id integer,
    component_type character varying(255),
    field character varying(255),
    "order" double precision
);


ALTER TABLE public.teams_cmps OWNER TO strapi;

--
-- Name: teams_cmps_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.teams_cmps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_cmps_id_seq OWNER TO strapi;

--
-- Name: teams_cmps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.teams_cmps_id_seq OWNED BY public.teams_cmps.id;


--
-- Name: teams_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.teams_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_id_seq OWNER TO strapi;

--
-- Name: teams_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.teams_id_seq OWNED BY public.teams.id;


--
-- Name: up_permissions; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.up_permissions (
    id integer NOT NULL,
    document_id character varying(255),
    action character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.up_permissions OWNER TO strapi;

--
-- Name: up_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.up_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.up_permissions_id_seq OWNER TO strapi;

--
-- Name: up_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.up_permissions_id_seq OWNED BY public.up_permissions.id;


--
-- Name: up_permissions_role_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.up_permissions_role_lnk (
    id integer NOT NULL,
    permission_id integer,
    role_id integer,
    permission_ord double precision
);


ALTER TABLE public.up_permissions_role_lnk OWNER TO strapi;

--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.up_permissions_role_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.up_permissions_role_lnk_id_seq OWNER TO strapi;

--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.up_permissions_role_lnk_id_seq OWNED BY public.up_permissions_role_lnk.id;


--
-- Name: up_roles; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.up_roles (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    description character varying(255),
    type character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.up_roles OWNER TO strapi;

--
-- Name: up_roles_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.up_roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.up_roles_id_seq OWNER TO strapi;

--
-- Name: up_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.up_roles_id_seq OWNED BY public.up_roles.id;


--
-- Name: up_users; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.up_users (
    id integer NOT NULL,
    document_id character varying(255),
    username character varying(255),
    email character varying(255),
    provider character varying(255),
    password character varying(255),
    reset_password_token character varying(255),
    confirmation_token character varying(255),
    confirmed boolean,
    blocked boolean,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.up_users OWNER TO strapi;

--
-- Name: up_users_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.up_users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.up_users_id_seq OWNER TO strapi;

--
-- Name: up_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.up_users_id_seq OWNED BY public.up_users.id;


--
-- Name: up_users_role_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.up_users_role_lnk (
    id integer NOT NULL,
    user_id integer,
    role_id integer,
    user_ord double precision
);


ALTER TABLE public.up_users_role_lnk OWNER TO strapi;

--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.up_users_role_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.up_users_role_lnk_id_seq OWNER TO strapi;

--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.up_users_role_lnk_id_seq OWNED BY public.up_users_role_lnk.id;


--
-- Name: upload_folders; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.upload_folders (
    id integer NOT NULL,
    document_id character varying(255),
    name character varying(255),
    path_id integer,
    path character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    published_at timestamp(6) without time zone,
    created_by_id integer,
    updated_by_id integer,
    locale character varying(255)
);


ALTER TABLE public.upload_folders OWNER TO strapi;

--
-- Name: upload_folders_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.upload_folders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.upload_folders_id_seq OWNER TO strapi;

--
-- Name: upload_folders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.upload_folders_id_seq OWNED BY public.upload_folders.id;


--
-- Name: upload_folders_parent_lnk; Type: TABLE; Schema: public; Owner: strapi
--

CREATE TABLE public.upload_folders_parent_lnk (
    id integer NOT NULL,
    folder_id integer,
    inv_folder_id integer,
    folder_ord double precision
);


ALTER TABLE public.upload_folders_parent_lnk OWNER TO strapi;

--
-- Name: upload_folders_parent_lnk_id_seq; Type: SEQUENCE; Schema: public; Owner: strapi
--

CREATE SEQUENCE public.upload_folders_parent_lnk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.upload_folders_parent_lnk_id_seq OWNER TO strapi;

--
-- Name: upload_folders_parent_lnk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: strapi
--

ALTER SEQUENCE public.upload_folders_parent_lnk_id_seq OWNED BY public.upload_folders_parent_lnk.id;


--
-- Name: admin_permissions id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_permissions ALTER COLUMN id SET DEFAULT nextval('public.admin_permissions_id_seq'::regclass);


--
-- Name: admin_permissions_role_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_permissions_role_lnk ALTER COLUMN id SET DEFAULT nextval('public.admin_permissions_role_lnk_id_seq'::regclass);


--
-- Name: admin_roles id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_roles ALTER COLUMN id SET DEFAULT nextval('public.admin_roles_id_seq'::regclass);


--
-- Name: admin_users id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_users ALTER COLUMN id SET DEFAULT nextval('public.admin_users_id_seq'::regclass);


--
-- Name: admin_users_roles_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_users_roles_lnk ALTER COLUMN id SET DEFAULT nextval('public.admin_users_roles_lnk_id_seq'::regclass);


--
-- Name: components_seo_seos id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.components_seo_seos ALTER COLUMN id SET DEFAULT nextval('public.components_seo_seos_id_seq'::regclass);


--
-- Name: contacts id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.contacts ALTER COLUMN id SET DEFAULT nextval('public.contacts_id_seq'::regclass);


--
-- Name: contacts_cmps id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.contacts_cmps ALTER COLUMN id SET DEFAULT nextval('public.contacts_cmps_id_seq'::regclass);


--
-- Name: files id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files ALTER COLUMN id SET DEFAULT nextval('public.files_id_seq'::regclass);


--
-- Name: files_folder_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files_folder_lnk ALTER COLUMN id SET DEFAULT nextval('public.files_folder_lnk_id_seq'::regclass);


--
-- Name: files_related_mph id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files_related_mph ALTER COLUMN id SET DEFAULT nextval('public.files_related_mph_id_seq'::regclass);


--
-- Name: global_seos id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.global_seos ALTER COLUMN id SET DEFAULT nextval('public.global_seos_id_seq'::regclass);


--
-- Name: global_seos_cmps id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.global_seos_cmps ALTER COLUMN id SET DEFAULT nextval('public.global_seos_cmps_id_seq'::regclass);


--
-- Name: homepages id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.homepages ALTER COLUMN id SET DEFAULT nextval('public.homepages_id_seq'::regclass);


--
-- Name: homepages_cmps id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.homepages_cmps ALTER COLUMN id SET DEFAULT nextval('public.homepages_cmps_id_seq'::regclass);


--
-- Name: i18n_locale id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.i18n_locale ALTER COLUMN id SET DEFAULT nextval('public.i18n_locale_id_seq'::regclass);


--
-- Name: imprints id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.imprints ALTER COLUMN id SET DEFAULT nextval('public.imprints_id_seq'::regclass);


--
-- Name: privacies id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.privacies ALTER COLUMN id SET DEFAULT nextval('public.privacies_id_seq'::regclass);


--
-- Name: schedule_entries id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries ALTER COLUMN id SET DEFAULT nextval('public.schedule_entries_id_seq'::regclass);


--
-- Name: schedule_entries_service_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_service_lnk ALTER COLUMN id SET DEFAULT nextval('public.schedule_entries_service_lnk_id_seq'::regclass);


--
-- Name: schedule_entries_teacher_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_teacher_lnk ALTER COLUMN id SET DEFAULT nextval('public.schedule_entries_teacher_lnk_id_seq'::regclass);


--
-- Name: services id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services ALTER COLUMN id SET DEFAULT nextval('public.services_id_seq'::regclass);


--
-- Name: services_cmps id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services_cmps ALTER COLUMN id SET DEFAULT nextval('public.services_cmps_id_seq'::regclass);


--
-- Name: services_instructor_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services_instructor_lnk ALTER COLUMN id SET DEFAULT nextval('public.services_instructor_lnk_id_seq'::regclass);


--
-- Name: strapi_ai_localization_jobs id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_ai_localization_jobs ALTER COLUMN id SET DEFAULT nextval('public.strapi_ai_localization_jobs_id_seq'::regclass);


--
-- Name: strapi_ai_metadata_jobs id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_ai_metadata_jobs ALTER COLUMN id SET DEFAULT nextval('public.strapi_ai_metadata_jobs_id_seq'::regclass);


--
-- Name: strapi_api_token_permissions id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_token_permissions ALTER COLUMN id SET DEFAULT nextval('public.strapi_api_token_permissions_id_seq'::regclass);


--
-- Name: strapi_api_token_permissions_token_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_api_token_permissions_token_lnk_id_seq'::regclass);


--
-- Name: strapi_api_tokens id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_tokens ALTER COLUMN id SET DEFAULT nextval('public.strapi_api_tokens_id_seq'::regclass);


--
-- Name: strapi_core_store_settings id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_core_store_settings ALTER COLUMN id SET DEFAULT nextval('public.strapi_core_store_settings_id_seq'::regclass);


--
-- Name: strapi_database_schema id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_database_schema ALTER COLUMN id SET DEFAULT nextval('public.strapi_database_schema_id_seq'::regclass);


--
-- Name: strapi_history_versions id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_history_versions ALTER COLUMN id SET DEFAULT nextval('public.strapi_history_versions_id_seq'::regclass);


--
-- Name: strapi_migrations id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_migrations ALTER COLUMN id SET DEFAULT nextval('public.strapi_migrations_id_seq'::regclass);


--
-- Name: strapi_migrations_internal id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_migrations_internal ALTER COLUMN id SET DEFAULT nextval('public.strapi_migrations_internal_id_seq'::regclass);


--
-- Name: strapi_release_actions id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_release_actions ALTER COLUMN id SET DEFAULT nextval('public.strapi_release_actions_id_seq'::regclass);


--
-- Name: strapi_release_actions_release_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_release_actions_release_lnk_id_seq'::regclass);


--
-- Name: strapi_releases id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_releases ALTER COLUMN id SET DEFAULT nextval('public.strapi_releases_id_seq'::regclass);


--
-- Name: strapi_sessions id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_sessions ALTER COLUMN id SET DEFAULT nextval('public.strapi_sessions_id_seq'::regclass);


--
-- Name: strapi_transfer_token_permissions id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions ALTER COLUMN id SET DEFAULT nextval('public.strapi_transfer_token_permissions_id_seq'::regclass);


--
-- Name: strapi_transfer_token_permissions_token_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_transfer_token_permissions_token_lnk_id_seq'::regclass);


--
-- Name: strapi_transfer_tokens id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_tokens ALTER COLUMN id SET DEFAULT nextval('public.strapi_transfer_tokens_id_seq'::regclass);


--
-- Name: strapi_webhooks id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_webhooks ALTER COLUMN id SET DEFAULT nextval('public.strapi_webhooks_id_seq'::regclass);


--
-- Name: strapi_workflows id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_id_seq'::regclass);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_stage_required_to_publish_lnk_id_seq'::regclass);


--
-- Name: strapi_workflows_stages id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_stages_id_seq'::regclass);


--
-- Name: strapi_workflows_stages_permissions_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_stages_permissions_lnk_id_seq'::regclass);


--
-- Name: strapi_workflows_stages_workflow_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk ALTER COLUMN id SET DEFAULT nextval('public.strapi_workflows_stages_workflow_lnk_id_seq'::regclass);


--
-- Name: teams id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.teams ALTER COLUMN id SET DEFAULT nextval('public.teams_id_seq'::regclass);


--
-- Name: teams_cmps id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.teams_cmps ALTER COLUMN id SET DEFAULT nextval('public.teams_cmps_id_seq'::regclass);


--
-- Name: up_permissions id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_permissions ALTER COLUMN id SET DEFAULT nextval('public.up_permissions_id_seq'::regclass);


--
-- Name: up_permissions_role_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_permissions_role_lnk ALTER COLUMN id SET DEFAULT nextval('public.up_permissions_role_lnk_id_seq'::regclass);


--
-- Name: up_roles id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_roles ALTER COLUMN id SET DEFAULT nextval('public.up_roles_id_seq'::regclass);


--
-- Name: up_users id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_users ALTER COLUMN id SET DEFAULT nextval('public.up_users_id_seq'::regclass);


--
-- Name: up_users_role_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_users_role_lnk ALTER COLUMN id SET DEFAULT nextval('public.up_users_role_lnk_id_seq'::regclass);


--
-- Name: upload_folders id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders ALTER COLUMN id SET DEFAULT nextval('public.upload_folders_id_seq'::regclass);


--
-- Name: upload_folders_parent_lnk id; Type: DEFAULT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders_parent_lnk ALTER COLUMN id SET DEFAULT nextval('public.upload_folders_parent_lnk_id_seq'::regclass);


--
-- Data for Name: admin_permissions; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.admin_permissions (id, document_id, action, action_parameters, subject, properties, conditions, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	j931agsu7cz5i7ls2214hn78	plugin::upload.read	{}	\N	{}	[]	2026-02-05 14:54:17.457	2026-02-05 14:54:17.457	2026-02-05 14:54:17.459	\N	\N	\N
2	iwpsx6kvho2pp2r9f4l3enpb	plugin::upload.configure-view	{}	\N	{}	[]	2026-02-05 14:54:17.489	2026-02-05 14:54:17.489	2026-02-05 14:54:17.489	\N	\N	\N
3	hsf4zdviau57g1ivuoi3icbh	plugin::upload.assets.create	{}	\N	{}	[]	2026-02-05 14:54:17.506	2026-02-05 14:54:17.506	2026-02-05 14:54:17.507	\N	\N	\N
4	bc5rbjyd8y2mr2y9xuqpbj7a	plugin::upload.assets.update	{}	\N	{}	[]	2026-02-05 14:54:17.526	2026-02-05 14:54:17.526	2026-02-05 14:54:17.527	\N	\N	\N
5	mtr1eiokwexhhaoeg1cgpjbk	plugin::upload.assets.download	{}	\N	{}	[]	2026-02-05 14:54:17.571	2026-02-05 14:54:17.571	2026-02-05 14:54:17.571	\N	\N	\N
6	n9h2d63y1f2c20lecdnz1qk8	plugin::upload.assets.copy-link	{}	\N	{}	[]	2026-02-05 14:54:17.589	2026-02-05 14:54:17.589	2026-02-05 14:54:17.589	\N	\N	\N
7	ivmdj6bz9kgcfk8v2doocxym	plugin::upload.read	{}	\N	{}	["admin::is-creator"]	2026-02-05 14:54:17.641	2026-02-05 14:54:17.641	2026-02-05 14:54:17.642	\N	\N	\N
8	xpfp957g95ai76xgcc4e6qh1	plugin::upload.configure-view	{}	\N	{}	[]	2026-02-05 14:54:17.659	2026-02-05 14:54:17.659	2026-02-05 14:54:17.659	\N	\N	\N
9	jq35u0owt40a0bu5be8fqhgu	plugin::upload.assets.create	{}	\N	{}	[]	2026-02-05 14:54:17.687	2026-02-05 14:54:17.687	2026-02-05 14:54:17.688	\N	\N	\N
10	tmd28jb4j3cpwxh1dafwsukb	plugin::upload.assets.update	{}	\N	{}	["admin::is-creator"]	2026-02-05 14:54:17.709	2026-02-05 14:54:17.709	2026-02-05 14:54:17.709	\N	\N	\N
11	smnbnfylxd07oikg5s48tq5r	plugin::upload.assets.download	{}	\N	{}	[]	2026-02-05 14:54:17.73	2026-02-05 14:54:17.73	2026-02-05 14:54:17.731	\N	\N	\N
12	t6jqqeqcl9a9d3p8gln1pgsd	plugin::upload.assets.copy-link	{}	\N	{}	[]	2026-02-05 14:54:17.75	2026-02-05 14:54:17.75	2026-02-05 14:54:17.75	\N	\N	\N
13	q175s1zol45wxwmx496n2mpr	plugin::content-manager.explorer.create	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role"]}	[]	2026-02-05 14:54:17.916	2026-02-05 14:54:17.916	2026-02-05 14:54:17.917	\N	\N	\N
14	nm5m3rb5ht95v82dfzdxqfs3	plugin::content-manager.explorer.read	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role"]}	[]	2026-02-05 14:54:17.94	2026-02-05 14:54:17.94	2026-02-05 14:54:17.94	\N	\N	\N
15	lh9zs88vrga11g6e926mo0c7	plugin::content-manager.explorer.update	{}	plugin::users-permissions.user	{"fields": ["username", "email", "provider", "password", "resetPasswordToken", "confirmationToken", "confirmed", "blocked", "role"]}	[]	2026-02-05 14:54:17.96	2026-02-05 14:54:17.96	2026-02-05 14:54:17.961	\N	\N	\N
16	gou30yhm68qsf7u54deyvw8q	plugin::content-manager.explorer.delete	{}	plugin::users-permissions.user	{}	[]	2026-02-05 14:54:17.981	2026-02-05 14:54:17.981	2026-02-05 14:54:17.982	\N	\N	\N
17	a4epteddh6kxabbo4trn9axw	plugin::content-manager.explorer.publish	{}	plugin::users-permissions.user	{}	[]	2026-02-05 14:54:18.005	2026-02-05 14:54:18.005	2026-02-05 14:54:18.006	\N	\N	\N
18	migat8lc6tpessxdh41iwld2	plugin::content-manager.single-types.configure-view	{}	\N	{}	[]	2026-02-05 14:54:18.034	2026-02-05 14:54:18.034	2026-02-05 14:54:18.035	\N	\N	\N
19	wvevi0kog79bxkqnhcwcyio3	plugin::content-manager.collection-types.configure-view	{}	\N	{}	[]	2026-02-05 14:54:18.054	2026-02-05 14:54:18.054	2026-02-05 14:54:18.054	\N	\N	\N
20	owphjzn6uk63mrss5tjrs8d6	plugin::content-manager.components.configure-layout	{}	\N	{}	[]	2026-02-05 14:54:18.074	2026-02-05 14:54:18.074	2026-02-05 14:54:18.074	\N	\N	\N
21	haa455tz2955wm8wtjis1p2c	plugin::content-type-builder.read	{}	\N	{}	[]	2026-02-05 14:54:18.092	2026-02-05 14:54:18.092	2026-02-05 14:54:18.093	\N	\N	\N
22	j81gp9yllo5kjnywq1qlq7my	plugin::email.settings.read	{}	\N	{}	[]	2026-02-05 14:54:18.11	2026-02-05 14:54:18.11	2026-02-05 14:54:18.11	\N	\N	\N
23	c48ijdlvq62moe99qmcb5j88	plugin::upload.read	{}	\N	{}	[]	2026-02-05 14:54:18.138	2026-02-05 14:54:18.138	2026-02-05 14:54:18.138	\N	\N	\N
24	ogoex1zfr186vraaixc2r8ek	plugin::upload.assets.create	{}	\N	{}	[]	2026-02-05 14:54:18.154	2026-02-05 14:54:18.154	2026-02-05 14:54:18.154	\N	\N	\N
25	y43bb7985ficxyey9tofyjpt	plugin::upload.assets.update	{}	\N	{}	[]	2026-02-05 14:54:18.17	2026-02-05 14:54:18.17	2026-02-05 14:54:18.171	\N	\N	\N
26	eilahsx4rmo3b53gi2ssu6lp	plugin::upload.assets.download	{}	\N	{}	[]	2026-02-05 14:54:18.187	2026-02-05 14:54:18.187	2026-02-05 14:54:18.188	\N	\N	\N
27	js304m1t9pbsgshdx3wjbtvu	plugin::upload.assets.copy-link	{}	\N	{}	[]	2026-02-05 14:54:18.204	2026-02-05 14:54:18.204	2026-02-05 14:54:18.207	\N	\N	\N
28	dpb4q5viiiy26btoebi7q9m6	plugin::upload.configure-view	{}	\N	{}	[]	2026-02-05 14:54:18.226	2026-02-05 14:54:18.226	2026-02-05 14:54:18.226	\N	\N	\N
29	nt7t926rzx5ltodhvpnls0e6	plugin::upload.settings.read	{}	\N	{}	[]	2026-02-05 14:54:18.264	2026-02-05 14:54:18.264	2026-02-05 14:54:18.264	\N	\N	\N
30	japuf0kzwzwk6rt7h0jxpmc0	plugin::i18n.locale.create	{}	\N	{}	[]	2026-02-05 14:54:18.289	2026-02-05 14:54:18.289	2026-02-05 14:54:18.29	\N	\N	\N
31	y26hz905dhn64yurw7xeizou	plugin::i18n.locale.read	{}	\N	{}	[]	2026-02-05 14:54:18.31	2026-02-05 14:54:18.31	2026-02-05 14:54:18.311	\N	\N	\N
32	pelcxu5mua0opjmk212letrb	plugin::i18n.locale.update	{}	\N	{}	[]	2026-02-05 14:54:18.329	2026-02-05 14:54:18.329	2026-02-05 14:54:18.33	\N	\N	\N
33	mfuuakwpcrhloum1ppktvd7v	plugin::i18n.locale.delete	{}	\N	{}	[]	2026-02-05 14:54:18.346	2026-02-05 14:54:18.346	2026-02-05 14:54:18.347	\N	\N	\N
34	pngvd42349vply6zf0p2caft	plugin::users-permissions.roles.create	{}	\N	{}	[]	2026-02-05 14:54:18.363	2026-02-05 14:54:18.363	2026-02-05 14:54:18.363	\N	\N	\N
35	drzj22j3jvryld8ck850ye9t	plugin::users-permissions.roles.read	{}	\N	{}	[]	2026-02-05 14:54:18.379	2026-02-05 14:54:18.379	2026-02-05 14:54:18.379	\N	\N	\N
36	lfhvhno890ho8xz43bykw0oy	plugin::users-permissions.roles.update	{}	\N	{}	[]	2026-02-05 14:54:18.4	2026-02-05 14:54:18.4	2026-02-05 14:54:18.4	\N	\N	\N
37	ti5vma7bifk0hgz8tdm9gkw1	plugin::users-permissions.roles.delete	{}	\N	{}	[]	2026-02-05 14:54:18.418	2026-02-05 14:54:18.418	2026-02-05 14:54:18.419	\N	\N	\N
38	ictw8h0v2oou2qeij3i8hcgx	plugin::users-permissions.providers.read	{}	\N	{}	[]	2026-02-05 14:54:18.436	2026-02-05 14:54:18.436	2026-02-05 14:54:18.436	\N	\N	\N
39	wonr110vh83abh326gi52p44	plugin::users-permissions.providers.update	{}	\N	{}	[]	2026-02-05 14:54:18.452	2026-02-05 14:54:18.452	2026-02-05 14:54:18.453	\N	\N	\N
40	a24yf1nj9od8l5beqfmn1zkj	plugin::users-permissions.email-templates.read	{}	\N	{}	[]	2026-02-05 14:54:18.469	2026-02-05 14:54:18.469	2026-02-05 14:54:18.469	\N	\N	\N
41	r9q8htkkkcrnk5viadvfqpzn	plugin::users-permissions.email-templates.update	{}	\N	{}	[]	2026-02-05 14:54:18.572	2026-02-05 14:54:18.572	2026-02-05 14:54:18.572	\N	\N	\N
42	toxt4sy58o2kgjanl9f3sjut	plugin::users-permissions.advanced-settings.read	{}	\N	{}	[]	2026-02-05 14:54:18.59	2026-02-05 14:54:18.59	2026-02-05 14:54:18.59	\N	\N	\N
43	iob7axe0wqvkjldfrm1tyr38	plugin::users-permissions.advanced-settings.update	{}	\N	{}	[]	2026-02-05 14:54:18.606	2026-02-05 14:54:18.606	2026-02-05 14:54:18.606	\N	\N	\N
44	isemsenaqh1887gdg5gk2986	admin::marketplace.read	{}	\N	{}	[]	2026-02-05 14:54:18.622	2026-02-05 14:54:18.622	2026-02-05 14:54:18.622	\N	\N	\N
45	qhogbaki79xqk5iddw2afibc	admin::webhooks.create	{}	\N	{}	[]	2026-02-05 14:54:18.642	2026-02-05 14:54:18.642	2026-02-05 14:54:18.642	\N	\N	\N
46	k8sajrx50ty168ir0ue095df	admin::webhooks.read	{}	\N	{}	[]	2026-02-05 14:54:18.662	2026-02-05 14:54:18.662	2026-02-05 14:54:18.663	\N	\N	\N
47	msh1akbl22x1ktngau77aii1	admin::webhooks.update	{}	\N	{}	[]	2026-02-05 14:54:18.695	2026-02-05 14:54:18.695	2026-02-05 14:54:18.696	\N	\N	\N
48	yta6xxb6s8fp2dzlhnzfhi72	admin::webhooks.delete	{}	\N	{}	[]	2026-02-05 14:54:18.714	2026-02-05 14:54:18.714	2026-02-05 14:54:18.714	\N	\N	\N
49	xu8q0dfwfexd7nmily40li2u	admin::users.create	{}	\N	{}	[]	2026-02-05 14:54:18.734	2026-02-05 14:54:18.734	2026-02-05 14:54:18.734	\N	\N	\N
50	jqvz6si58sbp7y5m67rz92pt	admin::users.read	{}	\N	{}	[]	2026-02-05 14:54:18.75	2026-02-05 14:54:18.75	2026-02-05 14:54:18.75	\N	\N	\N
51	hobzaktceoddquwnh27upim6	admin::users.update	{}	\N	{}	[]	2026-02-05 14:54:18.766	2026-02-05 14:54:18.766	2026-02-05 14:54:18.766	\N	\N	\N
52	mctq0sk9949aht1xf9bg55ol	admin::users.delete	{}	\N	{}	[]	2026-02-05 14:54:18.783	2026-02-05 14:54:18.783	2026-02-05 14:54:18.784	\N	\N	\N
53	ma7j1dpera08iv1e3t21gnq3	admin::roles.create	{}	\N	{}	[]	2026-02-05 14:54:18.817	2026-02-05 14:54:18.817	2026-02-05 14:54:18.818	\N	\N	\N
54	mpk20b825kasi0lqpf0codxk	admin::roles.read	{}	\N	{}	[]	2026-02-05 14:54:18.846	2026-02-05 14:54:18.846	2026-02-05 14:54:18.846	\N	\N	\N
55	eeqlbr38l2ult9b6ljs14sgc	admin::roles.update	{}	\N	{}	[]	2026-02-05 14:54:18.87	2026-02-05 14:54:18.87	2026-02-05 14:54:18.871	\N	\N	\N
56	tfbymjwn8fjfv8acizjma2b4	admin::roles.delete	{}	\N	{}	[]	2026-02-05 14:54:18.89	2026-02-05 14:54:18.89	2026-02-05 14:54:18.891	\N	\N	\N
57	ssbmuakxbyykftlm7vzyu5ci	admin::api-tokens.access	{}	\N	{}	[]	2026-02-05 14:54:18.914	2026-02-05 14:54:18.914	2026-02-05 14:54:18.914	\N	\N	\N
58	h7yeg1dy4b1ue6lxqqm0tprm	admin::api-tokens.create	{}	\N	{}	[]	2026-02-05 14:54:18.937	2026-02-05 14:54:18.937	2026-02-05 14:54:18.938	\N	\N	\N
59	tke3nygzxmsnphqj8zd2fznw	admin::api-tokens.read	{}	\N	{}	[]	2026-02-05 14:54:18.959	2026-02-05 14:54:18.959	2026-02-05 14:54:18.959	\N	\N	\N
60	yn5en6d78stkl0q6luczzkh2	admin::api-tokens.update	{}	\N	{}	[]	2026-02-05 14:54:18.976	2026-02-05 14:54:18.976	2026-02-05 14:54:18.976	\N	\N	\N
61	o91eelot7w0ldpqj1ifv7elz	admin::api-tokens.regenerate	{}	\N	{}	[]	2026-02-05 14:54:18.991	2026-02-05 14:54:18.991	2026-02-05 14:54:18.992	\N	\N	\N
62	yn9dqfcalcxxy69p42tamjuy	admin::api-tokens.delete	{}	\N	{}	[]	2026-02-05 14:54:19.01	2026-02-05 14:54:19.01	2026-02-05 14:54:19.011	\N	\N	\N
63	iyj3x04kl3pre23txj6z27gt	admin::project-settings.update	{}	\N	{}	[]	2026-02-05 14:54:19.032	2026-02-05 14:54:19.032	2026-02-05 14:54:19.033	\N	\N	\N
64	dh7tbp20dzp4efs2ex0g428a	admin::project-settings.read	{}	\N	{}	[]	2026-02-05 14:54:19.051	2026-02-05 14:54:19.051	2026-02-05 14:54:19.052	\N	\N	\N
65	hjvawb3ad9oon63ts07g84vi	admin::transfer.tokens.access	{}	\N	{}	[]	2026-02-05 14:54:19.07	2026-02-05 14:54:19.07	2026-02-05 14:54:19.071	\N	\N	\N
66	sli9lyvjqkxivl3clr2jcpsj	admin::transfer.tokens.create	{}	\N	{}	[]	2026-02-05 14:54:19.089	2026-02-05 14:54:19.089	2026-02-05 14:54:19.089	\N	\N	\N
67	ueitffkmhk2l0pjrznd960k4	admin::transfer.tokens.read	{}	\N	{}	[]	2026-02-05 14:54:19.108	2026-02-05 14:54:19.108	2026-02-05 14:54:19.108	\N	\N	\N
68	jaffoqi1k5dg6psi7e8nu3tn	admin::transfer.tokens.update	{}	\N	{}	[]	2026-02-05 14:54:19.134	2026-02-05 14:54:19.134	2026-02-05 14:54:19.135	\N	\N	\N
69	d26c55miyr68mmrl8bd1ou0i	admin::transfer.tokens.regenerate	{}	\N	{}	[]	2026-02-05 14:54:19.15	2026-02-05 14:54:19.15	2026-02-05 14:54:19.15	\N	\N	\N
70	zyc9qz7ib2u0a3clyft2dgd5	admin::transfer.tokens.delete	{}	\N	{}	[]	2026-02-05 14:54:19.166	2026-02-05 14:54:19.166	2026-02-05 14:54:19.166	\N	\N	\N
195	ptbra6q9bdzsquj2mczbwxkh	plugin::content-manager.explorer.create	{}	api::team.team	{"fields": ["Team_Name", "Team_Description", "Team_Picture", "Team_Order", "Team_Telefon", "Team_Email", "Team_Website", "services", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL", "Team_Slug"]}	[]	2026-03-08 18:05:00.179	2026-03-08 18:05:00.179	2026-03-08 18:05:00.184	\N	\N	\N
196	o3zlk4yr6qxlz9iy6lfx8kvt	plugin::content-manager.explorer.read	{}	api::team.team	{"fields": ["Team_Name", "Team_Description", "Team_Picture", "Team_Order", "Team_Telefon", "Team_Email", "Team_Website", "services", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL", "Team_Slug"]}	[]	2026-03-08 18:05:00.327	2026-03-08 18:05:00.327	2026-03-08 18:05:00.338	\N	\N	\N
197	ye8xfxl2shyd4tnimu88gdtg	plugin::content-manager.explorer.update	{}	api::team.team	{"fields": ["Team_Name", "Team_Description", "Team_Picture", "Team_Order", "Team_Telefon", "Team_Email", "Team_Website", "services", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL", "Team_Slug"]}	[]	2026-03-08 18:05:00.386	2026-03-08 18:05:00.386	2026-03-08 18:05:00.389	\N	\N	\N
201	i5488u41aiih9t45m8pkab4v	plugin::content-manager.explorer.delete	{}	api::global-seo.global-seo	{}	[]	2026-03-11 19:21:37.305	2026-03-11 19:21:37.305	2026-03-11 19:21:37.305	\N	\N	\N
202	a9x5lu0qzr9tm73eptjuqpbt	plugin::content-manager.explorer.publish	{}	api::global-seo.global-seo	{}	[]	2026-03-11 19:21:37.33	2026-03-11 19:21:37.33	2026-03-11 19:21:37.331	\N	\N	\N
209	sk1r0pghpfgt8h04fcsi9xt8	plugin::content-manager.explorer.create	{}	api::global-seo.global-seo	{"fields": ["Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL", "Slug"]}	[]	2026-03-11 19:39:23.023	2026-03-11 19:39:23.023	2026-03-11 19:39:23.027	\N	\N	\N
210	yp0b5hkf2uxwzqbr3s8isp46	plugin::content-manager.explorer.read	{}	api::global-seo.global-seo	{"fields": ["Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL", "Slug"]}	[]	2026-03-11 19:39:23.075	2026-03-11 19:39:23.075	2026-03-11 19:39:23.077	\N	\N	\N
211	igwrzae2kjbgyhrwj9olytlb	plugin::content-manager.explorer.update	{}	api::global-seo.global-seo	{"fields": ["Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL", "Slug"]}	[]	2026-03-11 19:39:23.103	2026-03-11 19:39:23.103	2026-03-11 19:39:23.104	\N	\N	\N
108	uw3kgj4gzrr69xpbw62szl0s	plugin::content-manager.explorer.delete	{}	api::homepage.homepage	{}	[]	2026-02-16 17:55:00.923	2026-02-16 17:55:00.923	2026-02-16 17:55:00.924	\N	\N	\N
109	khqpghie04vj6ppij8ssa6z1	plugin::content-manager.explorer.publish	{}	api::homepage.homepage	{}	[]	2026-02-16 17:55:00.95	2026-02-16 17:55:00.95	2026-02-16 17:55:00.95	\N	\N	\N
127	s73hrzm730qcj51zriy0n3if	plugin::content-manager.explorer.delete	{}	api::service.service	{}	[]	2026-02-20 17:34:00.713	2026-02-20 17:34:00.713	2026-02-20 17:34:00.715	\N	\N	\N
128	g36ik1sws97ghdyvfmodtjvu	plugin::content-manager.explorer.publish	{}	api::service.service	{}	[]	2026-02-20 17:34:00.74	2026-02-20 17:34:00.74	2026-02-20 17:34:00.741	\N	\N	\N
138	ski97tee286fc7yrwgmae5we	plugin::content-manager.explorer.delete	{}	api::team.team	{}	[]	2026-02-21 15:10:30.376	2026-02-21 15:10:30.376	2026-02-21 15:10:30.377	\N	\N	\N
139	zdk07ccg794srhpjggkb8z63	plugin::content-manager.explorer.publish	{}	api::team.team	{}	[]	2026-02-21 15:10:30.405	2026-02-21 15:10:30.405	2026-02-21 15:10:30.406	\N	\N	\N
143	xw29pum06p9v7cpknpkl0zym	plugin::content-manager.explorer.delete	{}	api::contact.contact	{}	[]	2026-02-21 15:36:44.432	2026-02-21 15:36:44.432	2026-02-21 15:36:44.433	\N	\N	\N
144	wqu42a9ok2fatkmkwima6bwy	plugin::content-manager.explorer.publish	{}	api::contact.contact	{}	[]	2026-02-21 15:36:44.456	2026-02-21 15:36:44.456	2026-02-21 15:36:44.457	\N	\N	\N
145	knrhhswp5l62fvikyxq4n9cp	plugin::content-manager.explorer.create	{}	api::imprint.imprint	{"fields": ["Content"]}	[]	2026-02-21 16:22:39.651	2026-02-21 16:22:39.651	2026-02-21 16:22:39.655	\N	\N	\N
146	plprs36bc85bp24xi0rkboen	plugin::content-manager.explorer.create	{}	api::privacy.privacy	{"fields": ["Content"]}	[]	2026-02-21 16:22:39.699	2026-02-21 16:22:39.699	2026-02-21 16:22:39.701	\N	\N	\N
147	hpsj8igjc6j5mcmamrv1hf57	plugin::content-manager.explorer.read	{}	api::imprint.imprint	{"fields": ["Content"]}	[]	2026-02-21 16:22:39.725	2026-02-21 16:22:39.725	2026-02-21 16:22:39.726	\N	\N	\N
148	fxdcld4pjqaa7tdd93z3irad	plugin::content-manager.explorer.read	{}	api::privacy.privacy	{"fields": ["Content"]}	[]	2026-02-21 16:22:39.752	2026-02-21 16:22:39.752	2026-02-21 16:22:39.753	\N	\N	\N
149	v3miikbkdtutesnvo1oz3z55	plugin::content-manager.explorer.update	{}	api::imprint.imprint	{"fields": ["Content"]}	[]	2026-02-21 16:22:39.776	2026-02-21 16:22:39.776	2026-02-21 16:22:39.777	\N	\N	\N
150	tfzdmazqn0wu4s3rw6hn8rtr	plugin::content-manager.explorer.update	{}	api::privacy.privacy	{"fields": ["Content"]}	[]	2026-02-21 16:22:39.804	2026-02-21 16:22:39.804	2026-02-21 16:22:39.805	\N	\N	\N
151	mh0dbolla4kitevsf6cync4z	plugin::content-manager.explorer.delete	{}	api::imprint.imprint	{}	[]	2026-02-21 16:22:39.846	2026-02-21 16:22:39.846	2026-02-21 16:22:39.855	\N	\N	\N
152	eumvf5vl519z1od5s62umseb	plugin::content-manager.explorer.delete	{}	api::privacy.privacy	{}	[]	2026-02-21 16:22:39.885	2026-02-21 16:22:39.885	2026-02-21 16:22:39.887	\N	\N	\N
153	kiswnnhrn0kp9iprae5y4wyw	plugin::content-manager.explorer.publish	{}	api::imprint.imprint	{}	[]	2026-02-21 16:22:39.913	2026-02-21 16:22:39.913	2026-02-21 16:22:39.914	\N	\N	\N
154	pm14rfpk94v4pkpgxiat3jq3	plugin::content-manager.explorer.publish	{}	api::privacy.privacy	{}	[]	2026-02-21 16:22:39.944	2026-02-21 16:22:39.944	2026-02-21 16:22:39.945	\N	\N	\N
180	tmb79mi31y9m0rsfh8t3c91b	plugin::content-manager.explorer.create	{}	api::contact.contact	{"fields": ["Contact_Person", "Adress_Line", "Phone_Number", "Email_Address", "Directions_Text", "Maps_Link", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL"]}	[]	2026-03-08 12:58:43.649	2026-03-08 12:58:43.649	2026-03-08 12:58:43.653	\N	\N	\N
181	tg71mco50zok1gn2p8x27pep	plugin::content-manager.explorer.create	{}	api::homepage.homepage	{"fields": ["hero_title", "hero_subtitle", "hero_image", "section_about_headline", "section_about_text", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL"]}	[]	2026-03-08 12:58:43.704	2026-03-08 12:58:43.704	2026-03-08 12:58:43.705	\N	\N	\N
158	vkvvirhv4rmsgetanqbb266z	plugin::content-manager.explorer.delete	{}	api::schedule-entry.schedule-entry	{}	[]	2026-02-22 12:17:25.385	2026-02-22 12:17:25.385	2026-02-22 12:17:25.386	\N	\N	\N
159	qsckie4dzmhua303pgf3kugr	plugin::content-manager.explorer.publish	{}	api::schedule-entry.schedule-entry	{}	[]	2026-02-22 12:17:25.451	2026-02-22 12:17:25.451	2026-02-22 12:17:25.452	\N	\N	\N
183	oyjkefsj0wennjhsqw4wv044	plugin::content-manager.explorer.create	{}	api::service.service	{"fields": ["Service_Title", "Service_Short_Teaser", "Service_Description", "Service_Picture", "Service_Slug", "Service_Order", "instructor", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL"]}	[]	2026-03-08 12:58:43.749	2026-03-08 12:58:43.749	2026-03-08 12:58:43.75	\N	\N	\N
185	qrr1sx8bb4eph9922pjmu211	plugin::content-manager.explorer.read	{}	api::contact.contact	{"fields": ["Contact_Person", "Adress_Line", "Phone_Number", "Email_Address", "Directions_Text", "Maps_Link", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL"]}	[]	2026-03-08 12:58:43.788	2026-03-08 12:58:43.788	2026-03-08 12:58:43.79	\N	\N	\N
186	ca4m64b0aqbbpdwyg7wa8lv2	plugin::content-manager.explorer.read	{}	api::homepage.homepage	{"fields": ["hero_title", "hero_subtitle", "hero_image", "section_about_headline", "section_about_text", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL"]}	[]	2026-03-08 12:58:43.809	2026-03-08 12:58:43.809	2026-03-08 12:58:43.81	\N	\N	\N
188	i7z5o1didotyhat54kd1n5r6	plugin::content-manager.explorer.read	{}	api::service.service	{"fields": ["Service_Title", "Service_Short_Teaser", "Service_Description", "Service_Picture", "Service_Slug", "Service_Order", "instructor", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL"]}	[]	2026-03-08 12:58:43.851	2026-03-08 12:58:43.851	2026-03-08 12:58:43.853	\N	\N	\N
190	o9v7slod2kv9v3q50weso656	plugin::content-manager.explorer.update	{}	api::contact.contact	{"fields": ["Contact_Person", "Adress_Line", "Phone_Number", "Email_Address", "Directions_Text", "Maps_Link", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL"]}	[]	2026-03-08 12:58:43.899	2026-03-08 12:58:43.899	2026-03-08 12:58:43.899	\N	\N	\N
191	hj4wl8wpae5v9sm54dpw3zhq	plugin::content-manager.explorer.update	{}	api::homepage.homepage	{"fields": ["hero_title", "hero_subtitle", "hero_image", "section_about_headline", "section_about_text", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL"]}	[]	2026-03-08 12:58:43.931	2026-03-08 12:58:43.931	2026-03-08 12:58:43.932	\N	\N	\N
193	t100vl3v8sbwrcn1y3137qd5	plugin::content-manager.explorer.update	{}	api::service.service	{"fields": ["Service_Title", "Service_Short_Teaser", "Service_Description", "Service_Picture", "Service_Slug", "Service_Order", "instructor", "Seo.metaTitle", "Seo.metaDescription", "Seo.canonicalURL"]}	[]	2026-03-08 12:58:43.982	2026-03-08 12:58:43.982	2026-03-08 12:58:43.982	\N	\N	\N
204	bvfxksemq4pnczk1fhple7k5	plugin::content-manager.explorer.create	{}	api::schedule-entry.schedule-entry	{"fields": ["Day", "Time_Start", "Time_End", "Service", "Audience", "Teacher"]}	[]	2026-03-11 19:25:26.944	2026-03-11 19:25:26.944	2026-03-11 19:25:26.946	\N	\N	\N
206	knxrih18iqn0ns5f7f9bc2nw	plugin::content-manager.explorer.read	{}	api::schedule-entry.schedule-entry	{"fields": ["Day", "Time_Start", "Time_End", "Service", "Audience", "Teacher"]}	[]	2026-03-11 19:25:26.985	2026-03-11 19:25:26.985	2026-03-11 19:25:26.986	\N	\N	\N
208	c836jjtkab6slttng2gwp1cv	plugin::content-manager.explorer.update	{}	api::schedule-entry.schedule-entry	{"fields": ["Day", "Time_Start", "Time_End", "Service", "Audience", "Teacher"]}	[]	2026-03-11 19:25:27.024	2026-03-11 19:25:27.024	2026-03-11 19:25:27.025	\N	\N	\N
\.


--
-- Data for Name: admin_permissions_role_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.admin_permissions_role_lnk (id, permission_id, role_id, permission_ord) FROM stdin;
1	1	2	1
2	2	2	2
3	3	2	3
4	4	2	4
5	5	2	5
6	6	2	6
7	7	3	1
8	8	3	2
9	9	3	3
10	10	3	4
11	11	3	5
12	12	3	6
13	13	1	1
14	14	1	2
15	15	1	3
16	16	1	4
17	17	1	5
18	18	1	6
19	19	1	7
20	20	1	8
21	21	1	9
22	22	1	10
23	23	1	11
24	24	1	12
25	25	1	13
26	26	1	14
27	27	1	15
28	28	1	16
29	29	1	17
30	30	1	18
31	31	1	19
32	32	1	20
33	33	1	21
34	34	1	22
35	35	1	23
36	36	1	24
37	37	1	25
38	38	1	26
39	39	1	27
40	40	1	28
41	41	1	29
42	42	1	30
43	43	1	31
44	44	1	32
45	45	1	33
46	46	1	34
47	47	1	35
48	48	1	36
49	49	1	37
50	50	1	38
51	51	1	39
52	52	1	40
53	53	1	41
54	54	1	42
55	55	1	43
56	56	1	44
57	57	1	45
58	58	1	46
59	59	1	47
60	60	1	48
61	61	1	49
62	62	1	50
63	63	1	51
64	64	1	52
65	65	1	53
66	66	1	54
67	67	1	55
68	68	1	56
69	69	1	57
70	70	1	58
180	180	1	116
181	181	1	117
183	183	1	119
185	185	1	121
186	186	1	122
188	188	1	124
190	190	1	126
191	191	1	127
193	193	1	129
195	195	1	130
196	196	1	131
197	197	1	132
201	201	1	136
202	202	1	137
204	204	1	139
206	206	1	141
208	208	1	143
209	209	1	144
210	210	1	145
211	211	1	146
108	108	1	72
109	109	1	73
127	127	1	83
128	128	1	84
138	138	1	94
139	139	1	95
143	143	1	99
144	144	1	100
145	145	1	101
146	146	1	102
147	147	1	103
148	148	1	104
149	149	1	105
150	150	1	106
151	151	1	107
152	152	1	108
153	153	1	109
154	154	1	110
158	158	1	114
159	159	1	115
\.


--
-- Data for Name: admin_roles; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.admin_roles (id, document_id, name, code, description, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	j3gyxyb6eq1ngvhrnj3pykhp	Super Admin	strapi-super-admin	Super Admins can access and manage all features and settings.	2026-02-05 14:54:17.362	2026-02-05 14:54:17.362	2026-02-05 14:54:17.363	\N	\N	\N
2	r80v1sx2qdfzzlwh2mw4p9zb	Editor	strapi-editor	Editors can manage and publish contents including those of other users.	2026-02-05 14:54:17.419	2026-02-05 14:54:17.419	2026-02-05 14:54:17.419	\N	\N	\N
3	wm268zwylw4c6604dx9eltlb	Author	strapi-author	Authors can manage the content they have created.	2026-02-05 14:54:17.436	2026-02-05 14:54:17.436	2026-02-05 14:54:17.436	\N	\N	\N
\.


--
-- Data for Name: admin_users; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.admin_users (id, document_id, firstname, lastname, username, email, password, reset_password_token, registration_token, is_active, blocked, prefered_language, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	o6o21ek16orluiwcqun9ayhd	Michael	Sinkovicz	\N	michael.sinkovicz@arcor.de	$2a$10$LbsDJb04g2ITa43f4TtTSuMbB0Io7A.yxZu93QdShEQ.fp3TLFJ3G	\N	\N	t	f	\N	2026-02-05 14:57:27.632	2026-02-05 14:57:27.632	2026-02-05 14:57:27.634	\N	\N	\N
\.


--
-- Data for Name: admin_users_roles_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.admin_users_roles_lnk (id, user_id, role_id, role_ord, user_ord) FROM stdin;
1	1	1	1	1
\.


--
-- Data for Name: components_seo_seos; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.components_seo_seos (id, meta_title, meta_description, canonical_url) FROM stdin;
5	Yin Yoga Norderstedt | Tiefe Entspannung & Loslassen	Finde die Ruhe im Sein. Yin Yoga ist deine Einladung zur absoluten Entschleunigung und Regeneration für Körper und Geist in Norderstedt.	https://bodybalance-norderstedt.de/angebote#yin-yoga
7	Carmen Sinkovicz	Moin! Ich bin Carmen, Gründerin von BodyBalance Norderstedt. Entdecke Yoga, Shiatsu & traumasensibles Training für dein Wohlbefinden. Jetzt kennenlernen!	\N
8	Carmen Sinkovicz	Moin! Ich bin Carmen, Gründerin von BodyBalance Norderstedt. Entdecke Yoga, Shiatsu & traumasensibles Training für dein Wohlbefinden. Jetzt kennenlernen!	\N
9	Alexandra Zervos	Finde deine Oase mit Alexandra Zervos: Erlebe zertifiziertes Hatha-Yoga & traumasensibles Training in Norderstedt oder online. Jetzt Kraft & Ruhe tanken!	\N
10	Alexandra Zervos	Finde deine Oase mit Alexandra Zervos: Erlebe zertifiziertes Hatha-Yoga & traumasensibles Training in Norderstedt oder online. Jetzt Kraft & Ruhe tanken!	\N
11	Anja Bartl	Entdecke sanftes Hatha- & Yin Yoga mit Anja Bartl. Ideal für Anfänger & Büro-Ausgleich. Erlebe Entspannung & Yogatherapie bei BodyBalance Norderstedt.	\N
12	Anja Bartl	Entdecke sanftes Hatha- & Yin Yoga mit Anja Bartl. Ideal für Anfänger & Büro-Ausgleich. Erlebe Entspannung & Yogatherapie bei BodyBalance Norderstedt.	\N
13	Anna-Sophia Horemans	Erlebe authentisches Yoga & Klangmeditation mit Anna-Sophia Horemans. Geprägt durch ihre Ausbildung in Nepal, vereint sie Dynamik & Philosophie in Norderstedt.	\N
14	Anna-Sophia Horemans	Erlebe authentisches Yoga & Klangmeditation mit Anna-Sophia Horemans. Geprägt durch ihre Ausbildung in Nepal, vereint sie Dynamik & Philosophie in Norderstedt.	\N
15	Caroline Scholz	Yoga ohne Leistungsdruck: Entdecke Curvy Yoga mit Caroline Scholz. Ein geschützter Raum für mehrgewichtige Frauen in Norderstedt. Komm so, wie du bist!	\N
16	Caroline Scholz	Yoga ohne Leistungsdruck: Entdecke Curvy Yoga mit Caroline Scholz. Ein geschützter Raum für mehrgewichtige Frauen in Norderstedt. Komm so, wie du bist!	\N
17	Elena Jost	Finde Balance mit Elena Jost: Wissenschaftliche Aromatherapie & AromaYoga in Norderstedt. Stressregulation & Prävention für Frauen ab 30. Jetzt beraten lassen!	\N
21	Kerstin Aden	Aktiviere deine Selbstheilungskräfte mit Kerstin Aden. Erlebe ganzheitliches Yoga, Reiki & Yoga Nidra in Norderstedt. Für jeden Körper & jedes Alter geeignet.	\N
22	Kerstin Aden	Aktiviere deine Selbstheilungskräfte mit Kerstin Aden. Erlebe ganzheitliches Yoga, Reiki & Yoga Nidra in Norderstedt. Für jeden Körper & jedes Alter geeignet.	\N
23	Kirsten Jorden	15 Jahre Erfahrung: Entdecke Pilates, Yoga für die Seele & Hypnose mit Kirsten Jorden. Ganzheitliche Begleitung für Körper & Geist in Norderstedt.	\N
24	Kirsten Jorden	15 Jahre Erfahrung: Entdecke Pilates, Yoga für die Seele & Hypnose mit Kirsten Jorden. Ganzheitliche Begleitung für Körper & Geist in Norderstedt.	\N
25	Lena Delfs	Spüre die Power: Lena Delfs verbindet dynamisches Yoga mit der Kraft des Pole Dance. Intensive Flows & pure Lebensfreude in Norderstedt. Werde stark & mutig!	\N
29	Ninja Meyer	Zeit für dich: Ninja Meyer bietet Hatha Yoga für vielbeschäftigte Frauen in Norderstedt & online. Kräftige deinen Körper & finde Gelassenheit im Alltag.	\N
30	Ninja Meyer	Zeit für dich: Ninja Meyer bietet Hatha Yoga für vielbeschäftigte Frauen in Norderstedt & online. Kräftige deinen Körper & finde Gelassenheit im Alltag.	\N
31	Regina Kensy	Erlebe Tiefenentspannung mit Regina Kensy: Entdecke Thai Yoga Bodywork, Meditation & Yin Yoga in Norderstedt. Dein Weg zu Ruhe & neuer Energie. Jetzt anfragen!	\N
32	Regina Kensy	Erlebe Tiefenentspannung mit Regina Kensy: Entdecke Thai Yoga Bodywork, Meditation & Yin Yoga in Norderstedt. Dein Weg zu Ruhe & neuer Energie. Jetzt anfragen!	\N
33	Steffi Bellwon	Yoga als Ausgleich: Entdecke zertifizierte Präventionskurse mit Steffi Bellwon in Norderstedt. Fokus auf Rücken, Faszien & Achtsamkeit. Jetzt Kraft tanken!	\N
34	Steffi Bellwon	Yoga als Ausgleich: Entdecke zertifizierte Präventionskurse mit Steffi Bellwon in Norderstedt. Fokus auf Rücken, Faszien & Achtsamkeit. Jetzt Kraft tanken!	\N
1	Hatha Yoga in Norderstedt | Klassisch & Kraftvoll	Der perfekte Einstieg: Verbinde Körper und Geist durch klassische Haltungen und bewusste Atmung. Für mehr Fokus und Entspannung im Alltag.	https://bodybalance-norderstedt.de/angebote#hatha-yoga
35	Zeynep Mike	Erlebe sanftes Hatha Yoga mit Zeynep Mike in Norderstedt. Kurse auf Deutsch & Türkisch für mehr Achtsamkeit & Balance. Komm ganz bei dir selbst an!	\N
36	Zeynep Mike	Erlebe sanftes Hatha Yoga mit Zeynep Mike in Norderstedt. Kurse auf Deutsch & Türkisch für mehr Achtsamkeit & Balance. Komm ganz bei dir selbst an!	\N
62	Feet-up Yoga Norderstedt	Entdecke die Welt kopfüber: FeetUp Yoga in Norderstedt ermöglicht sichere Umkehrhaltungen ohne Druck auf den Nacken. Für Kraft, Fokus & einen gesunden Rücken.	\N
66	Yogalehrer Ausbildung Norderstedt	Deine Transformation beginnt: Fundierte Yogalehrer Ausbildung in Norderstedt. Anatomie, Philosophie & Mentoring in familiärer Atmosphäre. Jetzt informieren!	\N
45	Zwaag Massagen	Gönn dir eine Auszeit bei Zwaag Massages in Norderstedt: Klassische Massagen, Kopf-frei-Relax & Lava Shell. Perfekt für Schwangere & zur Regeneration.	\N
51	Carolin Meyer-Reißmann	Finde Heilung mit Carolin Meyer-Reißmann: Mentoring für Heilenergiearbeit, Jenseitskontakte & Seelenkraft in Norderstedt. Erinnere dich an dein wahres Selbst.	\N
41	Wiebke Steinbeck	Aktiviere deine Selbstheilungskräfte mit Wiebke Steinbeck in Norderstedt: Energetisches Heilen, Tierkommunikation & morphische Feldlesung für dein Wohlbefinden.	\N
27	Marvin Hütter	Werde stärker & beweglicher mit Marv: Entdecke effektives Training aus Fitness, Yoga & Pilates in Norderstedt. Direkt, klar und fokussiert auf dein Ziel!	\N
19	Kati Aßmann-Walter	Finde deine innere Ruhe mit Kati: Erlebe die Verbindung von Hatha & Yin Yoga in Norderstedt. Baue Stress ab & tanke neue Kraft in einem meditativen Raum.	\N
52	Carolin Meyer-Reißmann	Finde Heilung mit Carolin Meyer-Reißmann: Mentoring für Heilenergiearbeit, Jenseitskontakte & Seelenkraft in Norderstedt. Erinnere dich an dein wahres Selbst.	\N
53	Yasemin Kocak	Unterstützung für Mütter: Yasemin Kocak bietet Elternberatung, Innere-Kind-Arbeit & Stressregulation in Norderstedt. Finde neue Wege aus Wut & Schuldgefühlen.	\N
54	Yasemin Kocak	Unterstützung für Mütter: Yasemin Kocak bietet Elternberatung, Innere-Kind-Arbeit & Stressregulation in Norderstedt. Finde neue Wege aus Wut & Schuldgefühlen.	\N
47	Jessica Kielmann	Tanz dich glücklich mit Jessika Kielmann: Erlebe Salsa, Bachata & Reggaeton in Norderstedt. Entdecke deine Weiblichkeit im Ladystyling & tanke pure Energie!	\N
68	Tanz dich frei	Jeden 1. Freitag im Monat: Tanz dich frei im BodyBalance Norderstedt. Ohne feste Schritte, auf Spendenbasis. Schalte den Kopf aus & tanze dich ins Wochenende!	\N
70	Ayurveda Massage Norderstedt	Ganzheitliche Ayurveda Massage in Norderstedt: Warme Kräuteröle & sanfte Streichungen für Entgiftung & tiefe Ruhe. Von Experten in geschütztem Rahmen.	\N
64	Aroma Yoga Norderstedt	Norderstedt: Verbinde sanfte Übungen mit der Kraft ätherischer Öle. Für tiefe Entspannung, Fokus & seelische Balance. Jetzt erleben!	\N
60	Aerial Yoga Norderstedt	Schwebe dich frei: Aerial Yoga in Norderstedt entlastet Rücken & Gelenke im Tuch. Erlebe Kraft, Flexibilität & tiefe Entspannung. Für jedes Level geeignet!	\N
56	Yoga bei körperlichen Einschränkungen Norderstedt	Sanftes Yoga in Norderstedt: Individuelle Unterstützung bei Schmerz & Mobilitätsfragen. Erfahre mehr über unsere Kurse & den Zugang vor Ort.	\N
58	Power Yoga Norderstedt	Spüre deine Energie: Power Yoga in Norderstedt verbindet intensives Ganzkörper-Workout mit mentalem Fokus. Dynamische Vinyasa-Flows für jedes Fitnesslevel.	\N
39	Marion Siems	Schmerzfrei durch Bewegung: Marion Siems vereint 50 Jahre Erfahrung als Krankengymnastin mit Yoga, Pilates & Liebscher & Bracht. Individuell & achtsam	\N
49	Melvin Aichlseder	Maximiere deine Leistung mit Melvin Aichlseder: Professionelles Personal Training & Massagen in Norderstedt. Fundiertes Wissen aus Sportwissenschaft & Physiotherapie.	\N
72	Shiatsu Massage Norderstedt	Erlebe Shiatsu in Norderstedt: Japanische Fingerdruck-Massage zur Harmonisierung der Lebensenergie (Qi). Tiefe Entspannung & Balance für Körper & Geist.	\N
84	Frauenkreise Norderstedt	Gemeinsam wachsen im Frauenkreis Norderstedt: Erlebe Heilmeditationen, energetische Impulse & tiefe Verbundenheit. Ein geschützter Raum für deine Seele.	\N
82	Paartherapie & Sexualberatung Norderstedt	Wege aus der Sprachlosigkeit: Professionelle Paartherapie & Sexualberatung in Norderstedt. Für neue Nähe, Kommunikation & Erfüllung. Diskret & wertschätzend.	\N
83	Paartherapie & Sexualberatung Norderstedt	Wege aus der Sprachlosigkeit: Professionelle Paartherapie & Sexualberatung in Norderstedt. Für neue Nähe, Kommunikation & Erfüllung. Diskret & wertschätzend.	\N
88	Elterncoaching & Mütterberatung Norderstedt	Unterstützung für Mütter in Norderstedt: Coaching bei Stress, Wut & Schuldgefühlen. Erfahre mehr über Innere-Kind-Arbeit & Nervensystem-Regulation.	\N
89	Elterncoaching & Mütterberatung Norderstedt	Unterstützung für Mütter in Norderstedt: Coaching bei Stress, Wut & Schuldgefühlen. Erfahre mehr über Innere-Kind-Arbeit & Nervensystem-Regulation.	\N
100	Kursplan & Termine | Yoga & Fitness in Norderstedt	Alle aktuellen Termine auf einen Blick: Von Hatha Yoga bis Pole Dance. Finde den passenden Kurs in unserem Wochenplan und melde dich direkt an.	\N
105	Aroma Yoga Norderstedt	Norderstedt: Verbinde sanfte Übungen mit der Kraft ätherischer Öle. Für tiefe Entspannung, Fokus & seelische Balance. Jetzt erleben!	\N
91	Natalya Kaiser	Achtsames Hatha Yoga mit Natalya Kaiser in Norderstedt. Psychologisch fundierte Ansätze für tiefe Entspannung & traumasensible Begleitung. Jetzt entdecken!	\N
95	Natalya Kaiser	Achtsames Hatha Yoga mit Natalya Kaiser in Norderstedt. Psychologisch fundierte Ansätze für tiefe Entspannung & traumasensible Begleitung. Jetzt entdecken!	\N
112	Kursplan & Termine | Yoga & Fitness in Norderstedt	Alle aktuellen Termine auf einen Blick: Von Hatha Yoga bis Pole Dance. Finde den passenden Kurs in unserem Wochenplan und melde dich direkt an.	\N
80	Personal Training Norderstedt	Exklusives Personal Training in Norderstedt: 1-zu-1 Betreuung für Schmerzfreiheit, Kraft & Stressabbau. Maßgeschneidert, hocheffektiv & zeitlich flexibel.	\N
110	Personal Training Norderstedt	Exklusives Personal Training in Norderstedt: 1-zu-1 Betreuung für Schmerzfreiheit, Kraft & Stressabbau. Maßgeschneidert, hocheffektiv & zeitlich flexibel.	\N
98	bodybalance norderstedt | Dein Studio für Yoga, Tanz & Therapie	Willkommen bei BodyBalance in Norderstedt. Entdecke ein ganzheitliches Angebot aus Yoga, Pilates, Massage & Coaching für jedes Alter. Dein Raum für Balance & Energie.	\N
111	bodybalance norderstedt | Dein Studio für Yoga, Tanz & Therapie	Willkommen bei BodyBalance in Norderstedt. Entdecke ein ganzheitliches Angebot aus Yoga, Pilates, Massage & Coaching für jedes Alter. Dein Raum für Balance & Energie.	\N
78	Salsa, Bachata & Ladystyling Norderstedt	Spüre den Rhythmus: Salsa, Bachata & Ladystyling in Norderstedt. Tanzkurse für Anfänger & Fortgeschrittene – mit oder ohne Partner. Jetzt anmelden!	\N
115	Yoga bei körperlichen Einschränkungen Norderstedt	Sanftes Yoga in Norderstedt: Individuelle Unterstützung bei Schmerz & Mobilitätsfragen. Erfahre mehr über unsere Kurse & den Zugang vor Ort.	\N
116	Elena Jost	Finde Balance mit Elena Jost: Wissenschaftliche Aromatherapie & AromaYoga in Norderstedt. Stressregulation & Prävention für Frauen ab 30. Jetzt beraten lassen!	\N
74	Pilates Norderstedt	Aktiviere dein Powerhouse: Pilates in Norderstedt stärkt Rücken, Bauch & Beckenboden. Präzise Übungen für eine aufrechte Haltung & mehr Kraft. Jetzt starten!	\N
113	Schamanisches Heilen & Energiearbeit Norderstedt	Energetische Heilung bei Wiebke Steinbeck in Norderstedt: Schamanische Arbeit, Lesungen aus dem morphischen Feld & Tierkommunikation. Wege zu innerer Balance.	\N
76	Pole Dance Norderstedt	Entdecke Pole Dance in Norderstedt: Effektives Ganzkörper-Workout für Kraft & Flexibilität. Kleingruppen, individueller Support & Fokus auf Body Positivity.	\N
3	Krankenkassen-Zertifizierte Yoga Kurse | Prävention	Gönn dir eine Auszeit, die sich auszahlt! Unsere ZPP-zertifizierten Präventionskurse werden von den gesetzlichen Krankenkassen bezuschusst.	https://bodybalance-norderstedt.de/angebote#krankenkassenzertifizierte-hatha-yoga-kurse
119	Krankenkassen-Zertifizierte Yoga Kurse | Prävention	Gönn dir eine Auszeit, die sich auszahlt! Unsere ZPP-zertifizierten Präventionskurse werden von den gesetzlichen Krankenkassen bezuschusst.	https://bodybalance-norderstedt.de/angebote#krankenkassenzertifizierte-hatha-yoga-kurse
120	Hatha Yoga in Norderstedt | Klassisch & Kraftvoll	Der perfekte Einstieg: Verbinde Körper und Geist durch klassische Haltungen und bewusste Atmung. Für mehr Fokus und Entspannung im Alltag.	https://bodybalance-norderstedt.de/angebote#hatha-yoga
122	Yin Yoga Norderstedt | Tiefe Entspannung & Loslassen	Finde die Ruhe im Sein. Yin Yoga ist deine Einladung zur absoluten Entschleunigung und Regeneration für Körper und Geist in Norderstedt.	https://bodybalance-norderstedt.de/angebote#yin-yoga
123	Power Yoga Norderstedt	Spüre deine Energie: Power Yoga in Norderstedt verbindet intensives Ganzkörper-Workout mit mentalem Fokus. Dynamische Vinyasa-Flows für jedes Fitnesslevel.	\N
124	Aerial Yoga Norderstedt	Schwebe dich frei: Aerial Yoga in Norderstedt entlastet Rücken & Gelenke im Tuch. Erlebe Kraft, Flexibilität & tiefe Entspannung. Für jedes Level geeignet!	\N
126	Feet-up Yoga Norderstedt	Entdecke die Welt kopfüber: FeetUp Yoga in Norderstedt ermöglicht sichere Umkehrhaltungen ohne Druck auf den Nacken. Für Kraft, Fokus & einen gesunden Rücken.	\N
127	Marion Siems	Schmerzfrei durch Bewegung: Marion Siems vereint 50 Jahre Erfahrung als Krankengymnastin mit Yoga, Pilates & Liebscher & Bracht. Individuell & achtsam	\N
128	Ayurveda Massage Norderstedt	Ganzheitliche Ayurveda Massage in Norderstedt: Warme Kräuteröle & sanfte Streichungen für Entgiftung & tiefe Ruhe. Von Experten in geschütztem Rahmen.	\N
129	Shiatsu Massage Norderstedt	Erlebe Shiatsu in Norderstedt: Japanische Fingerdruck-Massage zur Harmonisierung der Lebensenergie (Qi). Tiefe Entspannung & Balance für Körper & Geist.	\N
130	Pilates Norderstedt	Aktiviere dein Powerhouse: Pilates in Norderstedt stärkt Rücken, Bauch & Beckenboden. Präzise Übungen für eine aufrechte Haltung & mehr Kraft. Jetzt starten!	\N
131	Tanz dich frei	Jeden 1. Freitag im Monat: Tanz dich frei im BodyBalance Norderstedt. Ohne feste Schritte, auf Spendenbasis. Schalte den Kopf aus & tanze dich ins Wochenende!	\N
134	Jessica Kielmann	Tanz dich glücklich mit Jessika Kielmann: Erlebe Salsa, Bachata & Reggaeton in Norderstedt. Entdecke deine Weiblichkeit im Ladystyling & tanke pure Energie!	\N
135	Melvin Aichlseder	Maximiere deine Leistung mit Melvin Aichlseder: Professionelles Personal Training & Massagen in Norderstedt. Fundiertes Wissen aus Sportwissenschaft & Physiotherapie.	\N
137	Lena Delfs	Spüre die Power: Lena Delfs verbindet dynamisches Yoga mit der Kraft des Pole Dance. Intensive Flows & pure Lebensfreude in Norderstedt. Werde stark & mutig!	\N
140	Yogalehrer Ausbildung Norderstedt	Deine Transformation beginnt: Fundierte Yogalehrer Ausbildung in Norderstedt. Anatomie, Philosophie & Mentoring in familiärer Atmosphäre. Jetzt informieren!	\N
141	Salsa, Bachata & Ladystyling Norderstedt	Spüre den Rhythmus: Salsa, Bachata & Ladystyling in Norderstedt. Tanzkurse für Anfänger & Fortgeschrittene – mit oder ohne Partner. Jetzt anmelden!	\N
142	Pole Dance Norderstedt	Entdecke Pole Dance in Norderstedt: Effektives Ganzkörper-Workout für Kraft & Flexibilität. Kleingruppen, individueller Support & Fokus auf Body Positivity.	\N
143	Zwaag Massagen	Gönn dir eine Auszeit bei Zwaag Massages in Norderstedt: Klassische Massagen, Kopf-frei-Relax & Lava Shell. Perfekt für Schwangere & zur Regeneration.	\N
144	Massage & Entspannung Norderstedt	Gönn dir eine Auszeit: Achtsame Massagen & Entspannungspädagogik bei Nadine van der Zwaag in Norderstedt. Jetzt loslassen, regenerieren & neue Kraft schöpfen!	\N
145	Massage & Entspannung Norderstedt	Gönn dir eine Auszeit: Achtsame Massagen & Entspannungspädagogik bei Nadine van der Zwaag in Norderstedt. Jetzt loslassen, regenerieren & neue Kraft schöpfen!	\N
153	Carmen Gremml | Hatha & Aerial Yoga in Norderstedt	Lerne Carmen Gremml kennen: Erfahre Hatha Yoga & Aerial Yoga in Norderstedt. Professionelle 500h-Ausbildung für deinen perfekten Ausgleich zum Alltag.	\N
154	Carmen Gremml | Hatha & Aerial Yoga in Norderstedt	Lerne Carmen Gremml kennen: Erfahre Hatha Yoga & Aerial Yoga in Norderstedt. Professionelle 500h-Ausbildung für deinen perfekten Ausgleich zum Alltag.	\N
157	Cordula Nemitz | Ganzheitliche Kosmetik & Reiki	Lerne Cordula Nemitz kennen: Deine Expertin für Kosmetik, Reiki & ganzheitliche Entspannung in Norderstedt. Erfahre mehr über ihren Weg zu innerer Balance.	\N
155	MAGO zeitlos schön | Kosmetik & Reiki Norderstedt	Entdecke Reiki, Raindrop Massage & ganzheitliche Kosmetik bei Cordula Nemitz in Norderstedt. Aktiviere deine Selbstheilungskräfte & finde innere Balance!	\N
161	Frauenkreise Norderstedt	Gemeinsam wachsen im Frauenkreis Norderstedt: Erlebe Heilmeditationen, energetische Impulse & tiefe Verbundenheit. Ein geschützter Raum für deine Seele.	\N
162	MAGO zeitlos schön | Kosmetik & Reiki Norderstedt	Entdecke Reiki, Raindrop Massage & ganzheitliche Kosmetik bei Cordula Nemitz in Norderstedt. Aktiviere deine Selbstheilungskräfte & finde innere Balance!	\N
163	Cordula Nemitz | Ganzheitliche Kosmetik & Reiki	Lerne Cordula Nemitz kennen: Deine Expertin für Kosmetik, Reiki & ganzheitliche Entspannung in Norderstedt. Erfahre mehr über ihren Weg zu innerer Balance.	\N
146	Craniovital-Therapie Norderstedt | Antje Hieke	Sanfte Heilung durch Craniosacrale Therapie & Physiotherapie in Norderstedt. Entdecke ganzheitliche Methoden für mehr Gesundheit mit Antje Hieke.	\N
37	Hanno Nörenberg | Entspannungstherapeut & SonarBody Practitioner	Lerne Hanno Nörenberg kennen: Dein Coach für Ursachenauflösung & Yoga der Essenzen in Norderstedt. Authentische Begleitung mit Herz & Verstand.	\N
165	Hanno Nörenberg | Entspannungstherapeut & SonarBody Practitioner	Lerne Hanno Nörenberg kennen: Dein Coach für Ursachenauflösung & Yoga der Essenzen in Norderstedt. Authentische Begleitung mit Herz & Verstand.	\N
164	SonarBody Coaching & Yoga Norderstedt | Hanno Nörenberg	Tiefgreifendes Coaching & Schmerzcode-Entschlüsselung in Norderstedt. Löse emotionale Blockaden mit Hanno Nörenberg & dem SonarBody-Transformprozess.	\N
166	SonarBody Coaching & Yoga Norderstedt | Hanno Nörenberg	Tiefgreifendes Coaching & Schmerzcode-Entschlüsselung in Norderstedt. Löse emotionale Blockaden mit Hanno Nörenberg & dem SonarBody-Transformprozess.	\N
187	\N	\N	\N
192	Kati Aßmann-Walter	Finde deine innere Ruhe mit Kati: Erlebe die Verbindung von Hatha & Yin Yoga in Norderstedt. Baue Stress ab & tanke neue Kraft in einem meditativen Raum.	\N
174	Craniovital-Therapie Norderstedt | Antje Hieke	Sanfte Heilung durch Craniosacrale Therapie & Physiotherapie in Norderstedt. Entdecke ganzheitliche Methoden für mehr Gesundheit mit Antje Hieke.	\N
193	\N	\N	\N
148	Über Antje Hieke | Craniovital-Therapie & Physiotherapie	Lerne Antje Hieke kennen: Erfahrene Physiotherapeutin für Craniosacrale Osteopathie in Norderstedt. Begleitung für Körper, Geist und Seele.	\N
175	Über Antje Hieke | Craniovital-Therapie & Physiotherapie	Lerne Antje Hieke kennen: Erfahrene Physiotherapeutin für Craniosacrale Osteopathie in Norderstedt. Begleitung für Körper, Geist und Seele.	\N
177	Schamanisches Heilen & Energiearbeit Norderstedt	Energetische Heilung bei Wiebke Steinbeck in Norderstedt: Schamanische Arbeit, Lesungen aus dem morphischen Feld & Tierkommunikation. Wege zu innerer Balance.	\N
180	Wiebke Steinbeck	Aktiviere deine Selbstheilungskräfte mit Wiebke Steinbeck in Norderstedt: Energetisches Heilen, Tierkommunikation & morphische Feldlesung für dein Wohlbefinden.	\N
186	Marvin Hütter	Werde stärker & beweglicher mit Marv: Entdecke effektives Training aus Fitness, Yoga & Pilates in Norderstedt. Direkt, klar und fokussiert auf dein Ziel!	\N
190	Beckenbodentraining Norderstedt | Mehr Lebensqualität & Stärke	Gezieltes Beckenbodentraining in Norderstedt für Frauen & Männer. Verbessern Sie Ihre Beschwerden & gewinnen Sie Sicherheit im Alltag zurück. Jetzt informieren!	\N
191	Beckenbodentraining Norderstedt | Mehr Lebensqualität & Stärke	Gezieltes Beckenbodentraining in Norderstedt für Frauen & Männer. Verbessern Sie Ihre Beschwerden & gewinnen Sie Sicherheit im Alltag zurück. Jetzt informieren!	\N
\.


--
-- Data for Name: contacts; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.contacts (id, document_id, contact_person, adress_line, phone_number, email_address, directions_text, maps_link, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	qnphm1xuo2x2zyxngwfyd635	Carmen Sinkovicz	Oststraße 73c\n22844 Norderstedt	015117690225	carmen@bodybalance-norderstedt.de	[{"type": "paragraph", "children": [{"bold": true, "text": "Anfahrt mit dem Bus:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Haltestelle Harkshörn, Oststraße der HVV Buslinie 393 ist ganz in der Nähe. Je nach Tageszeit kommt der Bus alle 20 -40 min.\\r\\n", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Anfahrt mit dem Auto:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Parkplätze sind genügend vorhanden.", "type": "text"}]}]	https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2360.0450740864226!2d10.019364712716293!3d53.73527197228956!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x47b227723376007f%3A0xfc46d25e42c5e9ae!2sSinkovicz%20%26%20Sinkovicz%20BodyBalance%20GbR!5e0!3m2!1sde!2sde!4v1771689951038!5m2!1sde!2sde"	2026-02-21 15:52:31.723	2026-03-10 19:51:55.301	\N	1	1	\N
6	qnphm1xuo2x2zyxngwfyd635	Carmen Sinkovicz	Oststraße 73c\n22844 Norderstedt	015117690225	carmen@bodybalance-norderstedt.de	[{"type": "paragraph", "children": [{"bold": true, "text": "Anfahrt mit dem Bus:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Haltestelle Harkshörn, Oststraße der HVV Buslinie 393 ist ganz in der Nähe. Je nach Tageszeit kommt der Bus alle 20 -40 min.\\r\\n", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Anfahrt mit dem Auto:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Parkplätze sind genügend vorhanden.", "type": "text"}]}]	https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2360.0450740864226!2d10.019364712716293!3d53.73527197228956!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x47b227723376007f%3A0xfc46d25e42c5e9ae!2sSinkovicz%20%26%20Sinkovicz%20BodyBalance%20GbR!5e0!3m2!1sde!2sde!4v1771689951038!5m2!1sde!2sde"	2026-02-21 15:52:31.723	2026-03-10 19:51:55.301	2026-03-10 19:51:55.393	1	1	\N
\.


--
-- Data for Name: contacts_cmps; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.contacts_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	7	seo.seo	Seo	1
3	6	8	seo.seo	Seo	1
\.


--
-- Data for Name: files; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.files (id, document_id, name, alternative_text, caption, focal_point, width, height, formats, hash, ext, mime, size, url, preview_url, provider, provider_metadata, folder_path, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	lbz3fat9knq11vyq4fxumng1	2024_10_05-15_19_25-4127.jpg	Yoga-Raum von BodyBalance Norderstedt	\N	\N	3805	1467	{"large": {"ext": ".jpg", "url": "/uploads/large_2024_10_05_15_19_25_4127_d280276457.jpg", "hash": "large_2024_10_05_15_19_25_4127_d280276457", "mime": "image/jpeg", "name": "large_2024_10_05-15_19_25-4127.jpg", "path": null, "size": 60.82, "width": 1000, "height": 385, "sizeInBytes": 60821}, "small": {"ext": ".jpg", "url": "/uploads/small_2024_10_05_15_19_25_4127_d280276457.jpg", "hash": "small_2024_10_05_15_19_25_4127_d280276457", "mime": "image/jpeg", "name": "small_2024_10_05-15_19_25-4127.jpg", "path": null, "size": 17.68, "width": 500, "height": 192, "sizeInBytes": 17679}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2024_10_05_15_19_25_4127_d280276457.jpg", "hash": "medium_2024_10_05_15_19_25_4127_d280276457", "mime": "image/jpeg", "name": "medium_2024_10_05-15_19_25-4127.jpg", "path": null, "size": 35.87, "width": 750, "height": 289, "sizeInBytes": 35870}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2024_10_05_15_19_25_4127_d280276457.jpg", "hash": "thumbnail_2024_10_05_15_19_25_4127_d280276457", "mime": "image/jpeg", "name": "thumbnail_2024_10_05-15_19_25-4127.jpg", "path": null, "size": 5.7, "width": 245, "height": 94, "sizeInBytes": 5703}}	2024_10_05_15_19_25_4127_d280276457	.jpg	image/jpeg	966.63	/uploads/2024_10_05_15_19_25_4127_d280276457.jpg	\N	local	\N	/	2026-02-05 19:37:03.684	2026-02-17 18:49:04.635	2026-02-05 19:37:03.689	1	1	\N
2	zcvx0abayuiz5iborvpnpnog	2024_10_05-15_08_09-4111.jpg	\N	\N	\N	2560	3840	{"large": {"ext": ".jpg", "url": "/uploads/large_2024_10_05_15_08_09_4111_97f0411a47.jpg", "hash": "large_2024_10_05_15_08_09_4111_97f0411a47", "mime": "image/jpeg", "name": "large_2024_10_05-15_08_09-4111.jpg", "path": null, "size": 49.16, "width": 667, "height": 1000, "sizeInBytes": 49160}, "small": {"ext": ".jpg", "url": "/uploads/small_2024_10_05_15_08_09_4111_97f0411a47.jpg", "hash": "small_2024_10_05_15_08_09_4111_97f0411a47", "mime": "image/jpeg", "name": "small_2024_10_05-15_08_09-4111.jpg", "path": null, "size": 15.7, "width": 333, "height": 500, "sizeInBytes": 15700}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2024_10_05_15_08_09_4111_97f0411a47.jpg", "hash": "medium_2024_10_05_15_08_09_4111_97f0411a47", "mime": "image/jpeg", "name": "medium_2024_10_05-15_08_09-4111.jpg", "path": null, "size": 29.66, "width": 500, "height": 750, "sizeInBytes": 29656}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2024_10_05_15_08_09_4111_97f0411a47.jpg", "hash": "thumbnail_2024_10_05_15_08_09_4111_97f0411a47", "mime": "image/jpeg", "name": "thumbnail_2024_10_05-15_08_09-4111.jpg", "path": null, "size": 2.97, "width": 104, "height": 156, "sizeInBytes": 2965}}	2024_10_05_15_08_09_4111_97f0411a47	.jpg	image/jpeg	1517.41	/uploads/2024_10_05_15_08_09_4111_97f0411a47.jpg	\N	local	\N	/	2026-02-08 00:43:24.411	2026-02-20 17:07:58.398	2026-02-08 00:43:24.413	1	1	\N
4	uw0g3hgz4yz0481mdvr3flug	ayurveda-klein.jpg	\N	\N	\N	640	427	{"small": {"ext": ".jpg", "url": "/uploads/small_ayurveda_klein_17321561ec.jpg", "hash": "small_ayurveda_klein_17321561ec", "mime": "image/jpeg", "name": "small_ayurveda-klein.jpg", "path": null, "size": 15.32, "width": 500, "height": 334, "sizeInBytes": 15315}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_ayurveda_klein_17321561ec.jpg", "hash": "thumbnail_ayurveda_klein_17321561ec", "mime": "image/jpeg", "name": "thumbnail_ayurveda-klein.jpg", "path": null, "size": 5.5, "width": 234, "height": 156, "sizeInBytes": 5495}}	ayurveda_klein_17321561ec	.jpg	image/jpeg	21.22	/uploads/ayurveda_klein_17321561ec.jpg	\N	local	\N	/	2026-02-21 14:14:27.603	2026-02-21 14:14:27.603	2026-02-21 14:14:27.605	1	1	\N
5	h8g4k71b8xwjr28j9dslkxs7	2023_07_25-14_14_53-2196.jpg	\N	\N	\N	683	1024	{"large": {"ext": ".jpg", "url": "/uploads/large_2023_07_25_14_14_53_2196_7b63cb89e0.jpg", "hash": "large_2023_07_25_14_14_53_2196_7b63cb89e0", "mime": "image/jpeg", "name": "large_2023_07_25-14_14_53-2196.jpg", "path": null, "size": 253.16, "width": 667, "height": 1000, "sizeInBytes": 253155}, "small": {"ext": ".jpg", "url": "/uploads/small_2023_07_25_14_14_53_2196_7b63cb89e0.jpg", "hash": "small_2023_07_25_14_14_53_2196_7b63cb89e0", "mime": "image/jpeg", "name": "small_2023_07_25-14_14_53-2196.jpg", "path": null, "size": 66.11, "width": 333, "height": 500, "sizeInBytes": 66108}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2023_07_25_14_14_53_2196_7b63cb89e0.jpg", "hash": "medium_2023_07_25_14_14_53_2196_7b63cb89e0", "mime": "image/jpeg", "name": "medium_2023_07_25-14_14_53-2196.jpg", "path": null, "size": 147.04, "width": 500, "height": 750, "sizeInBytes": 147035}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2023_07_25_14_14_53_2196_7b63cb89e0.jpg", "hash": "thumbnail_2023_07_25_14_14_53_2196_7b63cb89e0", "mime": "image/jpeg", "name": "thumbnail_2023_07_25-14_14_53-2196.jpg", "path": null, "size": 6.54, "width": 104, "height": 156, "sizeInBytes": 6538}}	2023_07_25_14_14_53_2196_7b63cb89e0	.jpg	image/jpeg	271.55	/uploads/2023_07_25_14_14_53_2196_7b63cb89e0.jpg	\N	local	\N	/	2026-02-21 15:12:57.499	2026-02-21 15:12:57.499	2026-02-21 15:12:57.5	1	1	\N
45	vzu6lkn546fgmo7g9jptrmlq	Caroline Meyer-Reißmann.avif	\N	\N	\N	640	426	{"small": {"ext": ".avif", "url": "/uploads/small_Caroline_Meyer_Reissmann_fb772e60a5.avif", "hash": "small_Caroline_Meyer_Reissmann_fb772e60a5", "mime": "image/jpeg", "name": "small_Caroline Meyer-Reißmann.avif", "path": null, "size": 42.55, "width": 500, "height": 333, "sizeInBytes": 42545}, "thumbnail": {"ext": ".avif", "url": "/uploads/thumbnail_Caroline_Meyer_Reissmann_fb772e60a5.avif", "hash": "thumbnail_Caroline_Meyer_Reissmann_fb772e60a5", "mime": "image/jpeg", "name": "thumbnail_Caroline Meyer-Reißmann.avif", "path": null, "size": 12.55, "width": 234, "height": 156, "sizeInBytes": 12546}}	Caroline_Meyer_Reissmann_fb772e60a5	.avif	image/jpeg	60.82	/uploads/Caroline_Meyer_Reissmann_fb772e60a5.avif	\N	local	\N	/	2026-03-04 20:37:38.992	2026-03-04 21:01:49.451	2026-03-04 20:37:38.992	1	1	\N
32	u0w4fn6522qa7h9f3xc3bbhy	Ninja Meyer 2.jpg	\N	\N	\N	3542	5313	{"large": {"ext": ".jpg", "url": "/uploads/large_Ninja_Meyer_2_20d920ab06.jpg", "hash": "large_Ninja_Meyer_2_20d920ab06", "mime": "image/jpeg", "name": "large_Ninja Meyer 2.jpg", "path": null, "size": 53.41, "width": 666, "height": 1000, "sizeInBytes": 53413}, "small": {"ext": ".jpg", "url": "/uploads/small_Ninja_Meyer_2_20d920ab06.jpg", "hash": "small_Ninja_Meyer_2_20d920ab06", "mime": "image/jpeg", "name": "small_Ninja Meyer 2.jpg", "path": null, "size": 16.92, "width": 333, "height": 500, "sizeInBytes": 16916}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Ninja_Meyer_2_20d920ab06.jpg", "hash": "medium_Ninja_Meyer_2_20d920ab06", "mime": "image/jpeg", "name": "medium_Ninja Meyer 2.jpg", "path": null, "size": 33.24, "width": 500, "height": 750, "sizeInBytes": 33243}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Ninja_Meyer_2_20d920ab06.jpg", "hash": "thumbnail_Ninja_Meyer_2_20d920ab06", "mime": "image/jpeg", "name": "thumbnail_Ninja Meyer 2.jpg", "path": null, "size": 3.24, "width": 104, "height": 156, "sizeInBytes": 3244}}	Ninja_Meyer_2_20d920ab06	.jpg	image/jpeg	1956.02	/uploads/Ninja_Meyer_2_20d920ab06.jpg	\N	local	\N	/	2026-02-25 10:39:31.549	2026-02-25 10:39:31.549	2026-02-25 10:39:31.55	1	1	\N
6	qvjfgfafrx2r9mkx9p9fmlwf	BodyBalance Logo_Vektor Körper.png	\N	\N	\N	1170	827	{"large": {"ext": ".png", "url": "/uploads/large_Body_Balance_Logo_Vektor_Koerper_629267f466.png", "hash": "large_Body_Balance_Logo_Vektor_Koerper_629267f466", "mime": "image/png", "name": "large_BodyBalance Logo_Vektor Körper.png", "path": null, "size": 61.45, "width": 1000, "height": 707, "sizeInBytes": 61453}, "small": {"ext": ".png", "url": "/uploads/small_Body_Balance_Logo_Vektor_Koerper_629267f466.png", "hash": "small_Body_Balance_Logo_Vektor_Koerper_629267f466", "mime": "image/png", "name": "small_BodyBalance Logo_Vektor Körper.png", "path": null, "size": 27.56, "width": 500, "height": 353, "sizeInBytes": 27558}, "medium": {"ext": ".png", "url": "/uploads/medium_Body_Balance_Logo_Vektor_Koerper_629267f466.png", "hash": "medium_Body_Balance_Logo_Vektor_Koerper_629267f466", "mime": "image/png", "name": "medium_BodyBalance Logo_Vektor Körper.png", "path": null, "size": 43.96, "width": 750, "height": 530, "sizeInBytes": 43963}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Body_Balance_Logo_Vektor_Koerper_629267f466.png", "hash": "thumbnail_Body_Balance_Logo_Vektor_Koerper_629267f466", "mime": "image/png", "name": "thumbnail_BodyBalance Logo_Vektor Körper.png", "path": null, "size": 10.6, "width": 221, "height": 156, "sizeInBytes": 10597}}	Body_Balance_Logo_Vektor_Koerper_629267f466	.png	image/png	10.75	/uploads/Body_Balance_Logo_Vektor_Koerper_629267f466.png	\N	local	\N	/	2026-02-21 17:23:57.007	2026-02-21 17:23:57.007	2026-02-21 17:23:57.008	1	1	\N
3	uzgrcgy7887hjgnv0hyva644	BodyBalance Logo.png	\N	\N	\N	1170	827	{"large": {"ext": ".png", "url": "/uploads/large_Body_Balance_Logo_8ac5483cd8.png", "hash": "large_Body_Balance_Logo_8ac5483cd8", "mime": "image/png", "name": "large_BodyBalance Logo.png", "path": null, "size": 109.21, "width": 1000, "height": 707, "sizeInBytes": 109210}, "small": {"ext": ".png", "url": "/uploads/small_Body_Balance_Logo_8ac5483cd8.png", "hash": "small_Body_Balance_Logo_8ac5483cd8", "mime": "image/png", "name": "small_BodyBalance Logo.png", "path": null, "size": 45.11, "width": 500, "height": 353, "sizeInBytes": 45108}, "medium": {"ext": ".png", "url": "/uploads/medium_Body_Balance_Logo_8ac5483cd8.png", "hash": "medium_Body_Balance_Logo_8ac5483cd8", "mime": "image/png", "name": "medium_BodyBalance Logo.png", "path": null, "size": 75.03, "width": 750, "height": 530, "sizeInBytes": 75029}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Body_Balance_Logo_8ac5483cd8.png", "hash": "thumbnail_Body_Balance_Logo_8ac5483cd8", "mime": "image/png", "name": "thumbnail_BodyBalance Logo.png", "path": null, "size": 15.7, "width": 221, "height": 156, "sizeInBytes": 15700}}	Body_Balance_Logo_8ac5483cd8	.png	image/png	18.18	/uploads/Body_Balance_Logo_8ac5483cd8.png	\N	local	\N	/	2026-02-19 16:38:15.209	2026-02-21 17:25:13.147	2026-02-19 16:38:15.211	1	1	\N
7	filgjoj4wj3yi18tx57tlmi4	2024_10_05-15_19_25-4127.jpg	\N	\N	\N	3840	2560	{"large": {"ext": ".jpg", "url": "/uploads/large_2024_10_05_15_19_25_4127_6a6812fed6.jpg", "hash": "large_2024_10_05_15_19_25_4127_6a6812fed6", "mime": "image/jpeg", "name": "large_2024_10_05-15_19_25-4127.jpg", "path": null, "size": 98.48, "width": 1000, "height": 667, "sizeInBytes": 98475}, "small": {"ext": ".jpg", "url": "/uploads/small_2024_10_05_15_19_25_4127_6a6812fed6.jpg", "hash": "small_2024_10_05_15_19_25_4127_6a6812fed6", "mime": "image/jpeg", "name": "small_2024_10_05-15_19_25-4127.jpg", "path": null, "size": 29.65, "width": 500, "height": 333, "sizeInBytes": 29650}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2024_10_05_15_19_25_4127_6a6812fed6.jpg", "hash": "medium_2024_10_05_15_19_25_4127_6a6812fed6", "mime": "image/jpeg", "name": "medium_2024_10_05-15_19_25-4127.jpg", "path": null, "size": 58.66, "width": 750, "height": 500, "sizeInBytes": 58663}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2024_10_05_15_19_25_4127_6a6812fed6.jpg", "hash": "thumbnail_2024_10_05_15_19_25_4127_6a6812fed6", "mime": "image/jpeg", "name": "thumbnail_2024_10_05-15_19_25-4127.jpg", "path": null, "size": 8.68, "width": 234, "height": 156, "sizeInBytes": 8683}}	2024_10_05_15_19_25_4127_6a6812fed6	.jpg	image/jpeg	1677.26	/uploads/2024_10_05_15_19_25_4127_6a6812fed6.jpg	\N	local	\N	/	2026-02-22 14:41:46.647	2026-02-22 14:41:46.647	2026-02-22 14:41:46.648	1	1	\N
8	qmb289wtq8vyz8fe4f9ag547	2024_10_06-11_27_08-4201.jpg	\N	\N	\N	3840	2560	{"large": {"ext": ".jpg", "url": "/uploads/large_2024_10_06_11_27_08_4201_3bb6486723.jpg", "hash": "large_2024_10_06_11_27_08_4201_3bb6486723", "mime": "image/jpeg", "name": "large_2024_10_06-11_27_08-4201.jpg", "path": null, "size": 112.76, "width": 1000, "height": 667, "sizeInBytes": 112762}, "small": {"ext": ".jpg", "url": "/uploads/small_2024_10_06_11_27_08_4201_3bb6486723.jpg", "hash": "small_2024_10_06_11_27_08_4201_3bb6486723", "mime": "image/jpeg", "name": "small_2024_10_06-11_27_08-4201.jpg", "path": null, "size": 34.56, "width": 500, "height": 333, "sizeInBytes": 34558}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2024_10_06_11_27_08_4201_3bb6486723.jpg", "hash": "medium_2024_10_06_11_27_08_4201_3bb6486723", "mime": "image/jpeg", "name": "medium_2024_10_06-11_27_08-4201.jpg", "path": null, "size": 67.91, "width": 750, "height": 500, "sizeInBytes": 67910}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2024_10_06_11_27_08_4201_3bb6486723.jpg", "hash": "thumbnail_2024_10_06_11_27_08_4201_3bb6486723", "mime": "image/jpeg", "name": "thumbnail_2024_10_06-11_27_08-4201.jpg", "path": null, "size": 9.96, "width": 234, "height": 156, "sizeInBytes": 9956}}	2024_10_06_11_27_08_4201_3bb6486723	.jpg	image/jpeg	1687.64	/uploads/2024_10_06_11_27_08_4201_3bb6486723.jpg	\N	local	\N	/	2026-02-22 14:53:15.871	2026-02-22 14:53:15.871	2026-02-22 14:53:15.872	1	1	\N
9	spdkqgyzws9g0x5ss4k20zwi	Yogamatte1.png	\N	\N	\N	5891	3934	{"large": {"ext": ".png", "url": "/uploads/large_Yogamatte1_94f5d33b95.png", "hash": "large_Yogamatte1_94f5d33b95", "mime": "image/png", "name": "large_Yogamatte1.png", "path": null, "size": 1202.54, "width": 1000, "height": 668, "sizeInBytes": 1202535}, "small": {"ext": ".png", "url": "/uploads/small_Yogamatte1_94f5d33b95.png", "hash": "small_Yogamatte1_94f5d33b95", "mime": "image/png", "name": "small_Yogamatte1.png", "path": null, "size": 328, "width": 500, "height": 334, "sizeInBytes": 327998}, "medium": {"ext": ".png", "url": "/uploads/medium_Yogamatte1_94f5d33b95.png", "hash": "medium_Yogamatte1_94f5d33b95", "mime": "image/png", "name": "medium_Yogamatte1.png", "path": null, "size": 696.66, "width": 750, "height": 501, "sizeInBytes": 696656}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Yogamatte1_94f5d33b95.png", "hash": "thumbnail_Yogamatte1_94f5d33b95", "mime": "image/png", "name": "thumbnail_Yogamatte1.png", "path": null, "size": 82.03, "width": 234, "height": 156, "sizeInBytes": 82029}}	Yogamatte1_94f5d33b95	.png	image/png	9035.37	/uploads/Yogamatte1_94f5d33b95.png	\N	local	\N	/	2026-02-22 15:21:40.562	2026-02-22 15:21:40.562	2026-02-22 15:21:40.563	1	1	\N
10	paxy98as3lb90kd0ijphgnzm	2024_10_05-15_25_45-4147.jpg	\N	\N	\N	3840	2560	{"large": {"ext": ".jpg", "url": "/uploads/large_2024_10_05_15_25_45_4147_ef1037cd63.jpg", "hash": "large_2024_10_05_15_25_45_4147_ef1037cd63", "mime": "image/jpeg", "name": "large_2024_10_05-15_25_45-4147.jpg", "path": null, "size": 75.38, "width": 1000, "height": 667, "sizeInBytes": 75375}, "small": {"ext": ".jpg", "url": "/uploads/small_2024_10_05_15_25_45_4147_ef1037cd63.jpg", "hash": "small_2024_10_05_15_25_45_4147_ef1037cd63", "mime": "image/jpeg", "name": "small_2024_10_05-15_25_45-4147.jpg", "path": null, "size": 24.58, "width": 500, "height": 333, "sizeInBytes": 24583}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2024_10_05_15_25_45_4147_ef1037cd63.jpg", "hash": "medium_2024_10_05_15_25_45_4147_ef1037cd63", "mime": "image/jpeg", "name": "medium_2024_10_05-15_25_45-4147.jpg", "path": null, "size": 46.67, "width": 750, "height": 500, "sizeInBytes": 46673}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2024_10_05_15_25_45_4147_ef1037cd63.jpg", "hash": "thumbnail_2024_10_05_15_25_45_4147_ef1037cd63", "mime": "image/jpeg", "name": "thumbnail_2024_10_05-15_25_45-4147.jpg", "path": null, "size": 7.95, "width": 234, "height": 156, "sizeInBytes": 7952}}	2024_10_05_15_25_45_4147_ef1037cd63	.jpg	image/jpeg	1718.23	/uploads/2024_10_05_15_25_45_4147_ef1037cd63.jpg	\N	local	\N	/	2026-02-22 15:24:21.866	2026-02-22 15:24:21.866	2026-02-22 15:24:21.867	1	1	\N
11	rfe3z2g65yb8q193wpgacr6a	2024_10_06-11_42_07-4216.jpg	\N	\N	\N	2560	3840	{"large": {"ext": ".jpg", "url": "/uploads/large_2024_10_06_11_42_07_4216_59251d2af6.jpg", "hash": "large_2024_10_06_11_42_07_4216_59251d2af6", "mime": "image/jpeg", "name": "large_2024_10_06-11_42_07-4216.jpg", "path": null, "size": 99.99, "width": 667, "height": 1000, "sizeInBytes": 99993}, "small": {"ext": ".jpg", "url": "/uploads/small_2024_10_06_11_42_07_4216_59251d2af6.jpg", "hash": "small_2024_10_06_11_42_07_4216_59251d2af6", "mime": "image/jpeg", "name": "small_2024_10_06-11_42_07-4216.jpg", "path": null, "size": 30.93, "width": 333, "height": 500, "sizeInBytes": 30928}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2024_10_06_11_42_07_4216_59251d2af6.jpg", "hash": "medium_2024_10_06_11_42_07_4216_59251d2af6", "mime": "image/jpeg", "name": "medium_2024_10_06-11_42_07-4216.jpg", "path": null, "size": 59.95, "width": 500, "height": 750, "sizeInBytes": 59946}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2024_10_06_11_42_07_4216_59251d2af6.jpg", "hash": "thumbnail_2024_10_06_11_42_07_4216_59251d2af6", "mime": "image/jpeg", "name": "thumbnail_2024_10_06-11_42_07-4216.jpg", "path": null, "size": 5.02, "width": 104, "height": 156, "sizeInBytes": 5017}}	2024_10_06_11_42_07_4216_59251d2af6	.jpg	image/jpeg	1939.60	/uploads/2024_10_06_11_42_07_4216_59251d2af6.jpg	\N	local	\N	/	2026-02-22 15:34:08.331	2026-02-22 15:34:08.331	2026-02-22 15:34:08.332	1	1	\N
12	cvwhd2s9o3t9jzxd1fqb75r2	IMG-20240526-WA0002.jpg	\N	\N	\N	1600	1200	{"large": {"ext": ".jpg", "url": "/uploads/large_IMG_20240526_WA_0002_a132e3fa25.jpg", "hash": "large_IMG_20240526_WA_0002_a132e3fa25", "mime": "image/jpeg", "name": "large_IMG-20240526-WA0002.jpg", "path": null, "size": 173.55, "width": 1000, "height": 750, "sizeInBytes": 173554}, "small": {"ext": ".jpg", "url": "/uploads/small_IMG_20240526_WA_0002_a132e3fa25.jpg", "hash": "small_IMG_20240526_WA_0002_a132e3fa25", "mime": "image/jpeg", "name": "small_IMG-20240526-WA0002.jpg", "path": null, "size": 43.99, "width": 500, "height": 375, "sizeInBytes": 43992}, "medium": {"ext": ".jpg", "url": "/uploads/medium_IMG_20240526_WA_0002_a132e3fa25.jpg", "hash": "medium_IMG_20240526_WA_0002_a132e3fa25", "mime": "image/jpeg", "name": "medium_IMG-20240526-WA0002.jpg", "path": null, "size": 99.95, "width": 750, "height": 563, "sizeInBytes": 99947}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_IMG_20240526_WA_0002_a132e3fa25.jpg", "hash": "thumbnail_IMG_20240526_WA_0002_a132e3fa25", "mime": "image/jpeg", "name": "thumbnail_IMG-20240526-WA0002.jpg", "path": null, "size": 9.07, "width": 208, "height": 156, "sizeInBytes": 9065}}	IMG_20240526_WA_0002_a132e3fa25	.jpg	image/jpeg	389.13	/uploads/IMG_20240526_WA_0002_a132e3fa25.jpg	\N	local	\N	/	2026-02-22 15:47:42.099	2026-02-22 15:47:42.099	2026-02-22 15:47:42.099	1	1	\N
13	iun59cnjzxd1wb4xwblzbjgh	2024_10_05-15_18_45-4126.jpg	\N	\N	\N	2560	3840	{"large": {"ext": ".jpg", "url": "/uploads/large_2024_10_05_15_18_45_4126_bf13a30c54.jpg", "hash": "large_2024_10_05_15_18_45_4126_bf13a30c54", "mime": "image/jpeg", "name": "large_2024_10_05-15_18_45-4126.jpg", "path": null, "size": 71.66, "width": 667, "height": 1000, "sizeInBytes": 71657}, "small": {"ext": ".jpg", "url": "/uploads/small_2024_10_05_15_18_45_4126_bf13a30c54.jpg", "hash": "small_2024_10_05_15_18_45_4126_bf13a30c54", "mime": "image/jpeg", "name": "small_2024_10_05-15_18_45-4126.jpg", "path": null, "size": 23.24, "width": 333, "height": 500, "sizeInBytes": 23239}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2024_10_05_15_18_45_4126_bf13a30c54.jpg", "hash": "medium_2024_10_05_15_18_45_4126_bf13a30c54", "mime": "image/jpeg", "name": "medium_2024_10_05-15_18_45-4126.jpg", "path": null, "size": 43.89, "width": 500, "height": 750, "sizeInBytes": 43893}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2024_10_05_15_18_45_4126_bf13a30c54.jpg", "hash": "thumbnail_2024_10_05_15_18_45_4126_bf13a30c54", "mime": "image/jpeg", "name": "thumbnail_2024_10_05-15_18_45-4126.jpg", "path": null, "size": 4, "width": 104, "height": 156, "sizeInBytes": 3999}}	2024_10_05_15_18_45_4126_bf13a30c54	.jpg	image/jpeg	1295.82	/uploads/2024_10_05_15_18_45_4126_bf13a30c54.jpg	\N	local	\N	/	2026-02-22 15:49:17.815	2026-02-22 15:49:17.815	2026-02-22 15:49:17.816	1	1	\N
14	mx90uyvn5d6ghn7nvtutluoo	five-elements-379106.jpg	\N	\N	\N	4752	3168	{"large": {"ext": ".jpg", "url": "/uploads/large_five_elements_379106_1d52327e72.jpg", "hash": "large_five_elements_379106_1d52327e72", "mime": "image/jpeg", "name": "large_five-elements-379106.jpg", "path": null, "size": 167.25, "width": 1000, "height": 667, "sizeInBytes": 167252}, "small": {"ext": ".jpg", "url": "/uploads/small_five_elements_379106_1d52327e72.jpg", "hash": "small_five_elements_379106_1d52327e72", "mime": "image/jpeg", "name": "small_five-elements-379106.jpg", "path": null, "size": 46.04, "width": 500, "height": 333, "sizeInBytes": 46042}, "medium": {"ext": ".jpg", "url": "/uploads/medium_five_elements_379106_1d52327e72.jpg", "hash": "medium_five_elements_379106_1d52327e72", "mime": "image/jpeg", "name": "medium_five-elements-379106.jpg", "path": null, "size": 97.66, "width": 750, "height": 500, "sizeInBytes": 97656}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_five_elements_379106_1d52327e72.jpg", "hash": "thumbnail_five_elements_379106_1d52327e72", "mime": "image/jpeg", "name": "thumbnail_five-elements-379106.jpg", "path": null, "size": 12.29, "width": 234, "height": 156, "sizeInBytes": 12287}}	five_elements_379106_1d52327e72	.jpg	image/jpeg	2557.24	/uploads/five_elements_379106_1d52327e72.jpg	\N	local	\N	/	2026-02-22 16:07:12.989	2026-02-22 16:07:12.989	2026-02-22 16:07:12.99	1	1	\N
15	j2dgllmmkup2k78sxijrj554	2025_08_31-15_26_50-6156.jpg	\N	\N	\N	3840	2560	{"large": {"ext": ".jpg", "url": "/uploads/large_2025_08_31_15_26_50_6156_cb90184c35.jpg", "hash": "large_2025_08_31_15_26_50_6156_cb90184c35", "mime": "image/jpeg", "name": "large_2025_08_31-15_26_50-6156.jpg", "path": null, "size": 93.65, "width": 1000, "height": 667, "sizeInBytes": 93647}, "small": {"ext": ".jpg", "url": "/uploads/small_2025_08_31_15_26_50_6156_cb90184c35.jpg", "hash": "small_2025_08_31_15_26_50_6156_cb90184c35", "mime": "image/jpeg", "name": "small_2025_08_31-15_26_50-6156.jpg", "path": null, "size": 26.36, "width": 500, "height": 333, "sizeInBytes": 26362}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2025_08_31_15_26_50_6156_cb90184c35.jpg", "hash": "medium_2025_08_31_15_26_50_6156_cb90184c35", "mime": "image/jpeg", "name": "medium_2025_08_31-15_26_50-6156.jpg", "path": null, "size": 53.6, "width": 750, "height": 500, "sizeInBytes": 53601}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2025_08_31_15_26_50_6156_cb90184c35.jpg", "hash": "thumbnail_2025_08_31_15_26_50_6156_cb90184c35", "mime": "image/jpeg", "name": "thumbnail_2025_08_31-15_26_50-6156.jpg", "path": null, "size": 7.73, "width": 234, "height": 156, "sizeInBytes": 7732}}	2025_08_31_15_26_50_6156_cb90184c35	.jpg	image/jpeg	2058.89	/uploads/2025_08_31_15_26_50_6156_cb90184c35.jpg	\N	local	\N	/	2026-02-22 16:15:33.47	2026-02-22 16:15:33.47	2026-02-22 16:15:33.471	1	1	\N
16	llfwgwjuyys6amnxxfqskhnb	IMG-20240220-WA0024.jpg	\N	\N	\N	1080	1851	{"large": {"ext": ".jpg", "url": "/uploads/large_IMG_20240220_WA_0024_fce75d9e3b.jpg", "hash": "large_IMG_20240220_WA_0024_fce75d9e3b", "mime": "image/jpeg", "name": "large_IMG-20240220-WA0024.jpg", "path": null, "size": 36.32, "width": 583, "height": 1000, "sizeInBytes": 36316}, "small": {"ext": ".jpg", "url": "/uploads/small_IMG_20240220_WA_0024_fce75d9e3b.jpg", "hash": "small_IMG_20240220_WA_0024_fce75d9e3b", "mime": "image/jpeg", "name": "small_IMG-20240220-WA0024.jpg", "path": null, "size": 10.76, "width": 292, "height": 500, "sizeInBytes": 10763}, "medium": {"ext": ".jpg", "url": "/uploads/medium_IMG_20240220_WA_0024_fce75d9e3b.jpg", "hash": "medium_IMG_20240220_WA_0024_fce75d9e3b", "mime": "image/jpeg", "name": "medium_IMG-20240220-WA0024.jpg", "path": null, "size": 21.86, "width": 438, "height": 750, "sizeInBytes": 21859}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_IMG_20240220_WA_0024_fce75d9e3b.jpg", "hash": "thumbnail_IMG_20240220_WA_0024_fce75d9e3b", "mime": "image/jpeg", "name": "thumbnail_IMG-20240220-WA0024.jpg", "path": null, "size": 2.12, "width": 91, "height": 156, "sizeInBytes": 2122}}	IMG_20240220_WA_0024_fce75d9e3b	.jpg	image/jpeg	93.43	/uploads/IMG_20240220_WA_0024_fce75d9e3b.jpg	\N	local	\N	/	2026-02-22 16:20:12.327	2026-02-22 16:20:12.327	2026-02-22 16:20:12.328	1	1	\N
17	xzrytnu3aznmzwd69ajo58it	2023_09_17-17_11_28-2664.jpg	\N	\N	\N	1024	869	{"large": {"ext": ".jpg", "url": "/uploads/large_2023_09_17_17_11_28_2664_e36d185cd8.jpg", "hash": "large_2023_09_17_17_11_28_2664_e36d185cd8", "mime": "image/jpeg", "name": "large_2023_09_17-17_11_28-2664.jpg", "path": null, "size": 97.86, "width": 1000, "height": 849, "sizeInBytes": 97864}, "small": {"ext": ".jpg", "url": "/uploads/small_2023_09_17_17_11_28_2664_e36d185cd8.jpg", "hash": "small_2023_09_17_17_11_28_2664_e36d185cd8", "mime": "image/jpeg", "name": "small_2023_09_17-17_11_28-2664.jpg", "path": null, "size": 31.53, "width": 500, "height": 424, "sizeInBytes": 31529}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2023_09_17_17_11_28_2664_e36d185cd8.jpg", "hash": "medium_2023_09_17_17_11_28_2664_e36d185cd8", "mime": "image/jpeg", "name": "medium_2023_09_17-17_11_28-2664.jpg", "path": null, "size": 60.34, "width": 750, "height": 636, "sizeInBytes": 60341}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2023_09_17_17_11_28_2664_e36d185cd8.jpg", "hash": "thumbnail_2023_09_17_17_11_28_2664_e36d185cd8", "mime": "image/jpeg", "name": "thumbnail_2023_09_17-17_11_28-2664.jpg", "path": null, "size": 6.84, "width": 184, "height": 156, "sizeInBytes": 6835}}	2023_09_17_17_11_28_2664_e36d185cd8	.jpg	image/jpeg	103.19	/uploads/2023_09_17_17_11_28_2664_e36d185cd8.jpg	\N	local	\N	/	2026-02-22 16:28:16.315	2026-02-22 16:28:16.315	2026-02-22 16:28:16.316	1	1	\N
18	vyo7q5bptyd4osp5832fil07	alexandra_upscale sw 1000.jpg	\N	\N	\N	1000	1000	{"small": {"ext": ".jpg", "url": "/uploads/small_alexandra_upscale_sw_1000_81554b65ff.jpg", "hash": "small_alexandra_upscale_sw_1000_81554b65ff", "mime": "image/jpeg", "name": "small_alexandra_upscale sw 1000.jpg", "path": null, "size": 25.88, "width": 500, "height": 500, "sizeInBytes": 25879}, "medium": {"ext": ".jpg", "url": "/uploads/medium_alexandra_upscale_sw_1000_81554b65ff.jpg", "hash": "medium_alexandra_upscale_sw_1000_81554b65ff", "mime": "image/jpeg", "name": "medium_alexandra_upscale sw 1000.jpg", "path": null, "size": 45.84, "width": 750, "height": 750, "sizeInBytes": 45838}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_alexandra_upscale_sw_1000_81554b65ff.jpg", "hash": "thumbnail_alexandra_upscale_sw_1000_81554b65ff", "mime": "image/jpeg", "name": "thumbnail_alexandra_upscale sw 1000.jpg", "path": null, "size": 4.78, "width": 156, "height": 156, "sizeInBytes": 4782}}	alexandra_upscale_sw_1000_81554b65ff	.jpg	image/jpeg	68.11	/uploads/alexandra_upscale_sw_1000_81554b65ff.jpg	\N	local	\N	/	2026-02-22 18:39:40.883	2026-02-22 18:39:40.883	2026-02-22 18:39:40.884	1	1	\N
19	gdv2336h0v3yp77k25nvmq6i	Bartl_anja_17_12_21_2.jpg	\N	\N	\N	1181	1772	{"large": {"ext": ".jpg", "url": "/uploads/large_Bartl_anja_17_12_21_2_0db03a672d.jpg", "hash": "large_Bartl_anja_17_12_21_2_0db03a672d", "mime": "image/jpeg", "name": "large_Bartl_anja_17_12_21_2.jpg", "path": null, "size": 96.61, "width": 666, "height": 1000, "sizeInBytes": 96606}, "small": {"ext": ".jpg", "url": "/uploads/small_Bartl_anja_17_12_21_2_0db03a672d.jpg", "hash": "small_Bartl_anja_17_12_21_2_0db03a672d", "mime": "image/jpeg", "name": "small_Bartl_anja_17_12_21_2.jpg", "path": null, "size": 30.66, "width": 333, "height": 500, "sizeInBytes": 30664}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Bartl_anja_17_12_21_2_0db03a672d.jpg", "hash": "medium_Bartl_anja_17_12_21_2_0db03a672d", "mime": "image/jpeg", "name": "medium_Bartl_anja_17_12_21_2.jpg", "path": null, "size": 59.91, "width": 500, "height": 750, "sizeInBytes": 59908}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Bartl_anja_17_12_21_2_0db03a672d.jpg", "hash": "thumbnail_Bartl_anja_17_12_21_2_0db03a672d", "mime": "image/jpeg", "name": "thumbnail_Bartl_anja_17_12_21_2.jpg", "path": null, "size": 4.96, "width": 104, "height": 156, "sizeInBytes": 4956}}	Bartl_anja_17_12_21_2_0db03a672d	.jpg	image/jpeg	269.67	/uploads/Bartl_anja_17_12_21_2_0db03a672d.jpg	\N	local	\N	/	2026-02-22 18:41:31.505	2026-02-22 18:41:31.505	2026-02-22 18:41:31.506	1	1	\N
20	osv9cgoe131ajkpzv2arvl7u	Anna-Sophia.jpg	\N	\N	\N	427	427	{"thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Anna_Sophia_817b1c3416.jpg", "hash": "thumbnail_Anna_Sophia_817b1c3416", "mime": "image/jpeg", "name": "thumbnail_Anna-Sophia.jpg", "path": null, "size": 5.2, "width": 156, "height": 156, "sizeInBytes": 5199}}	Anna_Sophia_817b1c3416	.jpg	image/jpeg	17.80	/uploads/Anna_Sophia_817b1c3416.jpg	\N	local	\N	/	2026-02-22 18:45:06.506	2026-02-22 18:45:06.506	2026-02-22 18:45:06.517	1	1	\N
21	cxir5z3qde99nrgyy2h2s8fk	Kati-Assmann-Walter-1152x1536.jpg	\N	\N	\N	1152	1536	{"large": {"ext": ".jpg", "url": "/uploads/large_Kati_Assmann_Walter_1152x1536_f4ff4de930.jpg", "hash": "large_Kati_Assmann_Walter_1152x1536_f4ff4de930", "mime": "image/jpeg", "name": "large_Kati-Assmann-Walter-1152x1536.jpg", "path": null, "size": 58.6, "width": 750, "height": 1000, "sizeInBytes": 58602}, "small": {"ext": ".jpg", "url": "/uploads/small_Kati_Assmann_Walter_1152x1536_f4ff4de930.jpg", "hash": "small_Kati_Assmann_Walter_1152x1536_f4ff4de930", "mime": "image/jpeg", "name": "small_Kati-Assmann-Walter-1152x1536.jpg", "path": null, "size": 18.63, "width": 375, "height": 500, "sizeInBytes": 18634}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Kati_Assmann_Walter_1152x1536_f4ff4de930.jpg", "hash": "medium_Kati_Assmann_Walter_1152x1536_f4ff4de930", "mime": "image/jpeg", "name": "medium_Kati-Assmann-Walter-1152x1536.jpg", "path": null, "size": 36.69, "width": 563, "height": 750, "sizeInBytes": 36692}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Kati_Assmann_Walter_1152x1536_f4ff4de930.jpg", "hash": "thumbnail_Kati_Assmann_Walter_1152x1536_f4ff4de930", "mime": "image/jpeg", "name": "thumbnail_Kati-Assmann-Walter-1152x1536.jpg", "path": null, "size": 3.29, "width": 117, "height": 156, "sizeInBytes": 3293}}	Kati_Assmann_Walter_1152x1536_f4ff4de930	.jpg	image/jpeg	112.82	/uploads/Kati_Assmann_Walter_1152x1536_f4ff4de930.jpg	\N	local	\N	/	2026-02-22 18:46:51.346	2026-02-22 18:46:51.346	2026-02-22 18:46:51.347	1	1	\N
22	km03goj1wnoe00vfq8ymw202	Kerstin-Aden.jpg	\N	\N	\N	1503	2048	{"large": {"ext": ".jpg", "url": "/uploads/large_Kerstin_Aden_71f708cbb7.jpg", "hash": "large_Kerstin_Aden_71f708cbb7", "mime": "image/jpeg", "name": "large_Kerstin-Aden.jpg", "path": null, "size": 78.63, "width": 734, "height": 1000, "sizeInBytes": 78632}, "small": {"ext": ".jpg", "url": "/uploads/small_Kerstin_Aden_71f708cbb7.jpg", "hash": "small_Kerstin_Aden_71f708cbb7", "mime": "image/jpeg", "name": "small_Kerstin-Aden.jpg", "path": null, "size": 28.9, "width": 367, "height": 500, "sizeInBytes": 28898}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Kerstin_Aden_71f708cbb7.jpg", "hash": "medium_Kerstin_Aden_71f708cbb7", "mime": "image/jpeg", "name": "medium_Kerstin-Aden.jpg", "path": null, "size": 52.7, "width": 550, "height": 750, "sizeInBytes": 52695}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Kerstin_Aden_71f708cbb7.jpg", "hash": "thumbnail_Kerstin_Aden_71f708cbb7", "mime": "image/jpeg", "name": "thumbnail_Kerstin-Aden.jpg", "path": null, "size": 4.39, "width": 114, "height": 156, "sizeInBytes": 4392}}	Kerstin_Aden_71f708cbb7	.jpg	image/jpeg	177.24	/uploads/Kerstin_Aden_71f708cbb7.jpg	\N	local	\N	/	2026-02-22 18:50:28.403	2026-02-22 18:50:28.403	2026-02-22 18:50:28.403	1	1	\N
24	tjvrrxzaa07ojt2ha78lpd2a	Regina.jpeg	\N	\N	\N	1401	1962	{"large": {"ext": ".jpeg", "url": "/uploads/large_Regina_8cd3898e6e.jpeg", "hash": "large_Regina_8cd3898e6e", "mime": "image/jpeg", "name": "large_Regina.jpeg", "path": null, "size": 176.25, "width": 714, "height": 1000, "sizeInBytes": 176251}, "small": {"ext": ".jpeg", "url": "/uploads/small_Regina_8cd3898e6e.jpeg", "hash": "small_Regina_8cd3898e6e", "mime": "image/jpeg", "name": "small_Regina.jpeg", "path": null, "size": 45.45, "width": 357, "height": 500, "sizeInBytes": 45450}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Regina_8cd3898e6e.jpeg", "hash": "medium_Regina_8cd3898e6e", "mime": "image/jpeg", "name": "medium_Regina.jpeg", "path": null, "size": 101.38, "width": 536, "height": 750, "sizeInBytes": 101376}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Regina_8cd3898e6e.jpeg", "hash": "thumbnail_Regina_8cd3898e6e", "mime": "image/jpeg", "name": "thumbnail_Regina.jpeg", "path": null, "size": 4.83, "width": 111, "height": 156, "sizeInBytes": 4826}}	Regina_8cd3898e6e	.jpeg	image/jpeg	625.64	/uploads/Regina_8cd3898e6e.jpeg	\N	local	\N	/	2026-02-22 18:53:34.132	2026-02-22 18:53:34.132	2026-02-22 18:53:34.132	1	1	\N
25	ff8vku14o9h06ptd0s25duju	Steffi Bellwon sw.jpg	\N	\N	\N	723	707	{"small": {"ext": ".jpg", "url": "/uploads/small_Steffi_Bellwon_sw_d64ff58de4.jpg", "hash": "small_Steffi_Bellwon_sw_d64ff58de4", "mime": "image/jpeg", "name": "small_Steffi Bellwon sw.jpg", "path": null, "size": 58, "width": 500, "height": 489, "sizeInBytes": 58004}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Steffi_Bellwon_sw_d64ff58de4.jpg", "hash": "thumbnail_Steffi_Bellwon_sw_d64ff58de4", "mime": "image/jpeg", "name": "thumbnail_Steffi Bellwon sw.jpg", "path": null, "size": 8.29, "width": 160, "height": 156, "sizeInBytes": 8287}}	Steffi_Bellwon_sw_d64ff58de4	.jpg	image/jpeg	107.75	/uploads/Steffi_Bellwon_sw_d64ff58de4.jpg	\N	local	\N	/	2026-02-22 18:55:21.749	2026-02-22 18:55:21.749	2026-02-22 18:55:21.75	1	1	\N
57	sfh15y14gn7cx41hi4te13zr	Marvin4.jpg	\N	\N	\N	1953	1500	{"large": {"ext": ".jpg", "url": "/uploads/large_Marvin4_18100bab38.jpg", "hash": "large_Marvin4_18100bab38", "mime": "image/jpeg", "name": "large_Marvin4.jpg", "path": null, "size": 59.46, "width": 1000, "height": 768, "sizeInBytes": 59456}, "small": {"ext": ".jpg", "url": "/uploads/small_Marvin4_18100bab38.jpg", "hash": "small_Marvin4_18100bab38", "mime": "image/jpeg", "name": "small_Marvin4.jpg", "path": null, "size": 16.79, "width": 500, "height": 384, "sizeInBytes": 16787}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Marvin4_18100bab38.jpg", "hash": "medium_Marvin4_18100bab38", "mime": "image/jpeg", "name": "medium_Marvin4.jpg", "path": null, "size": 33.88, "width": 750, "height": 576, "sizeInBytes": 33878}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Marvin4_18100bab38.jpg", "hash": "thumbnail_Marvin4_18100bab38", "mime": "image/jpeg", "name": "thumbnail_Marvin4.jpg", "path": null, "size": 4.15, "width": 204, "height": 156, "sizeInBytes": 4154}}	Marvin4_18100bab38	.jpg	image/jpeg	243.50	/uploads/Marvin4_18100bab38.jpg	\N	local	\N	/	2026-03-15 12:22:53.302	2026-03-15 12:22:53.302	2026-03-15 12:22:53.303	1	1	\N
26	qx4dlz4ylgl9a1recrm5f6hv	Hanno Nörenberg.jpg	\N	\N	\N	1440	1440	{"large": {"ext": ".jpg", "url": "/uploads/large_Hanno_Noerenberg_e0ba8a07b1.jpg", "hash": "large_Hanno_Noerenberg_e0ba8a07b1", "mime": "image/jpeg", "name": "large_Hanno Nörenberg.jpg", "path": null, "size": 75.39, "width": 1000, "height": 1000, "sizeInBytes": 75385}, "small": {"ext": ".jpg", "url": "/uploads/small_Hanno_Noerenberg_e0ba8a07b1.jpg", "hash": "small_Hanno_Noerenberg_e0ba8a07b1", "mime": "image/jpeg", "name": "small_Hanno Nörenberg.jpg", "path": null, "size": 26.65, "width": 500, "height": 500, "sizeInBytes": 26649}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Hanno_Noerenberg_e0ba8a07b1.jpg", "hash": "medium_Hanno_Noerenberg_e0ba8a07b1", "mime": "image/jpeg", "name": "medium_Hanno Nörenberg.jpg", "path": null, "size": 48.76, "width": 750, "height": 750, "sizeInBytes": 48755}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Hanno_Noerenberg_e0ba8a07b1.jpg", "hash": "thumbnail_Hanno_Noerenberg_e0ba8a07b1", "mime": "image/jpeg", "name": "thumbnail_Hanno Nörenberg.jpg", "path": null, "size": 4.62, "width": 156, "height": 156, "sizeInBytes": 4619}}	Hanno_Noerenberg_e0ba8a07b1	.jpg	image/jpeg	98.43	/uploads/Hanno_Noerenberg_e0ba8a07b1.jpg	\N	local	\N	/	2026-02-22 18:59:19.876	2026-02-22 18:59:19.876	2026-02-22 18:59:19.878	1	1	\N
27	os5s3vqi3072lka0z7swmfxc	2025_08_23-15_20_28-6083-1365x2048.jpg	\N	\N	\N	1365	2048	{"large": {"ext": ".jpg", "url": "/uploads/large_2025_08_23_15_20_28_6083_1365x2048_7284f15c65.jpg", "hash": "large_2025_08_23_15_20_28_6083_1365x2048_7284f15c65", "mime": "image/jpeg", "name": "large_2025_08_23-15_20_28-6083-1365x2048.jpg", "path": null, "size": 63.29, "width": 667, "height": 1000, "sizeInBytes": 63293}, "small": {"ext": ".jpg", "url": "/uploads/small_2025_08_23_15_20_28_6083_1365x2048_7284f15c65.jpg", "hash": "small_2025_08_23_15_20_28_6083_1365x2048_7284f15c65", "mime": "image/jpeg", "name": "small_2025_08_23-15_20_28-6083-1365x2048.jpg", "path": null, "size": 19, "width": 333, "height": 500, "sizeInBytes": 19003}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2025_08_23_15_20_28_6083_1365x2048_7284f15c65.jpg", "hash": "medium_2025_08_23_15_20_28_6083_1365x2048_7284f15c65", "mime": "image/jpeg", "name": "medium_2025_08_23-15_20_28-6083-1365x2048.jpg", "path": null, "size": 37.25, "width": 500, "height": 750, "sizeInBytes": 37252}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2025_08_23_15_20_28_6083_1365x2048_7284f15c65.jpg", "hash": "thumbnail_2025_08_23_15_20_28_6083_1365x2048_7284f15c65", "mime": "image/jpeg", "name": "thumbnail_2025_08_23-15_20_28-6083-1365x2048.jpg", "path": null, "size": 3.46, "width": 104, "height": 156, "sizeInBytes": 3461}}	2025_08_23_15_20_28_6083_1365x2048_7284f15c65	.jpg	image/jpeg	277.28	/uploads/2025_08_23_15_20_28_6083_1365x2048_7284f15c65.jpg	\N	local	\N	/	2026-02-22 19:02:16.84	2026-02-22 19:02:16.84	2026-02-22 19:02:16.841	1	1	\N
28	uyvn77mhlueg50azraehyjtv	Wiebke Steinbeck2.jpg	\N	\N	\N	2000	2000	{"large": {"ext": ".jpg", "url": "/uploads/large_Wiebke_Steinbeck2_aae032ad20.jpg", "hash": "large_Wiebke_Steinbeck2_aae032ad20", "mime": "image/jpeg", "name": "large_Wiebke Steinbeck2.jpg", "path": null, "size": 174.23, "width": 1000, "height": 1000, "sizeInBytes": 174227}, "small": {"ext": ".jpg", "url": "/uploads/small_Wiebke_Steinbeck2_aae032ad20.jpg", "hash": "small_Wiebke_Steinbeck2_aae032ad20", "mime": "image/jpeg", "name": "small_Wiebke Steinbeck2.jpg", "path": null, "size": 60.53, "width": 500, "height": 500, "sizeInBytes": 60532}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Wiebke_Steinbeck2_aae032ad20.jpg", "hash": "medium_Wiebke_Steinbeck2_aae032ad20", "mime": "image/jpeg", "name": "medium_Wiebke Steinbeck2.jpg", "path": null, "size": 113.35, "width": 750, "height": 750, "sizeInBytes": 113353}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Wiebke_Steinbeck2_aae032ad20.jpg", "hash": "thumbnail_Wiebke_Steinbeck2_aae032ad20", "mime": "image/jpeg", "name": "thumbnail_Wiebke Steinbeck2.jpg", "path": null, "size": 8.81, "width": 156, "height": 156, "sizeInBytes": 8809}}	Wiebke_Steinbeck2_aae032ad20	.jpg	image/jpeg	482.31	/uploads/Wiebke_Steinbeck2_aae032ad20.jpg	\N	local	\N	/	2026-02-22 19:05:06.425	2026-02-22 19:05:06.425	2026-02-22 19:05:06.427	1	1	\N
29	tp7kg2ycaid4f7utmtcd7sfm	Alexandra Keßow-Gosch2.jpg	\N	\N	\N	1554	1554	{"large": {"ext": ".jpg", "url": "/uploads/large_Alexandra_Kessow_Gosch2_43d0187a00.jpg", "hash": "large_Alexandra_Kessow_Gosch2_43d0187a00", "mime": "image/jpeg", "name": "large_Alexandra Keßow-Gosch2.jpg", "path": null, "size": 74.99, "width": 1000, "height": 1000, "sizeInBytes": 74989}, "small": {"ext": ".jpg", "url": "/uploads/small_Alexandra_Kessow_Gosch2_43d0187a00.jpg", "hash": "small_Alexandra_Kessow_Gosch2_43d0187a00", "mime": "image/jpeg", "name": "small_Alexandra Keßow-Gosch2.jpg", "path": null, "size": 26.72, "width": 500, "height": 500, "sizeInBytes": 26722}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Alexandra_Kessow_Gosch2_43d0187a00.jpg", "hash": "medium_Alexandra_Kessow_Gosch2_43d0187a00", "mime": "image/jpeg", "name": "medium_Alexandra Keßow-Gosch2.jpg", "path": null, "size": 48.56, "width": 750, "height": 750, "sizeInBytes": 48562}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Alexandra_Kessow_Gosch2_43d0187a00.jpg", "hash": "thumbnail_Alexandra_Kessow_Gosch2_43d0187a00", "mime": "image/jpeg", "name": "thumbnail_Alexandra Keßow-Gosch2.jpg", "path": null, "size": 4.97, "width": 156, "height": 156, "sizeInBytes": 4975}}	Alexandra_Kessow_Gosch2_43d0187a00	.jpg	image/jpeg	152.11	/uploads/Alexandra_Kessow_Gosch2_43d0187a00.jpg	\N	local	\N	/	2026-02-22 19:08:40.062	2026-02-22 19:08:40.062	2026-02-22 19:08:40.063	1	1	\N
30	knefdexyjv3ecw354vvxijol	Nadine-van-der-Zwaag-864x1536.jpg	\N	\N	\N	864	1536	{"large": {"ext": ".jpg", "url": "/uploads/large_Nadine_van_der_Zwaag_864x1536_696c67ea07.jpg", "hash": "large_Nadine_van_der_Zwaag_864x1536_696c67ea07", "mime": "image/jpeg", "name": "large_Nadine-van-der-Zwaag-864x1536.jpg", "path": null, "size": 110.81, "width": 563, "height": 1000, "sizeInBytes": 110809}, "small": {"ext": ".jpg", "url": "/uploads/small_Nadine_van_der_Zwaag_864x1536_696c67ea07.jpg", "hash": "small_Nadine_van_der_Zwaag_864x1536_696c67ea07", "mime": "image/jpeg", "name": "small_Nadine-van-der-Zwaag-864x1536.jpg", "path": null, "size": 30.13, "width": 281, "height": 500, "sizeInBytes": 30125}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Nadine_van_der_Zwaag_864x1536_696c67ea07.jpg", "hash": "medium_Nadine_van_der_Zwaag_864x1536_696c67ea07", "mime": "image/jpeg", "name": "medium_Nadine-van-der-Zwaag-864x1536.jpg", "path": null, "size": 65.61, "width": 422, "height": 750, "sizeInBytes": 65615}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Nadine_van_der_Zwaag_864x1536_696c67ea07.jpg", "hash": "thumbnail_Nadine_van_der_Zwaag_864x1536_696c67ea07", "mime": "image/jpeg", "name": "thumbnail_Nadine-van-der-Zwaag-864x1536.jpg", "path": null, "size": 3.37, "width": 88, "height": 156, "sizeInBytes": 3368}}	Nadine_van_der_Zwaag_864x1536_696c67ea07	.jpg	image/jpeg	219.89	/uploads/Nadine_van_der_Zwaag_864x1536_696c67ea07.jpg	\N	local	\N	/	2026-02-22 19:10:52.55	2026-02-22 19:10:52.55	2026-02-22 19:10:52.551	1	1	\N
31	jpn9hukffsr7jhlc7fus9jxn	Stuhl Yoga.png	\N	\N	\N	916	1024	{"large": {"ext": ".png", "url": "/uploads/large_Stuhl_Yoga_9f791c3b41.png", "hash": "large_Stuhl_Yoga_9f791c3b41", "mime": "image/png", "name": "large_Stuhl Yoga.png", "path": null, "size": 1079.43, "width": 895, "height": 1000, "sizeInBytes": 1079432}, "small": {"ext": ".png", "url": "/uploads/small_Stuhl_Yoga_9f791c3b41.png", "hash": "small_Stuhl_Yoga_9f791c3b41", "mime": "image/png", "name": "small_Stuhl Yoga.png", "path": null, "size": 304.89, "width": 447, "height": 500, "sizeInBytes": 304892}, "medium": {"ext": ".png", "url": "/uploads/medium_Stuhl_Yoga_9f791c3b41.png", "hash": "medium_Stuhl_Yoga_9f791c3b41", "mime": "image/png", "name": "medium_Stuhl Yoga.png", "path": null, "size": 665.66, "width": 671, "height": 750, "sizeInBytes": 665656}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Stuhl_Yoga_9f791c3b41.png", "hash": "thumbnail_Stuhl_Yoga_9f791c3b41", "mime": "image/png", "name": "thumbnail_Stuhl Yoga.png", "path": null, "size": 39.74, "width": 140, "height": 156, "sizeInBytes": 39739}}	Stuhl_Yoga_9f791c3b41	.png	image/png	234.16	/uploads/Stuhl_Yoga_9f791c3b41.png	\N	local	\N	/	2026-02-25 09:44:39.747	2026-02-25 09:44:39.747	2026-02-25 09:44:39.748	1	1	\N
33	e32w8qgae2ge8kiqc955bq5s	IMG-20260225-WA0000.jpg	\N	\N	\N	1536	2048	{"large": {"ext": ".jpg", "url": "/uploads/large_IMG_20260225_WA_0000_23b5e9f328.jpg", "hash": "large_IMG_20260225_WA_0000_23b5e9f328", "mime": "image/jpeg", "name": "large_IMG-20260225-WA0000.jpg", "path": null, "size": 61.9, "width": 750, "height": 1000, "sizeInBytes": 61904}, "small": {"ext": ".jpg", "url": "/uploads/small_IMG_20260225_WA_0000_23b5e9f328.jpg", "hash": "small_IMG_20260225_WA_0000_23b5e9f328", "mime": "image/jpeg", "name": "small_IMG-20260225-WA0000.jpg", "path": null, "size": 17.7, "width": 375, "height": 500, "sizeInBytes": 17701}, "medium": {"ext": ".jpg", "url": "/uploads/medium_IMG_20260225_WA_0000_23b5e9f328.jpg", "hash": "medium_IMG_20260225_WA_0000_23b5e9f328", "mime": "image/jpeg", "name": "medium_IMG-20260225-WA0000.jpg", "path": null, "size": 36.21, "width": 563, "height": 750, "sizeInBytes": 36210}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_IMG_20260225_WA_0000_23b5e9f328.jpg", "hash": "thumbnail_IMG_20260225_WA_0000_23b5e9f328", "mime": "image/jpeg", "name": "thumbnail_IMG-20260225-WA0000.jpg", "path": null, "size": 3.03, "width": 117, "height": 156, "sizeInBytes": 3032}}	IMG_20260225_WA_0000_23b5e9f328	.jpg	image/jpeg	208.65	/uploads/IMG_20260225_WA_0000_23b5e9f328.jpg	\N	local	\N	/	2026-02-28 16:06:27.975	2026-02-28 16:06:27.975	2026-02-28 16:06:27.976	1	1	\N
34	hh8kzuqe3tewfcp4szw5eizf	Zeynap Mike.jpg	\N	\N	\N	1126	2000	{"large": {"ext": ".jpg", "url": "/uploads/large_Zeynap_Mike_adc5e8cb59.jpg", "hash": "large_Zeynap_Mike_adc5e8cb59", "mime": "image/jpeg", "name": "large_Zeynap Mike.jpg", "path": null, "size": 60.13, "width": 563, "height": 1000, "sizeInBytes": 60131}, "small": {"ext": ".jpg", "url": "/uploads/small_Zeynap_Mike_adc5e8cb59.jpg", "hash": "small_Zeynap_Mike_adc5e8cb59", "mime": "image/jpeg", "name": "small_Zeynap Mike.jpg", "path": null, "size": 16.54, "width": 282, "height": 500, "sizeInBytes": 16541}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Zeynap_Mike_adc5e8cb59.jpg", "hash": "medium_Zeynap_Mike_adc5e8cb59", "mime": "image/jpeg", "name": "medium_Zeynap Mike.jpg", "path": null, "size": 34.45, "width": 422, "height": 750, "sizeInBytes": 34454}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Zeynap_Mike_adc5e8cb59.jpg", "hash": "thumbnail_Zeynap_Mike_adc5e8cb59", "mime": "image/jpeg", "name": "thumbnail_Zeynap Mike.jpg", "path": null, "size": 2.57, "width": 87, "height": 156, "sizeInBytes": 2565}}	Zeynap_Mike_adc5e8cb59	.jpg	image/jpeg	177.23	/uploads/Zeynap_Mike_adc5e8cb59.jpg	\N	local	\N	/	2026-02-28 16:16:45.891	2026-02-28 16:16:45.891	2026-02-28 16:16:45.892	1	1	\N
35	zqurvhye3yf4dvg11j17hu1h	2025_08_23-15_34_38-6090.jpg	\N	\N	\N	3840	2560	{"large": {"ext": ".jpg", "url": "/uploads/large_2025_08_23_15_34_38_6090_88506cf519.jpg", "hash": "large_2025_08_23_15_34_38_6090_88506cf519", "mime": "image/jpeg", "name": "large_2025_08_23-15_34_38-6090.jpg", "path": null, "size": 73.71, "width": 1000, "height": 667, "sizeInBytes": 73711}, "small": {"ext": ".jpg", "url": "/uploads/small_2025_08_23_15_34_38_6090_88506cf519.jpg", "hash": "small_2025_08_23_15_34_38_6090_88506cf519", "mime": "image/jpeg", "name": "small_2025_08_23-15_34_38-6090.jpg", "path": null, "size": 24.06, "width": 500, "height": 333, "sizeInBytes": 24059}, "medium": {"ext": ".jpg", "url": "/uploads/medium_2025_08_23_15_34_38_6090_88506cf519.jpg", "hash": "medium_2025_08_23_15_34_38_6090_88506cf519", "mime": "image/jpeg", "name": "medium_2025_08_23-15_34_38-6090.jpg", "path": null, "size": 44.96, "width": 750, "height": 500, "sizeInBytes": 44957}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_2025_08_23_15_34_38_6090_88506cf519.jpg", "hash": "thumbnail_2025_08_23_15_34_38_6090_88506cf519", "mime": "image/jpeg", "name": "thumbnail_2025_08_23-15_34_38-6090.jpg", "path": null, "size": 7.71, "width": 234, "height": 156, "sizeInBytes": 7710}}	2025_08_23_15_34_38_6090_88506cf519	.jpg	image/jpeg	1374.24	/uploads/2025_08_23_15_34_38_6090_88506cf519.jpg	\N	local	\N	/	2026-02-28 16:33:02.205	2026-02-28 16:33:02.205	2026-02-28 16:33:02.206	1	1	\N
36	ur15dc3v7zvvtj6ay6ip6ze3	Lena Delfs3.jpeg	\N	\N	\N	1273	1304	{"large": {"ext": ".jpeg", "url": "/uploads/large_Lena_Delfs3_25e267cc2d.jpeg", "hash": "large_Lena_Delfs3_25e267cc2d", "mime": "image/jpeg", "name": "large_Lena Delfs3.jpeg", "path": null, "size": 107.85, "width": 976, "height": 1000, "sizeInBytes": 107849}, "small": {"ext": ".jpeg", "url": "/uploads/small_Lena_Delfs3_25e267cc2d.jpeg", "hash": "small_Lena_Delfs3_25e267cc2d", "mime": "image/jpeg", "name": "small_Lena Delfs3.jpeg", "path": null, "size": 43.33, "width": 488, "height": 500, "sizeInBytes": 43334}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Lena_Delfs3_25e267cc2d.jpeg", "hash": "medium_Lena_Delfs3_25e267cc2d", "mime": "image/jpeg", "name": "medium_Lena Delfs3.jpeg", "path": null, "size": 73.41, "width": 732, "height": 750, "sizeInBytes": 73409}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Lena_Delfs3_25e267cc2d.jpeg", "hash": "thumbnail_Lena_Delfs3_25e267cc2d", "mime": "image/jpeg", "name": "thumbnail_Lena Delfs3.jpeg", "path": null, "size": 7.86, "width": 152, "height": 156, "sizeInBytes": 7856}}	Lena_Delfs3_25e267cc2d	.jpeg	image/jpeg	145.23	/uploads/Lena_Delfs3_25e267cc2d.jpeg	\N	local	\N	/	2026-02-28 16:50:55.628	2026-02-28 16:50:55.628	2026-02-28 16:50:55.629	1	1	\N
37	gwrk1ttyh4h020llp6wqbngf	Jessika Kielmann 2.jpg	\N	\N	\N	1066	1599	{"large": {"ext": ".jpg", "url": "/uploads/large_Jessika_Kielmann_2_a86efb7e95.jpg", "hash": "large_Jessika_Kielmann_2_a86efb7e95", "mime": "image/jpeg", "name": "large_Jessika Kielmann 2.jpg", "path": null, "size": 52.87, "width": 667, "height": 1000, "sizeInBytes": 52866}, "small": {"ext": ".jpg", "url": "/uploads/small_Jessika_Kielmann_2_a86efb7e95.jpg", "hash": "small_Jessika_Kielmann_2_a86efb7e95", "mime": "image/jpeg", "name": "small_Jessika Kielmann 2.jpg", "path": null, "size": 18.09, "width": 334, "height": 500, "sizeInBytes": 18093}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Jessika_Kielmann_2_a86efb7e95.jpg", "hash": "medium_Jessika_Kielmann_2_a86efb7e95", "mime": "image/jpeg", "name": "medium_Jessika Kielmann 2.jpg", "path": null, "size": 34.13, "width": 500, "height": 750, "sizeInBytes": 34128}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Jessika_Kielmann_2_a86efb7e95.jpg", "hash": "thumbnail_Jessika_Kielmann_2_a86efb7e95", "mime": "image/jpeg", "name": "thumbnail_Jessika Kielmann 2.jpg", "path": null, "size": 3.17, "width": 104, "height": 156, "sizeInBytes": 3169}}	Jessika_Kielmann_2_a86efb7e95	.jpg	image/jpeg	93.64	/uploads/Jessika_Kielmann_2_a86efb7e95.jpg	\N	local	\N	/	2026-02-28 17:17:30.962	2026-02-28 17:17:30.962	2026-02-28 17:17:30.963	1	1	\N
38	v0o0v5vibvagddj2jrlofsfw	20240428_131956-02.jpg	\N	\N	\N	1102	1343	{"large": {"ext": ".jpg", "url": "/uploads/large_20240428_131956_02_f2c7f82b99.jpg", "hash": "large_20240428_131956_02_f2c7f82b99", "mime": "image/jpeg", "name": "large_20240428_131956-02.jpg", "path": null, "size": 122.16, "width": 821, "height": 1000, "sizeInBytes": 122156}, "small": {"ext": ".jpg", "url": "/uploads/small_20240428_131956_02_f2c7f82b99.jpg", "hash": "small_20240428_131956_02_f2c7f82b99", "mime": "image/jpeg", "name": "small_20240428_131956-02.jpg", "path": null, "size": 36.49, "width": 410, "height": 500, "sizeInBytes": 36488}, "medium": {"ext": ".jpg", "url": "/uploads/medium_20240428_131956_02_f2c7f82b99.jpg", "hash": "medium_20240428_131956_02_f2c7f82b99", "mime": "image/jpeg", "name": "medium_20240428_131956-02.jpg", "path": null, "size": 74.92, "width": 615, "height": 750, "sizeInBytes": 74923}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_20240428_131956_02_f2c7f82b99.jpg", "hash": "thumbnail_20240428_131956_02_f2c7f82b99", "mime": "image/jpeg", "name": "thumbnail_20240428_131956-02.jpg", "path": null, "size": 4.18, "width": 128, "height": 156, "sizeInBytes": 4176}}	20240428_131956_02_f2c7f82b99	.jpg	image/jpeg	196.39	/uploads/20240428_131956_02_f2c7f82b99.jpg	\N	local	\N	/	2026-02-28 17:21:27.482	2026-02-28 17:21:27.482	2026-02-28 17:21:27.483	1	1	\N
39	v33xayyzplqunq9sbhvpfubj	Caroline Scholz.jpg	\N	\N	\N	3543	3543	{"large": {"ext": ".jpg", "url": "/uploads/large_Caroline_Scholz_65dfc031d8.jpg", "hash": "large_Caroline_Scholz_65dfc031d8", "mime": "image/jpeg", "name": "large_Caroline Scholz.jpg", "path": null, "size": 92.88, "width": 1000, "height": 1000, "sizeInBytes": 92882}, "small": {"ext": ".jpg", "url": "/uploads/small_Caroline_Scholz_65dfc031d8.jpg", "hash": "small_Caroline_Scholz_65dfc031d8", "mime": "image/jpeg", "name": "small_Caroline Scholz.jpg", "path": null, "size": 26.14, "width": 500, "height": 500, "sizeInBytes": 26144}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Caroline_Scholz_65dfc031d8.jpg", "hash": "medium_Caroline_Scholz_65dfc031d8", "mime": "image/jpeg", "name": "medium_Caroline Scholz.jpg", "path": null, "size": 53.99, "width": 750, "height": 750, "sizeInBytes": 53989}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Caroline_Scholz_65dfc031d8.jpg", "hash": "thumbnail_Caroline_Scholz_65dfc031d8", "mime": "image/jpeg", "name": "thumbnail_Caroline Scholz.jpg", "path": null, "size": 4.11, "width": 156, "height": 156, "sizeInBytes": 4111}}	Caroline_Scholz_65dfc031d8	.jpg	image/jpeg	1164.38	/uploads/Caroline_Scholz_65dfc031d8.jpg	\N	local	\N	/	2026-02-28 17:33:14.936	2026-02-28 17:33:14.936	2026-02-28 17:33:14.937	1	1	\N
40	qy2hkbsj16ugp4dnvmroxn67	Andrea Riebau.jpeg	\N	\N	\N	631	757	{"small": {"ext": ".jpeg", "url": "/uploads/small_Andrea_Riebau_f4d03466db.jpeg", "hash": "small_Andrea_Riebau_f4d03466db", "mime": "image/jpeg", "name": "small_Andrea Riebau.jpeg", "path": null, "size": 26.29, "width": 417, "height": 500, "sizeInBytes": 26285}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Andrea_Riebau_f4d03466db.jpeg", "hash": "medium_Andrea_Riebau_f4d03466db", "mime": "image/jpeg", "name": "medium_Andrea Riebau.jpeg", "path": null, "size": 48.2, "width": 625, "height": 750, "sizeInBytes": 48199}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Andrea_Riebau_f4d03466db.jpeg", "hash": "thumbnail_Andrea_Riebau_f4d03466db", "mime": "image/jpeg", "name": "thumbnail_Andrea Riebau.jpeg", "path": null, "size": 4.72, "width": 130, "height": 156, "sizeInBytes": 4716}}	Andrea_Riebau_f4d03466db	.jpeg	image/jpeg	48.68	/uploads/Andrea_Riebau_f4d03466db.jpeg	\N	local	\N	/	2026-03-01 15:18:59.983	2026-03-01 15:18:59.983	2026-03-01 15:18:59.985	1	1	\N
41	b5shtcp2nrvacbpuog7e9htb	Melvin Aichlseder.jpg	\N	\N	\N	678	1024	{"large": {"ext": ".jpg", "url": "/uploads/large_Melvin_Aichlseder_d81effd749.jpg", "hash": "large_Melvin_Aichlseder_d81effd749", "mime": "image/jpeg", "name": "large_Melvin Aichlseder.jpg", "path": null, "size": 48.1, "width": 662, "height": 1000, "sizeInBytes": 48102}, "small": {"ext": ".jpg", "url": "/uploads/small_Melvin_Aichlseder_d81effd749.jpg", "hash": "small_Melvin_Aichlseder_d81effd749", "mime": "image/jpeg", "name": "small_Melvin Aichlseder.jpg", "path": null, "size": 16.42, "width": 331, "height": 500, "sizeInBytes": 16422}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Melvin_Aichlseder_d81effd749.jpg", "hash": "medium_Melvin_Aichlseder_d81effd749", "mime": "image/jpeg", "name": "medium_Melvin Aichlseder.jpg", "path": null, "size": 31.1, "width": 497, "height": 750, "sizeInBytes": 31095}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Melvin_Aichlseder_d81effd749.jpg", "hash": "thumbnail_Melvin_Aichlseder_d81effd749", "mime": "image/jpeg", "name": "thumbnail_Melvin Aichlseder.jpg", "path": null, "size": 2.81, "width": 103, "height": 156, "sizeInBytes": 2806}}	Melvin_Aichlseder_d81effd749	.jpg	image/jpeg	46.57	/uploads/Melvin_Aichlseder_d81effd749.jpg	\N	local	\N	/	2026-03-01 16:13:54.147	2026-03-01 16:13:54.147	2026-03-01 16:13:54.148	1	1	\N
42	ykqic7gjmg8uuimx1g0426ux	kettlebells-1677217.jpg	\N	\N	\N	3456	2304	{"large": {"ext": ".jpg", "url": "/uploads/large_kettlebells_1677217_8b0813a19f.jpg", "hash": "large_kettlebells_1677217_8b0813a19f", "mime": "image/jpeg", "name": "large_kettlebells-1677217.jpg", "path": null, "size": 52.76, "width": 1000, "height": 667, "sizeInBytes": 52759}, "small": {"ext": ".jpg", "url": "/uploads/small_kettlebells_1677217_8b0813a19f.jpg", "hash": "small_kettlebells_1677217_8b0813a19f", "mime": "image/jpeg", "name": "small_kettlebells-1677217.jpg", "path": null, "size": 18.04, "width": 500, "height": 333, "sizeInBytes": 18037}, "medium": {"ext": ".jpg", "url": "/uploads/medium_kettlebells_1677217_8b0813a19f.jpg", "hash": "medium_kettlebells_1677217_8b0813a19f", "mime": "image/jpeg", "name": "medium_kettlebells-1677217.jpg", "path": null, "size": 33.14, "width": 750, "height": 500, "sizeInBytes": 33136}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_kettlebells_1677217_8b0813a19f.jpg", "hash": "thumbnail_kettlebells_1677217_8b0813a19f", "mime": "image/jpeg", "name": "thumbnail_kettlebells-1677217.jpg", "path": null, "size": 6.45, "width": 234, "height": 156, "sizeInBytes": 6450}}	kettlebells_1677217_8b0813a19f	.jpg	image/jpeg	546.49	/uploads/kettlebells_1677217_8b0813a19f.jpg	\N	local	\N	/	2026-03-01 16:16:12.295	2026-03-01 16:16:12.295	2026-03-01 16:16:12.295	1	1	\N
43	g0pmfhiwlehvtwt3ng197f19	kettlebells-1677217.jpg	\N	\N	\N	3456	2304	{"large": {"ext": ".jpg", "url": "/uploads/large_kettlebells_1677217_f36904242b.jpg", "hash": "large_kettlebells_1677217_f36904242b", "mime": "image/jpeg", "name": "large_kettlebells-1677217.jpg", "path": null, "size": 52.76, "width": 1000, "height": 667, "sizeInBytes": 52759}, "small": {"ext": ".jpg", "url": "/uploads/small_kettlebells_1677217_f36904242b.jpg", "hash": "small_kettlebells_1677217_f36904242b", "mime": "image/jpeg", "name": "small_kettlebells-1677217.jpg", "path": null, "size": 18.04, "width": 500, "height": 333, "sizeInBytes": 18037}, "medium": {"ext": ".jpg", "url": "/uploads/medium_kettlebells_1677217_f36904242b.jpg", "hash": "medium_kettlebells_1677217_f36904242b", "mime": "image/jpeg", "name": "medium_kettlebells-1677217.jpg", "path": null, "size": 33.14, "width": 750, "height": 500, "sizeInBytes": 33136}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_kettlebells_1677217_f36904242b.jpg", "hash": "thumbnail_kettlebells_1677217_f36904242b", "mime": "image/jpeg", "name": "thumbnail_kettlebells-1677217.jpg", "path": null, "size": 6.45, "width": 234, "height": 156, "sizeInBytes": 6450}}	kettlebells_1677217_f36904242b	.jpg	image/jpeg	546.49	/uploads/kettlebells_1677217_f36904242b.jpg	\N	local	\N	/	2026-03-01 16:19:55.649	2026-03-01 16:19:55.649	2026-03-01 16:19:55.65	1	1	\N
44	xdocp8v7e2efvjee5kku0gpv	Elena Jost.jpeg	\N	\N	\N	1365	2048	{"large": {"ext": ".jpeg", "url": "/uploads/large_Elena_Jost_ad42fa0d98.jpeg", "hash": "large_Elena_Jost_ad42fa0d98", "mime": "image/jpeg", "name": "large_Elena Jost.jpeg", "path": null, "size": 67.5, "width": 667, "height": 1000, "sizeInBytes": 67501}, "small": {"ext": ".jpeg", "url": "/uploads/small_Elena_Jost_ad42fa0d98.jpeg", "hash": "small_Elena_Jost_ad42fa0d98", "mime": "image/jpeg", "name": "small_Elena Jost.jpeg", "path": null, "size": 22.07, "width": 333, "height": 500, "sizeInBytes": 22068}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Elena_Jost_ad42fa0d98.jpeg", "hash": "medium_Elena_Jost_ad42fa0d98", "mime": "image/jpeg", "name": "medium_Elena Jost.jpeg", "path": null, "size": 42.3, "width": 500, "height": 750, "sizeInBytes": 42300}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Elena_Jost_ad42fa0d98.jpeg", "hash": "thumbnail_Elena_Jost_ad42fa0d98", "mime": "image/jpeg", "name": "thumbnail_Elena Jost.jpeg", "path": null, "size": 4.17, "width": 104, "height": 156, "sizeInBytes": 4170}}	Elena_Jost_ad42fa0d98	.jpeg	image/jpeg	197.68	/uploads/Elena_Jost_ad42fa0d98.jpeg	\N	local	\N	/	2026-03-04 20:03:55.752	2026-03-04 20:03:55.752	2026-03-04 20:03:55.753	1	1	\N
46	fkqfgrdwx1bw453djxycq2nu	Lena Delfs3.jpeg	\N	\N	\N	1273	1304	{"large": {"ext": ".jpeg", "url": "/uploads/large_Lena_Delfs3_ca608ceeeb.jpeg", "hash": "large_Lena_Delfs3_ca608ceeeb", "mime": "image/jpeg", "name": "large_Lena Delfs3.jpeg", "path": null, "size": 107.85, "width": 976, "height": 1000, "sizeInBytes": 107849}, "small": {"ext": ".jpeg", "url": "/uploads/small_Lena_Delfs3_ca608ceeeb.jpeg", "hash": "small_Lena_Delfs3_ca608ceeeb", "mime": "image/jpeg", "name": "small_Lena Delfs3.jpeg", "path": null, "size": 43.33, "width": 488, "height": 500, "sizeInBytes": 43334}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Lena_Delfs3_ca608ceeeb.jpeg", "hash": "medium_Lena_Delfs3_ca608ceeeb", "mime": "image/jpeg", "name": "medium_Lena Delfs3.jpeg", "path": null, "size": 73.41, "width": 732, "height": 750, "sizeInBytes": 73409}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Lena_Delfs3_ca608ceeeb.jpeg", "hash": "thumbnail_Lena_Delfs3_ca608ceeeb", "mime": "image/jpeg", "name": "thumbnail_Lena Delfs3.jpeg", "path": null, "size": 7.86, "width": 152, "height": 156, "sizeInBytes": 7856}}	Lena_Delfs3_ca608ceeeb	.jpeg	image/jpeg	145.23	/uploads/Lena_Delfs3_ca608ceeeb.jpeg	\N	local	\N	/	2026-03-04 20:50:42.709	2026-03-04 20:50:42.709	2026-03-04 20:50:42.71	1	1	\N
48	ros196y5ns70rrkt54nib8e1	Yasemin Kocak.jpeg	\N	\N	\N	1290	1132	{"large": {"ext": ".jpeg", "url": "/uploads/large_Yasemin_Kocak_d80682dc06.jpeg", "hash": "large_Yasemin_Kocak_d80682dc06", "mime": "image/jpeg", "name": "large_Yasemin Kocak.jpeg", "path": null, "size": 55.93, "width": 1000, "height": 878, "sizeInBytes": 55930}, "small": {"ext": ".jpeg", "url": "/uploads/small_Yasemin_Kocak_d80682dc06.jpeg", "hash": "small_Yasemin_Kocak_d80682dc06", "mime": "image/jpeg", "name": "small_Yasemin Kocak.jpeg", "path": null, "size": 19.01, "width": 500, "height": 439, "sizeInBytes": 19009}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Yasemin_Kocak_d80682dc06.jpeg", "hash": "medium_Yasemin_Kocak_d80682dc06", "mime": "image/jpeg", "name": "medium_Yasemin Kocak.jpeg", "path": null, "size": 35.82, "width": 750, "height": 658, "sizeInBytes": 35818}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Yasemin_Kocak_d80682dc06.jpeg", "hash": "thumbnail_Yasemin_Kocak_d80682dc06", "mime": "image/jpeg", "name": "thumbnail_Yasemin Kocak.jpeg", "path": null, "size": 4.22, "width": 177, "height": 156, "sizeInBytes": 4223}}	Yasemin_Kocak_d80682dc06	.jpeg	image/jpeg	81.61	/uploads/Yasemin_Kocak_d80682dc06.jpeg	\N	local	\N	/	2026-03-05 10:34:28.376	2026-03-05 10:34:28.376	2026-03-05 10:34:28.377	1	1	\N
49	g47t9d59g7b0s9i21sgom8e9	Yasemin Kocak - Heilende Herzen.jpeg	\N	\N	\N	1290	1248	{"large": {"ext": ".jpeg", "url": "/uploads/large_Yasemin_Kocak_Heilende_Herzen_08b0e711b3.jpeg", "hash": "large_Yasemin_Kocak_Heilende_Herzen_08b0e711b3", "mime": "image/jpeg", "name": "large_Yasemin Kocak - Heilende Herzen.jpeg", "path": null, "size": 54.01, "width": 1000, "height": 967, "sizeInBytes": 54011}, "small": {"ext": ".jpeg", "url": "/uploads/small_Yasemin_Kocak_Heilende_Herzen_08b0e711b3.jpeg", "hash": "small_Yasemin_Kocak_Heilende_Herzen_08b0e711b3", "mime": "image/jpeg", "name": "small_Yasemin Kocak - Heilende Herzen.jpeg", "path": null, "size": 21.69, "width": 500, "height": 484, "sizeInBytes": 21687}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Yasemin_Kocak_Heilende_Herzen_08b0e711b3.jpeg", "hash": "medium_Yasemin_Kocak_Heilende_Herzen_08b0e711b3", "mime": "image/jpeg", "name": "medium_Yasemin Kocak - Heilende Herzen.jpeg", "path": null, "size": 36.66, "width": 750, "height": 726, "sizeInBytes": 36655}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Yasemin_Kocak_Heilende_Herzen_08b0e711b3.jpeg", "hash": "thumbnail_Yasemin_Kocak_Heilende_Herzen_08b0e711b3", "mime": "image/jpeg", "name": "thumbnail_Yasemin Kocak - Heilende Herzen.jpeg", "path": null, "size": 3.56, "width": 161, "height": 156, "sizeInBytes": 3558}}	Yasemin_Kocak_Heilende_Herzen_08b0e711b3	.jpeg	image/jpeg	75.66	/uploads/Yasemin_Kocak_Heilende_Herzen_08b0e711b3.jpeg	\N	local	\N	/	2026-03-05 10:41:40.395	2026-03-05 10:41:40.395	2026-03-05 10:41:40.396	1	1	\N
50	ipt56y032ztz54kfou8kiuvh	Kirsten Jorden.png	\N	\N	\N	350	350	{"thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Kirsten_Jorden_6a2793e39c.png", "hash": "thumbnail_Kirsten_Jorden_6a2793e39c", "mime": "image/png", "name": "thumbnail_Kirsten Jorden.png", "path": null, "size": 36.47, "width": 156, "height": 156, "sizeInBytes": 36474}}	Kirsten_Jorden_6a2793e39c	.png	image/png	45.01	/uploads/Kirsten_Jorden_6a2793e39c.png	\N	local	\N	/	2026-03-05 20:33:06.372	2026-03-05 20:33:06.372	2026-03-05 20:33:06.373	1	1	\N
56	k05ndqecavqz1jw1r8fxdwve	Freitanzen.png	\N	\N	\N	2612	1536	{"large": {"ext": ".png", "url": "/uploads/large_Freitanzen_53b17dcf00.png", "hash": "large_Freitanzen_53b17dcf00", "mime": "image/png", "name": "large_Freitanzen.png", "path": null, "size": 1298.48, "width": 1000, "height": 588, "sizeInBytes": 1298485}, "small": {"ext": ".png", "url": "/uploads/small_Freitanzen_53b17dcf00.png", "hash": "small_Freitanzen_53b17dcf00", "mime": "image/png", "name": "small_Freitanzen.png", "path": null, "size": 355.91, "width": 500, "height": 294, "sizeInBytes": 355906}, "medium": {"ext": ".png", "url": "/uploads/medium_Freitanzen_53b17dcf00.png", "hash": "medium_Freitanzen_53b17dcf00", "mime": "image/png", "name": "medium_Freitanzen.png", "path": null, "size": 752, "width": 750, "height": 441, "sizeInBytes": 751997}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Freitanzen_53b17dcf00.png", "hash": "thumbnail_Freitanzen_53b17dcf00", "mime": "image/png", "name": "thumbnail_Freitanzen.png", "path": null, "size": 94.83, "width": 245, "height": 144, "sizeInBytes": 94826}}	Freitanzen_53b17dcf00	.png	image/png	1550.82	/uploads/Freitanzen_53b17dcf00.png	\N	local	\N	/	2026-03-15 11:35:29.945	2026-03-15 11:35:29.945	2026-03-15 11:35:29.945	1	1	\N
52	folr07elo4m0gzlv56271gop	Jessika Kielmann 4.jpeg	\N	\N	\N	1390	2048	{"large": {"ext": ".jpeg", "url": "/uploads/large_Jessika_Kielmann_4_d5ca3c291e.jpeg", "hash": "large_Jessika_Kielmann_4_d5ca3c291e", "mime": "image/jpeg", "name": "large_Jessika Kielmann 4.jpeg", "path": null, "size": 54.84, "width": 679, "height": 1000, "sizeInBytes": 54837}, "small": {"ext": ".jpeg", "url": "/uploads/small_Jessika_Kielmann_4_d5ca3c291e.jpeg", "hash": "small_Jessika_Kielmann_4_d5ca3c291e", "mime": "image/jpeg", "name": "small_Jessika Kielmann 4.jpeg", "path": null, "size": 18.71, "width": 339, "height": 500, "sizeInBytes": 18709}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Jessika_Kielmann_4_d5ca3c291e.jpeg", "hash": "medium_Jessika_Kielmann_4_d5ca3c291e", "mime": "image/jpeg", "name": "medium_Jessika Kielmann 4.jpeg", "path": null, "size": 35.21, "width": 509, "height": 750, "sizeInBytes": 35210}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Jessika_Kielmann_4_d5ca3c291e.jpeg", "hash": "thumbnail_Jessika_Kielmann_4_d5ca3c291e", "mime": "image/jpeg", "name": "thumbnail_Jessika Kielmann 4.jpeg", "path": null, "size": 3.56, "width": 105, "height": 156, "sizeInBytes": 3558}}	Jessika_Kielmann_4_d5ca3c291e	.jpeg	image/jpeg	171.07	/uploads/Jessika_Kielmann_4_d5ca3c291e.jpeg	\N	local	\N	/	2026-03-07 00:38:28.595	2026-03-07 00:38:28.595	2026-03-07 00:38:28.596	1	1	\N
23	qpggzs6h6slmf8lc9fwvolxk	Natalya2-857x1024.jpg	\N	\N	\N	784	856	{"small": {"ext": ".jpg", "url": "/uploads/small_Natalya2_857x1024_8b9a4cd818.jpg", "hash": "small_Natalya2_857x1024_8b9a4cd818", "mime": "image/jpeg", "name": "small_Natalya2-857x1024.jpg", "path": null, "size": 34.79, "width": 458, "height": 500, "sizeInBytes": 34789}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Natalya2_857x1024_8b9a4cd818.jpg", "hash": "medium_Natalya2_857x1024_8b9a4cd818", "mime": "image/jpeg", "name": "medium_Natalya2-857x1024.jpg", "path": null, "size": 63.49, "width": 687, "height": 750, "sizeInBytes": 63492}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Natalya2_857x1024_8b9a4cd818.jpg", "hash": "thumbnail_Natalya2_857x1024_8b9a4cd818", "mime": "image/jpeg", "name": "thumbnail_Natalya2-857x1024.jpg", "path": null, "size": 5.81, "width": 143, "height": 156, "sizeInBytes": 5810}}	Natalya2_857x1024_8b9a4cd818	.jpg	image/jpeg	79.45	/uploads/Natalya2_857x1024_8b9a4cd818.jpg	\N	local	\N	/	2026-02-22 18:51:37.126	2026-03-11 00:20:41.786	2026-02-22 18:51:37.127	1	1	\N
53	tkpl7g5b7d8o5b5no8jtvqib	silviarita-oil-4262839_1280.jpg	\N	\N	\N	1280	960	{"large": {"ext": ".jpg", "url": "/uploads/large_silviarita_oil_4262839_1280_3fda423105.jpg", "hash": "large_silviarita_oil_4262839_1280_3fda423105", "mime": "image/jpeg", "name": "large_silviarita-oil-4262839_1280.jpg", "path": null, "size": 78.59, "width": 1000, "height": 750, "sizeInBytes": 78588}, "small": {"ext": ".jpg", "url": "/uploads/small_silviarita_oil_4262839_1280_3fda423105.jpg", "hash": "small_silviarita_oil_4262839_1280_3fda423105", "mime": "image/jpeg", "name": "small_silviarita-oil-4262839_1280.jpg", "path": null, "size": 27.12, "width": 500, "height": 375, "sizeInBytes": 27118}, "medium": {"ext": ".jpg", "url": "/uploads/medium_silviarita_oil_4262839_1280_3fda423105.jpg", "hash": "medium_silviarita_oil_4262839_1280_3fda423105", "mime": "image/jpeg", "name": "medium_silviarita-oil-4262839_1280.jpg", "path": null, "size": 50.15, "width": 750, "height": 563, "sizeInBytes": 50146}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_silviarita_oil_4262839_1280_3fda423105.jpg", "hash": "thumbnail_silviarita_oil_4262839_1280_3fda423105", "mime": "image/jpeg", "name": "thumbnail_silviarita-oil-4262839_1280.jpg", "path": null, "size": 7.07, "width": 208, "height": 156, "sizeInBytes": 7067}}	silviarita_oil_4262839_1280_3fda423105	.jpg	image/jpeg	116.65	/uploads/silviarita_oil_4262839_1280_3fda423105.jpg	\N	local	\N	/	2026-03-11 20:21:24.055	2026-03-11 20:21:24.055	2026-03-11 20:21:24.056	1	1	\N
54	xy2jnt8rdt0sgxbagkewvnww	Schamanisches Heilen.png	\N	\N	\N	2816	1536	{"large": {"ext": ".png", "url": "/uploads/large_Schamanisches_Heilen_9ae3595d18.png", "hash": "large_Schamanisches_Heilen_9ae3595d18", "mime": "image/png", "name": "large_Schamanisches Heilen.png", "path": null, "size": 1447.08, "width": 1000, "height": 545, "sizeInBytes": 1447077}, "small": {"ext": ".png", "url": "/uploads/small_Schamanisches_Heilen_9ae3595d18.png", "hash": "small_Schamanisches_Heilen_9ae3595d18", "mime": "image/png", "name": "small_Schamanisches Heilen.png", "path": null, "size": 380.93, "width": 500, "height": 273, "sizeInBytes": 380925}, "medium": {"ext": ".png", "url": "/uploads/medium_Schamanisches_Heilen_9ae3595d18.png", "hash": "medium_Schamanisches_Heilen_9ae3595d18", "mime": "image/png", "name": "medium_Schamanisches Heilen.png", "path": null, "size": 831.49, "width": 750, "height": 409, "sizeInBytes": 831492}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Schamanisches_Heilen_9ae3595d18.png", "hash": "thumbnail_Schamanisches_Heilen_9ae3595d18", "mime": "image/png", "name": "thumbnail_Schamanisches Heilen.png", "path": null, "size": 94.67, "width": 245, "height": 134, "sizeInBytes": 94670}}	Schamanisches_Heilen_9ae3595d18	.png	image/png	2130.32	/uploads/Schamanisches_Heilen_9ae3595d18.png	\N	local	\N	/	2026-03-14 15:15:37.655	2026-03-14 15:15:37.655	2026-03-14 15:15:37.657	1	1	\N
55	huiwax1nsxr1dpzzcrymvk50	Freitanzen.png	\N	\N	\N	2816	1536	{"large": {"ext": ".png", "url": "/uploads/large_Freitanzen_814159cb10.png", "hash": "large_Freitanzen_814159cb10", "mime": "image/png", "name": "large_Freitanzen.png", "path": null, "size": 1177.8, "width": 1000, "height": 545, "sizeInBytes": 1177796}, "small": {"ext": ".png", "url": "/uploads/small_Freitanzen_814159cb10.png", "hash": "small_Freitanzen_814159cb10", "mime": "image/png", "name": "small_Freitanzen.png", "path": null, "size": 323.92, "width": 500, "height": 273, "sizeInBytes": 323923}, "medium": {"ext": ".png", "url": "/uploads/medium_Freitanzen_814159cb10.png", "hash": "medium_Freitanzen_814159cb10", "mime": "image/png", "name": "medium_Freitanzen.png", "path": null, "size": 684.02, "width": 750, "height": 409, "sizeInBytes": 684020}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Freitanzen_814159cb10.png", "hash": "thumbnail_Freitanzen_814159cb10", "mime": "image/png", "name": "thumbnail_Freitanzen.png", "path": null, "size": 86.69, "width": 245, "height": 134, "sizeInBytes": 86691}}	Freitanzen_814159cb10	.png	image/png	1653.07	/uploads/Freitanzen_814159cb10.png	\N	local	\N	/	2026-03-15 11:29:30.049	2026-03-15 11:29:30.049	2026-03-15 11:29:30.05	1	1	\N
58	by76aumelpnokz9b2m7nkexf	Nadine van der Zwaag.jpg	\N	\N	\N	2007	1502	{"large": {"ext": ".jpg", "url": "/uploads/large_Nadine_van_der_Zwaag_772ceeb8ca.jpg", "hash": "large_Nadine_van_der_Zwaag_772ceeb8ca", "mime": "image/jpeg", "name": "large_Nadine van der Zwaag.jpg", "path": null, "size": 169.87, "width": 1000, "height": 748, "sizeInBytes": 169868}, "small": {"ext": ".jpg", "url": "/uploads/small_Nadine_van_der_Zwaag_772ceeb8ca.jpg", "hash": "small_Nadine_van_der_Zwaag_772ceeb8ca", "mime": "image/jpeg", "name": "small_Nadine van der Zwaag.jpg", "path": null, "size": 45.98, "width": 500, "height": 374, "sizeInBytes": 45983}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Nadine_van_der_Zwaag_772ceeb8ca.jpg", "hash": "medium_Nadine_van_der_Zwaag_772ceeb8ca", "mime": "image/jpeg", "name": "medium_Nadine van der Zwaag.jpg", "path": null, "size": 101.87, "width": 750, "height": 561, "sizeInBytes": 101872}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Nadine_van_der_Zwaag_772ceeb8ca.jpg", "hash": "thumbnail_Nadine_van_der_Zwaag_772ceeb8ca", "mime": "image/jpeg", "name": "thumbnail_Nadine van der Zwaag.jpg", "path": null, "size": 7.06, "width": 209, "height": 156, "sizeInBytes": 7060}}	Nadine_van_der_Zwaag_772ceeb8ca	.jpg	image/jpeg	520.81	/uploads/Nadine_van_der_Zwaag_772ceeb8ca.jpg	\N	local	\N	/	2026-03-15 12:23:35.508	2026-03-15 12:23:35.508	2026-03-15 12:23:35.509	1	1	\N
59	vfzvpq6bihgoief56p7bejqx	Jessika Kielmann 2.jpg	\N	\N	\N	2001	1503	{"large": {"ext": ".jpg", "url": "/uploads/large_Jessika_Kielmann_2_2ce0eb0747.jpg", "hash": "large_Jessika_Kielmann_2_2ce0eb0747", "mime": "image/jpeg", "name": "large_Jessika Kielmann 2.jpg", "path": null, "size": 42.57, "width": 1000, "height": 751, "sizeInBytes": 42573}, "small": {"ext": ".jpg", "url": "/uploads/small_Jessika_Kielmann_2_2ce0eb0747.jpg", "hash": "small_Jessika_Kielmann_2_2ce0eb0747", "mime": "image/jpeg", "name": "small_Jessika Kielmann 2.jpg", "path": null, "size": 14.19, "width": 500, "height": 376, "sizeInBytes": 14185}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Jessika_Kielmann_2_2ce0eb0747.jpg", "hash": "medium_Jessika_Kielmann_2_2ce0eb0747", "mime": "image/jpeg", "name": "medium_Jessika Kielmann 2.jpg", "path": null, "size": 26.95, "width": 750, "height": 563, "sizeInBytes": 26949}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Jessika_Kielmann_2_2ce0eb0747.jpg", "hash": "thumbnail_Jessika_Kielmann_2_2ce0eb0747", "mime": "image/jpeg", "name": "thumbnail_Jessika Kielmann 2.jpg", "path": null, "size": 3.78, "width": 209, "height": 156, "sizeInBytes": 3778}}	Jessika_Kielmann_2_2ce0eb0747	.jpg	image/jpeg	128.31	/uploads/Jessika_Kielmann_2_2ce0eb0747.jpg	\N	local	\N	/	2026-03-15 12:23:56.135	2026-03-15 12:23:56.135	2026-03-15 12:23:56.136	1	1	\N
60	d05cx7nw5yz5d2dx5egiz9hf	Melvin Aichlseder.jpg	\N	\N	\N	1284	936	{"large": {"ext": ".jpg", "url": "/uploads/large_Melvin_Aichlseder_06e6f60e80.jpg", "hash": "large_Melvin_Aichlseder_06e6f60e80", "mime": "image/jpeg", "name": "large_Melvin Aichlseder.jpg", "path": null, "size": 44.79, "width": 1000, "height": 729, "sizeInBytes": 44789}, "small": {"ext": ".jpg", "url": "/uploads/small_Melvin_Aichlseder_06e6f60e80.jpg", "hash": "small_Melvin_Aichlseder_06e6f60e80", "mime": "image/jpeg", "name": "small_Melvin Aichlseder.jpg", "path": null, "size": 14.75, "width": 500, "height": 364, "sizeInBytes": 14754}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Melvin_Aichlseder_06e6f60e80.jpg", "hash": "medium_Melvin_Aichlseder_06e6f60e80", "mime": "image/jpeg", "name": "medium_Melvin Aichlseder.jpg", "path": null, "size": 28.25, "width": 750, "height": 547, "sizeInBytes": 28254}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Melvin_Aichlseder_06e6f60e80.jpg", "hash": "thumbnail_Melvin_Aichlseder_06e6f60e80", "mime": "image/jpeg", "name": "thumbnail_Melvin Aichlseder.jpg", "path": null, "size": 4.06, "width": 214, "height": 156, "sizeInBytes": 4059}}	Melvin_Aichlseder_06e6f60e80	.jpg	image/jpeg	62.81	/uploads/Melvin_Aichlseder_06e6f60e80.jpg	\N	local	\N	/	2026-03-15 12:24:17.095	2026-03-15 12:24:17.095	2026-03-15 12:24:17.096	1	1	\N
61	pb78udtgc5m1r09fxxtgzp2x	Lena Delfs3.jpg	\N	\N	\N	1441	1302	{"large": {"ext": ".jpg", "url": "/uploads/large_Lena_Delfs3_89b3082e06.jpg", "hash": "large_Lena_Delfs3_89b3082e06", "mime": "image/jpeg", "name": "large_Lena Delfs3.jpg", "path": null, "size": 98.77, "width": 1000, "height": 904, "sizeInBytes": 98771}, "small": {"ext": ".jpg", "url": "/uploads/small_Lena_Delfs3_89b3082e06.jpg", "hash": "small_Lena_Delfs3_89b3082e06", "mime": "image/jpeg", "name": "small_Lena Delfs3.jpg", "path": null, "size": 38.91, "width": 500, "height": 452, "sizeInBytes": 38912}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Lena_Delfs3_89b3082e06.jpg", "hash": "medium_Lena_Delfs3_89b3082e06", "mime": "image/jpeg", "name": "medium_Lena Delfs3.jpg", "path": null, "size": 66.97, "width": 750, "height": 678, "sizeInBytes": 66965}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Lena_Delfs3_89b3082e06.jpg", "hash": "thumbnail_Lena_Delfs3_89b3082e06", "mime": "image/jpeg", "name": "thumbnail_Lena Delfs3.jpg", "path": null, "size": 8.15, "width": 173, "height": 156, "sizeInBytes": 8151}}	Lena_Delfs3_89b3082e06	.jpg	image/jpeg	164.98	/uploads/Lena_Delfs3_89b3082e06.jpg	\N	local	\N	/	2026-03-15 12:24:49.767	2026-03-15 12:26:12.911	2026-03-15 12:24:49.768	1	1	\N
62	bscl7xfxe9f8she7vvs75e0y	Poledance2.jpg	\N	\N	\N	2140	1851	{"large": {"ext": ".jpg", "url": "/uploads/large_Poledance2_4ce93af3c4.jpg", "hash": "large_Poledance2_4ce93af3c4", "mime": "image/jpeg", "name": "large_Poledance2.jpg", "path": null, "size": 45.2, "width": 1000, "height": 865, "sizeInBytes": 45200}, "small": {"ext": ".jpg", "url": "/uploads/small_Poledance2_4ce93af3c4.jpg", "hash": "small_Poledance2_4ce93af3c4", "mime": "image/jpeg", "name": "small_Poledance2.jpg", "path": null, "size": 13.3, "width": 500, "height": 432, "sizeInBytes": 13301}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Poledance2_4ce93af3c4.jpg", "hash": "medium_Poledance2_4ce93af3c4", "mime": "image/jpeg", "name": "medium_Poledance2.jpg", "path": null, "size": 26.95, "width": 750, "height": 649, "sizeInBytes": 26946}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Poledance2_4ce93af3c4.jpg", "hash": "thumbnail_Poledance2_4ce93af3c4", "mime": "image/jpeg", "name": "thumbnail_Poledance2.jpg", "path": null, "size": 3.16, "width": 180, "height": 156, "sizeInBytes": 3163}}	Poledance2_4ce93af3c4	.jpg	image/jpeg	166.00	/uploads/Poledance2_4ce93af3c4.jpg	\N	local	\N	/	2026-03-15 12:29:37.247	2026-03-15 12:29:37.247	2026-03-15 12:29:37.247	1	1	\N
63	k89ifk8qem3iskk6hf2dzzi6	Jessika Kielmann 4.jpg	\N	\N	\N	2734	2048	{"large": {"ext": ".jpg", "url": "/uploads/large_Jessika_Kielmann_4_e8ee17aff3.jpg", "hash": "large_Jessika_Kielmann_4_e8ee17aff3", "mime": "image/jpeg", "name": "large_Jessika Kielmann 4.jpg", "path": null, "size": 44.8, "width": 1000, "height": 749, "sizeInBytes": 44800}, "small": {"ext": ".jpg", "url": "/uploads/small_Jessika_Kielmann_4_e8ee17aff3.jpg", "hash": "small_Jessika_Kielmann_4_e8ee17aff3", "mime": "image/jpeg", "name": "small_Jessika Kielmann 4.jpg", "path": null, "size": 15.02, "width": 500, "height": 375, "sizeInBytes": 15015}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Jessika_Kielmann_4_e8ee17aff3.jpg", "hash": "medium_Jessika_Kielmann_4_e8ee17aff3", "mime": "image/jpeg", "name": "medium_Jessika Kielmann 4.jpg", "path": null, "size": 28.46, "width": 750, "height": 562, "sizeInBytes": 28458}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Jessika_Kielmann_4_e8ee17aff3.jpg", "hash": "thumbnail_Jessika_Kielmann_4_e8ee17aff3", "mime": "image/jpeg", "name": "thumbnail_Jessika Kielmann 4.jpg", "path": null, "size": 4.14, "width": 208, "height": 156, "sizeInBytes": 4145}}	Jessika_Kielmann_4_e8ee17aff3	.jpg	image/jpeg	236.79	/uploads/Jessika_Kielmann_4_e8ee17aff3.jpg	\N	local	\N	/	2026-03-15 12:30:38.512	2026-03-15 12:30:38.512	2026-03-15 12:30:38.513	1	1	\N
64	me4nn8gmglfenwpcwpzv44o3	Massage.jpg	\N	\N	\N	1290	859	{"large": {"ext": ".jpg", "url": "/uploads/large_Massage_bb9091beac.jpg", "hash": "large_Massage_bb9091beac", "mime": "image/jpeg", "name": "large_Massage.jpg", "path": null, "size": 56.91, "width": 1000, "height": 666, "sizeInBytes": 56906}, "small": {"ext": ".jpg", "url": "/uploads/small_Massage_bb9091beac.jpg", "hash": "small_Massage_bb9091beac", "mime": "image/jpeg", "name": "small_Massage.jpg", "path": null, "size": 19.34, "width": 500, "height": 333, "sizeInBytes": 19341}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Massage_bb9091beac.jpg", "hash": "medium_Massage_bb9091beac", "mime": "image/jpeg", "name": "medium_Massage.jpg", "path": null, "size": 36.08, "width": 750, "height": 499, "sizeInBytes": 36082}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Massage_bb9091beac.jpg", "hash": "thumbnail_Massage_bb9091beac", "mime": "image/jpeg", "name": "thumbnail_Massage.jpg", "path": null, "size": 6.37, "width": 235, "height": 156, "sizeInBytes": 6366}}	Massage_bb9091beac	.jpg	image/jpeg	83.73	/uploads/Massage_bb9091beac.jpg	\N	local	\N	/	2026-03-15 16:54:48.511	2026-03-15 16:54:48.511	2026-03-15 16:54:48.512	1	1	\N
65	wmvu6jqt2dfhqnz34uxzyyeh	Antje Hieke.jpg	\N	\N	\N	804	644	{"small": {"ext": ".jpg", "url": "/uploads/small_Antje_Hieke_f2f604017b.jpg", "hash": "small_Antje_Hieke_f2f604017b", "mime": "image/jpeg", "name": "small_Antje Hieke.jpg", "path": null, "size": 30.58, "width": 500, "height": 400, "sizeInBytes": 30577}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Antje_Hieke_f2f604017b.jpg", "hash": "medium_Antje_Hieke_f2f604017b", "mime": "image/jpeg", "name": "medium_Antje Hieke.jpg", "path": null, "size": 64.61, "width": 750, "height": 601, "sizeInBytes": 64613}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Antje_Hieke_f2f604017b.jpg", "hash": "thumbnail_Antje_Hieke_f2f604017b", "mime": "image/jpeg", "name": "thumbnail_Antje Hieke.jpg", "path": null, "size": 6.35, "width": 195, "height": 156, "sizeInBytes": 6348}}	Antje_Hieke_f2f604017b	.jpg	image/jpeg	74.04	/uploads/Antje_Hieke_f2f604017b.jpg	\N	local	\N	/	2026-03-15 17:07:09.736	2026-03-15 17:07:09.736	2026-03-15 17:07:09.737	1	1	\N
66	fivkid79nnhcwrelxje9mz73	Craniosakral.png	\N	\N	\N	2528	1682	{"large": {"ext": ".png", "url": "/uploads/large_Craniosakral_7ff4e11e78.png", "hash": "large_Craniosakral_7ff4e11e78", "mime": "image/png", "name": "large_Craniosakral.png", "path": null, "size": 1348.08, "width": 1000, "height": 665, "sizeInBytes": 1348084}, "small": {"ext": ".png", "url": "/uploads/small_Craniosakral_7ff4e11e78.png", "hash": "small_Craniosakral_7ff4e11e78", "mime": "image/png", "name": "small_Craniosakral.png", "path": null, "size": 369.26, "width": 500, "height": 333, "sizeInBytes": 369262}, "medium": {"ext": ".png", "url": "/uploads/medium_Craniosakral_7ff4e11e78.png", "hash": "medium_Craniosakral_7ff4e11e78", "mime": "image/png", "name": "medium_Craniosakral.png", "path": null, "size": 781.98, "width": 750, "height": 499, "sizeInBytes": 781984}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Craniosakral_7ff4e11e78.png", "hash": "thumbnail_Craniosakral_7ff4e11e78", "mime": "image/png", "name": "thumbnail_Craniosakral.png", "path": null, "size": 92.26, "width": 234, "height": 156, "sizeInBytes": 92263}}	Craniosakral_7ff4e11e78	.png	image/png	1613.03	/uploads/Craniosakral_7ff4e11e78.png	\N	local	\N	/	2026-03-15 17:16:17.713	2026-03-15 17:16:17.713	2026-03-15 17:16:17.714	1	1	\N
67	bwmbh3he5d05exx44dj5wef8	Craniosakral.png	\N	\N	\N	2342	1682	{"large": {"ext": ".png", "url": "/uploads/large_Craniosakral_a9372fae24.png", "hash": "large_Craniosakral_a9372fae24", "mime": "image/png", "name": "large_Craniosakral.png", "path": null, "size": 1460.21, "width": 1000, "height": 718, "sizeInBytes": 1460211}, "small": {"ext": ".png", "url": "/uploads/small_Craniosakral_a9372fae24.png", "hash": "small_Craniosakral_a9372fae24", "mime": "image/png", "name": "small_Craniosakral.png", "path": null, "size": 398.92, "width": 500, "height": 359, "sizeInBytes": 398916}, "medium": {"ext": ".png", "url": "/uploads/medium_Craniosakral_a9372fae24.png", "hash": "medium_Craniosakral_a9372fae24", "mime": "image/png", "name": "medium_Craniosakral.png", "path": null, "size": 842.08, "width": 750, "height": 539, "sizeInBytes": 842075}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Craniosakral_a9372fae24.png", "hash": "thumbnail_Craniosakral_a9372fae24", "mime": "image/png", "name": "thumbnail_Craniosakral.png", "path": null, "size": 86.18, "width": 217, "height": 156, "sizeInBytes": 86182}}	Craniosakral_a9372fae24	.png	image/png	1505.22	/uploads/Craniosakral_a9372fae24.png	\N	local	\N	/	2026-03-15 17:17:07.992	2026-03-15 17:17:07.992	2026-03-15 17:17:07.993	1	1	\N
68	wvu459bzwd9qhou70vlxg98m	Carmen Gremml.jpeg	\N	\N	\N	1080	1080	{"large": {"ext": ".jpeg", "url": "/uploads/large_Carmen_Gremml_7a3bbbc736.jpeg", "hash": "large_Carmen_Gremml_7a3bbbc736", "mime": "image/jpeg", "name": "large_Carmen Gremml.jpeg", "path": null, "size": 352.63, "width": 1000, "height": 1000, "sizeInBytes": 352634}, "small": {"ext": ".jpeg", "url": "/uploads/small_Carmen_Gremml_7a3bbbc736.jpeg", "hash": "small_Carmen_Gremml_7a3bbbc736", "mime": "image/jpeg", "name": "small_Carmen Gremml.jpeg", "path": null, "size": 99.66, "width": 500, "height": 500, "sizeInBytes": 99659}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Carmen_Gremml_7a3bbbc736.jpeg", "hash": "medium_Carmen_Gremml_7a3bbbc736", "mime": "image/jpeg", "name": "medium_Carmen Gremml.jpeg", "path": null, "size": 214.54, "width": 750, "height": 750, "sizeInBytes": 214539}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Carmen_Gremml_7a3bbbc736.jpeg", "hash": "thumbnail_Carmen_Gremml_7a3bbbc736", "mime": "image/jpeg", "name": "thumbnail_Carmen Gremml.jpeg", "path": null, "size": 8.84, "width": 156, "height": 156, "sizeInBytes": 8838}}	Carmen_Gremml_7a3bbbc736	.jpeg	image/jpeg	406.04	/uploads/Carmen_Gremml_7a3bbbc736.jpeg	\N	local	\N	/	2026-03-15 17:20:01.24	2026-03-15 17:20:01.24	2026-03-15 17:20:01.241	1	1	\N
69	uchlrpzw3n9olo4yp2m4y3ed	Cordulale Nemitz2.jpeg	\N	\N	\N	1840	1918	{"large": {"ext": ".jpeg", "url": "/uploads/large_Cordulale_Nemitz2_5f00ce0658.jpeg", "hash": "large_Cordulale_Nemitz2_5f00ce0658", "mime": "image/jpeg", "name": "large_Cordulale Nemitz2.jpeg", "path": null, "size": 53.99, "width": 959, "height": 1000, "sizeInBytes": 53988}, "small": {"ext": ".jpeg", "url": "/uploads/small_Cordulale_Nemitz2_5f00ce0658.jpeg", "hash": "small_Cordulale_Nemitz2_5f00ce0658", "mime": "image/jpeg", "name": "small_Cordulale Nemitz2.jpeg", "path": null, "size": 21.16, "width": 480, "height": 500, "sizeInBytes": 21163}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Cordulale_Nemitz2_5f00ce0658.jpeg", "hash": "medium_Cordulale_Nemitz2_5f00ce0658", "mime": "image/jpeg", "name": "medium_Cordulale Nemitz2.jpeg", "path": null, "size": 36.42, "width": 719, "height": 750, "sizeInBytes": 36417}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Cordulale_Nemitz2_5f00ce0658.jpeg", "hash": "thumbnail_Cordulale_Nemitz2_5f00ce0658", "mime": "image/jpeg", "name": "thumbnail_Cordulale Nemitz2.jpeg", "path": null, "size": 4.34, "width": 150, "height": 156, "sizeInBytes": 4335}}	Cordulale_Nemitz2_5f00ce0658	.jpeg	image/jpeg	113.10	/uploads/Cordulale_Nemitz2_5f00ce0658.jpeg	\N	local	\N	/	2026-03-15 17:30:32.579	2026-03-15 17:30:32.579	2026-03-15 17:30:32.579	1	1	\N
70	a9ca1k5yzvzrnmqw62oe5pqy	Cordulale Nemitz2.jpeg	\N	\N	\N	1840	1918	{"large": {"ext": ".jpeg", "url": "/uploads/large_Cordulale_Nemitz2_7ee2e8616d.jpeg", "hash": "large_Cordulale_Nemitz2_7ee2e8616d", "mime": "image/jpeg", "name": "large_Cordulale Nemitz2.jpeg", "path": null, "size": 53.99, "width": 959, "height": 1000, "sizeInBytes": 53988}, "small": {"ext": ".jpeg", "url": "/uploads/small_Cordulale_Nemitz2_7ee2e8616d.jpeg", "hash": "small_Cordulale_Nemitz2_7ee2e8616d", "mime": "image/jpeg", "name": "small_Cordulale Nemitz2.jpeg", "path": null, "size": 21.16, "width": 480, "height": 500, "sizeInBytes": 21163}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Cordulale_Nemitz2_7ee2e8616d.jpeg", "hash": "medium_Cordulale_Nemitz2_7ee2e8616d", "mime": "image/jpeg", "name": "medium_Cordulale Nemitz2.jpeg", "path": null, "size": 36.42, "width": 719, "height": 750, "sizeInBytes": 36417}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Cordulale_Nemitz2_7ee2e8616d.jpeg", "hash": "thumbnail_Cordulale_Nemitz2_7ee2e8616d", "mime": "image/jpeg", "name": "thumbnail_Cordulale Nemitz2.jpeg", "path": null, "size": 4.34, "width": 150, "height": 156, "sizeInBytes": 4335}}	Cordulale_Nemitz2_7ee2e8616d	.jpeg	image/jpeg	113.10	/uploads/Cordulale_Nemitz2_7ee2e8616d.jpeg	\N	local	\N	/	2026-03-15 18:04:27.047	2026-03-15 18:04:27.047	2026-03-15 18:04:27.048	1	1	\N
71	qsrc2mzhzaq1m7x9qy0aeggb	reiki.jpg	\N	\N	\N	1280	853	{"large": {"ext": ".jpg", "url": "/uploads/large_reiki_39c81f8de2.jpg", "hash": "large_reiki_39c81f8de2", "mime": "image/jpeg", "name": "large_reiki.jpg", "path": null, "size": 53.65, "width": 1000, "height": 666, "sizeInBytes": 53652}, "small": {"ext": ".jpg", "url": "/uploads/small_reiki_39c81f8de2.jpg", "hash": "small_reiki_39c81f8de2", "mime": "image/jpeg", "name": "small_reiki.jpg", "path": null, "size": 17.85, "width": 500, "height": 333, "sizeInBytes": 17852}, "medium": {"ext": ".jpg", "url": "/uploads/medium_reiki_39c81f8de2.jpg", "hash": "medium_reiki_39c81f8de2", "mime": "image/jpeg", "name": "medium_reiki.jpg", "path": null, "size": 33.66, "width": 750, "height": 500, "sizeInBytes": 33656}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_reiki_39c81f8de2.jpg", "hash": "thumbnail_reiki_39c81f8de2", "mime": "image/jpeg", "name": "thumbnail_reiki.jpg", "path": null, "size": 5.89, "width": 234, "height": 156, "sizeInBytes": 5893}}	reiki_39c81f8de2	.jpg	image/jpeg	79.45	/uploads/reiki_39c81f8de2.jpg	\N	local	\N	/	2026-03-15 18:06:12.933	2026-03-15 18:06:12.933	2026-03-15 18:06:12.933	1	1	\N
72	dwq0h3xetog3tjbzlb364xc2	Frauenkreise.jpeg	\N	\N	\N	1536	1537	{"large": {"ext": ".jpeg", "url": "/uploads/large_Frauenkreise_d87cfe8315.jpeg", "hash": "large_Frauenkreise_d87cfe8315", "mime": "image/jpeg", "name": "large_Frauenkreise.jpeg", "path": null, "size": 158.71, "width": 999, "height": 1000, "sizeInBytes": 158710}, "small": {"ext": ".jpeg", "url": "/uploads/small_Frauenkreise_d87cfe8315.jpeg", "hash": "small_Frauenkreise_d87cfe8315", "mime": "image/jpeg", "name": "small_Frauenkreise.jpeg", "path": null, "size": 49.58, "width": 500, "height": 500, "sizeInBytes": 49579}, "medium": {"ext": ".jpeg", "url": "/uploads/medium_Frauenkreise_d87cfe8315.jpeg", "hash": "medium_Frauenkreise_d87cfe8315", "mime": "image/jpeg", "name": "medium_Frauenkreise.jpeg", "path": null, "size": 99.19, "width": 750, "height": 750, "sizeInBytes": 99194}, "thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Frauenkreise_d87cfe8315.jpeg", "hash": "thumbnail_Frauenkreise_d87cfe8315", "mime": "image/jpeg", "name": "thumbnail_Frauenkreise.jpeg", "path": null, "size": 6.11, "width": 156, "height": 156, "sizeInBytes": 6114}}	Frauenkreise_d87cfe8315	.jpeg	image/jpeg	316.11	/uploads/Frauenkreise_d87cfe8315.jpeg	\N	local	\N	/	2026-03-15 23:01:25.4	2026-03-15 23:01:25.4	2026-03-15 23:01:25.401	1	1	\N
73	o2d0qd5vn49wpmhz4p7w5tun	Hände_reichen.png	\N	\N	\N	1539	1536	{"large": {"ext": ".png", "url": "/uploads/large_Haende_reichen_66e684ed0b.png", "hash": "large_Haende_reichen_66e684ed0b", "mime": "image/png", "name": "large_Hände_reichen.png", "path": null, "size": 1949.48, "width": 1000, "height": 998, "sizeInBytes": 1949480}, "small": {"ext": ".png", "url": "/uploads/small_Haende_reichen_66e684ed0b.png", "hash": "small_Haende_reichen_66e684ed0b", "mime": "image/png", "name": "small_Hände_reichen.png", "path": null, "size": 512.72, "width": 500, "height": 499, "sizeInBytes": 512724}, "medium": {"ext": ".png", "url": "/uploads/medium_Haende_reichen_66e684ed0b.png", "hash": "medium_Haende_reichen_66e684ed0b", "mime": "image/png", "name": "medium_Hände_reichen.png", "path": null, "size": 1110.04, "width": 750, "height": 749, "sizeInBytes": 1110036}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Haende_reichen_66e684ed0b.png", "hash": "thumbnail_Haende_reichen_66e684ed0b", "mime": "image/png", "name": "thumbnail_Hände_reichen.png", "path": null, "size": 61.53, "width": 156, "height": 156, "sizeInBytes": 61526}}	Haende_reichen_66e684ed0b	.png	image/png	803.71	/uploads/Haende_reichen_66e684ed0b.png	\N	local	\N	/	2026-03-17 23:09:12.305	2026-03-17 23:09:12.305	2026-03-17 23:09:12.305	1	1	\N
74	vtupjcoqs2wxjn74d6u0l1u4	Andrea Riebau.png	\N	\N	\N	1536	1024	{"large": {"ext": ".png", "url": "/uploads/large_Andrea_Riebau_9f618e86ed.png", "hash": "large_Andrea_Riebau_9f618e86ed", "mime": "image/png", "name": "large_Andrea Riebau.png", "path": null, "size": 1383.74, "width": 1000, "height": 667, "sizeInBytes": 1383740}, "small": {"ext": ".png", "url": "/uploads/small_Andrea_Riebau_9f618e86ed.png", "hash": "small_Andrea_Riebau_9f618e86ed", "mime": "image/png", "name": "small_Andrea Riebau.png", "path": null, "size": 379.38, "width": 500, "height": 333, "sizeInBytes": 379380}, "medium": {"ext": ".png", "url": "/uploads/medium_Andrea_Riebau_9f618e86ed.png", "hash": "medium_Andrea_Riebau_9f618e86ed", "mime": "image/png", "name": "medium_Andrea Riebau.png", "path": null, "size": 804.27, "width": 750, "height": 500, "sizeInBytes": 804266}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Andrea_Riebau_9f618e86ed.png", "hash": "thumbnail_Andrea_Riebau_9f618e86ed", "mime": "image/png", "name": "thumbnail_Andrea Riebau.png", "path": null, "size": 94.98, "width": 234, "height": 156, "sizeInBytes": 94975}}	Andrea_Riebau_9f618e86ed	.png	image/png	618.91	/uploads/Andrea_Riebau_9f618e86ed.png	\N	local	\N	/	2026-03-17 23:18:10.941	2026-03-17 23:18:10.941	2026-03-17 23:18:10.941	1	1	\N
75	xe4ku76pqfv54fxc38bwa46p	Andrea Riebau.png	\N	\N	\N	1025	1024	{"large": {"ext": ".png", "url": "/uploads/large_Andrea_Riebau_5fd91ac879.png", "hash": "large_Andrea_Riebau_5fd91ac879", "mime": "image/png", "name": "large_Andrea Riebau.png", "path": null, "size": 1738.86, "width": 1000, "height": 999, "sizeInBytes": 1738864}, "small": {"ext": ".png", "url": "/uploads/small_Andrea_Riebau_5fd91ac879.png", "hash": "small_Andrea_Riebau_5fd91ac879", "mime": "image/png", "name": "small_Andrea Riebau.png", "path": null, "size": 510.24, "width": 500, "height": 500, "sizeInBytes": 510243}, "medium": {"ext": ".png", "url": "/uploads/medium_Andrea_Riebau_5fd91ac879.png", "hash": "medium_Andrea_Riebau_5fd91ac879", "mime": "image/png", "name": "medium_Andrea Riebau.png", "path": null, "size": 1081.85, "width": 750, "height": 749, "sizeInBytes": 1081849}, "thumbnail": {"ext": ".png", "url": "/uploads/thumbnail_Andrea_Riebau_5fd91ac879.png", "hash": "thumbnail_Andrea_Riebau_5fd91ac879", "mime": "image/png", "name": "thumbnail_Andrea Riebau.png", "path": null, "size": 62.84, "width": 156, "height": 156, "sizeInBytes": 62835}}	Andrea_Riebau_5fd91ac879	.png	image/png	391.69	/uploads/Andrea_Riebau_5fd91ac879.png	\N	local	\N	/	2026-03-17 23:19:51.724	2026-03-17 23:19:51.724	2026-03-17 23:19:51.725	1	1	\N
76	fn67o1ro4mnpkyou6gpk8abi	Antje Hieke2.jpeg	\N	\N	\N	320	320	{"thumbnail": {"ext": ".jpeg", "url": "/uploads/thumbnail_Antje_Hieke2_5c450cec4d.jpeg", "hash": "thumbnail_Antje_Hieke2_5c450cec4d", "mime": "image/jpeg", "name": "thumbnail_Antje Hieke2.jpeg", "path": null, "size": 6.35, "width": 156, "height": 156, "sizeInBytes": 6353}}	Antje_Hieke2_5c450cec4d	.jpeg	image/jpeg	16.18	/uploads/Antje_Hieke2_5c450cec4d.jpeg	\N	local	\N	/	2026-03-18 23:01:18.331	2026-03-18 23:01:18.331	2026-03-18 23:01:18.331	1	1	\N
77	pfp600182r16dz9hzxnkm5n7	Wiebke Steinbeck_logo.jpg	\N	\N	\N	2000	2269	{"large": {"ext": ".jpg", "url": "/uploads/large_Wiebke_Steinbeck_logo_8c98e7d0bb.jpg", "hash": "large_Wiebke_Steinbeck_logo_8c98e7d0bb", "mime": "image/jpeg", "name": "large_Wiebke Steinbeck_logo.jpg", "path": null, "size": 152.08, "width": 881, "height": 1000, "sizeInBytes": 152081}, "small": {"ext": ".jpg", "url": "/uploads/small_Wiebke_Steinbeck_logo_8c98e7d0bb.jpg", "hash": "small_Wiebke_Steinbeck_logo_8c98e7d0bb", "mime": "image/jpeg", "name": "small_Wiebke Steinbeck_logo.jpg", "path": null, "size": 52.28, "width": 441, "height": 500, "sizeInBytes": 52280}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Wiebke_Steinbeck_logo_8c98e7d0bb.jpg", "hash": "medium_Wiebke_Steinbeck_logo_8c98e7d0bb", "mime": "image/jpeg", "name": "medium_Wiebke Steinbeck_logo.jpg", "path": null, "size": 97.01, "width": 661, "height": 750, "sizeInBytes": 97007}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Wiebke_Steinbeck_logo_8c98e7d0bb.jpg", "hash": "thumbnail_Wiebke_Steinbeck_logo_8c98e7d0bb", "mime": "image/jpeg", "name": "thumbnail_Wiebke Steinbeck_logo.jpg", "path": null, "size": 7.7, "width": 138, "height": 156, "sizeInBytes": 7697}}	Wiebke_Steinbeck_logo_8c98e7d0bb	.jpg	image/jpeg	503.13	/uploads/Wiebke_Steinbeck_logo_8c98e7d0bb.jpg	\N	local	\N	/	2026-03-20 18:53:12.42	2026-03-20 18:53:12.42	2026-03-20 18:53:12.421	1	1	\N
78	cehk1lwrct1msjtged8t362n	Wiebke Steinbeck_logo.jpg	\N	\N	\N	2000	2005	{"large": {"ext": ".jpg", "url": "/uploads/large_Wiebke_Steinbeck_logo_0c1aa2950f.jpg", "hash": "large_Wiebke_Steinbeck_logo_0c1aa2950f", "mime": "image/jpeg", "name": "large_Wiebke Steinbeck_logo.jpg", "path": null, "size": 156.29, "width": 998, "height": 1000, "sizeInBytes": 156294}, "small": {"ext": ".jpg", "url": "/uploads/small_Wiebke_Steinbeck_logo_0c1aa2950f.jpg", "hash": "small_Wiebke_Steinbeck_logo_0c1aa2950f", "mime": "image/jpeg", "name": "small_Wiebke Steinbeck_logo.jpg", "path": null, "size": 54.04, "width": 499, "height": 500, "sizeInBytes": 54037}, "medium": {"ext": ".jpg", "url": "/uploads/medium_Wiebke_Steinbeck_logo_0c1aa2950f.jpg", "hash": "medium_Wiebke_Steinbeck_logo_0c1aa2950f", "mime": "image/jpeg", "name": "medium_Wiebke Steinbeck_logo.jpg", "path": null, "size": 101.75, "width": 748, "height": 750, "sizeInBytes": 101752}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_Wiebke_Steinbeck_logo_0c1aa2950f.jpg", "hash": "thumbnail_Wiebke_Steinbeck_logo_0c1aa2950f", "mime": "image/jpeg", "name": "thumbnail_Wiebke Steinbeck_logo.jpg", "path": null, "size": 7.99, "width": 156, "height": 156, "sizeInBytes": 7989}}	Wiebke_Steinbeck_logo_0c1aa2950f	.jpg	image/jpeg	433.01	/uploads/Wiebke_Steinbeck_logo_0c1aa2950f.jpg	\N	local	\N	/	2026-03-20 18:55:40.13	2026-03-20 18:55:40.13	2026-03-20 18:55:40.13	1	1	\N
47	tgyilkgvekht178468mpjk18	Susanne Günther.JPG	\N	\N	\N	2582	2378	{"large": {"ext": ".JPG", "url": "/uploads/large_Susanne_Guenther_a7e576c0d0.JPG", "hash": "large_Susanne_Guenther_a7e576c0d0", "mime": "image/jpeg", "name": "large_Susanne Günther.JPG", "path": null, "size": 94.08, "width": 1000, "height": 921, "sizeInBytes": 94076}, "small": {"ext": ".JPG", "url": "/uploads/small_Susanne_Guenther_a7e576c0d0.JPG", "hash": "small_Susanne_Guenther_a7e576c0d0", "mime": "image/jpeg", "name": "small_Susanne Günther.JPG", "path": null, "size": 25.66, "width": 500, "height": 460, "sizeInBytes": 25655}, "medium": {"ext": ".JPG", "url": "/uploads/medium_Susanne_Guenther_a7e576c0d0.JPG", "hash": "medium_Susanne_Guenther_a7e576c0d0", "mime": "image/jpeg", "name": "medium_Susanne Günther.JPG", "path": null, "size": 52.96, "width": 750, "height": 691, "sizeInBytes": 52956}, "thumbnail": {"ext": ".JPG", "url": "/uploads/thumbnail_Susanne_Guenther_a7e576c0d0.JPG", "hash": "thumbnail_Susanne_Guenther_a7e576c0d0", "mime": "image/jpeg", "name": "thumbnail_Susanne Günther.JPG", "path": null, "size": 5.22, "width": 169, "height": 156, "sizeInBytes": 5216}}	Susanne_Guenther_a7e576c0d0	.JPG	image/jpeg	627.51	/uploads/Susanne_Guenther_a7e576c0d0.JPG	\N	local	\N	/	2026-03-04 21:24:40.848	2026-03-20 19:35:49.604	2026-03-04 21:24:40.849	1	1	\N
79	vvxp5sojgvv37vza52qk6nc4	Susanne Günther.JPG	\N	\N	\N	2591	2593	{"large": {"ext": ".JPG", "url": "/uploads/large_Susanne_Guenther_4a654972ac.JPG", "hash": "large_Susanne_Guenther_4a654972ac", "mime": "image/jpeg", "name": "large_Susanne Günther.JPG", "path": null, "size": 99.89, "width": 999, "height": 1000, "sizeInBytes": 99888}, "small": {"ext": ".JPG", "url": "/uploads/small_Susanne_Guenther_4a654972ac.JPG", "hash": "small_Susanne_Guenther_4a654972ac", "mime": "image/jpeg", "name": "small_Susanne Günther.JPG", "path": null, "size": 27.32, "width": 499, "height": 500, "sizeInBytes": 27323}, "medium": {"ext": ".JPG", "url": "/uploads/medium_Susanne_Guenther_4a654972ac.JPG", "hash": "medium_Susanne_Guenther_4a654972ac", "mime": "image/jpeg", "name": "medium_Susanne Günther.JPG", "path": null, "size": 55.8, "width": 749, "height": 750, "sizeInBytes": 55799}, "thumbnail": {"ext": ".JPG", "url": "/uploads/thumbnail_Susanne_Guenther_4a654972ac.JPG", "hash": "thumbnail_Susanne_Guenther_4a654972ac", "mime": "image/jpeg", "name": "thumbnail_Susanne Günther.JPG", "path": null, "size": 4.96, "width": 156, "height": 156, "sizeInBytes": 4959}}	Susanne_Guenther_4a654972ac	.JPG	image/jpeg	697.87	/uploads/Susanne_Guenther_4a654972ac.JPG	\N	local	\N	/	2026-03-20 19:34:42.053	2026-03-20 19:37:13.342	2026-03-20 19:34:42.053	1	1	\N
80	qbi58l9jb2hhj48lrjqgjcc2	beckenbodentraining.jpg	\N	\N	\N	1024	1024	{"large": {"ext": ".jpg", "url": "/uploads/large_beckenbodentraining_92f9aa0301.jpg", "hash": "large_beckenbodentraining_92f9aa0301", "mime": "image/jpeg", "name": "large_beckenbodentraining.jpg", "path": null, "size": 109.8, "width": 1000, "height": 1000, "sizeInBytes": 109801}, "small": {"ext": ".jpg", "url": "/uploads/small_beckenbodentraining_92f9aa0301.jpg", "hash": "small_beckenbodentraining_92f9aa0301", "mime": "image/jpeg", "name": "small_beckenbodentraining.jpg", "path": null, "size": 35.21, "width": 500, "height": 500, "sizeInBytes": 35214}, "medium": {"ext": ".jpg", "url": "/uploads/medium_beckenbodentraining_92f9aa0301.jpg", "hash": "medium_beckenbodentraining_92f9aa0301", "mime": "image/jpeg", "name": "medium_beckenbodentraining.jpg", "path": null, "size": 68.42, "width": 750, "height": 750, "sizeInBytes": 68415}, "thumbnail": {"ext": ".jpg", "url": "/uploads/thumbnail_beckenbodentraining_92f9aa0301.jpg", "hash": "thumbnail_beckenbodentraining_92f9aa0301", "mime": "image/jpeg", "name": "thumbnail_beckenbodentraining.jpg", "path": null, "size": 5.52, "width": 156, "height": 156, "sizeInBytes": 5519}}	beckenbodentraining_92f9aa0301	.jpg	image/jpeg	114.97	/uploads/beckenbodentraining_92f9aa0301.jpg	\N	local	\N	/	2026-03-23 18:41:02.709	2026-03-23 18:41:02.709	2026-03-23 18:41:02.709	1	1	\N
\.


--
-- Data for Name: files_folder_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.files_folder_lnk (id, file_id, folder_id, file_ord) FROM stdin;
\.


--
-- Data for Name: files_related_mph; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.files_related_mph (id, file_id, related_id, related_type, field, "order") FROM stdin;
698	58	35	api::team.team	Team_Picture	1
699	58	166	api::team.team	Team_Picture	1
701	64	132	api::service.service	Service_Picture	1
702	64	133	api::service.service	Service_Picture	1
619	8	18	api::service.service	Service_Picture	1
472	22	17	api::team.team	Team_Picture	1
620	8	115	api::service.service	Service_Picture	1
622	7	1	api::service.service	Service_Picture	1
473	22	132	api::team.team	Team_Picture	1
623	7	116	api::service.service	Service_Picture	1
556	17	45	api::service.service	Service_Picture	1
557	17	100	api::service.service	Service_Picture	1
475	50	93	api::team.team	Team_Picture	1
476	50	133	api::team.team	Team_Picture	1
644	11	32	api::service.service	Service_Picture	1
645	11	122	api::service.service	Service_Picture	1
647	27	28	api::team.team	Team_Picture	1
648	27	158	api::team.team	Team_Picture	1
36	2	1	api::homepage.homepage	section_about_image	1
650	38	68	api::team.team	Team_Picture	1
651	38	159	api::team.team	Team_Picture	1
653	4	4	api::service.service	Service_Picture	1
654	4	123	api::service.service	Service_Picture	1
562	49	80	api::service.service	Service_Picture	1
563	49	103	api::service.service	Service_Picture	1
484	32	45	api::team.team	Team_Picture	1
485	32	136	api::team.team	Team_Picture	1
571	23	149	api::team.team	Team_Picture	1
572	23	153	api::team.team	Team_Picture	1
487	24	22	api::team.team	Team_Picture	1
488	24	137	api::team.team	Team_Picture	1
490	25	24	api::team.team	Team_Picture	1
491	25	138	api::team.team	Team_Picture	1
493	34	59	api::team.team	Team_Picture	1
494	34	139	api::team.team	Team_Picture	1
586	53	63	api::service.service	Service_Picture	1
454	18	6	api::team.team	Team_Picture	1
455	18	126	api::team.team	Team_Picture	1
457	19	8	api::team.team	Team_Picture	1
517	45	70	api::team.team	Team_Picture	1
458	19	127	api::team.team	Team_Picture	1
518	45	147	api::team.team	Team_Picture	1
520	48	91	api::team.team	Team_Picture	1
521	48	148	api::team.team	Team_Picture	1
460	20	12	api::team.team	Team_Picture	1
461	20	128	api::team.team	Team_Picture	1
463	39	72	api::team.team	Team_Picture	1
464	39	129	api::team.team	Team_Picture	1
373	5	1	api::team.team	Team_Picture	1
374	5	97	api::team.team	Team_Picture	1
587	53	105	api::service.service	Service_Picture	1
689	12	34	api::service.service	Service_Picture	1
690	12	129	api::service.service	Service_Picture	1
692	63	61	api::service.service	Service_Picture	1
693	63	130	api::service.service	Service_Picture	1
695	62	43	api::service.service	Service_Picture	1
696	62	131	api::service.service	Service_Picture	1
628	13	23	api::service.service	Service_Picture	1
629	13	118	api::service.service	Service_Picture	1
631	9	26	api::service.service	Service_Picture	1
598	43	71	api::service.service	Service_Picture	1
599	43	109	api::service.service	Service_Picture	1
632	9	119	api::service.service	Service_Picture	1
601	3	1	api::homepage.homepage	hero_image	1
602	3	18	api::homepage.homepage	hero_image	1
634	10	30	api::service.service	Service_Picture	1
635	10	120	api::service.service	Service_Picture	1
607	31	56	api::service.service	Service_Picture	1
608	31	112	api::service.service	Service_Picture	1
610	44	77	api::team.team	Team_Picture	1
611	44	156	api::team.team	Team_Picture	1
637	35	59	api::service.service	Service_Picture	1
638	35	121	api::service.service	Service_Picture	1
716	68	40	api::team.team	Team_Picture	1
717	68	170	api::team.team	Team_Picture	1
656	14	39	api::service.service	Service_Picture	1
657	14	124	api::service.service	Service_Picture	1
659	15	41	api::service.service	Service_Picture	1
660	15	125	api::service.service	Service_Picture	1
662	56	65	api::service.service	Service_Picture	1
663	56	126	api::service.service	Service_Picture	1
671	59	66	api::team.team	Team_Picture	1
672	59	162	api::team.team	Team_Picture	1
674	60	79	api::team.team	Team_Picture	1
675	60	163	api::team.team	Team_Picture	1
727	72	67	api::service.service	Service_Picture	1
728	72	142	api::service.service	Service_Picture	1
680	61	84	api::team.team	Team_Picture	1
681	61	165	api::team.team	Team_Picture	1
730	71	138	api::service.service	Service_Picture	1
731	71	143	api::service.service	Service_Picture	1
733	70	171	api::team.team	Team_Picture	1
734	70	173	api::team.team	Team_Picture	1
736	26	26	api::team.team	Team_Picture	1
737	26	174	api::team.team	Team_Picture	1
739	73	144	api::service.service	Service_Picture	1
740	73	145	api::service.service	Service_Picture	1
748	75	74	api::team.team	Team_Picture	1
749	75	176	api::team.team	Team_Picture	1
769	67	134	api::service.service	Service_Picture	1
770	67	151	api::service.service	Service_Picture	1
772	76	167	api::team.team	Team_Picture	1
773	76	179	api::team.team	Team_Picture	1
778	54	110	api::service.service	Service_Picture	1
779	54	153	api::service.service	Service_Picture	1
787	78	30	api::team.team	Team_Picture	1
788	78	182	api::team.team	Team_Picture	1
799	57	57	api::team.team	Team_Picture	1
800	57	187	api::team.team	Team_Picture	1
805	80	155	api::service.service	Service_Picture	1
806	80	156	api::service.service	Service_Picture	1
808	21	15	api::team.team	Team_Picture	1
809	21	189	api::team.team	Team_Picture	1
\.


--
-- Data for Name: global_seos; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.global_seos (id, document_id, created_at, updated_at, published_at, created_by_id, updated_by_id, locale, slug) FROM stdin;
1	zjts4xqw8fmthhh4455qmlca	2026-03-11 19:33:48.794	2026-03-14 14:36:58.088	\N	1	1	\N	global-seo
6	zjts4xqw8fmthhh4455qmlca	2026-03-11 19:33:48.794	2026-03-14 14:36:58.088	2026-03-14 14:36:58.176	1	1	\N	global-seo
\.


--
-- Data for Name: global_seos_cmps; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.global_seos_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	100	seo.seo	Seo	\N
15	6	112	seo.seo	Seo	\N
\.


--
-- Data for Name: homepages; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.homepages (id, document_id, hero_title, hero_subtitle, section_about_text, created_at, updated_at, published_at, created_by_id, updated_by_id, locale, section_about_headline) FROM stdin;
1	n76bu41aqppq8hpinnfzke8n	Dein Raum für Balance – Mitten in Norderstedt.	Entdecke Yoga und Achtsamkeit, die dich bewegen. Von kraftvollen Vinyasa-Flows bis zu tief entspannendem Yin Yoga – wir begleiten dich auf deinem Weg zu mehr Gelassenheit, egal in welchem Alter.	[{"type": "paragraph", "children": [{"text": "Willkommen in der bodybalance. Hier ist jede und jeder willkommen. Wir glauben daran, dass Yoga keine Frage des Alters ist, sondern eine Entscheidung für sich selbst. Unsere erfahrenen Lehrerinnen und Lehrer schaffen eine Atmosphäre, in der sich Jung und Alt sicher fühlen.", "type": "text"}]}]	2026-02-16 17:56:38.939	2026-03-14 14:36:16.48	\N	1	1	\N	Ganzheitlich. Achtsam. Professionell.
18	n76bu41aqppq8hpinnfzke8n	Dein Raum für Balance – Mitten in Norderstedt.	Entdecke Yoga und Achtsamkeit, die dich bewegen. Von kraftvollen Vinyasa-Flows bis zu tief entspannendem Yin Yoga – wir begleiten dich auf deinem Weg zu mehr Gelassenheit, egal in welchem Alter.	[{"type": "paragraph", "children": [{"text": "Willkommen in der bodybalance. Hier ist jede und jeder willkommen. Wir glauben daran, dass Yoga keine Frage des Alters ist, sondern eine Entscheidung für sich selbst. Unsere erfahrenen Lehrerinnen und Lehrer schaffen eine Atmosphäre, in der sich Jung und Alt sicher fühlen.", "type": "text"}]}]	2026-02-16 17:56:38.939	2026-03-14 14:36:16.48	2026-03-14 14:36:16.584	1	1	\N	Ganzheitlich. Achtsam. Professionell.
\.


--
-- Data for Name: homepages_cmps; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.homepages_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	1	98	seo.seo	Seo	1
9	18	111	seo.seo	Seo	1
\.


--
-- Data for Name: i18n_locale; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.i18n_locale (id, document_id, name, code, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	kg67jcbifq8eey5sqe7rz570	English (en)	en	2026-02-05 14:54:16.311	2026-02-05 14:54:16.311	2026-02-05 14:54:16.316	\N	\N	\N
\.


--
-- Data for Name: imprints; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.imprints (id, document_id, content, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	sds242vzacaz519txpdgvhj6	[{"type": "paragraph", "children": [{"text": "Carmen Sinkovicz", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "BodyBalance Norderstedt", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Oststrasse 73c", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "22844 Norderstedt", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Deutschland", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tel.: +4915117690225", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "E-Mail: carmen@bodybalance-norderstedt.de", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Plattform der EU-Kommission zur Online-Streitbeilegung: https://ec.europa.eu/odr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir sind zur Teilnahme an einem Streitbeilegungsverfahren vor einer Verbraucherschlichtungsstelle weder verpflichtet noch bereit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Haftungsausschluss:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Haftung für Inhalte", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Inhalte unserer Seiten wurden mit größter Sorgfalt erstellt. Für die Richtigkeit, Vollständigkeit und Aktualität der Inhalte können wir jedoch keine Gewähr übernehmen. Als Diensteanbieter sind wir gemäß § 7 Abs.1 TMG für eigene Inhalte auf diesen Seiten nach den allgemeinen Gesetzen verantwortlich. Nach §§ 8 bis 10 TMG sind wir als Diensteanbieter jedoch nicht verpflichtet, übermittelte oder gespeicherte fremde Informationen zu überwachen oder nach Umständen zu forschen, die auf eine rechtswidrige Tätigkeit hinweisen. Verpflichtungen zur Entfernung oder Sperrung der Nutzung von Informationen nach den allgemeinen Gesetzen bleiben hiervon unberührt. Eine diesbezügliche Haftung ist jedoch erst ab dem Zeitpunkt der Kenntnis einer konkreten Rechtsverletzung möglich. Bei Bekanntwerden von entsprechenden Rechtsverletzungen werden wir diese Inhalte umgehend entfernen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Haftung für Links", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Unser Angebot enthält Links zu externen Webseiten Dritter, auf deren Inhalte wir keinen Einfluss haben. Deshalb können wir für diese fremden Inhalte auch keine Gewähr übernehmen. Für die Inhalte der verlinkten Seiten ist stets der jeweilige Anbieter oder Betreiber der Seiten verantwortlich. Die verlinkten Seiten wurden zum Zeitpunkt der Verlinkung auf mögliche Rechtsverstöße überprüft. Rechtswidrige Inhalte waren zum Zeitpunkt der Verlinkung nicht erkennbar. Eine permanente inhaltliche Kontrolle der verlinkten Seiten ist jedoch ohne konkrete Anhaltspunkte einer Rechtsverletzung nicht zumutbar. Bei Bekanntwerden von Rechtsverletzungen werden wir derartige Links umgehend entfernen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Urheberrecht", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die durch die Seitenbetreiber erstellten Inhalte und Werke auf diesen Seiten unterliegen dem deutschen Urheberrecht. Die Vervielfältigung, Bearbeitung, Verbreitung und jede Art der Verwertung außerhalb der Grenzen des Urheberrechtes bedürfen der schriftlichen Zustimmung des jeweiligen Autors bzw. Erstellers. Downloads und Kopien dieser Seite sind nur für den privaten, nicht kommerziellen Gebrauch gestattet. Soweit die Inhalte auf dieser Seite nicht vom Betreiber erstellt wurden, werden die Urheberrechte Dritter beachtet. Insbesondere werden Inhalte Dritter als solche gekennzeichnet. Sollten Sie trotzdem auf eine Urheberrechtsverletzung aufmerksam werden, bitten wir um einen entsprechenden Hinweis. Bei Bekanntwerden von Rechtsverletzungen werden wir derartige Inhalte umgehend entfernen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Impressum vom Impressum Generator der Kanzlei Hasselbach, Frankfurt", "type": "text"}]}]	2026-02-21 16:25:31.986	2026-02-21 16:37:06.793	\N	1	1	\N
3	sds242vzacaz519txpdgvhj6	[{"type": "paragraph", "children": [{"text": "Carmen Sinkovicz", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "BodyBalance Norderstedt", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Oststrasse 73c", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "22844 Norderstedt", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Deutschland", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tel.: +4915117690225", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "E-Mail: carmen@bodybalance-norderstedt.de", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Plattform der EU-Kommission zur Online-Streitbeilegung: https://ec.europa.eu/odr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir sind zur Teilnahme an einem Streitbeilegungsverfahren vor einer Verbraucherschlichtungsstelle weder verpflichtet noch bereit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Haftungsausschluss:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Haftung für Inhalte", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Inhalte unserer Seiten wurden mit größter Sorgfalt erstellt. Für die Richtigkeit, Vollständigkeit und Aktualität der Inhalte können wir jedoch keine Gewähr übernehmen. Als Diensteanbieter sind wir gemäß § 7 Abs.1 TMG für eigene Inhalte auf diesen Seiten nach den allgemeinen Gesetzen verantwortlich. Nach §§ 8 bis 10 TMG sind wir als Diensteanbieter jedoch nicht verpflichtet, übermittelte oder gespeicherte fremde Informationen zu überwachen oder nach Umständen zu forschen, die auf eine rechtswidrige Tätigkeit hinweisen. Verpflichtungen zur Entfernung oder Sperrung der Nutzung von Informationen nach den allgemeinen Gesetzen bleiben hiervon unberührt. Eine diesbezügliche Haftung ist jedoch erst ab dem Zeitpunkt der Kenntnis einer konkreten Rechtsverletzung möglich. Bei Bekanntwerden von entsprechenden Rechtsverletzungen werden wir diese Inhalte umgehend entfernen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Haftung für Links", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Unser Angebot enthält Links zu externen Webseiten Dritter, auf deren Inhalte wir keinen Einfluss haben. Deshalb können wir für diese fremden Inhalte auch keine Gewähr übernehmen. Für die Inhalte der verlinkten Seiten ist stets der jeweilige Anbieter oder Betreiber der Seiten verantwortlich. Die verlinkten Seiten wurden zum Zeitpunkt der Verlinkung auf mögliche Rechtsverstöße überprüft. Rechtswidrige Inhalte waren zum Zeitpunkt der Verlinkung nicht erkennbar. Eine permanente inhaltliche Kontrolle der verlinkten Seiten ist jedoch ohne konkrete Anhaltspunkte einer Rechtsverletzung nicht zumutbar. Bei Bekanntwerden von Rechtsverletzungen werden wir derartige Links umgehend entfernen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Urheberrecht", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die durch die Seitenbetreiber erstellten Inhalte und Werke auf diesen Seiten unterliegen dem deutschen Urheberrecht. Die Vervielfältigung, Bearbeitung, Verbreitung und jede Art der Verwertung außerhalb der Grenzen des Urheberrechtes bedürfen der schriftlichen Zustimmung des jeweiligen Autors bzw. Erstellers. Downloads und Kopien dieser Seite sind nur für den privaten, nicht kommerziellen Gebrauch gestattet. Soweit die Inhalte auf dieser Seite nicht vom Betreiber erstellt wurden, werden die Urheberrechte Dritter beachtet. Insbesondere werden Inhalte Dritter als solche gekennzeichnet. Sollten Sie trotzdem auf eine Urheberrechtsverletzung aufmerksam werden, bitten wir um einen entsprechenden Hinweis. Bei Bekanntwerden von Rechtsverletzungen werden wir derartige Inhalte umgehend entfernen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Impressum vom Impressum Generator der Kanzlei Hasselbach, Frankfurt", "type": "text"}]}]	2026-02-21 16:25:31.986	2026-02-21 16:37:06.793	2026-02-21 16:37:06.842	1	1	\N
\.


--
-- Data for Name: privacies; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.privacies (id, document_id, content, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	o7kogesp3mhewdy5d66jfby6	[{"type": "paragraph", "children": [{"text": "1) Einleitung und Kontaktdaten des Verantwortlichen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "1.1 Wir freuen uns, dass du unsere Website besuchst und bedanken uns für dein Interesse. Im Folgenden informieren wir dich über den Umgang mit deinen personenbezogenen Daten bei der Nutzung unserer Website. Personenbezogene Daten sind hierbei alle Daten, mit denen du persönlich identifiziert werden kannst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "1.2 Verantwortlicher für die Datenverarbeitung auf dieser Website im Sinne der Datenschutz-Grundverordnung (DSGVO) ist Carmen Sinkovicz, BodyBalance Norderstedt, Oststrasse 73c, 22844 Norderstedt, Deutschland, Tel.: +4915117690225, E-Mail: carmen@bodybalance-norderstedt.de. Der für die Verarbeitung von personenbezogenen Daten Verantwortliche ist diejenige natürliche oder juristische Person, die allein oder gemeinsam mit anderen über die Zwecke und Mittel der Verarbeitung von personenbezogenen Daten entscheidet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2) Datenerfassung beim Besuch unserer Website", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2.1 Bei der bloß informatorischen Nutzung unserer Website, also wenn du dich nicht registrierst oder uns anderweitig Informationen übermittelst, erheben wir nur solche Daten, die dein Browser an den Seitenserver übermittelt (sog. „Server-Logfiles“). Wenn du unsere Website aufrufst, erheben wir die folgenden Daten, die für uns technisch erforderlich sind, um dir die Website anzuzeigen:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Unsere besuchte Website", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Datum und Uhrzeit zum Zeitpunkt des Zugriffs", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Menge der gesendeten Daten in Byte", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Quelle/Verweis, von welchem du auf die Seite gelangtest", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Verwendeter Browser", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Verwendetes Betriebssystem", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Verwendete IP-Adresse (ggf.: in anonymisierter Form)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Verarbeitung erfolgt gemäß Art. 6 Abs. 1 lit. f DSGVO auf Basis unseres berechtigten Interesses an der Verbesserung der Stabilität und Funktionalität unserer Website. Eine Weitergabe oder anderweitige Verwendung der Daten findet nicht statt. Wir behalten uns allerdings vor, die Server-Logfiles nachträglich zu überprüfen, sollten konkrete Anhaltspunkte auf eine rechtswidrige Nutzung hinweisen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2.2 Diese Website nutzt aus Sicherheitsgründen und zum Schutz der Übertragung personenbezogener Daten und anderer vertraulicher Inhalte (z.B. Bestellungen oder Anfragen an uns) eine SSL-bzw. TLS-Verschlüsselung. Du kannst eine verschlüsselte Verbindung an der Zeichenfolge „https://“ und dem Schloss-Symbol in deiner Browserzeile erkennen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "3) Hosting & Content-Delivery-Network", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für das Hosting unserer Website und die Darstellung der Seiteninhalte nutzen wir einen Anbieter, der seine Leistungen selbst oder durch ausgewählte Sub-Unternehmer ausschließlich auf Servern innerhalb der Europäischen Union erbringt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sämtliche auf unserer Website erhobenen Daten werden auf diesen Servern verarbeitet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir haben mit dem Anbieter einen Auftragsverarbeitungsvertrag geschlossen, der den Schutz der Daten unserer Seitenbesucher sicherstellt und eine unberechtigte Weitergabe an Dritte untersagt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "4) Cookies", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Um den Besuch unserer Website attraktiv zu gestalten und die Nutzung bestimmter Funktionen zu ermöglichen, verwenden wir Cookies, also kleine Textdateien, die auf deinem Endgerät abgelegt werden. Teilweise werden diese Cookies nach Schließen des Browsers automatisch wieder gelöscht (sog. „Session-Cookies“), teilweise verbleiben diese Cookies länger auf deinem Endgerät und ermöglichen das Speichern von Seiteneinstellungen (sog. „persistente Cookies“). Im letzteren Fall kannst du die Speicherdauer der Übersicht zu den Cookie-Einstellungen deines Webbrowsers entnehmen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sofern durch einzelne von uns eingesetzte Cookies auch personenbezogene Daten verarbeitet werden, erfolgt die Verarbeitung gemäß Art. 6 Abs. 1 lit. b DSGVO entweder zur Durchführung des Vertrages, gemäß Art. 6 Abs. 1 lit. a DSGVO im Falle einer erteilten Einwilligung oder gemäß Art. 6 Abs. 1 lit. f DSGVO zur Wahrung unserer berechtigten Interessen an der bestmöglichen Funktionalität der Website sowie einer kundenfreundlichen und effektiven Ausgestaltung des Seitenbesuchs.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du kannst deinen Browser so einstellen, dass du über das Setzen von Cookies informiert wirst und einzeln über deren Annahme entscheiden oder die Annahme von Cookies für bestimmte Fälle oder generell ausschließen kannst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bitte beachte, dass bei Nichtannahme von Cookies die Funktionalität unserer Website eingeschränkt sein kann.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "5) Kontaktaufnahme", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "5.1 WhatsApp-Business", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir bieten dir die Möglichkeit, mit uns über den Nachrichtendienst WhatsApp der WhatsApp Ireland Limited, 4 Grand Canal Square, Grand Canal Harbour, Dublin 2, Irland, in Kontakt zu treten. Hierfür verwenden wir die sog. „Business-Version“ von WhatsApp.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sofern du uns anlässlich eines konkreten Geschäfts (beispielsweise einer getätigten Bestellung) per WhatsApp kontaktierst, speichern und verwenden wir die von dir bei WhatsApp genutzte Mobilfunknummer sowie – falls bereitgestellt – deinen Vor- und Nachnamen gemäß Art. 6 Abs. 1 lit. b. DSGVO zur Bearbeitung und Beantwortung deines Anliegens. Auf Basis derselben Rechtsgrundlage werden wir dich per WhatsApp gegebenenfalls um die Bereitstellung weiterer Daten (Bestellnummer, Kundennummer, Anschrift oder E-Mailadresse) bitten, um deine Anfrage einem bestimmten Vorgang zuordnen zu können.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Nutzt Du unseren WhatsApp-Kontakt für allgemeine Anfragen (etwa zum Leistungsspektrum, zu Verfügbarkeiten oder zu unserem Internetauftritt) speichern und verwenden wir die von dir bei WhatsApp genutzte Mobilfunknummer sowie – falls bereitgestellt – deinen Vor- und Nachnamen gemäß Art. 6 Abs. 1 lit. f DSGVO auf Basis unseres berechtigten Interesses an der effizienten und zeitnahen Bereitstellung der gewünschten Informationen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Deine Daten werden stets nur zur Beantwortung deines Anliegens per WhatsApp verwendet. Eine Weitergabe an Dritte findet nicht statt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bitte beachte, dass WhatsApp Business Zugriff auf das Adressbuch des von uns hierfür verwendeten mobilen Endgeräts erhält und im Adressbuch gespeicherte Telefonnummern automatisch an einen Server des Mutterkonzerns Meta Platforms Inc. in den USA überträgt. Für den Betrieb unseres WhatsApp-Business-Kontos verwenden wir ein mobiles Endgerät, in dessen Adressbuch ausschließlich die WhatsApp-Kontaktdaten solcher Nutzer gespeichert werden, die mit uns per WhatsApp auch in Kontakt getreten sind.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Hierdurch wird sichergestellt, dass jede Person, deren WhatsApp-Kontaktdaten in unserem Adressbuch gespeichert sind, bereits bei erstmaliger Nutzung der App auf seinem Gerät durch Akzeptanz der WhatsApp-Nutzungsbedingungen in die Übermittlung seiner WhatsApp-Telefonnummer aus den Adressbüchern seiner Chat-Kontakte gemäß Art. 6 Abs. 1 lit. a DSGVO eingewilligt hat. Eine Übermittlung von Daten solcher Nutzer, die WhatsApp nicht verwenden und/oder uns nicht über WhatsApp kontaktiert haben, wird insofern ausgeschlossen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Zweck und Umfang der Datenerhebung und die weitere Verarbeitung und Nutzung der Daten durch WhatsApp sowie deine diesbezüglichen Rechte und Einstellungsmöglichkeiten zum Schutz deiner Privatsphäre entnimmst Du bitte den Datenschutzhinweisen von WhatsApp: https://www.whatsapp.com/legal/?eea=1#privacy-policy", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Im Rahmen der oben genannten Verarbeitungen kann es zu Datenübertragungen an Server von Meta Platforms Inc. in den USA kommen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "5.2 Im Rahmen der Kontaktaufnahme mit uns (z.B. per Kontaktformular oder E-Mail) werden personenbezogene Daten erhoben. Welche Daten im Falle der Nutzung eines Kontaktformulars erhoben werden, ist aus dem jeweiligen Kontaktformular ersichtlich. Diese Daten werden ausschließlich zum Zweck der Beantwortung deines Anliegens bzw. für die Kontaktaufnahme und die damit verbundene technische Administration gespeichert und verwendet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Rechtsgrundlage für die Verarbeitung dieser Daten ist unser berechtigtes Interesse an der Beantwortung deines Anliegens gemäß Art. 6 Abs. 1 lit. f DSGVO. Zielt deine Kontaktierung auf den Abschluss eines Vertrages ab, so ist zusätzliche Rechtsgrundlage für die Verarbeitung Art. 6 Abs. 1 lit. b DSGVO. Deine Daten werden nach abschließender Bearbeitung deiner Anfrage gelöscht. Dies ist der Fall, wenn sich aus den Umständen entnehmen lässt, dass der betroffene Sachverhalt abschließend geklärt ist und sofern keine gesetzlichen Aufbewahrungspflichten entgegenstehen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "6) Registrierung beim Portal bzw. Forum", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du kannst dich auf unserer Website unter Angabe von personenbezogenen Daten registrieren. Welche personenbezogenen Daten für die Registrierung verarbeitet werden, ergibt sich aus der Eingabemaske, die für die Registrierung verwendet wird. Wir verwenden für die Registrierung das sog. Double-opt-in-Verfahren, d.h. deine Registrierung ist erst abgeschlossen, wenn du zuvor deine Anmeldung über eine dir zu diesem Zweck zugesandte Bestätigungs-E-Mail durch Klick auf den darin enthaltenen Link bestätigt hast. Falls deine diesbezügliche Bestätigung nicht binnen 24 Stunden erfolgt, wird deine Anmeldung automatisch aus unserer Datenbank gelöscht. Die Angabe der zuvor genannten Daten ist verpflichtend. Alle weiteren Informationen kannst du freiwillig durch Nutzung unseres Portals bereitstellen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du unser Portal nutzt, speichern wir deine zur Vertragserfüllung erforderlichen Daten, auch evtl. Angaben zur Zahlungsweise, bis du deinen Zugang endgültig löschst. Weiterhin speichern wir die von dir angegebenen freiwilligen Daten für die Zeit deiner Nutzung des Portals, soweit du diese nicht zuvor löschst. Alle Angaben kannst du im geschützten Kundenbereich verwalten und ändern. Rechtsgrundlage ist Art. 6 Abs. 1 lit. f DSGVO.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Darüber hinaus speichern wir alle von dir veröffentlichten Inhalte (wie z.B. öffentliche Beiträge, Pinnwandeinträge, Gästebucheintragungen, etc.), um die Website zu betreiben. Wir haben ein berechtigtes Interesse an der Bereitstellung der Website mit dem vollständigen User-Generated-Content. Die Rechtsgrundlage hierfür ist Art. 6 Abs. 1 lit. f DSGVO. Wenn du deinen Account löschst, bleiben deine öffentlichen Äußerungen, insbesondere im Forum, weiterhin für alle Leser sichtbar, dein Account ist jedoch nicht mehr abrufbar. Alle übrigen Daten werden in diesem Fall gelöscht.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "7) Nutzung von Kundendaten zur Direktwerbung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "7.1 Anmeldung zu unserem E-Mail-Newsletter", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du dich zu unserem E-Mail Newsletter anmeldest, übersenden wir dir regelmäßig Informationen zu unseren Angeboten. Pflichtangabe für die Übersendung des Newsletters ist allein deine E-Mailadresse. Die Angabe weiterer Daten ist freiwillig und wird verwendet, um dich persönlich ansprechen zu können. Für den Versand des Newsletters verwenden wir das sog. Double Opt-in Verfahren. Dies bedeutet, dass wir dir erst dann einen E-Mail Newsletter übermitteln werden, wenn du uns ausdrücklich bestätigt hast, dass du in den Empfang von Newsletter einwilligst. Wir schicken dir dann eine Bestätigungs-E-Mail, mit der du gebeten wirst, durch Anklicken eines entsprechenden Links zu bestätigen, dass du künftig den Newsletter erhalten willst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mit der Aktivierung des Bestätigungslinks erteilst du uns deine Einwilligung für die Nutzung deiner personenbezogenen Daten gemäß Art. 6 Abs. 1 lit. a DSGVO. Bei der Anmeldung zum Newsletter speichern wir deine vom Internet Service-Provider (ISP) eingetragene IP-Adresse sowie das Datum und die Uhrzeit der Anmeldung, um einen möglichen Missbrauch deiner E-Mail-Adresse zu einem späteren Zeitpunkt nachvollziehen zu können. Die von uns bei der Anmeldung zum Newsletter erhobenen Daten werden ausschließlich für Zwecke der werblichen Ansprache im Wege des Newsletters benutzt. Du kannst den Newsletter jederzeit über den dafür vorgesehenen Link im Newsletter oder durch entsprechende Nachricht an den eingangs genannten Verantwortlichen abbestellen. Nach erfolgter Abmeldung wird deine E-Mailadresse unverzüglich in unserem Newsletter-Verteiler gelöscht, soweit du nicht ausdrücklich in eine weitere Nutzung deiner Daten eingewilligt hast oder wir uns eine darüberhinausgehende Datenverwendung vorbehalten, die gesetzlich erlaubt ist und über die wir dich in dieser Erklärung informieren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "7.2 Versand des E-Mail-Newsletters an Bestandskunden", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du uns deine E-Mailadresse beim Kauf von Waren bzw. Dienstleistungen zur Verfügung gestellt hast, behalten wir uns vor, dir regelmäßig Angebote zu ähnlichen Waren bzw. Dienstleistungen, wie den bereits gekauften, aus unserem Sortiment per E-Mail zuzusenden. Hierfür müssen wir gemäß § 7 Abs. 3 UWG keine gesonderte Einwilligung von dir einholen. Die Datenverarbeitung erfolgt insoweit allein auf Basis unseres berechtigten Interesses an personalisierter Direktwerbung gemäß Art. 6 Abs. 1 lit. f DSGVO. Hast du der Nutzung deiner E-Mailadresse zu diesem Zweck anfänglich widersprochen, findet ein Mailversand unsererseits nicht statt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du bist berechtigt, der Nutzung deiner E-Mailadresse zu dem vorbezeichneten Werbezweck jederzeit mit Wirkung für die Zukunft durch eine Mitteilung an den zu Beginn genannten Verantwortlichen zu widersprechen. Hierfür fallen für dich lediglich Übermittlungskosten nach den Basistarifen an. Nach Eingang deines Widerspruchs wird die Nutzung deiner E-Mailadresse zu Werbezwecken unverzüglich eingestellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "8) Webanalysedienste", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Google Tag Manager", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Website nutzt den „Google Tag Manager“, einen Dienst des folgenden Anbieters: Google Ireland Limited, Gordon House, Barrow Street, Dublin 4, Irland (nachfolgend: „Google“).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Der Google Tag Manager bietet eine technische Grundlage dafür, diverse Webanwendungen, darunter auch Tracking- und Analysedienste, zu bündeln und über eine einheitliche Benutzeroberfläche kalibrieren, steuern und an Bedingungen knüpfen zu können. Der Google Tag Manager selbst speichert keine Informationen auf Nutzerendgeräten oder liest diese aus. Auch nimmt der Dienst keine eigenständigen Datenanalysen vor. Allerdings wird durch den Google Tag Manager bei Seitenaufruf deine IP-Adresse an Google übertragen und dort gegebenenfalls gespeichert. Auch eine Übermittlung an Server von Google LLC. in den USA ist möglich.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Verarbeitung wird nur dann vollzogen, wenn du uns gemäß Art. 6 Abs. 1 lit. a DSGVO dazu deine ausdrückliche Einwilligung erteilt hast. Ohne diese Einwilligungserteilung unterbleibt der Einsatz von Google Tag Manager während deines Seitenbesuchs. Du kannst deine erteilte Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen. Um deinen Widerruf auszuüben, deaktiviere diesen Dienst bitte in dem auf der Webseite bereitgestellten „Cookie-Consent-Tool“.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir haben mit dem Anbieter einen Auftragsverarbeitungsvertrag geschlossen, der den Schutz der Daten unserer Seitenbesucher sicherstellt und eine unberechtigte Weitergabe an Dritte untersagt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Weitere rechtliche Hinweise zu Google Tag Manager findest du unter https://policies.google.com/privacy?hl=de&gl=de.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9) Seitenfunktionalitäten", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9.1 Youtube", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Website nutzt Plugins zur Anzeige und Wiedergabe von Videos des folgenden Anbieters: Google Ireland Limited, Gordon House, 4 Barrow St, Dublin, D04 E5W5, Irland", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Daten können zudem übermittelt werden an: Google LLC., USA", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du eine Seite unseres Internetauftritts aufrufst, die ein solches Plugin enthält, stellt dein Browser eine direkte Verbindung zu den Servern des Anbieters her, um das Plugin zu laden. Hierbei werden bestimmte Informationen, einschließlich deiner IP-Adresse, an den Anbieter übermittelt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wird die Wiedergabe eingebetteter Videos über das Plugin gestartet, setzt der Anbieter zudem Cookies ein, um Informationen über das Nutzerverhalten zu sammeln, Wiedergabestatistiken zu erstellen und missbräuchliches Verhalten zu unterbinden.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bist du während deines Seitenbesuchs in einem Nutzerkonto beim Anbieter eingeloggt, werden deine Daten beim Klick auf ein Video direkt deinem Konto zugeordnet. Wenn du die Zuordnung zu deinem Konto nicht wünschst, musst du dich vor Betätigung der Wiedergabeschaltfläche ausloggen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Alle vorgenannten Verarbeitungen, insbesondere das Setzen von Cookies für das Auslesen von Informationen auf dem verwendeten Endgerät, erfolgen nur, wenn du uns hierzu deine ausdrückliche Einwilligung gem. Art. 6 Abs. 1 lit. a DSGVO erteilt hast. Die erteilte Einwilligung kannst du jederzeit mit Wirkung für die Zukunft widerrufen, indem du diesen Dienst über das auf der Webseite bereitgestellte „Cookie-Consent-Tool“ deaktivierst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9.2 Google Maps", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Webseite nutzt einen Online-Kartendienst des folgenden Anbieters: Google Maps (API) von Google Ireland Limited, Gordon House, 4 Barrow St, Dublin, D04 E5W5, Irland (“Google”).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Google Maps ist ein Webdienst zur Darstellung von interaktiven (Land-)Karten, um geographische Informationen visuell darzustellen. Über die Nutzung dieses Dienstes wird dir unser Standort angezeigt und eine etwaige Anfahrt erleichtert.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bereits beim Aufrufen derjenigen Unterseiten, in die die Karte von Google Maps eingebunden ist, werden Informationen über deine Nutzung unserer Website (wie z.B. deine IP-Adresse) an Server von Google übertragen und dort gespeichert, hierbei kann es auch zu einer Übermittlung an die Server der Google LLC. in den USA kommen. Dies erfolgt unabhängig davon, ob Google ein Nutzerkonto bereitstellt, über das du eingeloggt bist oder ob ein Nutzerkonto besteht. Wenn du bei Google eingeloggt bist, werden deine Daten direkt deinem Konto zugeordnet. Wenn du die Zuordnung mit deinem Profil bei Google nicht wünschst, musst du dich vor Aktivierung des Buttons ausloggen. Google speichert deine Daten (selbst für nicht eingeloggte Nutzer) als Nutzungsprofile und wertet diese aus.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Erhebung, Speicherung und die Auswertung erfolgen gemäß Art. 6 Abs. 1 lit. f DSGVO auf Basis des berechtigten Interesses von Google an der Einblendung personalisierter Werbung, Marktforschung und/oder der bedarfsgerechten Gestaltung von Google-Websites. Dir steht ein Widerspruchsrecht gegen die Bildung dieser Nutzerprofile zu, wobei du dich für dessen Ausübung an Google wenden musst. Wenn du mit der künftigen Übermittlung deiner Daten an Google im Rahmen der Nutzung von Google Maps nicht einverstanden bist, besteht auch die Möglichkeit, den Webdienst von Google Maps vollständig zu deaktivieren, indem du die Anwendung JavaScript in deinem Browser ausschaltest. Google Maps und damit auch die Kartenanzeige auf dieser Internetseite kann dann nicht genutzt werden.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Soweit rechtlich erforderlich, haben wir zur vorstehend dargestellten Verarbeitung deiner Daten deine Einwilligung gemäß Art. 6 Abs. 1 lit. a DSGVO eingeholt. Du kannst deine erteilte Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen. Um deinen Widerruf auszuüben, befolge bitte die vorstehend geschilderte Möglichkeit zur Vornahme eines Widerspruchs.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Weitere Hinweise zum Datenschutz von Google finden sich hier: https://business.safety.google/intl/de/privacy/", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9.3 Google Web Fonts", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Seite nutzt zur einheitlichen Darstellung von Schriftarten sogenannte Web Fonts des folgenden Anbieters: Google Ireland Limited, Gordon House, 4 Barrow St, Dublin, D04 E5W5, Irland", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Beim Aufruf einer Seite lädt dein Browser die benötigten Web Fonts in deinen Browser-Cache, um Texte und Schriftarten korrekt anzuzeigen und stellt eine direkte Verbindung zu den Servern des Anbieters her. Hierbei werden bestimmte Browserinformationen, einschließlich deiner IP-Adresse, an den Anbieter übermittelt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Daten können zudem übermittelt werden an: Google LLC, USA", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Verarbeitung von personenbezogenen Daten im Zuge der Verbindungsaufnahme mit dem Anbieter der Schriftarten wird nur dann vollzogen, wenn du uns gemäß Art. 6 Abs. 1 lit. a DSGVO dazu deine ausdrückliche Einwilligung erteilt hast. Du kannst deine erteilte Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen, indem du diesen Dienst über das auf der Webseite bereitgestellte „Cookie-Consent-Tool“ deaktivierst. Falls dein Browser keine Web Fonts unterstützt, wird eine Standardschrift von deinem Computer genutzt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9.4 Cloudflare Turnstile", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Auf dieser Website verwenden wir den CAPTCHA-Dienst des folgenden Anbieters: Cloudflare, Inc., 101 Townsend St. San Francisco, CA 94107, USA", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Der Dienst prüft, ob eine Eingabe durch eine natürliche Person oder missbräuchlich durch maschinelle und automatisierte Verarbeitung erfolgt, und blockiert Spam, DDoS-Attacken sowie ähnliche automatisierte Schadzugriffe. Um sicherzustellen, dass eine Handlung von einem Menschen und nicht von einem automatisierten Bot vorgenommen wird, erhebt Cloudflare Turnstile die IP-Adresse des verwendeten Endgeräts, Erkennungsdaten des verwendeten Browser- und Betriebssystem-Typs sowie Datum und Dauer des Besuchs und übermittelt diese zur Auswertung an Server des Anbieters.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Rechtsgrundlage ist unser berechtigtes Interesse an der Feststellung der individuellen Eigenverantwortung im Internet und der Vermeidung von Missbrauch und Spam gemäß Art. 6 Abs. 1 lit. f DSGVO.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir haben mit dem Anbieter einen Auftragsverarbeitungsvertrag abgeschlossen, der den Schutz der Daten unserer Seitenbesucher sicherstellt und eine unberechtigte Weitergabe an Dritte untersagt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "10) Tools und Sonstiges", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Cookie-Consent-Tool", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Website nutzt zur Einholung wirksamer Nutzereinwilligungen für einwilligungspflichtige Cookies und cookie-basierte Anwendungen ein sog. „Cookie-Consent-Tool“. Das „Cookie-Consent-Tool“ wird dir bei Seitenaufruf in Form einer interaktiven Benutzeroberfläche angezeigt, auf welcher du per Häkchensetzung Einwilligungen für bestimmte Cookies und/oder cookie-basierte Anwendungen erteilen kannst. Hierbei werden durch den Einsatz des Tools alle einwilligungspflichtigen Cookies/Dienste nur dann geladen, wenn du entsprechende Einwilligungen per Häkchensetzung erteilst. So wird sichergestellt, dass nur im Falle einer erteilten Einwilligung derartige Cookies auf deinem jeweiligen Endgerät gesetzt werden.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Das Tool setzt technisch notwendige Cookies, um deine Cookie-Präferenzen zu speichern. Personenbezogene Nutzerdaten werden hierbei grundsätzlich nicht verarbeitet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Kommt es im Einzelfall zum Zwecke der Speicherung, Zuordnung oder Protokollierung von Cookie-Einstellungen doch zur Verarbeitung personenbezogener Daten (wie etwa der IP-Adresse), erfolgt diese gemäß Art. 6 Abs. 1 lit. f DSGVO auf Basis unseres berechtigten Interesses an einem rechtskonformen, nutzerspezifischen und nutzerfreundlichen Einwilligungsmanagement für Cookies und mithin an einer rechtskonformen Ausgestaltung unseres Internetauftritts.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Weitere Rechtsgrundlage für die Verarbeitung ist ferner Art. 6 Abs. 1 lit. c DSGVO. Wir unterliegen als Verantwortliche der rechtlichen Verpflichtung, den Einsatz technisch nicht notwendiger Cookies von der jeweiligen Nutzereinwilligung abhängig zu machen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Soweit erforderlich, haben wir mit dem Anbieter einen Auftragsverarbeitungsvertrag geschlossen, der den Schutz der Daten unserer Seitenbesucher sicherstellt und eine unberechtigte Weitergabe an Dritte untersagt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Weitere Informationen zum Betreiber und den Einstellungsmöglichkeiten des Cookie-Consent-Tools findest du direkt in der entsprechenden Benutzeroberfläche auf unserer Website.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "11) Rechte des Betroffenen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "11.1 Das geltende Datenschutzrecht gewährt dir gegenüber uns als Verantwortlichen hinsichtlich der Verarbeitung deiner personenbezogenen Daten die nachstehenden Betroffenenrechte (Auskunfts- und Interventionsrechte), wobei für die jeweiligen Ausübungsvoraussetzungen auf die angeführte Rechtsgrundlage verwiesen wird:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Auskunftsrecht gemäß Art. 15 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Berichtigung gemäß Art. 16 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Löschung gemäß Art. 17 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Einschränkung der Verarbeitung gemäß Art. 18 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Unterrichtung gemäß Art. 19 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Datenübertragbarkeit gemäß Art. 20 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Widerruf erteilter Einwilligungen gemäß Art. 7 Abs. 3 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Beschwerde gemäß Art. 77 DSGVO.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "11.2 WIDERSPRUCHSRECHT", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "WENN WIR IM RAHMEN EINER INTERESSENABWÄGUNG DEINE PERSONENBEZOGENEN DATEN AUFGRUND UNSERES ÜBERWIEGENDEN BERECHTIGTEN INTERESSES VERARBEITEN, HAST DU DAS JEDERZEITIGE RECHT, AUS GRÜNDEN, DIE SICH AUS DEINER BESONDEREN SITUATION ERGEBEN, GEGEN DIESE VERARBEITUNG WIDERSPRUCH MIT WIRKUNG FÜR DIE ZUKUNFT EINZULEGEN.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "MACHST DU VON DEINEM WIDERSPRUCHSRECHT GEBRAUCH, BEENDEN WIR DIE VERARBEITUNG DER BETROFFENEN DATEN. EINE WEITERVERARBEITUNG BLEIBT ABER VORBEHALTEN, WENN WIR ZWINGENDE SCHUTZWÜRDIGE GRÜNDE FÜR DIE VERARBEITUNG NACHWEISEN KÖNNEN, DIE DEINE INTERESSEN, GRUNDRECHTE UND GRUNDFREIHEITEN ÜBERWIEGEN, ODER WENN DIE VERARBEITUNG DER GELTENDMACHUNG, AUSÜBUNG ODER VERTEIDIGUNG VON RECHTSANSPRÜCHEN DIENT.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "WERDEN DEINE PERSONENBEZOGENEN DATEN VON UNS VERARBEITET, UM DIREKTWERBUNG ZU BETREIBEN, HAST DU DAS RECHT, JEDERZEIT WIDERSPRUCH GEGEN DIE VERARBEITUNG DIR BETREFFENDER PERSONENBEZOGENER DATEN ZUM ZWECKE DERARTIGER WERBUNG EINZULEGEN. DU KANNST DEN WIDERSPRUCH WIE OBEN BESCHRIEBEN AUSÜBEN.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "MACHST DU VON DEINEM WIDERSPRUCHSRECHT GEBRAUCH, BEENDEN WIR DIE VERARBEITUNG DER BETROFFENEN DATEN ZU DIREKTWERBEZWECKEN.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "12) Dauer der Speicherung personenbezogener Daten", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Dauer der Speicherung von personenbezogenen Daten bemisst sich anhand der jeweiligen Rechtsgrundlage, am Verarbeitungszweck und – sofern einschlägig – zusätzlich anhand der jeweiligen gesetzlichen Aufbewahrungsfrist (z.B. handels- und steuerrechtliche Aufbewahrungsfristen).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bei der Verarbeitung von personenbezogenen Daten auf Grundlage einer ausdrücklichen Einwilligung gemäß Art. 6 Abs. 1 lit. a DSGVO werden die betroffenen Daten so lange gespeichert, bis du deine Einwilligung widerrufst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Existieren gesetzliche Aufbewahrungsfristen für Daten, die im Rahmen rechtsgeschäftlicher bzw. rechtsgeschäftsähnlicher Verpflichtungen auf der Grundlage von Art. 6 Abs. 1 lit. b DSGVO verarbeitet werden, werden diese Daten nach Ablauf der Aufbewahrungsfristen routinemäßig gelöscht, sofern sie nicht mehr zur Vertragserfüllung oder Vertragsanbahnung erforderlich sind und/oder unsererseits kein berechtigtes Interesse an der Weiterspeicherung fortbesteht.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bei der Verarbeitung von personenbezogenen Daten auf Grundlage von Art. 6 Abs. 1 lit. f DSGVO werden diese Daten so lange gespeichert, bis du dein Widerspruchsrecht nach Art. 21 Abs. 1 DSGVO ausübst, es sei denn, wir können zwingende schutzwürdige Gründe für die Verarbeitung nachweisen, die deine Interessen, Rechte und Freiheiten überwiegen, oder die Verarbeitung dient der Geltendmachung, Ausübung oder Verteidigung von Rechtsansprüchen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bei der Verarbeitung von personenbezogenen Daten zum Zwecke der Direktwerbung auf Grundlage von Art. 6 Abs. 1 lit. f DSGVO werden diese Daten so lange gespeichert, bis du dein Widerspruchsrecht nach Art. 21 Abs. 2 DSGVO ausübst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sofern sich aus den sonstigen Informationen dieser Erklärung über spezifische Verarbeitungssituationen nichts anderes ergibt, werden gespeicherte personenbezogene Daten im Übrigen dann gelöscht, wenn sie für die Zwecke, für die sie erhoben oder auf sonstige Weise verarbeitet wurden, nicht mehr notwendig sind.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "© IT-Recht Kanzlei", "type": "text"}]}]	2026-02-21 16:24:44.345	2026-02-21 16:38:17.308	\N	1	1	\N
4	o7kogesp3mhewdy5d66jfby6	[{"type": "paragraph", "children": [{"text": "1) Einleitung und Kontaktdaten des Verantwortlichen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "1.1 Wir freuen uns, dass du unsere Website besuchst und bedanken uns für dein Interesse. Im Folgenden informieren wir dich über den Umgang mit deinen personenbezogenen Daten bei der Nutzung unserer Website. Personenbezogene Daten sind hierbei alle Daten, mit denen du persönlich identifiziert werden kannst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "1.2 Verantwortlicher für die Datenverarbeitung auf dieser Website im Sinne der Datenschutz-Grundverordnung (DSGVO) ist Carmen Sinkovicz, BodyBalance Norderstedt, Oststrasse 73c, 22844 Norderstedt, Deutschland, Tel.: +4915117690225, E-Mail: carmen@bodybalance-norderstedt.de. Der für die Verarbeitung von personenbezogenen Daten Verantwortliche ist diejenige natürliche oder juristische Person, die allein oder gemeinsam mit anderen über die Zwecke und Mittel der Verarbeitung von personenbezogenen Daten entscheidet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2) Datenerfassung beim Besuch unserer Website", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2.1 Bei der bloß informatorischen Nutzung unserer Website, also wenn du dich nicht registrierst oder uns anderweitig Informationen übermittelst, erheben wir nur solche Daten, die dein Browser an den Seitenserver übermittelt (sog. „Server-Logfiles“). Wenn du unsere Website aufrufst, erheben wir die folgenden Daten, die für uns technisch erforderlich sind, um dir die Website anzuzeigen:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Unsere besuchte Website", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Datum und Uhrzeit zum Zeitpunkt des Zugriffs", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Menge der gesendeten Daten in Byte", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Quelle/Verweis, von welchem du auf die Seite gelangtest", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Verwendeter Browser", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Verwendetes Betriebssystem", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Verwendete IP-Adresse (ggf.: in anonymisierter Form)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Verarbeitung erfolgt gemäß Art. 6 Abs. 1 lit. f DSGVO auf Basis unseres berechtigten Interesses an der Verbesserung der Stabilität und Funktionalität unserer Website. Eine Weitergabe oder anderweitige Verwendung der Daten findet nicht statt. Wir behalten uns allerdings vor, die Server-Logfiles nachträglich zu überprüfen, sollten konkrete Anhaltspunkte auf eine rechtswidrige Nutzung hinweisen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2.2 Diese Website nutzt aus Sicherheitsgründen und zum Schutz der Übertragung personenbezogener Daten und anderer vertraulicher Inhalte (z.B. Bestellungen oder Anfragen an uns) eine SSL-bzw. TLS-Verschlüsselung. Du kannst eine verschlüsselte Verbindung an der Zeichenfolge „https://“ und dem Schloss-Symbol in deiner Browserzeile erkennen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "3) Hosting & Content-Delivery-Network", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für das Hosting unserer Website und die Darstellung der Seiteninhalte nutzen wir einen Anbieter, der seine Leistungen selbst oder durch ausgewählte Sub-Unternehmer ausschließlich auf Servern innerhalb der Europäischen Union erbringt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sämtliche auf unserer Website erhobenen Daten werden auf diesen Servern verarbeitet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir haben mit dem Anbieter einen Auftragsverarbeitungsvertrag geschlossen, der den Schutz der Daten unserer Seitenbesucher sicherstellt und eine unberechtigte Weitergabe an Dritte untersagt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "4) Cookies", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Um den Besuch unserer Website attraktiv zu gestalten und die Nutzung bestimmter Funktionen zu ermöglichen, verwenden wir Cookies, also kleine Textdateien, die auf deinem Endgerät abgelegt werden. Teilweise werden diese Cookies nach Schließen des Browsers automatisch wieder gelöscht (sog. „Session-Cookies“), teilweise verbleiben diese Cookies länger auf deinem Endgerät und ermöglichen das Speichern von Seiteneinstellungen (sog. „persistente Cookies“). Im letzteren Fall kannst du die Speicherdauer der Übersicht zu den Cookie-Einstellungen deines Webbrowsers entnehmen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sofern durch einzelne von uns eingesetzte Cookies auch personenbezogene Daten verarbeitet werden, erfolgt die Verarbeitung gemäß Art. 6 Abs. 1 lit. b DSGVO entweder zur Durchführung des Vertrages, gemäß Art. 6 Abs. 1 lit. a DSGVO im Falle einer erteilten Einwilligung oder gemäß Art. 6 Abs. 1 lit. f DSGVO zur Wahrung unserer berechtigten Interessen an der bestmöglichen Funktionalität der Website sowie einer kundenfreundlichen und effektiven Ausgestaltung des Seitenbesuchs.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du kannst deinen Browser so einstellen, dass du über das Setzen von Cookies informiert wirst und einzeln über deren Annahme entscheiden oder die Annahme von Cookies für bestimmte Fälle oder generell ausschließen kannst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bitte beachte, dass bei Nichtannahme von Cookies die Funktionalität unserer Website eingeschränkt sein kann.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "5) Kontaktaufnahme", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "5.1 WhatsApp-Business", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir bieten dir die Möglichkeit, mit uns über den Nachrichtendienst WhatsApp der WhatsApp Ireland Limited, 4 Grand Canal Square, Grand Canal Harbour, Dublin 2, Irland, in Kontakt zu treten. Hierfür verwenden wir die sog. „Business-Version“ von WhatsApp.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sofern du uns anlässlich eines konkreten Geschäfts (beispielsweise einer getätigten Bestellung) per WhatsApp kontaktierst, speichern und verwenden wir die von dir bei WhatsApp genutzte Mobilfunknummer sowie – falls bereitgestellt – deinen Vor- und Nachnamen gemäß Art. 6 Abs. 1 lit. b. DSGVO zur Bearbeitung und Beantwortung deines Anliegens. Auf Basis derselben Rechtsgrundlage werden wir dich per WhatsApp gegebenenfalls um die Bereitstellung weiterer Daten (Bestellnummer, Kundennummer, Anschrift oder E-Mailadresse) bitten, um deine Anfrage einem bestimmten Vorgang zuordnen zu können.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Nutzt Du unseren WhatsApp-Kontakt für allgemeine Anfragen (etwa zum Leistungsspektrum, zu Verfügbarkeiten oder zu unserem Internetauftritt) speichern und verwenden wir die von dir bei WhatsApp genutzte Mobilfunknummer sowie – falls bereitgestellt – deinen Vor- und Nachnamen gemäß Art. 6 Abs. 1 lit. f DSGVO auf Basis unseres berechtigten Interesses an der effizienten und zeitnahen Bereitstellung der gewünschten Informationen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Deine Daten werden stets nur zur Beantwortung deines Anliegens per WhatsApp verwendet. Eine Weitergabe an Dritte findet nicht statt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bitte beachte, dass WhatsApp Business Zugriff auf das Adressbuch des von uns hierfür verwendeten mobilen Endgeräts erhält und im Adressbuch gespeicherte Telefonnummern automatisch an einen Server des Mutterkonzerns Meta Platforms Inc. in den USA überträgt. Für den Betrieb unseres WhatsApp-Business-Kontos verwenden wir ein mobiles Endgerät, in dessen Adressbuch ausschließlich die WhatsApp-Kontaktdaten solcher Nutzer gespeichert werden, die mit uns per WhatsApp auch in Kontakt getreten sind.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Hierdurch wird sichergestellt, dass jede Person, deren WhatsApp-Kontaktdaten in unserem Adressbuch gespeichert sind, bereits bei erstmaliger Nutzung der App auf seinem Gerät durch Akzeptanz der WhatsApp-Nutzungsbedingungen in die Übermittlung seiner WhatsApp-Telefonnummer aus den Adressbüchern seiner Chat-Kontakte gemäß Art. 6 Abs. 1 lit. a DSGVO eingewilligt hat. Eine Übermittlung von Daten solcher Nutzer, die WhatsApp nicht verwenden und/oder uns nicht über WhatsApp kontaktiert haben, wird insofern ausgeschlossen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Zweck und Umfang der Datenerhebung und die weitere Verarbeitung und Nutzung der Daten durch WhatsApp sowie deine diesbezüglichen Rechte und Einstellungsmöglichkeiten zum Schutz deiner Privatsphäre entnimmst Du bitte den Datenschutzhinweisen von WhatsApp: https://www.whatsapp.com/legal/?eea=1#privacy-policy", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Im Rahmen der oben genannten Verarbeitungen kann es zu Datenübertragungen an Server von Meta Platforms Inc. in den USA kommen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "5.2 Im Rahmen der Kontaktaufnahme mit uns (z.B. per Kontaktformular oder E-Mail) werden personenbezogene Daten erhoben. Welche Daten im Falle der Nutzung eines Kontaktformulars erhoben werden, ist aus dem jeweiligen Kontaktformular ersichtlich. Diese Daten werden ausschließlich zum Zweck der Beantwortung deines Anliegens bzw. für die Kontaktaufnahme und die damit verbundene technische Administration gespeichert und verwendet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Rechtsgrundlage für die Verarbeitung dieser Daten ist unser berechtigtes Interesse an der Beantwortung deines Anliegens gemäß Art. 6 Abs. 1 lit. f DSGVO. Zielt deine Kontaktierung auf den Abschluss eines Vertrages ab, so ist zusätzliche Rechtsgrundlage für die Verarbeitung Art. 6 Abs. 1 lit. b DSGVO. Deine Daten werden nach abschließender Bearbeitung deiner Anfrage gelöscht. Dies ist der Fall, wenn sich aus den Umständen entnehmen lässt, dass der betroffene Sachverhalt abschließend geklärt ist und sofern keine gesetzlichen Aufbewahrungspflichten entgegenstehen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "6) Registrierung beim Portal bzw. Forum", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du kannst dich auf unserer Website unter Angabe von personenbezogenen Daten registrieren. Welche personenbezogenen Daten für die Registrierung verarbeitet werden, ergibt sich aus der Eingabemaske, die für die Registrierung verwendet wird. Wir verwenden für die Registrierung das sog. Double-opt-in-Verfahren, d.h. deine Registrierung ist erst abgeschlossen, wenn du zuvor deine Anmeldung über eine dir zu diesem Zweck zugesandte Bestätigungs-E-Mail durch Klick auf den darin enthaltenen Link bestätigt hast. Falls deine diesbezügliche Bestätigung nicht binnen 24 Stunden erfolgt, wird deine Anmeldung automatisch aus unserer Datenbank gelöscht. Die Angabe der zuvor genannten Daten ist verpflichtend. Alle weiteren Informationen kannst du freiwillig durch Nutzung unseres Portals bereitstellen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du unser Portal nutzt, speichern wir deine zur Vertragserfüllung erforderlichen Daten, auch evtl. Angaben zur Zahlungsweise, bis du deinen Zugang endgültig löschst. Weiterhin speichern wir die von dir angegebenen freiwilligen Daten für die Zeit deiner Nutzung des Portals, soweit du diese nicht zuvor löschst. Alle Angaben kannst du im geschützten Kundenbereich verwalten und ändern. Rechtsgrundlage ist Art. 6 Abs. 1 lit. f DSGVO.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Darüber hinaus speichern wir alle von dir veröffentlichten Inhalte (wie z.B. öffentliche Beiträge, Pinnwandeinträge, Gästebucheintragungen, etc.), um die Website zu betreiben. Wir haben ein berechtigtes Interesse an der Bereitstellung der Website mit dem vollständigen User-Generated-Content. Die Rechtsgrundlage hierfür ist Art. 6 Abs. 1 lit. f DSGVO. Wenn du deinen Account löschst, bleiben deine öffentlichen Äußerungen, insbesondere im Forum, weiterhin für alle Leser sichtbar, dein Account ist jedoch nicht mehr abrufbar. Alle übrigen Daten werden in diesem Fall gelöscht.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "7) Nutzung von Kundendaten zur Direktwerbung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "7.1 Anmeldung zu unserem E-Mail-Newsletter", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du dich zu unserem E-Mail Newsletter anmeldest, übersenden wir dir regelmäßig Informationen zu unseren Angeboten. Pflichtangabe für die Übersendung des Newsletters ist allein deine E-Mailadresse. Die Angabe weiterer Daten ist freiwillig und wird verwendet, um dich persönlich ansprechen zu können. Für den Versand des Newsletters verwenden wir das sog. Double Opt-in Verfahren. Dies bedeutet, dass wir dir erst dann einen E-Mail Newsletter übermitteln werden, wenn du uns ausdrücklich bestätigt hast, dass du in den Empfang von Newsletter einwilligst. Wir schicken dir dann eine Bestätigungs-E-Mail, mit der du gebeten wirst, durch Anklicken eines entsprechenden Links zu bestätigen, dass du künftig den Newsletter erhalten willst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mit der Aktivierung des Bestätigungslinks erteilst du uns deine Einwilligung für die Nutzung deiner personenbezogenen Daten gemäß Art. 6 Abs. 1 lit. a DSGVO. Bei der Anmeldung zum Newsletter speichern wir deine vom Internet Service-Provider (ISP) eingetragene IP-Adresse sowie das Datum und die Uhrzeit der Anmeldung, um einen möglichen Missbrauch deiner E-Mail-Adresse zu einem späteren Zeitpunkt nachvollziehen zu können. Die von uns bei der Anmeldung zum Newsletter erhobenen Daten werden ausschließlich für Zwecke der werblichen Ansprache im Wege des Newsletters benutzt. Du kannst den Newsletter jederzeit über den dafür vorgesehenen Link im Newsletter oder durch entsprechende Nachricht an den eingangs genannten Verantwortlichen abbestellen. Nach erfolgter Abmeldung wird deine E-Mailadresse unverzüglich in unserem Newsletter-Verteiler gelöscht, soweit du nicht ausdrücklich in eine weitere Nutzung deiner Daten eingewilligt hast oder wir uns eine darüberhinausgehende Datenverwendung vorbehalten, die gesetzlich erlaubt ist und über die wir dich in dieser Erklärung informieren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "7.2 Versand des E-Mail-Newsletters an Bestandskunden", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du uns deine E-Mailadresse beim Kauf von Waren bzw. Dienstleistungen zur Verfügung gestellt hast, behalten wir uns vor, dir regelmäßig Angebote zu ähnlichen Waren bzw. Dienstleistungen, wie den bereits gekauften, aus unserem Sortiment per E-Mail zuzusenden. Hierfür müssen wir gemäß § 7 Abs. 3 UWG keine gesonderte Einwilligung von dir einholen. Die Datenverarbeitung erfolgt insoweit allein auf Basis unseres berechtigten Interesses an personalisierter Direktwerbung gemäß Art. 6 Abs. 1 lit. f DSGVO. Hast du der Nutzung deiner E-Mailadresse zu diesem Zweck anfänglich widersprochen, findet ein Mailversand unsererseits nicht statt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du bist berechtigt, der Nutzung deiner E-Mailadresse zu dem vorbezeichneten Werbezweck jederzeit mit Wirkung für die Zukunft durch eine Mitteilung an den zu Beginn genannten Verantwortlichen zu widersprechen. Hierfür fallen für dich lediglich Übermittlungskosten nach den Basistarifen an. Nach Eingang deines Widerspruchs wird die Nutzung deiner E-Mailadresse zu Werbezwecken unverzüglich eingestellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "8) Webanalysedienste", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Google Tag Manager", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Website nutzt den „Google Tag Manager“, einen Dienst des folgenden Anbieters: Google Ireland Limited, Gordon House, Barrow Street, Dublin 4, Irland (nachfolgend: „Google“).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Der Google Tag Manager bietet eine technische Grundlage dafür, diverse Webanwendungen, darunter auch Tracking- und Analysedienste, zu bündeln und über eine einheitliche Benutzeroberfläche kalibrieren, steuern und an Bedingungen knüpfen zu können. Der Google Tag Manager selbst speichert keine Informationen auf Nutzerendgeräten oder liest diese aus. Auch nimmt der Dienst keine eigenständigen Datenanalysen vor. Allerdings wird durch den Google Tag Manager bei Seitenaufruf deine IP-Adresse an Google übertragen und dort gegebenenfalls gespeichert. Auch eine Übermittlung an Server von Google LLC. in den USA ist möglich.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Verarbeitung wird nur dann vollzogen, wenn du uns gemäß Art. 6 Abs. 1 lit. a DSGVO dazu deine ausdrückliche Einwilligung erteilt hast. Ohne diese Einwilligungserteilung unterbleibt der Einsatz von Google Tag Manager während deines Seitenbesuchs. Du kannst deine erteilte Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen. Um deinen Widerruf auszuüben, deaktiviere diesen Dienst bitte in dem auf der Webseite bereitgestellten „Cookie-Consent-Tool“.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir haben mit dem Anbieter einen Auftragsverarbeitungsvertrag geschlossen, der den Schutz der Daten unserer Seitenbesucher sicherstellt und eine unberechtigte Weitergabe an Dritte untersagt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Weitere rechtliche Hinweise zu Google Tag Manager findest du unter https://policies.google.com/privacy?hl=de&gl=de.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9) Seitenfunktionalitäten", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9.1 Youtube", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Website nutzt Plugins zur Anzeige und Wiedergabe von Videos des folgenden Anbieters: Google Ireland Limited, Gordon House, 4 Barrow St, Dublin, D04 E5W5, Irland", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Daten können zudem übermittelt werden an: Google LLC., USA", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du eine Seite unseres Internetauftritts aufrufst, die ein solches Plugin enthält, stellt dein Browser eine direkte Verbindung zu den Servern des Anbieters her, um das Plugin zu laden. Hierbei werden bestimmte Informationen, einschließlich deiner IP-Adresse, an den Anbieter übermittelt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wird die Wiedergabe eingebetteter Videos über das Plugin gestartet, setzt der Anbieter zudem Cookies ein, um Informationen über das Nutzerverhalten zu sammeln, Wiedergabestatistiken zu erstellen und missbräuchliches Verhalten zu unterbinden.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bist du während deines Seitenbesuchs in einem Nutzerkonto beim Anbieter eingeloggt, werden deine Daten beim Klick auf ein Video direkt deinem Konto zugeordnet. Wenn du die Zuordnung zu deinem Konto nicht wünschst, musst du dich vor Betätigung der Wiedergabeschaltfläche ausloggen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Alle vorgenannten Verarbeitungen, insbesondere das Setzen von Cookies für das Auslesen von Informationen auf dem verwendeten Endgerät, erfolgen nur, wenn du uns hierzu deine ausdrückliche Einwilligung gem. Art. 6 Abs. 1 lit. a DSGVO erteilt hast. Die erteilte Einwilligung kannst du jederzeit mit Wirkung für die Zukunft widerrufen, indem du diesen Dienst über das auf der Webseite bereitgestellte „Cookie-Consent-Tool“ deaktivierst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9.2 Google Maps", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Webseite nutzt einen Online-Kartendienst des folgenden Anbieters: Google Maps (API) von Google Ireland Limited, Gordon House, 4 Barrow St, Dublin, D04 E5W5, Irland (“Google”).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Google Maps ist ein Webdienst zur Darstellung von interaktiven (Land-)Karten, um geographische Informationen visuell darzustellen. Über die Nutzung dieses Dienstes wird dir unser Standort angezeigt und eine etwaige Anfahrt erleichtert.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bereits beim Aufrufen derjenigen Unterseiten, in die die Karte von Google Maps eingebunden ist, werden Informationen über deine Nutzung unserer Website (wie z.B. deine IP-Adresse) an Server von Google übertragen und dort gespeichert, hierbei kann es auch zu einer Übermittlung an die Server der Google LLC. in den USA kommen. Dies erfolgt unabhängig davon, ob Google ein Nutzerkonto bereitstellt, über das du eingeloggt bist oder ob ein Nutzerkonto besteht. Wenn du bei Google eingeloggt bist, werden deine Daten direkt deinem Konto zugeordnet. Wenn du die Zuordnung mit deinem Profil bei Google nicht wünschst, musst du dich vor Aktivierung des Buttons ausloggen. Google speichert deine Daten (selbst für nicht eingeloggte Nutzer) als Nutzungsprofile und wertet diese aus.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Erhebung, Speicherung und die Auswertung erfolgen gemäß Art. 6 Abs. 1 lit. f DSGVO auf Basis des berechtigten Interesses von Google an der Einblendung personalisierter Werbung, Marktforschung und/oder der bedarfsgerechten Gestaltung von Google-Websites. Dir steht ein Widerspruchsrecht gegen die Bildung dieser Nutzerprofile zu, wobei du dich für dessen Ausübung an Google wenden musst. Wenn du mit der künftigen Übermittlung deiner Daten an Google im Rahmen der Nutzung von Google Maps nicht einverstanden bist, besteht auch die Möglichkeit, den Webdienst von Google Maps vollständig zu deaktivieren, indem du die Anwendung JavaScript in deinem Browser ausschaltest. Google Maps und damit auch die Kartenanzeige auf dieser Internetseite kann dann nicht genutzt werden.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Soweit rechtlich erforderlich, haben wir zur vorstehend dargestellten Verarbeitung deiner Daten deine Einwilligung gemäß Art. 6 Abs. 1 lit. a DSGVO eingeholt. Du kannst deine erteilte Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen. Um deinen Widerruf auszuüben, befolge bitte die vorstehend geschilderte Möglichkeit zur Vornahme eines Widerspruchs.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Weitere Hinweise zum Datenschutz von Google finden sich hier: https://business.safety.google/intl/de/privacy/", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9.3 Google Web Fonts", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Seite nutzt zur einheitlichen Darstellung von Schriftarten sogenannte Web Fonts des folgenden Anbieters: Google Ireland Limited, Gordon House, 4 Barrow St, Dublin, D04 E5W5, Irland", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Beim Aufruf einer Seite lädt dein Browser die benötigten Web Fonts in deinen Browser-Cache, um Texte und Schriftarten korrekt anzuzeigen und stellt eine direkte Verbindung zu den Servern des Anbieters her. Hierbei werden bestimmte Browserinformationen, einschließlich deiner IP-Adresse, an den Anbieter übermittelt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Daten können zudem übermittelt werden an: Google LLC, USA", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Verarbeitung von personenbezogenen Daten im Zuge der Verbindungsaufnahme mit dem Anbieter der Schriftarten wird nur dann vollzogen, wenn du uns gemäß Art. 6 Abs. 1 lit. a DSGVO dazu deine ausdrückliche Einwilligung erteilt hast. Du kannst deine erteilte Einwilligung jederzeit mit Wirkung für die Zukunft widerrufen, indem du diesen Dienst über das auf der Webseite bereitgestellte „Cookie-Consent-Tool“ deaktivierst. Falls dein Browser keine Web Fonts unterstützt, wird eine Standardschrift von deinem Computer genutzt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "9.4 Cloudflare Turnstile", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Auf dieser Website verwenden wir den CAPTCHA-Dienst des folgenden Anbieters: Cloudflare, Inc., 101 Townsend St. San Francisco, CA 94107, USA", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Der Dienst prüft, ob eine Eingabe durch eine natürliche Person oder missbräuchlich durch maschinelle und automatisierte Verarbeitung erfolgt, und blockiert Spam, DDoS-Attacken sowie ähnliche automatisierte Schadzugriffe. Um sicherzustellen, dass eine Handlung von einem Menschen und nicht von einem automatisierten Bot vorgenommen wird, erhebt Cloudflare Turnstile die IP-Adresse des verwendeten Endgeräts, Erkennungsdaten des verwendeten Browser- und Betriebssystem-Typs sowie Datum und Dauer des Besuchs und übermittelt diese zur Auswertung an Server des Anbieters.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Rechtsgrundlage ist unser berechtigtes Interesse an der Feststellung der individuellen Eigenverantwortung im Internet und der Vermeidung von Missbrauch und Spam gemäß Art. 6 Abs. 1 lit. f DSGVO.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir haben mit dem Anbieter einen Auftragsverarbeitungsvertrag abgeschlossen, der den Schutz der Daten unserer Seitenbesucher sicherstellt und eine unberechtigte Weitergabe an Dritte untersagt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für Datenübermittlungen in die USA hat sich der Anbieter dem EU-US-Datenschutzrahmen (EU-US Data Privacy Framework) angeschlossen, das auf Basis eines Angemessenheitsbeschlusses der Europäischen Kommission die Einhaltung des europäischen Datenschutzniveaus sicherstellt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "10) Tools und Sonstiges", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Cookie-Consent-Tool", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Website nutzt zur Einholung wirksamer Nutzereinwilligungen für einwilligungspflichtige Cookies und cookie-basierte Anwendungen ein sog. „Cookie-Consent-Tool“. Das „Cookie-Consent-Tool“ wird dir bei Seitenaufruf in Form einer interaktiven Benutzeroberfläche angezeigt, auf welcher du per Häkchensetzung Einwilligungen für bestimmte Cookies und/oder cookie-basierte Anwendungen erteilen kannst. Hierbei werden durch den Einsatz des Tools alle einwilligungspflichtigen Cookies/Dienste nur dann geladen, wenn du entsprechende Einwilligungen per Häkchensetzung erteilst. So wird sichergestellt, dass nur im Falle einer erteilten Einwilligung derartige Cookies auf deinem jeweiligen Endgerät gesetzt werden.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Das Tool setzt technisch notwendige Cookies, um deine Cookie-Präferenzen zu speichern. Personenbezogene Nutzerdaten werden hierbei grundsätzlich nicht verarbeitet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Kommt es im Einzelfall zum Zwecke der Speicherung, Zuordnung oder Protokollierung von Cookie-Einstellungen doch zur Verarbeitung personenbezogener Daten (wie etwa der IP-Adresse), erfolgt diese gemäß Art. 6 Abs. 1 lit. f DSGVO auf Basis unseres berechtigten Interesses an einem rechtskonformen, nutzerspezifischen und nutzerfreundlichen Einwilligungsmanagement für Cookies und mithin an einer rechtskonformen Ausgestaltung unseres Internetauftritts.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Weitere Rechtsgrundlage für die Verarbeitung ist ferner Art. 6 Abs. 1 lit. c DSGVO. Wir unterliegen als Verantwortliche der rechtlichen Verpflichtung, den Einsatz technisch nicht notwendiger Cookies von der jeweiligen Nutzereinwilligung abhängig zu machen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Soweit erforderlich, haben wir mit dem Anbieter einen Auftragsverarbeitungsvertrag geschlossen, der den Schutz der Daten unserer Seitenbesucher sicherstellt und eine unberechtigte Weitergabe an Dritte untersagt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Weitere Informationen zum Betreiber und den Einstellungsmöglichkeiten des Cookie-Consent-Tools findest du direkt in der entsprechenden Benutzeroberfläche auf unserer Website.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "11) Rechte des Betroffenen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "11.1 Das geltende Datenschutzrecht gewährt dir gegenüber uns als Verantwortlichen hinsichtlich der Verarbeitung deiner personenbezogenen Daten die nachstehenden Betroffenenrechte (Auskunfts- und Interventionsrechte), wobei für die jeweiligen Ausübungsvoraussetzungen auf die angeführte Rechtsgrundlage verwiesen wird:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Auskunftsrecht gemäß Art. 15 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Berichtigung gemäß Art. 16 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Löschung gemäß Art. 17 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Einschränkung der Verarbeitung gemäß Art. 18 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Unterrichtung gemäß Art. 19 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Datenübertragbarkeit gemäß Art. 20 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Widerruf erteilter Einwilligungen gemäß Art. 7 Abs. 3 DSGVO;", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Recht auf Beschwerde gemäß Art. 77 DSGVO.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "11.2 WIDERSPRUCHSRECHT", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "WENN WIR IM RAHMEN EINER INTERESSENABWÄGUNG DEINE PERSONENBEZOGENEN DATEN AUFGRUND UNSERES ÜBERWIEGENDEN BERECHTIGTEN INTERESSES VERARBEITEN, HAST DU DAS JEDERZEITIGE RECHT, AUS GRÜNDEN, DIE SICH AUS DEINER BESONDEREN SITUATION ERGEBEN, GEGEN DIESE VERARBEITUNG WIDERSPRUCH MIT WIRKUNG FÜR DIE ZUKUNFT EINZULEGEN.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "MACHST DU VON DEINEM WIDERSPRUCHSRECHT GEBRAUCH, BEENDEN WIR DIE VERARBEITUNG DER BETROFFENEN DATEN. EINE WEITERVERARBEITUNG BLEIBT ABER VORBEHALTEN, WENN WIR ZWINGENDE SCHUTZWÜRDIGE GRÜNDE FÜR DIE VERARBEITUNG NACHWEISEN KÖNNEN, DIE DEINE INTERESSEN, GRUNDRECHTE UND GRUNDFREIHEITEN ÜBERWIEGEN, ODER WENN DIE VERARBEITUNG DER GELTENDMACHUNG, AUSÜBUNG ODER VERTEIDIGUNG VON RECHTSANSPRÜCHEN DIENT.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "WERDEN DEINE PERSONENBEZOGENEN DATEN VON UNS VERARBEITET, UM DIREKTWERBUNG ZU BETREIBEN, HAST DU DAS RECHT, JEDERZEIT WIDERSPRUCH GEGEN DIE VERARBEITUNG DIR BETREFFENDER PERSONENBEZOGENER DATEN ZUM ZWECKE DERARTIGER WERBUNG EINZULEGEN. DU KANNST DEN WIDERSPRUCH WIE OBEN BESCHRIEBEN AUSÜBEN.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "MACHST DU VON DEINEM WIDERSPRUCHSRECHT GEBRAUCH, BEENDEN WIR DIE VERARBEITUNG DER BETROFFENEN DATEN ZU DIREKTWERBEZWECKEN.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "12) Dauer der Speicherung personenbezogener Daten", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Dauer der Speicherung von personenbezogenen Daten bemisst sich anhand der jeweiligen Rechtsgrundlage, am Verarbeitungszweck und – sofern einschlägig – zusätzlich anhand der jeweiligen gesetzlichen Aufbewahrungsfrist (z.B. handels- und steuerrechtliche Aufbewahrungsfristen).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bei der Verarbeitung von personenbezogenen Daten auf Grundlage einer ausdrücklichen Einwilligung gemäß Art. 6 Abs. 1 lit. a DSGVO werden die betroffenen Daten so lange gespeichert, bis du deine Einwilligung widerrufst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Existieren gesetzliche Aufbewahrungsfristen für Daten, die im Rahmen rechtsgeschäftlicher bzw. rechtsgeschäftsähnlicher Verpflichtungen auf der Grundlage von Art. 6 Abs. 1 lit. b DSGVO verarbeitet werden, werden diese Daten nach Ablauf der Aufbewahrungsfristen routinemäßig gelöscht, sofern sie nicht mehr zur Vertragserfüllung oder Vertragsanbahnung erforderlich sind und/oder unsererseits kein berechtigtes Interesse an der Weiterspeicherung fortbesteht.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bei der Verarbeitung von personenbezogenen Daten auf Grundlage von Art. 6 Abs. 1 lit. f DSGVO werden diese Daten so lange gespeichert, bis du dein Widerspruchsrecht nach Art. 21 Abs. 1 DSGVO ausübst, es sei denn, wir können zwingende schutzwürdige Gründe für die Verarbeitung nachweisen, die deine Interessen, Rechte und Freiheiten überwiegen, oder die Verarbeitung dient der Geltendmachung, Ausübung oder Verteidigung von Rechtsansprüchen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bei der Verarbeitung von personenbezogenen Daten zum Zwecke der Direktwerbung auf Grundlage von Art. 6 Abs. 1 lit. f DSGVO werden diese Daten so lange gespeichert, bis du dein Widerspruchsrecht nach Art. 21 Abs. 2 DSGVO ausübst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sofern sich aus den sonstigen Informationen dieser Erklärung über spezifische Verarbeitungssituationen nichts anderes ergibt, werden gespeicherte personenbezogene Daten im Übrigen dann gelöscht, wenn sie für die Zwecke, für die sie erhoben oder auf sonstige Weise verarbeitet wurden, nicht mehr notwendig sind.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "© IT-Recht Kanzlei", "type": "text"}]}]	2026-02-21 16:24:44.345	2026-02-21 16:38:17.308	2026-02-21 16:38:17.387	1	1	\N
\.


--
-- Data for Name: schedule_entries; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.schedule_entries (id, document_id, day, time_start, time_end, created_at, updated_at, published_at, created_by_id, updated_by_id, locale, audience) FROM stdin;
36	a340i1ugmxizfnzlqgw73bw5	Donnerstag	18:30:00	20:00:00	2026-02-23 12:00:19.628	2026-02-25 10:40:41.96	\N	1	1	\N	\N
54	x6eny3uto1e6onkwwf7m3tos	Mittwoch	16:30:00	17:30:00	2026-02-23 11:55:09.156	2026-02-25 10:04:34.988	2026-02-25 10:04:35.053	1	1	\N	Faszien Yoga
7	wpkgkt4x53onvguogzq0f07r	Montag	18:30:00	20:00:00	2026-02-23 11:48:27.202	2026-02-25 10:32:33.904	\N	1	1	\N	\N
3	po2vzdozas8vtcmcu4d6ny2n	Montag	15:15:00	16:45:00	2026-02-23 11:47:29.534	2026-02-23 11:50:04.445	\N	1	1	\N	\N
11	po2vzdozas8vtcmcu4d6ny2n	Montag	15:15:00	16:45:00	2026-02-23 11:47:29.534	2026-02-23 11:50:04.445	2026-02-23 11:50:04.499	1	1	\N	\N
60	lbhpodngxiaumutygxxahc24	Dienstag	19:30:00	21:00:00	2026-02-25 10:12:17.405	2026-02-28 16:47:03.19	\N	1	1	\N	Yoga-Coaching, Hatha-Raja-Yin
5	xgfkhq922qejpqqrft2whgrf	Montag	18:00:00	19:30:00	2026-02-23 11:47:41.793	2026-02-23 11:50:55.484	\N	1	1	\N	\N
13	xgfkhq922qejpqqrft2whgrf	Montag	18:00:00	19:30:00	2026-02-23 11:47:41.793	2026-02-23 11:50:55.484	2026-02-23 11:50:55.54	1	1	\N	\N
14	sofdxn5wnsxii2yupjticu4u	Dienstag	16:30:00	18:00:00	2026-02-23 11:52:08.078	2026-02-23 11:52:19.177	\N	1	1	\N	\N
15	sofdxn5wnsxii2yupjticu4u	Dienstag	16:30:00	18:00:00	2026-02-23 11:52:08.078	2026-02-23 11:52:19.177	2026-02-23 11:52:19.242	1	1	\N	\N
16	rpdeqwcdfk327usdvwd6gl07	Dienstag	17:00:00	19:00:00	2026-02-23 11:52:45.537	2026-02-23 11:52:48.316	\N	1	1	\N	\N
17	rpdeqwcdfk327usdvwd6gl07	Dienstag	17:00:00	19:00:00	2026-02-23 11:52:45.537	2026-02-23 11:52:48.316	2026-02-23 11:52:48.386	1	1	\N	\N
18	jwqthgg4jvgc39vd4kk23vw7	Dienstag	18:00:00	19:30:00	2026-02-23 11:53:30.292	2026-02-23 11:53:32.645	\N	1	1	\N	\N
19	jwqthgg4jvgc39vd4kk23vw7	Dienstag	18:00:00	19:30:00	2026-02-23 11:53:30.292	2026-02-23 11:53:32.645	2026-02-23 11:53:32.698	1	1	\N	\N
20	z8vyqhtfz88zwlpj1u0di4ma	Dienstag	18:30:00	20:00:00	2026-02-23 11:54:06.469	2026-02-23 11:54:21.344	\N	1	1	\N	\N
21	z8vyqhtfz88zwlpj1u0di4ma	Dienstag	18:30:00	20:00:00	2026-02-23 11:54:06.469	2026-02-23 11:54:21.344	2026-02-23 11:54:21.403	1	1	\N	\N
1	uoplpgpmuqf0c1szkn4vgtcy	Montag	12:00:00	13:00:00	2026-02-22 12:18:32.134	2026-02-25 10:05:04.395	\N	1	1	\N	Sanftes Hatha Yoga
55	uoplpgpmuqf0c1szkn4vgtcy	Montag	12:00:00	13:00:00	2026-02-22 12:18:32.134	2026-02-25 10:05:04.395	2026-02-25 10:05:04.448	1	1	\N	Sanftes Hatha Yoga
24	zyqryfx7hu4np8g47kt7wb48	Mittwoch	18:00:00	19:30:00	2026-02-23 11:55:31.312	2026-02-23 11:55:52.159	\N	1	1	\N	\N
25	zyqryfx7hu4np8g47kt7wb48	Mittwoch	18:00:00	19:30:00	2026-02-23 11:55:31.312	2026-02-23 11:55:52.159	2026-02-23 11:55:52.206	1	1	\N	\N
28	nrm4mjim68jab5tgr56rdrwq	Donnerstag	11:00:00	12:30:00	2026-02-23 11:56:50.78	2026-02-23 11:57:10.108	\N	1	1	\N	\N
29	nrm4mjim68jab5tgr56rdrwq	Donnerstag	11:00:00	12:30:00	2026-02-23 11:56:50.78	2026-02-23 11:57:10.108	2026-02-23 11:57:10.16	1	1	\N	\N
40	outt3y8kxgcdcudvllr3bsof	Freitag	17:30:00	18:30:00	2026-02-23 12:02:52.289	2026-02-25 10:30:39.439	\N	1	1	\N	2. Freitag im Monat
44	v66qaqqsrqkahopqibuwfjkp	Freitag	18:45:00	19:45:00	2026-02-23 12:04:05.319	2026-02-25 10:30:23.368	\N	1	1	\N	2. Freitag im Monat
46	vkbsdy5z5s7b9izaqnbasokg	Sonntag	10:30:00	12:00:00	2026-02-23 12:04:41.643	2026-02-23 12:04:44.114	\N	1	1	\N	\N
47	vkbsdy5z5s7b9izaqnbasokg	Sonntag	10:30:00	12:00:00	2026-02-23 12:04:41.643	2026-02-23 12:04:44.114	2026-02-23 12:04:44.158	1	1	\N	\N
34	xtsawwjvlaelfbpum5qp2hni	Donnerstag	18:15:00	19:45:00	2026-02-23 11:59:42.379	2026-02-25 10:03:08.44	\N	1	1	\N	Sanftes Yoga auch für Personen mit Arthrose
52	xtsawwjvlaelfbpum5qp2hni	Donnerstag	18:15:00	19:45:00	2026-02-23 11:59:42.379	2026-02-25 10:03:08.44	2026-02-25 10:03:08.53	1	1	\N	Sanftes Yoga auch für Personen mit Arthrose
56	xe0ivkhgapa1h4fijnzj80nr	Donnerstag	18:45:00	20:00:00	2026-02-25 10:10:05.754	2026-02-25 10:10:08.878	\N	1	1	\N	\N
41	tvo873l1ptxkbmodcssk0vyz	Freitag	18:30:00	19:45:00	2026-02-23 12:03:12.835	2026-02-25 10:18:55.991	\N	1	1	\N	Männer auf die Matte
57	xe0ivkhgapa1h4fijnzj80nr	Donnerstag	18:45:00	20:00:00	2026-02-25 10:10:05.754	2026-02-25 10:10:08.878	2026-02-25 10:10:08.938	1	1	\N	\N
38	yg2wde1d7vveqhk6gkmtyoa0	Freitag	11:00:00	12:00:00	2026-02-23 12:01:27.669	2026-02-25 10:03:58.251	\N	1	1	\N	Personen mit starken körperlichen Einschränkungen
53	yg2wde1d7vveqhk6gkmtyoa0	Freitag	11:00:00	12:00:00	2026-02-23 12:01:27.669	2026-02-25 10:03:58.251	2026-02-25 10:03:58.338	1	1	\N	Personen mit starken körperlichen Einschränkungen
22	x6eny3uto1e6onkwwf7m3tos	Mittwoch	16:30:00	17:30:00	2026-02-23 11:55:09.156	2026-02-25 10:04:34.988	\N	1	1	\N	Faszien Yoga
58	gyedjj2sn16llqrmx1e5zytu	Donnerstag	20:00:00	21:30:00	2026-02-25 10:10:50.254	2026-02-25 10:10:52.569	\N	1	1	\N	Sivananda Tradition
59	gyedjj2sn16llqrmx1e5zytu	Donnerstag	20:00:00	21:30:00	2026-02-25 10:10:50.254	2026-02-25 10:10:52.569	2026-02-25 10:10:52.619	1	1	\N	Sivananda Tradition
62	y8i92r93mbd9siqi484dvp7v	Mittwoch	19:45:00	21:15:00	2026-02-25 10:13:01.622	2026-02-28 16:53:11.968	\N	1	1	\N	\N
69	tvo873l1ptxkbmodcssk0vyz	Freitag	18:30:00	19:45:00	2026-02-23 12:03:12.835	2026-02-25 10:18:55.991	2026-02-25 10:18:56.057	1	1	\N	Männer auf die Matte
71	v66qaqqsrqkahopqibuwfjkp	Freitag	18:45:00	19:45:00	2026-02-23 12:04:05.319	2026-02-25 10:30:23.368	2026-02-25 10:30:23.428	1	1	\N	2. Freitag im Monat
72	outt3y8kxgcdcudvllr3bsof	Freitag	17:30:00	18:30:00	2026-02-23 12:02:52.289	2026-02-25 10:30:39.439	2026-02-25 10:30:39.493	1	1	\N	2. Freitag im Monat
73	wpkgkt4x53onvguogzq0f07r	Montag	18:30:00	20:00:00	2026-02-23 11:48:27.202	2026-02-25 10:32:33.904	2026-02-25 10:32:33.961	1	1	\N	\N
75	a340i1ugmxizfnzlqgw73bw5	Donnerstag	18:30:00	20:00:00	2026-02-23 12:00:19.628	2026-02-25 10:40:41.96	2026-02-25 10:40:42.026	1	1	\N	\N
66	g0pokk67xz75uk0wvv52thtd	Montag	18:00:00	19:30:00	2026-02-25 10:15:57.087	2026-02-28 16:11:58.184	\N	1	1	\N	Ganzheitliches Yoga
80	g0pokk67xz75uk0wvv52thtd	Montag	18:00:00	19:30:00	2026-02-25 10:15:57.087	2026-02-28 16:11:58.184	2026-02-28 16:11:58.236	1	1	\N	Ganzheitliches Yoga
82	xzm4insrxru7zxal3n568f64	Montag	18:00:00	19:30:00	2026-02-28 16:17:58.408	2026-02-28 16:18:01.639	\N	1	1	\N	\N
83	xzm4insrxru7zxal3n568f64	Montag	18:00:00	19:30:00	2026-02-28 16:17:58.408	2026-02-28 16:18:01.639	2026-02-28 16:18:01.708	1	1	\N	\N
128	f37oqqwuxbhwz0h629nyidrv	Freitag	18:00:00	19:30:00	2026-02-28 17:04:00.248	2026-03-01 15:25:53.942	2026-03-01 15:25:54.012	1	1	\N	Frauenkreise, jeden 4. Freitag im Monat
100	ysqu5w7ais6aiili05srqei7	Mittwoch	19:30:00	20:45:00	2026-02-28 16:51:58.538	2026-03-05 20:40:11.331	\N	1	1	\N	Kraftvoll, dynamisch
88	ob2slqpw70hu7k5i3nm1355l	Montag	17:30:00	18:30:00	2026-02-28 16:28:27.881	2026-02-28 16:35:24.965	\N	1	1	\N	\N
93	ob2slqpw70hu7k5i3nm1355l	Montag	17:30:00	18:30:00	2026-02-28 16:28:27.881	2026-02-28 16:35:24.965	2026-02-28 16:35:25.036	1	1	\N	\N
90	u49ayhebxjn8kndlcsl0mruw	Montag	19:00:00	20:00:00	2026-02-28 16:29:37.003	2026-02-28 16:35:54.867	\N	1	1	\N	Ort: Kampus
94	u49ayhebxjn8kndlcsl0mruw	Montag	19:00:00	20:00:00	2026-02-28 16:29:37.003	2026-02-28 16:35:54.867	2026-02-28 16:35:54.95	1	1	\N	Ort: Kampus
95	fx8e8wwszaflti0ewu8b1ceu	Dienstag	16:15:00	17:45:00	2026-02-28 16:42:44.386	2026-02-28 16:42:47.535	\N	1	1	\N	\N
96	fx8e8wwszaflti0ewu8b1ceu	Dienstag	16:15:00	17:45:00	2026-02-28 16:42:44.386	2026-02-28 16:42:47.535	2026-02-28 16:42:47.585	1	1	\N	\N
30	lwtatrf5uidom5pwjqqtcye5	Donnerstag	16:30:00	18:00:00	2026-02-23 11:57:25.583	2026-03-23 20:03:30.749	\N	1	1	\N	\N
99	lbhpodngxiaumutygxxahc24	Dienstag	19:30:00	21:00:00	2026-02-25 10:12:17.405	2026-02-28 16:47:03.19	2026-02-28 16:47:03.26	1	1	\N	Yoga-Coaching, Hatha-Raja-Yin
102	y8i92r93mbd9siqi484dvp7v	Mittwoch	19:45:00	21:15:00	2026-02-25 10:13:01.622	2026-02-28 16:53:11.968	2026-02-28 16:53:12.069	1	1	\N	\N
104	wr0ubhh61taoiy7c5pbyz2kr	Donnerstag	18:30:00	20:00:00	2026-02-28 16:59:05.312	2026-02-28 16:59:08.828	\N	1	1	\N	Sanftes Yoga mit Yin Elementen
105	wr0ubhh61taoiy7c5pbyz2kr	Donnerstag	18:30:00	20:00:00	2026-02-28 16:59:05.312	2026-02-28 16:59:08.828	2026-02-28 16:59:08.872	1	1	\N	Sanftes Yoga mit Yin Elementen
106	cilrckw6qdnqu6xsshjfdwwy	Freitag	18:00:00	19:30:00	2026-02-28 17:01:53.968	2026-02-28 17:01:57.34	\N	1	1	\N	Paar Yoga, jeden 3. Freitag im Monat
107	cilrckw6qdnqu6xsshjfdwwy	Freitag	18:00:00	19:30:00	2026-02-28 17:01:53.968	2026-02-28 17:01:57.34	2026-02-28 17:01:57.392	1	1	\N	Paar Yoga, jeden 3. Freitag im Monat
123	x9bltms0ql1eyptzziup2w2a	Dienstag	17:30:00	18:30:00	2026-02-28 17:34:36.241	2026-02-28 17:34:39.902	\N	1	1	\N	Curvy Yoga
124	x9bltms0ql1eyptzziup2w2a	Dienstag	17:30:00	18:30:00	2026-02-28 17:34:36.241	2026-02-28 17:34:39.902	2026-02-28 17:34:39.953	1	1	\N	Curvy Yoga
117	o4b8jc2kcdwo8dx1om56c08c	Samstag	12:30:00	14:00:00	2026-02-28 17:09:55.932	2026-02-28 17:09:58.93	\N	1	1	\N	Yoga in türkischer Sprache; Yumuşak Hatha Yoga, bedeni ve zihni nazikçe dengelemeyi amaçlayan sakin ve yavaş tempolu bir yoga pratiğidir.
118	o4b8jc2kcdwo8dx1om56c08c	Samstag	12:30:00	14:00:00	2026-02-28 17:09:55.932	2026-02-28 17:09:58.93	2026-02-28 17:09:58.98	1	1	\N	Yoga in türkischer Sprache; Yumuşak Hatha Yoga, bedeni ve zihni nazikçe dengelemeyi amaçlayan sakin ve yavaş tempolu bir yoga pratiğidir.
129	ysqu5w7ais6aiili05srqei7	Mittwoch	19:30:00	20:45:00	2026-02-28 16:51:58.538	2026-03-05 20:40:11.331	2026-03-05 20:40:11.408	1	1	\N	Kraftvoll, dynamisch
125	h130mu6hv1afrui4ibu8vxed	Dienstag	18:45:00	19:45:00	2026-02-28 17:34:49.863	2026-02-28 17:35:11.161	\N	1	1	\N	Curvy Yoga
115	pkn5gv0gojaxr22ltgn4f8gd	Freitag	20:30:00	21:30:00	2026-02-28 17:08:08.985	2026-02-28 17:23:24.591	\N	1	1	\N	\N
120	pkn5gv0gojaxr22ltgn4f8gd	Freitag	20:30:00	21:30:00	2026-02-28 17:08:08.985	2026-02-28 17:23:24.591	2026-02-28 17:23:24.667	1	1	\N	\N
126	h130mu6hv1afrui4ibu8vxed	Dienstag	18:45:00	19:45:00	2026-02-28 17:34:49.863	2026-02-28 17:35:11.161	2026-02-28 17:35:11.207	1	1	\N	Curvy Yoga
108	nod1ub5j951660fd7fudd0dn	Freitag	18:00:00	19:30:00	2026-02-28 17:03:34.709	2026-03-01 15:24:24.455	\N	1	1	\N	jeden 1. Freitag im Monat
127	nod1ub5j951660fd7fudd0dn	Freitag	18:00:00	19:30:00	2026-02-28 17:03:34.709	2026-03-01 15:24:24.455	2026-03-01 15:24:24.52	1	1	\N	jeden 1. Freitag im Monat
110	f37oqqwuxbhwz0h629nyidrv	Freitag	18:00:00	19:30:00	2026-02-28 17:04:00.248	2026-03-01 15:25:53.942	\N	1	1	\N	Frauenkreise, jeden 4. Freitag im Monat
130	lwtatrf5uidom5pwjqqtcye5	Donnerstag	16:30:00	18:00:00	2026-02-23 11:57:25.583	2026-03-23 20:03:30.749	2026-03-23 20:03:30.767	1	1	\N	\N
\.


--
-- Data for Name: schedule_entries_service_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.schedule_entries_service_lnk (id, schedule_entry_id, service_id) FROM stdin;
112	104	1
141	128	142
114	106	1
7	7	1
11	3	18
13	1	18
15	5	18
127	117	1
17	14	23
19	16	34
21	18	23
129	115	61
23	20	1
25	22	1
27	24	18
31	28	18
134	123	1
33	30	23
136	125	1
37	34	18
12	11	115
39	36	1
138	108	65
41	38	1
16	13	115
140	110	67
44	41	1
28	25	115
32	29	115
55	52	115
58	55	115
49	46	23
113	105	116
115	107	116
128	118	116
24	21	116
135	124	116
137	126	116
56	53	116
57	54	116
60	57	116
62	59	116
73	69	116
78	73	116
80	75	116
85	80	116
88	83	116
59	56	1
61	58	1
107	99	116
63	60	1
65	62	1
69	66	1
71	40	30
110	102	116
74	44	30
18	15	118
22	19	118
87	82	1
50	47	118
104	96	118
142	129	119
76	71	120
77	72	120
100	93	121
102	94	121
98	88	59
101	90	59
103	95	23
139	127	126
108	100	26
20	17	129
131	120	130
143	130	118
\.


--
-- Data for Name: schedule_entries_teacher_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.schedule_entries_teacher_lnk (id, schedule_entry_id, team_id) FROM stdin;
1	1	1
117	100	84
3	3	1
10	11	97
5	5	1
12	13	97
16	17	97
24	25	97
26	29	97
41	52	97
42	53	97
13	14	8
43	54	97
15	16	1
44	55	97
17	18	22
55	69	97
19	20	24
21	22	1
116	128	147
23	24	1
25	28	1
27	30	8
31	34	1
33	38	1
37	46	15
39	41	1
85	93	158
86	94	158
115	127	159
45	56	6
47	58	24
49	60	26
106	120	162
51	62	12
53	66	17
118	129	165
57	71	170
56	44	40
59	72	170
58	40	40
61	73	170
60	7	40
64	36	45
46	57	126
14	15	127
73	82	59
94	102	128
112	124	129
114	126	129
80	88	28
82	90	28
71	80	132
87	95	22
96	104	15
98	106	22
65	75	136
103	117	59
18	19	137
88	96	137
99	107	137
105	115	66
107	108	68
20	21	138
109	110	70
48	59	138
111	123	72
113	125	72
74	83	139
104	118	139
91	99	174
38	47	189
97	105	189
119	130	127
\.


--
-- Data for Name: services; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.services (id, document_id, service_title, service_short_teaser, service_description, service_slug, created_at, updated_at, published_at, created_by_id, updated_by_id, locale, service_order) FROM stdin;
71	aib7cfklwvy0a0e39vki1uew	Personal Training	Maximale Aufmerksamkeit für deine persönlichen Ziele. Im Personal Training stehst du im Mittelpunkt. Wir entwickeln ein maßgeschneidertes Konzept aus Yoga, Kraft und Achtsamkeit, das perfekt in dein Leben passt – für nachhaltige Erfolge und eine tiefe Verbindung zu dir selbst.	[{"type": "heading", "level": 2, "children": [{"text": "Individuell. Präzise. Wirkungsvoll.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Manchmal braucht es einen ganz privaten Rahmen, um über sich hinauszuwachsen oder nach Verletzungen sicher zurück in die Kraft zu finden. In unseren Eins-zu-eins-Einheiten widmen wir uns ausschließlich deiner Anatomie, deinen Bedürfnissen und deinem Tempo. Mit hoher fachlicher Expertise schaffen wir eine Atmosphäre, in der du dich vollkommen sicher und professionell betreut fühlst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du als vielbeschäftigte Person einen effizienten Ausgleich suchst oder eine gezielte therapeutische Begleitung wünschst: Personal Training ist die intensivste Form der Selbstfürsorge. Wir nutzen moderne Trainingslehre, um dich körperlich und mental zu stärken.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das bietet dir dein Personal Training:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Maßgeschneiderte Praxis:", "type": "text"}, {"text": " Jede Stunde wird individuell für deine Tagesform und deine langfristigen Ziele (z.B. Schmerzfreiheit, Stressabbau oder Flexibilität) konzipiert.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Flexible Gestaltung:", "type": "text"}, {"text": " Wir richten uns nach deinem Terminkalender und schaffen so einen festen Ankerpunkt für deine Gesundheit in deinem Alltag.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Exklusiver Raum:", "type": "text"}, {"text": " Genieße die volle Aufmerksamkeit in einem geschützten Rahmen, der Raum für Fragen, Korrekturen und tiefe Entspannung bietet.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitlicher Fokus:", "type": "text"}, {"text": " Wir betrachten nicht nur die Bewegung, sondern unterstützen dich auch mit Impulsen für Achtsamkeit und Balance in deinem Lebensstil.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Investiere in dich selbst – wir begleiten dich mit Herz und Verstand.", "type": "text"}]}]	personal-training	2026-03-01 16:15:27.003	2026-03-14 14:34:38.667	\N	1	1	\N	350
109	aib7cfklwvy0a0e39vki1uew	Personal Training	Maximale Aufmerksamkeit für deine persönlichen Ziele. Im Personal Training stehst du im Mittelpunkt. Wir entwickeln ein maßgeschneidertes Konzept aus Yoga, Kraft und Achtsamkeit, das perfekt in dein Leben passt – für nachhaltige Erfolge und eine tiefe Verbindung zu dir selbst.	[{"type": "heading", "level": 2, "children": [{"text": "Individuell. Präzise. Wirkungsvoll.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Manchmal braucht es einen ganz privaten Rahmen, um über sich hinauszuwachsen oder nach Verletzungen sicher zurück in die Kraft zu finden. In unseren Eins-zu-eins-Einheiten widmen wir uns ausschließlich deiner Anatomie, deinen Bedürfnissen und deinem Tempo. Mit hoher fachlicher Expertise schaffen wir eine Atmosphäre, in der du dich vollkommen sicher und professionell betreut fühlst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du als vielbeschäftigte Person einen effizienten Ausgleich suchst oder eine gezielte therapeutische Begleitung wünschst: Personal Training ist die intensivste Form der Selbstfürsorge. Wir nutzen moderne Trainingslehre, um dich körperlich und mental zu stärken.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das bietet dir dein Personal Training:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Maßgeschneiderte Praxis:", "type": "text"}, {"text": " Jede Stunde wird individuell für deine Tagesform und deine langfristigen Ziele (z.B. Schmerzfreiheit, Stressabbau oder Flexibilität) konzipiert.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Flexible Gestaltung:", "type": "text"}, {"text": " Wir richten uns nach deinem Terminkalender und schaffen so einen festen Ankerpunkt für deine Gesundheit in deinem Alltag.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Exklusiver Raum:", "type": "text"}, {"text": " Genieße die volle Aufmerksamkeit in einem geschützten Rahmen, der Raum für Fragen, Korrekturen und tiefe Entspannung bietet.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitlicher Fokus:", "type": "text"}, {"text": " Wir betrachten nicht nur die Bewegung, sondern unterstützen dich auch mit Impulsen für Achtsamkeit und Balance in deinem Lebensstil.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Investiere in dich selbst – wir begleiten dich mit Herz und Verstand.", "type": "text"}]}]	personal-training	2026-03-01 16:15:27.003	2026-03-14 14:34:38.667	2026-03-14 14:34:38.789	1	1	\N	350
80	vha0pgzxcwz9tm8xcrec0n05	Heilende Herzen: Psychologische Beratung & Elterncoaching	Schwerpunkt: Elterncoaching / Müttercoaching / Innere-Kind-Arbeit	[{"type": "paragraph", "children": [{"text": "Das Leben als Frau und Mutter bringt oft ungeahnte Herausforderungen mit sich. Bei „Heilende Herzen“ biete ich dir einen geschützten Raum, um Themen wie Stress, Wut und tiefsitzende Schuldgefühle achtsam zu betrachten und zu wandeln. Mein Ansatz ist ganzheitlich: Wir blicken gemeinsam auf dein Nervensystem, deine Prägungen und deine individuellen Ressourcen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Schwerpunkte für dich:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Eltern- & Mütterberatung", "type": "text"}, {"text": ": Unterstützung in Erziehungsfragen und bei der Neufindung der eigenen Rolle als Mutter.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Innere-Kind-Arbeit", "type": "text"}, {"text": ": Liebevolle Aufarbeitung biografischer Prägungen für mehr Freiheit im Hier und Jetzt.", "type": "text"}]}]}]	heilende-herzen-psychologische-beratung-and-elterncoaching	2026-03-05 10:45:10.738	2026-03-10 20:59:24.894	\N	1	1	\N	550
118	duoafskf6l6bpdf7nqjnb2ti	Yin Yoga	Finde die Ruhe im Sein. Während die Welt um dich herum immer schneller wird, laden wir dich ein, bei uns in Norderstedt ganz anzukommen. Yin Yoga ist deine Einladung zur absoluten Entschleunigung. Es ist ein meditativer Weg, der Körper und Geist auf sanfte Weise in Einklang bringt.	[{"type": "heading", "level": 2, "children": [{"text": "Dein Weg zur inneren Ruhe", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In unseren Yin Yoga Stunden lassen wir die Anspannung des Alltags bewusst hinter uns. Im Gegensatz zu aktiveren Stilen verweilen wir hier für mehrere Minuten in sitzenden oder liegenden Positionen. Dies ermöglicht es nicht nur deinen Muskeln, sondern auch dem tiefliegenden Bindegewebe (Faszien), Schicht für Schicht loszulassen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Achtsamkeit für jede Generation", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Egal welches Alter, Yin Yoga bietet dir den Raum, ganz bei dir selbst zu sein. Durch den Einsatz von Hilfsmitteln wie Bolstern, Decken und Blöcken passen unsere LehrerInnen jede Übung individuell an deine Anatomie an, sodass du dich sicher und getragen fühlst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was dich erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Tiefe Regeneration: Durch langes Halten fördern wir die Flexibilität der Gelenke und regen den Energiefluss im Körper an.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Mentale Klarheit: Die meditative Stille hilft dir, dein Nervensystem zu beruhigen und Stress nachhaltig abzubauen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Individuelle Begleitung: Wir achten darauf, dass du genau die Unterstützung erhältst, die dein Körper heute braucht.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Komm vorbei und erlebe, wie wohltuend es ist, einfach nur zu sein.", "type": "text"}]}]	yin-yoga	2026-02-22 15:08:43.056	2026-03-15 11:01:54.287	2026-03-15 11:01:54.466	1	1	\N	30
18	h2n7sdh5tgmgmu9v8ljj11qn	Krankenkassenzertifizierte Hatha Yoga Kurse	Gönn dir eine Auszeit, die sich doppelt auszahlt. Unsere Präventionskurse sind von der ZPP zertifiziert und werden von den gesetzlichen Krankenkassen bezuschusst. Egal ob du einen Ausgleich zum stressigen Uni- oder Joballtag suchst oder deine Beweglichkeit bis ins hohe Alter erhalten möchtest. Hier findest du professionelle Anleitung in einer Gemeinschaft, die dich trägt.	[{"type": "paragraph", "children": [{"text": "In unseren zertifizierten Präventionskursen bei bodybalance begegnen wir dir genau dort, wo du gerade stehst, egal welches Alter oder Level. Diese Kurse sind nach den strengen Qualitätskriterien der ", "type": "text"}, {"rel": "noopener, nofollow, noreferrer", "url": "https://www.zentrale-pruefstelle-praevention.de/", "type": "link", "target": "_blank, _self, _top", "children": [{"text": "Zentralen Prüfstelle Prävention (ZPP)", "type": "text"}]}, {"text": "  geprüft und werden von den gesetzlichen Krankenkassen bezuschusst. Der genaue Betrag variiert abhängig von deiner Krankenkasse. Bitte erkundige dort über die Details.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir kombinieren klassisches Hatha Yoga mit modernen Ansätzen zur Stressbewältigung, um dir ein Fundament für mehr Gelassenheit im Alltag zu bieten. In einer wertschätzenden Atmosphäre lernst du, achtsam mit deinem Körper umzugehen, deine Muskulatur sanft zu kräftigen und dein Nervensystem durch gezielte Atemübungen zur Ruhe zu bringen. Unser Fokus liegt dabei immer auf einer gesundheitsorientierten und individuellen Ausführung, die sich flexibel an deine körperlichen Voraussetzungen anpasst. Am Ende der Kursreihe (meist 8 bis 10 Termine) erhältst du von uns eine Teilnahmebescheinigung, die du einfach bei deiner Krankenkasse einreichst, um deine Erstattung zu erhalten.", "type": "text"}]}]	krankenkassenzertifizierte-hatha-yoga-kurse	2026-02-22 14:51:24.737	2026-03-15 10:54:43.84	\N	1	1	\N	20
119	hvibj1h8soo2tqq02264agpn	Power Yoga	Fokussiert, fließend, lebendig. Power Yoga ist die moderne Antwort auf einen bewegten Alltag. Hier verbinden wir kraftvolle Asanas mit fließenden Übergängen zu einem Workout für Körper und Geist. Spüre deine eigene Stärke und finde gleichzeitig die Ruhe im Fokus.	[{"type": "heading", "level": 2, "children": [{"text": "Körperliche Vitalität trifft auf mentale Stärke", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Power Yoga ist ein dynamischer, fitnessorientierter Yoga-Stil, der dich ins Schwitzen bringt und gleichzeitig deinen Kopf klärt. In fließenden Sequenzen (Vinyasas) verbinden wir die Bewegung harmonisch mit deinem Atem. Das stärkt nicht nur dein Herz-Kreislauf-System, sondern verbessert auch deine Ausdauer, Kraft und Balance.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Yoga für Macher und Entdecker", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du nach einem langen Tag im Büro den Kopf frei bekommen willst oder als Student einen sportlichen Ausgleich suchst – Power Yoga ist für alle gedacht, die Bewegung lieben. Trotz der Dynamik achten wir präzise auf die anatomisch korrekte Ausrichtung, damit du sicher und gesund trainierst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich in der Stunde:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzkörper-Workout:", "type": "text"}, {"text": " Wir kräftigen die Tiefenmuskulatur und fördern deine Flexibilität in jeder Bewegung.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Meditation in Bewegung:", "type": "text"}, {"text": " Durch die stetige Verbindung von Atem und Übung findest du in einen meditativen „Flow“, der den Alltagsstress einfach verblassen lässt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Inklusive Power:", "type": "text"}, {"text": " Unsere LehrerInnen bieten für jede Übung verschiedene Intensitätsstufen an, sodass du dich unabhängig von deinem Alter oder Fitnesslevel gefordert, aber niemals überfordert fühlst.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Roll deine Matte aus uns sei dabei.", "type": "text"}]}]	power-yoga	2026-02-22 15:14:09.563	2026-03-15 11:03:34.322	2026-03-15 11:03:34.444	1	1	\N	40
65	i1hoc2h90g1d4ihdv96kuasb	Tanz dich frei	Jeden 1. Freitag im Monat: Tanz dich frei im BodyBalance Norderstedt. Ohne feste Schritte, auf Spendenbasis. Schalte den Kopf aus & tanze dich ins Wochenende!	[{"type": "paragraph", "children": [{"text": "tanz dich FREItag an jedem ersten Freitag im Monat (außer an Feiertagen) von 18:00 bis 19:30 Uhr im BodyBalance.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Schick' mir deine Songwünsche und du gestaltest den Abend mit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tanzen als Ressource oder einfach nur zum Spaß haben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Energieausgleich auf Spendenbasis.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Lasst uns FREIdrehen!", "type": "text"}]}]	tanz-dich-frei	2026-03-01 15:23:24.762	2026-03-15 11:35:58.398	\N	1	1	\N	80
110	lq294dx001xw1s5k0l1msuww	Geistiges & Schamanisches Heilen	Tauche ein in eine Welt jenseits der Logik. Wiebke Steinbeck begleitet dich mit energetischen Heilbehandlungen, schamanischen Impulsen und Lesungen aus dem morphischen Feld. Löse Blockaden, aktiviere deine Selbstheilungskräfte und erfahre eine tiefe Rückverbindung zu deinem wahren Kern – für mehr Klarheit, Heilung und spirituelles Erwachen.	[{"type": "paragraph", "children": [{"text": "Ein Raum zum Ankommen, Loslassen und wieder in Verbindung mit dir selbst zu kommen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meiner Arbeit verbinde ich energetisches, geistiges und schamanisches Heilen mit Herzverbindung, Klang und achtsamer Körperarbeit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich begleite dich dabei, zur Ruhe zu kommen, innere Spannungen zu lösen und wieder mehr bei dir selbst anzukommen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Für wen ist die Behandlung geeignet?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Begleitung unterstützt dich, wenn du:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "dich erschöpft oder innerlich unruhig fühlst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "dich nach mehr Ruhe und innerer Klarheit sehnst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "emotionale Themen oder wiederkehrende Muster lösen möchtest.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "dich in einer herausfordernden Lebensphase befindest.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "wieder mehr in Verbindung mit deinem Körper kommen möchtest.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Behandlung & Wirkung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Jede Sitzung wird individuell auf dich abgestimmt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich arbeite mit:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "energetischer und geistiger Heilarbeit", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "schamanischen Methoden und Trancereisen", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Herzarbeit und Bewusstseinsprozessen", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Klang zur Entspannung und Harmonisierung", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "achtsamer Heilmassage zur Unterstützung des Körpers", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Die energetisch/schamanische Heil-Behandlung kann Spannungen lösen, das Nervensystem beruhigen und neue Klarheit entstehen lassen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Hinweis", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Arbeit ersetzt keine medizinische oder therapeutische Behandlung, kann diese jedoch sinnvoll ergänzen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Terminvereinbarung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du dich angesprochen fühlst, melde dich gerne bei mir.                    ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich, dich auf deinem Weg begleiten zu dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wiebke", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	geistiges-and-schamanisches-heilen	2026-03-14 15:15:46.083	2026-03-20 18:39:51.646	\N	1	1	\N	79
1	xk8wylbtvvw7kmp41ne2vk97	Hatha Yoga	Der perfekte Einstieg: Verbinde Körper und Geist durch klassische Haltungen und bewusste Atmung für mehr Entspannung und Fokus im Alltag.	[{"type": "paragraph", "children": [{"text": "In unseren Hatha Yoga Stunden schaffen wir einen Raum der Ruhe inmitten des Alltags in Norderstedt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Hatha Yoga ist die Basis für alle, die achtsam mit sich umgehen möchten. Es bringt Menschen jeden Alters und Levels zusammen:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Klassische Asanas:", "type": "text"}, {"text": " Wir nehmen uns Zeit, die einzelnen Körperhaltungen (Asanas) präzise und gesundheitsbewusst auszuführen. Das ist ideal, um Entspannung zu fördern, Kraft aufzubauen und die Flexibilität zu fördern.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Atem & Fokus:", "type": "text"}, {"text": " Durch gezielte Atemübungen (Pranayama) lernst du, dein Nervensystem zu beruhigen und mentale Klarheit zu finden.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Inklusiv & Individuell:", "type": "text"}, {"text": " Egal welches Alter oder Level du hast, unsere YogalehrerInnen passen die Übungen an deine individuellen Bedürfnisse an, sodass du dich jederzeit sicher und gut aufgehoben fühlst.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Komm vorbei und spüre, wie du gestärkt und gelassen aus der Stunde gehst.", "type": "text"}]}]	hatha-yoga	2026-02-20 17:36:25.616	2026-03-15 10:55:58.43	\N	1	1	\N	10
120	b8jrz2kcqrcd9hl1o78dx3uz	Aerial Yoga	Lass den Alltag unter dir und finde eine neue Perspektive. Im Aerial Yoga nutzen wir ein großes Tuch als Partner, das dich trägt, stützt und dir hilft, tief in die Entspannung einzutauchen. Ein spielerisches und zugleich tief wirksames Erlebnis für Körper und Geist.	[{"type": "heading", "level": 2, "children": [{"text": "Getragen werden und Loslassen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Aerial Yoga kombiniert klassische Yoga-Asanas mit Elementen aus der Luftakrobatik – doch keine Sorge, es geht nicht um Zirkuskunst, sondern um dein Wohlbefinden. Das weiche Tuch nimmt dein Körpergewicht teilweise oder ganz auf, wodurch Gelenke und die Wirbelsäule spürbar entlastet werden. Besonders Umkehrhaltungen werden so für jeden zugänglich und sicher erlebbar.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein Gefühl von Freiheit für alle Generationen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du als junger Mensch nach einem neuen Körpergefühl suchst oder als erfahrener Yogi deinen Rücken entlasten möchtest: Das Tuch passt sich dir an. Unsere LehrerInnen begleiten dich behutsam, sodass du Vertrauen in die Schwerkraft und in dich selbst gewinnst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich in der Luft:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Tiefe Entspannung:", "type": "text"}, {"text": " Das sanfte Schaukeln im Tuch beruhigt das Nervensystem und fördert ein tiefes Gefühl von Geborgenheit.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Kraft & Flexibilität:", "type": "text"}, {"text": " Durch die Instabilität des Tuches aktivierst du spielerisch deine Tiefenmuskulatur und steigerst deine Beweglichkeit.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Perspektivwechsel:", "type": "text"}, {"text": " In den Umkehrhaltungen darf dein Rücken einfach mal \\"lang\\" werden – ein Segen bei Verspannungen im Nacken- und Schulterbereich.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Trau dich abzuheben – wir fangen dich auf.", "type": "text"}]}]	aerial-yoga	2026-02-22 15:27:27.405	2026-03-15 11:05:10.495	2026-03-15 11:05:10.604	1	1	\N	50
4	exfgqb1gperkc29fflquiw1q	Ayurveda Massage	Erlebe tiefe Regeneration durch warme Öle und fließende Griffe. Eine Wohltat für dein Nervensystem und ein Weg zurück zu deiner inneren Mitte.	[{"type": "paragraph", "children": [{"text": "Tauche ein in eine jahrtausendealte Tradition der Heilung und Entspannung. Unsere Ayurveda-Massagen sind mehr als nur eine Auszeit – sie sind ein Ritual für Körper und Seele.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Was dich erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Öle:", "type": "text"}, {"text": " Wir verwenden hochwertige, warme Öle, die speziell auf deine Bedürfnisse abgestimmt sind, um die Haut zu nähren und den Energiefluss zu harmonisieren.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Wirkung:", "type": "text"}, {"text": " Durch sanfte, rhythmische Streichungen werden Blockaden gelöst, der Lymphfluss angeregt und die Entgiftung des Körpers unterstützt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Tiefe Ruhe:", "type": "text"}, {"text": " Besonders in stressigen Lebensphasen bietet die Ayurveda Massage einen sicheren Hafen, um das Gedankenkarussell zu stoppen und die eigene Lebendigkeit wieder zu spüren.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Ob als Ergänzung zu deiner Yoga-Praxis oder als gezielte Unterstützung für deine Gesundheit – wir laden dich ein, loszulassen und neue Kraft zu schöpfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Entsprechend der indischen Tradition massieren bei uns in der bodybalance Frauen nur Frauen und Männer nur Männer.", "type": "text"}]}]	ayurveda-massage	2026-02-21 14:14:39.341	2026-03-15 11:28:04.753	\N	1	1	\N	100
67	u7o8rfoswprj6se8rwrfm2jg	Frauenkreise	Ein heiliger Raum für Frauen: Erlebe tiefen Austausch, energetische Impulse und das Herzstück unserer Arbeit – die Heilmeditation. Empfangen im Moment, schenkt sie dir tiefe Erkenntnisse und ein anhaltendes Gefühl von Frieden. Wachse gemeinsam mit uns aus der tiefen Verbundenheit deiner Seele heraus.	[{"type": "heading", "level": 2, "children": [{"text": "Der Heilkreis für Frauen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meinem Heilkreis für Frauen erlebst du alles im Einklang mit der geistigen Welt. Du hast die Möglichkeit zu lernen, zu fühlen sowie miteinander zu wachsen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bei meinem Heilkreis für Frauen gehe ich durch Co-Creation auf alle Anwesenden ein und gebe energetische Impulse zur aktuellen Zeit. Wir tauschen uns gemeinsam aus und wachsen dadurch aus der tiefen Verbundenen mit der eigenen Seele.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "🧚DAS HERZSTÜCK🧚", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Heilmeditation", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Heilmeditation, die ich für jeden Kreis empfange, ist ein Geschenk aus der geistigen Welt. Sie wird mir nicht im Voraus gegeben – sie entsteht im Moment, wenn die Frauen versammelt sind und der Raum sich öffnet. Diese lebendige Qualität macht jede Meditation einzigartig und unwiederholbar.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Frauen berichten nach diesen Meditationen von tiefen Erkenntnissen, emotionaler Befreiung, körperlichen Befreiung vom Schmerzen, und einem anhaltenden Gefühl von Frieden und Geborgenheit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du musst nichts mitbringen außer dir selbst und deiner Bereitschaft, dich zu öffnen.", "type": "text"}]}]	frauenkreise	2026-03-01 15:25:27.485	2026-03-15 23:01:41.883	\N	1	1	\N	410
56	tes990ni35p39k955qy728qi	Yoga für Menschen mit körperlichen Einschränkungen	Yoga passt sich dir an, nicht umgekehrt. In diesem Kurs schaffen wir einen Raum, in dem körperliche Einschränkungen kein Hindernis, sondern ein Ausgangspunkt für achtsame Bewegung sind. Erlebe Gemeinschaft und Wohlbefinden in deinem ganz eigenen Rhythmus – hier in Norderstedt.	[{"type": "heading", "level": 2, "children": [{"text": "Dein Körper, dein Weg", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In unseren Stunden für Menschen mit körperlichen Einschränkungen steht die Freude an der Bewegung und die individuelle Begleitung im Vordergrund. Wir nutzen eine Vielzahl an Hilfsmitteln wie Stühle, Gurte und Bolster, um die klassischen Asanas so zu modifizieren, dass sie sich für dich sicher und stärkend anfühlen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Inklusivität ohne Kompromisse", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Egal, ob du aufgrund von Alter, chronischen Erkrankungen oder temporären Verletzungen eingeschränkt bist – wir begegnen dir mit tiefem Verständnis und fachlicher Expertise. Unsere LehrerInnen sind darin geschult, die Praxis präzise auf deine Bedürfnisse abzustimmen, sodass du dich jederzeit gut aufgehoben fühlst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was dich in diesem Kurs erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Sanfte Mobilisation:", "type": "text"}, {"text": " Wir fördern deine Beweglichkeit und kräftigen deine Muskulatur auf eine Weise, die deine Gelenke schont.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Atem & Entspannung:", "type": "text"}, {"text": " Lerne Techniken kennen, die dir helfen, Schmerzen zu lindern und dein Nervensystem nachhaltig zu beruhigen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Wertschätzende Gemeinschaft:", "type": "text"}, {"text": " Erlebe eine Gruppe, in der Vielfalt gefeiert wird und jeder in seiner Ganzheit willkommen ist.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Komm so, wie du bist – wir freuen uns darauf, dich zu begleiten.", "type": "text"}]}]	yoga-fuer-menschen-mit-koerperlichen-einschraenkungen	2026-02-25 09:34:10.434	2026-03-14 18:32:32.786	\N	1	1	\N	21
112	tes990ni35p39k955qy728qi	Yoga für Menschen mit körperlichen Einschränkungen	Yoga passt sich dir an, nicht umgekehrt. In diesem Kurs schaffen wir einen Raum, in dem körperliche Einschränkungen kein Hindernis, sondern ein Ausgangspunkt für achtsame Bewegung sind. Erlebe Gemeinschaft und Wohlbefinden in deinem ganz eigenen Rhythmus – hier in Norderstedt.	[{"type": "heading", "level": 2, "children": [{"text": "Dein Körper, dein Weg", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In unseren Stunden für Menschen mit körperlichen Einschränkungen steht die Freude an der Bewegung und die individuelle Begleitung im Vordergrund. Wir nutzen eine Vielzahl an Hilfsmitteln wie Stühle, Gurte und Bolster, um die klassischen Asanas so zu modifizieren, dass sie sich für dich sicher und stärkend anfühlen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Inklusivität ohne Kompromisse", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Egal, ob du aufgrund von Alter, chronischen Erkrankungen oder temporären Verletzungen eingeschränkt bist – wir begegnen dir mit tiefem Verständnis und fachlicher Expertise. Unsere LehrerInnen sind darin geschult, die Praxis präzise auf deine Bedürfnisse abzustimmen, sodass du dich jederzeit gut aufgehoben fühlst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was dich in diesem Kurs erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Sanfte Mobilisation:", "type": "text"}, {"text": " Wir fördern deine Beweglichkeit und kräftigen deine Muskulatur auf eine Weise, die deine Gelenke schont.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Atem & Entspannung:", "type": "text"}, {"text": " Lerne Techniken kennen, die dir helfen, Schmerzen zu lindern und dein Nervensystem nachhaltig zu beruhigen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Wertschätzende Gemeinschaft:", "type": "text"}, {"text": " Erlebe eine Gruppe, in der Vielfalt gefeiert wird und jeder in seiner Ganzheit willkommen ist.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Komm so, wie du bist – wir freuen uns darauf, dich zu begleiten.", "type": "text"}]}]	yoga-fuer-menschen-mit-koerperlichen-einschraenkungen	2026-02-25 09:34:10.434	2026-03-14 18:32:32.786	2026-03-14 18:32:32.936	1	1	\N	21
59	u59tgq8zih2ucdd1lklikdcu	Gesundheitskurse	Erlebe Bewegung als Schlüssel zu deiner Gesundheit und deinem Wohlbefinden. In meinen Kursen am Campus erfährst du in einer ruhigen, achtsamen Atmosphäre, wie gezielte Übungen deine Schmerzen lindern, deine Beweglichkeit fördern und dir neue Energie schenken können. Ganz gleich, welches Ziel du verfolgst – wir stellen deine individuellen Bedürfnisse in den Mittelpunkt.	[{"type": "heading", "level": 2, "children": [{"text": "Achtsame Bewegung für deine Lebensqualität", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Stell dir vor, dein Körper findet durch gezielte Übungen wieder zu mehr Leichtigkeit, Stärke und Ausgeglichenheit. In diesem Angebot lernst du, wie wohltuend und heilsam Bewegung in unterschiedlichsten Lebenssituationen wirken kann. Wir üben in einer wertschätzenden Atmosphäre, die dir den Raum und die Zeit gibt, herauszufinden, welche Bewegungen deinem Körper wirklich guttun.", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Was dich erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Impulse", "type": "text"}, {"text": ": Gezielte Dehnungs- und Kräftigungsübungen, die genau dort ansetzen, wo du Unterstützung benötigst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Förderung", "type": "text"}, {"text": ": Wir verbessern gemeinsam deine Koordination und schenken dir tiefe Entspannung für deinen Alltag.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Vielseitige Methoden", "type": "text"}, {"text": ": Ich nutze mein Wissen aus Yoga, Pilates, Feldenkrais und der Schmerztherapie nach Liebscher & Bracht, um dir situationsgerechte Impulse zu geben.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Inklusiver Ansatz", "type": "text"}, {"text": ": Ganz gleich, in welchem Alter oder mit welchen körperlichen Voraussetzungen du zu mir kommst – die Freude an der Bewegung und die Erfahrung gemeinsamer Stärke bilden den Kern unserer Arbeit.", "type": "text"}]}]}]	gesundheitskurse	2026-02-28 16:34:04.246	2026-03-15 11:05:27.224	\N	1	1	\N	210
121	u59tgq8zih2ucdd1lklikdcu	Gesundheitskurse	Erlebe Bewegung als Schlüssel zu deiner Gesundheit und deinem Wohlbefinden. In meinen Kursen am Campus erfährst du in einer ruhigen, achtsamen Atmosphäre, wie gezielte Übungen deine Schmerzen lindern, deine Beweglichkeit fördern und dir neue Energie schenken können. Ganz gleich, welches Ziel du verfolgst – wir stellen deine individuellen Bedürfnisse in den Mittelpunkt.	[{"type": "heading", "level": 2, "children": [{"text": "Achtsame Bewegung für deine Lebensqualität", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Stell dir vor, dein Körper findet durch gezielte Übungen wieder zu mehr Leichtigkeit, Stärke und Ausgeglichenheit. In diesem Angebot lernst du, wie wohltuend und heilsam Bewegung in unterschiedlichsten Lebenssituationen wirken kann. Wir üben in einer wertschätzenden Atmosphäre, die dir den Raum und die Zeit gibt, herauszufinden, welche Bewegungen deinem Körper wirklich guttun.", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Was dich erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Impulse", "type": "text"}, {"text": ": Gezielte Dehnungs- und Kräftigungsübungen, die genau dort ansetzen, wo du Unterstützung benötigst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Förderung", "type": "text"}, {"text": ": Wir verbessern gemeinsam deine Koordination und schenken dir tiefe Entspannung für deinen Alltag.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Vielseitige Methoden", "type": "text"}, {"text": ": Ich nutze mein Wissen aus Yoga, Pilates, Feldenkrais und der Schmerztherapie nach Liebscher & Bracht, um dir situationsgerechte Impulse zu geben.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Inklusiver Ansatz", "type": "text"}, {"text": ": Ganz gleich, in welchem Alter oder mit welchen körperlichen Voraussetzungen du zu mir kommst – die Freude an der Bewegung und die Erfahrung gemeinsamer Stärke bilden den Kern unserer Arbeit.", "type": "text"}]}]}]	gesundheitskurse	2026-02-28 16:34:04.246	2026-03-15 11:05:27.224	2026-03-15 11:05:27.397	1	1	\N	210
100	z5kjg6xcbijhyq8r1xzajhvx	Sexual- und Paartherapie	Jede Beziehung ist eine Reise, die Mut und Aufmerksamkeit erfordert. In unserer therapeutischen Begleitung bieten wir euch einen geschützten Raum, um festgefahrene Muster zu lösen, Kommunikation neu zu beleben und eine tiefere Ebene der Intimität und des Verständnisses zu finden auf eine wertschätzende, professionelle und vollkommen offene Weise.	[{"type": "heading", "level": 2, "children": [{"text": "Verbindung neu entdecken", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Krisen oder Sprachlosigkeit in der Partnerschaft sowie sexuelle Herausforderungen sind oft Wegweiser zu einem tieferen Verständnis eurer Bedürfnisse. In der Therapie betrachten wir eure Situation mit fachlicher Präzision und tiefem Mitgefühl, um gemeinsam Wege zu finden, die eure emotionale und körperliche Verbindung stärken.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein geschützter Raum für alle Lebensphasen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob ihr als junges Paar am Anfang eures gemeinsamen Weges steht oder nach Jahrzehnten der Partnerschaft neue Impulse sucht: Wir begegnen euch mit Offenheit für alle Beziehungsmodelle und Lebensentwürfe. In unserem Studio achten wir darauf, dass sich jeder Einzelne gehört, gesehen und in seiner Individualität respektiert fühlt.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was euch in der Begleitung erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Achtsame Kommunikation:", "type": "text"}, {"text": " Wir erlernen gemeinsam Werkzeuge, um Wünsche und Grenzen klar und liebevoll auszudrücken.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Lösung von Blockaden:", "type": "text"}, {"text": " Wir identifizieren behutsam die Ursachen für emotionale oder sexuelle Rückzugsmuster und entwickeln neue, nährende Rituale.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitlicher Ansatz:", "type": "text"}, {"text": " Wir verbinden psychologische Tiefe mit achtsamen Körperwahrnehmungsübungen, um Kopf und Herz wieder in Einklang zu bringen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Absolute Vertraulichkeit:", "type": "text"}, {"text": " Eure Intimität ist bei uns sicher. Wir bieten einen urteilsfreien Rahmen, in dem alles ausgesprochen werden darf.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Findet zurück zu einem Miteinander, das euch beide erfüllt.", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Feedback eines Klientenpaares:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "\\"Wie wir unsere Liebe wiedergefunden haben oder: Paarberatung bei Carmen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Vielleicht erkennst du dich wieder: Junge Eltern eines Kleinkindes, voller Alltag und keine Zeit für Zweisamkeit. Die Luft ist irgendwie raus und am Abend fällt man einfach nur müde aufs Sofa und guckt Fernsehen. Ich als Mama war nur in der Verantwortung. Das Kind braucht einen doch 24 h und einfach immer. Der Haushalt muss perfekt sein. Irgendwie haben wir uns als Paar auf dem Weg verloren ohne es zu merken. Wir haben immer gesagt: \\"Irgendwann sind wir wieder dran\\". Den ganzen Tag für ein Kind da zu sein, das sehr viel Nähe braucht, hat meine ganzen Kapazitäten aufgebraucht und am Abend wollte ich nur Abstand haben, während mein Mann den ganzen Tag gearbeitet hat und gerne Nähe gehabt hätte. Wir haben uns immer vertröstet und dann eines Tages festgestellt, dass das einzige was uns verbindet, unser Kind ist. Wo waren die gemeinsamen Hobbies, die wir vorher hatten? Wo war die Spontanität? Das gemeinsame Lachen, die Lust? Es schien alles irgendwie begraben zu sein und wir waren beide unglücklich und kurz davor uns zu trennen. Dann kamen wir zu Carmen und haben mit ihrer Hilfe einen Prozess durchlaufen, der uns gezeigt hat, wer wir eigentlich sind. Carmen hat uns mit ihrer freundlichen und professionellen Art total abgeholt. Sie hat uns zugehört und als Übersetzerin für die Gefühle des Anderen fungiert. Wir dachten immer, dass wir uns verstehen und über alles reden können, doch jeder hatte unausgesprochene Themen und jeder war verletzt durch den anderen. Carmen hat uns mit verschiedenen kreativen Methoden Möglichkeiten aufgezeigt, nie geurteilt oder gesagt was wir machen sollen. Sie hat uns einfach gehört und gesehen und geholfen, dass wir uns gegenseitig wieder hören und sehen. Wir standen kurz vor einer Trennung und jetzt sind wir wieder verliebt und glücklich wie zum Zeitpunkt unserer Hochzeit. Wir haben viel verändert und nehmen uns gegenseitig wieder anders wahr. Wir sind nicht mehr nur Eltern, sondern wieder ein Paar, nur eben mit Kind. Unser kleiner Sohn ist so glücklich, dass wir wieder eine harmonische Familie sind. Wir möchten Carmen von Herzen danken für ihr Einfühlungsvermögen und die Hilfe, die sie unserer Liebe gegeben hat\\"", "type": "text"}]}]	sexual-und-paartherapie	2026-02-22 16:28:31.44	2026-03-10 20:56:22.896	2026-03-10 20:56:23.008	1	1	\N	400
26	hvibj1h8soo2tqq02264agpn	Power Yoga	Fokussiert, fließend, lebendig. Power Yoga ist die moderne Antwort auf einen bewegten Alltag. Hier verbinden wir kraftvolle Asanas mit fließenden Übergängen zu einem Workout für Körper und Geist. Spüre deine eigene Stärke und finde gleichzeitig die Ruhe im Fokus.	[{"type": "heading", "level": 2, "children": [{"text": "Körperliche Vitalität trifft auf mentale Stärke", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Power Yoga ist ein dynamischer, fitnessorientierter Yoga-Stil, der dich ins Schwitzen bringt und gleichzeitig deinen Kopf klärt. In fließenden Sequenzen (Vinyasas) verbinden wir die Bewegung harmonisch mit deinem Atem. Das stärkt nicht nur dein Herz-Kreislauf-System, sondern verbessert auch deine Ausdauer, Kraft und Balance.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Yoga für Macher und Entdecker", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du nach einem langen Tag im Büro den Kopf frei bekommen willst oder als Student einen sportlichen Ausgleich suchst – Power Yoga ist für alle gedacht, die Bewegung lieben. Trotz der Dynamik achten wir präzise auf die anatomisch korrekte Ausrichtung, damit du sicher und gesund trainierst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich in der Stunde:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzkörper-Workout:", "type": "text"}, {"text": " Wir kräftigen die Tiefenmuskulatur und fördern deine Flexibilität in jeder Bewegung.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Meditation in Bewegung:", "type": "text"}, {"text": " Durch die stetige Verbindung von Atem und Übung findest du in einen meditativen „Flow“, der den Alltagsstress einfach verblassen lässt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Inklusive Power:", "type": "text"}, {"text": " Unsere LehrerInnen bieten für jede Übung verschiedene Intensitätsstufen an, sodass du dich unabhängig von deinem Alter oder Fitnesslevel gefordert, aber niemals überfordert fühlst.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Roll deine Matte aus uns sei dabei.", "type": "text"}]}]	power-yoga	2026-02-22 15:14:09.563	2026-03-15 11:03:34.322	\N	1	1	\N	40
129	pee865r47t1xpzlgcsa4ci50	YogalehrerInnen Ausbildung	Begib dich auf eine Reise zu dir selbst und lerne, andere auf ihrem Weg zu inspirieren. Unsere fundierte Ausbildung verbindet jahrtausendealte Tradition mit moderner Anatomie und Didaktik. Werde Teil einer Gemeinschaft, die mit Herz und Verstand Yoga lehrt, fundiert, empathisch und persönlich.	[{"type": "heading", "level": 2, "children": [{"text": "Mehr als nur eine Fortbildung – eine Transformation", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Unsere Ausbildung ist darauf ausgerichtet, dich in deiner Ganzheit als zukünftige Lehrpersönlichkeit zu stärken. Wir legen Wert auf eine warme, unterstützende Atmosphäre, in der du dich sicher fühlen kannst, über dich hinauszuwachsen. Dabei kombinieren wir präzises Fachwissen mit der spirituellen Tiefe, die unser Studio ausmacht.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Inhalte, die bewegen:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Fundierte Anatomie & Physiologie:", "type": "text"}, {"text": " Lerne, wie du Yoga gesundheitsbewusst und individuell für alle Altersgruppen anpasst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Philosophie & Spiritualität:", "type": "text"}, {"text": " Tauche tief in die Yoga-Sutren und die spirituelle Seele des Yoga ein, ohne den Boden unter den Füßen zu verlieren.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Methodik & Didaktik:", "type": "text"}, {"text": " Wir vermitteln dir das Handwerkszeug, um eigene Stundenbilder kreativ zu gestalten und sicher vor Gruppen zu sprechen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Persönliches Mentoring:", "type": "text"}, {"text": " Unsere erfahrenen, freiberuflichen Dozenten begleiten dich individuell und stehen dir mit Rat und Tat zur Seite.", "type": "text"}]}]}, {"type": "heading", "level": 2, "children": [{"text": "Für wen ist diese Ausbildung?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir laden alle ein, die den Wunsch nach Tiefe verspüren – egal ob du bereits jahrelang praktizierst oder nach einem neuen beruflichen Weg suchst. Unsere Ausbildung ist so konzipiert, dass sie moderne Ästhetik mit dem traditionellen Kern des Yoga harmonisch vereint.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Deine Reise beginnt hier. Lass uns gemeinsam wachsen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Feedback aus der letzten YogalehrerInnen Ausbildung:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "\\"Carmen ist eine warmherzige, authentische und kompetente Ausbilderin, die die wunderbare Gabe hat, alle in der Ausbildung mitzunehmen. Eine Bereicherung waren auch die externen Referentinnen, die Themengebiete übernommen haben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "So wertvoll: die Räume in der BodyBalance wurden uns in der Ausbildungszeit zur Verfügung gestellt, damit wir Yoga Stunden für Freunde und Familienmitglieder anbieten konnten. Eine bessere Möglichkeit, das Gelernte anzuwenden und als angehende Yogalehrerin zu wachsen, gibt es nicht! ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für meine persönliche Entwicklung fand ich die Vertiefung in den Themenbereichen Ayurveda und Shiatsu einfach großartig! Hier ließ uns Carmen an ihrem großen Wissen teilhaben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Ausbildung fand in angenehmer, wertschätzender und fast familiärer Atmosphäre statt. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Gemeinschaft in der BodyBalance ist inspirierend und unterstützend.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Ausbildung hier zu machen, war eine der besten Entscheidungen in den letzten Jahren, die ich getroffen hatte.\\"", "type": "text"}]}]	yogalehrer-innen-ausbildung	2026-02-22 15:45:13.611	2026-03-15 12:40:17.512	2026-03-15 12:40:17.638	1	1	\N	70
130	ux1gk6bw06vem1rafkt4z6k7	Salsa, Bachata & Ladystyling	Lass den Alltag draußen und tanz dich frei! In unseren Kursen für Salsa und Bachata verbinden wir pure Lebensfreude mit eleganter Bewegung. Ob als Anfänger, Fortgeschrittener oder solo beim Ladystyling – entdecke dein Körpergefühl neu und werde Teil unserer tanzbegeisterten Gemeinschaft.	[{"type": "heading", "level": 2, "children": [{"text": "Karibisches Flair und dynamische Bewegung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tauchen Sie ein in die Welt der lateinamerikanischen Rhythmen. Wir bieten Ihnen einen strukturierten und zugleich mitreißenden Unterricht, der Technik, Taktgefühl und Spaß harmonisch vereint. Unser Angebot ist so gestaltet, dass sich jede Altersgruppe willkommen und sicher auf dem Tanzparkett fühlt.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Unsere Tanzwelten im Überblick:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Salsa & Bachata (Anfänger & Mittelstufe)", "type": "text"}, {"text": ": Lerne die Grundschritte und ersten Figuren in einer entspannten Atmosphäre. Du kannst dich jederzeit mit oder ohne Partner anmelden – wir tanzen gemeinsam.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ladystyling (Salsa, Bachata & Reggaeton)", "type": "text"}, {"text": ": Hier steht dein ganz persönlicher Ausdruck im Fokus. Lerne, deinen Körper im Einklang mit der Musik zu bewegen und verfeinere deine Eleganz und Anmut durch gezielte Schrittkombinationen (Shines).", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Salsa für Fortgeschrittene", "type": "text"}, {"text": ": Vertiefe deine Kenntnisse und bringe deine tänzerischen Fähigkeiten auf das nächste Level. In diesen Kursen setzen wir grundlegende Vorkenntnisse voraus, um fließend und präzise an anspruchsvolleren Sequenzen zu arbeiten.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Deine Termine bei uns", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dienstag (Mittelstufe): 19 Uhr Salsa | 20 Uhr Bachata (im TanzCampus Glashütte).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mittwoch (Ladystyling): 19 - 20 Uhr.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Freitag (Anfänger & Fortgeschrittene): Ab 18 Uhr Salsa & Bachata (Anfänger) sowie 20:30 Uhr Salsa (Fortgeschrittene) in den Räumen von BodyBalance.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Komm vorbei und spüre den Rhythmus – wir freuen uns auf dich!", "type": "text"}]}]	salsa	2026-02-28 17:13:47.023	2026-03-15 12:41:17.75	2026-03-15 12:41:17.873	1	1	\N	310
39	q5xd1572z91754sbdt458nc3	Shiatsu Massage	Einfach mal nichts tun müssen. Shiatsu ist eine ganzheitliche japanische Körpertherapie, die dich einlädt, den Alltag für einen Moment vollkommen loszulassen. Durch achtsamen Druck und sanfte Dehnungen bringen wir deine Lebensenergie wieder zum Fließen. Du erlebst ein Gefühl von tiefer Geborgenheit und neuer Vitalität.	[{"type": "heading", "level": 2, "children": [{"text": "Shiatsu Massage: Die Kunst der achtsamen Berührung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In der bodybalance laden wir dich ein, den Alltag für einen Moment vollkommen loszulassen. Shiatsu ist eine ganzheitliche japanische Körpertherapie, die dich unterstützt, durch das Gleichgewicht der Natur wieder ganz bei dir anzukommen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ankommen und Regenerieren", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Shiatsu bedeutet wörtlich „Fingerdruck“ und ist weit mehr als eine klassische Massage. In einer Behandlung bei uns sinkst du in eine tiefe Entspannung, während wir mit sanftem, aber bestimmtem Druck entlang der Energieleitbahnen arbeiten, um deine Lebensenergie (Qi) zu harmonisieren.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Die Fünf Elemente in dir", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In jeder Shiatsu-Sitzung achten wir auf das Zusammenspiel der fünf Wandlungsphasen, um Körper und Geist individuell in Balance zu bringen:", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Holz – Deine Vitalität:", "type": "text"}, {"text": " Wir unterstützen deinen Mut zur Veränderung und lösen Verspannungen, damit deine Energie frei und kraftvoll fließen kann.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Feuer – Deine Lebensfreude:", "type": "text"}, {"text": " Durch achtsame Berührung nähren wir die Wärme in deinem Herzen und fördern emotionale Klarheit sowie tiefe Verbundenheit.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Erde – Deine Mitte:", "type": "text"}, {"text": " Wir helfen dir, Erdung und Stabilität zu finden, damit du dich in dir selbst geborgen und genährt fühlst.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Metall – Deine Klarheit:", "type": "text"}, {"text": " Wir begleiten dich beim Loslassen von Altem und stärken deine Abwehrkräfte sowie deinen Sinn für das Wesentliche.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Wasser – Deine Urkraft:", "type": "text"}, {"text": " Wir fördern die tiefe Regeneration deiner Reserven und stärken dein Vertrauen in den Fluss des Lebens.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was Shiatsu für dich tun kann:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliches Wohlbefinden:", "type": "text"}, {"text": " Wir betrachten dich als Einheit von Körper, Geist und Seele und unterstützen deine natürlichen Selbstheilungskräfte.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Begleitung:", "type": "text"}, {"text": " Unsere erfahrenen PraktikerInnen gehen mit großer Präzision auf deine aktuellen Bedürfnisse und deine elementare Konstitution ein.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Gönn dir diesen Raum für dich – wir begleiten dich zurück in deine Mitte.", "type": "text"}]}]	shiatsu-massage	2026-02-22 16:07:21.476	2026-03-15 11:30:32.634	\N	1	1	\N	110
122	jfn9vftpnmngb7zp8zax2pyg	Feet-up Yoga	Stell deine Welt auf den Kopf, ganz ohne Druck auf Nacken und Wirbelsäule. Mit dem Feet-up Hocker erleben wir die positiven Effekte von Umkehrhaltungen auf eine völlig neue, sichere Art. Perfekt für alle, die Leichtigkeit suchen und ihren Körper aus einer neuen Perspektive entdecken wollen.	[{"type": "heading", "level": 2, "children": [{"text": "Umkehrhaltungen ohne Barrieren", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Viele wünschen sich die vitalisierende Wirkung eines Kopfstands, schrecken aber vor der Belastung für die Halswirbelsäule zurück. Hier setzt unser Feet-up Kurs an: Der ergonomische Hocker trägt dein Gewicht sicher auf den Schultern, während dein Nacken völlig frei und entspannt bleibt. Das macht diesen Kurs zum idealen „Fundament“ für alle, die sicher über sich hinauswachsen möchten.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Sicherheit für Erfahrene, Spaß für Neugierige", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du einen schnellen Energiekick suchst oder deinen Rücken entlasten willst – der Feet-up Hocker ist ein echtes Multitalent. Er ermöglicht uns nicht nur Umkehrhaltungen, sondern dient auch als vielseitiges Hilfsmittel für Kraftübungen und tiefgehende Dehnungen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich beim \\"Kopfstehen\\":", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Absolute Nackenfreiheit:", "type": "text"}, {"text": " Genieße die Vorteile des Kopfstands (verbesserte Durchblutung, Fokus), während deine Wirbelsäule sicher geschont wird.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Stärkung der Körpermitte:", "type": "text"}, {"text": " Die spielerischen Übungen auf dem Hocker aktivieren deine Tiefenmuskulatur und fördern deine Balance.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Inklusive Erfahrung:", "type": "text"}, {"text": " Dank der stabilen Konstruktion ist dieser Kurs für jedes Alter geeignet und schenkt dir sofortige Erfolgserlebnisse.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Trau dich an den Perspektivwechsel – sicher, stabil und voller Freude.", "type": "text"}]}]	feet-up-yoga	2026-02-22 15:34:21.289	2026-03-15 11:09:31.825	2026-03-15 11:09:33.997	1	1	\N	60
43	wf7eua8ssln4lfprxoapuf90	Pole Dance	Definiere Schwerkraft neu. Pole Dance verbindet akrobatisches Ganzkörpertraining mit tänzerischer Eleganz. In unserem geschützten Raum in Norderstedt lernst du, über dich hinauszuwachsen, deine Kraft aufzubauen und ein ganz neues Körpergefühl zu entwickeln – voller Freude und ohne Vorurteile.	[{"type": "heading", "level": 2, "children": [{"text": "Mehr als nur ein Workout", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Pole Dance ist ein hocheffektives Training, das Kraft, Flexibilität und Ausdauer auf einzigartige Weise kombiniert. Während du verschiedene Figuren an und um die Stange erlernst, stärkst du nicht nur deine Tiefenmuskulatur, sondern auch dein Selbstvertrauen. Es ist die perfekte Mischung aus sportlicher Herausforderung und kreativem Ausdruck.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein Raum für jede Frau", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir legen großen Wert darauf, dass unser Studio eine wertschätzende Umgebung bietet, in der Vielfalt (Diversity) gelebt wird. Egal wie alt du bist, welche Kleidergröße du trägst oder ob du sportliche Vorerfahrung hast: Wir fangen ganz von vorne an und unterstützen dich Schritt für Schritt.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich im Kurs:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzkörper-Kräftigung:", "type": "text"}, {"text": " Baue funktionale Kraft in Armen, Beinen und deiner Körpermitte auf, während du spielerisch deine Beweglichkeit verbesserst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Selbstbewusstsein & Flow:", "type": "text"}, {"text": " Erlerne fließende Kombinationen und entdecke die Freude an der Bewegung, die dich auch im Alltag strahlen lässt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Kleingruppen & Support:", "type": "text"}, {"text": " Wir trainieren in kleinen Gruppen, damit unsere LehrerInnen dich individuell und sicher bei jedem \\"Trick\\" begleiten können.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Trau dich an die Stange und spüre, was in dir steckt!", "type": "text"}]}]	pole-dance	2026-02-22 16:20:31.773	2026-03-15 12:42:57.311	\N	1	1	\N	300
115	h2n7sdh5tgmgmu9v8ljj11qn	Krankenkassenzertifizierte Hatha Yoga Kurse	Gönn dir eine Auszeit, die sich doppelt auszahlt. Unsere Präventionskurse sind von der ZPP zertifiziert und werden von den gesetzlichen Krankenkassen bezuschusst. Egal ob du einen Ausgleich zum stressigen Uni- oder Joballtag suchst oder deine Beweglichkeit bis ins hohe Alter erhalten möchtest. Hier findest du professionelle Anleitung in einer Gemeinschaft, die dich trägt.	[{"type": "paragraph", "children": [{"text": "In unseren zertifizierten Präventionskursen bei bodybalance begegnen wir dir genau dort, wo du gerade stehst, egal welches Alter oder Level. Diese Kurse sind nach den strengen Qualitätskriterien der ", "type": "text"}, {"rel": "noopener, nofollow, noreferrer", "url": "https://www.zentrale-pruefstelle-praevention.de/", "type": "link", "target": "_blank, _self, _top", "children": [{"text": "Zentralen Prüfstelle Prävention (ZPP)", "type": "text"}]}, {"text": "  geprüft und werden von den gesetzlichen Krankenkassen bezuschusst. Der genaue Betrag variiert abhängig von deiner Krankenkasse. Bitte erkundige dort über die Details.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir kombinieren klassisches Hatha Yoga mit modernen Ansätzen zur Stressbewältigung, um dir ein Fundament für mehr Gelassenheit im Alltag zu bieten. In einer wertschätzenden Atmosphäre lernst du, achtsam mit deinem Körper umzugehen, deine Muskulatur sanft zu kräftigen und dein Nervensystem durch gezielte Atemübungen zur Ruhe zu bringen. Unser Fokus liegt dabei immer auf einer gesundheitsorientierten und individuellen Ausführung, die sich flexibel an deine körperlichen Voraussetzungen anpasst. Am Ende der Kursreihe (meist 8 bis 10 Termine) erhältst du von uns eine Teilnahmebescheinigung, die du einfach bei deiner Krankenkasse einreichst, um deine Erstattung zu erhalten.", "type": "text"}]}]	krankenkassenzertifizierte-hatha-yoga-kurse	2026-02-22 14:51:24.737	2026-03-15 10:54:43.84	2026-03-15 10:54:44.03	1	1	\N	20
123	exfgqb1gperkc29fflquiw1q	Ayurveda Massage	Erlebe tiefe Regeneration durch warme Öle und fließende Griffe. Eine Wohltat für dein Nervensystem und ein Weg zurück zu deiner inneren Mitte.	[{"type": "paragraph", "children": [{"text": "Tauche ein in eine jahrtausendealte Tradition der Heilung und Entspannung. Unsere Ayurveda-Massagen sind mehr als nur eine Auszeit – sie sind ein Ritual für Körper und Seele.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Was dich erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Öle:", "type": "text"}, {"text": " Wir verwenden hochwertige, warme Öle, die speziell auf deine Bedürfnisse abgestimmt sind, um die Haut zu nähren und den Energiefluss zu harmonisieren.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Wirkung:", "type": "text"}, {"text": " Durch sanfte, rhythmische Streichungen werden Blockaden gelöst, der Lymphfluss angeregt und die Entgiftung des Körpers unterstützt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Tiefe Ruhe:", "type": "text"}, {"text": " Besonders in stressigen Lebensphasen bietet die Ayurveda Massage einen sicheren Hafen, um das Gedankenkarussell zu stoppen und die eigene Lebendigkeit wieder zu spüren.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Ob als Ergänzung zu deiner Yoga-Praxis oder als gezielte Unterstützung für deine Gesundheit – wir laden dich ein, loszulassen und neue Kraft zu schöpfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Entsprechend der indischen Tradition massieren bei uns in der bodybalance Frauen nur Frauen und Männer nur Männer.", "type": "text"}]}]	ayurveda-massage	2026-02-21 14:14:39.341	2026-03-15 11:28:04.753	2026-03-15 11:28:04.881	1	1	\N	100
32	jfn9vftpnmngb7zp8zax2pyg	Feet-up Yoga	Stell deine Welt auf den Kopf, ganz ohne Druck auf Nacken und Wirbelsäule. Mit dem Feet-up Hocker erleben wir die positiven Effekte von Umkehrhaltungen auf eine völlig neue, sichere Art. Perfekt für alle, die Leichtigkeit suchen und ihren Körper aus einer neuen Perspektive entdecken wollen.	[{"type": "heading", "level": 2, "children": [{"text": "Umkehrhaltungen ohne Barrieren", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Viele wünschen sich die vitalisierende Wirkung eines Kopfstands, schrecken aber vor der Belastung für die Halswirbelsäule zurück. Hier setzt unser Feet-up Kurs an: Der ergonomische Hocker trägt dein Gewicht sicher auf den Schultern, während dein Nacken völlig frei und entspannt bleibt. Das macht diesen Kurs zum idealen „Fundament“ für alle, die sicher über sich hinauswachsen möchten.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Sicherheit für Erfahrene, Spaß für Neugierige", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du einen schnellen Energiekick suchst oder deinen Rücken entlasten willst – der Feet-up Hocker ist ein echtes Multitalent. Er ermöglicht uns nicht nur Umkehrhaltungen, sondern dient auch als vielseitiges Hilfsmittel für Kraftübungen und tiefgehende Dehnungen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich beim \\"Kopfstehen\\":", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Absolute Nackenfreiheit:", "type": "text"}, {"text": " Genieße die Vorteile des Kopfstands (verbesserte Durchblutung, Fokus), während deine Wirbelsäule sicher geschont wird.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Stärkung der Körpermitte:", "type": "text"}, {"text": " Die spielerischen Übungen auf dem Hocker aktivieren deine Tiefenmuskulatur und fördern deine Balance.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Inklusive Erfahrung:", "type": "text"}, {"text": " Dank der stabilen Konstruktion ist dieser Kurs für jedes Alter geeignet und schenkt dir sofortige Erfolgserlebnisse.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Trau dich an den Perspektivwechsel – sicher, stabil und voller Freude.", "type": "text"}]}]	feet-up-yoga	2026-02-22 15:34:21.289	2026-03-15 11:09:31.825	\N	1	1	\N	60
30	b8jrz2kcqrcd9hl1o78dx3uz	Aerial Yoga	Lass den Alltag unter dir und finde eine neue Perspektive. Im Aerial Yoga nutzen wir ein großes Tuch als Partner, das dich trägt, stützt und dir hilft, tief in die Entspannung einzutauchen. Ein spielerisches und zugleich tief wirksames Erlebnis für Körper und Geist.	[{"type": "heading", "level": 2, "children": [{"text": "Getragen werden und Loslassen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Aerial Yoga kombiniert klassische Yoga-Asanas mit Elementen aus der Luftakrobatik – doch keine Sorge, es geht nicht um Zirkuskunst, sondern um dein Wohlbefinden. Das weiche Tuch nimmt dein Körpergewicht teilweise oder ganz auf, wodurch Gelenke und die Wirbelsäule spürbar entlastet werden. Besonders Umkehrhaltungen werden so für jeden zugänglich und sicher erlebbar.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein Gefühl von Freiheit für alle Generationen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du als junger Mensch nach einem neuen Körpergefühl suchst oder als erfahrener Yogi deinen Rücken entlasten möchtest: Das Tuch passt sich dir an. Unsere LehrerInnen begleiten dich behutsam, sodass du Vertrauen in die Schwerkraft und in dich selbst gewinnst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich in der Luft:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Tiefe Entspannung:", "type": "text"}, {"text": " Das sanfte Schaukeln im Tuch beruhigt das Nervensystem und fördert ein tiefes Gefühl von Geborgenheit.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Kraft & Flexibilität:", "type": "text"}, {"text": " Durch die Instabilität des Tuches aktivierst du spielerisch deine Tiefenmuskulatur und steigerst deine Beweglichkeit.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Perspektivwechsel:", "type": "text"}, {"text": " In den Umkehrhaltungen darf dein Rücken einfach mal \\"lang\\" werden – ein Segen bei Verspannungen im Nacken- und Schulterbereich.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Trau dich abzuheben – wir fangen dich auf.", "type": "text"}]}]	aerial-yoga	2026-02-22 15:27:27.405	2026-03-15 11:05:10.495	\N	1	1	\N	50
131	wf7eua8ssln4lfprxoapuf90	Pole Dance	Definiere Schwerkraft neu. Pole Dance verbindet akrobatisches Ganzkörpertraining mit tänzerischer Eleganz. In unserem geschützten Raum in Norderstedt lernst du, über dich hinauszuwachsen, deine Kraft aufzubauen und ein ganz neues Körpergefühl zu entwickeln – voller Freude und ohne Vorurteile.	[{"type": "heading", "level": 2, "children": [{"text": "Mehr als nur ein Workout", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Pole Dance ist ein hocheffektives Training, das Kraft, Flexibilität und Ausdauer auf einzigartige Weise kombiniert. Während du verschiedene Figuren an und um die Stange erlernst, stärkst du nicht nur deine Tiefenmuskulatur, sondern auch dein Selbstvertrauen. Es ist die perfekte Mischung aus sportlicher Herausforderung und kreativem Ausdruck.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein Raum für jede Frau", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir legen großen Wert darauf, dass unser Studio eine wertschätzende Umgebung bietet, in der Vielfalt (Diversity) gelebt wird. Egal wie alt du bist, welche Kleidergröße du trägst oder ob du sportliche Vorerfahrung hast: Wir fangen ganz von vorne an und unterstützen dich Schritt für Schritt.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich im Kurs:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzkörper-Kräftigung:", "type": "text"}, {"text": " Baue funktionale Kraft in Armen, Beinen und deiner Körpermitte auf, während du spielerisch deine Beweglichkeit verbesserst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Selbstbewusstsein & Flow:", "type": "text"}, {"text": " Erlerne fließende Kombinationen und entdecke die Freude an der Bewegung, die dich auch im Alltag strahlen lässt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Kleingruppen & Support:", "type": "text"}, {"text": " Wir trainieren in kleinen Gruppen, damit unsere LehrerInnen dich individuell und sicher bei jedem \\"Trick\\" begleiten können.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Trau dich an die Stange und spüre, was in dir steckt!", "type": "text"}]}]	pole-dance	2026-02-22 16:20:31.773	2026-03-15 12:42:57.311	2026-03-15 12:42:57.441	1	1	\N	300
124	q5xd1572z91754sbdt458nc3	Shiatsu Massage	Einfach mal nichts tun müssen. Shiatsu ist eine ganzheitliche japanische Körpertherapie, die dich einlädt, den Alltag für einen Moment vollkommen loszulassen. Durch achtsamen Druck und sanfte Dehnungen bringen wir deine Lebensenergie wieder zum Fließen. Du erlebst ein Gefühl von tiefer Geborgenheit und neuer Vitalität.	[{"type": "heading", "level": 2, "children": [{"text": "Shiatsu Massage: Die Kunst der achtsamen Berührung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In der bodybalance laden wir dich ein, den Alltag für einen Moment vollkommen loszulassen. Shiatsu ist eine ganzheitliche japanische Körpertherapie, die dich unterstützt, durch das Gleichgewicht der Natur wieder ganz bei dir anzukommen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ankommen und Regenerieren", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Shiatsu bedeutet wörtlich „Fingerdruck“ und ist weit mehr als eine klassische Massage. In einer Behandlung bei uns sinkst du in eine tiefe Entspannung, während wir mit sanftem, aber bestimmtem Druck entlang der Energieleitbahnen arbeiten, um deine Lebensenergie (Qi) zu harmonisieren.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Die Fünf Elemente in dir", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In jeder Shiatsu-Sitzung achten wir auf das Zusammenspiel der fünf Wandlungsphasen, um Körper und Geist individuell in Balance zu bringen:", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Holz – Deine Vitalität:", "type": "text"}, {"text": " Wir unterstützen deinen Mut zur Veränderung und lösen Verspannungen, damit deine Energie frei und kraftvoll fließen kann.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Feuer – Deine Lebensfreude:", "type": "text"}, {"text": " Durch achtsame Berührung nähren wir die Wärme in deinem Herzen und fördern emotionale Klarheit sowie tiefe Verbundenheit.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Erde – Deine Mitte:", "type": "text"}, {"text": " Wir helfen dir, Erdung und Stabilität zu finden, damit du dich in dir selbst geborgen und genährt fühlst.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Metall – Deine Klarheit:", "type": "text"}, {"text": " Wir begleiten dich beim Loslassen von Altem und stärken deine Abwehrkräfte sowie deinen Sinn für das Wesentliche.", "type": "text"}]}, {"type": "paragraph", "children": [{"bold": true, "text": "Wasser – Deine Urkraft:", "type": "text"}, {"text": " Wir fördern die tiefe Regeneration deiner Reserven und stärken dein Vertrauen in den Fluss des Lebens.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was Shiatsu für dich tun kann:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliches Wohlbefinden:", "type": "text"}, {"text": " Wir betrachten dich als Einheit von Körper, Geist und Seele und unterstützen deine natürlichen Selbstheilungskräfte.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Begleitung:", "type": "text"}, {"text": " Unsere erfahrenen PraktikerInnen gehen mit großer Präzision auf deine aktuellen Bedürfnisse und deine elementare Konstitution ein.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Gönn dir diesen Raum für dich – wir begleiten dich zurück in deine Mitte.", "type": "text"}]}]	shiatsu-massage	2026-02-22 16:07:21.476	2026-03-15 11:30:32.634	2026-03-15 11:30:32.755	1	1	\N	110
103	vha0pgzxcwz9tm8xcrec0n05	Heilende Herzen: Psychologische Beratung & Elterncoaching	Schwerpunkt: Elterncoaching / Müttercoaching / Innere-Kind-Arbeit	[{"type": "paragraph", "children": [{"text": "Das Leben als Frau und Mutter bringt oft ungeahnte Herausforderungen mit sich. Bei „Heilende Herzen“ biete ich dir einen geschützten Raum, um Themen wie Stress, Wut und tiefsitzende Schuldgefühle achtsam zu betrachten und zu wandeln. Mein Ansatz ist ganzheitlich: Wir blicken gemeinsam auf dein Nervensystem, deine Prägungen und deine individuellen Ressourcen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Schwerpunkte für dich:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Eltern- & Mütterberatung", "type": "text"}, {"text": ": Unterstützung in Erziehungsfragen und bei der Neufindung der eigenen Rolle als Mutter.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Innere-Kind-Arbeit", "type": "text"}, {"text": ": Liebevolle Aufarbeitung biografischer Prägungen für mehr Freiheit im Hier und Jetzt.", "type": "text"}]}]}]	heilende-herzen-psychologische-beratung-and-elterncoaching	2026-03-05 10:45:10.738	2026-03-10 20:59:24.894	2026-03-10 20:59:24.997	1	1	\N	550
132	rs4g66y7uzq43r19i6jc9lrh	Klassische Massagen	Zeit zum Innehalten: Schenk dir einen Moment fernab vom Tempo des Alltags. Mit achtsamen Massagen und wirkungsvollen Entspannungstechniken begleite ich dich dabei, zur Ruhe zu kommen, Verspannungen zu lösen und neue Kraft zu schöpfen – ganz individuell und mit viel Einfühlungsvermögen.	[{"type": "heading", "level": 2, "children": [{"text": "Achtsame Berührung & Entspannungspädagogik", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In unserer schnelllebigen Welt vergessen wir oft, auf die leisen Signale unseres Körpers zu hören. Verspannungen, innere Unruhe oder Erschöpfung sind häufig Zeichen dafür, dass du dir selbst wieder mehr Aufmerksamkeit schenken darfst. Genau hier setzen wir mit meinem Angebot bei BodyBalance an.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir schaffe für dich einen geschützten Raum, in dem du loslassen und regenerieren kannst. Jede Behandlung ist einzigartig und wird mit einem feinen Gespür für das gestaltet, was dein Körper und dein Geist in diesem Augenblick benötigen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was dich erwartet:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Massagen", "type": "text"}, {"text": ": Achtsame Berührungen, die gezielt auf deine körperlichen Bedürfnisse eingehen und tiefsitzende Verspannungen lösen können.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Entspannungstechniken", "type": "text"}, {"text": ": Wirkungsvolle Methoden aus der Entspannungspädagogik, die dir helfen, dein Nervensystem nachhaltig zu beruhigen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitlicher Fokus", "type": "text"}, {"text": ": Wir betrachten den Menschen als Einheit und schenken sowohl der körperlichen Lockerung als auch der mentalen Ruhe Beachtung.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Raum für Regeneration", "type": "text"}, {"text": ": Ein Moment der Stille, in dem du neue Energie für deinen Alltag schöpfen kannst.", "type": "text"}]}]}]	klassische-massagen	2026-03-15 16:51:42.275	2026-03-15 16:54:55.965	\N	1	1	\N	150
34	pee865r47t1xpzlgcsa4ci50	YogalehrerInnen Ausbildung	Begib dich auf eine Reise zu dir selbst und lerne, andere auf ihrem Weg zu inspirieren. Unsere fundierte Ausbildung verbindet jahrtausendealte Tradition mit moderner Anatomie und Didaktik. Werde Teil einer Gemeinschaft, die mit Herz und Verstand Yoga lehrt, fundiert, empathisch und persönlich.	[{"type": "heading", "level": 2, "children": [{"text": "Mehr als nur eine Fortbildung – eine Transformation", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Unsere Ausbildung ist darauf ausgerichtet, dich in deiner Ganzheit als zukünftige Lehrpersönlichkeit zu stärken. Wir legen Wert auf eine warme, unterstützende Atmosphäre, in der du dich sicher fühlen kannst, über dich hinauszuwachsen. Dabei kombinieren wir präzises Fachwissen mit der spirituellen Tiefe, die unser Studio ausmacht.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Inhalte, die bewegen:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Fundierte Anatomie & Physiologie:", "type": "text"}, {"text": " Lerne, wie du Yoga gesundheitsbewusst und individuell für alle Altersgruppen anpasst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Philosophie & Spiritualität:", "type": "text"}, {"text": " Tauche tief in die Yoga-Sutren und die spirituelle Seele des Yoga ein, ohne den Boden unter den Füßen zu verlieren.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Methodik & Didaktik:", "type": "text"}, {"text": " Wir vermitteln dir das Handwerkszeug, um eigene Stundenbilder kreativ zu gestalten und sicher vor Gruppen zu sprechen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Persönliches Mentoring:", "type": "text"}, {"text": " Unsere erfahrenen, freiberuflichen Dozenten begleiten dich individuell und stehen dir mit Rat und Tat zur Seite.", "type": "text"}]}]}, {"type": "heading", "level": 2, "children": [{"text": "Für wen ist diese Ausbildung?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir laden alle ein, die den Wunsch nach Tiefe verspüren – egal ob du bereits jahrelang praktizierst oder nach einem neuen beruflichen Weg suchst. Unsere Ausbildung ist so konzipiert, dass sie moderne Ästhetik mit dem traditionellen Kern des Yoga harmonisch vereint.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Deine Reise beginnt hier. Lass uns gemeinsam wachsen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Feedback aus der letzten YogalehrerInnen Ausbildung:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "\\"Carmen ist eine warmherzige, authentische und kompetente Ausbilderin, die die wunderbare Gabe hat, alle in der Ausbildung mitzunehmen. Eine Bereicherung waren auch die externen Referentinnen, die Themengebiete übernommen haben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "So wertvoll: die Räume in der BodyBalance wurden uns in der Ausbildungszeit zur Verfügung gestellt, damit wir Yoga Stunden für Freunde und Familienmitglieder anbieten konnten. Eine bessere Möglichkeit, das Gelernte anzuwenden und als angehende Yogalehrerin zu wachsen, gibt es nicht! ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für meine persönliche Entwicklung fand ich die Vertiefung in den Themenbereichen Ayurveda und Shiatsu einfach großartig! Hier ließ uns Carmen an ihrem großen Wissen teilhaben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Ausbildung fand in angenehmer, wertschätzender und fast familiärer Atmosphäre statt. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Gemeinschaft in der BodyBalance ist inspirierend und unterstützend.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Ausbildung hier zu machen, war eine der besten Entscheidungen in den letzten Jahren, die ich getroffen hatte.\\"", "type": "text"}]}]	yogalehrer-innen-ausbildung	2026-02-22 15:45:13.611	2026-03-15 12:40:17.512	\N	1	1	\N	70
133	rs4g66y7uzq43r19i6jc9lrh	Klassische Massagen	Zeit zum Innehalten: Schenk dir einen Moment fernab vom Tempo des Alltags. Mit achtsamen Massagen und wirkungsvollen Entspannungstechniken begleite ich dich dabei, zur Ruhe zu kommen, Verspannungen zu lösen und neue Kraft zu schöpfen – ganz individuell und mit viel Einfühlungsvermögen.	[{"type": "heading", "level": 2, "children": [{"text": "Achtsame Berührung & Entspannungspädagogik", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In unserer schnelllebigen Welt vergessen wir oft, auf die leisen Signale unseres Körpers zu hören. Verspannungen, innere Unruhe oder Erschöpfung sind häufig Zeichen dafür, dass du dir selbst wieder mehr Aufmerksamkeit schenken darfst. Genau hier setzen wir mit meinem Angebot bei BodyBalance an.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir schaffe für dich einen geschützten Raum, in dem du loslassen und regenerieren kannst. Jede Behandlung ist einzigartig und wird mit einem feinen Gespür für das gestaltet, was dein Körper und dein Geist in diesem Augenblick benötigen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was dich erwartet:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Massagen", "type": "text"}, {"text": ": Achtsame Berührungen, die gezielt auf deine körperlichen Bedürfnisse eingehen und tiefsitzende Verspannungen lösen können.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Entspannungstechniken", "type": "text"}, {"text": ": Wirkungsvolle Methoden aus der Entspannungspädagogik, die dir helfen, dein Nervensystem nachhaltig zu beruhigen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitlicher Fokus", "type": "text"}, {"text": ": Wir betrachten den Menschen als Einheit und schenken sowohl der körperlichen Lockerung als auch der mentalen Ruhe Beachtung.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Raum für Regeneration", "type": "text"}, {"text": ": Ein Moment der Stille, in dem du neue Energie für deinen Alltag schöpfen kannst.", "type": "text"}]}]}]	klassische-massagen	2026-03-15 16:51:42.275	2026-03-15 16:54:55.965	2026-03-15 16:54:56.053	1	1	\N	150
116	xk8wylbtvvw7kmp41ne2vk97	Hatha Yoga	Der perfekte Einstieg: Verbinde Körper und Geist durch klassische Haltungen und bewusste Atmung für mehr Entspannung und Fokus im Alltag.	[{"type": "paragraph", "children": [{"text": "In unseren Hatha Yoga Stunden schaffen wir einen Raum der Ruhe inmitten des Alltags in Norderstedt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Hatha Yoga ist die Basis für alle, die achtsam mit sich umgehen möchten. Es bringt Menschen jeden Alters und Levels zusammen:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Klassische Asanas:", "type": "text"}, {"text": " Wir nehmen uns Zeit, die einzelnen Körperhaltungen (Asanas) präzise und gesundheitsbewusst auszuführen. Das ist ideal, um Entspannung zu fördern, Kraft aufzubauen und die Flexibilität zu fördern.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Atem & Fokus:", "type": "text"}, {"text": " Durch gezielte Atemübungen (Pranayama) lernst du, dein Nervensystem zu beruhigen und mentale Klarheit zu finden.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Inklusiv & Individuell:", "type": "text"}, {"text": " Egal welches Alter oder Level du hast, unsere YogalehrerInnen passen die Übungen an deine individuellen Bedürfnisse an, sodass du dich jederzeit sicher und gut aufgehoben fühlst.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Komm vorbei und spüre, wie du gestärkt und gelassen aus der Stunde gehst.", "type": "text"}]}]	hatha-yoga	2026-02-20 17:36:25.616	2026-03-15 10:55:58.43	2026-03-15 10:55:58.544	1	1	\N	10
41	y9d76lqy7gbpsa6mtw84gldj	Pilates	Entdecke die Kraft aus deinem Zentrum. Pilates ist ein systematisches Ganzkörpertraining, das deine Tiefenmuskulatur stärkt und deine Haltung nachhaltig verbessert. In einer konzentrierten und doch herzlichen Atmosphäre bringen wir Körper und Geist in Einklang, Das gibt dir mehr Stabilität in jedem Alter.	[{"type": "heading", "level": 2, "children": [{"text": "Das Powerhouse aktivieren", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Beim Pilates steht das „Powerhouse“ – deine tiefliegende Bauch-, Rücken- und Beckenbodenmuskulatur – im Mittelpunkt. Durch kontrollierte, fließende Bewegungen in Verbindung mit einer bewussten Atmung festigen wir dein Körperzentrum und fördern eine gesunde, aufrechte Ausstrahlung.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein Training, das mit dir wächst", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du einen Ausgleich zum langen Sitzen suchst oder deine Mobilität erhalten möchtest: Pilates ist für jeden Körper geeignet. Unsere LehrerInnen achten akribisch auf die korrekte Ausführung jeder Übung, sodass du sicher und effektiv trainierst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Kräftigung:", "type": "text"}, {"text": " Wir definieren deine Muskulatur, ohne sie zu verkürzen, und fördern eine geschmeidige Beweglichkeit.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Präzision & Fokus:", "type": "text"}, {"text": " Jede Bewegung wird bewusst ausgeführt, was nicht nur deinen Körper formt, sondern auch deine Konzentrationsfähigkeit stärkt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Anpassung:", "type": "text"}, {"text": " Wir nutzen Kleingeräte wie Bälle oder Ringe, um Übungen zu intensivieren oder sicher zu unterstützen – immer angepasst an dein persönliches Level.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Spüre die Veränderung – von innen nach außen.", "type": "text"}]}]	pilates	2026-02-22 16:16:19.077	2026-03-15 11:31:52.251	\N	1	1	\N	200
45	z5kjg6xcbijhyq8r1xzajhvx	Sexual- und Paartherapie	Jede Beziehung ist eine Reise, die Mut und Aufmerksamkeit erfordert. In unserer therapeutischen Begleitung bieten wir euch einen geschützten Raum, um festgefahrene Muster zu lösen, Kommunikation neu zu beleben und eine tiefere Ebene der Intimität und des Verständnisses zu finden auf eine wertschätzende, professionelle und vollkommen offene Weise.	[{"type": "heading", "level": 2, "children": [{"text": "Verbindung neu entdecken", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Krisen oder Sprachlosigkeit in der Partnerschaft sowie sexuelle Herausforderungen sind oft Wegweiser zu einem tieferen Verständnis eurer Bedürfnisse. In der Therapie betrachten wir eure Situation mit fachlicher Präzision und tiefem Mitgefühl, um gemeinsam Wege zu finden, die eure emotionale und körperliche Verbindung stärken.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein geschützter Raum für alle Lebensphasen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob ihr als junges Paar am Anfang eures gemeinsamen Weges steht oder nach Jahrzehnten der Partnerschaft neue Impulse sucht: Wir begegnen euch mit Offenheit für alle Beziehungsmodelle und Lebensentwürfe. In unserem Studio achten wir darauf, dass sich jeder Einzelne gehört, gesehen und in seiner Individualität respektiert fühlt.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was euch in der Begleitung erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Achtsame Kommunikation:", "type": "text"}, {"text": " Wir erlernen gemeinsam Werkzeuge, um Wünsche und Grenzen klar und liebevoll auszudrücken.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Lösung von Blockaden:", "type": "text"}, {"text": " Wir identifizieren behutsam die Ursachen für emotionale oder sexuelle Rückzugsmuster und entwickeln neue, nährende Rituale.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitlicher Ansatz:", "type": "text"}, {"text": " Wir verbinden psychologische Tiefe mit achtsamen Körperwahrnehmungsübungen, um Kopf und Herz wieder in Einklang zu bringen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Absolute Vertraulichkeit:", "type": "text"}, {"text": " Eure Intimität ist bei uns sicher. Wir bieten einen urteilsfreien Rahmen, in dem alles ausgesprochen werden darf.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Findet zurück zu einem Miteinander, das euch beide erfüllt.", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Feedback eines Klientenpaares:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "\\"Wie wir unsere Liebe wiedergefunden haben oder: Paarberatung bei Carmen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Vielleicht erkennst du dich wieder: Junge Eltern eines Kleinkindes, voller Alltag und keine Zeit für Zweisamkeit. Die Luft ist irgendwie raus und am Abend fällt man einfach nur müde aufs Sofa und guckt Fernsehen. Ich als Mama war nur in der Verantwortung. Das Kind braucht einen doch 24 h und einfach immer. Der Haushalt muss perfekt sein. Irgendwie haben wir uns als Paar auf dem Weg verloren ohne es zu merken. Wir haben immer gesagt: \\"Irgendwann sind wir wieder dran\\". Den ganzen Tag für ein Kind da zu sein, das sehr viel Nähe braucht, hat meine ganzen Kapazitäten aufgebraucht und am Abend wollte ich nur Abstand haben, während mein Mann den ganzen Tag gearbeitet hat und gerne Nähe gehabt hätte. Wir haben uns immer vertröstet und dann eines Tages festgestellt, dass das einzige was uns verbindet, unser Kind ist. Wo waren die gemeinsamen Hobbies, die wir vorher hatten? Wo war die Spontanität? Das gemeinsame Lachen, die Lust? Es schien alles irgendwie begraben zu sein und wir waren beide unglücklich und kurz davor uns zu trennen. Dann kamen wir zu Carmen und haben mit ihrer Hilfe einen Prozess durchlaufen, der uns gezeigt hat, wer wir eigentlich sind. Carmen hat uns mit ihrer freundlichen und professionellen Art total abgeholt. Sie hat uns zugehört und als Übersetzerin für die Gefühle des Anderen fungiert. Wir dachten immer, dass wir uns verstehen und über alles reden können, doch jeder hatte unausgesprochene Themen und jeder war verletzt durch den anderen. Carmen hat uns mit verschiedenen kreativen Methoden Möglichkeiten aufgezeigt, nie geurteilt oder gesagt was wir machen sollen. Sie hat uns einfach gehört und gesehen und geholfen, dass wir uns gegenseitig wieder hören und sehen. Wir standen kurz vor einer Trennung und jetzt sind wir wieder verliebt und glücklich wie zum Zeitpunkt unserer Hochzeit. Wir haben viel verändert und nehmen uns gegenseitig wieder anders wahr. Wir sind nicht mehr nur Eltern, sondern wieder ein Paar, nur eben mit Kind. Unser kleiner Sohn ist so glücklich, dass wir wieder eine harmonische Familie sind. Wir möchten Carmen von Herzen danken für ihr Einfühlungsvermögen und die Hilfe, die sie unserer Liebe gegeben hat\\"", "type": "text"}]}]	sexual-und-paartherapie	2026-02-22 16:28:31.44	2026-03-10 20:56:22.896	\N	1	1	\N	400
125	y9d76lqy7gbpsa6mtw84gldj	Pilates	Entdecke die Kraft aus deinem Zentrum. Pilates ist ein systematisches Ganzkörpertraining, das deine Tiefenmuskulatur stärkt und deine Haltung nachhaltig verbessert. In einer konzentrierten und doch herzlichen Atmosphäre bringen wir Körper und Geist in Einklang, Das gibt dir mehr Stabilität in jedem Alter.	[{"type": "heading", "level": 2, "children": [{"text": "Das Powerhouse aktivieren", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Beim Pilates steht das „Powerhouse“ – deine tiefliegende Bauch-, Rücken- und Beckenbodenmuskulatur – im Mittelpunkt. Durch kontrollierte, fließende Bewegungen in Verbindung mit einer bewussten Atmung festigen wir dein Körperzentrum und fördern eine gesunde, aufrechte Ausstrahlung.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein Training, das mit dir wächst", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob du einen Ausgleich zum langen Sitzen suchst oder deine Mobilität erhalten möchtest: Pilates ist für jeden Körper geeignet. Unsere LehrerInnen achten akribisch auf die korrekte Ausführung jeder Übung, sodass du sicher und effektiv trainierst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet dich:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Kräftigung:", "type": "text"}, {"text": " Wir definieren deine Muskulatur, ohne sie zu verkürzen, und fördern eine geschmeidige Beweglichkeit.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Präzision & Fokus:", "type": "text"}, {"text": " Jede Bewegung wird bewusst ausgeführt, was nicht nur deinen Körper formt, sondern auch deine Konzentrationsfähigkeit stärkt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Individuelle Anpassung:", "type": "text"}, {"text": " Wir nutzen Kleingeräte wie Bälle oder Ringe, um Übungen zu intensivieren oder sicher zu unterstützen – immer angepasst an dein persönliches Level.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Spüre die Veränderung – von innen nach außen.", "type": "text"}]}]	pilates	2026-02-22 16:16:19.077	2026-03-15 11:31:52.251	2026-03-15 11:31:52.38	1	1	\N	200
138	m42mttl4s2xvzhftlmzxgc4t	Kosmetik und Reiki	Zeit für dich – ganzheitlich, sanft und tiefgreifend. Bei MAGO erlebst du eine einzigartige Verbindung aus pflegender Kosmetik, energetischem Reiki und wohltuenden Massagen. Begib dich in achtsame Hände und finde dein inneres Gleichgewicht wieder, um mit neuer Vitalität und Gelassenheit durch den Alltag zu gehen.	[{"type": "heading", "level": 2, "children": [{"text": "MAGO zeitlos schön: Kosmetik, Reiki & Wellness", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In der Ruhe liegt die Kraft zur Erneuerung. Mein Angebot im BodyBalance umfasst ganzheitliche Behandlungen, die Körper, Geist und Seele gleichermaßen nähren. Dabei nutze ich die Kraft der Natur und energetische Methoden, um deine Selbstheilungskräfte zu aktivieren und dir eine Auszeit vom Tempo der Welt zu schenken.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Deine Wohlfühlmomente im Überblick:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Reiki", "type": "text"}, {"text": ": Eine sanfte japanische Methode der Energieübertragung durch Handauflegen, die ausgleichend wirkt und dein inneres Gleichgewicht wiederherstellt.", "type": "text"}]}, {"type": "list-item", "children": [{"bold": true, "text": "Raindrop Technique", "type": "text"}, {"text": ": Eine besondere Wellnessmassage, bei der neun reinste ätherische Öle entlang deiner Wirbelsäule eingearbeitet werden, um Vitalität und Leichtigkeit zu fördern.", "type": "text"}]}, {"type": "list-item", "children": [{"bold": true, "text": "Ayurvedische Massagen", "type": "text"}, {"text": ": Fließende Griffe und warme Kräuteröle harmonisieren deinen Energiefluss, lösen Verspannungen und beruhigen das Nervensystem.", "type": "text"}]}, {"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Kosmetik", "type": "text"}, {"text": ": Individuelle Hautpflege (u.a. DMK), die deine natürliche Schönheit unterstreicht und deine Haut zum Strahlen bringt.", "type": "text"}]}, {"type": "list-item", "children": [{"bold": true, "text": "WIYS (Walking In Your Shoes)", "type": "text"}, {"text": ": Eine empathische Methode zur Selbsterfahrung, um neue Perspektiven auf persönliche Lebensfragen zu gewinnen.", "type": "text"}]}]}]	kosmetik-und-reiki	2026-03-15 17:35:35.942	2026-03-16 08:14:59.313	\N	1	1	\N	600
126	i1hoc2h90g1d4ihdv96kuasb	Tanz dich frei	Jeden 1. Freitag im Monat: Tanz dich frei im BodyBalance Norderstedt. Ohne feste Schritte, auf Spendenbasis. Schalte den Kopf aus & tanze dich ins Wochenende!	[{"type": "paragraph", "children": [{"text": "tanz dich FREItag an jedem ersten Freitag im Monat (außer an Feiertagen) von 18:00 bis 19:30 Uhr im BodyBalance.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Schick' mir deine Songwünsche und du gestaltest den Abend mit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tanzen als Ressource oder einfach nur zum Spaß haben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Energieausgleich auf Spendenbasis.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Lasst uns FREIdrehen!", "type": "text"}]}]	tanz-dich-frei	2026-03-01 15:23:24.762	2026-03-15 11:35:58.398	2026-03-15 11:35:58.531	1	1	\N	80
142	u7o8rfoswprj6se8rwrfm2jg	Frauenkreise	Ein heiliger Raum für Frauen: Erlebe tiefen Austausch, energetische Impulse und das Herzstück unserer Arbeit – die Heilmeditation. Empfangen im Moment, schenkt sie dir tiefe Erkenntnisse und ein anhaltendes Gefühl von Frieden. Wachse gemeinsam mit uns aus der tiefen Verbundenheit deiner Seele heraus.	[{"type": "heading", "level": 2, "children": [{"text": "Der Heilkreis für Frauen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meinem Heilkreis für Frauen erlebst du alles im Einklang mit der geistigen Welt. Du hast die Möglichkeit zu lernen, zu fühlen sowie miteinander zu wachsen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bei meinem Heilkreis für Frauen gehe ich durch Co-Creation auf alle Anwesenden ein und gebe energetische Impulse zur aktuellen Zeit. Wir tauschen uns gemeinsam aus und wachsen dadurch aus der tiefen Verbundenen mit der eigenen Seele.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "🧚DAS HERZSTÜCK🧚", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Heilmeditation", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Heilmeditation, die ich für jeden Kreis empfange, ist ein Geschenk aus der geistigen Welt. Sie wird mir nicht im Voraus gegeben – sie entsteht im Moment, wenn die Frauen versammelt sind und der Raum sich öffnet. Diese lebendige Qualität macht jede Meditation einzigartig und unwiederholbar.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Frauen berichten nach diesen Meditationen von tiefen Erkenntnissen, emotionaler Befreiung, körperlichen Befreiung vom Schmerzen, und einem anhaltenden Gefühl von Frieden und Geborgenheit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du musst nichts mitbringen außer dir selbst und deiner Bereitschaft, dich zu öffnen.", "type": "text"}]}]	frauenkreise	2026-03-01 15:25:27.485	2026-03-15 23:01:41.883	2026-03-15 23:01:42.02	1	1	\N	410
61	ux1gk6bw06vem1rafkt4z6k7	Salsa, Bachata & Ladystyling	Lass den Alltag draußen und tanz dich frei! In unseren Kursen für Salsa und Bachata verbinden wir pure Lebensfreude mit eleganter Bewegung. Ob als Anfänger, Fortgeschrittener oder solo beim Ladystyling – entdecke dein Körpergefühl neu und werde Teil unserer tanzbegeisterten Gemeinschaft.	[{"type": "heading", "level": 2, "children": [{"text": "Karibisches Flair und dynamische Bewegung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tauchen Sie ein in die Welt der lateinamerikanischen Rhythmen. Wir bieten Ihnen einen strukturierten und zugleich mitreißenden Unterricht, der Technik, Taktgefühl und Spaß harmonisch vereint. Unser Angebot ist so gestaltet, dass sich jede Altersgruppe willkommen und sicher auf dem Tanzparkett fühlt.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Unsere Tanzwelten im Überblick:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Salsa & Bachata (Anfänger & Mittelstufe)", "type": "text"}, {"text": ": Lerne die Grundschritte und ersten Figuren in einer entspannten Atmosphäre. Du kannst dich jederzeit mit oder ohne Partner anmelden – wir tanzen gemeinsam.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ladystyling (Salsa, Bachata & Reggaeton)", "type": "text"}, {"text": ": Hier steht dein ganz persönlicher Ausdruck im Fokus. Lerne, deinen Körper im Einklang mit der Musik zu bewegen und verfeinere deine Eleganz und Anmut durch gezielte Schrittkombinationen (Shines).", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Salsa für Fortgeschrittene", "type": "text"}, {"text": ": Vertiefe deine Kenntnisse und bringe deine tänzerischen Fähigkeiten auf das nächste Level. In diesen Kursen setzen wir grundlegende Vorkenntnisse voraus, um fließend und präzise an anspruchsvolleren Sequenzen zu arbeiten.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Deine Termine bei uns", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dienstag (Mittelstufe): 19 Uhr Salsa | 20 Uhr Bachata (im TanzCampus Glashütte).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mittwoch (Ladystyling): 19 - 20 Uhr.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Freitag (Anfänger & Fortgeschrittene): Ab 18 Uhr Salsa & Bachata (Anfänger) sowie 20:30 Uhr Salsa (Fortgeschrittene) in den Räumen von BodyBalance.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Komm vorbei und spüre den Rhythmus – wir freuen uns auf dich!", "type": "text"}]}]	salsa	2026-02-28 17:13:47.023	2026-03-15 12:41:17.75	\N	1	1	\N	310
63	zzjpscqbrepupty1dj286d0s	Aroma Yoga	Entspannungsorientierter Yogakurs in Kombination mit gezielt eingesetzten ätherischen Ölen zur Stressregulation. 	[{"type": "heading", "level": 2, "children": [{"text": "Die Kraft der Pflanzenessenzen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Aroma Yoga ist eine ganzheitliche Praxis, bei der wir die Wirkung von hochwertigen, ätherischen Ölen gezielt mit körperlichen Übungen und Atemtechniken verbinden. Jeder Duft unterstützt eine bestimmte Intention – sei es belebend für mehr Fokus oder beruhigend für eine tiefe Regeneration. Wir achten dabei präzise auf die Qualität der Essenzen, um eine gesundheitsfördernde und sichere Atmosphäre zu schaffen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein Erlebnis für Körper und Geist", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In diesem Kurs begegnen wir dir mit viel Herz und Achtsamkeit. Das Zusammenspiel von Geruchssinn und Bewegung ermöglicht es dir, noch schneller aus dem Kopf in den Körper zu kommen. Es ist die perfekte Wahl für alle, die eine Auszeit suchen, die über das rein Körperliche hinausgeht.", "type": "text"}]}]	aroma-yoga	2026-03-01 15:21:28.522	2026-03-11 20:21:32.982	\N	1	1	\N	65
105	zzjpscqbrepupty1dj286d0s	Aroma Yoga	Entspannungsorientierter Yogakurs in Kombination mit gezielt eingesetzten ätherischen Ölen zur Stressregulation. 	[{"type": "heading", "level": 2, "children": [{"text": "Die Kraft der Pflanzenessenzen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Aroma Yoga ist eine ganzheitliche Praxis, bei der wir die Wirkung von hochwertigen, ätherischen Ölen gezielt mit körperlichen Übungen und Atemtechniken verbinden. Jeder Duft unterstützt eine bestimmte Intention – sei es belebend für mehr Fokus oder beruhigend für eine tiefe Regeneration. Wir achten dabei präzise auf die Qualität der Essenzen, um eine gesundheitsfördernde und sichere Atmosphäre zu schaffen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ein Erlebnis für Körper und Geist", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In diesem Kurs begegnen wir dir mit viel Herz und Achtsamkeit. Das Zusammenspiel von Geruchssinn und Bewegung ermöglicht es dir, noch schneller aus dem Kopf in den Körper zu kommen. Es ist die perfekte Wahl für alle, die eine Auszeit suchen, die über das rein Körperliche hinausgeht.", "type": "text"}]}]	aroma-yoga	2026-03-01 15:21:28.522	2026-03-11 20:21:32.982	2026-03-11 20:21:33.128	1	1	\N	65
23	duoafskf6l6bpdf7nqjnb2ti	Yin Yoga	Finde die Ruhe im Sein. Während die Welt um dich herum immer schneller wird, laden wir dich ein, bei uns in Norderstedt ganz anzukommen. Yin Yoga ist deine Einladung zur absoluten Entschleunigung. Es ist ein meditativer Weg, der Körper und Geist auf sanfte Weise in Einklang bringt.	[{"type": "heading", "level": 2, "children": [{"text": "Dein Weg zur inneren Ruhe", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In unseren Yin Yoga Stunden lassen wir die Anspannung des Alltags bewusst hinter uns. Im Gegensatz zu aktiveren Stilen verweilen wir hier für mehrere Minuten in sitzenden oder liegenden Positionen. Dies ermöglicht es nicht nur deinen Muskeln, sondern auch dem tiefliegenden Bindegewebe (Faszien), Schicht für Schicht loszulassen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Achtsamkeit für jede Generation", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Egal welches Alter, Yin Yoga bietet dir den Raum, ganz bei dir selbst zu sein. Durch den Einsatz von Hilfsmitteln wie Bolstern, Decken und Blöcken passen unsere LehrerInnen jede Übung individuell an deine Anatomie an, sodass du dich sicher und getragen fühlst.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was dich erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Tiefe Regeneration: Durch langes Halten fördern wir die Flexibilität der Gelenke und regen den Energiefluss im Körper an.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Mentale Klarheit: Die meditative Stille hilft dir, dein Nervensystem zu beruhigen und Stress nachhaltig abzubauen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Individuelle Begleitung: Wir achten darauf, dass du genau die Unterstützung erhältst, die dein Körper heute braucht.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Komm vorbei und erlebe, wie wohltuend es ist, einfach nur zu sein.", "type": "text"}]}]	yin-yoga	2026-02-22 15:08:43.056	2026-03-15 11:01:54.287	\N	1	1	\N	30
143	m42mttl4s2xvzhftlmzxgc4t	Kosmetik und Reiki	Zeit für dich – ganzheitlich, sanft und tiefgreifend. Bei MAGO erlebst du eine einzigartige Verbindung aus pflegender Kosmetik, energetischem Reiki und wohltuenden Massagen. Begib dich in achtsame Hände und finde dein inneres Gleichgewicht wieder, um mit neuer Vitalität und Gelassenheit durch den Alltag zu gehen.	[{"type": "heading", "level": 2, "children": [{"text": "MAGO zeitlos schön: Kosmetik, Reiki & Wellness", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In der Ruhe liegt die Kraft zur Erneuerung. Mein Angebot im BodyBalance umfasst ganzheitliche Behandlungen, die Körper, Geist und Seele gleichermaßen nähren. Dabei nutze ich die Kraft der Natur und energetische Methoden, um deine Selbstheilungskräfte zu aktivieren und dir eine Auszeit vom Tempo der Welt zu schenken.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Deine Wohlfühlmomente im Überblick:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Reiki", "type": "text"}, {"text": ": Eine sanfte japanische Methode der Energieübertragung durch Handauflegen, die ausgleichend wirkt und dein inneres Gleichgewicht wiederherstellt.", "type": "text"}]}, {"type": "list-item", "children": [{"bold": true, "text": "Raindrop Technique", "type": "text"}, {"text": ": Eine besondere Wellnessmassage, bei der neun reinste ätherische Öle entlang deiner Wirbelsäule eingearbeitet werden, um Vitalität und Leichtigkeit zu fördern.", "type": "text"}]}, {"type": "list-item", "children": [{"bold": true, "text": "Ayurvedische Massagen", "type": "text"}, {"text": ": Fließende Griffe und warme Kräuteröle harmonisieren deinen Energiefluss, lösen Verspannungen und beruhigen das Nervensystem.", "type": "text"}]}, {"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Kosmetik", "type": "text"}, {"text": ": Individuelle Hautpflege (u.a. DMK), die deine natürliche Schönheit unterstreicht und deine Haut zum Strahlen bringt.", "type": "text"}]}, {"type": "list-item", "children": [{"bold": true, "text": "WIYS (Walking In Your Shoes)", "type": "text"}, {"text": ": Eine empathische Methode zur Selbsterfahrung, um neue Perspektiven auf persönliche Lebensfragen zu gewinnen.", "type": "text"}]}]}]	kosmetik-und-reiki	2026-03-15 17:35:35.942	2026-03-16 08:14:59.313	2026-03-16 08:14:59.438	1	1	\N	600
144	i9sdwa331emjcwjez59volpa	Ganzheitliche Schmerzcode-Entschlüsselung & SonarBody-Transformprozess	Gehe den Dingen auf den Grund – anders, tiefgreifend und lösungsorientiert. Mit dem SonarBody-Prozess und ganzheitlichem Yoga-Coaching begleite ich dich dabei, emotionale Blockaden zu lösen, Schmerzcodes zu entschlüsseln und dein wahres Potenzial freizusetzen. Finde zurück zu deiner inneren Balance und lerne einen gesunden Umgang mit Konflikten, Krisen und dir selbst.	[{"type": "heading", "level": 2, "children": [{"text": "Impulse, die bewegen: Ganzheitliches Coaching & Körperarbeit", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wahre Veränderung geschieht, wenn wir aufhören, Symptome nur 'wegmachen' zu wollen, und stattdessen lernen, das anzunehmen, was ist. In meiner Arbeit biete ich dir einen geschützten Raum für authentische Persönlichkeitsentwicklung und emotionale Freiheit.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Meine Schwerpunkte für deine Entwicklung:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "SonarBody-Transformprozess", "type": "text"}, {"text": ": Ein 10-Stufen-Weg für einen gesunden Umgang in allen Lebensbereichen – von Partnerschaft bis Berufung.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Schmerzcode-Entschlüsselung", "type": "text"}, {"text": ": Wir finden gemeinsam die Ursachen hinter körperlichen Beschwerden, um deine Lebensqualität nachhaltig zu steigern.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "SonarBody-Yoga der Essenzen", "type": "text"}, {"text": ": Ein Yogastil, der dich von der Vielzahl der Techniken zurück zur Einheit des Ursprungs führt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Emotional Clearing & Wutraum", "type": "text"}, {"text": ": Ein sicherer Ort, um unterdrückten Emotionen wie Wut Ausdruck zu verleihen und sie in gesunde Selbstliebe zu verwandeln.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ursachenauflösung", "type": "text"}, {"text": ": Tiefgehende Begleitung bei familiären und emotionalen Themen für eine dauerhafte Klärung.", "type": "text"}]}]}]	ganzheitliche-schmerzcode-entschluesselung-and-sonar-body-transformprozess	2026-03-17 22:53:51.993	2026-03-17 23:09:19.474	\N	1	1	\N	260
145	i9sdwa331emjcwjez59volpa	Ganzheitliche Schmerzcode-Entschlüsselung & SonarBody-Transformprozess	Gehe den Dingen auf den Grund – anders, tiefgreifend und lösungsorientiert. Mit dem SonarBody-Prozess und ganzheitlichem Yoga-Coaching begleite ich dich dabei, emotionale Blockaden zu lösen, Schmerzcodes zu entschlüsseln und dein wahres Potenzial freizusetzen. Finde zurück zu deiner inneren Balance und lerne einen gesunden Umgang mit Konflikten, Krisen und dir selbst.	[{"type": "heading", "level": 2, "children": [{"text": "Impulse, die bewegen: Ganzheitliches Coaching & Körperarbeit", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wahre Veränderung geschieht, wenn wir aufhören, Symptome nur 'wegmachen' zu wollen, und stattdessen lernen, das anzunehmen, was ist. In meiner Arbeit biete ich dir einen geschützten Raum für authentische Persönlichkeitsentwicklung und emotionale Freiheit.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Meine Schwerpunkte für deine Entwicklung:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "SonarBody-Transformprozess", "type": "text"}, {"text": ": Ein 10-Stufen-Weg für einen gesunden Umgang in allen Lebensbereichen – von Partnerschaft bis Berufung.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ganzheitliche Schmerzcode-Entschlüsselung", "type": "text"}, {"text": ": Wir finden gemeinsam die Ursachen hinter körperlichen Beschwerden, um deine Lebensqualität nachhaltig zu steigern.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "SonarBody-Yoga der Essenzen", "type": "text"}, {"text": ": Ein Yogastil, der dich von der Vielzahl der Techniken zurück zur Einheit des Ursprungs führt.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Emotional Clearing & Wutraum", "type": "text"}, {"text": ": Ein sicherer Ort, um unterdrückten Emotionen wie Wut Ausdruck zu verleihen und sie in gesunde Selbstliebe zu verwandeln.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Ursachenauflösung", "type": "text"}, {"text": ": Tiefgehende Begleitung bei familiären und emotionalen Themen für eine dauerhafte Klärung.", "type": "text"}]}]}]	ganzheitliche-schmerzcode-entschluesselung-and-sonar-body-transformprozess	2026-03-17 22:53:51.993	2026-03-17 23:09:19.474	2026-03-17 23:09:19.519	1	1	\N	260
134	c0tbgibvf732agjhilk5sbvk	Praxis für craniosacrale Osteopathie	Harmonie für Körper, Geist und Seele: Erlebe die sanfte Kraft der Craniovital-Therapie. Mit feinfühligen Berührungen und ganzheitlichen Methoden begleite ich dich dabei, Blockaden zu lösen, deine Selbstregulation zu stärken und neue Lebensqualität zu gewinnen – für ein tiefes Gefühl von Gesundheit und innerer Ruhe.	[{"type": "heading", "level": 2, "children": [{"text": "Individuelle Therapiebegleitung: Einklang von Körper und Geist", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dein Körper erzählt deine individuelle Geschichte. In meinen Behandlungen höre ich ihm achtsam zu und unterstütze dich dabei, die innewohnende Weisheit deines Organismus wieder bewusst wahrzunehmen. Mein Ansatz ist ganzheitlich und sanft, mit dem Ziel, deine Beweglichkeit zu fördern und deine Gesundheit nachhaltig zu verbessern.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was dich in meinen Behandlungen erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Craniosacrale Therapie", "type": "text"}, {"text": ": Eine feinfühlige Körperarbeit zur Harmonisierung deines gesamten Systems.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Klangmassage", "type": "text"}, {"text": ": Heilende Klänge und Vibrationen, die dich in eine tiefe Entspannung führen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "R.E.S.E.T. Kieferentspannung", "type": "text"}, {"text": ": Eine sanfte energetische Methode zur Lockerung deiner Gesichtsmuskulatur.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Dorn- & Breußmassage", "type": "text"}, {"text": ": Spezialisierte Techniken zur Lösung körperlicher und energetischer Blockaden.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Fußreflexzonentherapie", "type": "text"}, {"text": ": Gezielte Massage zur Förderung deiner Durchblutung und deines Stoffwechsels.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Private Physiotherapie", "type": "text"}, {"text": ": Ganzheitliche Behandlung deiner körperlichen Beschwerden und Funktionsstörungen.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Jede Sitzung wird individuell auf deine Wünsche und Bedürfnisse abgestimmt, damit Heilung in der Stille geschehen kann.", "type": "text"}]}]	craniovital-therapie-1	2026-03-15 17:04:17.515	2026-03-18 22:58:52.931	\N	1	1	\N	250
151	c0tbgibvf732agjhilk5sbvk	Praxis für craniosacrale Osteopathie	Harmonie für Körper, Geist und Seele: Erlebe die sanfte Kraft der Craniovital-Therapie. Mit feinfühligen Berührungen und ganzheitlichen Methoden begleite ich dich dabei, Blockaden zu lösen, deine Selbstregulation zu stärken und neue Lebensqualität zu gewinnen – für ein tiefes Gefühl von Gesundheit und innerer Ruhe.	[{"type": "heading", "level": 2, "children": [{"text": "Individuelle Therapiebegleitung: Einklang von Körper und Geist", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dein Körper erzählt deine individuelle Geschichte. In meinen Behandlungen höre ich ihm achtsam zu und unterstütze dich dabei, die innewohnende Weisheit deines Organismus wieder bewusst wahrzunehmen. Mein Ansatz ist ganzheitlich und sanft, mit dem Ziel, deine Beweglichkeit zu fördern und deine Gesundheit nachhaltig zu verbessern.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was dich in meinen Behandlungen erwartet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Craniosacrale Therapie", "type": "text"}, {"text": ": Eine feinfühlige Körperarbeit zur Harmonisierung deines gesamten Systems.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Klangmassage", "type": "text"}, {"text": ": Heilende Klänge und Vibrationen, die dich in eine tiefe Entspannung führen.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "R.E.S.E.T. Kieferentspannung", "type": "text"}, {"text": ": Eine sanfte energetische Methode zur Lockerung deiner Gesichtsmuskulatur.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Dorn- & Breußmassage", "type": "text"}, {"text": ": Spezialisierte Techniken zur Lösung körperlicher und energetischer Blockaden.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Fußreflexzonentherapie", "type": "text"}, {"text": ": Gezielte Massage zur Förderung deiner Durchblutung und deines Stoffwechsels.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Private Physiotherapie", "type": "text"}, {"text": ": Ganzheitliche Behandlung deiner körperlichen Beschwerden und Funktionsstörungen.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Jede Sitzung wird individuell auf deine Wünsche und Bedürfnisse abgestimmt, damit Heilung in der Stille geschehen kann.", "type": "text"}]}]	craniovital-therapie-1	2026-03-15 17:04:17.515	2026-03-18 22:58:52.931	2026-03-18 22:58:52.961	1	1	\N	250
153	lq294dx001xw1s5k0l1msuww	Geistiges & Schamanisches Heilen	Tauche ein in eine Welt jenseits der Logik. Wiebke Steinbeck begleitet dich mit energetischen Heilbehandlungen, schamanischen Impulsen und Lesungen aus dem morphischen Feld. Löse Blockaden, aktiviere deine Selbstheilungskräfte und erfahre eine tiefe Rückverbindung zu deinem wahren Kern – für mehr Klarheit, Heilung und spirituelles Erwachen.	[{"type": "paragraph", "children": [{"text": "Ein Raum zum Ankommen, Loslassen und wieder in Verbindung mit dir selbst zu kommen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meiner Arbeit verbinde ich energetisches, geistiges und schamanisches Heilen mit Herzverbindung, Klang und achtsamer Körperarbeit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich begleite dich dabei, zur Ruhe zu kommen, innere Spannungen zu lösen und wieder mehr bei dir selbst anzukommen.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Für wen ist die Behandlung geeignet?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Diese Begleitung unterstützt dich, wenn du:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "dich erschöpft oder innerlich unruhig fühlst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "dich nach mehr Ruhe und innerer Klarheit sehnst.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "emotionale Themen oder wiederkehrende Muster lösen möchtest.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "dich in einer herausfordernden Lebensphase befindest.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "wieder mehr in Verbindung mit deinem Körper kommen möchtest.", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Behandlung & Wirkung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Jede Sitzung wird individuell auf dich abgestimmt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich arbeite mit:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "energetischer und geistiger Heilarbeit", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "schamanischen Methoden und Trancereisen", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Herzarbeit und Bewusstseinsprozessen", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Klang zur Entspannung und Harmonisierung", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "achtsamer Heilmassage zur Unterstützung des Körpers", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Die energetisch/schamanische Heil-Behandlung kann Spannungen lösen, das Nervensystem beruhigen und neue Klarheit entstehen lassen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Hinweis", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Arbeit ersetzt keine medizinische oder therapeutische Behandlung, kann diese jedoch sinnvoll ergänzen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Terminvereinbarung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du dich angesprochen fühlst, melde dich gerne bei mir.                    ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich, dich auf deinem Weg begleiten zu dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wiebke", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	geistiges-and-schamanisches-heilen	2026-03-14 15:15:46.083	2026-03-20 18:39:51.646	2026-03-20 18:39:51.678	1	1	\N	79
155	adw5jgv5p7umdiu849x89pwv	Beckenbodentraining	Schluss mit der Tabuzone: Entdecken Sie, wie gezieltes Training – ganz ohne Scham – Ihre innere Stärke und Sicherheit im Alltag zurückbringt. Für Frauen und Männer jeden Alters.	[{"type": "paragraph", "children": [{"text": "Mein eigener Leidensdruck hat mich dazu gebracht, mich intensiv mit dem Thema Beckenbodentraining zu beschäftigen. Heute ist es meine Mission, genau dieses Thema aus der Tabuzone zu holen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob Frau oder Mann, jung oder älter: Mit dem richtigen Training lassen sich Beschwerden deutlich verbessern und Ihre Lebensqualität spürbar steigern.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich möchte gemeinsam mit euch dieses wichtige Thema angehen, aufklären und zeigen, wie viel Lebensqualität durch gezieltes Training zurückgewonnen werden kann.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Lasst uns offen darüber sprechen – ohne Scham, dafür mit Verständnis und Stärke.", "type": "text"}]}]	beckenbodentraining	2026-03-23 18:29:21.931	2026-03-23 18:41:12.594	\N	1	1	\N	50
156	adw5jgv5p7umdiu849x89pwv	Beckenbodentraining	Schluss mit der Tabuzone: Entdecken Sie, wie gezieltes Training – ganz ohne Scham – Ihre innere Stärke und Sicherheit im Alltag zurückbringt. Für Frauen und Männer jeden Alters.	[{"type": "paragraph", "children": [{"text": "Mein eigener Leidensdruck hat mich dazu gebracht, mich intensiv mit dem Thema Beckenbodentraining zu beschäftigen. Heute ist es meine Mission, genau dieses Thema aus der Tabuzone zu holen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ob Frau oder Mann, jung oder älter: Mit dem richtigen Training lassen sich Beschwerden deutlich verbessern und Ihre Lebensqualität spürbar steigern.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich möchte gemeinsam mit euch dieses wichtige Thema angehen, aufklären und zeigen, wie viel Lebensqualität durch gezieltes Training zurückgewonnen werden kann.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Lasst uns offen darüber sprechen – ohne Scham, dafür mit Verständnis und Stärke.", "type": "text"}]}]	beckenbodentraining	2026-03-23 18:29:21.931	2026-03-23 18:41:12.594	2026-03-23 18:41:12.619	1	1	\N	50
\.


--
-- Data for Name: services_cmps; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.services_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
31	4	70	seo.seo	Seo	1
114	123	128	seo.seo	Seo	1
34	39	72	seo.seo	Seo	1
117	124	129	seo.seo	Seo	1
37	41	74	seo.seo	Seo	1
120	125	130	seo.seo	Seo	1
46	71	80	seo.seo	Seo	1
28	65	68	seo.seo	Seo	1
78	109	110	seo.seo	Seo	1
123	126	131	seo.seo	Seo	1
52	67	84	seo.seo	Seo	1
165	142	161	seo.seo	Seo	1
11	56	56	seo.seo	Seo	1
152	138	155	seo.seo	Seo	1
84	112	115	seo.seo	Seo	1
168	143	162	seo.seo	Seo	1
49	45	82	seo.seo	Seo	1
51	100	83	seo.seo	Seo	1
58	80	88	seo.seo	Seo	1
60	103	89	seo.seo	Seo	1
25	34	66	seo.seo	Seo	1
132	129	140	seo.seo	Seo	1
22	63	64	seo.seo	Seo	1
66	105	105	seo.seo	Seo	1
4	18	3	seo.seo	Seo	1
93	115	119	seo.seo	Seo	1
43	61	78	seo.seo	Seo	1
135	130	141	seo.seo	Seo	1
1	1	1	seo.seo	Seo	1
96	116	120	seo.seo	Seo	1
40	43	76	seo.seo	Seo	1
138	131	142	seo.seo	Seo	1
139	132	144	seo.seo	Seo	1
142	133	145	seo.seo	Seo	1
7	23	5	seo.seo	Seo	1
102	118	122	seo.seo	Seo	1
13	26	58	seo.seo	Seo	1
105	119	123	seo.seo	Seo	1
16	30	60	seo.seo	Seo	1
108	120	124	seo.seo	Seo	1
19	32	62	seo.seo	Seo	1
111	122	126	seo.seo	Seo	1
169	144	164	seo.seo	Seo	1
172	145	166	seo.seo	Seo	1
143	134	146	seo.seo	Seo	1
190	151	174	seo.seo	Seo	1
79	110	113	seo.seo	Seo	1
196	153	177	seo.seo	Seo	1
200	155	190	seo.seo	Seo	1
203	156	191	seo.seo	Seo	1
\.


--
-- Data for Name: services_instructor_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.services_instructor_lnk (id, service_id, team_id, team_ord, service_ord) FROM stdin;
238	110	30	0	1
107	80	91	0	1
294	30	84	2	3
39	1	15	7	1
241	112	97	1	9
4	23	8	2	1
3	23	22	1	1
285	116	153	16	1
282	116	129	13	1
278	116	136	9	1
279	116	137	10	2
280	116	138	11	1
289	23	42	3	1
328	116	170	1	1
329	120	170	1	2
330	115	170	4	3
242	105	156	1	1
290	118	137	1	1
291	118	127	2	1
113	26	84	1	1
281	116	139	12	1
303	124	97	1	5
335	142	147	1	1
9	30	40	1	1
33	32	8	1	3
336	138	171	1	1
277	116	132	8	1
273	116	126	4	1
338	143	173	1	1
274	116	127	5	2
240	56	1	1	7
18	39	1	1	3
19	4	1	1	4
20	45	1	1	5
21	34	1	1	6
1	18	1	1	1
15	1	1	3	2
305	125	133	2	2
306	126	159	1	1
114	43	84	1	2
60	59	28	0	1
65	61	66	1	0
299	122	127	1	3
300	121	158	1	1
74	63	77	0	1
78	67	70	0	1
302	123	97	1	6
80	71	79	1	1
310	109	163	1	1
261	18	8	2	4
262	18	24	3	2
223	100	97	1	7
263	18	40	4	2
264	18	149	5	1
225	103	148	1	1
314	119	165	1	1
316	120	165	2	3
266	115	127	2	4
267	115	138	3	2
319	129	97	1	8
269	115	153	5	2
265	115	97	1	1
109	1	93	15	0
8	1	40	1	0
320	130	162	1	1
12	1	42	2	0
321	131	165	1	2
322	132	35	0	1
323	133	166	1	1
30	1	6	4	1
32	1	8	5	2
37	1	12	6	1
324	134	167	1	1
43	1	17	8	1
47	1	45	9	1
49	1	22	10	2
52	1	24	11	1
56	1	59	12	0
69	1	72	13	0
71	1	74	14	0
226	1	149	16	0
76	65	68	0	1
272	116	97	3	2
275	116	128	6	1
284	116	133	15	1
339	144	26	0	1
340	145	174	1	1
342	116	176	14	1
355	153	182	1	1
350	151	179	1	1
81	71	57	2	1
110	41	93	1	1
361	109	187	2	1
363	155	59	0	1
364	156	139	1	2
365	116	189	7	1
\.


--
-- Data for Name: strapi_ai_localization_jobs; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_ai_localization_jobs (id, content_type, related_document_id, source_locale, target_locales, status, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: strapi_ai_metadata_jobs; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_ai_metadata_jobs (id, status, created_at, completed_at) FROM stdin;
\.


--
-- Data for Name: strapi_api_token_permissions; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_api_token_permissions (id, document_id, action, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_api_token_permissions_token_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_api_token_permissions_token_lnk (id, api_token_permission_id, api_token_id, api_token_permission_ord) FROM stdin;
\.


--
-- Data for Name: strapi_api_tokens; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_api_tokens (id, document_id, name, description, type, access_key, encrypted_key, last_used_at, expires_at, lifespan, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	y9v5deyylit4o6r8wqjjkuga	Read Only	A default API token with read-only permissions, only used for accessing resources	read-only	7db08fa5a0be328b6b680bc3df408f50e2067def843cce5e9252916c6fadcfd234435086907c4c81f6c6af23ea40665536ac6039a710836b485fa01a7f797c08	v1:6f90908906bccaf7afb9b4c8101a01b6:c6a849c98bbdbbf7f6b55441f3ade40f910704e7981f7104aa4dc6dc0359581247989beb2ad21209370174e22c6ba174df5d85fcbd50de3b83c853f3e04f514097b10d856cc1478e9be96ca6775a74f5c66173cf8dbdbbb114f42146d7ba811dd3b7bc9b087db462614064ed88a254e1996674d5d313391032ac3f2eecda2219458ef64ffadd83e66ae85be85f5f500e2b8ef166b4fbb97284cf5a10159eefe6aff47e51fffafeb33dd1d8b9e37764bc2337bb9e47d6c4d84bb49846a581295359f9a8bc7956c7c21977a2b003bb0d8b7727ffac91cd8885484f9d230825e9da784cebe520b028188e9797f789a22dd64c671dfc280b23e82632be0ab67e841e:d6b2e8e26ef832b90b446f5905dfd5f8	\N	\N	\N	2026-02-05 14:54:19.419	2026-02-05 14:54:19.419	2026-02-05 14:54:19.42	\N	\N	\N
2	q01so1y28fhwus99mxpio405	Full Access	A default API token with full access permissions, used for accessing or modifying resources	full-access	e7ae1b5ea0401a1daa9de179609c535a5aa3be88740be8e378f2697be08ec2afb4a9b059d2a16640b30e4db16e63f9adfeb20f5aa8cd74886cbefe9e458c9919	v1:0bb1adbb694bece7e0e9798535f886ca:e41afbd8cced3f29ccfea298bc80e0f36b145d7b0a4898537671d16f676d5cf637ffae5b64d8fc717a5c5f2dcafbc6102cdbe452c022b0277c7be87b4b1ae77835bc6994088bbfc7aa112395b3846f6836d64401ee35ed23e8a1dada6e0276511f87a153d751cb5e5f1899e1707cd9fbe48b98e28b35b411b4f79f67fc296e1f92d79e8f148e4f55fd84ca4b2c66e0515d4b68ff28118e31c9c5c4ae3bf000fff0c184537d2129eacca7c92ab99b67590779615d5e3423670d4c188a81a25fa3a687f9c247fe7630ccde4f02149611eef362cb2814034600259ed5ccb97c9b3b33f0bfd6b60c1dca02525152e0b51a3d72e911f408e2a1859a7a4dc615c7cf8e:69e62e9b33efc57e5c987ddabdf4bb34	\N	\N	\N	2026-02-05 14:54:19.444	2026-02-05 14:54:19.444	2026-02-05 14:54:19.445	\N	\N	\N
3	bm1sthlpda3t8tueh0u1fivk	Full Access Test		full-access	8455e050ae8153c4e167e957bc8d957d8be64e95606ef8c84d89ffb42d0279c2d194a4020c79ec9dd8eed65bd781e8931bee8eaccbd8e706984b6394d73e5a80	v1:597750bf427dea964259fd6dcd3bbaf9:6800696e3fab7aa284587706204f71132e2e52142066f3c7672e7c3cd4a71d776bd4201c3099023bbdf108bdac8b57f1f49eaf4ad61f6b480d689726e0d6b38fd4ba41f7946519199cfddd18106b7d8b175e5e5fa0a383db183a29290016ac22453ec284b936f560aca889c6ed0e09d30c553f5e0c88457c0782f6ee0416378489578e3b7936d2805701eb37f2b2fa84c5bacce7c0641cdeabc9aa94bfaf7b822e97bdf2c4f3d138b396695d5d9c6429773c81e644cf956e309a01e2681d125c64233f5054528537d7187ee9547d68ad81a4e371d73606da320d11baa87a2208041f6771d6b7a14262a957b83353b6de2c724c732ee51e5af13a103d7d67884a:f3ba1cec8e9d8dd8a897c30630b6df86	\N	2026-02-23 17:19:42.2	604800000	2026-02-16 17:19:42.2	2026-02-16 17:19:42.2	2026-02-16 17:19:42.21	\N	\N	\N
\.


--
-- Data for Name: strapi_core_store_settings; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_core_store_settings (id, key, value, type, environment, tag) FROM stdin;
1	strapi_unidirectional-join-table-repair-ran	true	boolean	\N	\N
3	plugin_content_manager_configuration_content_types::plugin::i18n.locale	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"code":{"edit":{"label":"code","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"code","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","code","createdAt"],"edit":[[{"name":"name","size":6},{"name":"code","size":6}]]},"uid":"plugin::i18n.locale"}	object	\N	\N
4	plugin_content_manager_configuration_content_types::plugin::upload.folder	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"pathId":{"edit":{"label":"pathId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"pathId","searchable":true,"sortable":true}},"parent":{"edit":{"label":"parent","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"parent","searchable":true,"sortable":true}},"children":{"edit":{"label":"children","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"children","searchable":false,"sortable":false}},"files":{"edit":{"label":"files","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"files","searchable":false,"sortable":false}},"path":{"edit":{"label":"path","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"path","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","pathId","parent"],"edit":[[{"name":"name","size":6},{"name":"pathId","size":4}],[{"name":"parent","size":6},{"name":"children","size":6}],[{"name":"files","size":6},{"name":"path","size":6}]]},"uid":"plugin::upload.folder"}	object	\N	\N
5	plugin_content_manager_configuration_content_types::plugin::content-releases.release	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"releasedAt":{"edit":{"label":"releasedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"releasedAt","searchable":true,"sortable":true}},"scheduledAt":{"edit":{"label":"scheduledAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"scheduledAt","searchable":true,"sortable":true}},"timezone":{"edit":{"label":"timezone","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"timezone","searchable":true,"sortable":true}},"status":{"edit":{"label":"status","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"status","searchable":true,"sortable":true}},"actions":{"edit":{"label":"actions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"contentType"},"list":{"label":"actions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","releasedAt","scheduledAt"],"edit":[[{"name":"name","size":6},{"name":"releasedAt","size":6}],[{"name":"scheduledAt","size":6},{"name":"timezone","size":6}],[{"name":"status","size":6},{"name":"actions","size":6}]]},"uid":"plugin::content-releases.release"}	object	\N	\N
6	plugin_content_manager_configuration_content_types::plugin::upload.file	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"alternativeText":{"edit":{"label":"alternativeText","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"alternativeText","searchable":true,"sortable":true}},"caption":{"edit":{"label":"caption","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"caption","searchable":true,"sortable":true}},"focalPoint":{"edit":{"label":"focalPoint","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"focalPoint","searchable":false,"sortable":false}},"width":{"edit":{"label":"width","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"width","searchable":true,"sortable":true}},"height":{"edit":{"label":"height","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"height","searchable":true,"sortable":true}},"formats":{"edit":{"label":"formats","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"formats","searchable":false,"sortable":false}},"hash":{"edit":{"label":"hash","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"hash","searchable":true,"sortable":true}},"ext":{"edit":{"label":"ext","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"ext","searchable":true,"sortable":true}},"mime":{"edit":{"label":"mime","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"mime","searchable":true,"sortable":true}},"size":{"edit":{"label":"size","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"size","searchable":true,"sortable":true}},"url":{"edit":{"label":"url","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"url","searchable":true,"sortable":true}},"previewUrl":{"edit":{"label":"previewUrl","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"previewUrl","searchable":true,"sortable":true}},"provider":{"edit":{"label":"provider","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"provider","searchable":true,"sortable":true}},"provider_metadata":{"edit":{"label":"provider_metadata","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"provider_metadata","searchable":false,"sortable":false}},"folder":{"edit":{"label":"folder","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"folder","searchable":true,"sortable":true}},"folderPath":{"edit":{"label":"folderPath","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"folderPath","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","alternativeText","caption"],"edit":[[{"name":"name","size":6},{"name":"alternativeText","size":6}],[{"name":"caption","size":6}],[{"name":"focalPoint","size":12}],[{"name":"width","size":4},{"name":"height","size":4}],[{"name":"formats","size":12}],[{"name":"hash","size":6},{"name":"ext","size":6}],[{"name":"mime","size":6},{"name":"size","size":4}],[{"name":"url","size":6},{"name":"previewUrl","size":6}],[{"name":"provider","size":6}],[{"name":"provider_metadata","size":12}],[{"name":"folder","size":6},{"name":"folderPath","size":6}]]},"uid":"plugin::upload.file"}	object	\N	\N
7	plugin_content_manager_configuration_content_types::plugin::review-workflows.workflow-stage	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"color":{"edit":{"label":"color","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"color","searchable":true,"sortable":true}},"workflow":{"edit":{"label":"workflow","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"workflow","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","color","workflow"],"edit":[[{"name":"name","size":6},{"name":"color","size":6}],[{"name":"workflow","size":6},{"name":"permissions","size":6}]]},"uid":"plugin::review-workflows.workflow-stage"}	object	\N	\N
8	plugin_content_manager_configuration_content_types::plugin::users-permissions.permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"role":{"edit":{"label":"role","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"role","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","role","createdAt"],"edit":[[{"name":"action","size":6},{"name":"role","size":6}]]},"uid":"plugin::users-permissions.permission"}	object	\N	\N
9	plugin_content_manager_configuration_content_types::plugin::users-permissions.role	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"users":{"edit":{"label":"users","description":"","placeholder":"","visible":true,"editable":true,"mainField":"username"},"list":{"label":"users","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","type"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"type","size":6},{"name":"permissions","size":6}],[{"name":"users","size":6}]]},"uid":"plugin::users-permissions.role"}	object	\N	\N
10	plugin_content_manager_configuration_content_types::plugin::users-permissions.user	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"username","defaultSortBy":"username","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"username":{"edit":{"label":"username","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"username","searchable":true,"sortable":true}},"email":{"edit":{"label":"email","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"email","searchable":true,"sortable":true}},"provider":{"edit":{"label":"provider","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"provider","searchable":true,"sortable":true}},"password":{"edit":{"label":"password","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"password","searchable":true,"sortable":true}},"resetPasswordToken":{"edit":{"label":"resetPasswordToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"resetPasswordToken","searchable":true,"sortable":true}},"confirmationToken":{"edit":{"label":"confirmationToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"confirmationToken","searchable":true,"sortable":true}},"confirmed":{"edit":{"label":"confirmed","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"confirmed","searchable":true,"sortable":true}},"blocked":{"edit":{"label":"blocked","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"blocked","searchable":true,"sortable":true}},"role":{"edit":{"label":"role","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"role","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","username","email","confirmed"],"edit":[[{"name":"username","size":6},{"name":"email","size":6}],[{"name":"password","size":6},{"name":"confirmed","size":4}],[{"name":"blocked","size":4},{"name":"role","size":6}]]},"uid":"plugin::users-permissions.user"}	object	\N	\N
2	strapi_content_types_schema	{"plugin::upload.file":{"collectionName":"files","info":{"singularName":"file","pluralName":"files","displayName":"File","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false,"required":true},"alternativeText":{"type":"text","configurable":false},"caption":{"type":"text","configurable":false},"focalPoint":{"type":"json","configurable":false},"width":{"type":"integer","configurable":false},"height":{"type":"integer","configurable":false},"formats":{"type":"json","configurable":false},"hash":{"type":"string","configurable":false,"required":true},"ext":{"type":"string","configurable":false},"mime":{"type":"string","configurable":false,"required":true},"size":{"type":"decimal","configurable":false,"required":true},"url":{"type":"text","configurable":false,"required":true},"previewUrl":{"type":"text","configurable":false},"provider":{"type":"string","configurable":false,"required":true},"provider_metadata":{"type":"json","configurable":false},"related":{"type":"relation","relation":"morphToMany","configurable":false},"folder":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"files","private":true},"folderPath":{"type":"string","minLength":1,"required":true,"private":true,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"files"}}},"indexes":[{"name":"upload_files_folder_path_index","columns":["folder_path"],"type":null},{"name":"upload_files_created_at_index","columns":["created_at"],"type":null},{"name":"upload_files_updated_at_index","columns":["updated_at"],"type":null},{"name":"upload_files_name_index","columns":["name"],"type":null},{"name":"upload_files_size_index","columns":["size"],"type":null},{"name":"upload_files_ext_index","columns":["ext"],"type":null}],"plugin":"upload","globalId":"UploadFile","uid":"plugin::upload.file","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"files","info":{"singularName":"file","pluralName":"files","displayName":"File","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false,"required":true},"alternativeText":{"type":"text","configurable":false},"caption":{"type":"text","configurable":false},"focalPoint":{"type":"json","configurable":false},"width":{"type":"integer","configurable":false},"height":{"type":"integer","configurable":false},"formats":{"type":"json","configurable":false},"hash":{"type":"string","configurable":false,"required":true},"ext":{"type":"string","configurable":false},"mime":{"type":"string","configurable":false,"required":true},"size":{"type":"decimal","configurable":false,"required":true},"url":{"type":"text","configurable":false,"required":true},"previewUrl":{"type":"text","configurable":false},"provider":{"type":"string","configurable":false,"required":true},"provider_metadata":{"type":"json","configurable":false},"related":{"type":"relation","relation":"morphToMany","configurable":false},"folder":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"files","private":true},"folderPath":{"type":"string","minLength":1,"required":true,"private":true,"searchable":false}},"kind":"collectionType"},"modelName":"file"},"plugin::upload.folder":{"collectionName":"upload_folders","info":{"singularName":"folder","pluralName":"folders","displayName":"Folder"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"required":true},"pathId":{"type":"integer","unique":true,"required":true},"parent":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"children"},"children":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","mappedBy":"parent"},"files":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","mappedBy":"folder"},"path":{"type":"string","minLength":1,"required":true},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"upload_folders"}}},"indexes":[{"name":"upload_folders_path_id_index","columns":["path_id"],"type":"unique"},{"name":"upload_folders_path_index","columns":["path"],"type":"unique"}],"plugin":"upload","globalId":"UploadFolder","uid":"plugin::upload.folder","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"upload_folders","info":{"singularName":"folder","pluralName":"folders","displayName":"Folder"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"required":true},"pathId":{"type":"integer","unique":true,"required":true},"parent":{"type":"relation","relation":"manyToOne","target":"plugin::upload.folder","inversedBy":"children"},"children":{"type":"relation","relation":"oneToMany","target":"plugin::upload.folder","mappedBy":"parent"},"files":{"type":"relation","relation":"oneToMany","target":"plugin::upload.file","mappedBy":"folder"},"path":{"type":"string","minLength":1,"required":true}},"kind":"collectionType"},"modelName":"folder"},"plugin::i18n.locale":{"info":{"singularName":"locale","pluralName":"locales","collectionName":"locales","displayName":"Locale","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","min":1,"max":50,"configurable":false},"code":{"type":"string","unique":true,"configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::i18n.locale","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"i18n_locale"}}},"plugin":"i18n","collectionName":"i18n_locale","globalId":"I18NLocale","uid":"plugin::i18n.locale","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"i18n_locale","info":{"singularName":"locale","pluralName":"locales","collectionName":"locales","displayName":"Locale","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","min":1,"max":50,"configurable":false},"code":{"type":"string","unique":true,"configurable":false}},"kind":"collectionType"},"modelName":"locale"},"plugin::content-releases.release":{"collectionName":"strapi_releases","info":{"singularName":"release","pluralName":"releases","displayName":"Release"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true},"releasedAt":{"type":"datetime"},"scheduledAt":{"type":"datetime"},"timezone":{"type":"string"},"status":{"type":"enumeration","enum":["ready","blocked","failed","done","empty"],"required":true},"actions":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","mappedBy":"release"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_releases"}}},"plugin":"content-releases","globalId":"ContentReleasesRelease","uid":"plugin::content-releases.release","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_releases","info":{"singularName":"release","pluralName":"releases","displayName":"Release"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true},"releasedAt":{"type":"datetime"},"scheduledAt":{"type":"datetime"},"timezone":{"type":"string"},"status":{"type":"enumeration","enum":["ready","blocked","failed","done","empty"],"required":true},"actions":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","mappedBy":"release"}},"kind":"collectionType"},"modelName":"release"},"plugin::content-releases.release-action":{"collectionName":"strapi_release_actions","info":{"singularName":"release-action","pluralName":"release-actions","displayName":"Release Action"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"type":{"type":"enumeration","enum":["publish","unpublish"],"required":true},"contentType":{"type":"string","required":true},"entryDocumentId":{"type":"string"},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"release":{"type":"relation","relation":"manyToOne","target":"plugin::content-releases.release","inversedBy":"actions"},"isEntryValid":{"type":"boolean"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::content-releases.release-action","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_release_actions"}}},"plugin":"content-releases","globalId":"ContentReleasesReleaseAction","uid":"plugin::content-releases.release-action","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_release_actions","info":{"singularName":"release-action","pluralName":"release-actions","displayName":"Release Action"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"type":{"type":"enumeration","enum":["publish","unpublish"],"required":true},"contentType":{"type":"string","required":true},"entryDocumentId":{"type":"string"},"locale":{"type":"string"},"release":{"type":"relation","relation":"manyToOne","target":"plugin::content-releases.release","inversedBy":"actions"},"isEntryValid":{"type":"boolean"}},"kind":"collectionType"},"modelName":"release-action"},"plugin::review-workflows.workflow":{"collectionName":"strapi_workflows","info":{"name":"Workflow","description":"","singularName":"workflow","pluralName":"workflows","displayName":"Workflow"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true,"unique":true},"stages":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToMany","mappedBy":"workflow"},"stageRequiredToPublish":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToOne","required":false},"contentTypes":{"type":"json","required":true,"default":"[]"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::review-workflows.workflow","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_workflows"}}},"plugin":"review-workflows","globalId":"ReviewWorkflowsWorkflow","uid":"plugin::review-workflows.workflow","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_workflows","info":{"name":"Workflow","description":"","singularName":"workflow","pluralName":"workflows","displayName":"Workflow"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","required":true,"unique":true},"stages":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToMany","mappedBy":"workflow"},"stageRequiredToPublish":{"type":"relation","target":"plugin::review-workflows.workflow-stage","relation":"oneToOne","required":false},"contentTypes":{"type":"json","required":true,"default":"[]"}},"kind":"collectionType"},"modelName":"workflow"},"plugin::review-workflows.workflow-stage":{"collectionName":"strapi_workflows_stages","info":{"name":"Workflow Stage","description":"","singularName":"workflow-stage","pluralName":"workflow-stages","displayName":"Stages"},"options":{"version":"1.1.0","draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false},"color":{"type":"string","configurable":false,"default":"#4945FF"},"workflow":{"type":"relation","target":"plugin::review-workflows.workflow","relation":"manyToOne","inversedBy":"stages","configurable":false},"permissions":{"type":"relation","target":"admin::permission","relation":"manyToMany","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::review-workflows.workflow-stage","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_workflows_stages"}}},"plugin":"review-workflows","globalId":"ReviewWorkflowsWorkflowStage","uid":"plugin::review-workflows.workflow-stage","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_workflows_stages","info":{"name":"Workflow Stage","description":"","singularName":"workflow-stage","pluralName":"workflow-stages","displayName":"Stages"},"options":{"version":"1.1.0"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","configurable":false},"color":{"type":"string","configurable":false,"default":"#4945FF"},"workflow":{"type":"relation","target":"plugin::review-workflows.workflow","relation":"manyToOne","inversedBy":"stages","configurable":false},"permissions":{"type":"relation","target":"admin::permission","relation":"manyToMany","configurable":false}},"kind":"collectionType"},"modelName":"workflow-stage"},"plugin::users-permissions.permission":{"collectionName":"up_permissions","info":{"name":"permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"permissions","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_permissions"}}},"plugin":"users-permissions","globalId":"UsersPermissionsPermission","uid":"plugin::users-permissions.permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_permissions","info":{"name":"permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","required":true,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"permissions","configurable":false}},"kind":"collectionType"},"modelName":"permission","options":{"draftAndPublish":false}},"plugin::users-permissions.role":{"collectionName":"up_roles","info":{"name":"role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":3,"required":true,"configurable":false},"description":{"type":"string","configurable":false},"type":{"type":"string","unique":true,"configurable":false},"permissions":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","mappedBy":"role","configurable":false},"users":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","mappedBy":"role","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.role","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_roles"}}},"plugin":"users-permissions","globalId":"UsersPermissionsRole","uid":"plugin::users-permissions.role","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_roles","info":{"name":"role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":3,"required":true,"configurable":false},"description":{"type":"string","configurable":false},"type":{"type":"string","unique":true,"configurable":false},"permissions":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.permission","mappedBy":"role","configurable":false},"users":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","mappedBy":"role","configurable":false}},"kind":"collectionType"},"modelName":"role","options":{"draftAndPublish":false}},"plugin::users-permissions.user":{"collectionName":"up_users","info":{"name":"user","description":"","singularName":"user","pluralName":"users","displayName":"User"},"options":{"timestamps":true,"draftAndPublish":false},"attributes":{"username":{"type":"string","minLength":3,"unique":true,"configurable":false,"required":true},"email":{"type":"email","minLength":6,"configurable":false,"required":true},"provider":{"type":"string","configurable":false},"password":{"type":"password","minLength":6,"configurable":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmed":{"type":"boolean","default":false,"configurable":false},"blocked":{"type":"boolean","default":false,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"users","configurable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"plugin::users-permissions.user","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"up_users"}}},"config":{"attributes":{"resetPasswordToken":{"hidden":true},"confirmationToken":{"hidden":true},"provider":{"hidden":true}}},"plugin":"users-permissions","globalId":"UsersPermissionsUser","uid":"plugin::users-permissions.user","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"up_users","info":{"name":"user","description":"","singularName":"user","pluralName":"users","displayName":"User"},"options":{"timestamps":true},"attributes":{"username":{"type":"string","minLength":3,"unique":true,"configurable":false,"required":true},"email":{"type":"email","minLength":6,"configurable":false,"required":true},"provider":{"type":"string","configurable":false},"password":{"type":"password","minLength":6,"configurable":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"confirmed":{"type":"boolean","default":false,"configurable":false},"blocked":{"type":"boolean","default":false,"configurable":false},"role":{"type":"relation","relation":"manyToOne","target":"plugin::users-permissions.role","inversedBy":"users","configurable":false}},"kind":"collectionType"},"modelName":"user"},"api::contact.contact":{"kind":"singleType","collectionName":"contacts","info":{"singularName":"contact","pluralName":"contacts","displayName":"Contact"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Contact_Person":{"type":"string"},"Adress_Line":{"type":"text"},"Phone_Number":{"type":"string"},"Email_Address":{"type":"string"},"Directions_Text":{"type":"blocks"},"Maps_Link":{"type":"text"},"Seo":{"type":"component","component":"seo.seo","repeatable":true},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::contact.contact","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"contacts"}}},"apiName":"contact","globalId":"Contact","uid":"api::contact.contact","modelType":"contentType","__schema__":{"collectionName":"contacts","info":{"singularName":"contact","pluralName":"contacts","displayName":"Contact"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Contact_Person":{"type":"string"},"Adress_Line":{"type":"text"},"Phone_Number":{"type":"string"},"Email_Address":{"type":"string"},"Directions_Text":{"type":"blocks"},"Maps_Link":{"type":"text"},"Seo":{"type":"component","component":"seo.seo","repeatable":true}},"kind":"singleType"},"modelName":"contact","actions":{},"lifecycles":{}},"api::global-seo.global-seo":{"kind":"singleType","collectionName":"global_seos","info":{"singularName":"global-seo","pluralName":"global-seos","displayName":"SEO_Schedule"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Seo":{"type":"component","component":"seo.seo","repeatable":false},"Slug":{"type":"uid"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::global-seo.global-seo","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"global_seos"}}},"apiName":"global-seo","globalId":"GlobalSeo","uid":"api::global-seo.global-seo","modelType":"contentType","__schema__":{"collectionName":"global_seos","info":{"singularName":"global-seo","pluralName":"global-seos","displayName":"SEO_Schedule"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Seo":{"type":"component","component":"seo.seo","repeatable":false},"Slug":{"type":"uid"}},"kind":"singleType"},"modelName":"global-seo","actions":{},"lifecycles":{}},"api::homepage.homepage":{"kind":"singleType","collectionName":"homepages","info":{"singularName":"homepage","pluralName":"homepages","displayName":"Homepage"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"hero_title":{"type":"string"},"hero_subtitle":{"type":"string"},"hero_image":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"section_about_headline":{"type":"string"},"section_about_text":{"type":"blocks"},"Seo":{"type":"component","component":"seo.seo","repeatable":true},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::homepage.homepage","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"homepages"}}},"apiName":"homepage","globalId":"Homepage","uid":"api::homepage.homepage","modelType":"contentType","__schema__":{"collectionName":"homepages","info":{"singularName":"homepage","pluralName":"homepages","displayName":"Homepage"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"hero_title":{"type":"string"},"hero_subtitle":{"type":"string"},"hero_image":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"section_about_headline":{"type":"string"},"section_about_text":{"type":"blocks"},"Seo":{"type":"component","component":"seo.seo","repeatable":true}},"kind":"singleType"},"modelName":"homepage","actions":{},"lifecycles":{}},"api::imprint.imprint":{"kind":"singleType","collectionName":"imprints","info":{"singularName":"imprint","pluralName":"imprints","displayName":"Imprint"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Content":{"type":"blocks"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::imprint.imprint","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"imprints"}}},"apiName":"imprint","globalId":"Imprint","uid":"api::imprint.imprint","modelType":"contentType","__schema__":{"collectionName":"imprints","info":{"singularName":"imprint","pluralName":"imprints","displayName":"Imprint"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Content":{"type":"blocks"}},"kind":"singleType"},"modelName":"imprint","actions":{},"lifecycles":{}},"api::privacy.privacy":{"kind":"singleType","collectionName":"privacies","info":{"singularName":"privacy","pluralName":"privacies","displayName":"Privacy"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Content":{"type":"blocks"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::privacy.privacy","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"privacies"}}},"apiName":"privacy","globalId":"Privacy","uid":"api::privacy.privacy","modelType":"contentType","__schema__":{"collectionName":"privacies","info":{"singularName":"privacy","pluralName":"privacies","displayName":"Privacy"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Content":{"type":"blocks"}},"kind":"singleType"},"modelName":"privacy","actions":{},"lifecycles":{}},"api::schedule-entry.schedule-entry":{"kind":"collectionType","collectionName":"schedule_entries","info":{"singularName":"schedule-entry","pluralName":"schedule-entries","displayName":"Schedule_Entry"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Day":{"type":"enumeration","enum":["Montag","Dienstag","Mittwoch","Donnerstag","Freitag","Samstag","Sonntag"]},"Time_Start":{"type":"time"},"Time_End":{"type":"time"},"Service":{"type":"relation","relation":"oneToOne","target":"api::service.service"},"Audience":{"type":"string"},"Teacher":{"type":"relation","relation":"oneToOne","target":"api::team.team"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::schedule-entry.schedule-entry","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"schedule_entries"}}},"apiName":"schedule-entry","globalId":"ScheduleEntry","uid":"api::schedule-entry.schedule-entry","modelType":"contentType","__schema__":{"collectionName":"schedule_entries","info":{"singularName":"schedule-entry","pluralName":"schedule-entries","displayName":"Schedule_Entry"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Day":{"type":"enumeration","enum":["Montag","Dienstag","Mittwoch","Donnerstag","Freitag","Samstag","Sonntag"]},"Time_Start":{"type":"time"},"Time_End":{"type":"time"},"Service":{"type":"relation","relation":"oneToOne","target":"api::service.service"},"Audience":{"type":"string"},"Teacher":{"type":"relation","relation":"oneToOne","target":"api::team.team"}},"kind":"collectionType"},"modelName":"schedule-entry","actions":{},"lifecycles":{}},"api::service.service":{"kind":"collectionType","collectionName":"services","info":{"singularName":"service","pluralName":"services","displayName":"Service"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Service_Title":{"type":"string"},"Service_Short_Teaser":{"type":"text"},"Service_Description":{"type":"blocks"},"Service_Picture":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"Service_Slug":{"type":"uid","targetField":"Service_Title"},"Service_Order":{"type":"integer"},"instructor":{"type":"relation","relation":"manyToMany","target":"api::team.team","inversedBy":"services"},"Seo":{"type":"component","component":"seo.seo","repeatable":true},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::service.service","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"services"}}},"apiName":"service","globalId":"Service","uid":"api::service.service","modelType":"contentType","__schema__":{"collectionName":"services","info":{"singularName":"service","pluralName":"services","displayName":"Service"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Service_Title":{"type":"string"},"Service_Short_Teaser":{"type":"text"},"Service_Description":{"type":"blocks"},"Service_Picture":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"Service_Slug":{"type":"uid","targetField":"Service_Title"},"Service_Order":{"type":"integer"},"instructor":{"type":"relation","relation":"manyToMany","target":"api::team.team","inversedBy":"services"},"Seo":{"type":"component","component":"seo.seo","repeatable":true}},"kind":"collectionType"},"modelName":"service","actions":{},"lifecycles":{}},"api::team.team":{"kind":"collectionType","collectionName":"teams","info":{"singularName":"team","pluralName":"teams","displayName":"Team"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Team_Name":{"type":"string"},"Team_Description":{"type":"blocks"},"Team_Picture":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"Team_Order":{"type":"integer"},"Team_Telefon":{"type":"string"},"Team_Email":{"type":"string"},"Team_Website":{"type":"string"},"services":{"type":"relation","relation":"manyToMany","target":"api::service.service","mappedBy":"instructor"},"Seo":{"type":"component","component":"seo.seo","repeatable":true},"Team_Slug":{"type":"uid","targetField":"Team_Name"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"api::team.team","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"teams"}}},"apiName":"team","globalId":"Team","uid":"api::team.team","modelType":"contentType","__schema__":{"collectionName":"teams","info":{"singularName":"team","pluralName":"teams","displayName":"Team"},"options":{"draftAndPublish":true},"pluginOptions":{},"attributes":{"Team_Name":{"type":"string"},"Team_Description":{"type":"blocks"},"Team_Picture":{"type":"media","multiple":false,"allowedTypes":["images","files","videos","audios"]},"Team_Order":{"type":"integer"},"Team_Telefon":{"type":"string"},"Team_Email":{"type":"string"},"Team_Website":{"type":"string"},"services":{"type":"relation","relation":"manyToMany","target":"api::service.service","mappedBy":"instructor"},"Seo":{"type":"component","component":"seo.seo","repeatable":true},"Team_Slug":{"type":"uid","targetField":"Team_Name"}},"kind":"collectionType"},"modelName":"team","actions":{},"lifecycles":{}},"admin::permission":{"collectionName":"admin_permissions","info":{"name":"Permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"actionParameters":{"type":"json","configurable":false,"required":false,"default":{}},"subject":{"type":"string","minLength":1,"configurable":false,"required":false},"properties":{"type":"json","configurable":false,"required":false,"default":{}},"conditions":{"type":"json","configurable":false,"required":false,"default":[]},"role":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::role"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_permissions"}}},"plugin":"admin","globalId":"AdminPermission","uid":"admin::permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_permissions","info":{"name":"Permission","description":"","singularName":"permission","pluralName":"permissions","displayName":"Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"actionParameters":{"type":"json","configurable":false,"required":false,"default":{}},"subject":{"type":"string","minLength":1,"configurable":false,"required":false},"properties":{"type":"json","configurable":false,"required":false,"default":{}},"conditions":{"type":"json","configurable":false,"required":false,"default":[]},"role":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::role"}},"kind":"collectionType"},"modelName":"permission"},"admin::user":{"collectionName":"admin_users","info":{"name":"User","description":"","singularName":"user","pluralName":"users","displayName":"User"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"firstname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"lastname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"username":{"type":"string","unique":false,"configurable":false,"required":false},"email":{"type":"email","minLength":6,"configurable":false,"required":true,"unique":true,"private":true},"password":{"type":"password","minLength":6,"configurable":false,"required":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"registrationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"isActive":{"type":"boolean","default":false,"configurable":false,"private":true},"roles":{"configurable":false,"private":true,"type":"relation","relation":"manyToMany","inversedBy":"users","target":"admin::role","collectionName":"strapi_users_roles"},"blocked":{"type":"boolean","default":false,"configurable":false,"private":true},"preferedLanguage":{"type":"string","configurable":false,"required":false,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::user","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_users"}}},"config":{"attributes":{"resetPasswordToken":{"hidden":true},"registrationToken":{"hidden":true}}},"plugin":"admin","globalId":"AdminUser","uid":"admin::user","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_users","info":{"name":"User","description":"","singularName":"user","pluralName":"users","displayName":"User"},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"firstname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"lastname":{"type":"string","unique":false,"minLength":1,"configurable":false,"required":false},"username":{"type":"string","unique":false,"configurable":false,"required":false},"email":{"type":"email","minLength":6,"configurable":false,"required":true,"unique":true,"private":true},"password":{"type":"password","minLength":6,"configurable":false,"required":false,"private":true,"searchable":false},"resetPasswordToken":{"type":"string","configurable":false,"private":true,"searchable":false},"registrationToken":{"type":"string","configurable":false,"private":true,"searchable":false},"isActive":{"type":"boolean","default":false,"configurable":false,"private":true},"roles":{"configurable":false,"private":true,"type":"relation","relation":"manyToMany","inversedBy":"users","target":"admin::role","collectionName":"strapi_users_roles"},"blocked":{"type":"boolean","default":false,"configurable":false,"private":true},"preferedLanguage":{"type":"string","configurable":false,"required":false,"searchable":false}},"kind":"collectionType"},"modelName":"user","options":{"draftAndPublish":false}},"admin::role":{"collectionName":"admin_roles","info":{"name":"Role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"code":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"description":{"type":"string","configurable":false},"users":{"configurable":false,"type":"relation","relation":"manyToMany","mappedBy":"roles","target":"admin::user"},"permissions":{"configurable":false,"type":"relation","relation":"oneToMany","mappedBy":"role","target":"admin::permission"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::role","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"admin_roles"}}},"plugin":"admin","globalId":"AdminRole","uid":"admin::role","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"admin_roles","info":{"name":"Role","description":"","singularName":"role","pluralName":"roles","displayName":"Role"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"code":{"type":"string","minLength":1,"unique":true,"configurable":false,"required":true},"description":{"type":"string","configurable":false},"users":{"configurable":false,"type":"relation","relation":"manyToMany","mappedBy":"roles","target":"admin::user"},"permissions":{"configurable":false,"type":"relation","relation":"oneToMany","mappedBy":"role","target":"admin::permission"}},"kind":"collectionType"},"modelName":"role"},"admin::api-token":{"collectionName":"strapi_api_tokens","info":{"name":"Api Token","singularName":"api-token","pluralName":"api-tokens","displayName":"Api Token","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"type":{"type":"enumeration","enum":["read-only","full-access","custom"],"configurable":false,"required":true,"default":"read-only"},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true,"searchable":false},"encryptedKey":{"type":"text","minLength":1,"configurable":false,"required":false,"searchable":false},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::api-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::api-token","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_api_tokens"}}},"plugin":"admin","globalId":"AdminApiToken","uid":"admin::api-token","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_api_tokens","info":{"name":"Api Token","singularName":"api-token","pluralName":"api-tokens","displayName":"Api Token","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"type":{"type":"enumeration","enum":["read-only","full-access","custom"],"configurable":false,"required":true,"default":"read-only"},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true,"searchable":false},"encryptedKey":{"type":"text","minLength":1,"configurable":false,"required":false,"searchable":false},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::api-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false}},"kind":"collectionType"},"modelName":"api-token"},"admin::api-token-permission":{"collectionName":"strapi_api_token_permissions","info":{"name":"API Token Permission","description":"","singularName":"api-token-permission","pluralName":"api-token-permissions","displayName":"API Token Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::api-token"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::api-token-permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_api_token_permissions"}}},"plugin":"admin","globalId":"AdminApiTokenPermission","uid":"admin::api-token-permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_api_token_permissions","info":{"name":"API Token Permission","description":"","singularName":"api-token-permission","pluralName":"api-token-permissions","displayName":"API Token Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::api-token"}},"kind":"collectionType"},"modelName":"api-token-permission"},"admin::transfer-token":{"collectionName":"strapi_transfer_tokens","info":{"name":"Transfer Token","singularName":"transfer-token","pluralName":"transfer-tokens","displayName":"Transfer Token","description":""},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::transfer-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::transfer-token","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_transfer_tokens"}}},"plugin":"admin","globalId":"AdminTransferToken","uid":"admin::transfer-token","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_transfer_tokens","info":{"name":"Transfer Token","singularName":"transfer-token","pluralName":"transfer-tokens","displayName":"Transfer Token","description":""},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"name":{"type":"string","minLength":1,"configurable":false,"required":true,"unique":true},"description":{"type":"string","minLength":1,"configurable":false,"required":false,"default":""},"accessKey":{"type":"string","minLength":1,"configurable":false,"required":true},"lastUsedAt":{"type":"datetime","configurable":false,"required":false},"permissions":{"type":"relation","target":"admin::transfer-token-permission","relation":"oneToMany","mappedBy":"token","configurable":false,"required":false},"expiresAt":{"type":"datetime","configurable":false,"required":false},"lifespan":{"type":"biginteger","configurable":false,"required":false}},"kind":"collectionType"},"modelName":"transfer-token"},"admin::transfer-token-permission":{"collectionName":"strapi_transfer_token_permissions","info":{"name":"Transfer Token Permission","description":"","singularName":"transfer-token-permission","pluralName":"transfer-token-permissions","displayName":"Transfer Token Permission"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::transfer-token"},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::transfer-token-permission","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_transfer_token_permissions"}}},"plugin":"admin","globalId":"AdminTransferTokenPermission","uid":"admin::transfer-token-permission","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_transfer_token_permissions","info":{"name":"Transfer Token Permission","description":"","singularName":"transfer-token-permission","pluralName":"transfer-token-permissions","displayName":"Transfer Token Permission"},"options":{},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false}},"attributes":{"action":{"type":"string","minLength":1,"configurable":false,"required":true},"token":{"configurable":false,"type":"relation","relation":"manyToOne","inversedBy":"permissions","target":"admin::transfer-token"}},"kind":"collectionType"},"modelName":"transfer-token-permission"},"admin::session":{"collectionName":"strapi_sessions","info":{"name":"Session","description":"Session Manager storage","singularName":"session","pluralName":"sessions","displayName":"Session"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false},"i18n":{"localized":false}},"attributes":{"userId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"sessionId":{"type":"string","unique":true,"required":true,"configurable":false,"private":true,"searchable":false},"childId":{"type":"string","configurable":false,"private":true,"searchable":false},"deviceId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"origin":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"expiresAt":{"type":"datetime","required":true,"configurable":false,"private":true,"searchable":false},"absoluteExpiresAt":{"type":"datetime","configurable":false,"private":true,"searchable":false},"status":{"type":"string","configurable":false,"private":true,"searchable":false},"type":{"type":"string","configurable":false,"private":true,"searchable":false},"createdAt":{"type":"datetime"},"updatedAt":{"type":"datetime"},"publishedAt":{"type":"datetime","configurable":false,"writable":true,"visible":true},"createdBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"updatedBy":{"type":"relation","relation":"oneToOne","target":"admin::user","configurable":false,"writable":false,"visible":false,"useJoinTable":false,"private":true},"locale":{"writable":true,"private":true,"configurable":false,"visible":false,"type":"string"},"localizations":{"type":"relation","relation":"oneToMany","target":"admin::session","writable":false,"private":true,"configurable":false,"visible":false,"unstable_virtual":true,"joinColumn":{"name":"document_id","referencedColumn":"document_id","referencedTable":"strapi_sessions"}}},"plugin":"admin","globalId":"AdminSession","uid":"admin::session","modelType":"contentType","kind":"collectionType","__schema__":{"collectionName":"strapi_sessions","info":{"name":"Session","description":"Session Manager storage","singularName":"session","pluralName":"sessions","displayName":"Session"},"options":{"draftAndPublish":false},"pluginOptions":{"content-manager":{"visible":false},"content-type-builder":{"visible":false},"i18n":{"localized":false}},"attributes":{"userId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"sessionId":{"type":"string","unique":true,"required":true,"configurable":false,"private":true,"searchable":false},"childId":{"type":"string","configurable":false,"private":true,"searchable":false},"deviceId":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"origin":{"type":"string","required":true,"configurable":false,"private":true,"searchable":false},"expiresAt":{"type":"datetime","required":true,"configurable":false,"private":true,"searchable":false},"absoluteExpiresAt":{"type":"datetime","configurable":false,"private":true,"searchable":false},"status":{"type":"string","configurable":false,"private":true,"searchable":false},"type":{"type":"string","configurable":false,"private":true,"searchable":false}},"kind":"collectionType"},"modelName":"session"}}	object	\N	\N
12	plugin_content_manager_configuration_content_types::admin::role	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"code":{"edit":{"label":"code","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"code","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"users":{"edit":{"label":"users","description":"","placeholder":"","visible":true,"editable":true,"mainField":"firstname"},"list":{"label":"users","searchable":false,"sortable":false}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","code","description"],"edit":[[{"name":"name","size":6},{"name":"code","size":6}],[{"name":"description","size":6},{"name":"users","size":6}],[{"name":"permissions","size":6}]]},"uid":"admin::role"}	object	\N	\N
16	plugin_content_manager_configuration_content_types::admin::api-token-permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"token":{"edit":{"label":"token","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"token","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","token","createdAt"],"edit":[[{"name":"action","size":6},{"name":"token","size":6}]]},"uid":"admin::api-token-permission"}	object	\N	\N
44	core_admin_project-settings	{"menuLogo":{"name":"BodyBalance Logo_Vektor Körper.png","hash":"Body_Balance_Logo_Vektor_Koerper_383218880e","url":"/uploads/Body_Balance_Logo_Vektor_Koerper_383218880e.png","width":405,"height":511,"ext":".png","size":15.81,"provider":"local"},"authLogo":{}}	object	\N	\N
13	plugin_content_manager_configuration_content_types::plugin::content-releases.release-action	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"contentType","defaultSortBy":"contentType","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"contentType":{"edit":{"label":"contentType","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"contentType","searchable":true,"sortable":true}},"entryDocumentId":{"edit":{"label":"entryDocumentId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"entryDocumentId","searchable":true,"sortable":true}},"release":{"edit":{"label":"release","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"release","searchable":true,"sortable":true}},"isEntryValid":{"edit":{"label":"isEntryValid","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"isEntryValid","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","type","contentType","entryDocumentId"],"edit":[[{"name":"type","size":6},{"name":"contentType","size":6}],[{"name":"entryDocumentId","size":6},{"name":"release","size":6}],[{"name":"isEntryValid","size":4}]]},"uid":"plugin::content-releases.release-action"}	object	\N	\N
21	plugin_upload_settings	{"sizeOptimization":true,"responsiveDimensions":true,"autoOrientation":false,"aiMetadata":true}	object	\N	\N
22	plugin_upload_view_configuration	{"pageSize":10,"sort":"createdAt:DESC"}	object	\N	\N
24	plugin_i18n_default_locale	"en"	string	\N	\N
26	plugin_users-permissions_email	{"reset_password":{"display":"Email.template.reset_password","icon":"sync","options":{"from":{"name":"Administration Panel","email":"no-reply@strapi.io"},"response_email":"","object":"Reset password","message":"<p>We heard that you lost your password. Sorry about that!</p>\\n\\n<p>But don’t worry! You can use the following link to reset your password:</p>\\n<p><%= URL %>?code=<%= TOKEN %></p>\\n\\n<p>Thanks.</p>"}},"email_confirmation":{"display":"Email.template.email_confirmation","icon":"check-square","options":{"from":{"name":"Administration Panel","email":"no-reply@strapi.io"},"response_email":"","object":"Account confirmation","message":"<p>Thank you for registering!</p>\\n\\n<p>You have to confirm your email address. Please click on the link below.</p>\\n\\n<p><%= URL %>?confirmation=<%= CODE %></p>\\n\\n<p>Thanks.</p>"}}}	object	\N	\N
27	plugin_users-permissions_advanced	{"unique_email":true,"allow_register":true,"email_confirmation":false,"email_reset_password":null,"email_confirmation_redirection":null,"default_role":"authenticated"}	object	\N	\N
43	plugin_content_manager_configuration_components::seo.seo	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"metaTitle","defaultSortBy":"metaTitle","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":false,"sortable":false}},"metaTitle":{"edit":{"label":"metaTitle","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"metaTitle","searchable":true,"sortable":true}},"metaDescription":{"edit":{"label":"metaDescription","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"metaDescription","searchable":true,"sortable":true}},"canonicalURL":{"edit":{"label":"canonicalURL","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"canonicalURL","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","metaTitle","metaDescription","canonicalURL"],"edit":[[{"name":"metaTitle","size":6},{"name":"metaDescription","size":6}],[{"name":"canonicalURL","size":6}]]},"uid":"seo.seo","isComponent":true}	object	\N	\N
14	plugin_content_manager_configuration_content_types::plugin::review-workflows.workflow	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"stages":{"edit":{"label":"stages","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"stages","searchable":false,"sortable":false}},"stageRequiredToPublish":{"edit":{"label":"stageRequiredToPublish","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"stageRequiredToPublish","searchable":true,"sortable":true}},"contentTypes":{"edit":{"label":"contentTypes","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"contentTypes","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","stages","stageRequiredToPublish"],"edit":[[{"name":"name","size":6},{"name":"stages","size":6}],[{"name":"stageRequiredToPublish","size":6}],[{"name":"contentTypes","size":12}]]},"uid":"plugin::review-workflows.workflow"}	object	\N	\N
15	plugin_content_manager_configuration_content_types::admin::api-token	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"accessKey":{"edit":{"label":"accessKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"accessKey","searchable":true,"sortable":true}},"encryptedKey":{"edit":{"label":"encryptedKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"encryptedKey","searchable":true,"sortable":true}},"lastUsedAt":{"edit":{"label":"lastUsedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastUsedAt","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"lifespan":{"edit":{"label":"lifespan","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lifespan","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","type"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"type","size":6},{"name":"accessKey","size":6}],[{"name":"encryptedKey","size":6},{"name":"lastUsedAt","size":6}],[{"name":"permissions","size":6},{"name":"expiresAt","size":6}],[{"name":"lifespan","size":4}]]},"uid":"admin::api-token"}	object	\N	\N
23	plugin_upload_metrics	{"weeklySchedule":"31 54 14 * * 4","lastWeeklyUpdate":1774536871238}	object	\N	\N
28	core_admin_auth	{"providers":{"autoRegister":false,"defaultRole":null,"ssoLockedRoles":null}}	object	\N	\N
45	plugin_content_manager_configuration_content_types::api::global-seo.global-seo	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"documentId","defaultSortBy":"documentId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Seo":{"edit":{"label":"Seo","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Seo","searchable":false,"sortable":false}},"Slug":{"edit":{"label":"Slug","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Slug","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Seo","Slug"],"edit":[[{"name":"Seo","size":12}],[{"name":"Slug","size":6}]]},"uid":"api::global-seo.global-seo"}	object	\N	\N
17	plugin_content_manager_configuration_content_types::admin::transfer-token	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"name","defaultSortBy":"name","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"name":{"edit":{"label":"name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"name","searchable":true,"sortable":true}},"description":{"edit":{"label":"description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"description","searchable":true,"sortable":true}},"accessKey":{"edit":{"label":"accessKey","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"accessKey","searchable":true,"sortable":true}},"lastUsedAt":{"edit":{"label":"lastUsedAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastUsedAt","searchable":true,"sortable":true}},"permissions":{"edit":{"label":"permissions","description":"","placeholder":"","visible":true,"editable":true,"mainField":"action"},"list":{"label":"permissions","searchable":false,"sortable":false}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"lifespan":{"edit":{"label":"lifespan","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lifespan","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","name","description","accessKey"],"edit":[[{"name":"name","size":6},{"name":"description","size":6}],[{"name":"accessKey","size":6},{"name":"lastUsedAt","size":6}],[{"name":"permissions","size":6},{"name":"expiresAt","size":6}],[{"name":"lifespan","size":4}]]},"uid":"admin::transfer-token"}	object	\N	\N
18	plugin_content_manager_configuration_content_types::admin::transfer-token-permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"token":{"edit":{"label":"token","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"token","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","token","createdAt"],"edit":[[{"name":"action","size":6},{"name":"token","size":6}]]},"uid":"admin::transfer-token-permission"}	object	\N	\N
19	plugin_content_manager_configuration_content_types::admin::permission	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"action","defaultSortBy":"action","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"action":{"edit":{"label":"action","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"action","searchable":true,"sortable":true}},"actionParameters":{"edit":{"label":"actionParameters","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"actionParameters","searchable":false,"sortable":false}},"subject":{"edit":{"label":"subject","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"subject","searchable":true,"sortable":true}},"properties":{"edit":{"label":"properties","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"properties","searchable":false,"sortable":false}},"conditions":{"edit":{"label":"conditions","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"conditions","searchable":false,"sortable":false}},"role":{"edit":{"label":"role","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"role","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","action","subject","role"],"edit":[[{"name":"action","size":6}],[{"name":"actionParameters","size":12}],[{"name":"subject","size":6}],[{"name":"properties","size":12}],[{"name":"conditions","size":12}],[{"name":"role","size":6}]]},"uid":"admin::permission"}	object	\N	\N
36	plugin_content_manager_configuration_content_types::api::service.service	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Service_Title","defaultSortBy":"Service_Order","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Service_Title":{"edit":{"label":"Service_Title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Service_Title","searchable":true,"sortable":true}},"Service_Short_Teaser":{"edit":{"label":"Service_Short_Teaser","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Service_Short_Teaser","searchable":true,"sortable":true}},"Service_Description":{"edit":{"label":"Service_Description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Service_Description","searchable":false,"sortable":false}},"Service_Picture":{"edit":{"label":"Service_Picture","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Service_Picture","searchable":false,"sortable":false}},"Service_Slug":{"edit":{"label":"Service_Slug","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Service_Slug","searchable":true,"sortable":true}},"Service_Order":{"edit":{"label":"Service_Order","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Service_Order","searchable":true,"sortable":true}},"instructor":{"edit":{"label":"instructor","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Team_Name"},"list":{"label":"instructor","searchable":false,"sortable":false}},"Seo":{"edit":{"label":"Seo","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Seo","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Service_Title","Service_Short_Teaser","Service_Picture","Service_Order"],"edit":[[{"name":"Service_Title","size":6},{"name":"Service_Short_Teaser","size":6}],[{"name":"Service_Description","size":12}],[{"name":"Service_Picture","size":6},{"name":"Service_Slug","size":6}],[{"name":"Service_Order","size":4},{"name":"instructor","size":6}],[{"name":"Seo","size":12}]]},"uid":"api::service.service"}	object	\N	\N
34	plugin_content_manager_configuration_content_types::api::homepage.homepage	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"hero_title","defaultSortBy":"hero_title","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"hero_title":{"edit":{"label":"hero_title","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"hero_title","searchable":true,"sortable":true}},"hero_subtitle":{"edit":{"label":"hero_subtitle","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"hero_subtitle","searchable":true,"sortable":true}},"hero_image":{"edit":{"label":"hero_image","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"hero_image","searchable":false,"sortable":false}},"section_about_headline":{"edit":{"label":"section_about_headline","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"section_about_headline","searchable":true,"sortable":true}},"section_about_text":{"edit":{"label":"section_about_text","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"section_about_text","searchable":false,"sortable":false}},"Seo":{"edit":{"label":"Seo","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Seo","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","hero_title","hero_subtitle","hero_image"],"edit":[[{"name":"hero_title","size":6},{"name":"hero_subtitle","size":6}],[{"name":"hero_image","size":6}],[{"name":"section_about_text","size":12}],[{"name":"section_about_headline","size":6}],[{"name":"Seo","size":12}]]},"uid":"api::homepage.homepage"}	object	\N	\N
37	plugin_content_manager_configuration_content_types::api::team.team	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Team_Name","defaultSortBy":"Team_Order","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Team_Name":{"edit":{"label":"Team_Name","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Team_Name","searchable":true,"sortable":true}},"Team_Description":{"edit":{"label":"Team_Description","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Team_Description","searchable":false,"sortable":false}},"Team_Picture":{"edit":{"label":"Team_Picture","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Team_Picture","searchable":false,"sortable":false}},"Team_Order":{"edit":{"label":"Team_Order","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Team_Order","searchable":true,"sortable":true}},"Team_Telefon":{"edit":{"label":"Team_Telefon","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Team_Telefon","searchable":true,"sortable":true}},"Team_Email":{"edit":{"label":"Team_Email","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Team_Email","searchable":true,"sortable":true}},"Team_Website":{"edit":{"label":"Team_Website","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Team_Website","searchable":true,"sortable":true}},"services":{"edit":{"label":"services","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Service_Title"},"list":{"label":"services","searchable":false,"sortable":false}},"Seo":{"edit":{"label":"Seo","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Seo","searchable":false,"sortable":false}},"Team_Slug":{"edit":{"label":"Team_Slug","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Team_Slug","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Team_Name","Team_Picture","Team_Order"],"edit":[[{"name":"Team_Name","size":6}],[{"name":"Team_Description","size":12}],[{"name":"Team_Picture","size":6},{"name":"Team_Order","size":4}],[{"name":"Team_Telefon","size":6},{"name":"Team_Email","size":6}],[{"name":"Team_Website","size":6},{"name":"services","size":6}],[{"name":"Seo","size":12}],[{"name":"Team_Slug","size":6}]]},"uid":"api::team.team"}	object	\N	\N
38	plugin_content_manager_configuration_content_types::api::contact.contact	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"Contact_Person","defaultSortBy":"Contact_Person","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Contact_Person":{"edit":{"label":"Contact_Person","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Contact_Person","searchable":true,"sortable":true}},"Adress_Line":{"edit":{"label":"Adress_Line","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Adress_Line","searchable":true,"sortable":true}},"Phone_Number":{"edit":{"label":"Phone_Number","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Phone_Number","searchable":true,"sortable":true}},"Email_Address":{"edit":{"label":"Email_Address","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Email_Address","searchable":true,"sortable":true}},"Directions_Text":{"edit":{"label":"Directions_Text","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Directions_Text","searchable":false,"sortable":false}},"Maps_Link":{"edit":{"label":"Maps_Link","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Maps_Link","searchable":true,"sortable":true}},"Seo":{"edit":{"label":"Seo","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Seo","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Contact_Person","Adress_Line","Phone_Number"],"edit":[[{"name":"Contact_Person","size":6},{"name":"Adress_Line","size":6}],[{"name":"Phone_Number","size":6},{"name":"Email_Address","size":6}],[{"name":"Directions_Text","size":12}],[{"name":"Maps_Link","size":6}],[{"name":"Seo","size":12}]]},"uid":"api::contact.contact"}	object	\N	\N
39	plugin_content_manager_configuration_content_types::api::imprint.imprint	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"documentId","defaultSortBy":"documentId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Content":{"edit":{"label":"Content","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Content","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","createdAt","updatedAt","createdBy"],"edit":[[{"name":"Content","size":12}]]},"uid":"api::imprint.imprint"}	object	\N	\N
40	plugin_content_manager_configuration_content_types::api::privacy.privacy	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"documentId","defaultSortBy":"documentId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Content":{"edit":{"label":"Content","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Content","searchable":false,"sortable":false}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","createdAt","updatedAt","createdBy"],"edit":[[{"name":"Content","size":12}]]},"uid":"api::privacy.privacy"}	object	\N	\N
41	plugin_content_manager_configuration_content_types::api::schedule-entry.schedule-entry	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":50,"mainField":"documentId","defaultSortBy":"Day","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"Day":{"edit":{"label":"Day","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Day","searchable":true,"sortable":true}},"Time_Start":{"edit":{"label":"Time_Start","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Time_Start","searchable":true,"sortable":true}},"Time_End":{"edit":{"label":"Time_End","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Time_End","searchable":true,"sortable":true}},"Service":{"edit":{"label":"Service","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Service_Title"},"list":{"label":"Service","searchable":true,"sortable":true}},"Audience":{"edit":{"label":"Audience","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"Audience","searchable":true,"sortable":true}},"Teacher":{"edit":{"label":"Teacher","description":"","placeholder":"","visible":true,"editable":true,"mainField":"Team_Name"},"list":{"label":"Teacher","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","Day","Time_Start","Time_End","Teacher"],"edit":[[{"name":"Day","size":6},{"name":"Time_Start","size":4}],[{"name":"Time_End","size":4},{"name":"Service","size":6}],[{"name":"Teacher","size":6},{"name":"Audience","size":6}]]},"uid":"api::schedule-entry.schedule-entry"}	object	\N	\N
11	plugin_content_manager_configuration_content_types::admin::user	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"firstname","defaultSortBy":"firstname","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"firstname":{"edit":{"label":"firstname","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"firstname","searchable":true,"sortable":true}},"lastname":{"edit":{"label":"lastname","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"lastname","searchable":true,"sortable":true}},"username":{"edit":{"label":"username","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"username","searchable":true,"sortable":true}},"email":{"edit":{"label":"email","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"email","searchable":true,"sortable":true}},"password":{"edit":{"label":"password","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"password","searchable":true,"sortable":true}},"resetPasswordToken":{"edit":{"label":"resetPasswordToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"resetPasswordToken","searchable":true,"sortable":true}},"registrationToken":{"edit":{"label":"registrationToken","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"registrationToken","searchable":true,"sortable":true}},"isActive":{"edit":{"label":"isActive","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"isActive","searchable":true,"sortable":true}},"roles":{"edit":{"label":"roles","description":"","placeholder":"","visible":true,"editable":true,"mainField":"name"},"list":{"label":"roles","searchable":false,"sortable":false}},"blocked":{"edit":{"label":"blocked","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"blocked","searchable":true,"sortable":true}},"preferedLanguage":{"edit":{"label":"preferedLanguage","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"preferedLanguage","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","firstname","lastname","username"],"edit":[[{"name":"firstname","size":6},{"name":"lastname","size":6}],[{"name":"username","size":6},{"name":"email","size":6}],[{"name":"password","size":6},{"name":"isActive","size":4}],[{"name":"roles","size":6},{"name":"blocked","size":4}],[{"name":"preferedLanguage","size":6}]]},"uid":"admin::user"}	object	\N	\N
20	plugin_content_manager_configuration_content_types::admin::session	{"settings":{"bulkable":true,"filterable":true,"searchable":true,"pageSize":10,"mainField":"userId","defaultSortBy":"userId","defaultSortOrder":"ASC"},"metadatas":{"id":{"edit":{},"list":{"label":"id","searchable":true,"sortable":true}},"userId":{"edit":{"label":"userId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"userId","searchable":true,"sortable":true}},"sessionId":{"edit":{"label":"sessionId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"sessionId","searchable":true,"sortable":true}},"childId":{"edit":{"label":"childId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"childId","searchable":true,"sortable":true}},"deviceId":{"edit":{"label":"deviceId","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"deviceId","searchable":true,"sortable":true}},"origin":{"edit":{"label":"origin","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"origin","searchable":true,"sortable":true}},"expiresAt":{"edit":{"label":"expiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"expiresAt","searchable":true,"sortable":true}},"absoluteExpiresAt":{"edit":{"label":"absoluteExpiresAt","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"absoluteExpiresAt","searchable":true,"sortable":true}},"status":{"edit":{"label":"status","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"status","searchable":true,"sortable":true}},"type":{"edit":{"label":"type","description":"","placeholder":"","visible":true,"editable":true},"list":{"label":"type","searchable":true,"sortable":true}},"createdAt":{"edit":{"label":"createdAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"createdAt","searchable":true,"sortable":true}},"updatedAt":{"edit":{"label":"updatedAt","description":"","placeholder":"","visible":false,"editable":true},"list":{"label":"updatedAt","searchable":true,"sortable":true}},"createdBy":{"edit":{"label":"createdBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"createdBy","searchable":true,"sortable":true}},"updatedBy":{"edit":{"label":"updatedBy","description":"","placeholder":"","visible":false,"editable":true,"mainField":"firstname"},"list":{"label":"updatedBy","searchable":true,"sortable":true}},"documentId":{"edit":{},"list":{"label":"documentId","searchable":true,"sortable":true}}},"layouts":{"list":["id","userId","sessionId","childId"],"edit":[[{"name":"userId","size":6},{"name":"sessionId","size":6}],[{"name":"childId","size":6},{"name":"deviceId","size":6}],[{"name":"origin","size":6},{"name":"expiresAt","size":6}],[{"name":"absoluteExpiresAt","size":6},{"name":"status","size":6}],[{"name":"type","size":6}]]},"uid":"admin::session"}	object	\N	\N
25	plugin_users-permissions_grant	{"email":{"icon":"envelope","enabled":true},"discord":{"icon":"discord","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/discord/callback","scope":["identify","email"]},"facebook":{"icon":"facebook-square","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/facebook/callback","scope":["email"]},"google":{"icon":"google","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/google/callback","scope":["email"]},"github":{"icon":"github","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/github/callback","scope":["user","user:email"]},"microsoft":{"icon":"windows","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/microsoft/callback","scope":["user.read"]},"twitter":{"icon":"twitter","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/twitter/callback"},"instagram":{"icon":"instagram","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/instagram/callback","scope":["user_profile"]},"vk":{"icon":"vk","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/vk/callback","scope":["email"]},"twitch":{"icon":"twitch","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/twitch/callback","scope":["user:read:email"]},"linkedin":{"icon":"linkedin","enabled":false,"key":"","secret":"","callbackUrl":"api/auth/linkedin/callback","scope":["r_liteprofile","r_emailaddress"]},"cognito":{"icon":"aws","enabled":false,"key":"","secret":"","subdomain":"my.subdomain.com","callback":"api/auth/cognito/callback","scope":["email","openid","profile"]},"reddit":{"icon":"reddit","enabled":false,"key":"","secret":"","callback":"api/auth/reddit/callback","scope":["identity"]},"auth0":{"icon":"","enabled":false,"key":"","secret":"","subdomain":"my-tenant.eu","callback":"api/auth/auth0/callback","scope":["openid","email","profile"]},"cas":{"icon":"book","enabled":false,"key":"","secret":"","callback":"api/auth/cas/callback","scope":["openid email"],"subdomain":"my.subdomain.com/cas"},"patreon":{"icon":"","enabled":false,"key":"","secret":"","callback":"api/auth/patreon/callback","scope":["identity","identity[email]"]},"keycloak":{"icon":"","enabled":false,"key":"","secret":"","subdomain":"myKeycloakProvider.com/realms/myrealm","callback":"api/auth/keycloak/callback","scope":["openid","email","profile"]}}	object	\N	\N
\.


--
-- Data for Name: strapi_database_schema; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_database_schema (id, schema, "time", hash) FROM stdin;
34	{"tables":[{"name":"files","indexes":[{"name":"upload_files_folder_path_index","columns":["folder_path"],"type":null},{"name":"upload_files_created_at_index","columns":["created_at"],"type":null},{"name":"upload_files_updated_at_index","columns":["updated_at"],"type":null},{"name":"upload_files_name_index","columns":["name"],"type":null},{"name":"upload_files_size_index","columns":["size"],"type":null},{"name":"upload_files_ext_index","columns":["ext"],"type":null},{"name":"files_documents_idx","columns":["document_id","locale","published_at"]},{"name":"files_created_by_id_fk","columns":["created_by_id"]},{"name":"files_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"files_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"files_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"alternative_text","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"caption","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"focal_point","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"width","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"height","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"formats","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"hash","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"ext","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"mime","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"size","type":"decimal","args":[10,2],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"preview_url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider_metadata","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"folder_path","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"upload_folders","indexes":[{"name":"upload_folders_path_id_index","columns":["path_id"],"type":"unique"},{"name":"upload_folders_path_index","columns":["path"],"type":"unique"},{"name":"upload_folders_documents_idx","columns":["document_id","locale","published_at"]},{"name":"upload_folders_created_by_id_fk","columns":["created_by_id"]},{"name":"upload_folders_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"upload_folders_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"upload_folders_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"path_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"path","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"i18n_locale","indexes":[{"name":"i18n_locale_documents_idx","columns":["document_id","locale","published_at"]},{"name":"i18n_locale_created_by_id_fk","columns":["created_by_id"]},{"name":"i18n_locale_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"i18n_locale_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"i18n_locale_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"code","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_releases","indexes":[{"name":"strapi_releases_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_releases_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_releases_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_releases_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_releases_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"released_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"scheduled_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"timezone","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_release_actions","indexes":[{"name":"strapi_release_actions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_release_actions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_release_actions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_release_actions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_release_actions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"entry_document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"is_entry_valid","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows","indexes":[{"name":"strapi_workflows_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_workflows_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_workflows_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_workflows_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_workflows_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content_types","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_workflows_stages","indexes":[{"name":"strapi_workflows_stages_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_workflows_stages_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_workflows_stages_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_workflows_stages_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_workflows_stages_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"color","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_permissions","indexes":[{"name":"up_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"up_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_roles","indexes":[{"name":"up_roles_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_roles_created_by_id_fk","columns":["created_by_id"]},{"name":"up_roles_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_roles_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_roles_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"up_users","indexes":[{"name":"up_users_documents_idx","columns":["document_id","locale","published_at"]},{"name":"up_users_created_by_id_fk","columns":["created_by_id"]},{"name":"up_users_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"up_users_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"up_users_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"username","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"provider","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"password","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"reset_password_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"confirmation_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"confirmed","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"blocked","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"contacts_cmps","indexes":[{"name":"contacts_field_idx","columns":["field"]},{"name":"contacts_component_type_idx","columns":["component_type"]},{"name":"contacts_entity_fk","columns":["entity_id"]},{"name":"contacts_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"contacts_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"contacts","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"contacts","indexes":[{"name":"contacts_documents_idx","columns":["document_id","locale","published_at"]},{"name":"contacts_created_by_id_fk","columns":["created_by_id"]},{"name":"contacts_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"contacts_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"contacts_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"contact_person","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"adress_line","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"phone_number","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"email_address","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"directions_text","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"maps_link","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"global_seos_cmps","indexes":[{"name":"global_seos_field_idx","columns":["field"]},{"name":"global_seos_component_type_idx","columns":["component_type"]},{"name":"global_seos_entity_fk","columns":["entity_id"]},{"name":"global_seos_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"global_seos_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"global_seos","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"global_seos","indexes":[{"name":"global_seos_documents_idx","columns":["document_id","locale","published_at"]},{"name":"global_seos_created_by_id_fk","columns":["created_by_id"]},{"name":"global_seos_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"global_seos_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"global_seos_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"slug","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"homepages_cmps","indexes":[{"name":"homepages_field_idx","columns":["field"]},{"name":"homepages_component_type_idx","columns":["component_type"]},{"name":"homepages_entity_fk","columns":["entity_id"]},{"name":"homepages_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"homepages_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"homepages","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"homepages","indexes":[{"name":"homepages_documents_idx","columns":["document_id","locale","published_at"]},{"name":"homepages_created_by_id_fk","columns":["created_by_id"]},{"name":"homepages_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"homepages_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"homepages_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"hero_title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"hero_subtitle","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"section_about_headline","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"section_about_text","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"imprints","indexes":[{"name":"imprints_documents_idx","columns":["document_id","locale","published_at"]},{"name":"imprints_created_by_id_fk","columns":["created_by_id"]},{"name":"imprints_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"imprints_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"imprints_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"privacies","indexes":[{"name":"privacies_documents_idx","columns":["document_id","locale","published_at"]},{"name":"privacies_created_by_id_fk","columns":["created_by_id"]},{"name":"privacies_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"privacies_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"privacies_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"content","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"schedule_entries","indexes":[{"name":"schedule_entries_documents_idx","columns":["document_id","locale","published_at"]},{"name":"schedule_entries_created_by_id_fk","columns":["created_by_id"]},{"name":"schedule_entries_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"schedule_entries_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"schedule_entries_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"day","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"time_start","type":"time","args":[{"precision":3}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"time_end","type":"time","args":[{"precision":3}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"audience","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"services_cmps","indexes":[{"name":"services_field_idx","columns":["field"]},{"name":"services_component_type_idx","columns":["component_type"]},{"name":"services_entity_fk","columns":["entity_id"]},{"name":"services_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"services_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"services","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"services","indexes":[{"name":"services_documents_idx","columns":["document_id","locale","published_at"]},{"name":"services_created_by_id_fk","columns":["created_by_id"]},{"name":"services_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"services_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"services_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"service_title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"service_short_teaser","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"service_description","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"service_slug","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"service_order","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"teams_cmps","indexes":[{"name":"teams_field_idx","columns":["field"]},{"name":"teams_component_type_idx","columns":["component_type"]},{"name":"teams_entity_fk","columns":["entity_id"]},{"name":"teams_uq","columns":["entity_id","cmp_id","field","component_type"],"type":"unique"}],"foreignKeys":[{"name":"teams_entity_fk","columns":["entity_id"],"referencedColumns":["id"],"referencedTable":"teams","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"entity_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"cmp_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"component_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"teams","indexes":[{"name":"teams_documents_idx","columns":["document_id","locale","published_at"]},{"name":"teams_created_by_id_fk","columns":["created_by_id"]},{"name":"teams_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"teams_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"teams_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"team_name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"team_description","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"team_order","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"team_telefon","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"team_email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"team_website","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"team_slug","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_permissions","indexes":[{"name":"admin_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action_parameters","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"subject","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"properties","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"conditions","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_users","indexes":[{"name":"admin_users_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_users_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_users_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_users_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_users_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"firstname","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lastname","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"username","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"email","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"password","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"reset_password_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"registration_token","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"is_active","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"blocked","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"prefered_language","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"admin_roles","indexes":[{"name":"admin_roles_documents_idx","columns":["document_id","locale","published_at"]},{"name":"admin_roles_created_by_id_fk","columns":["created_by_id"]},{"name":"admin_roles_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"admin_roles_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"admin_roles_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"code","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_api_tokens","indexes":[{"name":"strapi_api_tokens_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_api_tokens_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_api_tokens_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_api_tokens_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_api_tokens_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"access_key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"encrypted_key","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_used_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lifespan","type":"bigInteger","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_api_token_permissions","indexes":[{"name":"strapi_api_token_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_api_token_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_api_token_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_api_token_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_api_token_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_transfer_tokens","indexes":[{"name":"strapi_transfer_tokens_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_transfer_tokens_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_transfer_tokens_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_transfer_tokens_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_transfer_tokens_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"access_key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"last_used_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"lifespan","type":"bigInteger","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_transfer_token_permissions","indexes":[{"name":"strapi_transfer_token_permissions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_transfer_token_permissions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_transfer_token_permissions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_transfer_token_permissions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_transfer_token_permissions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"action","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_sessions","indexes":[{"name":"strapi_sessions_documents_idx","columns":["document_id","locale","published_at"]},{"name":"strapi_sessions_created_by_id_fk","columns":["created_by_id"]},{"name":"strapi_sessions_updated_by_id_fk","columns":["updated_by_id"]}],"foreignKeys":[{"name":"strapi_sessions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"},{"name":"strapi_sessions_updated_by_id_fk","columns":["updated_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"user_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"session_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"child_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"device_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"origin","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"absolute_expires_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"published_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"updated_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"components_seo_seos","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"meta_title","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"meta_description","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"canonical_url","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_core_store_settings","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"key","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"value","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"environment","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"tag","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_webhooks","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"name","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"url","type":"text","args":["longtext"],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"headers","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"events","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"enabled","type":"boolean","args":[],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_history_versions","indexes":[{"name":"strapi_history_versions_created_by_id_fk","columns":["created_by_id"]}],"foreignKeys":[{"name":"strapi_history_versions_created_by_id_fk","columns":["created_by_id"],"referencedTable":"admin_users","referencedColumns":["id"],"onDelete":"SET NULL"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"related_document_id","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"locale","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"data","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"schema","type":"jsonb","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"created_by_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_ai_metadata_jobs","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"completed_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"strapi_ai_localization_jobs","indexes":[],"foreignKeys":[],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"content_type","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"related_document_id","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"source_locale","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"target_locales","type":"jsonb","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"status","type":"string","args":[],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"created_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"updated_at","type":"datetime","args":[{"useTz":false,"precision":6}],"defaultTo":null,"notNullable":false,"unsigned":false}]},{"name":"files_related_mph","indexes":[{"name":"files_related_mph_fk","columns":["file_id"]},{"name":"files_related_mph_oidx","columns":["order"]},{"name":"files_related_mph_idix","columns":["related_id"]}],"foreignKeys":[{"name":"files_related_mph_fk","columns":["file_id"],"referencedColumns":["id"],"referencedTable":"files","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"file_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"related_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"related_type","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"field","type":"string","args":[],"defaultTo":null,"notNullable":false,"unsigned":false},{"name":"order","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"files_folder_lnk","indexes":[{"name":"files_folder_lnk_fk","columns":["file_id"]},{"name":"files_folder_lnk_ifk","columns":["folder_id"]},{"name":"files_folder_lnk_uq","columns":["file_id","folder_id"],"type":"unique"},{"name":"files_folder_lnk_oifk","columns":["file_ord"]}],"foreignKeys":[{"name":"files_folder_lnk_fk","columns":["file_id"],"referencedColumns":["id"],"referencedTable":"files","onDelete":"CASCADE"},{"name":"files_folder_lnk_ifk","columns":["folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"file_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"file_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"upload_folders_parent_lnk","indexes":[{"name":"upload_folders_parent_lnk_fk","columns":["folder_id"]},{"name":"upload_folders_parent_lnk_ifk","columns":["inv_folder_id"]},{"name":"upload_folders_parent_lnk_uq","columns":["folder_id","inv_folder_id"],"type":"unique"},{"name":"upload_folders_parent_lnk_oifk","columns":["folder_ord"]}],"foreignKeys":[{"name":"upload_folders_parent_lnk_fk","columns":["folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"},{"name":"upload_folders_parent_lnk_ifk","columns":["inv_folder_id"],"referencedColumns":["id"],"referencedTable":"upload_folders","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"inv_folder_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"folder_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_release_actions_release_lnk","indexes":[{"name":"strapi_release_actions_release_lnk_fk","columns":["release_action_id"]},{"name":"strapi_release_actions_release_lnk_ifk","columns":["release_id"]},{"name":"strapi_release_actions_release_lnk_uq","columns":["release_action_id","release_id"],"type":"unique"},{"name":"strapi_release_actions_release_lnk_oifk","columns":["release_action_ord"]}],"foreignKeys":[{"name":"strapi_release_actions_release_lnk_fk","columns":["release_action_id"],"referencedColumns":["id"],"referencedTable":"strapi_release_actions","onDelete":"CASCADE"},{"name":"strapi_release_actions_release_lnk_ifk","columns":["release_id"],"referencedColumns":["id"],"referencedTable":"strapi_releases","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"release_action_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"release_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"release_action_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stage_required_to_publish_lnk","indexes":[{"name":"strapi_workflows_stage_required_to_publish_lnk_fk","columns":["workflow_id"]},{"name":"strapi_workflows_stage_required_to_publish_lnk_ifk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stage_required_to_publish_lnk_uq","columns":["workflow_id","workflow_stage_id"],"type":"unique"}],"foreignKeys":[{"name":"strapi_workflows_stage_required_to_publish_lnk_fk","columns":["workflow_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows","onDelete":"CASCADE"},{"name":"strapi_workflows_stage_required_to_publish_lnk_ifk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stages_workflow_lnk","indexes":[{"name":"strapi_workflows_stages_workflow_lnk_fk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stages_workflow_lnk_ifk","columns":["workflow_id"]},{"name":"strapi_workflows_stages_workflow_lnk_uq","columns":["workflow_stage_id","workflow_id"],"type":"unique"},{"name":"strapi_workflows_stages_workflow_lnk_oifk","columns":["workflow_stage_ord"]}],"foreignKeys":[{"name":"strapi_workflows_stages_workflow_lnk_fk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"},{"name":"strapi_workflows_stages_workflow_lnk_ifk","columns":["workflow_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"workflow_stage_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_workflows_stages_permissions_lnk","indexes":[{"name":"strapi_workflows_stages_permissions_lnk_fk","columns":["workflow_stage_id"]},{"name":"strapi_workflows_stages_permissions_lnk_ifk","columns":["permission_id"]},{"name":"strapi_workflows_stages_permissions_lnk_uq","columns":["workflow_stage_id","permission_id"],"type":"unique"},{"name":"strapi_workflows_stages_permissions_lnk_ofk","columns":["permission_ord"]}],"foreignKeys":[{"name":"strapi_workflows_stages_permissions_lnk_fk","columns":["workflow_stage_id"],"referencedColumns":["id"],"referencedTable":"strapi_workflows_stages","onDelete":"CASCADE"},{"name":"strapi_workflows_stages_permissions_lnk_ifk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"admin_permissions","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"workflow_stage_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"up_permissions_role_lnk","indexes":[{"name":"up_permissions_role_lnk_fk","columns":["permission_id"]},{"name":"up_permissions_role_lnk_ifk","columns":["role_id"]},{"name":"up_permissions_role_lnk_uq","columns":["permission_id","role_id"],"type":"unique"},{"name":"up_permissions_role_lnk_oifk","columns":["permission_ord"]}],"foreignKeys":[{"name":"up_permissions_role_lnk_fk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"up_permissions","onDelete":"CASCADE"},{"name":"up_permissions_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"up_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"up_users_role_lnk","indexes":[{"name":"up_users_role_lnk_fk","columns":["user_id"]},{"name":"up_users_role_lnk_ifk","columns":["role_id"]},{"name":"up_users_role_lnk_uq","columns":["user_id","role_id"],"type":"unique"},{"name":"up_users_role_lnk_oifk","columns":["user_ord"]}],"foreignKeys":[{"name":"up_users_role_lnk_fk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"up_users","onDelete":"CASCADE"},{"name":"up_users_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"up_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"schedule_entries_service_lnk","indexes":[{"name":"schedule_entries_service_lnk_fk","columns":["schedule_entry_id"]},{"name":"schedule_entries_service_lnk_ifk","columns":["service_id"]},{"name":"schedule_entries_service_lnk_uq","columns":["schedule_entry_id","service_id"],"type":"unique"}],"foreignKeys":[{"name":"schedule_entries_service_lnk_fk","columns":["schedule_entry_id"],"referencedColumns":["id"],"referencedTable":"schedule_entries","onDelete":"CASCADE"},{"name":"schedule_entries_service_lnk_ifk","columns":["service_id"],"referencedColumns":["id"],"referencedTable":"services","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"schedule_entry_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"service_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"schedule_entries_teacher_lnk","indexes":[{"name":"schedule_entries_teacher_lnk_fk","columns":["schedule_entry_id"]},{"name":"schedule_entries_teacher_lnk_ifk","columns":["team_id"]},{"name":"schedule_entries_teacher_lnk_uq","columns":["schedule_entry_id","team_id"],"type":"unique"}],"foreignKeys":[{"name":"schedule_entries_teacher_lnk_fk","columns":["schedule_entry_id"],"referencedColumns":["id"],"referencedTable":"schedule_entries","onDelete":"CASCADE"},{"name":"schedule_entries_teacher_lnk_ifk","columns":["team_id"],"referencedColumns":["id"],"referencedTable":"teams","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"schedule_entry_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"team_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"services_instructor_lnk","indexes":[{"name":"services_instructor_lnk_fk","columns":["service_id"]},{"name":"services_instructor_lnk_ifk","columns":["team_id"]},{"name":"services_instructor_lnk_uq","columns":["service_id","team_id"],"type":"unique"},{"name":"services_instructor_lnk_ofk","columns":["team_ord"]},{"name":"services_instructor_lnk_oifk","columns":["service_ord"]}],"foreignKeys":[{"name":"services_instructor_lnk_fk","columns":["service_id"],"referencedColumns":["id"],"referencedTable":"services","onDelete":"CASCADE"},{"name":"services_instructor_lnk_ifk","columns":["team_id"],"referencedColumns":["id"],"referencedTable":"teams","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"service_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"team_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"team_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"service_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"admin_permissions_role_lnk","indexes":[{"name":"admin_permissions_role_lnk_fk","columns":["permission_id"]},{"name":"admin_permissions_role_lnk_ifk","columns":["role_id"]},{"name":"admin_permissions_role_lnk_uq","columns":["permission_id","role_id"],"type":"unique"},{"name":"admin_permissions_role_lnk_oifk","columns":["permission_ord"]}],"foreignKeys":[{"name":"admin_permissions_role_lnk_fk","columns":["permission_id"],"referencedColumns":["id"],"referencedTable":"admin_permissions","onDelete":"CASCADE"},{"name":"admin_permissions_role_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"admin_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"admin_users_roles_lnk","indexes":[{"name":"admin_users_roles_lnk_fk","columns":["user_id"]},{"name":"admin_users_roles_lnk_ifk","columns":["role_id"]},{"name":"admin_users_roles_lnk_uq","columns":["user_id","role_id"],"type":"unique"},{"name":"admin_users_roles_lnk_ofk","columns":["role_ord"]},{"name":"admin_users_roles_lnk_oifk","columns":["user_ord"]}],"foreignKeys":[{"name":"admin_users_roles_lnk_fk","columns":["user_id"],"referencedColumns":["id"],"referencedTable":"admin_users","onDelete":"CASCADE"},{"name":"admin_users_roles_lnk_ifk","columns":["role_id"],"referencedColumns":["id"],"referencedTable":"admin_roles","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"user_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"role_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"user_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_api_token_permissions_token_lnk","indexes":[{"name":"strapi_api_token_permissions_token_lnk_fk","columns":["api_token_permission_id"]},{"name":"strapi_api_token_permissions_token_lnk_ifk","columns":["api_token_id"]},{"name":"strapi_api_token_permissions_token_lnk_uq","columns":["api_token_permission_id","api_token_id"],"type":"unique"},{"name":"strapi_api_token_permissions_token_lnk_oifk","columns":["api_token_permission_ord"]}],"foreignKeys":[{"name":"strapi_api_token_permissions_token_lnk_fk","columns":["api_token_permission_id"],"referencedColumns":["id"],"referencedTable":"strapi_api_token_permissions","onDelete":"CASCADE"},{"name":"strapi_api_token_permissions_token_lnk_ifk","columns":["api_token_id"],"referencedColumns":["id"],"referencedTable":"strapi_api_tokens","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"api_token_permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"api_token_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"api_token_permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]},{"name":"strapi_transfer_token_permissions_token_lnk","indexes":[{"name":"strapi_transfer_token_permissions_token_lnk_fk","columns":["transfer_token_permission_id"]},{"name":"strapi_transfer_token_permissions_token_lnk_ifk","columns":["transfer_token_id"]},{"name":"strapi_transfer_token_permissions_token_lnk_uq","columns":["transfer_token_permission_id","transfer_token_id"],"type":"unique"},{"name":"strapi_transfer_token_permissions_token_lnk_oifk","columns":["transfer_token_permission_ord"]}],"foreignKeys":[{"name":"strapi_transfer_token_permissions_token_lnk_fk","columns":["transfer_token_permission_id"],"referencedColumns":["id"],"referencedTable":"strapi_transfer_token_permissions","onDelete":"CASCADE"},{"name":"strapi_transfer_token_permissions_token_lnk_ifk","columns":["transfer_token_id"],"referencedColumns":["id"],"referencedTable":"strapi_transfer_tokens","onDelete":"CASCADE"}],"columns":[{"name":"id","type":"increments","args":[{"primary":true,"primaryKey":true}],"defaultTo":null,"notNullable":true,"unsigned":false},{"name":"transfer_token_permission_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"transfer_token_id","type":"integer","args":[],"defaultTo":null,"notNullable":false,"unsigned":true},{"name":"transfer_token_permission_ord","type":"double","args":[],"defaultTo":null,"notNullable":false,"unsigned":true}]}]}	2026-03-11 19:39:18.752	f10312ba8b79f1d3fd8ac85160cdd201cede5d18f6f347b7893b3f0818f93130
\.


--
-- Data for Name: strapi_history_versions; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_history_versions (id, content_type, related_document_id, locale, status, data, schema, created_at, created_by_id) FROM stdin;
\.


--
-- Data for Name: strapi_migrations; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_migrations (id, name, "time") FROM stdin;
\.


--
-- Data for Name: strapi_migrations_internal; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_migrations_internal (id, name, "time") FROM stdin;
1	5.0.0-rename-identifiers-longer-than-max-length	2026-02-05 14:54:08.153
2	5.0.0-02-created-document-id	2026-02-05 14:54:08.36
3	5.0.0-03-created-locale	2026-02-05 14:54:08.547
4	5.0.0-04-created-published-at	2026-02-05 14:54:08.738
5	5.0.0-05-drop-slug-fields-index	2026-02-05 14:54:08.961
6	5.0.0-06-add-document-id-indexes	2026-02-05 14:54:09.153
7	core::5.0.0-discard-drafts	2026-02-05 14:54:09.334
\.


--
-- Data for Name: strapi_release_actions; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_release_actions (id, document_id, type, content_type, entry_document_id, locale, is_entry_valid, created_at, updated_at, published_at, created_by_id, updated_by_id) FROM stdin;
\.


--
-- Data for Name: strapi_release_actions_release_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_release_actions_release_lnk (id, release_action_id, release_id, release_action_ord) FROM stdin;
\.


--
-- Data for Name: strapi_releases; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_releases (id, document_id, name, released_at, scheduled_at, timezone, status, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_sessions; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_sessions (id, document_id, user_id, session_id, child_id, device_id, origin, expires_at, absolute_expires_at, status, type, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
22	dbep7y5lgtb9trjh4d8s0ld1	1	dfe0dd8e54d4d84d3317cab18e7c3857	093dec258898c183c434b9690980d43b	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-02 19:36:33.815	2026-03-10 19:03:09.459	rotated	refresh	2026-02-16 19:36:33.816	2026-02-17 18:04:13.718	2026-02-16 19:36:33.817	\N	\N	\N
23	walk0yomkmuccms9kvmz4ks5	1	093dec258898c183c434b9690980d43b	bd3a444503fde98f118d995a955ace71	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-03 18:04:13.697	2026-03-10 19:03:09.459	rotated	refresh	2026-02-17 18:04:13.698	2026-02-17 18:48:49.279	2026-02-17 18:04:13.699	\N	\N	\N
11	y5fawxjw98wc8segrg0jrvuy	1	b0490d00183dc2e60243d57cceaa958f	30e34a178b1a84fcbf64c7e54271854b	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-02-20 23:00:11.143	2026-03-08 23:00:11.143	rotated	refresh	2026-02-06 23:00:11.143	2026-02-08 00:28:46.09	2026-02-06 23:00:11.145	\N	\N	\N
12	qmi85rtycydvr27v6l54rt5f	1	30e34a178b1a84fcbf64c7e54271854b	3a336a8cc6f6f92b6398264d4fbaaa8c	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-02-22 00:28:46.051	2026-03-08 23:00:11.143	rotated	refresh	2026-02-08 00:28:46.053	2026-02-08 01:12:27.962	2026-02-08 00:28:46.055	\N	\N	\N
15	ig9ei3dcjelbqzytlosoxl1o	1	9cd21fb70d90d2d17bea437bc2ebdb77	\N	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-02-08 17:55:11.932	2026-03-10 15:23:53.023	active	session	2026-02-08 15:55:11.932	2026-02-08 15:55:11.932	2026-02-08 15:55:11.934	\N	\N	\N
14	bjh6gnyn7kl463g10aaoqn45	1	a8d002eea398b0c78f4f827ea3160d51	9cd21fb70d90d2d17bea437bc2ebdb77	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-02-08 17:23:53.023	2026-03-10 15:23:53.023	rotated	session	2026-02-08 15:23:53.023	2026-02-08 15:55:11.965	2026-02-08 15:23:53.028	\N	\N	\N
17	a91miows5qzogtq6d0m0ty8m	1	364855126002d08fc9e0a6f2766bf154	\N	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-02-26 20:09:19.796	2026-03-08 23:00:11.143	active	refresh	2026-02-12 20:09:19.796	2026-02-12 20:09:19.796	2026-02-12 20:09:19.798	\N	\N	\N
13	yh0whhs3yjutmmy0snvzdnwa	1	3a336a8cc6f6f92b6398264d4fbaaa8c	364855126002d08fc9e0a6f2766bf154	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-02-22 01:12:27.928	2026-03-08 23:00:11.143	rotated	refresh	2026-02-08 01:12:27.929	2026-02-12 20:09:19.837	2026-02-08 01:12:27.931	\N	\N	\N
16	qh9owxqxihllgh0h95j998x3	1	81a093815320bdb8762aafd9d46b3745	fbd39d3d19d91769931d1a4c3cfac3bb	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-02-22 19:03:09.459	2026-03-10 19:03:09.459	rotated	refresh	2026-02-08 19:03:09.46	2026-02-16 16:12:58.894	2026-02-08 19:03:09.462	\N	\N	\N
18	uujgwicpr8610rs50mzwpkuh	1	fbd39d3d19d91769931d1a4c3cfac3bb	6173a54a335cfdd30fa32c9bb827d502	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-02 16:12:58.855	2026-03-10 19:03:09.459	rotated	refresh	2026-02-16 16:12:58.856	2026-02-16 16:50:30.7	2026-02-16 16:12:58.857	\N	\N	\N
19	igxj9me7dax4p6v9d721wo49	1	6173a54a335cfdd30fa32c9bb827d502	0ca33787c01f2c5f10b928d5cc1d9b18	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-02 16:50:30.663	2026-03-10 19:03:09.459	rotated	refresh	2026-02-16 16:50:30.663	2026-02-16 17:22:09.861	2026-02-16 16:50:30.665	\N	\N	\N
20	mgsznegfslqlzj9yogu2t3dx	1	0ca33787c01f2c5f10b928d5cc1d9b18	db4a65abf8248e8f1502cc2b557f51b6	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-02 17:22:09.826	2026-03-10 19:03:09.459	rotated	refresh	2026-02-16 17:22:09.827	2026-02-16 17:52:31.27	2026-02-16 17:22:09.83	\N	\N	\N
21	m15n758ibqjjqi4j998y4aja	1	db4a65abf8248e8f1502cc2b557f51b6	dfe0dd8e54d4d84d3317cab18e7c3857	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-02 17:52:31.247	2026-03-10 19:03:09.459	rotated	refresh	2026-02-16 17:52:31.247	2026-02-16 19:36:33.84	2026-02-16 17:52:31.249	\N	\N	\N
24	ds6jr50bp7dm8hfmt85b5ohq	1	bd3a444503fde98f118d995a955ace71	693c8a4b782ca77e38bcf7d9017723ca	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-03 18:48:49.249	2026-03-10 19:03:09.459	rotated	refresh	2026-02-17 18:48:49.25	2026-02-18 16:53:39.609	2026-02-17 18:48:49.251	\N	\N	\N
25	tnjll7onezho617fiq5euz5w	1	693c8a4b782ca77e38bcf7d9017723ca	544a1d66054f68b6aa523ba56ab2deb0	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-04 16:53:39.571	2026-03-10 19:03:09.459	rotated	refresh	2026-02-18 16:53:39.571	2026-02-18 17:25:14.507	2026-02-18 16:53:39.573	\N	\N	\N
26	v6unu2ckkf1la98bnrkmavky	1	544a1d66054f68b6aa523ba56ab2deb0	ae03e990da85ef05c13e654878e06713	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-04 17:25:14.484	2026-03-10 19:03:09.459	rotated	refresh	2026-02-18 17:25:14.484	2026-02-19 15:09:51.064	2026-02-18 17:25:14.487	\N	\N	\N
27	b6os773v4f1led59wq5w7bh1	1	ae03e990da85ef05c13e654878e06713	0b166e823dfcb650ce744ed0db31b3f0	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-05 15:09:50.999	2026-03-10 19:03:09.459	rotated	refresh	2026-02-19 15:09:51.001	2026-02-19 15:43:27.399	2026-02-19 15:09:51.016	\N	\N	\N
28	tqaybq9j6jpnw06my6t0wsu8	1	0b166e823dfcb650ce744ed0db31b3f0	57e5d20018d00cffe97dc4b1c8f9279b	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-05 15:43:27.311	2026-03-10 19:03:09.459	rotated	refresh	2026-02-19 15:43:27.312	2026-02-19 16:26:49.832	2026-02-19 15:43:27.32	\N	\N	\N
29	fg42i7ep2pe6qssmma7evh0k	1	57e5d20018d00cffe97dc4b1c8f9279b	946bd0ae2852f6c366d2b0b7f3e26ca8	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-05 16:26:49.783	2026-03-10 19:03:09.459	rotated	refresh	2026-02-19 16:26:49.784	2026-02-20 16:59:15.513	2026-02-19 16:26:49.792	\N	\N	\N
30	j5pul6dt1ziiu4tqmulolf8s	1	946bd0ae2852f6c366d2b0b7f3e26ca8	57e6e63a9321e6e284323a34bea138ae	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-06 16:59:15.461	2026-03-10 19:03:09.459	rotated	refresh	2026-02-20 16:59:15.462	2026-02-20 17:30:53.256	2026-02-20 16:59:15.463	\N	\N	\N
31	jsnvw3auu3eg58n9pkuhpvag	1	57e6e63a9321e6e284323a34bea138ae	5accc45ef9e81140c40e1b3d5796eebf	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-06 17:30:53.182	2026-03-10 19:03:09.459	rotated	refresh	2026-02-20 17:30:53.184	2026-02-21 13:46:19.529	2026-02-20 17:30:53.188	\N	\N	\N
32	oe60sntzufylrvkgj2ybtdn6	1	5accc45ef9e81140c40e1b3d5796eebf	69693bea2cca19ba2b9810e15288b230	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-07 13:46:19.48	2026-03-10 19:03:09.459	rotated	refresh	2026-02-21 13:46:19.483	2026-02-21 14:39:02.571	2026-02-21 13:46:19.485	\N	\N	\N
33	m2agkni5unkz5rqo3r9kq6ed	1	69693bea2cca19ba2b9810e15288b230	4d6155981779bb49e4d87fd93dee5154	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-07 14:39:02.543	2026-03-10 19:03:09.459	rotated	refresh	2026-02-21 14:39:02.544	2026-02-21 15:10:12.184	2026-02-21 14:39:02.547	\N	\N	\N
34	qtsuno5nuwy82l9mieqg7km5	1	4d6155981779bb49e4d87fd93dee5154	35d38b62fa18160ca4417c79a65e8921	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-07 15:10:12.162	2026-03-10 19:03:09.459	rotated	refresh	2026-02-21 15:10:12.162	2026-02-21 15:49:50.98	2026-02-21 15:10:12.165	\N	\N	\N
35	cw3ckrtdb0pxcs6x8e1lz4c3	1	35d38b62fa18160ca4417c79a65e8921	f77d37af606afa7dfefd267c1ec64c58	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-07 15:49:50.951	2026-03-10 19:03:09.459	rotated	refresh	2026-02-21 15:49:50.952	2026-02-21 16:20:20.886	2026-02-21 15:49:50.958	\N	\N	\N
36	radtrx1zxqs14q9zbry49dha	1	f77d37af606afa7dfefd267c1ec64c58	0c5a352c2137290159eed27ac23eb14a	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-07 16:20:20.868	2026-03-10 19:03:09.459	rotated	refresh	2026-02-21 16:20:20.869	2026-02-21 16:50:23.865	2026-02-21 16:20:20.871	\N	\N	\N
37	oj1rc60rb76iehdn5y8jls5w	1	0c5a352c2137290159eed27ac23eb14a	c1b6424fcdfadf2a08cc4820f54f934b	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-07 16:50:23.838	2026-03-10 19:03:09.459	rotated	refresh	2026-02-21 16:50:23.839	2026-02-21 17:23:20.803	2026-02-21 16:50:23.84	\N	\N	\N
38	q5v4bm3nj7fm4n4y1oxnhs6y	1	c1b6424fcdfadf2a08cc4820f54f934b	2ddf9d305bd3a429899bb2da7aa60952	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-07 17:23:20.784	2026-03-10 19:03:09.459	rotated	refresh	2026-02-21 17:23:20.784	2026-02-22 11:15:02.754	2026-02-21 17:23:20.785	\N	\N	\N
39	cilvnfo0ghic3x2yq2d27ysx	1	2ddf9d305bd3a429899bb2da7aa60952	b8ccac63ccb00877059a110157ac581d	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 11:15:02.719	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 11:15:02.72	2026-02-22 12:12:37.499	2026-02-22 11:15:02.721	\N	\N	\N
40	sf6smlv1j03efq8hoxmspeir	1	b8ccac63ccb00877059a110157ac581d	9473f1a6a0b484a8b8ce31387fd94bed	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 12:12:37.459	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 12:12:37.46	2026-02-22 14:22:08.559	2026-02-22 12:12:37.461	\N	\N	\N
41	d33lrbxdag3ah4w5cwr0jx93	1	9473f1a6a0b484a8b8ce31387fd94bed	3b4d448f29e47d82467b482ab19adb13	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 14:22:08.49	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 14:22:08.492	2026-02-22 14:53:03.703	2026-02-22 14:22:08.496	\N	\N	\N
42	fhorobv0do76lb8qfilsqjsm	1	3b4d448f29e47d82467b482ab19adb13	e42d65c6e34353dc6c9b339409bf3e53	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 14:53:03.679	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 14:53:03.68	2026-02-22 15:24:09.762	2026-02-22 14:53:03.682	\N	\N	\N
44	u2jpn1exeltjwfjomrdeo2lj	1	2f2a171592a7e96b11721b1401fe5747	57be8f71a5e9df79567c81eb5fe14b9e	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 15:56:46.336	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 15:56:46.337	2026-02-22 16:28:13.755	2026-02-22 15:56:46.34	\N	\N	\N
43	vd7thwdcp7et3vidtiq7q89a	1	e42d65c6e34353dc6c9b339409bf3e53	2f2a171592a7e96b11721b1401fe5747	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 15:24:09.738	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 15:24:09.739	2026-02-22 15:56:46.358	2026-02-22 15:24:09.739	\N	\N	\N
45	dbb485zy0x8s5hbdam07rwzg	1	57be8f71a5e9df79567c81eb5fe14b9e	68562c7fbc5ce135bed2c7f71531bf79	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 16:28:13.73	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 16:28:13.73	2026-02-22 17:19:18.915	2026-02-22 16:28:13.732	\N	\N	\N
46	j4gnrajv6o538tbd2ef6cf2e	1	68562c7fbc5ce135bed2c7f71531bf79	7460d4be24f46b7b7d786328eb5d9c21	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 17:19:18.891	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 17:19:18.892	2026-02-22 18:26:01.942	2026-02-22 17:19:18.893	\N	\N	\N
47	gv25ngxhmbbnearcb1tfeflr	1	7460d4be24f46b7b7d786328eb5d9c21	b5f5e453e5aef8c9e97413ccd5e5eb25	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 18:26:01.818	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 18:26:01.818	2026-02-22 18:56:47.391	2026-02-22 18:26:01.819	\N	\N	\N
48	n1d0xe2eliw2xncplpgfv5pd	1	b5f5e453e5aef8c9e97413ccd5e5eb25	44c944ef8b97f0fdceecc21c73821f8f	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-08 18:56:47.371	2026-03-10 19:03:09.459	rotated	refresh	2026-02-22 18:56:47.371	2026-02-23 11:45:26.813	2026-02-22 18:56:47.372	\N	\N	\N
49	ulqe85xhu94ys7skk3lqenhh	1	44c944ef8b97f0fdceecc21c73821f8f	b56a164e31a9b3b5badf12997984b9d6	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-09 11:45:26.771	2026-03-10 19:03:09.459	rotated	refresh	2026-02-23 11:45:26.772	2026-02-23 17:15:58.071	2026-02-23 11:45:26.773	\N	\N	\N
50	k9ukq8nxvjbpovq1xci1xdge	1	b56a164e31a9b3b5badf12997984b9d6	053ea853bf1835c4ce5a6ce879934759	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-09 17:15:57.995	2026-03-10 19:03:09.459	rotated	refresh	2026-02-23 17:15:57.996	2026-02-23 17:47:22.404	2026-02-23 17:15:57.997	\N	\N	\N
52	nlxn42ufvq9h7cr9q6l647xa	1	0680a78745066b1ed3c47f3b3852d0ed	\N	d8183eb8-fc06-4c72-980a-98b48cef9c3b	admin	2026-02-23 21:56:32.766	2026-03-25 19:56:32.766	active	session	2026-02-23 19:56:32.766	2026-02-23 19:56:32.766	2026-02-23 19:56:32.768	\N	\N	\N
51	kqscdtcd2z4w29cdvggv730b	1	053ea853bf1835c4ce5a6ce879934759	97a2d05a2035136af554a977fa425605	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-09 17:47:22.378	2026-03-10 19:03:09.459	rotated	refresh	2026-02-23 17:47:22.379	2026-02-24 10:08:57.621	2026-02-23 17:47:22.383	\N	\N	\N
53	d0laijoiq3i3xtb0ufsd8xiz	1	97a2d05a2035136af554a977fa425605	d450480a54706492210dfaaff97a5068	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-10 10:08:57.593	2026-03-10 19:03:09.459	rotated	refresh	2026-02-24 10:08:57.594	2026-02-24 11:05:13.619	2026-02-24 10:08:57.598	\N	\N	\N
54	zcld5eumtg761c6e9eo1ggf5	1	d450480a54706492210dfaaff97a5068	0bdb60caac34d158ce899cf6401c8c7f	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-10 11:05:13.55	2026-03-10 19:03:09.459	rotated	refresh	2026-02-24 11:05:13.551	2026-02-25 09:28:26.774	2026-02-24 11:05:13.561	\N	\N	\N
55	kwtgz2t4xakddfnp81505nzs	1	0bdb60caac34d158ce899cf6401c8c7f	a152a00e6e7ef70b6bb48c99e96a4cbe	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-11 09:28:26.748	2026-03-10 19:03:09.459	rotated	refresh	2026-02-25 09:28:26.749	2026-02-25 10:00:11.802	2026-02-25 09:28:26.752	\N	\N	\N
56	abs74vf52egpockxqwltq8xo	1	a152a00e6e7ef70b6bb48c99e96a4cbe	7c1bf6fd512f16ae605260d436e0aebe	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-11 10:00:11.775	2026-03-10 19:03:09.459	rotated	refresh	2026-02-25 10:00:11.776	2026-02-25 10:30:12.439	2026-02-25 10:00:11.778	\N	\N	\N
58	wer3007hdts7cx5p2ngmkg25	1	2d0e46d89448b20caed3a1ca05b0883a	f8689be034b795a561bd174e41dead12	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-14 15:54:54.518	2026-03-30 15:54:54.518	rotated	refresh	2026-02-28 15:54:54.518	2026-02-28 16:24:54.731	2026-02-28 15:54:54.519	\N	\N	\N
59	qtf9u5zkr4q0lxr69dqae5fl	1	f8689be034b795a561bd174e41dead12	cd5e4657882b2401e3f25faa9b4c2cf4	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-14 16:24:54.696	2026-03-30 15:54:54.518	rotated	refresh	2026-02-28 16:24:54.697	2026-02-28 16:55:23.536	2026-02-28 16:24:54.699	\N	\N	\N
60	rgn8vrzwbuio2pwbv5g7io9z	1	cd5e4657882b2401e3f25faa9b4c2cf4	f189951e36bc24e03dee4066800c5b6e	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-14 16:55:23.504	2026-03-30 15:54:54.518	rotated	refresh	2026-02-28 16:55:23.505	2026-02-28 17:26:09.817	2026-02-28 16:55:23.507	\N	\N	\N
57	yl29q6954cg36kfv5581yj9w	1	7c1bf6fd512f16ae605260d436e0aebe	3bf0ea427789aa2a0d0045c0b22f8ad4	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-11 10:30:12.411	2026-03-10 19:03:09.459	rotated	refresh	2026-02-25 10:30:12.412	2026-03-01 14:47:03.702	2026-02-25 10:30:12.413	\N	\N	\N
62	kfbgx9bbscwczt5a71slukih	1	3bf0ea427789aa2a0d0045c0b22f8ad4	d412be81cbcc20fa26070a86c6d66ea0	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-15 14:47:03.661	2026-03-10 19:03:09.459	rotated	refresh	2026-03-01 14:47:03.662	2026-03-01 15:17:13.456	2026-03-01 14:47:03.664	\N	\N	\N
64	t7qwpo1czqk4zogzc25qaghc	1	98d861d13c879ae361a136624cb85bdf	\N	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-15 16:08:26.141	2026-03-10 19:03:09.459	active	refresh	2026-03-01 16:08:26.145	2026-03-01 16:08:26.145	2026-03-01 16:08:26.148	\N	\N	\N
63	afzrognlmo7ofewngrui21gh	1	d412be81cbcc20fa26070a86c6d66ea0	98d861d13c879ae361a136624cb85bdf	9556e04f-dd49-466a-89b5-f6f3f281ae28	admin	2026-03-15 15:17:13.418	2026-03-10 19:03:09.459	rotated	refresh	2026-03-01 15:17:13.419	2026-03-01 16:08:26.183	2026-03-01 15:17:13.421	\N	\N	\N
61	ys3b40bxhi6182cu3jvwbv8i	1	f189951e36bc24e03dee4066800c5b6e	69412d40bbd1fe01ff650059de282f25	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-14 17:26:09.787	2026-03-30 15:54:54.518	rotated	refresh	2026-02-28 17:26:09.788	2026-03-04 19:58:09.225	2026-02-28 17:26:09.789	\N	\N	\N
65	auphbg08z5iijp7daa5u3u92	1	69412d40bbd1fe01ff650059de282f25	725ac871a09c0fc1c16cf26c6a140076	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-18 19:58:09.187	2026-03-30 15:54:54.518	rotated	refresh	2026-03-04 19:58:09.187	2026-03-04 20:37:36.684	2026-03-04 19:58:09.189	\N	\N	\N
66	c2mhhejys6anmsvfb7ivcn0i	1	725ac871a09c0fc1c16cf26c6a140076	a51fc4468ff541d77aadfaf2432c13be	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-18 20:37:36.645	2026-03-30 15:54:54.518	rotated	refresh	2026-03-04 20:37:36.647	2026-03-04 21:23:30.889	2026-03-04 20:37:36.649	\N	\N	\N
67	vkdztrwl14f40n7jmcymcoaj	1	a51fc4468ff541d77aadfaf2432c13be	3a13262ab1e8199c66d3607438aed93a	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-18 21:23:30.85	2026-03-30 15:54:54.518	rotated	refresh	2026-03-04 21:23:30.851	2026-03-05 10:20:22.009	2026-03-04 21:23:30.854	\N	\N	\N
68	vdohrwz443ievlap4aen40e3	1	3a13262ab1e8199c66d3607438aed93a	5170508e5b1e12b0561a2825253ac66e	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-19 10:20:21.982	2026-03-30 15:54:54.518	rotated	refresh	2026-03-05 10:20:21.982	2026-03-05 20:30:45.021	2026-03-05 10:20:21.983	\N	\N	\N
70	q6kxjjo9w27dru9zd0jc19cb	1	55d4ea87adb1723f5202983471d86235	\N	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-21 00:29:57.087	2026-03-30 15:54:54.518	active	refresh	2026-03-07 00:29:57.088	2026-03-07 00:29:57.088	2026-03-07 00:29:57.089	\N	\N	\N
69	fh90s3dk2q8yh9mqrpl51pwu	1	5170508e5b1e12b0561a2825253ac66e	55d4ea87adb1723f5202983471d86235	deb4c025-4f99-401c-af5f-50fbd3c4baf6	admin	2026-03-19 20:30:44.997	2026-03-30 15:54:54.518	rotated	refresh	2026-03-05 20:30:44.997	2026-03-07 00:29:57.122	2026-03-05 20:30:44.999	\N	\N	\N
71	dt0q6p221g1knpol46ryqqk1	1	4201ab43eeeaf72570a5b5b6a6860cdd	7549d2f3535c7fc56e10e06205b176ea	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-21 22:00:49.935	2026-04-06 22:00:49.935	rotated	refresh	2026-03-07 22:00:49.935	2026-03-07 22:04:37.602	2026-03-07 22:00:49.939	\N	\N	\N
72	h4wwbssqufy3qkmwp4ujf6j2	1	7549d2f3535c7fc56e10e06205b176ea	a51c291321163f42692dc266b90acf72	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-21 22:04:37.539	2026-04-06 22:00:49.935	rotated	refresh	2026-03-07 22:04:37.54	2026-03-07 22:37:14.58	2026-03-07 22:04:37.548	\N	\N	\N
73	k84qd7lgm6iuqbe98984zafg	1	a51c291321163f42692dc266b90acf72	dfb13679962b5b187e755b062396311a	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-21 22:37:14.528	2026-04-06 22:00:49.935	rotated	refresh	2026-03-07 22:37:14.529	2026-03-07 23:26:12.14	2026-03-07 22:37:14.538	\N	\N	\N
74	rr8ygrzgdxllbzj0g5hy18fy	1	dfb13679962b5b187e755b062396311a	dcfe16f86cde1c73eef7d58808ccfd32	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-21 23:26:12.08	2026-04-06 22:00:49.935	rotated	refresh	2026-03-07 23:26:12.083	2026-03-08 01:08:42.137	2026-03-07 23:26:12.096	\N	\N	\N
77	brrimo1kmsbu0prn04em9cl4	1	2f90e5ee8347fd5974732dd1cfe8c85b	b2f897f14e23f185409b4d218625c77c	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-22 12:28:12.359	2026-04-07 11:57:25.657	rotated	refresh	2026-03-08 12:28:12.366	2026-03-08 12:58:22.228	2026-03-08 12:28:12.379	\N	\N	\N
75	d5vid3k31xs0wvtlpakkkkj5	1	dcfe16f86cde1c73eef7d58808ccfd32	5265b3298cc6998cf142f9eaf65da311	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-22 01:08:42.096	2026-04-06 22:00:49.935	rotated	refresh	2026-03-08 01:08:42.097	2026-03-10 19:47:53.864	2026-03-08 01:08:42.099	\N	\N	\N
76	q5hhjbiw1y5nbhxwxa2l1843	1	1569ae15147a9c674c0448dcb3a1da05	2f90e5ee8347fd5974732dd1cfe8c85b	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-22 11:57:25.657	2026-04-07 11:57:25.657	rotated	refresh	2026-03-08 11:57:25.657	2026-03-08 12:28:12.45	2026-03-08 11:57:25.66	\N	\N	\N
78	zrcefifolotlspey54spm0aa	1	b2f897f14e23f185409b4d218625c77c	c24367ba93fd298ab395b7f445b3b0c2	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-22 12:58:22.185	2026-04-07 11:57:25.657	rotated	refresh	2026-03-08 12:58:22.186	2026-03-08 13:29:04.897	2026-03-08 12:58:22.196	\N	\N	\N
79	arh1ckdjufrbq8dfx9e60dk9	1	c24367ba93fd298ab395b7f445b3b0c2	e17a18170c8723235ebda93fc1151832	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-22 13:29:04.839	2026-04-07 11:57:25.657	rotated	refresh	2026-03-08 13:29:04.842	2026-03-08 14:45:08.073	2026-03-08 13:29:04.854	\N	\N	\N
80	azhieryvp0yc6bykwmiswkvi	1	e17a18170c8723235ebda93fc1151832	d84c2c83d76f0427127fb093c9e7812c	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-22 14:45:08.05	2026-04-07 11:57:25.657	rotated	refresh	2026-03-08 14:45:08.05	2026-03-08 18:03:08.067	2026-03-08 14:45:08.053	\N	\N	\N
82	lke2au0y3k4implngqe4pjp6	1	bcf215ce43a54e62825669ea3a771e90	\N	9ddd37ef-92e3-4760-bd1e-414506f9cdc0	admin	2026-03-09 10:49:23.197	2026-04-08 08:49:23.197	active	session	2026-03-09 08:49:23.197	2026-03-09 08:49:23.197	2026-03-09 08:49:23.204	\N	\N	\N
83	dj6febugsjdvgby3ccce8uuw	1	5265b3298cc6998cf142f9eaf65da311	6702222c5018b5695872e3eac6e6df64	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-24 19:47:53.84	2026-04-06 22:00:49.935	rotated	refresh	2026-03-10 19:47:53.841	2026-03-10 20:17:55.792	2026-03-10 19:47:53.844	\N	\N	\N
84	y2a6q6b331dz8401m9q4b7gm	1	6702222c5018b5695872e3eac6e6df64	361e3d7de07bd44693fde2bd9845aae1	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-24 20:17:55.77	2026-04-06 22:00:49.935	rotated	refresh	2026-03-10 20:17:55.77	2026-03-10 20:48:12.055	2026-03-10 20:17:55.773	\N	\N	\N
85	u84zlrr1rfafklh190teufmc	1	361e3d7de07bd44693fde2bd9845aae1	ff703d25f6e3aa5f98f2012a6d749112	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-24 20:48:12.028	2026-04-06 22:00:49.935	rotated	refresh	2026-03-10 20:48:12.029	2026-03-10 21:26:57.117	2026-03-10 20:48:12.031	\N	\N	\N
86	ua8woyutae18s4sp3glfzaiv	1	ff703d25f6e3aa5f98f2012a6d749112	91e4c49a7127f2f9960e34743577feed	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-24 21:26:57.094	2026-04-06 22:00:49.935	rotated	refresh	2026-03-10 21:26:57.094	2026-03-10 22:01:47.728	2026-03-10 21:26:57.096	\N	\N	\N
88	draa6qb2td3uap2a1nbl18mh	1	adf475b52d0e8bfb1e72c18471a3a3a0	\N	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-24 22:32:20.33	2026-04-06 22:00:49.935	active	refresh	2026-03-10 22:32:20.333	2026-03-10 22:32:20.333	2026-03-10 22:32:20.344	\N	\N	\N
87	v34lhjci5mkhtb40yzz6bfkm	1	91e4c49a7127f2f9960e34743577feed	adf475b52d0e8bfb1e72c18471a3a3a0	31942bb2-b3b3-4bc3-8098-0f60344c74c3	admin	2026-03-24 22:01:47.686	2026-04-06 22:00:49.935	rotated	refresh	2026-03-10 22:01:47.687	2026-03-10 22:32:20.401	2026-03-10 22:01:47.69	\N	\N	\N
96	wpnceo3hl8p4bfe6cufy1atf	1	0eb28f081a697804cfd76e1bf3e028a2	ff65daa0a04a7f9b52b5ea91632480c3	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-28 14:31:01.962	2026-04-07 11:57:25.657	rotated	refresh	2026-03-14 14:31:01.963	2026-03-14 15:04:44.618	2026-03-14 14:31:01.972	\N	\N	\N
97	h18p77594lh1jjbyw17o7716	1	ff65daa0a04a7f9b52b5ea91632480c3	e6c8fb15d450776627fe123f806eb942	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-28 15:04:44.578	2026-04-07 11:57:25.657	rotated	refresh	2026-03-14 15:04:44.579	2026-03-14 18:32:17.7	2026-03-14 15:04:44.586	\N	\N	\N
94	fzoxnnbcbe31bn047yhfuhie	1	91dc1766aa4aca18e746c9795877df93	\N	847495d3-6ef8-4f5d-8faa-c187411f6b1d	admin	2026-03-11 22:24:06.579	2026-04-10 20:24:06.579	active	session	2026-03-11 20:24:06.579	2026-03-11 20:24:06.579	2026-03-11 20:24:06.58	\N	\N	\N
95	c1wcua8x89mkr5fxi0bigset	1	40ae8b515829b4d7e0bea77216ac6b8b	\N	916d66ee-c740-4961-993d-519629637cf7	admin	2026-03-11 22:44:26.119	2026-04-10 20:44:26.119	active	session	2026-03-11 20:44:26.119	2026-03-11 20:44:26.119	2026-03-11 20:44:26.122	\N	\N	\N
81	ozm9yn126yhbhfuo44lxcyr1	1	d84c2c83d76f0427127fb093c9e7812c	0eb28f081a697804cfd76e1bf3e028a2	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-22 18:03:08.02	2026-04-07 11:57:25.657	rotated	refresh	2026-03-08 18:03:08.021	2026-03-14 14:31:02.012	2026-03-08 18:03:08.032	\N	\N	\N
99	n61i2beblxn9yotkkck4pzdm	1	877460cfe68e21ce4c520b88bf432f68	3918ebe6784ab45aa4f594802525820b	847495d3-6ef8-4f5d-8faa-c187411f6b1d	admin	2026-03-28 22:56:41.755	2026-04-13 22:56:41.755	rotated	refresh	2026-03-14 22:56:41.756	2026-03-15 10:48:16.874	2026-03-14 22:56:41.761	\N	\N	\N
100	wgiy96v9tf8vwdv15zaj298x	1	3918ebe6784ab45aa4f594802525820b	8df826f770f29d1e85ffc6313e026b3e	847495d3-6ef8-4f5d-8faa-c187411f6b1d	admin	2026-03-29 10:48:16.848	2026-04-13 22:56:41.755	rotated	refresh	2026-03-15 10:48:16.849	2026-03-15 11:19:36.072	2026-03-15 10:48:16.852	\N	\N	\N
98	y9u4geohocvnxogbrr3kahu7	1	e6c8fb15d450776627fe123f806eb942	788e1ed87c27d65283d43ea9eeaba620	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-28 18:32:17.598	2026-04-07 11:57:25.657	rotated	refresh	2026-03-14 18:32:17.599	2026-03-15 11:55:37.828	2026-03-14 18:32:17.61	\N	\N	\N
102	zpj7lqcakehsq597qrlwjuxm	1	788e1ed87c27d65283d43ea9eeaba620	296309f9e80759ccf1a9f8b5054755e9	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-29 11:55:37.787	2026-04-07 11:57:25.657	rotated	refresh	2026-03-15 11:55:37.787	2026-03-15 12:25:42.673	2026-03-15 11:55:37.79	\N	\N	\N
101	cdh68fzu9c20sqf318xlprr3	1	8df826f770f29d1e85ffc6313e026b3e	d150b22702036a0e41ea4f76b5fc29a4	847495d3-6ef8-4f5d-8faa-c187411f6b1d	admin	2026-03-29 11:19:36.026	2026-04-13 22:56:41.755	rotated	refresh	2026-03-15 11:19:36.027	2026-03-15 12:43:08.54	2026-03-15 11:19:36.031	\N	\N	\N
103	kr0n6mdd79pi35xqe5oo066f	1	296309f9e80759ccf1a9f8b5054755e9	dc0426de3e3be105088d4ad16c4ed430	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-29 12:25:42.636	2026-04-07 11:57:25.657	rotated	refresh	2026-03-15 12:25:42.637	2026-03-15 15:36:15.665	2026-03-15 12:25:42.641	\N	\N	\N
105	f9jdvksk6ey1sra6wmg2fauh	1	dc0426de3e3be105088d4ad16c4ed430	243be758de1e7dcb3a40b233767b0236	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-29 15:36:15.634	2026-04-07 11:57:25.657	rotated	refresh	2026-03-15 15:36:15.635	2026-03-15 16:38:46.715	2026-03-15 15:36:15.637	\N	\N	\N
106	oov3lz3lkzf3kk45o16nfdwr	1	243be758de1e7dcb3a40b233767b0236	3bb73a5191526d7b9d1e915904f9ce16	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-29 16:38:46.68	2026-04-07 11:57:25.657	rotated	refresh	2026-03-15 16:38:46.681	2026-03-15 17:09:11.743	2026-03-15 16:38:46.684	\N	\N	\N
107	i3ud7rhenmonu1tmaim52s8n	1	3bb73a5191526d7b9d1e915904f9ce16	e655aaaacbcf1348b5a70da3a0f28350	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-29 17:09:11.711	2026-04-07 11:57:25.657	rotated	refresh	2026-03-15 17:09:11.712	2026-03-15 17:40:29.433	2026-03-15 17:09:11.713	\N	\N	\N
109	g1imn8kv9wyyhljlgilodbj7	1	2fbe5588e46cd63e3d33f702c07c276b	\N	9ddd37ef-92e3-4760-bd1e-414506f9cdc0	admin	2026-03-15 21:03:24.417	2026-04-14 19:03:24.417	active	session	2026-03-15 19:03:24.417	2026-03-15 19:03:24.417	2026-03-15 19:03:24.418	\N	\N	\N
110	dzgwmf1olyvy515n2uf5d88p	1	a35a1e68c0a486538d86e1ed27dbc03d	\N	847495d3-6ef8-4f5d-8faa-c187411f6b1d	admin	2026-03-29 23:00:53.726	2026-04-13 22:56:41.755	active	refresh	2026-03-15 23:00:53.727	2026-03-15 23:00:53.727	2026-03-15 23:00:53.736	\N	\N	\N
104	ypm7brx02csqbmbd2cozfqmg	1	d150b22702036a0e41ea4f76b5fc29a4	a35a1e68c0a486538d86e1ed27dbc03d	847495d3-6ef8-4f5d-8faa-c187411f6b1d	admin	2026-03-29 12:43:08.507	2026-04-13 22:56:41.755	rotated	refresh	2026-03-15 12:43:08.508	2026-03-15 23:00:53.786	2026-03-15 12:43:08.51	\N	\N	\N
108	jpx05tj9cu5omqmiy1ufkxax	1	e655aaaacbcf1348b5a70da3a0f28350	28638754fff44ec82f62b2697f9c8136	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-29 17:40:29.406	2026-04-07 11:57:25.657	rotated	refresh	2026-03-15 17:40:29.407	2026-03-16 08:14:14.008	2026-03-15 17:40:29.409	\N	\N	\N
112	cb782qr8qpmhrxt7l1g4lwte	1	d465320ecb6d56ee97157d670c8b5ec4	\N	486e7320-88f2-491f-97f1-428f12d4270a	admin	2026-03-17 01:46:47.975	2026-04-15 23:46:47.975	active	session	2026-03-16 23:46:47.976	2026-03-16 23:46:47.976	2026-03-16 23:46:47.977	\N	\N	\N
113	iewf7s5x04vxi53jr24teoy1	1	898e8ee7bd2fa1223ca97cd6d3c871d7	1e25927184e8741beb5beeaa722e45d3	486e7320-88f2-491f-97f1-428f12d4270a	admin	2026-03-31 22:40:07.602	2026-04-16 22:40:07.602	rotated	refresh	2026-03-17 22:40:07.602	2026-03-17 23:11:21.729	2026-03-17 22:40:07.603	\N	\N	\N
115	shr7e16bpp6n8kmm71u3neq8	1	2df56ab3b58cd0e4e6f87cd8490c1153	\N	2762c888-6ece-46d8-9404-1b574bf6938d	admin	2026-03-18 21:47:13.703	2026-04-17 19:47:13.703	active	session	2026-03-18 19:47:13.703	2026-03-18 19:47:13.703	2026-03-18 19:47:13.703	\N	\N	\N
114	mvor5kryah0klic2073ruzqh	1	1e25927184e8741beb5beeaa722e45d3	e04edaaabfc94b18218a262e32c174f5	486e7320-88f2-491f-97f1-428f12d4270a	admin	2026-03-31 23:11:21.724	2026-04-16 22:40:07.602	rotated	refresh	2026-03-17 23:11:21.724	2026-03-18 22:48:53.038	2026-03-17 23:11:21.724	\N	\N	\N
116	oifsafm5ml298ccklec9zyp4	1	e04edaaabfc94b18218a262e32c174f5	bacf20c0210a761aa1a1a8694f91f653	486e7320-88f2-491f-97f1-428f12d4270a	admin	2026-04-01 22:48:53.031	2026-04-16 22:40:07.602	rotated	refresh	2026-03-18 22:48:53.031	2026-03-18 23:32:26.755	2026-03-18 22:48:53.032	\N	\N	\N
118	hrk6xdlumis1c4o1k6x2zhvz	1	7bc9ca86559ec9dbf1de4b62843c8a2c	\N	486e7320-88f2-491f-97f1-428f12d4270a	admin	2026-04-03 18:27:31.194	2026-04-16 22:40:07.602	active	refresh	2026-03-20 18:27:31.195	2026-03-20 18:27:31.195	2026-03-20 18:27:31.196	\N	\N	\N
117	rbdah1domm9qr030xyn6jjxs	1	bacf20c0210a761aa1a1a8694f91f653	7bc9ca86559ec9dbf1de4b62843c8a2c	486e7320-88f2-491f-97f1-428f12d4270a	admin	2026-04-01 23:32:26.747	2026-04-16 22:40:07.602	rotated	refresh	2026-03-18 23:32:26.747	2026-03-20 18:27:31.201	2026-03-18 23:32:26.747	\N	\N	\N
119	xiewxpff8tie5i6hrntc9gl9	1	a051b931267048606a2668a059867935	\N	61ae4d34-cdb5-4384-a203-e01fa38ee996	admin	2026-04-03 19:28:45.141	2026-04-19 19:28:45.141	active	refresh	2026-03-20 19:28:45.141	2026-03-20 19:28:45.141	2026-03-20 19:28:45.142	\N	\N	\N
120	a8z0y8t1y6fubiz4mpalt2s3	1	c32ff16135467c781184a867ce4ad576	18484cef874890807c00c6e8ab64da78	6d8ac2da-17da-4888-af5e-a91266a2310c	admin	2026-04-04 09:21:29.201	2026-04-20 09:21:29.201	rotated	refresh	2026-03-21 09:21:29.201	2026-03-21 10:04:20.532	2026-03-21 09:21:29.203	\N	\N	\N
121	zpvexowihwy7n1zjwah77lf9	1	18484cef874890807c00c6e8ab64da78	21d8dd40c97565100c324f90fbe45939	6d8ac2da-17da-4888-af5e-a91266a2310c	admin	2026-04-04 10:04:20.523	2026-04-20 09:21:29.201	rotated	refresh	2026-03-21 10:04:20.523	2026-03-21 14:29:00.893	2026-03-21 10:04:20.525	\N	\N	\N
122	r92xl3m39rgt00qlyba0e2oc	1	21d8dd40c97565100c324f90fbe45939	17b3744fdbf918c50d3f5cd6da2d18e7	6d8ac2da-17da-4888-af5e-a91266a2310c	admin	2026-04-04 14:29:00.884	2026-04-20 09:21:29.201	rotated	refresh	2026-03-21 14:29:00.884	2026-03-21 14:29:01.038	2026-03-21 14:29:00.885	\N	\N	\N
123	j988r6xq537f76phjf8g6kit	1	17b3744fdbf918c50d3f5cd6da2d18e7	2d5cc090b1f4c80633cb54517a3dca6f	6d8ac2da-17da-4888-af5e-a91266a2310c	admin	2026-04-04 14:29:01.033	2026-04-20 09:21:29.201	rotated	refresh	2026-03-21 14:29:01.033	2026-03-21 18:01:59.356	2026-03-21 14:29:01.034	\N	\N	\N
126	bsenqmi18lmstm8ej0m5schq	1	997fe342b710916af4a5d764583dd655	\N	8416a26b-04e3-4465-9b66-1823e406846e	admin	2026-04-05 18:14:45.65	2026-04-21 18:14:45.65	active	refresh	2026-03-22 18:14:45.65	2026-03-22 18:14:45.65	2026-03-22 18:14:45.651	\N	\N	\N
127	j8a9bjr6jh9ske93fzcf6c10	1	9ea387dd442ec3d4c3b77f564cfb4af1	\N	d9fe8ddd-b797-41a3-b1be-2e27f64c6191	admin	2026-04-06 18:25:00.113	2026-04-21 17:06:31.642	active	refresh	2026-03-23 18:25:00.113	2026-03-23 18:25:00.113	2026-03-23 18:25:00.114	\N	\N	\N
125	fhb9d0g4l45kt9t7dlr2qjcj	1	6506af527d991b50d937f08bf52f4dd4	9ea387dd442ec3d4c3b77f564cfb4af1	d9fe8ddd-b797-41a3-b1be-2e27f64c6191	admin	2026-04-05 17:06:31.642	2026-04-21 17:06:31.642	rotated	refresh	2026-03-22 17:06:31.642	2026-03-23 18:25:00.12	2026-03-22 17:06:31.643	\N	\N	\N
124	tisb2x4hl8rk4550x11sg7er	1	2d5cc090b1f4c80633cb54517a3dca6f	fe5cf66c090d9083b2b4ed0b0a6cc641	6d8ac2da-17da-4888-af5e-a91266a2310c	admin	2026-04-04 18:01:59.348	2026-04-20 09:21:29.201	rotated	refresh	2026-03-21 18:01:59.348	2026-03-23 19:19:31.555	2026-03-21 18:01:59.35	\N	\N	\N
128	b2roazp0xoep4gtn8t7cge47	1	fe5cf66c090d9083b2b4ed0b0a6cc641	22a499fb7010f1e2cfac19188b76a48b	6d8ac2da-17da-4888-af5e-a91266a2310c	admin	2026-04-06 19:19:31.549	2026-04-20 09:21:29.201	rotated	refresh	2026-03-23 19:19:31.549	2026-03-23 19:19:31.65	2026-03-23 19:19:31.55	\N	\N	\N
130	tnlgkei88al86605a8vzw345	1	746a308504a1b0ec8ea9dd16e43fb592	\N	6d8ac2da-17da-4888-af5e-a91266a2310c	admin	2026-04-06 20:01:35.908	2026-04-20 09:21:29.201	active	refresh	2026-03-23 20:01:35.909	2026-03-23 20:01:35.909	2026-03-23 20:01:35.91	\N	\N	\N
129	dufndoql5fanazkd1ulf221o	1	22a499fb7010f1e2cfac19188b76a48b	746a308504a1b0ec8ea9dd16e43fb592	6d8ac2da-17da-4888-af5e-a91266a2310c	admin	2026-04-06 19:19:31.598	2026-04-20 09:21:29.201	rotated	refresh	2026-03-23 19:19:31.599	2026-03-23 20:01:35.916	2026-03-23 19:19:31.599	\N	\N	\N
131	n82oobqpe0ae2rw9pkdlpmpq	1	3e2ca7ebce725d8f001b5bddc5d52dea	\N	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-04-07 19:18:15.474	2026-04-07 11:57:25.657	active	refresh	2026-03-24 19:18:15.475	2026-03-24 19:18:15.475	2026-03-24 19:18:15.484	\N	\N	\N
111	ecy5eltre6bha3fbm9aittj9	1	28638754fff44ec82f62b2697f9c8136	3e2ca7ebce725d8f001b5bddc5d52dea	242a3bfe-88f7-437c-b82b-72403d926751	admin	2026-03-30 08:14:13.959	2026-04-07 11:57:25.657	rotated	refresh	2026-03-16 08:14:13.96	2026-03-24 19:18:15.547	2026-03-16 08:14:13.966	\N	\N	\N
132	cocedwimf4r91umv8jisan0v	1	36941a95af18c9992ac17f83a3ae2465	ef2bd6e85a866b6ed5e7358771906870	847495d3-6ef8-4f5d-8faa-c187411f6b1d	admin	2026-04-07 22:59:35.325	2026-04-23 22:59:35.325	rotated	refresh	2026-03-24 22:59:35.325	2026-03-31 16:53:32.171	2026-03-24 22:59:35.334	\N	\N	\N
134	kc2bg74m4glxr6y2yyx853rn	1	a08d4fb09f8ea78a985eb20270dd128c	\N	847495d3-6ef8-4f5d-8faa-c187411f6b1d	admin	2026-04-14 17:51:45.18	2026-04-23 22:59:35.325	active	refresh	2026-03-31 17:51:45.182	2026-03-31 17:51:45.182	2026-03-31 17:51:45.19	\N	\N	\N
133	zpwksv2quczu7f7a8w3osxbv	1	ef2bd6e85a866b6ed5e7358771906870	a08d4fb09f8ea78a985eb20270dd128c	847495d3-6ef8-4f5d-8faa-c187411f6b1d	admin	2026-04-14 16:53:32.142	2026-04-23 22:59:35.325	rotated	refresh	2026-03-31 16:53:32.143	2026-03-31 17:51:45.227	2026-03-31 16:53:32.147	\N	\N	\N
\.


--
-- Data for Name: strapi_transfer_token_permissions; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_transfer_token_permissions (id, document_id, action, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_transfer_token_permissions_token_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_transfer_token_permissions_token_lnk (id, transfer_token_permission_id, transfer_token_id, transfer_token_permission_ord) FROM stdin;
\.


--
-- Data for Name: strapi_transfer_tokens; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_transfer_tokens (id, document_id, name, description, access_key, last_used_at, expires_at, lifespan, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_webhooks; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_webhooks (id, name, url, headers, events, enabled) FROM stdin;
\.


--
-- Data for Name: strapi_workflows; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_workflows (id, document_id, name, content_types, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stage_required_to_publish_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_workflows_stage_required_to_publish_lnk (id, workflow_id, workflow_stage_id) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stages; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_workflows_stages (id, document_id, name, color, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stages_permissions_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_workflows_stages_permissions_lnk (id, workflow_stage_id, permission_id, permission_ord) FROM stdin;
\.


--
-- Data for Name: strapi_workflows_stages_workflow_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.strapi_workflows_stages_workflow_lnk (id, workflow_stage_id, workflow_id, workflow_stage_ord) FROM stdin;
\.


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.teams (id, document_id, team_name, team_description, team_order, created_at, updated_at, published_at, created_by_id, updated_by_id, locale, team_telefon, team_email, team_website, team_slug) FROM stdin;
163	tzkkauge53g71s3ub9l382qv	Melvin Aichlseder	[{"type": "paragraph", "children": [{"text": "Moin, ich bin Melvin (24), ausgebildeter Sport- und Fitnesskaufmann sowie zertifizierter Fitnesstrainer und Übungsleiter. Durch meine jahrelange praktische Erfahrung im Training sowie mein 1,5-jähriges Studium der Physiotherapie verbinde ich fundiertes Wissen über Bewegung, Training und Körpermechanik. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich biete in der BodyBalance Personal Training und Massagen an, mit dem Fokus darauf, Menschen dabei zu helfen, ihre Leistungsfähigkeit zu steigern, Beschwerden vorzubeugen und langfristig gesund und fit zu bleiben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meldet euch gerne über Instagram: Melvin.caspr oder telefonisch: 0173/4790297 ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich auf euch 💪🏼", "type": "text"}]}]	450	2026-03-01 16:14:06.504	2026-03-15 12:24:23.295	2026-03-15 12:24:23.419	1	1	\N	+49 173 4790297	\N	\N	melvin-aichlseder
1	w7zj8022qscpsqgewavyur2b	Carmen Sinkovicz	[{"type": "paragraph", "children": [{"text": "Moin, ich bin Carmen, Geschäftsführerin und Gründerin der BodyBalance Norderstedt. Und wie der Name es schon sagt, geht es in der BodyBalance um deinen Körper.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sich wohlzufühlen ist kein Glücksspiel. Für mich war es eine bewusste Entscheidung. Ich verließ meinen alten Job um neue Wege zu gehen. Mein erster Weg führte mich zu einer gesünderen Ernährung und zum Yoga. Es folgten die Yogalehrer Ausbildung, Weiterbildung zu „Traumasensibles Yoga (TSY ingradual®) im Yogaunterricht und in der Psychotherapie“ sowie die Ausbildung in Shiatsu, Ayurveda und die Sexualität des Menschen. Mich hat der Menschliche Körper schon immer interessiert und einmal angefangen, gibt es jetzt kein STOPP mehr.", "type": "text"}]}]	1	2026-02-21 15:13:08.784	2026-03-08 18:06:21.621	\N	1	1	\N	+49 1511 7690225	carmen@bodybalance-norderstedt.de	bodybalance-norderstedt.de	carmen-sinkovicz
93	hz0tu9ldvgds7c5za8lhwc88	Kirsten Jorden	[{"type": "paragraph", "children": [{"text": "65 Jahre, unterrichte seit 15 Jahre Pilates, Yoga für die Seele und seit ca 1 Jahr Hypnose in Einzelsitzungen und in der Gruppe.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich liebe die Natur und bin immer offen und Neugierig.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein liebster Freund ist mein Atem, und wenn Dich das anspricht, komme gerne in meine Gruppen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Angebote: Pilates, Yoga für die Seele, Hypnose, und für Dich zur Info: ab Sommer 2026 auch Liebscher & Bracht 😊", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	51	2026-03-05 20:35:00.626	2026-03-10 20:05:36.187	\N	1	1	\N	\N	kirsten.jorden@obstline.de	\N	kirsten-jorden
59	zlrfhovsm3cv7g3kwqkbc1cm	Zeynep Mike	[{"type": "paragraph", "children": [{"text": "Ich bin Zeynep, 42 Jahre alt, und habe meinen Weg zum Yoga über eine gute Freundin gefunden. Was als neugieriges Ausprobieren begann, wurde sehr schnell zu einer Herzensangelegenheit. Schon nach kurzer Zeit spürte ich, dass ich Yoga nicht nur praktizieren, sondern auch unterrichten möchte.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ohne lange zu überlegen, bin ich meinem Gefühl gefolgt und habe diesen Weg eingeschlagen. Heute fühle ich mich angekommen – in meiner Praxis, in meiner Rolle als Yogatrainerin  und vor allem in mir selbst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Besonders am Herzen liegt mir sanftes Hatha Yoga, das Raum für Achtsamkeit, bewusste Bewegung und innere Balance schafft. Die Möglichkeit, auf Türkisch zu unterrichten, erfüllt mich mit großer Freude, weil ich Menschen so in ihrer Muttersprache begleiten und berühren darf.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mit Ruhe, Wärme und Authentizität lade ich dich ein, im Yoga ganz bei dir selbst anzukommen.", "type": "text"}]}]	100	2026-02-28 16:16:53.801	2026-03-10 20:25:11.641	\N	1	1	\N	+49 179 762 05 83	\N	\N	zeynep-mike
139	zlrfhovsm3cv7g3kwqkbc1cm	Zeynep Mike	[{"type": "paragraph", "children": [{"text": "Ich bin Zeynep, 42 Jahre alt, und habe meinen Weg zum Yoga über eine gute Freundin gefunden. Was als neugieriges Ausprobieren begann, wurde sehr schnell zu einer Herzensangelegenheit. Schon nach kurzer Zeit spürte ich, dass ich Yoga nicht nur praktizieren, sondern auch unterrichten möchte.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ohne lange zu überlegen, bin ich meinem Gefühl gefolgt und habe diesen Weg eingeschlagen. Heute fühle ich mich angekommen – in meiner Praxis, in meiner Rolle als Yogatrainerin  und vor allem in mir selbst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Besonders am Herzen liegt mir sanftes Hatha Yoga, das Raum für Achtsamkeit, bewusste Bewegung und innere Balance schafft. Die Möglichkeit, auf Türkisch zu unterrichten, erfüllt mich mit großer Freude, weil ich Menschen so in ihrer Muttersprache begleiten und berühren darf.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mit Ruhe, Wärme und Authentizität lade ich dich ein, im Yoga ganz bei dir selbst anzukommen.", "type": "text"}]}]	100	2026-02-28 16:16:53.801	2026-03-10 20:25:11.641	2026-03-10 20:25:11.748	1	1	\N	+49 179 762 05 83	\N	\N	zeynep-mike
84	t5rc2iugqqj5k0j0lfda12o6	Lena Delfs	[{"type": "paragraph", "children": [{"text": "Hej, ich bin Lena.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Eine kleine wilde, aufgedrehte Powerfrau– und Langeweile ist so gar nicht mein Ding. Bewegung ist für mich pure Lebensfreude, Energie und Ausdruck. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich habe mit der Yoga-Ausbildung angefangen, weil ich gemerkt habe, dass Yoga für mich mehr ist als nur Bewegung. Es ist mein Ausgleich und mein Energie-Booster. In einer Welt, die oft laut und schnell ist, wollte ich tiefer eintauchen – verstehen, fühlen, wachsen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mich fasziniert am Yoga diese unglaubliche Verbindung aus Kraft, Dynamik und Balance. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Ausbildung ist für mich nicht nur ein Weg, um zu unterrichten. Sie ist eine Reise zu mir selbst. Ich lerne meinen Körper neu kennen, meine Gedanken bewusster wahrzunehmen und meine Energie gezielt einzusetzen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga gibt mir Stärke. Und genau diese Energie, diese Lebendigkeit möchte ich dir weitergeben. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich unterrichte dynamisches Yoga mit kraftvollen Balance-Einheiten, die dich fordern, stärken und auch mal ins Schwitzen bringen dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Stunden sind lebendig, intensiv und ein bisschen anders – mit Flow, Power und ganz viel Herz.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du Lust auf eine etwas andere Yogastunde hast, melde dich gerne bei mir. Ich freue mich auf dich!", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Neben Yoga unterrichte ich auch Pole Dance – kraftvoll, dynamisch und voller Ausdruck. Für mich ist Pole die perfekte Mischung aus Stärke, Körpergefühl und Selbstbewusstsein. Es fordert dich heraus, lässt dich über dich hinauswachsen und zeigt dir, wie viel Power wirklich in dir steckt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Verbindung aus Yoga und Pole Dance ist für mich etwas ganz Besonderes:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga schenkt dir Balance und Kontrolle – Pole Dance bringt Feuer, Mut und pure Körperkraft. Beides zusammen ist Energie auf einem ganz neuen Level.", "type": "text"}]}]	52	2026-03-04 20:47:55.822	2026-03-15 12:26:17.594	\N	1	1	\N	\N	\N	\N	lena-delfs
133	hz0tu9ldvgds7c5za8lhwc88	Kirsten Jorden	[{"type": "paragraph", "children": [{"text": "65 Jahre, unterrichte seit 15 Jahre Pilates, Yoga für die Seele und seit ca 1 Jahr Hypnose in Einzelsitzungen und in der Gruppe.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich liebe die Natur und bin immer offen und Neugierig.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein liebster Freund ist mein Atem, und wenn Dich das anspricht, komme gerne in meine Gruppen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Angebote: Pilates, Yoga für die Seele, Hypnose, und für Dich zur Info: ab Sommer 2026 auch Liebscher & Bracht 😊", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	51	2026-03-05 20:35:00.626	2026-03-10 20:05:36.187	2026-03-10 20:05:36.301	1	1	\N	\N	kirsten.jorden@obstline.de	\N	kirsten-jorden
165	t5rc2iugqqj5k0j0lfda12o6	Lena Delfs	[{"type": "paragraph", "children": [{"text": "Hej, ich bin Lena.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Eine kleine wilde, aufgedrehte Powerfrau– und Langeweile ist so gar nicht mein Ding. Bewegung ist für mich pure Lebensfreude, Energie und Ausdruck. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich habe mit der Yoga-Ausbildung angefangen, weil ich gemerkt habe, dass Yoga für mich mehr ist als nur Bewegung. Es ist mein Ausgleich und mein Energie-Booster. In einer Welt, die oft laut und schnell ist, wollte ich tiefer eintauchen – verstehen, fühlen, wachsen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mich fasziniert am Yoga diese unglaubliche Verbindung aus Kraft, Dynamik und Balance. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Ausbildung ist für mich nicht nur ein Weg, um zu unterrichten. Sie ist eine Reise zu mir selbst. Ich lerne meinen Körper neu kennen, meine Gedanken bewusster wahrzunehmen und meine Energie gezielt einzusetzen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga gibt mir Stärke. Und genau diese Energie, diese Lebendigkeit möchte ich dir weitergeben. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich unterrichte dynamisches Yoga mit kraftvollen Balance-Einheiten, die dich fordern, stärken und auch mal ins Schwitzen bringen dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Stunden sind lebendig, intensiv und ein bisschen anders – mit Flow, Power und ganz viel Herz.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn du Lust auf eine etwas andere Yogastunde hast, melde dich gerne bei mir. Ich freue mich auf dich!", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Neben Yoga unterrichte ich auch Pole Dance – kraftvoll, dynamisch und voller Ausdruck. Für mich ist Pole die perfekte Mischung aus Stärke, Körpergefühl und Selbstbewusstsein. Es fordert dich heraus, lässt dich über dich hinauswachsen und zeigt dir, wie viel Power wirklich in dir steckt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Verbindung aus Yoga und Pole Dance ist für mich etwas ganz Besonderes:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga schenkt dir Balance und Kontrolle – Pole Dance bringt Feuer, Mut und pure Körperkraft. Beides zusammen ist Energie auf einem ganz neuen Level.", "type": "text"}]}]	52	2026-03-04 20:47:55.822	2026-03-15 12:26:17.594	2026-03-15 12:26:17.723	1	1	\N	\N	\N	\N	lena-delfs
126	a74nzuhycmsvfdplxvk6xlgk	Alexandra Zervos	[{"type": "heading", "level": 2, "children": [{"text": "Über mich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Gefühlt schon mein ganzes Leben liebe ich es, mich zu bewegen. Einige Jahre habe ich als Trainerin in Fitness Studios und Vereinen Kurse angeboten. Als ich Mutter wurde, stand als Sportart auf einmal der Spagat zwischen Familie und Beruf im Vordergrund und er hielt mich ganz schön auf Trab. Ich ging auf die Suche nach einer Verbindung zwischen körperlichem und mentalem Ausgleich. Spontan habe ich Yoga ausprobiert und es hat schnell gefunkt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich erinnere mich noch sehr genau, wie ich nach meinen ersten Yoga Stunden erfüllt war von einem Gefühl der inneren Ruhe und körperlichen Ausgeglichenheit. Mich packte die Neugier tiefer einzusteigen und ich entschied ich mich für eine 3-jährige Yogalehrer Ausbildung. Seit 2019 unterrichte ich begeistert und habe Yoga fest in meinem Leben verankert.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was erwartet dich bei mir?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Stunden sind geprägt von Körper-, Atem- und Entspannungsübungen, die dich physisch und mental in dein Gleichgewicht bringen können. Sie sprechen deine Flexibilität und Kraft an, immer mit dem Blick darauf, was dir ganz persönlich guttut.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Hatha-Yoga Stunden gestalte ich als Zeit für dich als Oase in einem bewegten Alltag.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Falls du dich angesprochen fühlst, würde ich mich freuen, dich in einer meiner Stunden herzlich willkommen heißen zu dürfen!", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Präsenz: Donnerstags, 18.45 – 20:00 Uhr (Oststraße 73c, 22844 Norderstedt)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Online: Dienstags, 19:15 – 20:30 Uhr (über MS Teams)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Alexandra Zervos", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Zertifizierte Hatha-Yoga Lehrerin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ausbildung im traumasensiblen Yoga", "type": "text"}]}]	10	2026-02-22 18:39:22.416	2026-03-10 19:56:07.293	2026-03-10 19:56:07.417	1	1	\N	+49 173 600 1784	alexandra.zervos@gmx.de	\N	alexandra-zervos
166	kdedzeq23p2un28hjtw2azch	Nadine van der Zwaag	[{"type": "paragraph", "children": [{"text": "Als Masseurin und Entspannungspädagogin begleite ich Menschen dabei, einen Moment innezuhalten – fern vom Tempo des Alltags.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In unserer schnelllebigen Welt vergessen wir oft, auf die leisen Signale unseres Körpers zu hören. Verspannungen, innere Unruhe oder Erschöpfung sind häufig Zeichen dafür, dass wir uns selbst wieder mehr Aufmerksamkeit schenken dürfen. Genau hier setze ich mit meiner Arbeit an.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mit achtsamen Massagen und wirkungsvollen Entspannungstechniken schaffe ich einen Raum, in dem Sie loslassen, zur Ruhe kommen und neue Kraft schöpfen können. Jede Behandlung ist individuell, mit viel Einfühlungsvermögen und einem Blick für das, was Ihr Körper und Ihr Geist gerade brauchen.", "type": "text"}]}]	310	2026-02-22 19:10:57.219	2026-03-15 16:39:45.582	2026-03-15 16:39:45.713	1	1	\N	+49 162 9479377	zwaag.massagen@gmail.com	https://www.sumupbookings.com/zwaag-massagen	zwaag-massagen
17	v537rcnznik26wfeho7dkz78	Kerstin Aden	[{"type": "paragraph", "children": [{"text": "Namastè – mein Name ist Kerstin. Ich bin Yogalehrerin mit mehr als 840 Aus- & Weiterbildungsstunden, habe den Reiki-Meistergrad und verfüge über die Kunst des Besprechens (Warzen, Gürtelrosen etc.). Ich bin dankbar, dass ich dich durch Yoga, Reiki und/oder das Besprechen darin unterstützen darf, deine Selbstheilungskräfte zu aktivieren und in deine Mitte zu kommen. Yoga hat einen festen Platz in meinem Leben und hält mich in der Balance. Diese Balance biete ich auch dir an.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "„Jeder Mensch kann Yoga üben, solange er atmet.“, hat der indische Yogalehrer Sri Patthabi Jois gesagt. Ich teile seine Meinung und finde: Wer atmen kann, kann auch ganzheitliches Yoga praktizieren – und genau so unterrichte ich Yoga. Yoga ist kein Sport und keine Gymnastik, sondern eine uralte ganzheitliche Methode zur Förderung einer besseren Körperwahrnehmung und Verbundenheit mit sich selbst. Yoga spricht gleichzeitig Körper und Geist an und zielt auf die Harmonisierung und Balance der körperlichen, geistigen und seelischen Selbstregulation des Menschen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Das Gefühl, immer perfekt funktionieren zu müssen, um den beruflichen und alltäglichen Belastungen und Aufgaben gerecht zu werden, kennst du vermutlich auch. Viele Menschen, egal welchen Alters, fühlen sich überlastet und erschöpft, kommen nie richtig zur Ruhe, nie wirklich zu sich und fühlen sich oft unverstanden, unausgeglichen und sowohl körperlich als auch geistig belastet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Gerne möchte ich dich dabei unterstützen, durch Yoga in die achtsame Bewegung, zur Ruhe und zu dir zu kommen. Gemeinsam versuchen wir, eine Balance für dich zu schaffen und den Anforderungen des Alltags dadurch präsenter, beweglicher und gelassener zu begegnen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du kannst Yoga auch dann praktizieren, wenn du körperliche Beschwerden und/oder Einschränkungen hast. Ich spreche aus eigener Erfahrung! Da Yoga meiner Sichtweise entsprechend für jeden Menschen geeignet ist und sich dir anpassen sollte, brauchst du also nicht zu befürchten, Yoga sei ein rein körperorientiertes Sportprogramm, das nur für besonders gelenkige, schlanke, sportliche, fitte, gesunde und junge Menschen geeignet ist. Wirf dieses Vorurteil bitte gerne über Bord, probiere dich aus, lasse dich auf ganzheitliches Yoga ein & lerne dich selbst besser kennen. Ich freue mich auf dich und unsere gemeinsame Yoga-Reise!", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Om Shanti,", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Kerstin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Zertifizierte Ausbildungen & Weiterbildungen (840+ Stunden im Yogabereich):", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Yogalehrerin nach zweijähriger Ausbildung (Hatha Yoga)", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Yoga-Nidra-Lehrerin", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Yogalehrerin & Übungsleiterin für Senioren (Yoga auf dem Stuhl & auf der Matte)", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Yogalehrerin für Jugendliche • Lehrerin für Tiefenentspannung", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Trainerin für Faszien Yoga • Trainerin für Yin Yoga", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Trainerin für Meditation und Achtsamkeit", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Reiki-Meistergrad", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Die Kunst des Besprechens (Warzen, Gürtelrosen etc.)", "type": "text"}]}]}]	50	2026-02-22 18:50:32.725	2026-03-10 20:04:36.551	\N	1	1	\N	\N	kerstinaden@gmx.de	\N	kerstin-aden
12	hue63ws2p12e8gc24hv443dg	Anna-Sophia Horemans	[{"type": "heading", "level": 2, "children": [{"text": "Vita", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Geboren 1979 in Hamburg", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "1997 Ausbildung am Ernst-Deutsch-Theater Hamburg zur Maskenbildnerin", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Danach 3 Jahre am Staatstheater Schwerin, bis heute an verschiedenen Theatern in Hamburg", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Seit 1996 Teilnahme an Yogaunterricht", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "2006 bis 2013 Yoga-Einzelunterricht bei Angelika Meise", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "2016 Ausbildung zur Yogalehrerin im Tibetan Buddhist monastery in Pharping, Nepal", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Danach Aufbau von Yogaunterricht für Gruppen, Einzelunterricht, Yoga für Kinder und Mutter-Kind-Yoga, Seminare für Klangmeditation", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Fortlaufende Weiterbildung für Yogalehrer/innen im Himalaya-Institut Hamburg und in der Samadhi Yogaschule", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Fortbildung in Reiki und gewaltfreier Kommunikation", "type": "text"}]}]}, {"type": "heading", "level": 2, "children": [{"text": "Über mich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Schon als Kind habe ich Reiki und Klangmassage mit tibetischen Klangschalen erfahren. Später habe ich viele Menschen in Stresssituationen erlebt, und dann früh nach einem Weg gesucht, private und berufliche Belastung, sowohl körperlicher als auch psychischer Art, mit Freude und Leichtigkeit zu wandeln.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Besonders in meiner Abschlussausbildung in Nepal hat mich Yoga im Wechsel von Körperübung und buddhistischer Philosophie geprägt und mein Leben verändert.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Auf meinem persönlichen Weg zur Selbstfindung, innerer Gelassenheit und stetiger Weiterentwicklung, dazu die Erfahrung als Mutter von zwei Kindern, hat mir die Lebensform des Yoga zu Freiheit und Authentizität geholfen und mich in meine eigene Spiritualität geführt.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was erwartet Dich bei mir", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Yogastunden sind im Wechsel kraftvoll dynamisch und meditativ ruhig. Dabei stehen nicht nur die Körperübungen im Vordergrund, sondern wir lernen auch begleitend die Philosophie des Yoga kennen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mithilfe der Verbindung von Atmung und Körperübung wirst du ganz neue Erfahrungen für Körper, Geist und Seele erleben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du wirst die Kraft des Yoga als Selbstheilung erfahren können und mit großer Achtsamkeit nach längerem Praktizieren im Alltag eine Wandlung spüren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich auf dich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Namasté", "type": "text"}]}]	30	2026-02-22 18:44:34.741	2026-03-10 19:59:35.959	\N	1	1	\N	+49 163 774 77 49	\N	\N	anna-sophia-horemans
22	qohao7kxnsh8suh2aa8z3qg8	Regina Kensy	[{"type": "heading", "level": 2, "children": [{"text": "Über mich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich bin Yogalehrerin, Thai Yoga Bodyworkerin und Meditationslehrerin.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Noch vor einigen Jahren habe ich es geliebt, jeden Tag Sport zu treiben und immer in Aktivität zu sein, körperlich sowie geistig. Irgendwann wurde mir jedoch klar , daß mein Körper sowie mein Geist auch Ruhezeiten benötigen. Ich meldete mich bei meinem ersten Yin Yoga Kurs an. Endlich hatte ich für mich eine Möglichkeit gefunden, vollständig zu entspannen und somit einen Ausgleich zu meinem aktiven Alltag zu schaffen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Nach einigen Jahren Yin Yoga Praxis beschloss ich, auch in das aktive Hatha Yoga hineinzuschnuppern. Bald darauf hegte sich in mir der Wunsch, tiefer in das ganzheitliche System Yoga einzutauchen: Ich absolvierte meine Ausbildung zur Yogalehrerin (500h), Meditationslehrerin (50h) sowie zur Thai Yoga Bodyworkerin (Massage) und Klangmassage.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mich fasziniert daran die Menschen als Ganzes zu Betrachten, nicht nur auf physischer Ebene, sondern als Einheit von Körper, Geist und Seele.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Zu meinem Yogaunterricht gehören nicht nur Körperhaltungen (Asanas), sondern auch", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Atemtechniken (Pranayama) und kleine Meditationen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meinem Basis Yoga Kurs führe ich Dich liebevoll und achtsam durch die Stunde. Du lernst einfache Körperhaltungen, Atemtechniken, kleine Meditationen und Entspannungstechniken.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich möchte Dich gerne auf Deinem ganz persönlichen Yoga Weg begleiten. Yoga kann Dir dabei helfen ,Ruhe, Ausgeglichenheit und Entspannung in deinen Alltag zu integrieren. Ich würde mich freuen Dich in einem meiner Kurse begrüßen zu dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Benötigst Du eine Auszeit um komplett zu Entspannen?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich würde mich freuen, Dir bei einer Thai Yoga Massage einfühlsame Berührung zu", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Schenken. Ich bringe Dich mit viel Gespür in passive Yogahaltungen und arbeite mit", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Handballen-, Daumen-, Ellenbogen- und Fußballendruck an Deinen Energielinien. Deine", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Gelenke werden mobilisiert, Dein Nervensystem kann beruhigt werden, muskuläre", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Verspannungen können beseitigt werden und Dein ganzes System erfährt eine erholsame", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tiefenentspannung.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Termine auf Anfrage", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Regina Kensy", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga Basis Kurs im BodyBalance Norderstedt: Dienstags: 18:00 – 19:30 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yin Yoga Online über Zoom: Montags: 19:30 – 21:00 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	70	2026-02-22 18:54:14.692	2026-03-10 20:22:42.77	\N	1	1	\N	+49 152 57873435	regina@yoganorderstedt.de	\N	regina-kensy
147	nx11qhiy16azkzqkgs2mvhs5	Carolin Meyer-Reißmann	[{"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Mentorin für Heilenergiearbeit und Jenseitskontakte", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich bin Carolin und 39 Jahre. Ich begleite dich als Mentorin für Heilenergiearbeit und Jenseitskontakte– mit einer tiefen Verbindung zur geistigen Welt, zu deiner Seele und zu den Themen, die in deinem Leben gesehen werden möchten. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2023 wurde mir durch den Tod meiner Mutter das Tor zu geistigen Welt geöffnet. Seit dem arbeite ich als Portalöffnerin für deine Seelenkraft. Durch mich und die Verbindung mit der geistigen Welt gehst du in deine tiefe Heilung, in deine Erinnerung. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich begleite Menschen dabei, sich mit ihrer inneren Wahrheit zu verbinden und Heilung zu finden. Ich übermittle dir Botschaften aus der geistigen Welt durch eine bildliche Sprache. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meiner Arbeit fließen Intuition, Energiearbeit und liebevolle Führung aus der geistigen Welt zusammen. Mein Herzensanliegen ist es, dich daran zu erinnern, wer du WIRKLICH bist – frei, verbunden und getragen. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wie mache ich das: ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich verbinde mich mit dir und deiner Seele durch Atmung und energetischer Berührung. Ich fühle dich und deine Themen/Krankheiten ohne das du mit mir sprechen musst. Die geistige Welt unterstützt diese Reise und dadurch bekomme ich Bilder und kann dich zu deinen tiefen Themen begleiten und deine Seele und somit dich in Heilung bringen.", "type": "text"}]}]	500	2026-02-28 17:26:10.063	2026-03-10 20:34:18.924	2026-03-10 20:34:19.032	1	1	\N	\N	\N	\N	carolin-meyer-reissmann
91	t4buabo7fnlsqqiuj3hefko4	Yasemin Kocak	[{"type": "heading", "level": 2, "children": [{"text": "Psychologische Beraterin & Elterncoach", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Als zweifache Mama und Gründerin von Heilende Herzen begleite ich Frauen und Mütter in herausfordernden Lebensphasen. Mein Fokus liegt auf Eltern- und Mütterberatung, Innerer-Kind-Arbeit sowie der Regulation von Stress, Wut und Schuldgefühlen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich arbeite ressourcenorientiert, praxisnah und mit einem ganzheitlichen Blick auf Nervensystem, Prägungen und persönliche Entwicklung. Ziel meiner Arbeit ist es, Frauen dabei zu unterstützen, alte Muster zu erkennen und neue, stabile Wege zu gehen.", "type": "text"}]}]	510	2026-03-05 10:34:37.204	2026-03-10 20:35:30.476	\N	1	1	\N	+49 - 176 7077 1383	info@yasemin-kocak-coaching.com	https://www.yasemin-kocak-coaching.com	yasemin-kocak
156	v12sv7kdlre6hh9bgngd1zp2	Elena Jost	[{"type": "heading", "level": 2, "children": [{"text": "Beraterin für Aromatherapie & Yogalehrerin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich begleite gesundheitsbewusste, präventionsorientierte Frauen ab 30 auf ihrem Weg zu mehr Balance, innerer Ruhe und nachhaltiger Gesundheit – mit fundierter Aromatherapie und entspannungsorientiertem Yoga.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein eigener Weg begann im Controlling großer Unternehmen – leistungsorientiert, strukturiert, erfolgreich. Bis mein Körper mir deutlich zeigte, dass Dauerstress seinen Preis hat. Ich war ausgebrannt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In dieser Phase erinnerte ich mich an meinen Kindheitstraum, Ärztin zu werden – um Menschen zu helfen. Gleichzeitig begegnete ich den ätherischen Ölen. Ihre Wirkung hat mich tief beeindruckt. Mit ihrer Unterstützung fand ich Schritt für Schritt zurück in meine Kraft – körperlich wie emotional.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich bin überzeugt: Viele körperliche Beschwerden entstehen über Jahre durch Stress und innere Belastungen. Wenn der Körper Symptome zeigt, ist es oft schon spät. Deshalb ist Prävention für mich eine Herzensangelegenheit.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Meine Mission", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Natur ist unsere erste Apotheke.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ätherische Öle können das Nervensystem regulieren, das Immunsystem stärken und den Schlaf verbessern – wenn sie individuell, fachkundig und verantwortungsvoll eingesetzt werden.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meiner Arbeit verbinde ich wissenschaftlich fundierte Aromatherapie (Ausbildung u.a. am Aromatherapy Institute Paris und bei der Aroma Education Institut in Paris) mit über 25 Jahren eigener Yoga-Erfahrung und einer Yogalehrerausbildung bei Yoga Vidya e.V.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Klientinnen schätzen besonders:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "die liebevolle Atmosphäre", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "die verständliche Vermittlung komplexer Zusammenhänge", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "spürbare Entspannung und besseren Schlaf", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "praxisnahe DIY-Anwendungen für Zuhause", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Eine Teilnehmerin schrieb nach einem Workshop:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "„Wir sind jetzt bestens ausgerüstet für unser Immunsystem – und das Highlight war die Herstellung unserer eigenen Produkte.“", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Nach einer Aroma-Massage berichtete eine Kundin:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "„Nach einer schweren Woche war das die pure Entspannung. Ich habe die ganze Nacht tief geschlafen und bin morgens erholt aufgewacht.“", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Mein Angebot bei BodyBalance", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Aromatherapie Einzelberatung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Erstberatung (2 Stunden, ausführliche Anamnese)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Folgeberatungen (60 Minuten)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Individuelle Pakete möglich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Vor Ort oder online", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Workshops & Specials", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Immunsystem stärken", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Aromatherapie & Entspannung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "und mehr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "AromaYoga", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Entspannungsorientierter Yogakurs in Kombination mit gezielt eingesetzten ätherischen Ölen zur Stressregulation. ", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Aroma-Massagen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tiefenentspannende Anwendungen zur Regulation des Nervensystems und Förderung der Regeneration.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Ziel ist es, Frauen dabei zu unterstützen, frühzeitig auf die Signale ihres Körpers zu hören, Stress bewusst zu regulieren und ihre Gesundheit nachhaltig zu stärken – sanft, natürlich und wirksam.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich darauf, dich auf deinem Weg zu mehr Balance begleiten zu dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	37	2026-03-01 15:20:31.98	2026-03-14 18:33:21.236	2026-03-14 18:33:21.384	1	1	\N	\N	\N	\N	elena-jost
8	pbqrkbb42jgwbwbf1wa2bti2	Anja Bartl	[{"type": "paragraph", "children": [{"text": "Im April 2016 buchte ich meinen ersten Präventionskurs bei Yoga Vidya in Norderstedt. Ich merkte bereits nach wenigen Wochen, dass sich etwas veränderte, was ich mir erst nicht so recht erklären konnte. „Yoga wirkt“ war ein Ausspruch, der mich neugierig machte. Ich wollte mehr wissen und so absolvierte ich bei Yoga Vidya die 2 – jährige Yogalehrerausbildung. Weiterbildungen zur Entspannungskursleiterin, Yin Yoga Lehrerin, Yogatherapeutin und FeetUp Trainerin folgten sowie Seminare über Business-, Rücken- und Faszienyoga.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga ist ein wunderbarer Ausgleich zu meiner kaufmännischen Bürotätigkeit und zum Familienalltag. Das Schöne ist, dass man sowohl Körper und Geist trainiert und entspannt, aber auch lernt, seine eigenen Grenzen wahrzunehmen und zu achten. Ich denke, jeder kann von der Vielfältigkeit des Yoga profitieren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich liebe es, meine eigenen Erfahrungen in den Kursen weitergeben zu können. Mir liegen eher die ruhigen, sanften Yogastunden, gut geeignet für Anfänger und Wiedereinsteiger.  Meine Stunden bestehen aus einer Kombination aus Asanas, Meditation, Atemübungen und Entspannungstechniken.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn Du Dich für meine Kurse in Hatha- oder Yin-Yoga, Yoga auf dem Stuhl oder auch die offenen Yogastunden mit dem Feetup Hocker interessierst oder über meine Angebote informiert werden möchtest, dann melde Dich gern bei mir.", "type": "text"}]}]	20	2026-02-22 18:41:40.146	2026-03-10 19:58:06.042	\N	1	1	\N	+49 170 8320356	Bartl.Anja@gmail.com	\N	anja-bartl
40	tgj082z5yhurrkb10syzwqwt	Carmen Gremml	[{"type": "paragraph", "children": [{"text": "Hallo, ich bin Carmen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Yoga-Weg begann im Jahr 2016. Nachdem ich nach meiner Kindererziehungspause wieder ins Arbeitsleben eingestiegen war, suchte ich nach einem ruhigen sportlichen Ausgleich. Schon bald merkte ich jedoch, dass Yoga für mich viel mehr ist als nur Bewegung.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine damalige Yogalehrerin sprach mich immer wieder darauf an, dass sie mich selbst einmal in einer Yogalehrer-Ausbildung sieht. 2022 war es schließlich soweit: Ich begann meine 500-Stunden-Yogalehrerausbildung. In dieser Zeit kam ich auch erstmals mit Aerial Yoga in Berührung – und war sofort begeistert.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bereits während meiner Ausbildung begann ich zu Übungszwecken zu unterrichten. Im Oktober 2024 schloss ich meine Yogalehrerausbildung erfolgreich ab.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Heute unterrichte ich jeden Montagabend Hatha Yoga und einmal im Monat Aerial Yoga.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn ich nicht auf der Yogamatte stehe, bin ich gerne in der Natur unterwegs und gehe wandern. Außerdem tanze ich mit meinem Mann, koche und backe leidenschaftlich gern – und ich liebe das Meer.", "type": "text"}]}]	35	2026-02-25 10:27:58.937	2026-03-15 17:21:33.726	\N	1	1	\N	\N	\N	\N	carmen-gremml
35	kdedzeq23p2un28hjtw2azch	Nadine van der Zwaag	[{"type": "paragraph", "children": [{"text": "Als Masseurin und Entspannungspädagogin begleite ich Menschen dabei, einen Moment innezuhalten – fern vom Tempo des Alltags.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In unserer schnelllebigen Welt vergessen wir oft, auf die leisen Signale unseres Körpers zu hören. Verspannungen, innere Unruhe oder Erschöpfung sind häufig Zeichen dafür, dass wir uns selbst wieder mehr Aufmerksamkeit schenken dürfen. Genau hier setze ich mit meiner Arbeit an.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mit achtsamen Massagen und wirkungsvollen Entspannungstechniken schaffe ich einen Raum, in dem Sie loslassen, zur Ruhe kommen und neue Kraft schöpfen können. Jede Behandlung ist individuell, mit viel Einfühlungsvermögen und einem Blick für das, was Ihr Körper und Ihr Geist gerade brauchen.", "type": "text"}]}]	310	2026-02-22 19:10:57.219	2026-03-15 16:39:45.582	\N	1	1	\N	+49 162 9479377	zwaag.massagen@gmail.com	https://www.sumupbookings.com/zwaag-massagen	zwaag-massagen
148	t4buabo7fnlsqqiuj3hefko4	Yasemin Kocak	[{"type": "heading", "level": 2, "children": [{"text": "Psychologische Beraterin & Elterncoach", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Als zweifache Mama und Gründerin von Heilende Herzen begleite ich Frauen und Mütter in herausfordernden Lebensphasen. Mein Fokus liegt auf Eltern- und Mütterberatung, Innerer-Kind-Arbeit sowie der Regulation von Stress, Wut und Schuldgefühlen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich arbeite ressourcenorientiert, praxisnah und mit einem ganzheitlichen Blick auf Nervensystem, Prägungen und persönliche Entwicklung. Ziel meiner Arbeit ist es, Frauen dabei zu unterstützen, alte Muster zu erkennen und neue, stabile Wege zu gehen.", "type": "text"}]}]	510	2026-03-05 10:34:37.204	2026-03-10 20:35:30.476	2026-03-10 20:35:30.576	1	1	\N	+49 - 176 7077 1383	info@yasemin-kocak-coaching.com	https://www.yasemin-kocak-coaching.com	yasemin-kocak
127	pbqrkbb42jgwbwbf1wa2bti2	Anja Bartl	[{"type": "paragraph", "children": [{"text": "Im April 2016 buchte ich meinen ersten Präventionskurs bei Yoga Vidya in Norderstedt. Ich merkte bereits nach wenigen Wochen, dass sich etwas veränderte, was ich mir erst nicht so recht erklären konnte. „Yoga wirkt“ war ein Ausspruch, der mich neugierig machte. Ich wollte mehr wissen und so absolvierte ich bei Yoga Vidya die 2 – jährige Yogalehrerausbildung. Weiterbildungen zur Entspannungskursleiterin, Yin Yoga Lehrerin, Yogatherapeutin und FeetUp Trainerin folgten sowie Seminare über Business-, Rücken- und Faszienyoga.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga ist ein wunderbarer Ausgleich zu meiner kaufmännischen Bürotätigkeit und zum Familienalltag. Das Schöne ist, dass man sowohl Körper und Geist trainiert und entspannt, aber auch lernt, seine eigenen Grenzen wahrzunehmen und zu achten. Ich denke, jeder kann von der Vielfältigkeit des Yoga profitieren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich liebe es, meine eigenen Erfahrungen in den Kursen weitergeben zu können. Mir liegen eher die ruhigen, sanften Yogastunden, gut geeignet für Anfänger und Wiedereinsteiger.  Meine Stunden bestehen aus einer Kombination aus Asanas, Meditation, Atemübungen und Entspannungstechniken.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn Du Dich für meine Kurse in Hatha- oder Yin-Yoga, Yoga auf dem Stuhl oder auch die offenen Yogastunden mit dem Feetup Hocker interessierst oder über meine Angebote informiert werden möchtest, dann melde Dich gern bei mir.", "type": "text"}]}]	20	2026-02-22 18:41:40.146	2026-03-10 19:58:06.042	2026-03-10 19:58:06.147	1	1	\N	+49 170 8320356	Bartl.Anja@gmail.com	\N	anja-bartl
128	hue63ws2p12e8gc24hv443dg	Anna-Sophia Horemans	[{"type": "heading", "level": 2, "children": [{"text": "Vita", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Geboren 1979 in Hamburg", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "1997 Ausbildung am Ernst-Deutsch-Theater Hamburg zur Maskenbildnerin", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Danach 3 Jahre am Staatstheater Schwerin, bis heute an verschiedenen Theatern in Hamburg", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Seit 1996 Teilnahme an Yogaunterricht", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "2006 bis 2013 Yoga-Einzelunterricht bei Angelika Meise", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "2016 Ausbildung zur Yogalehrerin im Tibetan Buddhist monastery in Pharping, Nepal", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Danach Aufbau von Yogaunterricht für Gruppen, Einzelunterricht, Yoga für Kinder und Mutter-Kind-Yoga, Seminare für Klangmeditation", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Fortlaufende Weiterbildung für Yogalehrer/innen im Himalaya-Institut Hamburg und in der Samadhi Yogaschule", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Fortbildung in Reiki und gewaltfreier Kommunikation", "type": "text"}]}]}, {"type": "heading", "level": 2, "children": [{"text": "Über mich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Schon als Kind habe ich Reiki und Klangmassage mit tibetischen Klangschalen erfahren. Später habe ich viele Menschen in Stresssituationen erlebt, und dann früh nach einem Weg gesucht, private und berufliche Belastung, sowohl körperlicher als auch psychischer Art, mit Freude und Leichtigkeit zu wandeln.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Besonders in meiner Abschlussausbildung in Nepal hat mich Yoga im Wechsel von Körperübung und buddhistischer Philosophie geprägt und mein Leben verändert.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Auf meinem persönlichen Weg zur Selbstfindung, innerer Gelassenheit und stetiger Weiterentwicklung, dazu die Erfahrung als Mutter von zwei Kindern, hat mir die Lebensform des Yoga zu Freiheit und Authentizität geholfen und mich in meine eigene Spiritualität geführt.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was erwartet Dich bei mir", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Yogastunden sind im Wechsel kraftvoll dynamisch und meditativ ruhig. Dabei stehen nicht nur die Körperübungen im Vordergrund, sondern wir lernen auch begleitend die Philosophie des Yoga kennen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mithilfe der Verbindung von Atmung und Körperübung wirst du ganz neue Erfahrungen für Körper, Geist und Seele erleben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du wirst die Kraft des Yoga als Selbstheilung erfahren können und mit großer Achtsamkeit nach längerem Praktizieren im Alltag eine Wandlung spüren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich auf dich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Namasté", "type": "text"}]}]	30	2026-02-22 18:44:34.741	2026-03-10 19:59:35.959	2026-03-10 19:59:36.062	1	1	\N	+49 163 774 77 49	\N	\N	anna-sophia-horemans
72	uozipdq1km68t6mycx3nbwi6	Caroline Scholz	[{"type": "heading", "level": 2, "children": [{"text": "Curvy Yoga für Frauen mit Carolin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": " Du bist mehrgewichtig, curvy oder plus size und möchtest Yoga praktizieren – ohne Leistungsdruck, ohne Vergleiche, ohne Scham?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dann bist Du bei mir genau richtig. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich biete Dir einem geschützten Raum, in dem Du Deinen Körper neu oder anders kennenzulernen und ein freundliches Körpergefühl entwickeln kannst – in Deinem Tempo und so, wie Du bist. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ein entspannter Geist und ein entspannter Körper sind für mich wichtige Grundlagen, um gesund zu bleiben und glücklich zu sein.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet Dich in meinem Unterricht: ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Respekt & Augenhöhe", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ein respektvoller Umgang miteinander ist für mich selbstverständlich.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich begegne Dir auf Augenhöhe und respektiere Dich so, wie Du bist – mit Deinen Stärken, Deinen Grenzen und Deinem eigenen Tempo.", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": " Wertschätzender Unterricht", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du bist gut so, wie Du bist.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du machst alles so, wie Du kannst – und das reicht.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn etwas (noch) nicht möglich ist, ist das völlig in Ordnung.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir haben kein Leistungsziel. Wir praktizieren Yoga.", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Verantwortung & Eigenverantwortung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich achte darauf, dass Du die Übungen für Deinen Körper gesund und sinnvoll ausführst, und unterstütze Dich dabei.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Gleichzeitig lernst Du, Deine eigenen Grenzen wahrzunehmen und zu respektieren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich gebe Dir einen sicheren Rahmen, in dem Vertrauen entstehen darf – zu Dir selbst und zu Deinem Körper.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Egal, wo Du gerade stehst: Ich hole Dich genau dort ab.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Achtsame Bewegungen, Atemübungen und Meditation sowie ein liebevoller Umgang mit Dir selbst helfen Dir dabei, zur Ruhe zu kommen und ganz bei Dir anzukommen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": " ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": " ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Immer dienstags", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "17:30 Uhr – 18:30 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "18:45 Uhr – 19:45 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": " ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für weitere Infos besuche gern meine Website.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	36	2026-02-28 17:33:20.767	2026-03-10 20:00:49.374	\N	1	1	\N	\N	info@entspannungsmomente.de	www.entspannungsmomente.de	caroline-scholz
153	t9pggohaign1gz5due50rx52	Natalya Kaiser	[{"type": "paragraph", "children": [{"text": "Ich bin Natalya. Ursprünglich komme ich aus der Ukraine und lebe seit 2004 in Deutschland. Hier habe ich Psychologie studiert und arbeite hauptberuflich bei einem Versorgungsunternehmen. Schon lange interessiert mich, wie Körper, Geist und inneres Wohlbefinden miteinander verbunden sind.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Zum Yoga bin ich 2013 gekommen. Anfangs war es für mich vor allem eine Möglichkeit, mich zu bewegen und nach einem intensiven Alltag zur Ruhe zu kommen. Mit der Zeit habe ich jedoch immer deutlicher gespürt, wie tief Yoga wirken kann – körperlich, aber auch mental. Diese Erfahrung hat in mir den Wunsch geweckt, Yoga nicht nur selbst zu praktizieren, sondern diese wertvolle Praxis auch mit anderen Menschen zu teilen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Von 2016 bis Juni 2018 habe ich eine  Ausbildung zur Hatha-Yoga-Lehrerin abgeschlossen. Seitdem bilde ich mich regelmäßig weiter, um neue Impulse und Ansätze in meine Yogastunden einfließen zu lassen, zum Beispiel aus meinen Weiterbildungen im traumasensiblen Yoga (2018) sowie im Yoga für Schwangere (2020).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Seit 2018 unterrichte ich Yoga in kleinen Gruppen. Da meine Kurse überwiegend am Abend stattfinden – nach einem oft intensiven Arbeitstag – gestalte ich meine Stunden bewusst ruhig und ausgleichend. Eine harmonische Mischung aus Dehnung, achtsamer Körperarbeit und Atemübungen hilft dabei, Spannungen zu lösen, zur Ruhe zu kommen und neue Energie zu schöpfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich lade dich herzlich ein, meine Yogastunden zu erleben und gemeinsam einen Raum zu schaffen, in dem du zur Ruhe kommen, loslassen und den Alltag bewusst ausklingen lassen kannst.", "type": "text"}]}]	60	2026-03-10 21:31:08.432	2026-03-11 00:20:48.859	2026-03-11 00:20:48.998	1	1	\N	+49 176 49 95 66 45	\N	\N	natalya-kaiser
66	yfypm6a9zq3swtquxyhm8b1z	Jessica Kielmann	[{"type": "paragraph", "children": [{"text": "Hola! Ich bin Jessica und ich brenne darauf, dich mit meiner Leidenschaft für Salsa, Bachata und Reggaeton anzustecken. Für mich ist Tanz weit mehr als nur eine Abfolge von Schritten – es ist ein Weg, sich selbst auszudrücken, den Kopf auszuschalten und ganz im Moment anzukommen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meinem Unterricht schaffe ich einen Raum, in dem du dich absolut wohlfühlen darfst. Mein Ziel ist es, dass du nicht nur die Technik und den Rhythmus lernst, sondern mit einem strahlenden Lächeln und neuer Energie aus der Stunde gehst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Was mich und meinen Unterricht auszeichnet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Leidenschaft & Energie", "type": "text"}, {"text": ": Ich bringe das karibische Lebensgefühl direkt zu uns und motiviere dich mit meiner offenen, positiven Art.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Eleganz & Ausdruck", "type": "text"}, {"text": ": Besonders im Ladystyling helfe ich dir, deine eigene Anmut und Weiblichkeit in den Shines und Schrittkombinationen zu entdecken.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Herzlichkeit & Gemeinschaft", "type": "text"}, {"text": ": Mir ist wichtig, dass wir uns auf Augenhöhe begegnen. Bei mir tanzt du in einer wertschätzenden Gruppe, in der jeder, ob mit oder ohne Partner, willkommen ist.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Präzision mit Spaß", "type": "text"}, {"text": ": Auch wenn die Freude im Vordergrund steht, achte ich auf eine saubere Technik, damit du dich auf jedem Parkett sicher fühlst.", "type": "text"}]}]}]	400	2026-02-28 17:17:37.637	2026-03-15 12:24:02.745	\N	1	1	\N	\N	\N	\N	jessica-kielmann
42	j5ekc621yutbeqhc2vr1s1rt	Steffi Sillus	\N	90	2026-02-25 10:34:06.068	2026-03-08 18:10:28.957	\N	1	1	\N	\N	\N	\N	steffi-sillus
129	uozipdq1km68t6mycx3nbwi6	Caroline Scholz	[{"type": "heading", "level": 2, "children": [{"text": "Curvy Yoga für Frauen mit Carolin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": " Du bist mehrgewichtig, curvy oder plus size und möchtest Yoga praktizieren – ohne Leistungsdruck, ohne Vergleiche, ohne Scham?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dann bist Du bei mir genau richtig. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich biete Dir einem geschützten Raum, in dem Du Deinen Körper neu oder anders kennenzulernen und ein freundliches Körpergefühl entwickeln kannst – in Deinem Tempo und so, wie Du bist. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ein entspannter Geist und ein entspannter Körper sind für mich wichtige Grundlagen, um gesund zu bleiben und glücklich zu sein.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Das erwartet Dich in meinem Unterricht: ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Respekt & Augenhöhe", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ein respektvoller Umgang miteinander ist für mich selbstverständlich.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich begegne Dir auf Augenhöhe und respektiere Dich so, wie Du bist – mit Deinen Stärken, Deinen Grenzen und Deinem eigenen Tempo.", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": " Wertschätzender Unterricht", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du bist gut so, wie Du bist.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du machst alles so, wie Du kannst – und das reicht.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn etwas (noch) nicht möglich ist, ist das völlig in Ordnung.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wir haben kein Leistungsziel. Wir praktizieren Yoga.", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Verantwortung & Eigenverantwortung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich achte darauf, dass Du die Übungen für Deinen Körper gesund und sinnvoll ausführst, und unterstütze Dich dabei.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Gleichzeitig lernst Du, Deine eigenen Grenzen wahrzunehmen und zu respektieren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich gebe Dir einen sicheren Rahmen, in dem Vertrauen entstehen darf – zu Dir selbst und zu Deinem Körper.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Egal, wo Du gerade stehst: Ich hole Dich genau dort ab.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Achtsame Bewegungen, Atemübungen und Meditation sowie ein liebevoller Umgang mit Dir selbst helfen Dir dabei, zur Ruhe zu kommen und ganz bei Dir anzukommen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": " ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": " ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Immer dienstags", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "17:30 Uhr – 18:30 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "18:45 Uhr – 19:45 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": " ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Für weitere Infos besuche gern meine Website.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	36	2026-02-28 17:33:20.767	2026-03-10 20:00:49.374	2026-03-10 20:00:49.487	1	1	\N	\N	info@entspannungsmomente.de	www.entspannungsmomente.de	caroline-scholz
159	hna64s0y0jyqhnhpk5s6ksoe	Katja Bührke	[{"type": "paragraph", "children": [{"text": "Ich bin zertifizierte Hatha-Yogalehrerin (500h) und zertifizierte Yogalehrerin für Traumasensibles Yoga und Trauma-Yogatherapie (200h).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Neben dem Yoga liebe ich das Tanzen. Dabei möchte ich mich Ausleben, Spaß haben und mich intuitiv bewegen. ", "type": "text"}]}]	42	2026-02-28 17:22:00.473	2026-03-15 11:22:54.233	2026-03-15 11:22:54.372	1	1	\N	+49 - 171-6118208	katja_buehrke@freenet.de	\N	katja-buehrke
170	tgj082z5yhurrkb10syzwqwt	Carmen Gremml	[{"type": "paragraph", "children": [{"text": "Hallo, ich bin Carmen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Yoga-Weg begann im Jahr 2016. Nachdem ich nach meiner Kindererziehungspause wieder ins Arbeitsleben eingestiegen war, suchte ich nach einem ruhigen sportlichen Ausgleich. Schon bald merkte ich jedoch, dass Yoga für mich viel mehr ist als nur Bewegung.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine damalige Yogalehrerin sprach mich immer wieder darauf an, dass sie mich selbst einmal in einer Yogalehrer-Ausbildung sieht. 2022 war es schließlich soweit: Ich begann meine 500-Stunden-Yogalehrerausbildung. In dieser Zeit kam ich auch erstmals mit Aerial Yoga in Berührung – und war sofort begeistert.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Bereits während meiner Ausbildung begann ich zu Übungszwecken zu unterrichten. Im Oktober 2024 schloss ich meine Yogalehrerausbildung erfolgreich ab.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Heute unterrichte ich jeden Montagabend Hatha Yoga und einmal im Monat Aerial Yoga.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wenn ich nicht auf der Yogamatte stehe, bin ich gerne in der Natur unterwegs und gehe wandern. Außerdem tanze ich mit meinem Mann, koche und backe leidenschaftlich gern – und ich liebe das Meer.", "type": "text"}]}]	35	2026-02-25 10:27:58.937	2026-03-15 17:21:33.726	2026-03-15 17:21:33.833	1	1	\N	\N	\N	\N	carmen-gremml
68	hna64s0y0jyqhnhpk5s6ksoe	Katja Bührke	[{"type": "paragraph", "children": [{"text": "Ich bin zertifizierte Hatha-Yogalehrerin (500h) und zertifizierte Yogalehrerin für Traumasensibles Yoga und Trauma-Yogatherapie (200h).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Neben dem Yoga liebe ich das Tanzen. Dabei möchte ich mich Ausleben, Spaß haben und mich intuitiv bewegen. ", "type": "text"}]}]	42	2026-02-28 17:22:00.473	2026-03-15 11:22:54.233	\N	1	1	\N	+49 - 171-6118208	katja_buehrke@freenet.de	\N	katja-buehrke
45	okklmao3xhfnkxrhhwki98w0	Ninja Meyer	[{"type": "paragraph", "children": [{"text": "Wenn ich nicht gerade Zeit mit meiner Familie verbringe oder meinem Job als Brandmanagerin nachkomme, helfe ich vielbeschäftigten Frauen dabei, sich Zeit für sich zu nehmen, den Alltag hinter sich zu lassen und den eigenen Körper wahrzunehmen, zu kräftigen und zu mobilisieren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Weg zum YOGA führte mich 2016 durch einen damaligen Kollegen zu seiner Frau, die in Norderstedt YOGA unterrichtete. Ich dachte immer, dass ich laute rhythmische Musik und schweißtreibende Übungen brauche, um meinen Alltag hinter mir lassen zu können, bis ich merkte, wie flexibler, gelassener und ausgeglichener ich durch YOGA wurde. Seitdem ist YOGA mein alltäglicher Begleiter und meine Rückzugsmöglichkeit aus dem trubeligen Berufs- und Familienalltag geworden.  ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2023 habe ich die Ausbildung zur Yogalehrerin gemacht und mich schnell dazu entschieden, selbst zu unterrichten. Ich erfülle mir mit meinem Unterricht nicht nur meine eigenen Bedürfnisse nach Wachstum, Spiritualität, Wirksamkeit und Fürsorge, sondern habe auch sehr viel Freude dabei, meinen Teilnehmer:innen eine Möglichkeit zu bieten, sich selbst und ihrem Körper mit YOGA etwas Gutes zu tun. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Hatha YOGA im BodyBalance Norderstedt: Donnerstag von 18:00 – 19:30 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Online YOGA live via Zoom: Montag von 20:00 – 21:30 Uhr", "type": "text"}]}]	65	2026-02-25 10:39:39.935	2026-03-10 20:21:12.27	\N	1	1	\N	+49 176 29087359	yoga@ninja-meyer.de	https://ninja-meyer.de	ninja-meyer
74	okx4k0c9uplw6i5bgtqutwlp	Andrea Riebau	[{"type": "paragraph", "children": [{"text": "Seit Kindheitstagen dem Sport verbunden, habe ich meine Leidenschaft zum Beruf gemacht.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich liebe es Menschen die Freude an der Bewegung zu vermitteln und unterstütze sie gern auf ihrem Weg zu mehr Wohlgefühl und Leichtigkeit. Als Gesundheitscoach und Personal Trainerin arbeite ich gern im 1:1-Coaching und begleite den persönlichen Weg zu einem nachhaltigen Gesundheitsverhalten. Meine eigene Motivation: Durch regelmäßige Bewegung, Training und gesunde Ernährung bleibe ich bis ins hohe Alter fit, vital und vor allem selbstständig im Alltag.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dafür brenne ich und lasse den Funken gern an meine Coachees und Teilnehmenden überspringen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In der BodyBalance biete ich zur Zeit Yoga und Functional Fitness an. ", "type": "text"}]}]	15	2026-03-01 15:17:13.611	2026-03-17 23:20:25.596	\N	1	1	\N	\N	andrea.riebau@yahoo.de	\N	andrea-riebau
136	okklmao3xhfnkxrhhwki98w0	Ninja Meyer	[{"type": "paragraph", "children": [{"text": "Wenn ich nicht gerade Zeit mit meiner Familie verbringe oder meinem Job als Brandmanagerin nachkomme, helfe ich vielbeschäftigten Frauen dabei, sich Zeit für sich zu nehmen, den Alltag hinter sich zu lassen und den eigenen Körper wahrzunehmen, zu kräftigen und zu mobilisieren.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Weg zum YOGA führte mich 2016 durch einen damaligen Kollegen zu seiner Frau, die in Norderstedt YOGA unterrichtete. Ich dachte immer, dass ich laute rhythmische Musik und schweißtreibende Übungen brauche, um meinen Alltag hinter mir lassen zu können, bis ich merkte, wie flexibler, gelassener und ausgeglichener ich durch YOGA wurde. Seitdem ist YOGA mein alltäglicher Begleiter und meine Rückzugsmöglichkeit aus dem trubeligen Berufs- und Familienalltag geworden.  ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2023 habe ich die Ausbildung zur Yogalehrerin gemacht und mich schnell dazu entschieden, selbst zu unterrichten. Ich erfülle mir mit meinem Unterricht nicht nur meine eigenen Bedürfnisse nach Wachstum, Spiritualität, Wirksamkeit und Fürsorge, sondern habe auch sehr viel Freude dabei, meinen Teilnehmer:innen eine Möglichkeit zu bieten, sich selbst und ihrem Körper mit YOGA etwas Gutes zu tun. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Hatha YOGA im BodyBalance Norderstedt: Donnerstag von 18:00 – 19:30 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Online YOGA live via Zoom: Montag von 20:00 – 21:30 Uhr", "type": "text"}]}]	65	2026-02-25 10:39:39.935	2026-03-10 20:21:12.27	2026-03-10 20:21:12.407	1	1	\N	+49 176 29087359	yoga@ninja-meyer.de	https://ninja-meyer.de	ninja-meyer
171	qaacgv4xqqlhl9bm0t2vcolo	Cordula Nemitz	[{"type": "heading", "level": 2, "children": [{"text": "Deine Begleiterin für innere und äußere Harmonie", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Name ist Cordula Nemitz und meine Leidenschaft gilt der ganzheitlichen Entspannung und Pflege. Mit „MAGO zeitlos schön“ habe ich einen Ort geschaffen, an dem du dich vollkommen fallen lassen kannst. Als Expertin für Kosmetik und Reiki ist es mein Ziel, dich nicht nur äußerlich zum Strahlen zu bringen, sondern dir auch energetisch zu neuer Kraft zu verhelfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich glaube fest daran, dass Heilung und Schönheit dort entstehen, wo wir uns Zeit für uns selbst nehmen. In meinen Räumen in Bönningstedt und nun auch direkt im BodyBalance in Norderstedt begleite ich dich mit viel Einfühlungsvermögen und langjähriger Erfahrung auf deinem Weg zu mehr Wohlbefinden. Ich freue mich darauf, dich kennenzulernen und dir deine persönliche Auszeit zu gestalten.", "type": "text"}]}]	600	2026-03-15 18:04:39.395	2026-03-16 08:15:24.624	\N	1	1	\N	+49 0162 23 69 026	cordula@mago-zeitlos-schön.de	https://www.mago-zeitlos-schoen.de/	cordula-nemitz
162	yfypm6a9zq3swtquxyhm8b1z	Jessica Kielmann	[{"type": "paragraph", "children": [{"text": "Hola! Ich bin Jessica und ich brenne darauf, dich mit meiner Leidenschaft für Salsa, Bachata und Reggaeton anzustecken. Für mich ist Tanz weit mehr als nur eine Abfolge von Schritten – es ist ein Weg, sich selbst auszudrücken, den Kopf auszuschalten und ganz im Moment anzukommen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meinem Unterricht schaffe ich einen Raum, in dem du dich absolut wohlfühlen darfst. Mein Ziel ist es, dass du nicht nur die Technik und den Rhythmus lernst, sondern mit einem strahlenden Lächeln und neuer Energie aus der Stunde gehst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Was mich und meinen Unterricht auszeichnet:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Leidenschaft & Energie", "type": "text"}, {"text": ": Ich bringe das karibische Lebensgefühl direkt zu uns und motiviere dich mit meiner offenen, positiven Art.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Eleganz & Ausdruck", "type": "text"}, {"text": ": Besonders im Ladystyling helfe ich dir, deine eigene Anmut und Weiblichkeit in den Shines und Schrittkombinationen zu entdecken.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Herzlichkeit & Gemeinschaft", "type": "text"}, {"text": ": Mir ist wichtig, dass wir uns auf Augenhöhe begegnen. Bei mir tanzt du in einer wertschätzenden Gruppe, in der jeder, ob mit oder ohne Partner, willkommen ist.", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"bold": true, "text": "Präzision mit Spaß", "type": "text"}, {"text": ": Auch wenn die Freude im Vordergrund steht, achte ich auf eine saubere Technik, damit du dich auf jedem Parkett sicher fühlst.", "type": "text"}]}]}]	400	2026-02-28 17:17:37.637	2026-03-15 12:24:02.745	2026-03-15 12:24:02.861	1	1	\N	\N	\N	\N	jessica-kielmann
137	qohao7kxnsh8suh2aa8z3qg8	Regina Kensy	[{"type": "heading", "level": 2, "children": [{"text": "Über mich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich bin Yogalehrerin, Thai Yoga Bodyworkerin und Meditationslehrerin.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Noch vor einigen Jahren habe ich es geliebt, jeden Tag Sport zu treiben und immer in Aktivität zu sein, körperlich sowie geistig. Irgendwann wurde mir jedoch klar , daß mein Körper sowie mein Geist auch Ruhezeiten benötigen. Ich meldete mich bei meinem ersten Yin Yoga Kurs an. Endlich hatte ich für mich eine Möglichkeit gefunden, vollständig zu entspannen und somit einen Ausgleich zu meinem aktiven Alltag zu schaffen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Nach einigen Jahren Yin Yoga Praxis beschloss ich, auch in das aktive Hatha Yoga hineinzuschnuppern. Bald darauf hegte sich in mir der Wunsch, tiefer in das ganzheitliche System Yoga einzutauchen: Ich absolvierte meine Ausbildung zur Yogalehrerin (500h), Meditationslehrerin (50h) sowie zur Thai Yoga Bodyworkerin (Massage) und Klangmassage.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mich fasziniert daran die Menschen als Ganzes zu Betrachten, nicht nur auf physischer Ebene, sondern als Einheit von Körper, Geist und Seele.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Zu meinem Yogaunterricht gehören nicht nur Körperhaltungen (Asanas), sondern auch", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Atemtechniken (Pranayama) und kleine Meditationen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meinem Basis Yoga Kurs führe ich Dich liebevoll und achtsam durch die Stunde. Du lernst einfache Körperhaltungen, Atemtechniken, kleine Meditationen und Entspannungstechniken.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich möchte Dich gerne auf Deinem ganz persönlichen Yoga Weg begleiten. Yoga kann Dir dabei helfen ,Ruhe, Ausgeglichenheit und Entspannung in deinen Alltag zu integrieren. Ich würde mich freuen Dich in einem meiner Kurse begrüßen zu dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Benötigst Du eine Auszeit um komplett zu Entspannen?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich würde mich freuen, Dir bei einer Thai Yoga Massage einfühlsame Berührung zu", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Schenken. Ich bringe Dich mit viel Gespür in passive Yogahaltungen und arbeite mit", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Handballen-, Daumen-, Ellenbogen- und Fußballendruck an Deinen Energielinien. Deine", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Gelenke werden mobilisiert, Dein Nervensystem kann beruhigt werden, muskuläre", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Verspannungen können beseitigt werden und Dein ganzes System erfährt eine erholsame", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tiefenentspannung.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Termine auf Anfrage", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Regina Kensy", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga Basis Kurs im BodyBalance Norderstedt: Dienstags: 18:00 – 19:30 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yin Yoga Online über Zoom: Montags: 19:30 – 21:00 Uhr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	70	2026-02-22 18:54:14.692	2026-03-10 20:22:42.77	2026-03-10 20:22:42.875	1	1	\N	+49 152 57873435	regina@yoganorderstedt.de	\N	regina-kensy
158	vkm3h619omsgjoaxa7w3ph99	Marion Siems	[{"type": "heading", "level": 2, "children": [{"text": "Expertise & Erfahrung: Deine Begleiterin für ganzheitliche Gesundheit", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Name ist Marion Siems und seit mehr als 50 Jahren begleite ich Menschen auf ihrem Weg zu mehr Gesundheit. Meine Reise begann als Tänzerin, wodurch ich schon früh lernte, Bewegung als Ausdruck von Lebendigkeit zu verstehen. Um dieses Verständnis auf ein medizinisches Fundament zu stellen, entschied ich mich für die Ausbildung zur Krankengymnastin.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In jahrzehntelanger Arbeit in Kliniken und Praxen durfte ich erleben, wie heilsam Bewegung selbst dort wirkt, wo die seelische Belastung sehr groß ist. Durch zahlreiche Fortbildungen in Methoden wie Brain-Gym oder Feldenkrais habe ich ein breites Wissen aufgebaut, das ich seit über 30 Jahren in eigenen Kursen und Praxen weitergebe. Heute freue ich mich darauf, dich im Rahmen von BodyBalance am Campus mit Herz und Verstand auf deinem Weg zu mehr innerer Balance zu begleiten.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	220	2026-02-22 19:02:20.901	2026-03-15 11:12:17.177	2026-03-15 11:12:17.356	1	1	\N	+49 171 356 40 09	marionsiems@3llop.de	\N	marion-siems
149	t9pggohaign1gz5due50rx52	Natalya Kaiser	[{"type": "paragraph", "children": [{"text": "Ich bin Natalya. Ursprünglich komme ich aus der Ukraine und lebe seit 2004 in Deutschland. Hier habe ich Psychologie studiert und arbeite hauptberuflich bei einem Versorgungsunternehmen. Schon lange interessiert mich, wie Körper, Geist und inneres Wohlbefinden miteinander verbunden sind.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Zum Yoga bin ich 2013 gekommen. Anfangs war es für mich vor allem eine Möglichkeit, mich zu bewegen und nach einem intensiven Alltag zur Ruhe zu kommen. Mit der Zeit habe ich jedoch immer deutlicher gespürt, wie tief Yoga wirken kann – körperlich, aber auch mental. Diese Erfahrung hat in mir den Wunsch geweckt, Yoga nicht nur selbst zu praktizieren, sondern diese wertvolle Praxis auch mit anderen Menschen zu teilen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Von 2016 bis Juni 2018 habe ich eine  Ausbildung zur Hatha-Yoga-Lehrerin abgeschlossen. Seitdem bilde ich mich regelmäßig weiter, um neue Impulse und Ansätze in meine Yogastunden einfließen zu lassen, zum Beispiel aus meinen Weiterbildungen im traumasensiblen Yoga (2018) sowie im Yoga für Schwangere (2020).", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Seit 2018 unterrichte ich Yoga in kleinen Gruppen. Da meine Kurse überwiegend am Abend stattfinden – nach einem oft intensiven Arbeitstag – gestalte ich meine Stunden bewusst ruhig und ausgleichend. Eine harmonische Mischung aus Dehnung, achtsamer Körperarbeit und Atemübungen hilft dabei, Spannungen zu lösen, zur Ruhe zu kommen und neue Energie zu schöpfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich lade dich herzlich ein, meine Yogastunden zu erleben und gemeinsam einen Raum zu schaffen, in dem du zur Ruhe kommen, loslassen und den Alltag bewusst ausklingen lassen kannst.", "type": "text"}]}]	60	2026-03-10 21:31:08.432	2026-03-11 00:20:48.859	\N	1	1	\N	+49 176 49 95 66 45	\N	\N	natalya-kaiser
28	vkm3h619omsgjoaxa7w3ph99	Marion Siems	[{"type": "heading", "level": 2, "children": [{"text": "Expertise & Erfahrung: Deine Begleiterin für ganzheitliche Gesundheit", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Name ist Marion Siems und seit mehr als 50 Jahren begleite ich Menschen auf ihrem Weg zu mehr Gesundheit. Meine Reise begann als Tänzerin, wodurch ich schon früh lernte, Bewegung als Ausdruck von Lebendigkeit zu verstehen. Um dieses Verständnis auf ein medizinisches Fundament zu stellen, entschied ich mich für die Ausbildung zur Krankengymnastin.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In jahrzehntelanger Arbeit in Kliniken und Praxen durfte ich erleben, wie heilsam Bewegung selbst dort wirkt, wo die seelische Belastung sehr groß ist. Durch zahlreiche Fortbildungen in Methoden wie Brain-Gym oder Feldenkrais habe ich ein breites Wissen aufgebaut, das ich seit über 30 Jahren in eigenen Kursen und Praxen weitergebe. Heute freue ich mich darauf, dich im Rahmen von BodyBalance am Campus mit Herz und Verstand auf deinem Weg zu mehr innerer Balance zu begleiten.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	220	2026-02-22 19:02:20.901	2026-03-15 11:12:17.177	\N	1	1	\N	+49 171 356 40 09	marionsiems@3llop.de	\N	marion-siems
79	tzkkauge53g71s3ub9l382qv	Melvin Aichlseder	[{"type": "paragraph", "children": [{"text": "Moin, ich bin Melvin (24), ausgebildeter Sport- und Fitnesskaufmann sowie zertifizierter Fitnesstrainer und Übungsleiter. Durch meine jahrelange praktische Erfahrung im Training sowie mein 1,5-jähriges Studium der Physiotherapie verbinde ich fundiertes Wissen über Bewegung, Training und Körpermechanik. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich biete in der BodyBalance Personal Training und Massagen an, mit dem Fokus darauf, Menschen dabei zu helfen, ihre Leistungsfähigkeit zu steigern, Beschwerden vorzubeugen und langfristig gesund und fit zu bleiben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meldet euch gerne über Instagram: Melvin.caspr oder telefonisch: 0173/4790297 ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich auf euch 💪🏼", "type": "text"}]}]	450	2026-03-01 16:14:06.504	2026-03-15 12:24:23.295	\N	1	1	\N	+49 173 4790297	\N	\N	melvin-aichlseder
77	v12sv7kdlre6hh9bgngd1zp2	Elena Jost	[{"type": "heading", "level": 2, "children": [{"text": "Beraterin für Aromatherapie & Yogalehrerin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich begleite gesundheitsbewusste, präventionsorientierte Frauen ab 30 auf ihrem Weg zu mehr Balance, innerer Ruhe und nachhaltiger Gesundheit – mit fundierter Aromatherapie und entspannungsorientiertem Yoga.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein eigener Weg begann im Controlling großer Unternehmen – leistungsorientiert, strukturiert, erfolgreich. Bis mein Körper mir deutlich zeigte, dass Dauerstress seinen Preis hat. Ich war ausgebrannt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In dieser Phase erinnerte ich mich an meinen Kindheitstraum, Ärztin zu werden – um Menschen zu helfen. Gleichzeitig begegnete ich den ätherischen Ölen. Ihre Wirkung hat mich tief beeindruckt. Mit ihrer Unterstützung fand ich Schritt für Schritt zurück in meine Kraft – körperlich wie emotional.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich bin überzeugt: Viele körperliche Beschwerden entstehen über Jahre durch Stress und innere Belastungen. Wenn der Körper Symptome zeigt, ist es oft schon spät. Deshalb ist Prävention für mich eine Herzensangelegenheit.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Meine Mission", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Die Natur ist unsere erste Apotheke.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ätherische Öle können das Nervensystem regulieren, das Immunsystem stärken und den Schlaf verbessern – wenn sie individuell, fachkundig und verantwortungsvoll eingesetzt werden.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meiner Arbeit verbinde ich wissenschaftlich fundierte Aromatherapie (Ausbildung u.a. am Aromatherapy Institute Paris und bei der Aroma Education Institut in Paris) mit über 25 Jahren eigener Yoga-Erfahrung und einer Yogalehrerausbildung bei Yoga Vidya e.V.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Klientinnen schätzen besonders:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "die liebevolle Atmosphäre", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "die verständliche Vermittlung komplexer Zusammenhänge", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "spürbare Entspannung und besseren Schlaf", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "praxisnahe DIY-Anwendungen für Zuhause", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Eine Teilnehmerin schrieb nach einem Workshop:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "„Wir sind jetzt bestens ausgerüstet für unser Immunsystem – und das Highlight war die Herstellung unserer eigenen Produkte.“", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Nach einer Aroma-Massage berichtete eine Kundin:", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "„Nach einer schweren Woche war das die pure Entspannung. Ich habe die ganze Nacht tief geschlafen und bin morgens erholt aufgewacht.“", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Mein Angebot bei BodyBalance", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Aromatherapie Einzelberatung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Erstberatung (2 Stunden, ausführliche Anamnese)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Folgeberatungen (60 Minuten)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Individuelle Pakete möglich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Vor Ort oder online", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Workshops & Specials", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Immunsystem stärken", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Aromatherapie & Entspannung", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "und mehr", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "AromaYoga", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Entspannungsorientierter Yogakurs in Kombination mit gezielt eingesetzten ätherischen Ölen zur Stressregulation. ", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Aroma-Massagen", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Tiefenentspannende Anwendungen zur Regulation des Nervensystems und Förderung der Regeneration.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Ziel ist es, Frauen dabei zu unterstützen, frühzeitig auf die Signale ihres Körpers zu hören, Stress bewusst zu regulieren und ihre Gesundheit nachhaltig zu stärken – sanft, natürlich und wirksam.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich darauf, dich auf deinem Weg zu mehr Balance begleiten zu dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	37	2026-03-01 15:20:31.98	2026-03-14 18:33:21.236	\N	1	1	\N	\N	\N	\N	elena-jost
173	qaacgv4xqqlhl9bm0t2vcolo	Cordula Nemitz	[{"type": "heading", "level": 2, "children": [{"text": "Deine Begleiterin für innere und äußere Harmonie", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Name ist Cordula Nemitz und meine Leidenschaft gilt der ganzheitlichen Entspannung und Pflege. Mit „MAGO zeitlos schön“ habe ich einen Ort geschaffen, an dem du dich vollkommen fallen lassen kannst. Als Expertin für Kosmetik und Reiki ist es mein Ziel, dich nicht nur äußerlich zum Strahlen zu bringen, sondern dir auch energetisch zu neuer Kraft zu verhelfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich glaube fest daran, dass Heilung und Schönheit dort entstehen, wo wir uns Zeit für uns selbst nehmen. In meinen Räumen in Bönningstedt und nun auch direkt im BodyBalance in Norderstedt begleite ich dich mit viel Einfühlungsvermögen und langjähriger Erfahrung auf deinem Weg zu mehr Wohlbefinden. Ich freue mich darauf, dich kennenzulernen und dir deine persönliche Auszeit zu gestalten.", "type": "text"}]}]	600	2026-03-15 18:04:39.395	2026-03-16 08:15:24.624	2026-03-16 08:15:24.743	1	1	\N	+49 0162 23 69 026	cordula@mago-zeitlos-schön.de	https://www.mago-zeitlos-schoen.de/	cordula-nemitz
97	w7zj8022qscpsqgewavyur2b	Carmen Sinkovicz	[{"type": "paragraph", "children": [{"text": "Moin, ich bin Carmen, Geschäftsführerin und Gründerin der BodyBalance Norderstedt. Und wie der Name es schon sagt, geht es in der BodyBalance um deinen Körper.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Sich wohlzufühlen ist kein Glücksspiel. Für mich war es eine bewusste Entscheidung. Ich verließ meinen alten Job um neue Wege zu gehen. Mein erster Weg führte mich zu einer gesünderen Ernährung und zum Yoga. Es folgten die Yogalehrer Ausbildung, Weiterbildung zu „Traumasensibles Yoga (TSY ingradual®) im Yogaunterricht und in der Psychotherapie“ sowie die Ausbildung in Shiatsu, Ayurveda und die Sexualität des Menschen. Mich hat der Menschliche Körper schon immer interessiert und einmal angefangen, gibt es jetzt kein STOPP mehr.", "type": "text"}]}]	1	2026-02-21 15:13:08.784	2026-03-08 18:06:21.621	2026-03-08 18:06:21.767	1	1	\N	+49 1511 7690225	carmen@bodybalance-norderstedt.de	bodybalance-norderstedt.de	carmen-sinkovicz
70	nx11qhiy16azkzqkgs2mvhs5	Carolin Meyer-Reißmann	[{"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Mentorin für Heilenergiearbeit und Jenseitskontakte", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich bin Carolin und 39 Jahre. Ich begleite dich als Mentorin für Heilenergiearbeit und Jenseitskontakte– mit einer tiefen Verbindung zur geistigen Welt, zu deiner Seele und zu den Themen, die in deinem Leben gesehen werden möchten. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "2023 wurde mir durch den Tod meiner Mutter das Tor zu geistigen Welt geöffnet. Seit dem arbeite ich als Portalöffnerin für deine Seelenkraft. Durch mich und die Verbindung mit der geistigen Welt gehst du in deine tiefe Heilung, in deine Erinnerung. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich begleite Menschen dabei, sich mit ihrer inneren Wahrheit zu verbinden und Heilung zu finden. Ich übermittle dir Botschaften aus der geistigen Welt durch eine bildliche Sprache. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meiner Arbeit fließen Intuition, Energiearbeit und liebevolle Führung aus der geistigen Welt zusammen. Mein Herzensanliegen ist es, dich daran zu erinnern, wer du WIRKLICH bist – frei, verbunden und getragen. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wie mache ich das: ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich verbinde mich mit dir und deiner Seele durch Atmung und energetischer Berührung. Ich fühle dich und deine Themen/Krankheiten ohne das du mit mir sprechen musst. Die geistige Welt unterstützt diese Reise und dadurch bekomme ich Bilder und kann dich zu deinen tiefen Themen begleiten und deine Seele und somit dich in Heilung bringen.", "type": "text"}]}]	500	2026-02-28 17:26:10.063	2026-03-10 20:34:18.924	\N	1	1	\N	\N	\N	\N	carolin-meyer-reissmann
176	okx4k0c9uplw6i5bgtqutwlp	Andrea Riebau	[{"type": "paragraph", "children": [{"text": "Seit Kindheitstagen dem Sport verbunden, habe ich meine Leidenschaft zum Beruf gemacht.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich liebe es Menschen die Freude an der Bewegung zu vermitteln und unterstütze sie gern auf ihrem Weg zu mehr Wohlgefühl und Leichtigkeit. Als Gesundheitscoach und Personal Trainerin arbeite ich gern im 1:1-Coaching und begleite den persönlichen Weg zu einem nachhaltigen Gesundheitsverhalten. Meine eigene Motivation: Durch regelmäßige Bewegung, Training und gesunde Ernährung bleibe ich bis ins hohe Alter fit, vital und vor allem selbstständig im Alltag.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dafür brenne ich und lasse den Funken gern an meine Coachees und Teilnehmenden überspringen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In der BodyBalance biete ich zur Zeit Yoga und Functional Fitness an. ", "type": "text"}]}]	15	2026-03-01 15:17:13.611	2026-03-17 23:20:25.596	2026-03-17 23:20:25.627	1	1	\N	\N	andrea.riebau@yahoo.de	\N	andrea-riebau
24	r9zpqdqtca5tdmhx5qkdblvv	Steffi Bellwon	[{"type": "paragraph", "children": [{"text": "Dass Bewegung uns guttut wissen wir alle. Dies auch im Alltag kontinuierlich umzusetzen, fällt  mitunter recht schwer. So jedenfalls ging es mir viele Jahre bis ich 2016 zum Yoga kam. Seitdem hat sich mein Leben positiv verändert: Weg vom Höher, Schneller, Weiter hin zum Loslassen, Entspannen, eigene Grenzen achten.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Das Zusammenspiel aus Bewegung, Dehnung und Haltung, Anspannung und Entspannung beim Yoga in Verbindung mit tiefem Atem und Meditation hält nicht nur deinen Körper gesund und aktiv, sondern mobilisiert frische Energien, führt zu einer inneren Gelassenheit und somit auch zum Stressabbau. Yoga bringt Achtsamkeit und harmonisiert Körper, Geist und Seele.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga ist ein wunderbarer Ausgleich zum Alltag, um wieder Kraft zu schöpfen und aufzutanken. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dich erwarten in meinen Yogastunden unterschiedliche Schwerpunkte (z.B. Yoga für den Schulter-Nacken-Bereich/den unteren Rücken/Gleichgewicht//Hüftöffnung u.v.m.), mal ruhig und entspannt, mal kraftvoll und dynamisch, die Intensität bestimmst du natürlich immer selbst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich auf Dich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ausbildungen: Yogalehrerin (642 h) mit Präventionskurszertifizierung, Meditationskursleiterin, Achtsamkeitscoach, Fortbildungsseminare zu Rücken- und Faszienyoga, Mantrayoga", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Stefanie Bellwon", "type": "text"}]}]	80	2026-02-22 18:55:54.032	2026-03-10 20:24:02.741	\N	1	1	\N	+49 151 12367643	supi67@web.de	\N	steffi-bellwon
6	a74nzuhycmsvfdplxvk6xlgk	Alexandra Zervos	[{"type": "heading", "level": 2, "children": [{"text": "Über mich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Gefühlt schon mein ganzes Leben liebe ich es, mich zu bewegen. Einige Jahre habe ich als Trainerin in Fitness Studios und Vereinen Kurse angeboten. Als ich Mutter wurde, stand als Sportart auf einmal der Spagat zwischen Familie und Beruf im Vordergrund und er hielt mich ganz schön auf Trab. Ich ging auf die Suche nach einer Verbindung zwischen körperlichem und mentalem Ausgleich. Spontan habe ich Yoga ausprobiert und es hat schnell gefunkt.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich erinnere mich noch sehr genau, wie ich nach meinen ersten Yoga Stunden erfüllt war von einem Gefühl der inneren Ruhe und körperlichen Ausgeglichenheit. Mich packte die Neugier tiefer einzusteigen und ich entschied ich mich für eine 3-jährige Yogalehrer Ausbildung. Seit 2019 unterrichte ich begeistert und habe Yoga fest in meinem Leben verankert.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Was erwartet dich bei mir?", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Stunden sind geprägt von Körper-, Atem- und Entspannungsübungen, die dich physisch und mental in dein Gleichgewicht bringen können. Sie sprechen deine Flexibilität und Kraft an, immer mit dem Blick darauf, was dir ganz persönlich guttut.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Hatha-Yoga Stunden gestalte ich als Zeit für dich als Oase in einem bewegten Alltag.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Falls du dich angesprochen fühlst, würde ich mich freuen, dich in einer meiner Stunden herzlich willkommen heißen zu dürfen!", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Präsenz: Donnerstags, 18.45 – 20:00 Uhr (Oststraße 73c, 22844 Norderstedt)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Online: Dienstags, 19:15 – 20:30 Uhr (über MS Teams)", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Alexandra Zervos", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Zertifizierte Hatha-Yoga Lehrerin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ausbildung im traumasensiblen Yoga", "type": "text"}]}]	10	2026-02-22 18:39:22.416	2026-03-10 19:56:07.293	\N	1	1	\N	+49 173 600 1784	alexandra.zervos@gmx.de	\N	alexandra-zervos
138	r9zpqdqtca5tdmhx5qkdblvv	Steffi Bellwon	[{"type": "paragraph", "children": [{"text": "Dass Bewegung uns guttut wissen wir alle. Dies auch im Alltag kontinuierlich umzusetzen, fällt  mitunter recht schwer. So jedenfalls ging es mir viele Jahre bis ich 2016 zum Yoga kam. Seitdem hat sich mein Leben positiv verändert: Weg vom Höher, Schneller, Weiter hin zum Loslassen, Entspannen, eigene Grenzen achten.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Das Zusammenspiel aus Bewegung, Dehnung und Haltung, Anspannung und Entspannung beim Yoga in Verbindung mit tiefem Atem und Meditation hält nicht nur deinen Körper gesund und aktiv, sondern mobilisiert frische Energien, führt zu einer inneren Gelassenheit und somit auch zum Stressabbau. Yoga bringt Achtsamkeit und harmonisiert Körper, Geist und Seele.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga ist ein wunderbarer Ausgleich zum Alltag, um wieder Kraft zu schöpfen und aufzutanken. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dich erwarten in meinen Yogastunden unterschiedliche Schwerpunkte (z.B. Yoga für den Schulter-Nacken-Bereich/den unteren Rücken/Gleichgewicht//Hüftöffnung u.v.m.), mal ruhig und entspannt, mal kraftvoll und dynamisch, die Intensität bestimmst du natürlich immer selbst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich freue mich auf Dich", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ausbildungen: Yogalehrerin (642 h) mit Präventionskurszertifizierung, Meditationskursleiterin, Achtsamkeitscoach, Fortbildungsseminare zu Rücken- und Faszienyoga, Mantrayoga", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Stefanie Bellwon", "type": "text"}]}]	80	2026-02-22 18:55:54.032	2026-03-10 20:24:02.741	2026-03-10 20:24:02.852	1	1	\N	+49 151 12367643	supi67@web.de	\N	steffi-bellwon
132	v537rcnznik26wfeho7dkz78	Kerstin Aden	[{"type": "paragraph", "children": [{"text": "Namastè – mein Name ist Kerstin. Ich bin Yogalehrerin mit mehr als 840 Aus- & Weiterbildungsstunden, habe den Reiki-Meistergrad und verfüge über die Kunst des Besprechens (Warzen, Gürtelrosen etc.). Ich bin dankbar, dass ich dich durch Yoga, Reiki und/oder das Besprechen darin unterstützen darf, deine Selbstheilungskräfte zu aktivieren und in deine Mitte zu kommen. Yoga hat einen festen Platz in meinem Leben und hält mich in der Balance. Diese Balance biete ich auch dir an.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "„Jeder Mensch kann Yoga üben, solange er atmet.“, hat der indische Yogalehrer Sri Patthabi Jois gesagt. Ich teile seine Meinung und finde: Wer atmen kann, kann auch ganzheitliches Yoga praktizieren – und genau so unterrichte ich Yoga. Yoga ist kein Sport und keine Gymnastik, sondern eine uralte ganzheitliche Methode zur Förderung einer besseren Körperwahrnehmung und Verbundenheit mit sich selbst. Yoga spricht gleichzeitig Körper und Geist an und zielt auf die Harmonisierung und Balance der körperlichen, geistigen und seelischen Selbstregulation des Menschen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Das Gefühl, immer perfekt funktionieren zu müssen, um den beruflichen und alltäglichen Belastungen und Aufgaben gerecht zu werden, kennst du vermutlich auch. Viele Menschen, egal welchen Alters, fühlen sich überlastet und erschöpft, kommen nie richtig zur Ruhe, nie wirklich zu sich und fühlen sich oft unverstanden, unausgeglichen und sowohl körperlich als auch geistig belastet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Gerne möchte ich dich dabei unterstützen, durch Yoga in die achtsame Bewegung, zur Ruhe und zu dir zu kommen. Gemeinsam versuchen wir, eine Balance für dich zu schaffen und den Anforderungen des Alltags dadurch präsenter, beweglicher und gelassener zu begegnen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Du kannst Yoga auch dann praktizieren, wenn du körperliche Beschwerden und/oder Einschränkungen hast. Ich spreche aus eigener Erfahrung! Da Yoga meiner Sichtweise entsprechend für jeden Menschen geeignet ist und sich dir anpassen sollte, brauchst du also nicht zu befürchten, Yoga sei ein rein körperorientiertes Sportprogramm, das nur für besonders gelenkige, schlanke, sportliche, fitte, gesunde und junge Menschen geeignet ist. Wirf dieses Vorurteil bitte gerne über Bord, probiere dich aus, lasse dich auf ganzheitliches Yoga ein & lerne dich selbst besser kennen. Ich freue mich auf dich und unsere gemeinsame Yoga-Reise!", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Om Shanti,", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Kerstin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Zertifizierte Ausbildungen & Weiterbildungen (840+ Stunden im Yogabereich):", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Yogalehrerin nach zweijähriger Ausbildung (Hatha Yoga)", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Yoga-Nidra-Lehrerin", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Yogalehrerin & Übungsleiterin für Senioren (Yoga auf dem Stuhl & auf der Matte)", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Yogalehrerin für Jugendliche • Lehrerin für Tiefenentspannung", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Trainerin für Faszien Yoga • Trainerin für Yin Yoga", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Trainerin für Meditation und Achtsamkeit", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Reiki-Meistergrad", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Die Kunst des Besprechens (Warzen, Gürtelrosen etc.)", "type": "text"}]}]}]	50	2026-02-22 18:50:32.725	2026-03-10 20:04:36.551	2026-03-10 20:04:36.654	1	1	\N	\N	kerstinaden@gmx.de	\N	kerstin-aden
26	tjjjppe777c8y6qn3iiyqr9o	Hanno Nörenberg	[{"type": "paragraph", "children": [{"text": "Mein Name ist Hanno Nörenberg und ich lebe meine Berufung als Entspannungstherapeut, Yoga-Kursleiter und zertifizierter SonarBody-Practitioner. Seit vielen Jahren zeichnet mich die Gabe aus, Menschen durch tiefgreifende familiäre oder emotionale Krisen zu begleiten.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Weg ist geprägt von der Überzeugung, dass Heilung dort beginnt, wo der Atem der Seele das wahre Potenzial freisetzt. Ich arbeite ohne künstliche Methoden – authentisch, ehrlich und mit Herzblut. Ob in Lebenskrisen, bei Konflikten oder auf der Suche nach deiner wahren Bestimmung: Ich stehe dir mit Empathie und fachlichem Rückhalt zur Seite, um gemeinsam Schritte in eine neue, gelassene Zeit zu gehen.", "type": "text"}]}]	210	2026-02-22 18:59:23.9	2026-03-17 22:55:08.265	\N	1	1	\N	+49 160 99517050	info@impulse-die-bewegen.net	www.impulse-die-bewegen.net	hanno-noerenberg
174	tjjjppe777c8y6qn3iiyqr9o	Hanno Nörenberg	[{"type": "paragraph", "children": [{"text": "Mein Name ist Hanno Nörenberg und ich lebe meine Berufung als Entspannungstherapeut, Yoga-Kursleiter und zertifizierter SonarBody-Practitioner. Seit vielen Jahren zeichnet mich die Gabe aus, Menschen durch tiefgreifende familiäre oder emotionale Krisen zu begleiten.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Weg ist geprägt von der Überzeugung, dass Heilung dort beginnt, wo der Atem der Seele das wahre Potenzial freisetzt. Ich arbeite ohne künstliche Methoden – authentisch, ehrlich und mit Herzblut. Ob in Lebenskrisen, bei Konflikten oder auf der Suche nach deiner wahren Bestimmung: Ich stehe dir mit Empathie und fachlichem Rückhalt zur Seite, um gemeinsam Schritte in eine neue, gelassene Zeit zu gehen.", "type": "text"}]}]	210	2026-02-22 18:59:23.9	2026-03-17 22:55:08.265	2026-03-17 22:55:08.301	1	1	\N	+49 160 99517050	info@impulse-die-bewegen.net	www.impulse-die-bewegen.net	hanno-noerenberg
167	tooag558ccn55cy4lb0xlxok	Antje Hieke	[{"type": "heading", "level": 2, "children": [{"text": "Heilpraktikerin und Physiotherapeutin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Name ist Antje Hieke und ich verstehe Heilung als einen Prozess, der in der Stille und Achtsamkeit seinen Ursprung findet. Als Physiotherapeutin und Expertin für Craniosacrale Osteopathie ist es mir ein Herzensanliegen, Menschen auf ihrem Weg zu mehr Wohlbefinden zu begleiten.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Aus dem Bewusstsein heraus, dass unser Körper über eine enorme Kraft zur Selbstregulation verfügt, biete ich dir in meiner Praxis einen Raum für bewusste Wahrnehmung und Regeneration. Ich nehme mir die Zeit, gemeinsam mit dir die Methoden zu finden, die deine Lebensqualität am besten fördern – sei es durch sanfte Berührung, heilende Klänge oder klassische Physiotherapie. Ich freue mich darauf, dich im Rahmen von BodyBalance am Campus begrüßen zu dürfen.", "type": "text"}]}]	200	2026-03-15 17:08:06.332	2026-03-18 23:01:51.386	\N	1	1	\N	+49 173 4938350‬	\N	https://craniovital-therapie.de/	antje-hieke
179	tooag558ccn55cy4lb0xlxok	Antje Hieke	[{"type": "heading", "level": 2, "children": [{"text": "Heilpraktikerin und Physiotherapeutin", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Name ist Antje Hieke und ich verstehe Heilung als einen Prozess, der in der Stille und Achtsamkeit seinen Ursprung findet. Als Physiotherapeutin und Expertin für Craniosacrale Osteopathie ist es mir ein Herzensanliegen, Menschen auf ihrem Weg zu mehr Wohlbefinden zu begleiten.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Aus dem Bewusstsein heraus, dass unser Körper über eine enorme Kraft zur Selbstregulation verfügt, biete ich dir in meiner Praxis einen Raum für bewusste Wahrnehmung und Regeneration. Ich nehme mir die Zeit, gemeinsam mit dir die Methoden zu finden, die deine Lebensqualität am besten fördern – sei es durch sanfte Berührung, heilende Klänge oder klassische Physiotherapie. Ich freue mich darauf, dich im Rahmen von BodyBalance am Campus begrüßen zu dürfen.", "type": "text"}]}]	200	2026-03-15 17:08:06.332	2026-03-18 23:01:51.386	2026-03-18 23:01:51.421	1	1	\N	+49 173 4938350‬	\N	https://craniovital-therapie.de/	antje-hieke
182	dqn8ox3orozbqqff79sxoluf	Wiebke Steinbeck	[{"type": "paragraph", "children": [{"text": "Ich bin energetische Heilerin, Körpertherapeutin und Bewusstseinscoach und begleite Menschen dabei, wieder in Verbindung mit sich selbst zu kommen und ihr inneres Gleichgewicht zu stärken.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Mein Angebot", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meiner Arbeit verbinde ich energetisches und geistiges Heilen mit schamanischen Methoden, Herzarbeit, Klang und achtsamer Körperarbeit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ein Teil meiner Arbeit ist das Lesen im morphischen Feld, wodurch tiefere Zusammenhänge, innere Themen und unbewusste Muster sichtbar werden können.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "So entsteht eine ganzheitliche Begleitung, die Körper, Geist und Seele einbezieht.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Meine Arbeitsweise", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Arbeit ist intuitiv, achtsam und individuell.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich verbinde energetische Prozesse mit Körperwahrnehmung und innerer Klärung, sodass Veränderung nicht nur verstanden, sondern auch gespürt werden kann.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Arbeit basiert auf einer feinen intuitiven Wahrnehmung und einem tiefen Gespür für innere Prozesse.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dadurch können auch unbewusste Themen und Zusammenhänge sichtbar werden.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ausbildung & Hintergrund", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich habe über viele Jahre Ausbildungen im Bereich energetisches Heilen, schamanische Heilmethoden sowie Körper- und Klangtherapie absolviert.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dazu gehören unter anderem:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Master Heiler-Ausbildung (ONARIS – Akademie für Heilung und Bewusstsein)", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "HUNA – Hawaiianischer Schamanismus", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Duale Heiltherapie, Heilmassage sowie Körper- und Klangtherapie (Body & Soul Academy)", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Ich bilde mich kontinuierlich weiter und lasse meine Erfahrungen in meine Arbeit einfließen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Mir ist wichtig", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "eine ruhige und geschützte Atmosphäre", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "eine wertschätzende Begleitung auf Augenhöhe", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Raum für deinen eigenen Prozess", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Ich freue mich ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "dich ein Stück auf deinem Weg begleiten zu dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wiebke ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	230	2026-02-22 19:05:12.04	2026-03-20 18:55:47.559	2026-03-20 18:55:47.597	1	1	\N	+49 174 308 54 37	wiebke.steinbeck@outlook.de	wiebke-steinbeck.com	wiebke-steinbeck
30	dqn8ox3orozbqqff79sxoluf	Wiebke Steinbeck	[{"type": "paragraph", "children": [{"text": "Ich bin energetische Heilerin, Körpertherapeutin und Bewusstseinscoach und begleite Menschen dabei, wieder in Verbindung mit sich selbst zu kommen und ihr inneres Gleichgewicht zu stärken.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Mein Angebot", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meiner Arbeit verbinde ich energetisches und geistiges Heilen mit schamanischen Methoden, Herzarbeit, Klang und achtsamer Körperarbeit.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ein Teil meiner Arbeit ist das Lesen im morphischen Feld, wodurch tiefere Zusammenhänge, innere Themen und unbewusste Muster sichtbar werden können.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "So entsteht eine ganzheitliche Begleitung, die Körper, Geist und Seele einbezieht.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Meine Arbeitsweise", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Arbeit ist intuitiv, achtsam und individuell.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich verbinde energetische Prozesse mit Körperwahrnehmung und innerer Klärung, sodass Veränderung nicht nur verstanden, sondern auch gespürt werden kann.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Meine Arbeit basiert auf einer feinen intuitiven Wahrnehmung und einem tiefen Gespür für innere Prozesse.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dadurch können auch unbewusste Themen und Zusammenhänge sichtbar werden.", "type": "text"}]}, {"type": "heading", "level": 2, "children": [{"text": "Ausbildung & Hintergrund", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich habe über viele Jahre Ausbildungen im Bereich energetisches Heilen, schamanische Heilmethoden sowie Körper- und Klangtherapie absolviert.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Dazu gehören unter anderem:", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Master Heiler-Ausbildung (ONARIS – Akademie für Heilung und Bewusstsein)", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "HUNA – Hawaiianischer Schamanismus", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Duale Heiltherapie, Heilmassage sowie Körper- und Klangtherapie (Body & Soul Academy)", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "Ich bilde mich kontinuierlich weiter und lasse meine Erfahrungen in meine Arbeit einfließen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Mir ist wichtig", "type": "text"}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "eine ruhige und geschützte Atmosphäre", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "eine wertschätzende Begleitung auf Augenhöhe", "type": "text"}]}]}, {"type": "list", "format": "unordered", "children": [{"type": "list-item", "children": [{"text": "Raum für deinen eigenen Prozess", "type": "text"}]}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}, {"type": "heading", "level": 3, "children": [{"text": "Ich freue mich ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "dich ein Stück auf deinem Weg begleiten zu dürfen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Wiebke ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "", "type": "text"}]}]	230	2026-02-22 19:05:12.04	2026-03-20 18:55:47.559	\N	1	1	\N	+49 174 308 54 37	wiebke.steinbeck@outlook.de	wiebke-steinbeck.com	wiebke-steinbeck
189	sa5aji18bfznxaweckhyawlm	Kati Aßmann-Walter	[{"type": "paragraph", "children": [{"text": "Hallo! Ich bin Kati.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Vor meiner Ausbildung zur Yogalehrerin habe ich in meinen besuchten Kursen gelernt und vor allem gespürt, dass Yoga weit mehr kann als nur körperliche Übungen. Yoga ist ein Weg, um innere Ruhe und Balance zu finden. Yoga ist die uralte Praxis, die Körper, Geist und Seele miteinander verbindet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein anstrengender und stressgeplagter Berufsalltag veranlasst mich dazu, einen Weg zu gehen, um mich nicht selbst zu verlieren. Und ich befinde mich auf diesen Weg. Denn durch das Halten der Asanas, des Atems und der Meditation nehme ich meinen Körper viel bewusster wahr und lasse dadurch meine Spannungen los.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Im heutigen Alltag verliert sich dieses Bewusstsein und wir fühlen uns schnell ausgebrannt und müde.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich möchte meine Erfahrung dieser wertvollen Achtsamkeit gerne an Dich weitergeben und Dich auf Deine Reise zu Dir selbst begleiten. Und das Wunderbare daran ist, Yoga ist für jeden geeignet. Du brauchst also keine Ängste zu haben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meinen Kursen verbinde ich die Ruhe und Tiefe des Yin Yoga mit der sanften Kräftigung des Hatha Yoga. Ich schaffe einen meditativen Raum, in dem du abschalten und ganz bei dir ankommen kannst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Ziel ist es, dass du nicht nur deinen Körper stärkst und dehnst, sondern vor allem neue Energie schöpfst und mehr Gelassenheit für Deinen Alltag findest. Du lernst, innezuhalten und aus der Ruhe Kraft zu tanken.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Schöpfe die Kraft, um gelassener durch Dein Leben zu gehen.", "type": "text"}]}]	40	2026-02-22 18:46:59.23	2026-03-23 19:20:55.984	2026-03-23 19:20:56.018	1	1	\N	+49 1577 136 72 94	yoga-kati@gmx.de	\N	kati-assmann-walter
57	wml0zgntp3yofrdr3cw7czzu	Marvin Hütter	[{"type": "paragraph", "children": [{"text": "Hi ich bin Marv,", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "ich möchte euch nicht damit langweilen warum ich so bin wie ich bin oder warum ich mich entschlossen habe diesen Weg zu gehen. Nein!", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Denn es geht mir um euch. Euch dabei zu helfen, dass es euch besser geht. Das Bewegung und  Entwicklung euch Freude bereiten. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Darum setzte ich mein Wissen und meine Erfahrungen ein, um euch dabei zu unterstützen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Und diesen Wissen setzt sich folgender Massen zusammen :", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Eine Lehre und Karriere als Koch ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Fitnesstrainer Lizenzen A&B", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga Lizenz", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Pilates Lizenz", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Kampfsport ( Boxen, Karate & Iaido )", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich zeige euch Wege, wie ihr beweglicher und stärker werdet. Ihr selbstsicherer und ausgeglichener durch den Tag geht. All das und vielleicht noch mehr.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Also kommt zu unseren Events und in die Kurse und findet für euch das Beste.", "type": "text"}]}]	55	2026-02-28 16:06:47.045	2026-03-21 10:08:58.525	\N	1	1	\N	\N	\N	\N	marvin-huetter
187	wml0zgntp3yofrdr3cw7czzu	Marvin Hütter	[{"type": "paragraph", "children": [{"text": "Hi ich bin Marv,", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "ich möchte euch nicht damit langweilen warum ich so bin wie ich bin oder warum ich mich entschlossen habe diesen Weg zu gehen. Nein!", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Denn es geht mir um euch. Euch dabei zu helfen, dass es euch besser geht. Das Bewegung und  Entwicklung euch Freude bereiten. ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Darum setzte ich mein Wissen und meine Erfahrungen ein, um euch dabei zu unterstützen.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Und diesen Wissen setzt sich folgender Massen zusammen :", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Eine Lehre und Karriere als Koch ", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Fitnesstrainer Lizenzen A&B", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Yoga Lizenz", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Pilates Lizenz", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Kampfsport ( Boxen, Karate & Iaido )", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich zeige euch Wege, wie ihr beweglicher und stärker werdet. Ihr selbstsicherer und ausgeglichener durch den Tag geht. All das und vielleicht noch mehr.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Also kommt zu unseren Events und in die Kurse und findet für euch das Beste.", "type": "text"}]}]	55	2026-02-28 16:06:47.045	2026-03-21 10:08:58.525	2026-03-21 10:08:58.559	1	1	\N	\N	\N	\N	marvin-huetter
15	sa5aji18bfznxaweckhyawlm	Kati Aßmann-Walter	[{"type": "paragraph", "children": [{"text": "Hallo! Ich bin Kati.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Vor meiner Ausbildung zur Yogalehrerin habe ich in meinen besuchten Kursen gelernt und vor allem gespürt, dass Yoga weit mehr kann als nur körperliche Übungen. Yoga ist ein Weg, um innere Ruhe und Balance zu finden. Yoga ist die uralte Praxis, die Körper, Geist und Seele miteinander verbindet.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein anstrengender und stressgeplagter Berufsalltag veranlasst mich dazu, einen Weg zu gehen, um mich nicht selbst zu verlieren. Und ich befinde mich auf diesen Weg. Denn durch das Halten der Asanas, des Atems und der Meditation nehme ich meinen Körper viel bewusster wahr und lasse dadurch meine Spannungen los.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Im heutigen Alltag verliert sich dieses Bewusstsein und wir fühlen uns schnell ausgebrannt und müde.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Ich möchte meine Erfahrung dieser wertvollen Achtsamkeit gerne an Dich weitergeben und Dich auf Deine Reise zu Dir selbst begleiten. Und das Wunderbare daran ist, Yoga ist für jeden geeignet. Du brauchst also keine Ängste zu haben.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "In meinen Kursen verbinde ich die Ruhe und Tiefe des Yin Yoga mit der sanften Kräftigung des Hatha Yoga. Ich schaffe einen meditativen Raum, in dem du abschalten und ganz bei dir ankommen kannst.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Mein Ziel ist es, dass du nicht nur deinen Körper stärkst und dehnst, sondern vor allem neue Energie schöpfst und mehr Gelassenheit für Deinen Alltag findest. Du lernst, innezuhalten und aus der Ruhe Kraft zu tanken.", "type": "text"}]}, {"type": "paragraph", "children": [{"text": "Schöpfe die Kraft, um gelassener durch Dein Leben zu gehen.", "type": "text"}]}]	40	2026-02-22 18:46:59.23	2026-03-23 19:20:55.984	\N	1	1	\N	+49 1577 136 72 94	yoga-kati@gmx.de	\N	kati-assmann-walter
\.


--
-- Data for Name: teams_cmps; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.teams_cmps (id, entity_id, cmp_id, component_type, field, "order") FROM stdin;
1	6	9	seo.seo	Seo	1
3	126	10	seo.seo	Seo	1
4	8	11	seo.seo	Seo	1
6	127	12	seo.seo	Seo	1
7	12	13	seo.seo	Seo	1
9	128	14	seo.seo	Seo	1
70	149	91	seo.seo	Seo	1
10	72	15	seo.seo	Seo	1
12	129	16	seo.seo	Seo	1
81	153	95	seo.seo	Seo	1
55	35	45	seo.seo	Seo	1
118	166	143	seo.seo	Seo	1
19	17	21	seo.seo	Seo	1
21	132	22	seo.seo	Seo	1
22	93	23	seo.seo	Seo	1
24	133	24	seo.seo	Seo	1
31	45	29	seo.seo	Seo	1
33	136	30	seo.seo	Seo	1
34	22	31	seo.seo	Seo	1
36	137	32	seo.seo	Seo	1
125	40	153	seo.seo	Seo	1
37	24	33	seo.seo	Seo	1
39	138	34	seo.seo	Seo	1
127	170	154	seo.seo	Seo	1
40	59	35	seo.seo	Seo	1
42	139	36	seo.seo	Seo	1
13	77	17	seo.seo	Seo	1
128	171	157	seo.seo	Seo	1
90	156	116	seo.seo	Seo	1
133	173	163	seo.seo	Seo	1
64	70	51	seo.seo	Seo	1
66	147	52	seo.seo	Seo	1
67	91	53	seo.seo	Seo	1
69	148	54	seo.seo	Seo	1
46	28	39	seo.seo	Seo	1
97	158	127	seo.seo	Seo	1
58	66	47	seo.seo	Seo	1
106	162	134	seo.seo	Seo	1
61	79	49	seo.seo	Seo	1
109	163	135	seo.seo	Seo	1
25	84	25	seo.seo	Seo	1
115	165	137	seo.seo	Seo	1
177	189	192	seo.seo	Seo	1
178	189	193	seo.seo	Seo	2
43	26	37	seo.seo	Seo	1
136	174	165	seo.seo	Seo	1
119	167	148	seo.seo	Seo	1
145	179	175	seo.seo	Seo	1
49	30	41	seo.seo	Seo	1
154	182	180	seo.seo	Seo	1
28	57	27	seo.seo	Seo	1
166	187	186	seo.seo	Seo	1
16	15	19	seo.seo	Seo	1
168	15	187	seo.seo	Seo	2
\.


--
-- Data for Name: up_permissions; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.up_permissions (id, document_id, action, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	ts242cu1f79s4cxxilzijcrd	plugin::users-permissions.auth.logout	2026-02-05 14:54:16.94	2026-02-05 14:54:16.94	2026-02-05 14:54:16.943	\N	\N	\N
2	kngusrerlw2gcz27yn93dqy1	plugin::users-permissions.user.me	2026-02-05 14:54:16.94	2026-02-05 14:54:16.94	2026-02-05 14:54:16.945	\N	\N	\N
3	zmwo5ermpeb1zhe6l076rmg2	plugin::users-permissions.auth.changePassword	2026-02-05 14:54:16.94	2026-02-05 14:54:16.94	2026-02-05 14:54:16.948	\N	\N	\N
4	x4b160azgc0rd067mxg8k3ls	plugin::users-permissions.auth.callback	2026-02-05 14:54:17.042	2026-02-05 14:54:17.042	2026-02-05 14:54:17.043	\N	\N	\N
5	a0id387sqchitk8w9cpiqnd5	plugin::users-permissions.auth.connect	2026-02-05 14:54:17.042	2026-02-05 14:54:17.042	2026-02-05 14:54:17.044	\N	\N	\N
6	k1kcmok3idpngd8o0u2s7tp6	plugin::users-permissions.auth.forgotPassword	2026-02-05 14:54:17.042	2026-02-05 14:54:17.042	2026-02-05 14:54:17.046	\N	\N	\N
7	f9s26zkh9mupdlno70fc3c4r	plugin::users-permissions.auth.resetPassword	2026-02-05 14:54:17.042	2026-02-05 14:54:17.042	2026-02-05 14:54:17.047	\N	\N	\N
8	gvp2rxffxcui6x1wqoeks019	plugin::users-permissions.auth.register	2026-02-05 14:54:17.042	2026-02-05 14:54:17.042	2026-02-05 14:54:17.049	\N	\N	\N
9	dnfo064rqdb62k8lt356r30q	plugin::users-permissions.auth.emailConfirmation	2026-02-05 14:54:17.042	2026-02-05 14:54:17.042	2026-02-05 14:54:17.05	\N	\N	\N
10	nc16yyloep2g8mqrory763kh	plugin::users-permissions.auth.sendEmailConfirmation	2026-02-05 14:54:17.042	2026-02-05 14:54:17.042	2026-02-05 14:54:17.051	\N	\N	\N
11	ve7r9su1bs6c1zjqxthi0s9s	plugin::users-permissions.auth.refresh	2026-02-05 14:54:17.042	2026-02-05 14:54:17.042	2026-02-05 14:54:17.052	\N	\N	\N
14	vnnhxgxg1k2owtioe8u9zkzs	plugin::users-permissions.user.find	2026-02-06 17:08:17.002	2026-02-06 17:08:17.002	2026-02-06 17:08:17.003	\N	\N	\N
21	leyqytprxfdz2s9p7mls1jtw	api::homepage.homepage.find	2026-02-16 17:58:18.15	2026-02-16 17:58:18.15	2026-02-16 17:58:18.151	\N	\N	\N
22	im0a40uxkl88evws7zmyphef	api::service.service.find	2026-02-21 13:53:49.202	2026-02-21 13:53:49.202	2026-02-21 13:53:49.203	\N	\N	\N
23	zug1uvcqrcu19eqa88zt95sk	api::service.service.findOne	2026-02-21 13:53:49.202	2026-02-21 13:53:49.202	2026-02-21 13:53:49.204	\N	\N	\N
24	qalssbr7fbysj7khawjhd32p	api::team.team.find	2026-02-21 15:13:48.171	2026-02-21 15:13:48.171	2026-02-21 15:13:48.173	\N	\N	\N
25	srwohlsu6434wum7nac8jpwn	api::team.team.findOne	2026-02-21 15:13:48.171	2026-02-21 15:13:48.171	2026-02-21 15:13:48.174	\N	\N	\N
26	v0jvm3vbogf48bg6xa56wi23	api::contact.contact.find	2026-02-21 15:53:01.87	2026-02-21 15:53:01.87	2026-02-21 15:53:01.871	\N	\N	\N
27	mv72r21exxitqxpq184ovf41	api::imprint.imprint.find	2026-02-21 16:27:02.401	2026-02-21 16:27:02.401	2026-02-21 16:27:02.402	\N	\N	\N
28	cacy72v5mffya7caap0jyx9n	api::privacy.privacy.find	2026-02-21 16:27:02.401	2026-02-21 16:27:02.401	2026-02-21 16:27:02.402	\N	\N	\N
29	nz1t6ol4put1q7m4z7wv0o9j	api::schedule-entry.schedule-entry.find	2026-02-22 12:17:57.965	2026-02-22 12:17:57.965	2026-02-22 12:17:57.966	\N	\N	\N
30	jlogl5o5xk3b3mvqvhkiait3	api::schedule-entry.schedule-entry.findOne	2026-02-22 12:17:57.965	2026-02-22 12:17:57.965	2026-02-22 12:17:57.966	\N	\N	\N
31	ti9eb74049c0o9bv7zzs3948	api::global-seo.global-seo.find	2026-03-11 19:45:26.102	2026-03-11 19:45:26.102	2026-03-11 19:45:26.104	\N	\N	\N
\.


--
-- Data for Name: up_permissions_role_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.up_permissions_role_lnk (id, permission_id, role_id, permission_ord) FROM stdin;
1	1	1	1
2	2	1	1
3	3	1	1
4	4	2	1
5	5	2	1
6	6	2	1
7	7	2	1
8	8	2	1
9	10	2	1
10	9	2	2
11	11	2	2
14	14	2	5
21	21	2	7
22	23	2	8
23	22	2	8
24	24	2	9
25	25	2	10
26	26	2	11
27	27	2	12
28	28	2	13
29	29	2	14
30	30	2	15
31	31	2	16
\.


--
-- Data for Name: up_roles; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.up_roles (id, document_id, name, description, type, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
1	uihu1lqp9saix34qzko2gqqi	Authenticated	Default role given to authenticated user.	authenticated	2026-02-05 14:54:16.815	2026-02-05 14:54:16.815	2026-02-05 14:54:16.817	\N	\N	\N
2	vnunjg6shbngtfswn7ahdni7	Public	Default role given to unauthenticated user.	public	2026-02-05 14:54:16.854	2026-03-11 19:48:11.512	2026-02-05 14:54:16.856	\N	\N	\N
\.


--
-- Data for Name: up_users; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.up_users (id, document_id, username, email, provider, password, reset_password_token, confirmation_token, confirmed, blocked, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: up_users_role_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.up_users_role_lnk (id, user_id, role_id, user_ord) FROM stdin;
\.


--
-- Data for Name: upload_folders; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.upload_folders (id, document_id, name, path_id, path, created_at, updated_at, published_at, created_by_id, updated_by_id, locale) FROM stdin;
\.


--
-- Data for Name: upload_folders_parent_lnk; Type: TABLE DATA; Schema: public; Owner: strapi
--

COPY public.upload_folders_parent_lnk (id, folder_id, inv_folder_id, folder_ord) FROM stdin;
\.


--
-- Name: admin_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.admin_permissions_id_seq', 211, true);


--
-- Name: admin_permissions_role_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.admin_permissions_role_lnk_id_seq', 211, true);


--
-- Name: admin_roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.admin_roles_id_seq', 3, true);


--
-- Name: admin_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.admin_users_id_seq', 1, true);


--
-- Name: admin_users_roles_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.admin_users_roles_lnk_id_seq', 1, true);


--
-- Name: components_seo_seos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.components_seo_seos_id_seq', 193, true);


--
-- Name: contacts_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.contacts_cmps_id_seq', 3, true);


--
-- Name: contacts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.contacts_id_seq', 6, true);


--
-- Name: files_folder_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.files_folder_lnk_id_seq', 1, false);


--
-- Name: files_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.files_id_seq', 80, true);


--
-- Name: files_related_mph_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.files_related_mph_id_seq', 809, true);


--
-- Name: global_seos_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.global_seos_cmps_id_seq', 15, true);


--
-- Name: global_seos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.global_seos_id_seq', 6, true);


--
-- Name: homepages_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.homepages_cmps_id_seq', 9, true);


--
-- Name: homepages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.homepages_id_seq', 18, true);


--
-- Name: i18n_locale_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.i18n_locale_id_seq', 1, true);


--
-- Name: imprints_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.imprints_id_seq', 3, true);


--
-- Name: privacies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.privacies_id_seq', 4, true);


--
-- Name: schedule_entries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.schedule_entries_id_seq', 130, true);


--
-- Name: schedule_entries_service_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.schedule_entries_service_lnk_id_seq', 143, true);


--
-- Name: schedule_entries_teacher_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.schedule_entries_teacher_lnk_id_seq', 119, true);


--
-- Name: services_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.services_cmps_id_seq', 203, true);


--
-- Name: services_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.services_id_seq', 156, true);


--
-- Name: services_instructor_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.services_instructor_lnk_id_seq', 365, true);


--
-- Name: strapi_ai_localization_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_ai_localization_jobs_id_seq', 1, false);


--
-- Name: strapi_ai_metadata_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_ai_metadata_jobs_id_seq', 1, false);


--
-- Name: strapi_api_token_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_api_token_permissions_id_seq', 1, false);


--
-- Name: strapi_api_token_permissions_token_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_api_token_permissions_token_lnk_id_seq', 1, false);


--
-- Name: strapi_api_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_api_tokens_id_seq', 3, true);


--
-- Name: strapi_core_store_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_core_store_settings_id_seq', 45, true);


--
-- Name: strapi_database_schema_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_database_schema_id_seq', 34, true);


--
-- Name: strapi_history_versions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_history_versions_id_seq', 1, false);


--
-- Name: strapi_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_migrations_id_seq', 1, false);


--
-- Name: strapi_migrations_internal_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_migrations_internal_id_seq', 7, true);


--
-- Name: strapi_release_actions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_release_actions_id_seq', 1, false);


--
-- Name: strapi_release_actions_release_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_release_actions_release_lnk_id_seq', 1, false);


--
-- Name: strapi_releases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_releases_id_seq', 1, false);


--
-- Name: strapi_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_sessions_id_seq', 134, true);


--
-- Name: strapi_transfer_token_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_transfer_token_permissions_id_seq', 1, false);


--
-- Name: strapi_transfer_token_permissions_token_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_transfer_token_permissions_token_lnk_id_seq', 1, false);


--
-- Name: strapi_transfer_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_transfer_tokens_id_seq', 1, false);


--
-- Name: strapi_webhooks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_webhooks_id_seq', 1, false);


--
-- Name: strapi_workflows_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_workflows_id_seq', 1, false);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_workflows_stage_required_to_publish_lnk_id_seq', 1, false);


--
-- Name: strapi_workflows_stages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_workflows_stages_id_seq', 1, false);


--
-- Name: strapi_workflows_stages_permissions_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_workflows_stages_permissions_lnk_id_seq', 1, false);


--
-- Name: strapi_workflows_stages_workflow_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.strapi_workflows_stages_workflow_lnk_id_seq', 1, false);


--
-- Name: teams_cmps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.teams_cmps_id_seq', 178, true);


--
-- Name: teams_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.teams_id_seq', 189, true);


--
-- Name: up_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.up_permissions_id_seq', 31, true);


--
-- Name: up_permissions_role_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.up_permissions_role_lnk_id_seq', 31, true);


--
-- Name: up_roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.up_roles_id_seq', 2, true);


--
-- Name: up_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.up_users_id_seq', 1, false);


--
-- Name: up_users_role_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.up_users_role_lnk_id_seq', 1, false);


--
-- Name: upload_folders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.upload_folders_id_seq', 1, false);


--
-- Name: upload_folders_parent_lnk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: strapi
--

SELECT pg_catalog.setval('public.upload_folders_parent_lnk_id_seq', 1, false);


--
-- Name: admin_permissions admin_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_permissions
    ADD CONSTRAINT admin_permissions_pkey PRIMARY KEY (id);


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_pkey PRIMARY KEY (id);


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_uq UNIQUE (permission_id, role_id);


--
-- Name: admin_roles admin_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_roles
    ADD CONSTRAINT admin_roles_pkey PRIMARY KEY (id);


--
-- Name: admin_users admin_users_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_pkey PRIMARY KEY (id);


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_pkey PRIMARY KEY (id);


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_uq UNIQUE (user_id, role_id);


--
-- Name: components_seo_seos components_seo_seos_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.components_seo_seos
    ADD CONSTRAINT components_seo_seos_pkey PRIMARY KEY (id);


--
-- Name: contacts_cmps contacts_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.contacts_cmps
    ADD CONSTRAINT contacts_cmps_pkey PRIMARY KEY (id);


--
-- Name: contacts contacts_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT contacts_pkey PRIMARY KEY (id);


--
-- Name: contacts_cmps contacts_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.contacts_cmps
    ADD CONSTRAINT contacts_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: files_folder_lnk files_folder_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_pkey PRIMARY KEY (id);


--
-- Name: files_folder_lnk files_folder_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_uq UNIQUE (file_id, folder_id);


--
-- Name: files files_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_pkey PRIMARY KEY (id);


--
-- Name: files_related_mph files_related_mph_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files_related_mph
    ADD CONSTRAINT files_related_mph_pkey PRIMARY KEY (id);


--
-- Name: global_seos_cmps global_seos_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.global_seos_cmps
    ADD CONSTRAINT global_seos_cmps_pkey PRIMARY KEY (id);


--
-- Name: global_seos global_seos_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.global_seos
    ADD CONSTRAINT global_seos_pkey PRIMARY KEY (id);


--
-- Name: global_seos_cmps global_seos_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.global_seos_cmps
    ADD CONSTRAINT global_seos_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: homepages_cmps homepages_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.homepages_cmps
    ADD CONSTRAINT homepages_cmps_pkey PRIMARY KEY (id);


--
-- Name: homepages homepages_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.homepages
    ADD CONSTRAINT homepages_pkey PRIMARY KEY (id);


--
-- Name: homepages_cmps homepages_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.homepages_cmps
    ADD CONSTRAINT homepages_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: i18n_locale i18n_locale_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.i18n_locale
    ADD CONSTRAINT i18n_locale_pkey PRIMARY KEY (id);


--
-- Name: imprints imprints_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.imprints
    ADD CONSTRAINT imprints_pkey PRIMARY KEY (id);


--
-- Name: privacies privacies_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.privacies
    ADD CONSTRAINT privacies_pkey PRIMARY KEY (id);


--
-- Name: schedule_entries schedule_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries
    ADD CONSTRAINT schedule_entries_pkey PRIMARY KEY (id);


--
-- Name: schedule_entries_service_lnk schedule_entries_service_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_service_lnk
    ADD CONSTRAINT schedule_entries_service_lnk_pkey PRIMARY KEY (id);


--
-- Name: schedule_entries_service_lnk schedule_entries_service_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_service_lnk
    ADD CONSTRAINT schedule_entries_service_lnk_uq UNIQUE (schedule_entry_id, service_id);


--
-- Name: schedule_entries_teacher_lnk schedule_entries_teacher_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_teacher_lnk
    ADD CONSTRAINT schedule_entries_teacher_lnk_pkey PRIMARY KEY (id);


--
-- Name: schedule_entries_teacher_lnk schedule_entries_teacher_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_teacher_lnk
    ADD CONSTRAINT schedule_entries_teacher_lnk_uq UNIQUE (schedule_entry_id, team_id);


--
-- Name: services_cmps services_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services_cmps
    ADD CONSTRAINT services_cmps_pkey PRIMARY KEY (id);


--
-- Name: services_instructor_lnk services_instructor_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services_instructor_lnk
    ADD CONSTRAINT services_instructor_lnk_pkey PRIMARY KEY (id);


--
-- Name: services_instructor_lnk services_instructor_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services_instructor_lnk
    ADD CONSTRAINT services_instructor_lnk_uq UNIQUE (service_id, team_id);


--
-- Name: services services_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_pkey PRIMARY KEY (id);


--
-- Name: services_cmps services_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services_cmps
    ADD CONSTRAINT services_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: strapi_ai_localization_jobs strapi_ai_localization_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_ai_localization_jobs
    ADD CONSTRAINT strapi_ai_localization_jobs_pkey PRIMARY KEY (id);


--
-- Name: strapi_ai_metadata_jobs strapi_ai_metadata_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_ai_metadata_jobs
    ADD CONSTRAINT strapi_ai_metadata_jobs_pkey PRIMARY KEY (id);


--
-- Name: strapi_api_token_permissions strapi_api_token_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_token_permissions
    ADD CONSTRAINT strapi_api_token_permissions_pkey PRIMARY KEY (id);


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_uq UNIQUE (api_token_permission_id, api_token_id);


--
-- Name: strapi_api_tokens strapi_api_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_tokens
    ADD CONSTRAINT strapi_api_tokens_pkey PRIMARY KEY (id);


--
-- Name: strapi_core_store_settings strapi_core_store_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_core_store_settings
    ADD CONSTRAINT strapi_core_store_settings_pkey PRIMARY KEY (id);


--
-- Name: strapi_database_schema strapi_database_schema_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_database_schema
    ADD CONSTRAINT strapi_database_schema_pkey PRIMARY KEY (id);


--
-- Name: strapi_history_versions strapi_history_versions_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_history_versions
    ADD CONSTRAINT strapi_history_versions_pkey PRIMARY KEY (id);


--
-- Name: strapi_migrations_internal strapi_migrations_internal_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_migrations_internal
    ADD CONSTRAINT strapi_migrations_internal_pkey PRIMARY KEY (id);


--
-- Name: strapi_migrations strapi_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_migrations
    ADD CONSTRAINT strapi_migrations_pkey PRIMARY KEY (id);


--
-- Name: strapi_release_actions strapi_release_actions_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_release_actions
    ADD CONSTRAINT strapi_release_actions_pkey PRIMARY KEY (id);


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_uq UNIQUE (release_action_id, release_id);


--
-- Name: strapi_releases strapi_releases_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_releases
    ADD CONSTRAINT strapi_releases_pkey PRIMARY KEY (id);


--
-- Name: strapi_sessions strapi_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_sessions
    ADD CONSTRAINT strapi_sessions_pkey PRIMARY KEY (id);


--
-- Name: strapi_transfer_token_permissions strapi_transfer_token_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions
    ADD CONSTRAINT strapi_transfer_token_permissions_pkey PRIMARY KEY (id);


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_uq UNIQUE (transfer_token_permission_id, transfer_token_id);


--
-- Name: strapi_transfer_tokens strapi_transfer_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_tokens
    ADD CONSTRAINT strapi_transfer_tokens_pkey PRIMARY KEY (id);


--
-- Name: strapi_webhooks strapi_webhooks_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_webhooks
    ADD CONSTRAINT strapi_webhooks_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows strapi_workflows_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows
    ADD CONSTRAINT strapi_workflows_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_uq UNIQUE (workflow_id, workflow_stage_id);


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_uq UNIQUE (workflow_stage_id, permission_id);


--
-- Name: strapi_workflows_stages strapi_workflows_stages_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages
    ADD CONSTRAINT strapi_workflows_stages_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_pkey PRIMARY KEY (id);


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_uq UNIQUE (workflow_stage_id, workflow_id);


--
-- Name: teams_cmps teams_cmps_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.teams_cmps
    ADD CONSTRAINT teams_cmps_pkey PRIMARY KEY (id);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (id);


--
-- Name: teams_cmps teams_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.teams_cmps
    ADD CONSTRAINT teams_uq UNIQUE (entity_id, cmp_id, field, component_type);


--
-- Name: up_permissions up_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_permissions
    ADD CONSTRAINT up_permissions_pkey PRIMARY KEY (id);


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_pkey PRIMARY KEY (id);


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_uq UNIQUE (permission_id, role_id);


--
-- Name: up_roles up_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_roles
    ADD CONSTRAINT up_roles_pkey PRIMARY KEY (id);


--
-- Name: up_users up_users_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_users
    ADD CONSTRAINT up_users_pkey PRIMARY KEY (id);


--
-- Name: up_users_role_lnk up_users_role_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_pkey PRIMARY KEY (id);


--
-- Name: up_users_role_lnk up_users_role_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_uq UNIQUE (user_id, role_id);


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_pkey PRIMARY KEY (id);


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_uq; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_uq UNIQUE (folder_id, inv_folder_id);


--
-- Name: upload_folders upload_folders_path_id_index; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_path_id_index UNIQUE (path_id);


--
-- Name: upload_folders upload_folders_path_index; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_path_index UNIQUE (path);


--
-- Name: upload_folders upload_folders_pkey; Type: CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_pkey PRIMARY KEY (id);


--
-- Name: admin_permissions_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_permissions_created_by_id_fk ON public.admin_permissions USING btree (created_by_id);


--
-- Name: admin_permissions_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_permissions_documents_idx ON public.admin_permissions USING btree (document_id, locale, published_at);


--
-- Name: admin_permissions_role_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_permissions_role_lnk_fk ON public.admin_permissions_role_lnk USING btree (permission_id);


--
-- Name: admin_permissions_role_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_permissions_role_lnk_ifk ON public.admin_permissions_role_lnk USING btree (role_id);


--
-- Name: admin_permissions_role_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_permissions_role_lnk_oifk ON public.admin_permissions_role_lnk USING btree (permission_ord);


--
-- Name: admin_permissions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_permissions_updated_by_id_fk ON public.admin_permissions USING btree (updated_by_id);


--
-- Name: admin_roles_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_roles_created_by_id_fk ON public.admin_roles USING btree (created_by_id);


--
-- Name: admin_roles_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_roles_documents_idx ON public.admin_roles USING btree (document_id, locale, published_at);


--
-- Name: admin_roles_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_roles_updated_by_id_fk ON public.admin_roles USING btree (updated_by_id);


--
-- Name: admin_users_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_users_created_by_id_fk ON public.admin_users USING btree (created_by_id);


--
-- Name: admin_users_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_users_documents_idx ON public.admin_users USING btree (document_id, locale, published_at);


--
-- Name: admin_users_roles_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_users_roles_lnk_fk ON public.admin_users_roles_lnk USING btree (user_id);


--
-- Name: admin_users_roles_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_users_roles_lnk_ifk ON public.admin_users_roles_lnk USING btree (role_id);


--
-- Name: admin_users_roles_lnk_ofk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_users_roles_lnk_ofk ON public.admin_users_roles_lnk USING btree (role_ord);


--
-- Name: admin_users_roles_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_users_roles_lnk_oifk ON public.admin_users_roles_lnk USING btree (user_ord);


--
-- Name: admin_users_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX admin_users_updated_by_id_fk ON public.admin_users USING btree (updated_by_id);


--
-- Name: contacts_component_type_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX contacts_component_type_idx ON public.contacts_cmps USING btree (component_type);


--
-- Name: contacts_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX contacts_created_by_id_fk ON public.contacts USING btree (created_by_id);


--
-- Name: contacts_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX contacts_documents_idx ON public.contacts USING btree (document_id, locale, published_at);


--
-- Name: contacts_entity_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX contacts_entity_fk ON public.contacts_cmps USING btree (entity_id);


--
-- Name: contacts_field_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX contacts_field_idx ON public.contacts_cmps USING btree (field);


--
-- Name: contacts_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX contacts_updated_by_id_fk ON public.contacts USING btree (updated_by_id);


--
-- Name: files_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX files_created_by_id_fk ON public.files USING btree (created_by_id);


--
-- Name: files_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX files_documents_idx ON public.files USING btree (document_id, locale, published_at);


--
-- Name: files_folder_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX files_folder_lnk_fk ON public.files_folder_lnk USING btree (file_id);


--
-- Name: files_folder_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX files_folder_lnk_ifk ON public.files_folder_lnk USING btree (folder_id);


--
-- Name: files_folder_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX files_folder_lnk_oifk ON public.files_folder_lnk USING btree (file_ord);


--
-- Name: files_related_mph_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX files_related_mph_fk ON public.files_related_mph USING btree (file_id);


--
-- Name: files_related_mph_idix; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX files_related_mph_idix ON public.files_related_mph USING btree (related_id);


--
-- Name: files_related_mph_oidx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX files_related_mph_oidx ON public.files_related_mph USING btree ("order");


--
-- Name: files_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX files_updated_by_id_fk ON public.files USING btree (updated_by_id);


--
-- Name: global_seos_component_type_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX global_seos_component_type_idx ON public.global_seos_cmps USING btree (component_type);


--
-- Name: global_seos_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX global_seos_created_by_id_fk ON public.global_seos USING btree (created_by_id);


--
-- Name: global_seos_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX global_seos_documents_idx ON public.global_seos USING btree (document_id, locale, published_at);


--
-- Name: global_seos_entity_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX global_seos_entity_fk ON public.global_seos_cmps USING btree (entity_id);


--
-- Name: global_seos_field_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX global_seos_field_idx ON public.global_seos_cmps USING btree (field);


--
-- Name: global_seos_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX global_seos_updated_by_id_fk ON public.global_seos USING btree (updated_by_id);


--
-- Name: homepages_component_type_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX homepages_component_type_idx ON public.homepages_cmps USING btree (component_type);


--
-- Name: homepages_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX homepages_created_by_id_fk ON public.homepages USING btree (created_by_id);


--
-- Name: homepages_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX homepages_documents_idx ON public.homepages USING btree (document_id, locale, published_at);


--
-- Name: homepages_entity_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX homepages_entity_fk ON public.homepages_cmps USING btree (entity_id);


--
-- Name: homepages_field_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX homepages_field_idx ON public.homepages_cmps USING btree (field);


--
-- Name: homepages_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX homepages_updated_by_id_fk ON public.homepages USING btree (updated_by_id);


--
-- Name: i18n_locale_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX i18n_locale_created_by_id_fk ON public.i18n_locale USING btree (created_by_id);


--
-- Name: i18n_locale_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX i18n_locale_documents_idx ON public.i18n_locale USING btree (document_id, locale, published_at);


--
-- Name: i18n_locale_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX i18n_locale_updated_by_id_fk ON public.i18n_locale USING btree (updated_by_id);


--
-- Name: imprints_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX imprints_created_by_id_fk ON public.imprints USING btree (created_by_id);


--
-- Name: imprints_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX imprints_documents_idx ON public.imprints USING btree (document_id, locale, published_at);


--
-- Name: imprints_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX imprints_updated_by_id_fk ON public.imprints USING btree (updated_by_id);


--
-- Name: privacies_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX privacies_created_by_id_fk ON public.privacies USING btree (created_by_id);


--
-- Name: privacies_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX privacies_documents_idx ON public.privacies USING btree (document_id, locale, published_at);


--
-- Name: privacies_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX privacies_updated_by_id_fk ON public.privacies USING btree (updated_by_id);


--
-- Name: schedule_entries_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX schedule_entries_created_by_id_fk ON public.schedule_entries USING btree (created_by_id);


--
-- Name: schedule_entries_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX schedule_entries_documents_idx ON public.schedule_entries USING btree (document_id, locale, published_at);


--
-- Name: schedule_entries_service_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX schedule_entries_service_lnk_fk ON public.schedule_entries_service_lnk USING btree (schedule_entry_id);


--
-- Name: schedule_entries_service_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX schedule_entries_service_lnk_ifk ON public.schedule_entries_service_lnk USING btree (service_id);


--
-- Name: schedule_entries_teacher_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX schedule_entries_teacher_lnk_fk ON public.schedule_entries_teacher_lnk USING btree (schedule_entry_id);


--
-- Name: schedule_entries_teacher_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX schedule_entries_teacher_lnk_ifk ON public.schedule_entries_teacher_lnk USING btree (team_id);


--
-- Name: schedule_entries_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX schedule_entries_updated_by_id_fk ON public.schedule_entries USING btree (updated_by_id);


--
-- Name: services_component_type_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_component_type_idx ON public.services_cmps USING btree (component_type);


--
-- Name: services_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_created_by_id_fk ON public.services USING btree (created_by_id);


--
-- Name: services_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_documents_idx ON public.services USING btree (document_id, locale, published_at);


--
-- Name: services_entity_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_entity_fk ON public.services_cmps USING btree (entity_id);


--
-- Name: services_field_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_field_idx ON public.services_cmps USING btree (field);


--
-- Name: services_instructor_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_instructor_lnk_fk ON public.services_instructor_lnk USING btree (service_id);


--
-- Name: services_instructor_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_instructor_lnk_ifk ON public.services_instructor_lnk USING btree (team_id);


--
-- Name: services_instructor_lnk_ofk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_instructor_lnk_ofk ON public.services_instructor_lnk USING btree (team_ord);


--
-- Name: services_instructor_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_instructor_lnk_oifk ON public.services_instructor_lnk USING btree (service_ord);


--
-- Name: services_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX services_updated_by_id_fk ON public.services USING btree (updated_by_id);


--
-- Name: strapi_api_token_permissions_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_api_token_permissions_created_by_id_fk ON public.strapi_api_token_permissions USING btree (created_by_id);


--
-- Name: strapi_api_token_permissions_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_api_token_permissions_documents_idx ON public.strapi_api_token_permissions USING btree (document_id, locale, published_at);


--
-- Name: strapi_api_token_permissions_token_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_api_token_permissions_token_lnk_fk ON public.strapi_api_token_permissions_token_lnk USING btree (api_token_permission_id);


--
-- Name: strapi_api_token_permissions_token_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_api_token_permissions_token_lnk_ifk ON public.strapi_api_token_permissions_token_lnk USING btree (api_token_id);


--
-- Name: strapi_api_token_permissions_token_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_api_token_permissions_token_lnk_oifk ON public.strapi_api_token_permissions_token_lnk USING btree (api_token_permission_ord);


--
-- Name: strapi_api_token_permissions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_api_token_permissions_updated_by_id_fk ON public.strapi_api_token_permissions USING btree (updated_by_id);


--
-- Name: strapi_api_tokens_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_api_tokens_created_by_id_fk ON public.strapi_api_tokens USING btree (created_by_id);


--
-- Name: strapi_api_tokens_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_api_tokens_documents_idx ON public.strapi_api_tokens USING btree (document_id, locale, published_at);


--
-- Name: strapi_api_tokens_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_api_tokens_updated_by_id_fk ON public.strapi_api_tokens USING btree (updated_by_id);


--
-- Name: strapi_history_versions_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_history_versions_created_by_id_fk ON public.strapi_history_versions USING btree (created_by_id);


--
-- Name: strapi_release_actions_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_release_actions_created_by_id_fk ON public.strapi_release_actions USING btree (created_by_id);


--
-- Name: strapi_release_actions_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_release_actions_documents_idx ON public.strapi_release_actions USING btree (document_id, locale, published_at);


--
-- Name: strapi_release_actions_release_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_release_actions_release_lnk_fk ON public.strapi_release_actions_release_lnk USING btree (release_action_id);


--
-- Name: strapi_release_actions_release_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_release_actions_release_lnk_ifk ON public.strapi_release_actions_release_lnk USING btree (release_id);


--
-- Name: strapi_release_actions_release_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_release_actions_release_lnk_oifk ON public.strapi_release_actions_release_lnk USING btree (release_action_ord);


--
-- Name: strapi_release_actions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_release_actions_updated_by_id_fk ON public.strapi_release_actions USING btree (updated_by_id);


--
-- Name: strapi_releases_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_releases_created_by_id_fk ON public.strapi_releases USING btree (created_by_id);


--
-- Name: strapi_releases_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_releases_documents_idx ON public.strapi_releases USING btree (document_id, locale, published_at);


--
-- Name: strapi_releases_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_releases_updated_by_id_fk ON public.strapi_releases USING btree (updated_by_id);


--
-- Name: strapi_sessions_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_sessions_created_by_id_fk ON public.strapi_sessions USING btree (created_by_id);


--
-- Name: strapi_sessions_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_sessions_documents_idx ON public.strapi_sessions USING btree (document_id, locale, published_at);


--
-- Name: strapi_sessions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_sessions_updated_by_id_fk ON public.strapi_sessions USING btree (updated_by_id);


--
-- Name: strapi_transfer_token_permissions_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_transfer_token_permissions_created_by_id_fk ON public.strapi_transfer_token_permissions USING btree (created_by_id);


--
-- Name: strapi_transfer_token_permissions_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_transfer_token_permissions_documents_idx ON public.strapi_transfer_token_permissions USING btree (document_id, locale, published_at);


--
-- Name: strapi_transfer_token_permissions_token_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_transfer_token_permissions_token_lnk_fk ON public.strapi_transfer_token_permissions_token_lnk USING btree (transfer_token_permission_id);


--
-- Name: strapi_transfer_token_permissions_token_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_transfer_token_permissions_token_lnk_ifk ON public.strapi_transfer_token_permissions_token_lnk USING btree (transfer_token_id);


--
-- Name: strapi_transfer_token_permissions_token_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_transfer_token_permissions_token_lnk_oifk ON public.strapi_transfer_token_permissions_token_lnk USING btree (transfer_token_permission_ord);


--
-- Name: strapi_transfer_token_permissions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_transfer_token_permissions_updated_by_id_fk ON public.strapi_transfer_token_permissions USING btree (updated_by_id);


--
-- Name: strapi_transfer_tokens_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_transfer_tokens_created_by_id_fk ON public.strapi_transfer_tokens USING btree (created_by_id);


--
-- Name: strapi_transfer_tokens_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_transfer_tokens_documents_idx ON public.strapi_transfer_tokens USING btree (document_id, locale, published_at);


--
-- Name: strapi_transfer_tokens_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_transfer_tokens_updated_by_id_fk ON public.strapi_transfer_tokens USING btree (updated_by_id);


--
-- Name: strapi_workflows_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_created_by_id_fk ON public.strapi_workflows USING btree (created_by_id);


--
-- Name: strapi_workflows_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_documents_idx ON public.strapi_workflows USING btree (document_id, locale, published_at);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stage_required_to_publish_lnk_fk ON public.strapi_workflows_stage_required_to_publish_lnk USING btree (workflow_id);


--
-- Name: strapi_workflows_stage_required_to_publish_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stage_required_to_publish_lnk_ifk ON public.strapi_workflows_stage_required_to_publish_lnk USING btree (workflow_stage_id);


--
-- Name: strapi_workflows_stages_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stages_created_by_id_fk ON public.strapi_workflows_stages USING btree (created_by_id);


--
-- Name: strapi_workflows_stages_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stages_documents_idx ON public.strapi_workflows_stages USING btree (document_id, locale, published_at);


--
-- Name: strapi_workflows_stages_permissions_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stages_permissions_lnk_fk ON public.strapi_workflows_stages_permissions_lnk USING btree (workflow_stage_id);


--
-- Name: strapi_workflows_stages_permissions_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stages_permissions_lnk_ifk ON public.strapi_workflows_stages_permissions_lnk USING btree (permission_id);


--
-- Name: strapi_workflows_stages_permissions_lnk_ofk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stages_permissions_lnk_ofk ON public.strapi_workflows_stages_permissions_lnk USING btree (permission_ord);


--
-- Name: strapi_workflows_stages_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stages_updated_by_id_fk ON public.strapi_workflows_stages USING btree (updated_by_id);


--
-- Name: strapi_workflows_stages_workflow_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stages_workflow_lnk_fk ON public.strapi_workflows_stages_workflow_lnk USING btree (workflow_stage_id);


--
-- Name: strapi_workflows_stages_workflow_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stages_workflow_lnk_ifk ON public.strapi_workflows_stages_workflow_lnk USING btree (workflow_id);


--
-- Name: strapi_workflows_stages_workflow_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_stages_workflow_lnk_oifk ON public.strapi_workflows_stages_workflow_lnk USING btree (workflow_stage_ord);


--
-- Name: strapi_workflows_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX strapi_workflows_updated_by_id_fk ON public.strapi_workflows USING btree (updated_by_id);


--
-- Name: teams_component_type_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX teams_component_type_idx ON public.teams_cmps USING btree (component_type);


--
-- Name: teams_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX teams_created_by_id_fk ON public.teams USING btree (created_by_id);


--
-- Name: teams_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX teams_documents_idx ON public.teams USING btree (document_id, locale, published_at);


--
-- Name: teams_entity_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX teams_entity_fk ON public.teams_cmps USING btree (entity_id);


--
-- Name: teams_field_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX teams_field_idx ON public.teams_cmps USING btree (field);


--
-- Name: teams_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX teams_updated_by_id_fk ON public.teams USING btree (updated_by_id);


--
-- Name: up_permissions_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_permissions_created_by_id_fk ON public.up_permissions USING btree (created_by_id);


--
-- Name: up_permissions_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_permissions_documents_idx ON public.up_permissions USING btree (document_id, locale, published_at);


--
-- Name: up_permissions_role_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_permissions_role_lnk_fk ON public.up_permissions_role_lnk USING btree (permission_id);


--
-- Name: up_permissions_role_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_permissions_role_lnk_ifk ON public.up_permissions_role_lnk USING btree (role_id);


--
-- Name: up_permissions_role_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_permissions_role_lnk_oifk ON public.up_permissions_role_lnk USING btree (permission_ord);


--
-- Name: up_permissions_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_permissions_updated_by_id_fk ON public.up_permissions USING btree (updated_by_id);


--
-- Name: up_roles_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_roles_created_by_id_fk ON public.up_roles USING btree (created_by_id);


--
-- Name: up_roles_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_roles_documents_idx ON public.up_roles USING btree (document_id, locale, published_at);


--
-- Name: up_roles_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_roles_updated_by_id_fk ON public.up_roles USING btree (updated_by_id);


--
-- Name: up_users_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_users_created_by_id_fk ON public.up_users USING btree (created_by_id);


--
-- Name: up_users_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_users_documents_idx ON public.up_users USING btree (document_id, locale, published_at);


--
-- Name: up_users_role_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_users_role_lnk_fk ON public.up_users_role_lnk USING btree (user_id);


--
-- Name: up_users_role_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_users_role_lnk_ifk ON public.up_users_role_lnk USING btree (role_id);


--
-- Name: up_users_role_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_users_role_lnk_oifk ON public.up_users_role_lnk USING btree (user_ord);


--
-- Name: up_users_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX up_users_updated_by_id_fk ON public.up_users USING btree (updated_by_id);


--
-- Name: upload_files_created_at_index; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_files_created_at_index ON public.files USING btree (created_at);


--
-- Name: upload_files_ext_index; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_files_ext_index ON public.files USING btree (ext);


--
-- Name: upload_files_folder_path_index; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_files_folder_path_index ON public.files USING btree (folder_path);


--
-- Name: upload_files_name_index; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_files_name_index ON public.files USING btree (name);


--
-- Name: upload_files_size_index; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_files_size_index ON public.files USING btree (size);


--
-- Name: upload_files_updated_at_index; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_files_updated_at_index ON public.files USING btree (updated_at);


--
-- Name: upload_folders_created_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_folders_created_by_id_fk ON public.upload_folders USING btree (created_by_id);


--
-- Name: upload_folders_documents_idx; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_folders_documents_idx ON public.upload_folders USING btree (document_id, locale, published_at);


--
-- Name: upload_folders_parent_lnk_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_folders_parent_lnk_fk ON public.upload_folders_parent_lnk USING btree (folder_id);


--
-- Name: upload_folders_parent_lnk_ifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_folders_parent_lnk_ifk ON public.upload_folders_parent_lnk USING btree (inv_folder_id);


--
-- Name: upload_folders_parent_lnk_oifk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_folders_parent_lnk_oifk ON public.upload_folders_parent_lnk USING btree (folder_ord);


--
-- Name: upload_folders_updated_by_id_fk; Type: INDEX; Schema: public; Owner: strapi
--

CREATE INDEX upload_folders_updated_by_id_fk ON public.upload_folders USING btree (updated_by_id);


--
-- Name: admin_permissions admin_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_permissions
    ADD CONSTRAINT admin_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_fk FOREIGN KEY (permission_id) REFERENCES public.admin_permissions(id) ON DELETE CASCADE;


--
-- Name: admin_permissions_role_lnk admin_permissions_role_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_permissions_role_lnk
    ADD CONSTRAINT admin_permissions_role_lnk_ifk FOREIGN KEY (role_id) REFERENCES public.admin_roles(id) ON DELETE CASCADE;


--
-- Name: admin_permissions admin_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_permissions
    ADD CONSTRAINT admin_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_roles admin_roles_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_roles
    ADD CONSTRAINT admin_roles_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_roles admin_roles_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_roles
    ADD CONSTRAINT admin_roles_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_users admin_users_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_fk FOREIGN KEY (user_id) REFERENCES public.admin_users(id) ON DELETE CASCADE;


--
-- Name: admin_users_roles_lnk admin_users_roles_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_users_roles_lnk
    ADD CONSTRAINT admin_users_roles_lnk_ifk FOREIGN KEY (role_id) REFERENCES public.admin_roles(id) ON DELETE CASCADE;


--
-- Name: admin_users admin_users_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.admin_users
    ADD CONSTRAINT admin_users_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: contacts contacts_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT contacts_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: contacts_cmps contacts_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.contacts_cmps
    ADD CONSTRAINT contacts_entity_fk FOREIGN KEY (entity_id) REFERENCES public.contacts(id) ON DELETE CASCADE;


--
-- Name: contacts contacts_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT contacts_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: files files_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: files_folder_lnk files_folder_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_fk FOREIGN KEY (file_id) REFERENCES public.files(id) ON DELETE CASCADE;


--
-- Name: files_folder_lnk files_folder_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files_folder_lnk
    ADD CONSTRAINT files_folder_lnk_ifk FOREIGN KEY (folder_id) REFERENCES public.upload_folders(id) ON DELETE CASCADE;


--
-- Name: files_related_mph files_related_mph_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files_related_mph
    ADD CONSTRAINT files_related_mph_fk FOREIGN KEY (file_id) REFERENCES public.files(id) ON DELETE CASCADE;


--
-- Name: files files_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: global_seos global_seos_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.global_seos
    ADD CONSTRAINT global_seos_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: global_seos_cmps global_seos_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.global_seos_cmps
    ADD CONSTRAINT global_seos_entity_fk FOREIGN KEY (entity_id) REFERENCES public.global_seos(id) ON DELETE CASCADE;


--
-- Name: global_seos global_seos_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.global_seos
    ADD CONSTRAINT global_seos_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: homepages homepages_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.homepages
    ADD CONSTRAINT homepages_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: homepages_cmps homepages_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.homepages_cmps
    ADD CONSTRAINT homepages_entity_fk FOREIGN KEY (entity_id) REFERENCES public.homepages(id) ON DELETE CASCADE;


--
-- Name: homepages homepages_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.homepages
    ADD CONSTRAINT homepages_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: i18n_locale i18n_locale_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.i18n_locale
    ADD CONSTRAINT i18n_locale_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: i18n_locale i18n_locale_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.i18n_locale
    ADD CONSTRAINT i18n_locale_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: imprints imprints_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.imprints
    ADD CONSTRAINT imprints_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: imprints imprints_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.imprints
    ADD CONSTRAINT imprints_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: privacies privacies_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.privacies
    ADD CONSTRAINT privacies_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: privacies privacies_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.privacies
    ADD CONSTRAINT privacies_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: schedule_entries schedule_entries_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries
    ADD CONSTRAINT schedule_entries_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: schedule_entries_service_lnk schedule_entries_service_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_service_lnk
    ADD CONSTRAINT schedule_entries_service_lnk_fk FOREIGN KEY (schedule_entry_id) REFERENCES public.schedule_entries(id) ON DELETE CASCADE;


--
-- Name: schedule_entries_service_lnk schedule_entries_service_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_service_lnk
    ADD CONSTRAINT schedule_entries_service_lnk_ifk FOREIGN KEY (service_id) REFERENCES public.services(id) ON DELETE CASCADE;


--
-- Name: schedule_entries_teacher_lnk schedule_entries_teacher_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_teacher_lnk
    ADD CONSTRAINT schedule_entries_teacher_lnk_fk FOREIGN KEY (schedule_entry_id) REFERENCES public.schedule_entries(id) ON DELETE CASCADE;


--
-- Name: schedule_entries_teacher_lnk schedule_entries_teacher_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries_teacher_lnk
    ADD CONSTRAINT schedule_entries_teacher_lnk_ifk FOREIGN KEY (team_id) REFERENCES public.teams(id) ON DELETE CASCADE;


--
-- Name: schedule_entries schedule_entries_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.schedule_entries
    ADD CONSTRAINT schedule_entries_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: services services_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: services_cmps services_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services_cmps
    ADD CONSTRAINT services_entity_fk FOREIGN KEY (entity_id) REFERENCES public.services(id) ON DELETE CASCADE;


--
-- Name: services_instructor_lnk services_instructor_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services_instructor_lnk
    ADD CONSTRAINT services_instructor_lnk_fk FOREIGN KEY (service_id) REFERENCES public.services(id) ON DELETE CASCADE;


--
-- Name: services_instructor_lnk services_instructor_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services_instructor_lnk
    ADD CONSTRAINT services_instructor_lnk_ifk FOREIGN KEY (team_id) REFERENCES public.teams(id) ON DELETE CASCADE;


--
-- Name: services services_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.services
    ADD CONSTRAINT services_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_token_permissions strapi_api_token_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_token_permissions
    ADD CONSTRAINT strapi_api_token_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_fk FOREIGN KEY (api_token_permission_id) REFERENCES public.strapi_api_token_permissions(id) ON DELETE CASCADE;


--
-- Name: strapi_api_token_permissions_token_lnk strapi_api_token_permissions_token_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_token_permissions_token_lnk
    ADD CONSTRAINT strapi_api_token_permissions_token_lnk_ifk FOREIGN KEY (api_token_id) REFERENCES public.strapi_api_tokens(id) ON DELETE CASCADE;


--
-- Name: strapi_api_token_permissions strapi_api_token_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_token_permissions
    ADD CONSTRAINT strapi_api_token_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_tokens strapi_api_tokens_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_tokens
    ADD CONSTRAINT strapi_api_tokens_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_api_tokens strapi_api_tokens_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_api_tokens
    ADD CONSTRAINT strapi_api_tokens_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_history_versions strapi_history_versions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_history_versions
    ADD CONSTRAINT strapi_history_versions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_release_actions strapi_release_actions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_release_actions
    ADD CONSTRAINT strapi_release_actions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_fk FOREIGN KEY (release_action_id) REFERENCES public.strapi_release_actions(id) ON DELETE CASCADE;


--
-- Name: strapi_release_actions_release_lnk strapi_release_actions_release_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_release_actions_release_lnk
    ADD CONSTRAINT strapi_release_actions_release_lnk_ifk FOREIGN KEY (release_id) REFERENCES public.strapi_releases(id) ON DELETE CASCADE;


--
-- Name: strapi_release_actions strapi_release_actions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_release_actions
    ADD CONSTRAINT strapi_release_actions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_releases strapi_releases_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_releases
    ADD CONSTRAINT strapi_releases_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_releases strapi_releases_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_releases
    ADD CONSTRAINT strapi_releases_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_sessions strapi_sessions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_sessions
    ADD CONSTRAINT strapi_sessions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_sessions strapi_sessions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_sessions
    ADD CONSTRAINT strapi_sessions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_token_permissions strapi_transfer_token_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions
    ADD CONSTRAINT strapi_transfer_token_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_fk FOREIGN KEY (transfer_token_permission_id) REFERENCES public.strapi_transfer_token_permissions(id) ON DELETE CASCADE;


--
-- Name: strapi_transfer_token_permissions_token_lnk strapi_transfer_token_permissions_token_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions_token_lnk
    ADD CONSTRAINT strapi_transfer_token_permissions_token_lnk_ifk FOREIGN KEY (transfer_token_id) REFERENCES public.strapi_transfer_tokens(id) ON DELETE CASCADE;


--
-- Name: strapi_transfer_token_permissions strapi_transfer_token_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_token_permissions
    ADD CONSTRAINT strapi_transfer_token_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_tokens strapi_transfer_tokens_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_tokens
    ADD CONSTRAINT strapi_transfer_tokens_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_transfer_tokens strapi_transfer_tokens_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_transfer_tokens
    ADD CONSTRAINT strapi_transfer_tokens_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows strapi_workflows_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows
    ADD CONSTRAINT strapi_workflows_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_fk FOREIGN KEY (workflow_id) REFERENCES public.strapi_workflows(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stage_required_to_publish_lnk strapi_workflows_stage_required_to_publish_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stage_required_to_publish_lnk
    ADD CONSTRAINT strapi_workflows_stage_required_to_publish_lnk_ifk FOREIGN KEY (workflow_stage_id) REFERENCES public.strapi_workflows_stages(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages strapi_workflows_stages_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages
    ADD CONSTRAINT strapi_workflows_stages_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_fk FOREIGN KEY (workflow_stage_id) REFERENCES public.strapi_workflows_stages(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages_permissions_lnk strapi_workflows_stages_permissions_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_permissions_lnk
    ADD CONSTRAINT strapi_workflows_stages_permissions_lnk_ifk FOREIGN KEY (permission_id) REFERENCES public.admin_permissions(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages strapi_workflows_stages_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages
    ADD CONSTRAINT strapi_workflows_stages_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_fk FOREIGN KEY (workflow_stage_id) REFERENCES public.strapi_workflows_stages(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows_stages_workflow_lnk strapi_workflows_stages_workflow_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows_stages_workflow_lnk
    ADD CONSTRAINT strapi_workflows_stages_workflow_lnk_ifk FOREIGN KEY (workflow_id) REFERENCES public.strapi_workflows(id) ON DELETE CASCADE;


--
-- Name: strapi_workflows strapi_workflows_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.strapi_workflows
    ADD CONSTRAINT strapi_workflows_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: teams teams_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: teams_cmps teams_entity_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.teams_cmps
    ADD CONSTRAINT teams_entity_fk FOREIGN KEY (entity_id) REFERENCES public.teams(id) ON DELETE CASCADE;


--
-- Name: teams teams_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_permissions up_permissions_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_permissions
    ADD CONSTRAINT up_permissions_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_fk FOREIGN KEY (permission_id) REFERENCES public.up_permissions(id) ON DELETE CASCADE;


--
-- Name: up_permissions_role_lnk up_permissions_role_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_permissions_role_lnk
    ADD CONSTRAINT up_permissions_role_lnk_ifk FOREIGN KEY (role_id) REFERENCES public.up_roles(id) ON DELETE CASCADE;


--
-- Name: up_permissions up_permissions_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_permissions
    ADD CONSTRAINT up_permissions_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_roles up_roles_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_roles
    ADD CONSTRAINT up_roles_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_roles up_roles_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_roles
    ADD CONSTRAINT up_roles_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_users up_users_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_users
    ADD CONSTRAINT up_users_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: up_users_role_lnk up_users_role_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_fk FOREIGN KEY (user_id) REFERENCES public.up_users(id) ON DELETE CASCADE;


--
-- Name: up_users_role_lnk up_users_role_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_users_role_lnk
    ADD CONSTRAINT up_users_role_lnk_ifk FOREIGN KEY (role_id) REFERENCES public.up_roles(id) ON DELETE CASCADE;


--
-- Name: up_users up_users_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.up_users
    ADD CONSTRAINT up_users_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: upload_folders upload_folders_created_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_created_by_id_fk FOREIGN KEY (created_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_fk FOREIGN KEY (folder_id) REFERENCES public.upload_folders(id) ON DELETE CASCADE;


--
-- Name: upload_folders_parent_lnk upload_folders_parent_lnk_ifk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders_parent_lnk
    ADD CONSTRAINT upload_folders_parent_lnk_ifk FOREIGN KEY (inv_folder_id) REFERENCES public.upload_folders(id) ON DELETE CASCADE;


--
-- Name: upload_folders upload_folders_updated_by_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: strapi
--

ALTER TABLE ONLY public.upload_folders
    ADD CONSTRAINT upload_folders_updated_by_id_fk FOREIGN KEY (updated_by_id) REFERENCES public.admin_users(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict 3XQf35PFAnXmkVGh04b17c66IlYo9eGmh4jaRKXtx2k3FWvmOCFKkIRjoazmwIv

