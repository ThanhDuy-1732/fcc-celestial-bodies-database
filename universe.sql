--
-- PostgreSQL database dump
--

\restrict ayyFdRwJc6VygeoYC9zZJGbIO6pYec0OiX9aCnck6Cj9B0ioHagnkO2V9a4zzxn

-- Dumped from database version 16.16 (Homebrew)
-- Dumped by pg_dump version 16.16 (Homebrew)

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
-- Name: universe; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.UTF-8';


ALTER DATABASE universe OWNER TO postgres;

\unrestrict ayyFdRwJc6VygeoYC9zZJGbIO6pYec0OiX9aCnck6Cj9B0ioHagnkO2V9a4zzxn
\connect universe
\restrict ayyFdRwJc6VygeoYC9zZJGbIO6pYec0OiX9aCnck6Cj9B0ioHagnkO2V9a4zzxn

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

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: constellation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    number_of_stars integer NOT NULL,
    area numeric
);


ALTER TABLE public.constellation OWNER TO postgres;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.constellation_constellation_id_seq OWNER TO postgres;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    galaxy_type character varying(50),
    age_in_millions_of_years numeric,
    has_life boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO postgres;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNER TO postgres;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    is_spherical boolean NOT NULL,
    radius integer,
    distance_from_planet numeric
);


ALTER TABLE public.moon OWNER TO postgres;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.moon_moon_id_seq OWNER TO postgres;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    description text,
    planet_type character varying(50),
    has_life boolean NOT NULL,
    distance_from_earth numeric,
    number_of_moons integer
);


ALTER TABLE public.planet OWNER TO postgres;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.planet_planet_id_seq OWNER TO postgres;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    temperature integer,
    is_spherical boolean NOT NULL
);


ALTER TABLE public.star OWNER TO postgres;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.star_star_id_seq OWNER TO postgres;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.constellation VALUES (1, 'Orion', 'Prominent constellation on the celestial equator.', 81, 594.0);
INSERT INTO public.constellation VALUES (2, 'Ursa Major', 'Contains the Big Dipper asterism.', 93, 1280.0);
INSERT INTO public.constellation VALUES (3, 'Cassiopeia', 'W-shaped constellation in the northern sky.', 53, 598.0);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy, a barred spiral.', 'Barred spiral', 13600.0, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest large spiral galaxy to the Milky Way.', 'Spiral', 10010.0, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third-largest member of the Local Group.', 'Spiral', 12000.0, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Classic grand-design spiral galaxy in Canes Venatici.', 'Spiral', 400.0, false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Peculiar galaxy with a bright nucleus and dark dust lane.', 'Elliptical', 13250.0, false);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 'Large face-on spiral galaxy in Ursa Major.', 'Spiral', 1400.0, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Earth''s only natural satellite.', true, 1737, 384400.0);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Larger and inner moon of Mars.', false, 11, 9376.0);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Smaller and outer moon of Mars.', false, 6, 23463.0);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Most volcanically active body in the Solar System.', true, 1822, 421700.0);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Icy moon with a subsurface ocean.', true, 1561, 670900.0);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Largest moon in the Solar System.', true, 2634, 1070400.0);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Heavily cratered moon of Jupiter.', true, 2410, 1882700.0);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 'Small irregular moon of Jupiter.', false, 84, 181400.0);
INSERT INTO public.moon VALUES (9, 'Titan', 6, 'Largest moon of Saturn, with a thick atmosphere.', true, 2575, 1221870.0);
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 'Icy moon with geysers at its south pole.', true, 252, 238040.0);
INSERT INTO public.moon VALUES (11, 'Mimas', 6, 'Moon with a giant impact crater.', true, 198, 185540.0);
INSERT INTO public.moon VALUES (12, 'Rhea', 6, 'Second-largest moon of Saturn.', true, 764, 527040.0);
INSERT INTO public.moon VALUES (13, 'Hyperion', 6, 'Sponge-textured irregular moon of Saturn.', false, 135, 1550000.0);
INSERT INTO public.moon VALUES (14, 'Titania', 7, 'Largest moon of Uranus.', true, 789, 435910.0);
INSERT INTO public.moon VALUES (15, 'Oberon', 7, 'Outermost large moon of Uranus.', true, 761, 583520.0);
INSERT INTO public.moon VALUES (16, 'Miranda', 7, 'Moon with a patchwork surface.', true, 236, 129390.0);
INSERT INTO public.moon VALUES (17, 'Ariel', 7, 'Brightest of the Uranian moons.', true, 579, 190900.0);
INSERT INTO public.moon VALUES (18, 'Umbriel', 7, 'Darkest of the large Uranian moons.', true, 585, 266000.0);
INSERT INTO public.moon VALUES (19, 'Triton', 8, 'Largest moon of Neptune, orbiting backwards.', true, 1353, 354759.0);
INSERT INTO public.moon VALUES (20, 'Nereid', 8, 'Moon with a highly eccentric orbit.', false, 170, 5513400.0);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Smallest planet in the Solar System.', 'Terrestrial', false, 0.39, 0);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Hottest planet, with a thick carbon-dioxide atmosphere.', 'Terrestrial', false, 0.72, 0);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'The only known planet with life.', 'Terrestrial', true, 0.00, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'The red planet.', 'Terrestrial', false, 0.52, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Largest planet, a gas giant.', 'Gas giant', false, 4.20, 95);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas giant famous for its rings.', 'Gas giant', false, 8.54, 146);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant tilted on its side.', 'Ice giant', false, 18.18, 28);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Farthest planet from the Sun.', 'Ice giant', false, 29.06, 16);
INSERT INTO public.planet VALUES (9, 'Proxima b', 4, 'Exoplanet in the habitable zone of Proxima Centauri.', 'Rocky', false, 4.24, 0);
INSERT INTO public.planet VALUES (10, 'Proxima c', 4, 'Super-Earth candidate around Proxima Centauri.', 'Super-Earth', false, 4.24, 0);
INSERT INTO public.planet VALUES (11, 'Sirius b', 2, 'White dwarf companion of Sirius.', 'White dwarf', false, 8.60, 0);
INSERT INTO public.planet VALUES (12, 'Betelgeuse I', 3, 'Hypothetical gas giant around Betelgeuse.', 'Gas giant', false, 548.0, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type main-sequence star at the center of the Solar System.', 5778, true);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'Brightest star in the night sky.', 9940, true);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'Red supergiant in Orion.', 3600, true);
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 1, 'Closest Sun-like star system.', 5790, true);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 'Blue supergiant in Orion.', 12100, true);
INSERT INTO public.star VALUES (6, 'Andromeda Star', 2, 'A bright star in the Andromeda galaxy.', 7500, true);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

\unrestrict ayyFdRwJc6VygeoYC9zZJGbIO6pYec0OiX9aCnck6Cj9B0ioHagnkO2V9a4zzxn

