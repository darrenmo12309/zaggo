--
-- PostgreSQL database dump
--

\restrict Oy5FPHWHIxqxfNbbelaS6OWIYuvNSYxPhu2tkV65BqNjb4kVF1WwI865TDDGvMW

-- Dumped from database version 15.17 (Debian 15.17-1.pgdg13+1)
-- Dumped by pg_dump version 15.17 (Debian 15.17-1.pgdg13+1)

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
-- Name: dblink; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS dblink WITH SCHEMA public;


--
-- Name: EXTENSION dblink; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION dblink IS 'connect to other PostgreSQL databases from within a database';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: artist_genres; Type: TABLE; Schema: public; Owner: darrenmo
--

CREATE TABLE public.artist_genres (
    artist_id integer NOT NULL,
    genre_id integer NOT NULL,
    weight integer
);


ALTER TABLE public.artist_genres OWNER TO darrenmo;

--
-- Name: artists; Type: TABLE; Schema: public; Owner: darrenmo
--

CREATE TABLE public.artists (
    id bigint NOT NULL,
    mbid uuid,
    name text NOT NULL,
    ipi text,
    isni text,
    type text,
    begin_date date,
    end_date date,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.artists OWNER TO darrenmo;

--
-- Name: artists_id_seq; Type: SEQUENCE; Schema: public; Owner: darrenmo
--

CREATE SEQUENCE public.artists_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.artists_id_seq OWNER TO darrenmo;

--
-- Name: artists_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: darrenmo
--

ALTER SEQUENCE public.artists_id_seq OWNED BY public.artists.id;


--
-- Name: genres; Type: TABLE; Schema: public; Owner: darrenmo
--

CREATE TABLE public.genres (
    id integer NOT NULL,
    mb_genre_id integer,
    name text NOT NULL,
    parent_mb_genre_id integer,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.genres OWNER TO darrenmo;

--
-- Name: genres_id_seq; Type: SEQUENCE; Schema: public; Owner: darrenmo
--

CREATE SEQUENCE public.genres_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.genres_id_seq OWNER TO darrenmo;

--
-- Name: genres_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: darrenmo
--

ALTER SEQUENCE public.genres_id_seq OWNED BY public.genres.id;


--
-- Name: song_artists; Type: TABLE; Schema: public; Owner: darrenmo
--

CREATE TABLE public.song_artists (
    song_id bigint NOT NULL,
    artist_id bigint NOT NULL,
    role text DEFAULT 'primary'::text
);


ALTER TABLE public.song_artists OWNER TO darrenmo;

--
-- Name: song_genres; Type: TABLE; Schema: public; Owner: darrenmo
--

CREATE TABLE public.song_genres (
    song_id integer NOT NULL,
    genre_id integer NOT NULL,
    weight integer
);


ALTER TABLE public.song_genres OWNER TO darrenmo;

--
-- Name: songs; Type: TABLE; Schema: public; Owner: darrenmo
--

CREATE TABLE public.songs (
    id bigint NOT NULL,
    mbid uuid,
    title text NOT NULL,
    language text,
    release_date date,
    country text,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.songs OWNER TO darrenmo;

--
-- Name: songs_id_seq; Type: SEQUENCE; Schema: public; Owner: darrenmo
--

CREATE SEQUENCE public.songs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.songs_id_seq OWNER TO darrenmo;

--
-- Name: songs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: darrenmo
--

ALTER SEQUENCE public.songs_id_seq OWNED BY public.songs.id;


--
-- Name: artists id; Type: DEFAULT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.artists ALTER COLUMN id SET DEFAULT nextval('public.artists_id_seq'::regclass);


--
-- Name: genres id; Type: DEFAULT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.genres ALTER COLUMN id SET DEFAULT nextval('public.genres_id_seq'::regclass);


--
-- Name: songs id; Type: DEFAULT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.songs ALTER COLUMN id SET DEFAULT nextval('public.songs_id_seq'::regclass);


--
-- Name: artist_genres artist_genres_pkey; Type: CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.artist_genres
    ADD CONSTRAINT artist_genres_pkey PRIMARY KEY (artist_id, genre_id);


--
-- Name: artists artists_mbid_key; Type: CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_mbid_key UNIQUE (mbid);


--
-- Name: artists artists_pkey; Type: CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_pkey PRIMARY KEY (id);


--
-- Name: genres genres_mb_genre_id_key; Type: CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_mb_genre_id_key UNIQUE (mb_genre_id);


--
-- Name: genres genres_pkey; Type: CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_pkey PRIMARY KEY (id);


--
-- Name: song_artists song_artists_pkey; Type: CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.song_artists
    ADD CONSTRAINT song_artists_pkey PRIMARY KEY (song_id, artist_id);


--
-- Name: song_genres song_genres_pkey; Type: CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.song_genres
    ADD CONSTRAINT song_genres_pkey PRIMARY KEY (song_id, genre_id);


--
-- Name: songs songs_mbid_key; Type: CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.songs
    ADD CONSTRAINT songs_mbid_key UNIQUE (mbid);


--
-- Name: songs songs_pkey; Type: CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.songs
    ADD CONSTRAINT songs_pkey PRIMARY KEY (id);


--
-- Name: idx_artists_name; Type: INDEX; Schema: public; Owner: darrenmo
--

CREATE INDEX idx_artists_name ON public.artists USING btree (name);


--
-- Name: idx_song_artists_artist_id; Type: INDEX; Schema: public; Owner: darrenmo
--

CREATE INDEX idx_song_artists_artist_id ON public.song_artists USING btree (artist_id);


--
-- Name: idx_song_artists_song_id; Type: INDEX; Schema: public; Owner: darrenmo
--

CREATE INDEX idx_song_artists_song_id ON public.song_artists USING btree (song_id);


--
-- Name: idx_songs_title; Type: INDEX; Schema: public; Owner: darrenmo
--

CREATE INDEX idx_songs_title ON public.songs USING btree (title);


--
-- Name: artist_genres artist_genres_artist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.artist_genres
    ADD CONSTRAINT artist_genres_artist_id_fkey FOREIGN KEY (artist_id) REFERENCES public.artists(id);


--
-- Name: artist_genres artist_genres_genre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.artist_genres
    ADD CONSTRAINT artist_genres_genre_id_fkey FOREIGN KEY (genre_id) REFERENCES public.genres(id);


--
-- Name: song_artists song_artists_artist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.song_artists
    ADD CONSTRAINT song_artists_artist_id_fkey FOREIGN KEY (artist_id) REFERENCES public.artists(id) ON DELETE CASCADE;


--
-- Name: song_artists song_artists_song_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.song_artists
    ADD CONSTRAINT song_artists_song_id_fkey FOREIGN KEY (song_id) REFERENCES public.songs(id) ON DELETE CASCADE;


--
-- Name: song_genres song_genres_genre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.song_genres
    ADD CONSTRAINT song_genres_genre_id_fkey FOREIGN KEY (genre_id) REFERENCES public.genres(id);


--
-- Name: song_genres song_genres_song_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: darrenmo
--

ALTER TABLE ONLY public.song_genres
    ADD CONSTRAINT song_genres_song_id_fkey FOREIGN KEY (song_id) REFERENCES public.songs(id);


--
-- PostgreSQL database dump complete
--

\unrestrict Oy5FPHWHIxqxfNbbelaS6OWIYuvNSYxPhu2tkV65BqNjb4kVF1WwI865TDDGvMW

