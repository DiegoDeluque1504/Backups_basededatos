--
-- PostgreSQL database dump
--

\restrict OYKS8f3PSlvSuVOJiPwXuDoOaFan8h2YobcHc6h4zEFHWkHwn5paOStvcqlEQTh

-- Dumped from database version 15.14 (Debian 15.14-1.pgdg13+1)
-- Dumped by pg_dump version 15.14 (Debian 15.14-1.pgdg13+1)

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
-- Name: categories; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    category_name character varying(100) NOT NULL,
    category_description character varying(255)
);


ALTER TABLE public.categories OWNER TO diego15;

--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.categories_id_seq OWNER TO diego15;

--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- Name: deliveries; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.deliveries (
    id integer NOT NULL,
    delivery_address character varying(255),
    delivery_phone character varying(20),
    delivery_customer_name character varying(100),
    delivery_cost numeric(10,2),
    delivery_person_id integer
);


ALTER TABLE public.deliveries OWNER TO diego15;

--
-- Name: deliveries_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.deliveries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.deliveries_id_seq OWNER TO diego15;

--
-- Name: deliveries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.deliveries_id_seq OWNED BY public.deliveries.id;


--
-- Name: delivery_persons; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.delivery_persons (
    id integer NOT NULL,
    delivery_person_name character varying(100),
    delivery_person_phone character varying(20),
    delivery_person_status character varying(50)
);


ALTER TABLE public.delivery_persons OWNER TO diego15;

--
-- Name: delivery_persons_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.delivery_persons_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.delivery_persons_id_seq OWNER TO diego15;

--
-- Name: delivery_persons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.delivery_persons_id_seq OWNED BY public.delivery_persons.id;


--
-- Name: dishes; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.dishes (
    id integer NOT NULL,
    dish_name character varying(100) NOT NULL,
    dish_description character varying(255),
    dish_price numeric(10,2),
    category_id integer
);


ALTER TABLE public.dishes OWNER TO diego15;

--
-- Name: dishes_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.dishes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dishes_id_seq OWNER TO diego15;

--
-- Name: dishes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.dishes_id_seq OWNED BY public.dishes.id;


--
-- Name: dishes_ingredients; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.dishes_ingredients (
    dish_id integer NOT NULL,
    ingredient_id integer NOT NULL,
    ingredient_quantity numeric(10,2)
);


ALTER TABLE public.dishes_ingredients OWNER TO diego15;

--
-- Name: ingredients; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.ingredients (
    id integer NOT NULL,
    ingredient_name character varying(100) NOT NULL,
    ingredient_description character varying(255),
    ingredient_unit_measure character varying(50)
);


ALTER TABLE public.ingredients OWNER TO diego15;

--
-- Name: ingredients_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.ingredients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.ingredients_id_seq OWNER TO diego15;

--
-- Name: ingredients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.ingredients_id_seq OWNED BY public.ingredients.id;


--
-- Name: order_details; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.order_details (
    id integer NOT NULL,
    detail_quantity integer,
    detail_unit_price numeric(10,2),
    detail_subtotal numeric(10,2),
    order_id integer,
    dish_id integer
);


ALTER TABLE public.order_details OWNER TO diego15;

--
-- Name: order_details_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.order_details_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_details_id_seq OWNER TO diego15;

--
-- Name: order_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.order_details_id_seq OWNED BY public.order_details.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    order_date date,
    order_status character varying(50),
    order_total numeric(10,2),
    table_id integer,
    delivery_id integer,
    order_type character varying(50)
);


ALTER TABLE public.orders OWNER TO diego15;

--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.orders_id_seq OWNER TO diego15;

--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: orders_promotions; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.orders_promotions (
    order_id integer NOT NULL,
    promotion_id integer NOT NULL,
    discount_applied numeric(10,2)
);


ALTER TABLE public.orders_promotions OWNER TO diego15;

--
-- Name: payments; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.payments (
    id integer NOT NULL,
    payment_method character varying(50),
    payment_amount numeric(10,2),
    payment_date date,
    payment_status character varying(50),
    order_id integer
);


ALTER TABLE public.payments OWNER TO diego15;

--
-- Name: payments_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.payments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.payments_id_seq OWNER TO diego15;

--
-- Name: payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.payments_id_seq OWNED BY public.payments.id;


--
-- Name: promotions; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.promotions (
    id integer NOT NULL,
    promotion_name character varying(100),
    promotion_description character varying(255),
    promotion_discount numeric(5,2),
    promotion_start_date date,
    promotion_end_date date
);


ALTER TABLE public.promotions OWNER TO diego15;

--
-- Name: promotions_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.promotions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.promotions_id_seq OWNER TO diego15;

--
-- Name: promotions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.promotions_id_seq OWNED BY public.promotions.id;


--
-- Name: tables; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.tables (
    id integer NOT NULL,
    table_number integer NOT NULL,
    table_capacity integer,
    table_status character varying(50)
);


ALTER TABLE public.tables OWNER TO diego15;

--
-- Name: tables_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.tables_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tables_id_seq OWNER TO diego15;

--
-- Name: tables_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.tables_id_seq OWNED BY public.tables.id;


--
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- Name: deliveries id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.deliveries ALTER COLUMN id SET DEFAULT nextval('public.deliveries_id_seq'::regclass);


--
-- Name: delivery_persons id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.delivery_persons ALTER COLUMN id SET DEFAULT nextval('public.delivery_persons_id_seq'::regclass);


--
-- Name: dishes id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes ALTER COLUMN id SET DEFAULT nextval('public.dishes_id_seq'::regclass);


