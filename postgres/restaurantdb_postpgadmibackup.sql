--
-- PostgreSQL database dump
--

\restrict q95i0XTJ82sw26UN0j9anu5lP4DXzR1ZX6Kbi04RVm3tNkr80hP8MP6wJYbCUhv

-- Dumped from database version 15.14 (Debian 15.14-1.pgdg13+1)
-- Dumped by pg_dump version 17.6

-- Started on 2025-09-07 18:36:32

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 215 (class 1259 OID 41236)
-- Name: categories; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    category_name character varying(100) NOT NULL,
    category_description character varying(255)
);


ALTER TABLE public.categories OWNER TO diego15;

--
-- TOC entry 214 (class 1259 OID 41235)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO diego15;

--
-- TOC entry 3530 (class 0 OID 0)
-- Dependencies: 214
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 227 (class 1259 OID 41285)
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
-- TOC entry 226 (class 1259 OID 41284)
-- Name: deliveries_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.deliveries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.deliveries_id_seq OWNER TO diego15;

--
-- TOC entry 3531 (class 0 OID 0)
-- Dependencies: 226
-- Name: deliveries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.deliveries_id_seq OWNED BY public.deliveries.id;


--
-- TOC entry 221 (class 1259 OID 41259)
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
-- TOC entry 220 (class 1259 OID 41258)
-- Name: delivery_persons_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.delivery_persons_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.delivery_persons_id_seq OWNER TO diego15;

--
-- TOC entry 3532 (class 0 OID 0)
-- Dependencies: 220
-- Name: delivery_persons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.delivery_persons_id_seq OWNED BY public.delivery_persons.id;


--
-- TOC entry 225 (class 1259 OID 41273)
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
-- TOC entry 224 (class 1259 OID 41272)
-- Name: dishes_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.dishes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dishes_id_seq OWNER TO diego15;

--
-- TOC entry 3533 (class 0 OID 0)
-- Dependencies: 224
-- Name: dishes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.dishes_id_seq OWNED BY public.dishes.id;


--
-- TOC entry 234 (class 1259 OID 41342)
-- Name: dishes_ingredients; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.dishes_ingredients (
    dish_id integer NOT NULL,
    ingredient_id integer NOT NULL,
    ingredient_quantity numeric(10,2)
);


ALTER TABLE public.dishes_ingredients OWNER TO diego15;

--
-- TOC entry 217 (class 1259 OID 41245)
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
-- TOC entry 216 (class 1259 OID 41244)
-- Name: ingredients_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.ingredients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ingredients_id_seq OWNER TO diego15;

--
-- TOC entry 3534 (class 0 OID 0)
-- Dependencies: 216
-- Name: ingredients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.ingredients_id_seq OWNED BY public.ingredients.id;


--
-- TOC entry 233 (class 1259 OID 41326)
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
-- TOC entry 232 (class 1259 OID 41325)
-- Name: order_details_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.order_details_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_details_id_seq OWNER TO diego15;

--
-- TOC entry 3535 (class 0 OID 0)
-- Dependencies: 232
-- Name: order_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.order_details_id_seq OWNED BY public.order_details.id;


--
-- TOC entry 229 (class 1259 OID 41297)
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
-- TOC entry 228 (class 1259 OID 41296)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO diego15;

--
-- TOC entry 3536 (class 0 OID 0)
-- Dependencies: 228
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 235 (class 1259 OID 41357)
-- Name: orders_promotions; Type: TABLE; Schema: public; Owner: diego15
--

CREATE TABLE public.orders_promotions (
    order_id integer NOT NULL,
    promotion_id integer NOT NULL,
    discount_applied numeric(10,2)
);


ALTER TABLE public.orders_promotions OWNER TO diego15;

--
-- TOC entry 231 (class 1259 OID 41314)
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
-- TOC entry 230 (class 1259 OID 41313)
-- Name: payments_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.payments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payments_id_seq OWNER TO diego15;

--
-- TOC entry 3537 (class 0 OID 0)
-- Dependencies: 230
-- Name: payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.payments_id_seq OWNED BY public.payments.id;


--
-- TOC entry 223 (class 1259 OID 41266)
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
-- TOC entry 222 (class 1259 OID 41265)
-- Name: promotions_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.promotions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.promotions_id_seq OWNER TO diego15;

--
-- TOC entry 3538 (class 0 OID 0)
-- Dependencies: 222
-- Name: promotions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.promotions_id_seq OWNED BY public.promotions.id;


--
-- TOC entry 219 (class 1259 OID 41252)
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
-- TOC entry 218 (class 1259 OID 41251)
-- Name: tables_id_seq; Type: SEQUENCE; Schema: public; Owner: diego15
--

CREATE SEQUENCE public.tables_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tables_id_seq OWNER TO diego15;

--
-- TOC entry 3539 (class 0 OID 0)
-- Dependencies: 218
-- Name: tables_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: diego15
--

ALTER SEQUENCE public.tables_id_seq OWNED BY public.tables.id;


--
-- TOC entry 3316 (class 2604 OID 41239)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 3322 (class 2604 OID 41288)
-- Name: deliveries id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.deliveries ALTER COLUMN id SET DEFAULT nextval('public.deliveries_id_seq'::regclass);


