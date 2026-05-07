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
-- Name: extra; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.extra (
    name character varying(20),
    extra_id integer NOT NULL,
    misc text NOT NULL,
    misc2 text NOT NULL
);


ALTER TABLE public.extra OWNER TO freecodecamp;

--
-- Name: extra_extra_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.extra_extra_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.extra_extra_id_seq OWNER TO freecodecamp;

--
-- Name: extra_extra_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.extra_extra_id_seq OWNED BY public.extra.extra_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    temperature numeric NOT NULL,
    population integer NOT NULL,
    average_iq integer NOT NULL,
    has_water boolean NOT NULL,
    has_oxygen boolean NOT NULL,
    nickname text NOT NULL,
    name character varying(20) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    temperature numeric NOT NULL,
    population integer NOT NULL,
    average_iq integer NOT NULL,
    has_water boolean NOT NULL,
    has_oxygen boolean NOT NULL,
    nickname text NOT NULL,
    name character varying(20) NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    temperature numeric NOT NULL,
    population integer NOT NULL,
    average_iq integer NOT NULL,
    has_water boolean NOT NULL,
    has_oxygen boolean NOT NULL,
    nickname text NOT NULL,
    name character varying(20) NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    temperature numeric NOT NULL,
    population integer NOT NULL,
    average_iq integer NOT NULL,
    has_water boolean NOT NULL,
    has_oxygen boolean NOT NULL,
    nickname text NOT NULL,
    name character varying(20) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: extra extra_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.extra ALTER COLUMN extra_id SET DEFAULT nextval('public.extra_extra_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: extra; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.extra VALUES ('lol', 1, 'no misc', 'no misc2');
INSERT INTO public.extra VALUES ('lol', 2, 'no misc', 'no misc2..');
INSERT INTO public.extra VALUES ('lol', 3, 'no misc', 'no misc2....');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 1, 0, 0, false, false, 'moonlord', 'moon');
INSERT INTO public.galaxy VALUES (3, 1, 0, 0, false, false, 'moonlord', 'moon1');
INSERT INTO public.galaxy VALUES (4, 1, 0, 0, false, false, 'moonlord', 'moon2');
INSERT INTO public.galaxy VALUES (5, 1, 0, 0, false, false, 'moonlord', 'moon3');
INSERT INTO public.galaxy VALUES (6, 1, 0, 0, false, false, 'moonlord', 'moon4');
INSERT INTO public.galaxy VALUES (7, 1, 0, 0, false, false, 'moonlord', 'moon5');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 0, 0, false, false, 'moonlord', 'moon1', 1);
INSERT INTO public.moon VALUES (2, 1, 0, 0, false, false, 'moonlord', 'moon2', 1);
INSERT INTO public.moon VALUES (3, 1, 0, 0, false, false, 'moonlord', 'moon3', 1);
INSERT INTO public.moon VALUES (4, 1, 0, 0, false, false, 'moonlord', 'moon4', 1);
INSERT INTO public.moon VALUES (5, 1, 0, 0, false, false, 'moonlord', 'moon5', 1);
INSERT INTO public.moon VALUES (6, 1, 0, 0, false, false, 'moonlord', 'moon6', 1);
INSERT INTO public.moon VALUES (7, 1, 0, 0, false, false, 'moonlord', 'moon7', 1);
INSERT INTO public.moon VALUES (8, 1, 0, 0, false, false, 'moonlord', 'moon8', 1);
INSERT INTO public.moon VALUES (9, 1, 0, 0, false, false, 'moonlord', 'moon9', 1);
INSERT INTO public.moon VALUES (10, 1, 0, 0, false, false, 'moonlord', 'moon10', 1);
INSERT INTO public.moon VALUES (11, 1, 0, 0, false, false, 'moonlord', 'moon11', 1);
INSERT INTO public.moon VALUES (12, 1, 0, 0, false, false, 'moonlord', 'moon12', 1);
INSERT INTO public.moon VALUES (13, 1, 0, 0, false, false, 'moonlord', 'moon13', 1);
INSERT INTO public.moon VALUES (14, 1, 0, 0, false, false, 'moonlord', 'moon14', 1);
INSERT INTO public.moon VALUES (15, 1, 0, 0, false, false, 'moonlord', 'moon15', 1);
INSERT INTO public.moon VALUES (16, 1, 0, 0, false, false, 'moonlord', 'moon16', 1);
INSERT INTO public.moon VALUES (17, 1, 0, 0, false, false, 'moonlord', 'moon17', 1);
INSERT INTO public.moon VALUES (18, 1, 0, 0, false, false, 'moonlord', 'moon18', 1);
INSERT INTO public.moon VALUES (19, 1, 0, 0, false, false, 'moonlord', 'moon19', 1);
INSERT INTO public.moon VALUES (20, 1, 0, 0, false, false, 'moonlord', 'moon20', 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 0, 0, false, false, 'planetlord', 'planet1', 1);
INSERT INTO public.planet VALUES (2, 1, 0, 0, false, false, 'planetlord', 'planet2', 1);
INSERT INTO public.planet VALUES (3, 1, 0, 0, false, false, 'planetlord', 'planet3', 1);
INSERT INTO public.planet VALUES (4, 1, 0, 0, false, false, 'planetlord', 'planet4', 1);
INSERT INTO public.planet VALUES (5, 1, 0, 0, false, false, 'planetlord', 'planet5', 1);
INSERT INTO public.planet VALUES (6, 1, 0, 0, false, false, 'planetlord', 'planet6', 1);
INSERT INTO public.planet VALUES (7, 1, 0, 0, false, false, 'planetlord', 'planet7', 1);
INSERT INTO public.planet VALUES (8, 1, 0, 0, false, false, 'planetlord', 'planet8', 1);
INSERT INTO public.planet VALUES (9, 1, 0, 0, false, false, 'planetlord', 'planet9', 1);
INSERT INTO public.planet VALUES (10, 1, 0, 0, false, false, 'planetlord', 'planet10', 1);
INSERT INTO public.planet VALUES (11, 1, 0, 0, false, false, 'planetlord', 'planet11', 1);
INSERT INTO public.planet VALUES (12, 1, 0, 0, false, false, 'planetlord', 'planet12', 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 0, 0, false, false, 'starlord', 'star1', 1);
INSERT INTO public.star VALUES (2, 1, 0, 0, false, false, 'starlord', 'star2', 1);
INSERT INTO public.star VALUES (3, 1, 0, 0, false, false, 'starlord', 'star3', 1);
INSERT INTO public.star VALUES (4, 1, 0, 0, false, false, 'starlord', 'star4', 1);
INSERT INTO public.star VALUES (5, 1, 0, 0, false, false, 'starlord', 'star5', 1);
INSERT INTO public.star VALUES (6, 1, 0, 0, false, false, 'starlord', 'star6', 1);


--
-- Name: extra_extra_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.extra_extra_id_seq', 1, false);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 7, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 13, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


--
-- Name: extra extra_misc2_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.extra
    ADD CONSTRAINT extra_misc2_key UNIQUE (misc2);


--
-- Name: extra extra_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.extra
    ADD CONSTRAINT extra_pkey PRIMARY KEY (extra_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

