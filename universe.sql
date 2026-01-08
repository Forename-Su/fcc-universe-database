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
    name character varying(60) NOT NULL,
    description text,
    galaxy_type_id integer,
    diametr_in_light_years integer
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
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_types_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_types_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_types_galaxy_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer,
    description text,
    is_spherical boolean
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
    name character varying(30) NOT NULL,
    description text,
    has_atmosphere boolean,
    planet_id integer NOT NULL,
    star_id integer,
    distance_from_star_in_million_kilometers numeric(9,3),
    has_life boolean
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
    name character varying(30) NOT NULL,
    description text,
    galaxy_id integer NOT NULL,
    age_in_millions_of_years integer,
    stars_quantity_in_sistem integer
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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy (M31)', 'The nearest large spiral galaxy, visible to the naked eye as a nebulous spot.', 1, NULL);
INSERT INTO public.galaxy VALUES (3, 'Large Magellanic Cloud', 'A bright irregular satellite galaxy of the Milky Way, clearly visible from the Southern Hemisphere.', 2, NULL);
INSERT INTO public.galaxy VALUES (4, 'The Triangulum Galaxy (M 33, NGC 598)', 'The Triangulum Galaxy (M 33, NGC 598) is a spiral galaxy of the Sc type, one of the closest galaxies to the Milky Way, located 850 kiloparsecs away from it.', 1, NULL);
INSERT INTO public.galaxy VALUES (6, 'M 51 (M51A, NGC 5194, PGC 47404, the Whirlpool Galaxy)', 'M 51 (M51A, NGC 5194, PGC 47404, the Whirlpool Galaxy) is a spiral galaxy in the constellation Canes Venatici, discovered in 1773 by Charles Messier; it was the first galaxy in which a spiral structure was discovered. It is a member of the M51 group of galaxies.', 1, NULL);
INSERT INTO public.galaxy VALUES (5, 'The Sombrero Galaxy (M 104, NGC 4594)', 'The Sombrero Galaxy (M 104, NGC 4594) is a complex galaxy in the constellation Virgo, located 29.3 (± 1.6) million light-years from Earth (8.98 ± 0.49 million parsecs). Its diameter is approximately 50,000 light-years.', 2, NULL);
INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'The Milky Way (our galaxy): We are located inside it, so it appears as a bright band in the night sky.', 1, 100000);


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type VALUES (1, 'Spiral', 'Spiral galaxies (S): These have a flat disk with a bright core and swirling arms, containing gas, dust, and young stars. They are classified as either normal (S) or barred (SB).');
INSERT INTO public.galaxy_type VALUES (2, 'Irregular', 'Irregular galaxies (I): Lacking a clear symmetrical structure, often the result of collisions and interactions.');
INSERT INTO public.galaxy_type VALUES (3, 'Elliptical', 'Elliptical galaxies (E): Spherical or elongated, composed primarily of old stars, with little gas or dust, and no bright arms. They range in size from E0 (nearly spherical) to E7 (highly elongated).');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'The Moon is Earth''s only natural satellite. It is the closest satellite to the Sun, as the planets closest to the Sun (Mercury and Venus) do not have satellites.', true);
INSERT INTO public.moon VALUES (2, 'Io', 5, 'Io is a moon of Jupiter, the closest of the four Galilean moons. It is named after the mythological Io, a priestess of Hera and lover of Zeus. It has a diameter of 3,642 km, making it the fourth-largest moon in the Solar System.', true);
INSERT INTO public.moon VALUES (3, 'Europa', 5, 'Europa is the sixth-most distant moon of Jupiter and the smallest of the four Galilean moons.', true);
INSERT INTO public.moon VALUES (4, 'Ganymede', 5, 'Ganymede (Ancient Greek: Γανυμήδης) is one of the Galilean satellites of Jupiter, the seventh most distant from it among all its satellites and the largest satellite in the Solar System.', true);
INSERT INTO public.moon VALUES (5, 'Callisto', 5, 'Callisto (Latin: Callisto; Ancient Greek: Καλλιστώ) is the second-largest moon of Jupiter (after Ganymede), one of the four Galilean moons, and the most distant of them from the planet. It is the third-largest moon in the Solar System after Ganymede and Titan.', true);
INSERT INTO public.moon VALUES (6, 'Titan', 6, 'Titan (Ancient Greek: Τιτάν) is the largest moon of Saturn and the second-largest moon in the Solar System after Jupiter''s moon Ganymede, which it is only 116 km smaller in diameter. It is the only body in the Solar System besides Earth for which stable liquid has been demonstrated to exist on its surface.', true);
INSERT INTO public.moon VALUES (7, 'Rhea', 6, 'Rhea (Latin: Rhea, Ancient Greek: Ῥέα) is the second-largest moon of Saturn, the ninth-largest, and tenth-most massive moon in the Solar System. It is the fifth-most distant of Saturn''s seven major moons.', true);
INSERT INTO public.moon VALUES (8, 'Iapetus', 6, 'Iapetus (Ancient Greek: Ἰαπετός) is the third-largest moon of Saturn and the twenty-fourth-farthest from it of its 146 known moons. It is also known as Saturn VIII. It is the farthest from Saturn of its seven largest moons and the eleventh-largest moon in the Solar System.', true);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 'Enceladus (Ancient Greek: Ἐγκέλαδος, English: Enceladus) is the sixth-largest moon of Saturn and the fourteenth-farthest from it among its 274 known moons (as of March 2025). It is designated Saturn II. It is the seventeenth-largest moon in the Solar System.', true);
INSERT INTO public.moon VALUES (10, 'Dione', 6, 'Dione (Ancient Greek: Διώνη, Latin: Dione), or Saturn IV, is the fourth-largest satellite of Saturn and the fourth-most distant of the planet''s seven largest moons. It is the fifteenth-largest and largest satellite in the Solar System.', true);
INSERT INTO public.moon VALUES (11, 'Tethys', 6, 'Tethys (Ancient Greek: Τηθύς; Latinized form Tethys) is the fifth largest and most massive moon of Saturn and the fifteenth most distant from the planet. It is a medium-sized moon, with a diameter of approximately 1,060 km.', true);
INSERT INTO public.moon VALUES (12, 'Mimas', 6, 'Mimas is a moon of Saturn discovered on September 17, 1789, by William Herschel. It is named after Mimas, one of the giants of Greek mythology. It is also designated Saturn I.', true);
INSERT INTO public.moon VALUES (13, 'Titania', 7, 'Titania is the largest moon of Uranus and the eighth-largest moon in the Solar System. It was discovered by William Herschel on January 11, 1787 (six years after his discovery of Uranus). It is named after the fairy queen from William Shakespeare''s A Midsummer Night''s Dream', true);
INSERT INTO public.moon VALUES (14, 'Oberon', 7, 'Oberon is the second-largest and most massive moon of Uranus, the ninth-largest moon by mass, and the tenth-largest moon in the Solar System.', true);
INSERT INTO public.moon VALUES (15, 'Umbriel', 7, 'Umbriel is a satellite of the planet Uranus, discovered by William Lassell on October 24, 1851. It is named after the dwarf from Alexander Pope''s parody poem "The Rape of the Lock".', true);
INSERT INTO public.moon VALUES (16, 'Ariel', 7, 'Ariel is the fourth largest satellite of Uranus.', true);
INSERT INTO public.moon VALUES (17, 'Miranda', 7, 'Miranda, also known as Uranus V, is the closest and smallest of the five major moons of Uranus.', true);
INSERT INTO public.moon VALUES (18, 'Triton', 8, 'Triton (Ancient Greek: Τρίτων) is the largest satellite of Neptune, discovered by the English astronomer William Lassell on October 10, 1846. It is the seventh-largest satellite in the Solar System and the only large satellite in the Solar System with a retrograde orbit.', true);
INSERT INTO public.moon VALUES (19, 'Proteus', 8, 'Proteus (Ancient Greek: Πρωτεύς), also known as Neptune VIII, is the second-largest moon of Neptune and its largest inner satellite. Proteus is also the largest non-spherical moon in the Solar System. It is named after Proteus, a sea deity in Greek mythology.', false);
INSERT INTO public.moon VALUES (20, 'Phobos', 4, 'Phobos (from the ancient Greek φόβος "fear") is one of the two satellites of Mars (along with Deimos).', false);
INSERT INTO public.moon VALUES (21, 'Deimos', 4, 'Deimos (Greek: Δείμος "horror") is one of the two moons of Mars (along with Phobos). It was discovered by the American astronomer Asaph Hall in 1877 and named after the ancient Greek god of terror, Deimos, son of the god of war, Ares.', false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', 'Mercury is the closest planet to the Sun and the smallest in the Solar System.', false, 1, 1, 46.000, false);
INSERT INTO public.planet VALUES ('Venus', 'Venus is the second planet from the Sun and the sixth largest planet in the Solar System, along with Mercury, Earth, and Mars, belonging to the family of terrestrial planets.', true, 2, 1, 107.476, false);
INSERT INTO public.planet VALUES ('Earth', 'Earth is the third planet in the Solar System by distance from the Sun. It is the densest, fifth largest in diameter and mass among all the planets in the Solar System, and the largest of the terrestrial planets, which also includes Mercury, Venus, and Mars.', true, 3, 1, 147.098, true);
INSERT INTO public.planet VALUES ('Mars', 'Mars is the fourth planet from the Sun and the seventh largest in the Solar System. Along with Mercury, Venus, and Earth, it belongs to the family of terrestrial planets. It is named after Mars, the ancient Roman god of war, corresponding to the ancient Greek god Ares.', true, 4, 1, 206.655, false);
INSERT INTO public.planet VALUES ('Jupiter', 'Jupiter is the largest planet in the Solar System, the fifth farthest from the Sun. Along with Saturn, Jupiter is classified as a gas giant.', true, 5, 1, 740.573, false);
INSERT INTO public.planet VALUES ('Saturn', 'Saturn is the sixth planet from the Sun and the second largest planet in the Solar System after Jupiter. Saturn is classified as a gas giant. The planet is named after the Roman god of agriculture.', true, 6, 1, 1353.572, false);
INSERT INTO public.planet VALUES ('Uranus', 'Uranus is a planet in the Solar System, the seventh farthest from the Sun, the third largest in diameter, and the fourth most massive. It was discovered in 1781 by the English astronomer William Herschel and named after the Greek god of the sky, Uranus.', true, 7, 1, 2748.938, false);
INSERT INTO public.planet VALUES ('Neptune', 'Neptune is the eighth and farthest planet from the Sun in the Solar System. Its mass is 17.2 times that of Earth, making it the third-largest planet in the Solar System. In terms of equatorial diameter, Neptune is fourth, 3.9 times larger than Earth. The planet is named after Neptune, the Roman god of the sea.', true, 8, 1, 4452.940, false);
INSERT INTO public.planet VALUES ('Proxima Centauri b', 'Proxima Centauri b (also known as Proxima b) is an exoplanet orbiting the red dwarf Proxima Centauri, the closest star to the Sun. It may also be designated Alpha Centauri C b, as Proxima Centauri is the third (smallest) stellar component in the Alpha Centauri system.', NULL, 9, 7, NULL, NULL);
INSERT INTO public.planet VALUES ('TRAPPIST-1 b', 'TRAPPIST-1 b is an exoplanet orbiting the star TRAPPIST-1 in the constellation Aquarius, similar in size to Earth. It is the closest of the seven planets in the system.', NULL, 10, 8, NULL, NULL);
INSERT INTO public.planet VALUES ('TRAPPIST-1 c', 'TRAPPIST-1 c is an exoplanet orbiting the star TRAPPIST-1 in the constellation Aquarius, classified as an Earth-sized planet. It is the second-most distant of the seven planets in the system.', NULL, 11, 8, NULL, NULL);
INSERT INTO public.planet VALUES ('TRAPPIST-1 d', 'TRAPPIST-1 d is an exoplanet orbiting the star TRAPPIST-1 in the constellation Aquarius, possibly a rocky planet. It is the third most distant of the seven planets in the system.', NULL, 12, 8, NULL, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The Sun is the only star in the Solar System, around which all other objects revolve.', 1, 4600, 1);
INSERT INTO public.star VALUES (2, 'Sirius A', 'Sirius A is the main star in the Sirius system and the brightest star in Earth''s night sky.', 1, 250, 2);
INSERT INTO public.star VALUES (3, 'Sirius B', 'Sirius B is a white dwarf that is a companion to the brightest star in the night sky, Sirius A.', 1, 250, 2);
INSERT INTO public.star VALUES (4, 'Vega', 'Vega is the brightest star in the constellation Lyra, the fifth-brightest star in the night sky and the second (after Arcturus) in the Northern Hemisphere, and the third-brightest star (after Sirius and Arcturus) that can be observed in Russia and neighboring countries.', 1, 455, 1);
INSERT INTO public.star VALUES (5, 'Arcturus, HD 124897', 'Arcturus, HD 124897, is a solitary star in the constellation Bootes, approximately 37.3 light-years (11.4 parsecs) from the Sun, based on parallax distance.', 1, 7100, 1);
INSERT INTO public.star VALUES (6, 'Procyon A', 'Procyon A is a yellowish-white star of spectral type F, slightly larger and 7.7 times brighter than the Sun.', 1, 1700, 2);
INSERT INTO public.star VALUES (7, 'Proxima Centauri', 'Proxima Centauri (from Latin proxima - closest), Alpha Centauri C is a star, a red dwarf, belonging to the Alpha Centauri star system, the closest star to the Sun.', 1, 4850, 3);
INSERT INTO public.star VALUES (8, 'TRAPPIST-1', 'TRAPPIST-1 (also 2MASS J23062928-0502285 or EPIC 246199087) is a single star hosting a system of seven planets, three of which are in the habitable zone.', 1, 7600, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: galaxy_types_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_types_galaxy_type_id_seq', 4, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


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
-- Name: galaxy_type galaxy_type_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_unique UNIQUE (name);


--
-- Name: galaxy_type galaxy_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_types_pkey PRIMARY KEY (galaxy_type_id);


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
-- Name: galaxy galaxy_galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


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

