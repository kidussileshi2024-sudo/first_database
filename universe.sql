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
    name character varying(20) NOT NULL,
    velocity double precision NOT NULL,
    galaxy_id integer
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
    name character varying(20) NOT NULL,
    type character varying(20) NOT NULL,
    shape character varying(20),
    size integer,
    has_black_hole boolean,
    status text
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
    name character varying(20) NOT NULL,
    size integer,
    planet_id integer NOT NULL,
    gravity integer,
    color text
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
    name character varying(20) NOT NULL,
    is_habitabel boolean,
    size numeric,
    star_id integer NOT NULL,
    gravity integer,
    density numeric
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
    name character varying(20),
    color character varying(20) NOT NULL,
    velocity integer NOT NULL,
    age integer,
    galaxy_id integer NOT NULL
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

INSERT INTO public.comet VALUES (1, 'Halleys Comet', 70.56, 1);
INSERT INTO public.comet VALUES (2, 'Comet Hale-Bopp', 44, 1);
INSERT INTO public.comet VALUES (3, 'Comet Hyakutake', 56, 1);
INSERT INTO public.comet VALUES (4, 'Andromeda Comet A', 50, 2);
INSERT INTO public.comet VALUES (5, 'Triangulum Comet X', 48, 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'spiral', 'Barred', 30, true, 'stable');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'spiral', 'Barred', 46, true, 'approaching milky way');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'spiral', 'Unbarred', 18, false, 'stable');
INSERT INTO public.galaxy VALUES (4, 'Messier', 'eliptical', 'Spherical', 120, true, 'hostes massive black hole');
INSERT INTO public.galaxy VALUES (5, 'Centaurus A', 'Elliptical', 'Distorted', 60, true, 'merging with smaller gallaxy');
INSERT INTO public.galaxy VALUES (6, 'Cartwheel Galaxy', 'Lenticular', 'Ring', 150, true, 'post-collision starburst; undergoing intense star formation');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3474, 3, 2, 'Gray-white');
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 4, 0, 'Dark gray');
INSERT INTO public.moon VALUES (3, 'Deimos', 12, 4, 0, 'Dark gray');
INSERT INTO public.moon VALUES (4, 'Ganymede', 5268, 6, 1, 'Gray-blue');
INSERT INTO public.moon VALUES (5, 'Io', 3643, 6, 2, 'Yellow-orange');
INSERT INTO public.moon VALUES (6, 'Europa', 3122, 6, 1, 'White-ice');
INSERT INTO public.moon VALUES (7, 'Callisto', 4820, 6, 1, 'Dark-gray');
INSERT INTO public.moon VALUES (8, 'Amalthea', 250, 6, 0, 'Reddish');
INSERT INTO public.moon VALUES (9, 'Himalia', 170, 6, 0, 'Gray');
INSERT INTO public.moon VALUES (10, 'Elara', 86, 6, 0, 'Gray');
INSERT INTO public.moon VALUES (11, 'Pasiphae', 60, 6, 0, 'Dark');
INSERT INTO public.moon VALUES (12, 'Sinope', 38, 6, 0, 'Red');
INSERT INTO public.moon VALUES (13, 'Lysithea', 36, 6, 0, 'Gray');
INSERT INTO public.moon VALUES (14, 'Carme', 46, 6, 0, 'Reddish');
INSERT INTO public.moon VALUES (15, 'Ananke', 29, 6, 0, 'Dark');
INSERT INTO public.moon VALUES (16, 'Leda', 20, 6, 0, 'Gray');
INSERT INTO public.moon VALUES (17, 'Metis', 43, 6, 0, 'Gray');
INSERT INTO public.moon VALUES (18, 'Adrastea', 20, 6, 0, 'Dark');
INSERT INTO public.moon VALUES (19, 'Thebe', 100, 6, 0, 'Reddish');
INSERT INTO public.moon VALUES (20, 'Callirrhoe', 9, 6, 0, 'Dark');
INSERT INTO public.moon VALUES (21, 'Themisto', 8, 6, 0, 'Gray');
INSERT INTO public.moon VALUES (22, 'Praxidike', 7, 6, 0, 'Dark');
INSERT INTO public.moon VALUES (23, 'Taygete', 5, 6, 0, 'Gray');
INSERT INTO public.moon VALUES (24, 'Chaldene', 4, 6, 0, 'Dark');
INSERT INTO public.moon VALUES (25, 'Kalyke', 6, 6, 0, 'Reddish');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (3, 'Earth', true, 12742, 1, 10, 5.51);
INSERT INTO public.planet VALUES (4, 'Mars', false, 6779, 1, 4, 3.93);
INSERT INTO public.planet VALUES (5, 'Venus', false, 12104, 1, 9, 5.24);
INSERT INTO public.planet VALUES (6, 'Jupiter', false, 139820, 1, 25, 1.33);
INSERT INTO public.planet VALUES (7, 'Proxima b', true, 11400, 5, 11, 5.5);
INSERT INTO public.planet VALUES (8, 'Sirius Ab', false, 60000, 2, 20, 1.0);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', true, 28000, 6, 10, 2.0);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1d', true, 11600, 7, 9, 5.3);
INSERT INTO public.planet VALUES (11, 'M87 Exoplanet X', false, 50000, 9, 12, 2.5);
INSERT INTO public.planet VALUES (12, 'Cartwheel Planet A', false, 60000, 10, 15, 3.0);
INSERT INTO public.planet VALUES (13, 'NGC 604 Planet Z', false, 55000, 8, 14, 2.8);
INSERT INTO public.planet VALUES (14, 'TRAPPIST-1e', true, 11800, 7, 9, 5.6);
INSERT INTO public.planet VALUES (15, 'Kepler-442b', true, 11800, 6, 9, 5.0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow', 220, 5, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'White', 6, 0, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red', 30, 8, 1);
INSERT INTO public.star VALUES (4, 'Rigel', 'Blue', 18, 8, 1);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 'Red', 32, 5, 1);
INSERT INTO public.star VALUES (6, 'Vega', 'White', 13, 0, 1);
INSERT INTO public.star VALUES (7, 'Deneb', 'Blue-white', 25, 10, 1);
INSERT INTO public.star VALUES (8, 'NGC 604 Star A', 'Blue', 150, 3, 3);
INSERT INTO public.star VALUES (9, 'M87 Nova Star', 'White', 200, 2, 4);
INSERT INTO public.star VALUES (10, 'Cartwheel OB Star', 'Blue', 180, 2, 6);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 25, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key1 UNIQUE (name);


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
-- Name: comet comet_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

