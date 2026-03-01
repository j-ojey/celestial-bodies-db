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
						   orbit_period_years integer NOT NULL,
						   is_periodic boolean NOT NULL,
						   description text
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
	age_in_millions_of_years integer NOT NULL,
	galaxy_type text NOT NULL,
	name character varying(100),
							description text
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
						  years_to_orbit_planet integer NOT NULL,
						  distance_from_earth numeric(9,1),
						  planet_id integer NOT NULL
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
	name character varying(100),
							has_life boolean NOT NULL,
							is_spherical boolean,
							age_in_millions_of_years integer NOT NULL,
							distance_from_earth integer,
							planet_types character varying(30),
							star_id integer NOT NULL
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
						  distance_from_earth integer NOT NULL,
						  age_in_millions_of_years integer,
						  is_big boolean,
						  galaxy_id integer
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

INSERT INTO public.comet VALUES (1, 'Halley', 76, true, 'Famous periodic comet');
INSERT INTO public.comet VALUES (2, 'Encke', 3, true, 'Short-period comet');
INSERT INTO public.comet VALUES (3, 'Hale-Bopp', 2520, false, 'Bright comet of 1997');
INSERT INTO public.comet VALUES (4, 'Hyakutake', 13000, false, 'Comet seen in 1996');
INSERT INTO public.comet VALUES (5, 'Swift-Tuttle', 133, true, 'Parent body of Perseids meteor shower');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 13600, 'Spiral', 'Milky Way', NULL);
INSERT INTO public.galaxy VALUES (2, 10000, 'Spiral', 'Andromeda', NULL);
INSERT INTO public.galaxy VALUES (3, 13000, 'Spiral', 'Triangulum', NULL);
INSERT INTO public.galaxy VALUES (4, 9000, 'Elliptical', 'Sombrero', NULL);
INSERT INTO public.galaxy VALUES (5, 12000, 'Spiral', 'Whirlpool', NULL);
INSERT INTO public.galaxy VALUES (6, 11000, 'Spiral', 'Messier 81', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, 0.4, 13);
INSERT INTO public.moon VALUES (2, 'Phobos', 0, 0.2, 14);
INSERT INTO public.moon VALUES (3, 'Deimos', 1, 0.2, 14);
INSERT INTO public.moon VALUES (4, 'Io', 2, 628.0, 16);
INSERT INTO public.moon VALUES (5, 'Europa', 4, 628.0, 16);
INSERT INTO public.moon VALUES (6, 'Ganymede', 7, 628.0, 16);
INSERT INTO public.moon VALUES (7, 'Callisto', 17, 628.0, 16);
INSERT INTO public.moon VALUES (8, 'Titan', 16, 1275.0, 17);
INSERT INTO public.moon VALUES (9, 'Rhea', 5, 1275.0, 17);
INSERT INTO public.moon VALUES (10, 'Iapetus', 79, 1275.0, 17);
INSERT INTO public.moon VALUES (11, 'Proxima b I', 1, 4.0, 18);
INSERT INTO public.moon VALUES (12, 'Sirius B I', 2, 8.0, 19);
INSERT INTO public.moon VALUES (13, 'Sirius B II', 3, 8.0, 19);
INSERT INTO public.moon VALUES (14, 'Rigel I-a', 1, 860.0, 20);
INSERT INTO public.moon VALUES (15, 'Rigel I-b', 2, 860.0, 20);
INSERT INTO public.moon VALUES (16, 'Rigel II-a', 1, 861.0, 21);
INSERT INTO public.moon VALUES (17, 'Rigel II-b', 2, 861.0, 21);
INSERT INTO public.moon VALUES (18, 'Betelgeuse I-a', 1, 643.0, 22);
INSERT INTO public.moon VALUES (19, 'Vega I-a', 1, 26.0, 23);
INSERT INTO public.moon VALUES (20, 'Vega II-a', 1, 27.0, 24);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (13, 'Earth', true, true, 4540, 0, 'Terrestrial', 7);
INSERT INTO public.planet VALUES (14, 'Mars', false, true, 4500, 78, 'Terrestrial', 7);
INSERT INTO public.planet VALUES (15, 'Venus', false, true, 4500, 41, 'Terrestrial', 7);
INSERT INTO public.planet VALUES (16, 'Jupiter', false, true, 4500, 628, 'Gas Giant', 7);
INSERT INTO public.planet VALUES (17, 'Saturn', false, true, 4500, 1275, 'Gas Giant', 7);
INSERT INTO public.planet VALUES (18, 'Proxima b', false, true, 4500, 4, 'Terrestrial', 8);
INSERT INTO public.planet VALUES (19, 'Sirius B Planet', false, true, 200, 8, 'Gas Giant', 9);
INSERT INTO public.planet VALUES (20, 'Rigel I', false, true, 8, 860, 'Gas Giant', 11);
INSERT INTO public.planet VALUES (21, 'Rigel II', false, true, 8, 861, 'Terrestrial', 11);
INSERT INTO public.planet VALUES (22, 'Betelgeuse I', false, true, 8, 643, 'Gas Giant', 10);
INSERT INTO public.planet VALUES (23, 'Vega I', false, true, 455, 26, 'Terrestrial', 12);
INSERT INTO public.planet VALUES (24, 'Vega II', false, true, 455, 27, 'Terrestrial', 12);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (7, 'Sun', 0, 4600, true, 1);
INSERT INTO public.star VALUES (8, 'Proxima Centauri', 4, 4500, false, 1);
INSERT INTO public.star VALUES (9, 'Sirius', 8, 242, true, 1);
INSERT INTO public.star VALUES (10, 'Betelgeuse', 642, 8, true, 2);
INSERT INTO public.star VALUES (11, 'Rigel', 860, 8, true, 2);
INSERT INTO public.star VALUES (12, 'Vega', 25, 455, false, 3);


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

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 24, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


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