--
-- TOC entry 3319 (class 2604 OID 41262)
-- Name: delivery_persons id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.delivery_persons ALTER COLUMN id SET DEFAULT nextval('public.delivery_persons_id_seq'::regclass);


--
-- TOC entry 3321 (class 2604 OID 41276)
-- Name: dishes id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes ALTER COLUMN id SET DEFAULT nextval('public.dishes_id_seq'::regclass);


--
-- TOC entry 3317 (class 2604 OID 41248)
-- Name: ingredients id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.ingredients ALTER COLUMN id SET DEFAULT nextval('public.ingredients_id_seq'::regclass);


--
-- TOC entry 3325 (class 2604 OID 41329)
-- Name: order_details id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.order_details ALTER COLUMN id SET DEFAULT nextval('public.order_details_id_seq'::regclass);


--
-- TOC entry 3323 (class 2604 OID 41300)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 3324 (class 2604 OID 41317)
-- Name: payments id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.payments ALTER COLUMN id SET DEFAULT nextval('public.payments_id_seq'::regclass);


--
-- TOC entry 3320 (class 2604 OID 41269)
-- Name: promotions id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.promotions ALTER COLUMN id SET DEFAULT nextval('public.promotions_id_seq'::regclass);


--
-- TOC entry 3318 (class 2604 OID 41255)
-- Name: tables id; Type: DEFAULT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.tables ALTER COLUMN id SET DEFAULT nextval('public.tables_id_seq'::regclass);


--
-- TOC entry 3504 (class 0 OID 41236)
-- Dependencies: 215
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.categories (id, category_name, category_description) FROM stdin;
\.


--
-- TOC entry 3516 (class 0 OID 41285)
-- Dependencies: 227
-- Data for Name: deliveries; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.deliveries (id, delivery_address, delivery_phone, delivery_customer_name, delivery_cost, delivery_person_id) FROM stdin;
\.


--
-- TOC entry 3510 (class 0 OID 41259)
-- Dependencies: 221
-- Data for Name: delivery_persons; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.delivery_persons (id, delivery_person_name, delivery_person_phone, delivery_person_status) FROM stdin;
\.


--
-- TOC entry 3514 (class 0 OID 41273)
-- Dependencies: 225
-- Data for Name: dishes; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.dishes (id, dish_name, dish_description, dish_price, category_id) FROM stdin;
\.


--
-- TOC entry 3523 (class 0 OID 41342)
-- Dependencies: 234
-- Data for Name: dishes_ingredients; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.dishes_ingredients (dish_id, ingredient_id, ingredient_quantity) FROM stdin;
\.


--
-- TOC entry 3506 (class 0 OID 41245)
-- Dependencies: 217
-- Data for Name: ingredients; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.ingredients (id, ingredient_name, ingredient_description, ingredient_unit_measure) FROM stdin;
\.


--
-- TOC entry 3522 (class 0 OID 41326)
-- Dependencies: 233
-- Data for Name: order_details; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.order_details (id, detail_quantity, detail_unit_price, detail_subtotal, order_id, dish_id) FROM stdin;
\.


--
-- TOC entry 3518 (class 0 OID 41297)
-- Dependencies: 229
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.orders (id, order_date, order_status, order_total, table_id, delivery_id, order_type) FROM stdin;
\.


--
-- TOC entry 3524 (class 0 OID 41357)
-- Dependencies: 235
-- Data for Name: orders_promotions; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.orders_promotions (order_id, promotion_id, discount_applied) FROM stdin;
\.


--
-- TOC entry 3520 (class 0 OID 41314)
-- Dependencies: 231
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.payments (id, payment_method, payment_amount, payment_date, payment_status, order_id) FROM stdin;
\.


--
-- TOC entry 3512 (class 0 OID 41266)
-- Dependencies: 223
-- Data for Name: promotions; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.promotions (id, promotion_name, promotion_description, promotion_discount, promotion_start_date, promotion_end_date) FROM stdin;
\.


--
-- TOC entry 3508 (class 0 OID 41252)
-- Dependencies: 219
-- Data for Name: tables; Type: TABLE DATA; Schema: public; Owner: diego15
--

COPY public.tables (id, table_number, table_capacity, table_status) FROM stdin;
\.


--
-- TOC entry 3540 (class 0 OID 0)
-- Dependencies: 214
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.categories_id_seq', 1, false);


--
-- TOC entry 3541 (class 0 OID 0)
-- Dependencies: 226
-- Name: deliveries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.deliveries_id_seq', 1, false);


--
-- TOC entry 3542 (class 0 OID 0)
-- Dependencies: 220
-- Name: delivery_persons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.delivery_persons_id_seq', 1, false);


--
-- TOC entry 3543 (class 0 OID 0)
-- Dependencies: 224
-- Name: dishes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.dishes_id_seq', 1, false);


--
-- TOC entry 3544 (class 0 OID 0)
-- Dependencies: 216
-- Name: ingredients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.ingredients_id_seq', 1, false);


