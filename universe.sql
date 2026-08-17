--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30),
    location integer,
    space integer,
    coordinates numeric(8,2),
    researcher text,
    live boolean NOT NULL,
    liquid_water boolean NOT NULL,
    m_star integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30),
    x_star integer NOT NULL,
    bright integer,
    info character varying(30),
    more integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: optional_info; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.optional_info (
    optional_info_id integer NOT NULL,
    name character varying(30) NOT NULL,
    data integer,
    more_data integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.optional_info OWNER TO freecodecamp;

--
-- Name: optional_info_optional_info_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.optional_info_optional_info_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.optional_info_optional_info_id_seq OWNER TO freecodecamp;

--
-- Name: optional_info_optional_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.optional_info_optional_info_id_seq OWNED BY public.optional_info.optional_info_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30),
    p_star integer NOT NULL,
    x_star integer NOT NULL,
    info character varying(30)
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30),
    m_star integer NOT NULL,
    p_star integer NOT NULL,
    info character varying(30),
    adiotional character varying(30)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: optional_info optional_info_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.optional_info ALTER COLUMN optional_info_id SET DEFAULT nextval('public.optional_info_optional_info_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'a412', 554, 223, 25555.31, 'Researcher A', false, false, 12);
INSERT INTO public.galaxy VALUES (2, 'a413', 554, 223, 25555.80, 'Researcher B', false, false, 156);
INSERT INTO public.galaxy VALUES (3, 'a414', 554, 223, 25555.80, 'Researcher C', true, true, 188);
INSERT INTO public.galaxy VALUES (4, 'a415', 554, 223, 25555.80, 'Researcher D', false, false, 199);
INSERT INTO public.galaxy VALUES (5, 'a4199', 554, 223, 25555.80, 'Researcher V', false, false, 200);
INSERT INTO public.galaxy VALUES (6, 'a41999', 554, 223, 25555.80, 'Researcher W', false, false, 201);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'px45', 888, NULL, NULL, 0);
INSERT INTO public.moon VALUES (2, 'rancio', 999, NULL, NULL, 0);
INSERT INTO public.moon VALUES (3, 'suave', 0, NULL, NULL, 0);
INSERT INTO public.moon VALUES (4, 'a', 0, NULL, NULL, 0);
INSERT INTO public.moon VALUES (5, 'b', 0, NULL, NULL, 0);
INSERT INTO public.moon VALUES (6, 'c', 0, NULL, NULL, 0);
INSERT INTO public.moon VALUES (7, 'd', 0, NULL, NULL, 0);
INSERT INTO public.moon VALUES (8, 'e', 0, NULL, NULL, 0);
INSERT INTO public.moon VALUES (9, 'f', 0, NULL, NULL, 0);
INSERT INTO public.moon VALUES (10, 'g', 0, NULL, NULL, 0);
INSERT INTO public.moon VALUES (11, 'h', 0, NULL, NULL, 0);
INSERT INTO public.moon VALUES (12, 'h', 448, NULL, NULL, 0);
INSERT INTO public.moon VALUES (13, 'i', 448, NULL, NULL, 0);
INSERT INTO public.moon VALUES (14, 'j', 448, NULL, NULL, 0);
INSERT INTO public.moon VALUES (15, 'k', 448, NULL, NULL, 0);
INSERT INTO public.moon VALUES (16, 'l', 448, NULL, NULL, 0);
INSERT INTO public.moon VALUES (17, 'm', 449, NULL, NULL, 0);
INSERT INTO public.moon VALUES (18, 'n', 449, NULL, NULL, 0);
INSERT INTO public.moon VALUES (19, 'o', 449, NULL, NULL, 0);
INSERT INTO public.moon VALUES (20, 'p', 449, NULL, NULL, 0);
INSERT INTO public.moon VALUES (21, 'q', 449, NULL, NULL, 0);
INSERT INTO public.moon VALUES (22, 'r', 449, NULL, NULL, 0);
INSERT INTO public.moon VALUES (23, 's', 449, NULL, NULL, 0);
INSERT INTO public.moon VALUES (24, 't', 450, NULL, NULL, 0);


--
-- Data for Name: optional_info; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.optional_info VALUES (1, 'a', NULL, 0);
INSERT INTO public.optional_info VALUES (2, 'b', NULL, 0);
INSERT INTO public.optional_info VALUES (3, 'c', NULL, 0);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'plo', 569, 888, NULL);
INSERT INTO public.planet VALUES (2, 'pln', 583, 999, NULL);
INSERT INTO public.planet VALUES (3, 'pln', 58349, 0, NULL);
INSERT INTO public.planet VALUES (5, 'a', 1, 333, NULL);
INSERT INTO public.planet VALUES (6, 'b', 1, 444, NULL);
INSERT INTO public.planet VALUES (7, 'c', 1, 445, NULL);
INSERT INTO public.planet VALUES (8, 'd', 1, 446, NULL);
INSERT INTO public.planet VALUES (9, 'e', 1, 447, NULL);
INSERT INTO public.planet VALUES (10, 'f', 1, 448, NULL);
INSERT INTO public.planet VALUES (11, 'g', 1, 449, NULL);
INSERT INTO public.planet VALUES (12, 'h', 1, 450, NULL);
INSERT INTO public.planet VALUES (13, 'j', 1, 451, NULL);
INSERT INTO public.planet VALUES (14, 'k', 1, 452, NULL);
INSERT INTO public.planet VALUES (15, 'l', 1, 453, NULL);
INSERT INTO public.planet VALUES (16, 'm', 1, 454, NULL);
INSERT INTO public.planet VALUES (17, 'n', 1, 455, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'b445', 12, 569, NULL, NULL);
INSERT INTO public.star VALUES (2, 'b487', 156, 583, NULL, NULL);
INSERT INTO public.star VALUES (3, 'b489', 188, 58349, NULL, NULL);
INSERT INTO public.star VALUES (4, 'b466', 199, 583491, NULL, NULL);
INSERT INTO public.star VALUES (5, 'b466', 200, 1, NULL, NULL);
INSERT INTO public.star VALUES (6, 'b4667', 201, 2, NULL, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: optional_info_optional_info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.optional_info_optional_info_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 17, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_m_star_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_m_star_key UNIQUE (m_star);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_bright_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_bright_key UNIQUE (bright);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: optional_info optional_info_data_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.optional_info
    ADD CONSTRAINT optional_info_data_key UNIQUE (data);


--
-- Name: optional_info optional_info_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.optional_info
    ADD CONSTRAINT optional_info_pkey PRIMARY KEY (optional_info_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_x_star_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_x_star_key UNIQUE (x_star);


--
-- Name: star star_p_star_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_p_star_key UNIQUE (p_star);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_x_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_x_star_fkey FOREIGN KEY (x_star) REFERENCES public.planet(x_star);


--
-- Name: planet planet_p_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_p_star_fkey FOREIGN KEY (p_star) REFERENCES public.star(p_star);


--
-- Name: star star_m_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_m_star_fkey FOREIGN KEY (m_star) REFERENCES public.galaxy(m_star);


--
-- PostgreSQL database dump complete
--

