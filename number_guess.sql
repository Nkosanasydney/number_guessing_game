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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES ('Kefilwe', 1, 15);
INSERT INTO public.users VALUES ('user_1780332039789', 2, 373);
INSERT INTO public.users VALUES ('user_1780332039790', 5, 34);
INSERT INTO public.users VALUES ('user_1780333934139', 2, 603);
INSERT INTO public.users VALUES ('user_1780332182460', 2, 541);
INSERT INTO public.users VALUES ('user_1780333934140', 5, 188);
INSERT INTO public.users VALUES ('user_1780332182461', 5, 41);
INSERT INTO public.users VALUES ('user_1780335218950', 2, 886);
INSERT INTO public.users VALUES ('user_1780332454703', 2, 95);
INSERT INTO public.users VALUES ('user_1780332454704', 5, 217);
INSERT INTO public.users VALUES ('user_1780333952611', 2, 148);
INSERT INTO public.users VALUES ('user_1780335218951', 5, 51);
INSERT INTO public.users VALUES ('user_1780333005315', 2, 951);
INSERT INTO public.users VALUES ('user_1780333952612', 5, 37);
INSERT INTO public.users VALUES ('user_1780333005316', 5, 77);
INSERT INTO public.users VALUES ('user_1780333189751', 2, 99);
INSERT INTO public.users VALUES ('user_1780334217300', 2, 106);
INSERT INTO public.users VALUES ('user_1780333189752', 5, 182);
INSERT INTO public.users VALUES ('user_1780335327883', 2, 331);
INSERT INTO public.users VALUES ('user_1780334217301', 5, 354);
INSERT INTO public.users VALUES ('user_1780333417190', 2, 498);
INSERT INTO public.users VALUES ('user_1780333417191', 5, 101);
INSERT INTO public.users VALUES ('user_1780335327884', 5, 395);
INSERT INTO public.users VALUES ('user_1780333619180', 2, 744);
INSERT INTO public.users VALUES ('user_1780334426401', 2, 663);
INSERT INTO public.users VALUES ('user_1780333619181', 5, 160);
INSERT INTO public.users VALUES ('user_1780334426402', 5, 196);
INSERT INTO public.users VALUES ('user_1780333724873', 2, 340);
INSERT INTO public.users VALUES ('user_1780333724874', 5, 293);
INSERT INTO public.users VALUES ('user_1780334439176', 2, 408);
INSERT INTO public.users VALUES ('user_1780336001643', 2, 81);
INSERT INTO public.users VALUES ('user_1780334439177', 5, 86);
INSERT INTO public.users VALUES ('user_1780336001644', 5, 177);
INSERT INTO public.users VALUES ('user_1780334601899', 2, 76);
INSERT INTO public.users VALUES ('user_1780334601900', 5, 367);
INSERT INTO public.users VALUES ('user_1780336589812', 2, 176);
INSERT INTO public.users VALUES ('user_1780335063430', 2, 230);
INSERT INTO public.users VALUES ('user_1780335063431', 5, 67);
INSERT INTO public.users VALUES ('user_1780336589813', 5, 142);
INSERT INTO public.users VALUES ('ok', 0, NULL);
INSERT INTO public.users VALUES ('user_1780335116666', 1, 997);
INSERT INTO public.users VALUES ('user_1780335116667', 5, 107);
INSERT INTO public.users VALUES ('user_1780336692453', 2, 299);
INSERT INTO public.users VALUES ('user_1780336692454', 5, 79);
INSERT INTO public.users VALUES ('Nkosana', 3, 14);
INSERT INTO public.users VALUES ('user_1780337136270', 2, 126);
INSERT INTO public.users VALUES ('user_1780337136271', 5, 24);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (username);


--
-- PostgreSQL database dump complete
--

