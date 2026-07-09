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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    origin_region text,
    tail_length_km integer,
    nucleus_diameter_km integer,
    is_periodic boolean,
    is_active boolean,
    albedo_numeric numeric
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_type text NOT NULL,
    age_million_years integer,
    diameter_lightyears integer,
    is_active boolean,
    has_supermassive_black_hole boolean,
    mass_numeric numeric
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    surface_composition text,
    orbital_period_days integer,
    radius_km integer,
    is_tidally_locked boolean,
    has_atmosphere boolean,
    density_numeric numeric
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type text,
    orbital_period_days integer,
    radius_km integer,
    has_life boolean,
    has_rings boolean,
    gravity_numeric numeric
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type text,
    temperature_kelvin integer,
    radius_km integer,
    is_visible_from_earth boolean,
    is_variable_star boolean,
    luminosity_numeric numeric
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 'Oort Cloud', 24000000, 11, true, true, 0.04);
INSERT INTO public.comet VALUES (2, 'Hyakutake', 'Oort Cloud', 50000000, 2, false, true, 0.03);
INSERT INTO public.comet VALUES (3, 'Encke', 'Kuiper Belt', 3500000, 5, true, false, 0.06);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 13600, 100000, true, true, 1500000000000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 220000, true, true, 1200000000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 8000, 60000, true, false, 500000000000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical', 9000, 49000, false, true, 800000000000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 6000, 76000, true, true, 300000000000);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Irregular', 14000, 14000, true, false, 10000000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, 'Rock', 27, 1737, true, false, 3.34);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 'Rock', 0, 11, true, false, 1.87);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 'Rock', 1, 6, true, false, 1.47);
INSERT INTO public.moon VALUES (4, 'Io', 3, 'Sulfur', 2, 1821, true, true, 3.53);
INSERT INTO public.moon VALUES (5, 'Europa', 3, 'Ice', 4, 1560, true, true, 3.01);
INSERT INTO public.moon VALUES (6, 'Ganymede', 3, 'Ice', 7, 2634, true, true, 1.94);
INSERT INTO public.moon VALUES (7, 'Callisto', 3, 'Ice', 17, 2410, true, false, 1.83);
INSERT INTO public.moon VALUES (8, 'Titan', 4, 'Ice', 16, 2575, true, true, 1.88);
INSERT INTO public.moon VALUES (9, 'Enceladus', 4, 'Ice', 1, 252, true, true, 1.61);
INSERT INTO public.moon VALUES (10, 'Mimas', 4, 'Rock', 1, 198, true, false, 1.15);
INSERT INTO public.moon VALUES (11, 'Triton', 6, 'Ice', 6, 1353, true, true, 2.06);
INSERT INTO public.moon VALUES (12, 'Sirius Moon A', 6, 'Rock', 10, 500, true, false, 2.5);
INSERT INTO public.moon VALUES (13, 'Sirius Moon B', 7, 'Ice', 20, 800, true, true, 1.9);
INSERT INTO public.moon VALUES (14, 'Betelgeuse Moon A', 8, 'Rock', 30, 1000, true, false, 2.7);
INSERT INTO public.moon VALUES (15, 'Betelgeuse Moon B', 8, 'Ice', 40, 1200, true, true, 1.8);
INSERT INTO public.moon VALUES (16, 'Alpha Moon A', 10, 'Rock', 15, 900, true, false, 2.4);
INSERT INTO public.moon VALUES (17, 'Alpha Moon B', 10, 'Ice', 25, 1100, true, true, 1.7);
INSERT INTO public.moon VALUES (18, 'Triangulum Moon A', 12, 'Rock', 12, 600, true, false, 2.2);
INSERT INTO public.moon VALUES (19, 'Triangulum Moon B', 12, 'Ice', 18, 700, true, true, 1.6);
INSERT INTO public.moon VALUES (20, 'Triangulum Moon C', 12, 'Rock', 22, 500, true, false, 2.0);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 'Terrestrial', 365, 6371, true, false, 9.8);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'Terrestrial', 687, 3389, false, false, 3.7);
INSERT INTO public.planet VALUES (3, 'Jupiter', 1, 'Gas Giant', 4333, 69911, false, true, 24.8);
INSERT INTO public.planet VALUES (4, 'Saturn', 1, 'Gas Giant', 10759, 58232, false, true, 10.4);
INSERT INTO public.planet VALUES (5, 'Proxima b', 4, 'Terrestrial', 11, 7000, false, false, 11.0);
INSERT INTO public.planet VALUES (6, 'Sirius Planet A', 2, 'Ice Giant', 5000, 25000, false, true, 8.0);
INSERT INTO public.planet VALUES (7, 'Sirius Planet B', 2, 'Gas Giant', 9000, 60000, false, true, 20.0);
INSERT INTO public.planet VALUES (8, 'Betelgeuse Planet A', 3, 'Gas Giant', 12000, 70000, false, true, 15.0);
INSERT INTO public.planet VALUES (9, 'Betelgeuse Planet B', 3, 'Terrestrial', 400, 5000, false, false, 6.0);
INSERT INTO public.planet VALUES (10, 'Alpha Centauri Planet A', 4, 'Terrestrial', 300, 6500, false, false, 9.0);
INSERT INTO public.planet VALUES (11, 'Alpha Centauri Planet B', 4, 'Ice Giant', 6000, 20000, false, true, 7.0);
INSERT INTO public.planet VALUES (12, 'Triangulum Planet A', 6, 'Terrestrial', 200, 4000, false, false, 5.0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'Main Sequence', 5778, 696000, true, false, 1.0);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'Main Sequence', 9940, 1189640, true, false, 25.4);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'Red Giant', 3500, 617100000, true, true, 126000);
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 1, 'Main Sequence', 5790, 834840, true, false, 1.5);
INSERT INTO public.star VALUES (5, 'Andromeda Star A', 2, 'Main Sequence', 6000, 700000, false, false, 2.1);
INSERT INTO public.star VALUES (6, 'Triangulum Star A', 3, 'White Dwarf', 15000, 9000, false, false, 0.01);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