--
-- TOC entry 3545 (class 0 OID 0)
-- Dependencies: 232
-- Name: order_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.order_details_id_seq', 1, false);


--
-- TOC entry 3546 (class 0 OID 0)
-- Dependencies: 228
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, false);


--
-- TOC entry 3547 (class 0 OID 0)
-- Dependencies: 230
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.payments_id_seq', 1, false);


--
-- TOC entry 3548 (class 0 OID 0)
-- Dependencies: 222
-- Name: promotions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.promotions_id_seq', 1, false);


--
-- TOC entry 3549 (class 0 OID 0)
-- Dependencies: 218
-- Name: tables_id_seq; Type: SEQUENCE SET; Schema: public; Owner: diego15
--

SELECT pg_catalog.setval('public.tables_id_seq', 1, false);


--
-- TOC entry 3327 (class 2606 OID 41241)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 3339 (class 2606 OID 41290)
-- Name: deliveries deliveries_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_pkey PRIMARY KEY (id);


--
-- TOC entry 3333 (class 2606 OID 41264)
-- Name: delivery_persons delivery_persons_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.delivery_persons
    ADD CONSTRAINT delivery_persons_pkey PRIMARY KEY (id);


--
-- TOC entry 3347 (class 2606 OID 41346)
-- Name: dishes_ingredients dishes_ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes_ingredients
    ADD CONSTRAINT dishes_ingredients_pkey PRIMARY KEY (dish_id, ingredient_id);


--
-- TOC entry 3337 (class 2606 OID 41278)
-- Name: dishes dishes_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes
    ADD CONSTRAINT dishes_pkey PRIMARY KEY (id);


--
-- TOC entry 3329 (class 2606 OID 41250)
-- Name: ingredients ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.ingredients
    ADD CONSTRAINT ingredients_pkey PRIMARY KEY (id);


--
-- TOC entry 3345 (class 2606 OID 41331)
-- Name: order_details order_details_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_pkey PRIMARY KEY (id);


--
-- TOC entry 3341 (class 2606 OID 41302)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 3349 (class 2606 OID 41361)
-- Name: orders_promotions orders_promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders_promotions
    ADD CONSTRAINT orders_promotions_pkey PRIMARY KEY (order_id, promotion_id);


--
-- TOC entry 3343 (class 2606 OID 41319)
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- TOC entry 3335 (class 2606 OID 41271)
-- Name: promotions promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.promotions
    ADD CONSTRAINT promotions_pkey PRIMARY KEY (id);


--
-- TOC entry 3331 (class 2606 OID 41257)
-- Name: tables tables_pkey; Type: CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.tables
    ADD CONSTRAINT tables_pkey PRIMARY KEY (id);


--
-- TOC entry 3351 (class 2606 OID 41291)
-- Name: deliveries deliveries_delivery_person_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_delivery_person_id_fkey FOREIGN KEY (delivery_person_id) REFERENCES public.delivery_persons(id);


--
-- TOC entry 3350 (class 2606 OID 41279)
-- Name: dishes dishes_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes
    ADD CONSTRAINT dishes_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id);


--
-- TOC entry 3357 (class 2606 OID 41347)
-- Name: dishes_ingredients dishes_ingredients_dish_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes_ingredients
    ADD CONSTRAINT dishes_ingredients_dish_id_fkey FOREIGN KEY (dish_id) REFERENCES public.dishes(id);


--
-- TOC entry 3358 (class 2606 OID 41352)
-- Name: dishes_ingredients dishes_ingredients_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.dishes_ingredients
    ADD CONSTRAINT dishes_ingredients_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredients(id);


--
-- TOC entry 3355 (class 2606 OID 41337)
-- Name: order_details order_details_dish_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_dish_id_fkey FOREIGN KEY (dish_id) REFERENCES public.dishes(id);


--
-- TOC entry 3356 (class 2606 OID 41332)
-- Name: order_details order_details_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- TOC entry 3352 (class 2606 OID 41308)
-- Name: orders orders_delivery_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_delivery_id_fkey FOREIGN KEY (delivery_id) REFERENCES public.deliveries(id);


--
-- TOC entry 3359 (class 2606 OID 41362)
-- Name: orders_promotions orders_promotions_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders_promotions
    ADD CONSTRAINT orders_promotions_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- TOC entry 3360 (class 2606 OID 41367)
-- Name: orders_promotions orders_promotions_promotion_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders_promotions
    ADD CONSTRAINT orders_promotions_promotion_id_fkey FOREIGN KEY (promotion_id) REFERENCES public.promotions(id);


--
-- TOC entry 3353 (class 2606 OID 41303)
-- Name: orders orders_table_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_table_id_fkey FOREIGN KEY (table_id) REFERENCES public.tables(id);


--
-- TOC entry 3354 (class 2606 OID 41320)
-- Name: payments payments_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: diego15
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


-- Completed on 2025-09-07 18:36:33

--
-- PostgreSQL database dump complete
--

\unrestrict q95i0XTJ82sw26UN0j9anu5lP4DXzR1ZX6Kbi04RVm3tNkr80hP8MP6wJYbCUhv