--
-- Name: ingredients id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.ingredients ALTER COLUMN id SET DEFAULT nextval('public.ingredients_id_seq'::regclass);


--
-- Name: order_details id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.order_details ALTER COLUMN id SET DEFAULT nextval('public.order_details_id_seq'::regclass);


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: payments id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.payments ALTER COLUMN id SET DEFAULT nextval('public.payments_id_seq'::regclass);


--
-- Name: promotions id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.promotions ALTER COLUMN id SET DEFAULT nextval('public.promotions_id_seq'::regclass);


--
-- Name: tables id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.tables ALTER COLUMN id SET DEFAULT nextval('public.tables_id_seq'::regclass);


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.categories (id, category_name, category_description) FROM stdin;
\.


--
-- Data for Name: deliveries; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.deliveries (id, delivery_address, delivery_phone, delivery_customer_name, delivery_cost, delivery_person_id) FROM stdin;
\.


--
-- Data for Name: delivery_persons; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.delivery_persons (id, delivery_person_name, delivery_person_phone, delivery_person_status) FROM stdin;
\.


--
-- Data for Name: dishes; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.dishes (id, dish_name, dish_description, dish_price, category_id) FROM stdin;
\.


--
-- Data for Name: dishes_ingredients; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.dishes_ingredients (dish_id, ingredient_id, ingredient_quantity) FROM stdin;
\.


--
-- Data for Name: ingredients; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.ingredients (id, ingredient_name, ingredient_description, ingredient_unit_measure) FROM stdin;
\.


--
-- Data for Name: order_details; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.order_details (id, detail_quantity, detail_unit_price, detail_subtotal, order_id, dish_id) FROM stdin;
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.orders (id, order_date, order_status, order_total, table_id, delivery_id, order_type) FROM stdin;
\.


--
-- Data for Name: orders_promotions; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.orders_promotions (order_id, promotion_id, discount_applied) FROM stdin;
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.payments (id, payment_method, payment_amount, payment_date, payment_status, order_id) FROM stdin;
\.


--
-- Data for Name: promotions; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.promotions (id, promotion_name, promotion_description, promotion_discount, promotion_start_date, promotion_end_date) FROM stdin;
\.


--
-- Data for Name: tables; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.tables (id, table_number, table_capacity, table_status) FROM stdin;
\.


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.categories_id_seq', 1, false);


--
-- Name: deliveries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.deliveries_id_seq', 1, false);


--
-- Name: delivery_persons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.delivery_persons_id_seq', 1, false);


--
-- Name: dishes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.dishes_id_seq', 1, false);


--
-- Name: ingredients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.ingredients_id_seq', 1, false);


--
-- Name: order_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.order_details_id_seq', 1, false);


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, false);


--
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.payments_id_seq', 1, false);


--
-- Name: promotions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.promotions_id_seq', 1, false);


--
-- Name: tables_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.tables_id_seq', 1, false);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: deliveries deliveries_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_pkey PRIMARY KEY (id);


--
-- Name: delivery_persons delivery_persons_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.delivery_persons
    ADD CONSTRAINT delivery_persons_pkey PRIMARY KEY (id);


--
-- Name: dishes_ingredients dishes_ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes_ingredients
    ADD CONSTRAINT dishes_ingredients_pkey PRIMARY KEY (dish_id, ingredient_id);


--
-- Name: dishes dishes_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes
    ADD CONSTRAINT dishes_pkey PRIMARY KEY (id);


--
-- Name: ingredients ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.ingredients
    ADD CONSTRAINT ingredients_pkey PRIMARY KEY (id);


--
-- Name: order_details order_details_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: orders_promotions orders_promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders_promotions
    ADD CONSTRAINT orders_promotions_pkey PRIMARY KEY (order_id, promotion_id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: promotions promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.promotions
    ADD CONSTRAINT promotions_pkey PRIMARY KEY (id);


--
-- Name: tables tables_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.tables
    ADD CONSTRAINT tables_pkey PRIMARY KEY (id);


--
-- Name: deliveries deliveries_delivery_person_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_delivery_person_id_fkey FOREIGN KEY (delivery_person_id) REFERENCES public.delivery_persons(id);


--
-- Name: dishes dishes_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes
    ADD CONSTRAINT dishes_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id);


--
-- Name: dishes_ingredients dishes_ingredients_dish_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes_ingredients
    ADD CONSTRAINT dishes_ingredients_dish_id_fkey FOREIGN KEY (dish_id) REFERENCES public.dishes(id);


--
-- Name: dishes_ingredients dishes_ingredients_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes_ingredients
    ADD CONSTRAINT dishes_ingredients_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredients(id);


--
-- Name: order_details order_details_dish_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_dish_id_fkey FOREIGN KEY (dish_id) REFERENCES public.dishes(id);


--
-- Name: order_details order_details_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- Name: orders orders_delivery_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_delivery_id_fkey FOREIGN KEY (delivery_id) REFERENCES public.deliveries(id);


--
-- Name: orders_promotions orders_promotions_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders_promotions
    ADD CONSTRAINT orders_promotions_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- Name: orders_promotions orders_promotions_promotion_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders_promotions
    ADD CONSTRAINT orders_promotions_promotion_id_fkey FOREIGN KEY (promotion_id) REFERENCES public.promotions(id);


--
-- Name: orders orders_table_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_table_id_fkey FOREIGN KEY (table_id) REFERENCES public.tables(id);


--
-- Name: payments payments_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- PostgreSQL database dump complete
--

\unrestrict OYKS8f3PSlvSuVOJiPwXuDoOaFan8h2YobcHc6h4zEFHWkHwn5paOStvcqlEQTh

