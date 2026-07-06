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
    name character varying(50) NOT NULL,
    description text,
    size_lyr integer,
    dist_from_earth_lry integer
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
    name character varying(50) NOT NULL,
    description text,
    diameter_mkm numeric,
    dist_from_earth_lyr numeric,
    planet_id integer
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
    name character varying(50) NOT NULL,
    description text,
    diameter_mkm numeric,
    dist_from_earth_lyr numeric,
    has_life boolean,
    imaged boolean,
    star_id integer,
    planet_type_id integer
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
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_type_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_type_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    diameter_mkm numeric,
    dist_from_earth_lyr numeric,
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
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_type_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'The Milky Way is the barred spiral galaxy that contains our Solar System.', 100000, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Andromeda is the nearest major galaxy to the Milky Way and is on a collision course with it.', 220000, 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Triangulum is a nearby spiral galaxy known for its bright star-forming regions.', 60000, 3000000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'The Whirlpool Galaxy is a grand-design spiral galaxy with prominent arms.', 120000, 31000000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'The Sombrero Galaxy is famous for its bright central bulge and thin dust ring.', 50000, 29000000);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 'The Pinwheel Galaxy is a face-on spiral galaxy rich in star-forming activity.', 170000, 21000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'The Moon is Earth''s only natural satellite and the brightest object in the night sky.', 3.474, 0.0, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Phobos is a small irregular moon that orbits Mars very closely.', 0.022, 0.0, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Deimos is the smaller and more distant of Mars'' two moons.', 0.012, 0.0, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Io is a volcanically active moon of Jupiter with a striking sulfurous surface.', 3.643, 0.0, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Europa is a smooth icy moon of Jupiter that may hide an ocean beneath its crust.', 3.122, 0.0, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Ganymede is the largest moon in the Solar System and orbits Jupiter.', 5.268, 0.0, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Callisto is a heavily cratered moon of Jupiter and one of the oldest surfaces in the Solar System.', 4.821, 0.0, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Titan is Saturn''s largest moon and the only moon known to have a thick atmosphere.', 5.151, 0.0, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Enceladus is a bright icy moon of Saturn that sprays water plumes into space.', 0.504, 0.0, 6);
INSERT INTO public.moon VALUES (10, 'Rhea', 'Rhea is a large icy moon of Saturn with a heavily cratered surface.', 1.527, 0.0, 6);
INSERT INTO public.moon VALUES (11, 'Iapetus', 'Iapetus is a dark and bright moon of Saturn with a striking two-tone appearance.', 1.468, 0.0, 6);
INSERT INTO public.moon VALUES (12, 'Dione', 'Dione is an icy moon of Saturn known for its bright wispy streaks.', 1.123, 0.0, 6);
INSERT INTO public.moon VALUES (13, 'Tethys', 'Tethys is a mid-sized moon of Saturn with a large crater named Odysseus.', 1.071, 0.0, 6);
INSERT INTO public.moon VALUES (14, 'Mimas', 'Mimas is a small moon of Saturn that resembles the Death Star.', 0.396, 0.0, 6);
INSERT INTO public.moon VALUES (15, 'Hyperion', 'Hyperion is an irregularly shaped moon of Saturn with a sponge-like appearance.', 0.270, 0.0, 6);
INSERT INTO public.moon VALUES (16, 'Titania', 'Titania is the largest moon of Uranus and one of the most geologically active.', 1.578, 0.0, 7);
INSERT INTO public.moon VALUES (17, 'Oberon', 'Oberon is the outermost major moon of Uranus and has a dark, cratered surface.', 1.523, 0.0, 7);
INSERT INTO public.moon VALUES (18, 'Triton', 'Triton is Neptune''s largest moon and orbits the planet in a retrograde direction.', 2.707, 0.0, 8);
INSERT INTO public.moon VALUES (19, 'Nereid', 'Nereid is a small irregular moon of Neptune with a highly eccentric orbit.', 0.340, 0.0, 8);
INSERT INTO public.moon VALUES (20, 'Proteus', 'Proteus is the second-largest moon of Neptune and is one of the largest known irregular moons.', 0.420, 0.0, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Mercury is the smallest planet in the Solar System and the closest to the Sun.', 4.879, 0.0, false, true, 1, 4);
INSERT INTO public.planet VALUES (2, 'Venus', 'Venus is the hottest planet because its thick atmosphere traps heat efficiently.', 12.104, 0.0, false, true, 1, 4);
INSERT INTO public.planet VALUES (3, 'Earth', 'Earth is the only known planet with confirmed life and liquid surface water.', 12.742, 0.0, true, true, 1, 5);
INSERT INTO public.planet VALUES (4, 'Mars', 'Mars is a cold desert planet known for its giant volcanoes and canyons.', 6.779, 0.0, false, true, 1, 5);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Jupiter is the largest planet in the Solar System and a gas giant with a Great Red Spot.', 139.820, 0.0, false, true, 1, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Saturn is famous for its extensive ring system made of ice and rock.', 116.460, 0.0, false, true, 1, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Uranus is an ice giant that rotates on its side compared with most planets.', 50.724, 0.0, false, true, 1, 2);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Neptune is the farthest planet from the Sun and has powerful winds.', 49.244, 0.0, false, true, 1, 2);
INSERT INTO public.planet VALUES (9, 'Kepler-186f', 'Kepler-186f is an Earth-sized exoplanet in the habitable zone of its star.', 1.100, 500.0, false, false, 2, 5);
INSERT INTO public.planet VALUES (10, 'HD 209458 b', 'HD 209458 b is a hot Jupiter that was one of the first exoplanets ever detected.', 154.000, 150.0, false, false, 3, 1);
INSERT INTO public.planet VALUES (11, 'Gliese 581d', 'Gliese 581d is a super-Earth candidate that has been studied for possible habitability.', 1.900, 20.0, false, false, 5, 5);
INSERT INTO public.planet VALUES (12, 'Proxima Centauri b', 'Proxima Centauri b is an Earth-sized planet orbiting the nearest star to the Sun.', 1.100, 4.2, false, false, 6, 5);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'Gas giant', NULL);
INSERT INTO public.planet_type VALUES (2, 'Ice giant', NULL);
INSERT INTO public.planet_type VALUES (3, 'Ocean planet', NULL);
INSERT INTO public.planet_type VALUES (4, 'Silicate planet', NULL);
INSERT INTO public.planet_type VALUES (5, 'Terrestrial planet', NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The Sun is the star at the center of our Solar System and the source of most energy on Earth.', 1.392, 0.0, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Sirius is the brightest star seen from Earth and is part of the Canis Major constellation.', 2.4, 8.6, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Betelgeuse is a red supergiant star known for its enormous size and variable brightness.', 1180.0, 642.5, 1);
INSERT INTO public.star VALUES (4, 'Polaris', 'Polaris is a bright star that sits very close to the North Celestial Pole.', 46.0, 433.0, 2);
INSERT INTO public.star VALUES (5, 'Antares', 'Antares is a red supergiant star famous for its deep reddish color.', 680.0, 550.0, 2);
INSERT INTO public.star VALUES (6, 'Deneb', 'Deneb is one of the most luminous stars known and is part of the Swan constellation.', 203.0, 2600.0, 3);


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
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 5, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: planet_type planet_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_key UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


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
-- Name: planet fk_planet_planet_type; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_planet_type FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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

