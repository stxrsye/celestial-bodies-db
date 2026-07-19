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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    diameter numeric,
    is_hazardous boolean DEFAULT false,
    distance_from_earth numeric
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(250) NOT NULL,
    description text,
    distance_from_earth numeric,
    galaxy_type character varying(255) NOT NULL,
    number_of_stars bigint,
    has_black_hole integer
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
    name character varying(255) NOT NULL,
    description text,
    distance_from_earth numeric,
    is_spherical boolean DEFAULT true,
    planet_id integer,
    orbital_radius_km integer,
    diameter_km integer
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
    name character varying(255) NOT NULL,
    description text,
    distance_from_earth numeric,
    has_life boolean DEFAULT false,
    is_spherical boolean DEFAULT true,
    star_id integer,
    orbital_period_days integer,
    rotation_period_hours integer,
    has_atmosphere boolean DEFAULT false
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
    name character varying(255) NOT NULL,
    description text,
    distance_from_earth numeric,
    age_in_billions numeric,
    galaxy_id integer,
    temperature_kelvin integer,
    mass_solar_masses integer,
    is_visible_to_naked_eye boolean DEFAULT false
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Largest asteroid', 940, false, NULL);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Second largest asteroid', 525, false, NULL);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 'Third largest asteroid', 512, false, NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Contains the Solar System', 26000, 'spiral', NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy', 2537000, 'spiral', NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Member of the Local Group', 3000000, 'spiral', NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Unusual galaxy with a bright nucleus', 29300000, 'spiral', NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Famous interacting galaxy', 23000000, 'spiral', NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Radio galaxy with an active nucleus', 13000000, 'elliptical', NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earths natural satellite', 0, true, 3, 384400, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Small moon of Mars', 0.7, false, 4, 9376, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller moon of Mars', 0.7, false, 4, 23463, NULL);
INSERT INTO public.moon VALUES (4, 'Io', 'Most volcanic moon', 4.2, true, 5, 421800, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', 'Has subsurface ocean', 4.2, true, 5, 671100, NULL);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in Solar System', 4.2, true, 5, 1070400, NULL);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered moon', 4.2, true, 5, 1882700, NULL);
INSERT INTO public.moon VALUES (8, 'Titan', 'Has thick atmosphere', 8.5, true, 6, 1221870, NULL);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Has water geysers', 8.5, true, 6, 238040, NULL);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Has large crater', 8.5, true, 6, 185520, NULL);
INSERT INTO public.moon VALUES (11, 'Tethys', 'Has large crater', 8.5, true, 6, 294619, NULL);
INSERT INTO public.moon VALUES (12, 'Dione', 'Has bright ice cliffs', 8.5, true, 6, 377396, NULL);
INSERT INTO public.moon VALUES (13, 'Rhea', 'Second largest moon of Saturn', 8.5, true, 6, 527108, NULL);
INSERT INTO public.moon VALUES (14, 'Iapetus', 'Has two-tone coloration', 8.5, true, 6, 3561300, NULL);
INSERT INTO public.moon VALUES (15, 'Miranda', 'Has extreme topography', 18.2, true, 7, 129390, NULL);
INSERT INTO public.moon VALUES (16, 'Ariel', 'Has complex surface', 18.2, true, 7, 190900, NULL);
INSERT INTO public.moon VALUES (17, 'Umbriel', 'Darkest moon of Uranus', 18.2, true, 7, 266000, NULL);
INSERT INTO public.moon VALUES (18, 'Titania', 'Largest moon of Uranus', 18.2, true, 7, 435910, NULL);
INSERT INTO public.moon VALUES (19, 'Oberon', 'Second largest moon of Uranus', 18.2, true, 7, 583520, NULL);
INSERT INTO public.moon VALUES (20, 'Triton', 'Largest moon of Neptune', 29.1, true, 8, 354759, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest planet in Solar System', 0.6, false, true, 1, 88, NULL, false);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hottest planet', 0.3, false, true, 1, 225, NULL, true);
INSERT INTO public.planet VALUES (3, 'Earth', 'Third planet from the Sun', 0, true, true, 1, 365, NULL, true);
INSERT INTO public.planet VALUES (4, 'Mars', 'The Red Planet', 0.7, false, true, 1, 687, NULL, true);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet', 4.2, false, true, 1, 4333, NULL, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Known for its rings', 8.5, false, true, 1, 10759, NULL, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Tilted on its side', 18.2, false, true, 1, 30687, NULL, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 'The farthest planet', 29.1, false, true, 1, 60190, NULL, true);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Exoplanet around Proxima Centauri', 4.24, false, true, 2, 11, NULL, true);
INSERT INTO public.planet VALUES (10, 'Alpha Centauri Bb', 'Exoplanet in Alpha Centauri', 4.37, false, true, 3, 3, NULL, false);
INSERT INTO public.planet VALUES (11, 'Gliese 581c', 'Super-Earth in habitable zone', 20.5, false, true, 6, 13, NULL, true);
INSERT INTO public.planet VALUES (12, 'Kepler-452b', 'Super-Earth similar to Earth', 1400, false, true, 1, 385, NULL, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at the center of the Solar System', 0, 4.6, 1, 5778, NULL, false);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest known star to the Sun', 4.24, 4.85, 1, 3042, NULL, false);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 'Part of a triple star system', 4.37, 5.0, 1, 5790, NULL, false);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red supergiant in Orion', 642, 8.0, 2, 3600, NULL, false);
INSERT INTO public.star VALUES (5, 'Sirius A', 'Brightest star in the night sky', 8.6, 2.0, 1, 9940, NULL, false);
INSERT INTO public.star VALUES (6, 'Rigel', 'Blue supergiant in Orion', 864, 8.0, 2, 12100, NULL, false);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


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
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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

