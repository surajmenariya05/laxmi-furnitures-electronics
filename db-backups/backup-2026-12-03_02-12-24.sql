--
-- PostgreSQL database dump
--

\restrict nPMAWNOHk0hWrrpvWqRxSCiHmaqaf3hem0JjJOW24a7FcDKOescNfdHM4Pf10Gr

-- Dumped from database version 18.7 (3190d2f)
-- Dumped by pg_dump version 18.7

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
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


--
-- Name: bill_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bill_items (
    id integer NOT NULL,
    bill_id integer NOT NULL,
    product_id integer NOT NULL,
    product_unit_id integer,
    quantity integer NOT NULL,
    unit_price numeric(65,30) NOT NULL,
    line_total numeric(65,30) NOT NULL,
    customisations text,
    mrp numeric(65,30)
);


--
-- Name: bill_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.bill_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bill_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.bill_items_id_seq OWNED BY public.bill_items.id;


--
-- Name: bills; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bills (
    id integer NOT NULL,
    bill_number text NOT NULL,
    customer_id integer,
    created_by_user_id integer NOT NULL,
    subtotal numeric(65,30) NOT NULL,
    discount numeric(65,30) DEFAULT 0 NOT NULL,
    sgst_percent numeric(65,30) DEFAULT 0 NOT NULL,
    cgst_percent numeric(65,30) DEFAULT 0 NOT NULL,
    sgst_amount numeric(65,30) DEFAULT 0 NOT NULL,
    cgst_amount numeric(65,30) DEFAULT 0 NOT NULL,
    total_amount numeric(65,30) NOT NULL,
    paid_amount numeric(65,30) DEFAULT 0 NOT NULL,
    due_amount numeric(65,30) DEFAULT 0 NOT NULL,
    payment_status text DEFAULT 'PAID'::text NOT NULL,
    payment_mode text NOT NULL,
    status text NOT NULL,
    whatsapp_status text,
    whatsapp_sent_at timestamp(3) without time zone,
    is_settled boolean DEFAULT false NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    bill_type text DEFAULT 'REGULAR'::text NOT NULL,
    booking_id integer,
    delivery_date timestamp(3) without time zone,
    department text DEFAULT 'FURNITURE'::text NOT NULL,
    warranty_starts timestamp(3) without time zone
);


--
-- Name: bills_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.bills_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bills_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.bills_id_seq OWNED BY public.bills.id;


--
-- Name: booking_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.booking_items (
    id integer NOT NULL,
    booking_id integer NOT NULL,
    product_id integer NOT NULL,
    department text NOT NULL,
    quantity integer NOT NULL,
    mrp numeric(65,30),
    unit_price numeric(65,30) NOT NULL,
    line_total numeric(65,30) NOT NULL,
    customisations text,
    is_billed boolean DEFAULT false NOT NULL,
    bill_id integer
);


--
-- Name: booking_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.booking_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: booking_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.booking_items_id_seq OWNED BY public.booking_items.id;


--
-- Name: bookings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bookings (
    id integer NOT NULL,
    booking_number text NOT NULL,
    customer_id integer NOT NULL,
    event_date timestamp(3) without time zone,
    expected_delivery_date timestamp(3) without time zone NOT NULL,
    total_estimated_amount numeric(65,30) NOT NULL,
    advance_paid numeric(65,30) DEFAULT 0 NOT NULL,
    remaining_balance numeric(65,30) DEFAULT 0 NOT NULL,
    status text DEFAULT 'CONFIRMED'::text NOT NULL,
    notes text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


--
-- Name: bookings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.bookings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bookings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.bookings_id_seq OWNED BY public.bookings.id;


--
-- Name: categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name text NOT NULL,
    parent_category_id integer,
    is_active boolean DEFAULT true NOT NULL,
    department text DEFAULT 'FURNITURE'::text NOT NULL
);


--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- Name: customers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customers (
    id integer NOT NULL,
    name text,
    phone text,
    address text
);


--
-- Name: customers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.customers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.customers_id_seq OWNED BY public.customers.id;


--
-- Name: delivery_schedules; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.delivery_schedules (
    id integer NOT NULL,
    booking_id integer NOT NULL,
    scheduled_date timestamp(3) without time zone NOT NULL,
    actual_delivery timestamp(3) without time zone,
    status text DEFAULT 'SCHEDULED'::text NOT NULL,
    driver_notes text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: delivery_schedules_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.delivery_schedules_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: delivery_schedules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.delivery_schedules_id_seq OWNED BY public.delivery_schedules.id;


--
-- Name: finance_provider_contacts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.finance_provider_contacts (
    id integer NOT NULL,
    finance_provider_id integer NOT NULL,
    name text NOT NULL,
    phone text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: finance_provider_contacts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.finance_provider_contacts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: finance_provider_contacts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.finance_provider_contacts_id_seq OWNED BY public.finance_provider_contacts.id;


--
-- Name: finance_providers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.finance_providers (
    id integer NOT NULL,
    name text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: finance_providers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.finance_providers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: finance_providers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.finance_providers_id_seq OWNED BY public.finance_providers.id;


--
-- Name: finance_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.finance_records (
    id integer NOT NULL,
    bill_id integer,
    finance_provider_id integer NOT NULL,
    emi_amount numeric(65,30) DEFAULT 0,
    months integer,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    invoice_number text,
    customer_name text DEFAULT 'Guest'::text NOT NULL,
    customer_phone text,
    customer_address text,
    product_name text DEFAULT ''::text NOT NULL,
    hsn_sac text,
    quantity integer DEFAULT 1 NOT NULL,
    product_price numeric(65,30) DEFAULT 0 NOT NULL,
    downpayment numeric(65,30) DEFAULT 0 NOT NULL,
    net_amount_received numeric(65,30) DEFAULT 0 NOT NULL,
    finance_date timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    serial_number text
);


--
-- Name: finance_records_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.finance_records_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: finance_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.finance_records_id_seq OWNED BY public.finance_records.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.password_reset_tokens (
    id integer NOT NULL,
    user_id integer NOT NULL,
    token text NOT NULL,
    expires_at timestamp(3) without time zone NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.password_reset_tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.password_reset_tokens_id_seq OWNED BY public.password_reset_tokens.id;


--
-- Name: product_units; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_units (
    id integer NOT NULL,
    product_id integer NOT NULL,
    imei_number text NOT NULL,
    status text NOT NULL,
    cost_price numeric(65,30) NOT NULL,
    added_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    sold_at timestamp(3) without time zone
);


--
-- Name: product_units_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.product_units_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: product_units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.product_units_id_seq OWNED BY public.product_units.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    id integer NOT NULL,
    category_id integer NOT NULL,
    name text NOT NULL,
    barcode text,
    brand text,
    product_type text NOT NULL,
    cost_price numeric(65,30) NOT NULL,
    selling_price numeric(65,30) NOT NULL,
    quantity_in_stock integer DEFAULT 0 NOT NULL,
    low_stock_threshold integer DEFAULT 5 NOT NULL,
    image_url text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    department text DEFAULT 'FURNITURE'::text NOT NULL,
    warranty_months integer DEFAULT 12
);


--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: purchase_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.purchase_items (
    id integer NOT NULL,
    purchase_id integer NOT NULL,
    product_id integer,
    item_name text NOT NULL,
    quantity integer NOT NULL,
    unit_cost_price numeric(65,30) NOT NULL,
    line_total numeric(65,30) NOT NULL,
    serial_numbers text,
    warranty_months integer,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: purchase_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.purchase_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.purchase_items_id_seq OWNED BY public.purchase_items.id;


--
-- Name: purchase_payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.purchase_payments (
    id integer NOT NULL,
    purchase_id integer NOT NULL,
    amount_paid numeric(65,30) NOT NULL,
    payment_date timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    payment_mode text DEFAULT 'CASH'::text NOT NULL,
    transaction_ref text,
    notes text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: purchase_payments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.purchase_payments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.purchase_payments_id_seq OWNED BY public.purchase_payments.id;


--
-- Name: purchases; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.purchases (
    id integer NOT NULL,
    purchase_number text NOT NULL,
    vendor_invoice_no text,
    vendor_id integer NOT NULL,
    department text DEFAULT 'FURNITURE'::text NOT NULL,
    purchase_date timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    total_amount numeric(65,30) NOT NULL,
    paid_amount numeric(65,30) DEFAULT 0 NOT NULL,
    due_amount numeric(65,30) DEFAULT 0 NOT NULL,
    payment_status text DEFAULT 'UNPAID'::text NOT NULL,
    is_stock_added boolean DEFAULT true NOT NULL,
    notes text,
    created_by_user_id integer,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


--
-- Name: purchases_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.purchases_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchases_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.purchases_id_seq OWNED BY public.purchases.id;


--
-- Name: stock_in_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stock_in_records (
    id integer NOT NULL,
    product_id integer NOT NULL,
    quantity_added integer NOT NULL,
    cost_price numeric(65,30) NOT NULL,
    added_by_user_id integer NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    purchase_id integer
);


--
-- Name: stock_in_records_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stock_in_records_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stock_in_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stock_in_records_id_seq OWNED BY public.stock_in_records.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name text NOT NULL,
    username text NOT NULL,
    email text,
    password_hash text NOT NULL,
    role text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: vendors; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vendors (
    id integer NOT NULL,
    name text NOT NULL,
    phone text NOT NULL,
    address text,
    gstin text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


--
-- Name: vendors_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.vendors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: vendors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.vendors_id_seq OWNED BY public.vendors.id;


--
-- Name: whatsapp_audit_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.whatsapp_audit_logs (
    id integer NOT NULL,
    bill_id integer NOT NULL,
    bill_number text NOT NULL,
    event text NOT NULL,
    details text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: whatsapp_audit_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.whatsapp_audit_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: whatsapp_audit_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.whatsapp_audit_logs_id_seq OWNED BY public.whatsapp_audit_logs.id;


--
-- Name: whatsapp_auth_state; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.whatsapp_auth_state (
    session_id character varying(64) DEFAULT 'default'::character varying NOT NULL,
    key_id text NOT NULL,
    value jsonb NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: whatsapp_deliveries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.whatsapp_deliveries (
    id integer NOT NULL,
    bill_id integer NOT NULL,
    bill_number text NOT NULL,
    customer_name text NOT NULL,
    mobile_number text NOT NULL,
    pdf_path text NOT NULL,
    custom_message text,
    status text DEFAULT 'pending'::text NOT NULL,
    failure_reason text,
    sent_at timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: whatsapp_deliveries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.whatsapp_deliveries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: whatsapp_deliveries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.whatsapp_deliveries_id_seq OWNED BY public.whatsapp_deliveries.id;


--
-- Name: whatsapp_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.whatsapp_settings (
    id integer NOT NULL,
    owner_phone text DEFAULT '6375591682'::text NOT NULL,
    status text DEFAULT 'disconnected'::text NOT NULL,
    qr_code text,
    simulate_failures boolean DEFAULT false NOT NULL,
    simulate_session_error boolean DEFAULT false NOT NULL,
    owner_name text
);


--
-- Name: whatsapp_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.whatsapp_settings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: whatsapp_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.whatsapp_settings_id_seq OWNED BY public.whatsapp_settings.id;


--
-- Name: bill_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bill_items ALTER COLUMN id SET DEFAULT nextval('public.bill_items_id_seq'::regclass);


--
-- Name: bills id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bills ALTER COLUMN id SET DEFAULT nextval('public.bills_id_seq'::regclass);


--
-- Name: booking_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_items ALTER COLUMN id SET DEFAULT nextval('public.booking_items_id_seq'::regclass);


--
-- Name: bookings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookings ALTER COLUMN id SET DEFAULT nextval('public.bookings_id_seq'::regclass);


--
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- Name: customers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customers ALTER COLUMN id SET DEFAULT nextval('public.customers_id_seq'::regclass);


--
-- Name: delivery_schedules id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.delivery_schedules ALTER COLUMN id SET DEFAULT nextval('public.delivery_schedules_id_seq'::regclass);


--
-- Name: finance_provider_contacts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_provider_contacts ALTER COLUMN id SET DEFAULT nextval('public.finance_provider_contacts_id_seq'::regclass);


--
-- Name: finance_providers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_providers ALTER COLUMN id SET DEFAULT nextval('public.finance_providers_id_seq'::regclass);


--
-- Name: finance_records id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_records ALTER COLUMN id SET DEFAULT nextval('public.finance_records_id_seq'::regclass);


--
-- Name: password_reset_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens ALTER COLUMN id SET DEFAULT nextval('public.password_reset_tokens_id_seq'::regclass);


--
-- Name: product_units id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_units ALTER COLUMN id SET DEFAULT nextval('public.product_units_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: purchase_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_items ALTER COLUMN id SET DEFAULT nextval('public.purchase_items_id_seq'::regclass);


--
-- Name: purchase_payments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_payments ALTER COLUMN id SET DEFAULT nextval('public.purchase_payments_id_seq'::regclass);


--
-- Name: purchases id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchases ALTER COLUMN id SET DEFAULT nextval('public.purchases_id_seq'::regclass);


--
-- Name: stock_in_records id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_in_records ALTER COLUMN id SET DEFAULT nextval('public.stock_in_records_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: vendors id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vendors ALTER COLUMN id SET DEFAULT nextval('public.vendors_id_seq'::regclass);


--
-- Name: whatsapp_audit_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.whatsapp_audit_logs ALTER COLUMN id SET DEFAULT nextval('public.whatsapp_audit_logs_id_seq'::regclass);


--
-- Name: whatsapp_deliveries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.whatsapp_deliveries ALTER COLUMN id SET DEFAULT nextval('public.whatsapp_deliveries_id_seq'::regclass);


--
-- Name: whatsapp_settings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.whatsapp_settings ALTER COLUMN id SET DEFAULT nextval('public.whatsapp_settings_id_seq'::regclass);


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
b440ad56-9245-48f5-b147-152bb0b5ceb1	00f02f3b304732dc625deb598edaeb3c3ecc614701ae978286436b7ea8d0aad0	2026-11-04 11:32:39.428485+00	20260705080138_init	\N	\N	2026-11-04 11:32:38.080429+00	1
\.


--
-- Data for Name: bill_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.bill_items (id, bill_id, product_id, product_unit_id, quantity, unit_price, line_total, customisations, mrp) FROM stdin;
1	1	2	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
2	2	40	\N	1	18000.000000000000000000000000000000	18000.000000000000000000000000000000	\N	\N
5	4	1	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
6	4	15	\N	1	14800.000000000000000000000000000000	14800.000000000000000000000000000000	\N	\N
7	4	42	\N	1	9900.000000000000000000000000000000	9900.000000000000000000000000000000	\N	\N
8	5	43	\N	1	3700.000000000000000000000000000000	3700.000000000000000000000000000000	\N	\N
9	6	4	\N	1	22500.000000000000000000000000000000	22500.000000000000000000000000000000	\N	\N
10	6	18	\N	1	12800.000000000000000000000000000000	12800.000000000000000000000000000000	\N	\N
11	6	44	\N	1	9900.000000000000000000000000000000	9900.000000000000000000000000000000	\N	\N
12	7	17	\N	2	13800.000000000000000000000000000000	27600.000000000000000000000000000000	\N	\N
13	8	45	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
14	9	7	\N	1	26000.000000000000000000000000000000	26000.000000000000000000000000000000	\N	29000.000000000000000000000000000000
15	9	42	\N	1	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	9900.000000000000000000000000000000
16	9	15	\N	1	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	14800.000000000000000000000000000000
17	9	21	\N	2	20500.000000000000000000000000000000	41000.000000000000000000000000000000	\N	23800.000000000000000000000000000000
18	10	1	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
19	10	44	\N	1	9900.000000000000000000000000000000	9900.000000000000000000000000000000	\N	\N
20	11	50	\N	1	26000.000000000000000000000000000000	26000.000000000000000000000000000000	\N	\N
21	12	17	\N	1	13800.000000000000000000000000000000	13800.000000000000000000000000000000	\N	\N
22	13	6	\N	1	22000.000000000000000000000000000000	22000.000000000000000000000000000000	\N	\N
23	13	51	\N	1	13500.000000000000000000000000000000	13500.000000000000000000000000000000	\N	\N
24	14	33	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
25	14	53	\N	1	8500.000000000000000000000000000000	8500.000000000000000000000000000000	\N	\N
26	14	34	\N	1	2200.000000000000000000000000000000	2200.000000000000000000000000000000	\N	\N
27	15	46	\N	1	11500.000000000000000000000000000000	11500.000000000000000000000000000000	\N	\N
28	16	16	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
29	17	3	\N	1	14800.000000000000000000000000000000	14800.000000000000000000000000000000	\N	\N
30	18	7	\N	1	29000.000000000000000000000000000000	29000.000000000000000000000000000000	\N	\N
31	18	44	\N	1	9900.000000000000000000000000000000	9900.000000000000000000000000000000	\N	\N
32	19	9	\N	1	13800.000000000000000000000000000000	13800.000000000000000000000000000000	\N	\N
33	19	3	\N	1	14800.000000000000000000000000000000	14800.000000000000000000000000000000	\N	\N
34	20	1	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
35	20	13	\N	1	14500.000000000000000000000000000000	14500.000000000000000000000000000000	\N	\N
36	20	54	\N	1	9900.000000000000000000000000000000	9900.000000000000000000000000000000	\N	\N
37	21	3	\N	1	14800.000000000000000000000000000000	14800.000000000000000000000000000000	\N	\N
38	22	27	\N	1	23000.000000000000000000000000000000	23000.000000000000000000000000000000	25'' BETAK KARNI HAI	24500.000000000000000000000000000000
39	23	1	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
40	23	42	\N	1	9900.000000000000000000000000000000	9900.000000000000000000000000000000	\N	\N
41	24	17	\N	1	13800.000000000000000000000000000000	13800.000000000000000000000000000000	\N	\N
42	25	51	\N	2	13500.000000000000000000000000000000	27000.000000000000000000000000000000	\N	\N
43	26	1	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
44	27	55	\N	1	11800.000000000000000000000000000000	11800.000000000000000000000000000000	\N	\N
45	28	56	\N	1	6500.000000000000000000000000000000	6500.000000000000000000000000000000	\N	\N
46	28	1	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
47	29	2	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
48	30	16	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
49	31	57	\N	1	34000.000000000000000000000000000000	34000.000000000000000000000000000000	\N	40500.000000000000000000000000000000
50	32	61	\N	1	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	15000.000000000000000000000000000000
51	32	59	\N	1	5800.000000000000000000000000000000	5800.000000000000000000000000000000	\N	7800.000000000000000000000000000000
52	32	60	\N	4	500.000000000000000000000000000000	2000.000000000000000000000000000000	\N	600.000000000000000000000000000000
53	32	58	\N	2	6500.000000000000000000000000000000	13000.000000000000000000000000000000	\N	8800.000000000000000000000000000000
54	32	55	\N	1	9200.000000000000000000000000000000	9200.000000000000000000000000000000	\N	11800.000000000000000000000000000000
55	33	14	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	\N
56	33	30	\N	1	11000.000000000000000000000000000000	11000.000000000000000000000000000000	\N	\N
57	33	59	\N	1	7800.000000000000000000000000000000	7800.000000000000000000000000000000	\N	\N
58	34	4	\N	1	22500.000000000000000000000000000000	22500.000000000000000000000000000000	\N	\N
59	35	9	\N	2	13800.000000000000000000000000000000	27600.000000000000000000000000000000	\N	\N
60	35	17	\N	2	13800.000000000000000000000000000000	27600.000000000000000000000000000000	\N	\N
61	36	30	\N	1	11000.000000000000000000000000000000	11000.000000000000000000000000000000	\N	\N
62	37	17	\N	1	13800.000000000000000000000000000000	13800.000000000000000000000000000000	\N	13800.000000000000000000000000000000
63	38	3	\N	1	14800.000000000000000000000000000000	14800.000000000000000000000000000000	\N	14800.000000000000000000000000000000
64	39	27	\N	1	24500.000000000000000000000000000000	24500.000000000000000000000000000000	\N	24500.000000000000000000000000000000
65	40	63	\N	1	9000.000000000000000000000000000000	9000.000000000000000000000000000000	\N	9000.000000000000000000000000000000
66	40	64	\N	1	3500.000000000000000000000000000000	3500.000000000000000000000000000000	\N	3500.000000000000000000000000000000
67	40	65	\N	2	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	100.000000000000000000000000000000
68	40	17	\N	2	13800.000000000000000000000000000000	27600.000000000000000000000000000000	\N	13800.000000000000000000000000000000
69	41	1	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	16800.000000000000000000000000000000
70	41	16	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	16800.000000000000000000000000000000
71	41	61	\N	1	15000.000000000000000000000000000000	15000.000000000000000000000000000000	\N	15000.000000000000000000000000000000
72	41	70	\N	1	500.000000000000000000000000000000	500.000000000000000000000000000000	\N	500.000000000000000000000000000000
73	41	69	\N	4	600.000000000000000000000000000000	2400.000000000000000000000000000000	\N	600.000000000000000000000000000000
74	41	34	\N	1	2200.000000000000000000000000000000	2200.000000000000000000000000000000	\N	2200.000000000000000000000000000000
75	41	56	\N	1	6500.000000000000000000000000000000	6500.000000000000000000000000000000	\N	6500.000000000000000000000000000000
76	42	72	\N	1	7500.000000000000000000000000000000	7500.000000000000000000000000000000	\N	9800.000000000000000000000000000000
77	42	5	\N	1	17500.000000000000000000000000000000	17500.000000000000000000000000000000	\N	21500.000000000000000000000000000000
78	42	13	\N	1	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	14500.000000000000000000000000000000
79	42	2	\N	1	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
80	42	71	\N	3	8000.000000000000000000000000000000	24000.000000000000000000000000000000	\N	10800.000000000000000000000000000000
81	43	2	\N	1	16800.000000000000000000000000000000	16800.000000000000000000000000000000	\N	16800.000000000000000000000000000000
82	44	4	\N	1	17000.000000000000000000000000000000	17000.000000000000000000000000000000	\N	22500.000000000000000000000000000000
83	44	27	\N	1	20500.000000000000000000000000000000	20500.000000000000000000000000000000	\N	24500.000000000000000000000000000000
84	44	16	\N	1	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
85	44	51	\N	1	9000.000000000000000000000000000000	9000.000000000000000000000000000000	\N	13500.000000000000000000000000000000
86	44	2	\N	1	13003.000000000000000000000000000000	13003.000000000000000000000000000000	\N	16800.000000000000000000000000000000
87	44	73	\N	1	20000.000000000000000000000000000000	20000.000000000000000000000000000000	\N	30000.000000000000000000000000000000
88	44	70	\N	1	500.000000000000000000000000000000	500.000000000000000000000000000000	\N	500.000000000000000000000000000000
89	3	42	\N	1	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	9900.000000000000000000000000000000
106	50	1	\N	2	13000.000000000000000000000000000000	26000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
90	45	101	\N	1	6500.000000000000000000000000000000	6500.000000000000000000000000000000	\N	7375.000000000000000000000000000000
91	46	109	\N	2	13500.000000000000000000000000000000	27000.000000000000000000000000000000	\N	16500.000000000000000000000000000000
92	46	106	\N	4	300.000000000000000000000000000000	1200.000000000000000000000000000000	\N	250.000000000000000000000000000000
102	49	113	\N	1	30000.000000000000000000000000000000	30000.000000000000000000000000000000	\N	38000.000000000000000000000000000000
103	49	51	\N	1	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	13500.000000000000000000000000000000
104	49	21	\N	1	21000.000000000000000000000000000000	21000.000000000000000000000000000000	\N	23800.000000000000000000000000000000
105	49	70	\N	1	500.000000000000000000000000000000	500.000000000000000000000000000000	\N	500.000000000000000000000000000000
111	51	1	\N	1	14000.000000000000000000000000000000	14000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
112	51	54	\N	1	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	9900.000000000000000000000000000000
113	51	17	\N	1	12000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	13800.000000000000000000000000000000
107	50	54	\N	2	8000.000000000000000000000000000000	16000.000000000000000000000000000000	\N	9900.000000000000000000000000000000
110	50	65	\N	4	100.000000000000000000000000000000	400.000000000000000000000000000000	\N	100.000000000000000000000000000000
93	47	110	\N	1	26000.000000000000000000000000000000	26000.000000000000000000000000000000	GYREY CLOUR	30500.000000000000000000000000000000
94	47	111	\N	1	12500.000000000000000000000000000000	12500.000000000000000000000000000000	\N	16800.000000000000000000000000000000
95	47	16	\N	1	13500.000000000000000000000000000000	13500.000000000000000000000000000000	\N	16800.000000000000000000000000000000
96	48	24	\N	1	19000.000000000000000000000000000000	19000.000000000000000000000000000000	\N	20500.000000000000000000000000000000
98	48	44	\N	1	7000.000000000000000000000000000000	7000.000000000000000000000000000000	\N	9900.000000000000000000000000000000
99	48	32	\N	1	14000.000000000000000000000000000000	14000.000000000000000000000000000000	\N	14800.000000000000000000000000000000
100	48	112	\N	1	4000.000000000000000000000000000000	4000.000000000000000000000000000000	\N	5800.000000000000000000000000000000
114	52	51	\N	1	9000.000000000000000000000000000000	9000.000000000000000000000000000000	\N	13500.000000000000000000000000000000
115	52	4	\N	1	18000.000000000000000000000000000000	18000.000000000000000000000000000000	\N	22500.000000000000000000000000000000
116	53	1	\N	1	14000.000000000000000000000000000000	14000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
117	53	16	\N	1	15000.000000000000000000000000000000	15000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
118	53	86	\N	1	5700.000000000000000000000000000000	5700.000000000000000000000000000000	\N	9000.000000000000000000000000000000
119	53	34	\N	1	1600.000000000000000000000000000000	1600.000000000000000000000000000000	\N	2200.000000000000000000000000000000
120	53	30	\N	1	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	11000.000000000000000000000000000000
121	53	65	\N	2	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	100.000000000000000000000000000000
122	53	117	\N	1	1600.000000000000000000000000000000	1600.000000000000000000000000000000	\N	2200.000000000000000000000000000000
123	53	107	\N	1	400.000000000000000000000000000000	400.000000000000000000000000000000	\N	375.000000000000000000000000000000
124	54	1	\N	1	15000.000000000000000000000000000000	15000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
125	54	86	\N	1	6800.000000000000000000000000000000	6800.000000000000000000000000000000	\N	9000.000000000000000000000000000000
3	3	14	\N	1	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
4	3	7	\N	1	24000.000000000000000000000000000000	24000.000000000000000000000000000000	\N	29000.000000000000000000000000000000
126	3	119	\N	1	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	10937.500000000000000000000000000000
195	81	137	\N	1	1500.000000000000000000000000000000	1500.000000000000000000000000000000	\N	2200.000000000000000000000000000000
196	81	35	\N	1	1800.000000000000000000000000000000	1800.000000000000000000000000000000	\N	1800.000000000000000000000000000000
197	81	63	\N	1	7000.000000000000000000000000000000	7000.000000000000000000000000000000	\N	9000.000000000000000000000000000000
127	55	95	\N	1	24000.000000000000000000000000000000	24000.000000000000000000000000000000	\N	23125.000000000000000000000000000000
128	55	85	\N	1	8500.000000000000000000000000000000	8500.000000000000000000000000000000	\N	11300.000000000000000000000000000000
130	55	107	\N	2	500.000000000000000000000000000000	1000.000000000000000000000000000000	\N	375.000000000000000000000000000000
131	55	120	\N	2	350.000000000000000000000000000000	700.000000000000000000000000000000	\N	600.000000000000000000000000000000
132	56	121	\N	1	35000.000000000000000000000000000000	35000.000000000000000000000000000000	\N	38999.000000000000000000000000000000
133	57	73	\N	1	20800.000000000000000000000000000000	20800.000000000000000000000000000000	\N	30000.000000000000000000000000000000
134	58	122	\N	1	11500.000000000000000000000000000000	11500.000000000000000000000000000000	\N	11500.000000000000000000000000000000
135	59	1	\N	3	14000.000000000000000000000000000000	42000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
136	59	87	\N	3	4000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	3500.000000000000000000000000000000
137	59	13	\N	3	12800.000000000000000000000000000000	38400.000000000000000000000000000000	\N	14500.000000000000000000000000000000
138	59	123	\N	3	500.000000000000000000000000000000	1500.000000000000000000000000000000	\N	800.000000000000000000000000000000
139	59	90	\N	3	2500.000000000000000000000000000000	7500.000000000000000000000000000000	\N	3550.000000000000000000000000000000
140	59	69	\N	6	500.000000000000000000000000000000	3000.000000000000000000000000000000	\N	600.000000000000000000000000000000
141	59	117	\N	3	1700.000000000000000000000000000000	5100.000000000000000000000000000000	\N	2200.000000000000000000000000000000
142	59	107	\N	3	400.000000000000000000000000000000	1200.000000000000000000000000000000	\N	375.000000000000000000000000000000
143	59	35	\N	3	1400.000000000000000000000000000000	4200.000000000000000000000000000000	\N	1800.000000000000000000000000000000
144	59	116	\N	3	6500.000000000000000000000000000000	19500.000000000000000000000000000000	\N	8000.000000000000000000000000000000
145	59	65	\N	6	100.000000000000000000000000000000	600.000000000000000000000000000000	\N	100.000000000000000000000000000000
148	61	62	\N	1	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	9500.000000000000000000000000000000
149	62	6	\N	1	20000.000000000000000000000000000000	20000.000000000000000000000000000000	\N	22000.000000000000000000000000000000
150	62	13	\N	1	14500.000000000000000000000000000000	14500.000000000000000000000000000000	\N	14500.000000000000000000000000000000
151	62	82	\N	1	7000.000000000000000000000000000000	7000.000000000000000000000000000000	\N	10000.000000000000000000000000000000
152	62	125	\N	1	20000.000000000000000000000000000000	20000.000000000000000000000000000000	\N	23000.000000000000000000000000000000
153	62	33	\N	1	12500.000000000000000000000000000000	12500.000000000000000000000000000000	\N	16800.000000000000000000000000000000
154	62	35	\N	1	1600.000000000000000000000000000000	1600.000000000000000000000000000000	\N	1800.000000000000000000000000000000
155	62	117	\N	1	1600.000000000000000000000000000000	1600.000000000000000000000000000000	\N	2200.000000000000000000000000000000
156	62	107	\N	1	500.000000000000000000000000000000	500.000000000000000000000000000000	\N	375.000000000000000000000000000000
159	64	90	\N	1	2400.000000000000000000000000000000	2400.000000000000000000000000000000	\N	3550.000000000000000000000000000000
160	65	73	\N	1	21000.000000000000000000000000000000	21000.000000000000000000000000000000	\N	30000.000000000000000000000000000000
163	67	95	\N	1	22000.000000000000000000000000000000	22000.000000000000000000000000000000	\N	23125.000000000000000000000000000000
164	67	66	\N	1	20000.000000000000000000000000000000	20000.000000000000000000000000000000	\N	23709.000000000000000000000000000000
108	50	18	\N	2	9500.000000000000000000000000000000	19000.000000000000000000000000000000	\N	12800.000000000000000000000000000000
109	50	32	\N	2	10500.000000000000000000000000000000	21000.000000000000000000000000000000	\N	14800.000000000000000000000000000000
165	68	4	\N	1	19000.000000000000000000000000000000	19000.000000000000000000000000000000	\N	22500.000000000000000000000000000000
166	68	44	\N	1	8500.000000000000000000000000000000	8500.000000000000000000000000000000	\N	9900.000000000000000000000000000000
167	68	112	\N	1	3500.000000000000000000000000000000	3500.000000000000000000000000000000	\N	5800.000000000000000000000000000000
168	68	60	\N	4	500.000000000000000000000000000000	2000.000000000000000000000000000000	\N	600.000000000000000000000000000000
169	69	101	\N	1	6500.000000000000000000000000000000	6500.000000000000000000000000000000	\N	7375.000000000000000000000000000000
170	70	2	\N	1	14000.000000000000000000000000000000	14000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
171	71	10	\N	1	16000.000000000000000000000000000000	16000.000000000000000000000000000000	\N	18800.000000000000000000000000000000
172	71	17	\N	1	12000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	13800.000000000000000000000000000000
173	71	56	\N	1	4000.000000000000000000000000000000	4000.000000000000000000000000000000	\N	6500.000000000000000000000000000000
174	71	59	\N	1	6400.000000000000000000000000000000	6400.000000000000000000000000000000	\N	7800.000000000000000000000000000000
175	71	127	\N	2	650.000000000000000000000000000000	1300.000000000000000000000000000000	\N	737.500000000000000000000000000000
176	71	34	\N	1	1800.000000000000000000000000000000	1800.000000000000000000000000000000	\N	2200.000000000000000000000000000000
177	71	65	\N	2	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	100.000000000000000000000000000000
178	71	107	\N	1	300.000000000000000000000000000000	300.000000000000000000000000000000	\N	375.000000000000000000000000000000
179	72	130	\N	1	18000.000000000000000000000000000000	18000.000000000000000000000000000000	\N	21000.000000000000000000000000000000
161	66	7	\N	1	24500.000000000000000000000000000000	24500.000000000000000000000000000000	\N	29000.000000000000000000000000000000
162	66	66	\N	1	19500.000000000000000000000000000000	19500.000000000000000000000000000000	\N	23709.000000000000000000000000000000
181	74	33	\N	1	12800.000000000000000000000000000000	12800.000000000000000000000000000000	\N	16800.000000000000000000000000000000
182	74	107	\N	1	500.000000000000000000000000000000	500.000000000000000000000000000000	\N	375.000000000000000000000000000000
183	75	23	\N	1	16000.000000000000000000000000000000	16000.000000000000000000000000000000	\N	19000.000000000000000000000000000000
184	76	29	\N	1	26000.000000000000000000000000000000	26000.000000000000000000000000000000	\N	29000.000000000000000000000000000000
185	77	59	\N	2	6000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	7800.000000000000000000000000000000
186	78	9	\N	2	11000.000000000000000000000000000000	22000.000000000000000000000000000000	\N	13800.000000000000000000000000000000
187	78	18	\N	2	10500.000000000000000000000000000000	21000.000000000000000000000000000000	\N	12800.000000000000000000000000000000
188	78	64	\N	2	2500.000000000000000000000000000000	5000.000000000000000000000000000000	\N	3500.000000000000000000000000000000
189	78	117	\N	2	1600.000000000000000000000000000000	3200.000000000000000000000000000000	\N	2200.000000000000000000000000000000
190	78	65	\N	4	50.000000000000000000000000000000	200.000000000000000000000000000000	\N	100.000000000000000000000000000000
191	78	107	\N	2	300.000000000000000000000000000000	600.000000000000000000000000000000	\N	375.000000000000000000000000000000
192	79	133	1	1	2500.000000000000000000000000000000	2500.000000000000000000000000000000	\N	2500.000000000000000000000000000000
157	63	4	\N	1	18000.000000000000000000000000000000	18000.000000000000000000000000000000	\N	22500.000000000000000000000000000000
193	63	83	\N	1	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	15000.000000000000000000000000000000
194	80	136	6	1	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	11500.000000000000000000000000000000
208	83	64	\N	1	2500.000000000000000000000000000000	2500.000000000000000000000000000000	\N	3500.000000000000000000000000000000
209	83	62	\N	1	7800.000000000000000000000000000000	7800.000000000000000000000000000000	\N	9500.000000000000000000000000000000
210	83	65	\N	2	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	100.000000000000000000000000000000
211	83	8	\N	1	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	10500.000000000000000000000000000000
212	84	90	\N	1	2200.000000000000000000000000000000	2200.000000000000000000000000000000	\N	3550.000000000000000000000000000000
213	85	108	\N	1	2950.000000000000000000000000000000	2950.000000000000000000000000000000	\N	3250.000000000000000000000000000000
214	86	138	\N	1	18500.000000000000000000000000000000	18500.000000000000000000000000000000	\N	23800.000000000000000000000000000000
215	86	51	\N	1	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	13500.000000000000000000000000000000
216	86	27	\N	1	19000.000000000000000000000000000000	19000.000000000000000000000000000000	\N	24500.000000000000000000000000000000
198	82	1	\N	1	13500.000000000000000000000000000000	13500.000000000000000000000000000000	\N	16800.000000000000000000000000000000
199	82	18	\N	1	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	12800.000000000000000000000000000000
200	82	30	\N	1	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	11000.000000000000000000000000000000
201	82	35	\N	1	1500.000000000000000000000000000000	1500.000000000000000000000000000000	\N	1800.000000000000000000000000000000
202	82	104	\N	1	2000.000000000000000000000000000000	2000.000000000000000000000000000000	\N	2371.800000000000000000000000000000
203	82	97	\N	1	1600.000000000000000000000000000000	1600.000000000000000000000000000000	\N	1762.500000000000000000000000000000
146	60	124	\N	1	16000.000000000000000000000000000000	16000.000000000000000000000000000000	\N	16000.000000000000000000000000000000
147	60	65	\N	2	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	100.000000000000000000000000000000
217	86	16	\N	1	15000.000000000000000000000000000000	15000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
218	86	46	\N	1	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	11500.000000000000000000000000000000
219	86	59	\N	1	6000.000000000000000000000000000000	6000.000000000000000000000000000000	\N	7800.000000000000000000000000000000
220	86	65	\N	2	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	100.000000000000000000000000000000
221	87	46	\N	1	11500.000000000000000000000000000000	11500.000000000000000000000000000000	\N	11500.000000000000000000000000000000
222	87	141	8	1	16500.000000000000000000000000000000	16500.000000000000000000000000000000	\N	20000.000000000000000000000000000000
223	88	126	\N	2	650.000000000000000000000000000000	1300.000000000000000000000000000000	\N	737.500000000000000000000000000000
224	89	16	\N	1	15700.000000000000000000000000000000	15700.000000000000000000000000000000	\N	16800.000000000000000000000000000000
229	90	49	\N	1	10500.000000000000000000000000000000	10500.000000000000000000000000000000	\N	11500.000000000000000000000000000000
230	90	59	\N	1	6000.000000000000000000000000000000	6000.000000000000000000000000000000	\N	7800.000000000000000000000000000000
231	90	120	\N	2	300.000000000000000000000000000000	600.000000000000000000000000000000	\N	600.000000000000000000000000000000
232	90	117	\N	1	1500.000000000000000000000000000000	1500.000000000000000000000000000000	\N	2200.000000000000000000000000000000
233	90	107	\N	1	300.000000000000000000000000000000	300.000000000000000000000000000000	\N	375.000000000000000000000000000000
234	90	104	\N	1	2000.000000000000000000000000000000	2000.000000000000000000000000000000	\N	2371.800000000000000000000000000000
235	90	94	\N	1	5000.000000000000000000000000000000	5000.000000000000000000000000000000	\N	7950.000000000000000000000000000000
236	90	98	\N	2	2000.000000000000000000000000000000	4000.000000000000000000000000000000	\N	2487.487500000000000000000000000000
237	90	127	\N	1	600.000000000000000000000000000000	600.000000000000000000000000000000	\N	737.500000000000000000000000000000
238	90	112	\N	1	5000.000000000000000000000000000000	5000.000000000000000000000000000000	\N	5800.000000000000000000000000000000
256	90	27	\N	1	23800.000000000000000000000000000000	23800.000000000000000000000000000000	\N	24500.000000000000000000000000000000
257	94	1	\N	1	12000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
258	94	82	\N	1	6000.000000000000000000000000000000	6000.000000000000000000000000000000	\N	10000.000000000000000000000000000000
259	94	107	\N	1	400.000000000000000000000000000000	400.000000000000000000000000000000	\N	375.000000000000000000000000000000
253	92	144	13	1	17500.000000000000000000000000000000	17500.000000000000000000000000000000	\N	21000.000000000000000000000000000000
254	92	156	14	1	13400.000000000000000000000000000000	13400.000000000000000000000000000000	\N	15500.000000000000000000000000000000
260	94	120	\N	1	600.000000000000000000000000000000	600.000000000000000000000000000000	\N	600.000000000000000000000000000000
264	102	160	\N	1	21000.000000000000000000000000000000	21000.000000000000000000000000000000	\N	25000.000000000000000000000000000000
265	102	102	\N	1	7000.000000000000000000000000000000	7000.000000000000000000000000000000	\N	8249.987499999999000000000000000000
204	82	107	\N	1	200.000000000000000000000000000000	200.000000000000000000000000000000	\N	375.000000000000000000000000000000
205	82	117	\N	1	1500.000000000000000000000000000000	1500.000000000000000000000000000000	\N	2200.000000000000000000000000000000
206	82	65	\N	2	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	100.000000000000000000000000000000
207	82	87	\N	1	3500.000000000000000000000000000000	3500.000000000000000000000000000000	\N	3500.000000000000000000000000000000
266	103	62	\N	1	7800.000000000000000000000000000000	7800.000000000000000000000000000000	\N	9500.000000000000000000000000000000
267	104	102	\N	1	7000.000000000000000000000000000000	7000.000000000000000000000000000000	\N	8249.987499999999000000000000000000
268	73	44	\N	1	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	9900.000000000000000000000000000000
269	105	4	\N	1	19000.000000000000000000000000000000	19000.000000000000000000000000000000	\N	22500.000000000000000000000000000000
225	90	4	\N	1	20000.000000000000000000000000000000	20000.000000000000000000000000000000	\N	22500.000000000000000000000000000000
227	90	51	\N	1	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	13500.000000000000000000000000000000
228	90	13	\N	1	14800.000000000000000000000000000000	14800.000000000000000000000000000000	\N	14500.000000000000000000000000000000
270	105	18	\N	1	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	12800.000000000000000000000000000000
271	105	51	\N	4	9500.000000000000000000000000000000	38000.000000000000000000000000000000	\N	13500.000000000000000000000000000000
272	105	61	\N	1	12000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	15000.000000000000000000000000000000
273	105	107	\N	4	375.000000000000000000000000000000	1500.000000000000000000000000000000	\N	375.000000000000000000000000000000
274	105	65	\N	2	1.000000000000000000000000000000	2.000000000000000000000000000000	\N	100.000000000000000000000000000000
275	60	107	\N	1	400.000000000000000000000000000000	400.000000000000000000000000000000	\N	375.000000000000000000000000000000
101	48	70	\N	1	500.000000000000000000000000000000	500.000000000000000000000000000000	\N	500.000000000000000000000000000000
276	48	4	\N	1	18500.000000000000000000000000000000	18500.000000000000000000000000000000	\N	22500.000000000000000000000000000000
277	48	37	\N	1	5000.000000000000000000000000000000	5000.000000000000000000000000000000	\N	6800.000000000000000000000000000000
261	95	1	\N	1	14000.000000000000000000000000000000	14000.000000000000000000000000000000	\N	16800.000000000000000000000000000000
263	95	86	\N	1	6000.000000000000000000000000000000	6000.000000000000000000000000000000	\N	9000.000000000000000000000000000000
278	95	18	\N	1	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	12800.000000000000000000000000000000
279	106	30	\N	1	8500.000000000000000000000000000000	8500.000000000000000000000000000000	\N	11000.000000000000000000000000000000
280	107	159	\N	1	27500.000000000000000000000000000000	27500.000000000000000000000000000000	\N	29000.000000000000000000000000000000
281	108	45	\N	1	14801.000000000000000000000000000000	14801.000000000000000000000000000000	\N	16800.000000000000000000000000000000
\.


--
-- Data for Name: bills; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.bills (id, bill_number, customer_id, created_by_user_id, subtotal, discount, sgst_percent, cgst_percent, sgst_amount, cgst_amount, total_amount, paid_amount, due_amount, payment_status, payment_mode, status, whatsapp_status, whatsapp_sent_at, is_settled, created_at, bill_type, booking_id, delivery_date, department, warranty_starts) FROM stdin;
24	24	23	1	11300.000000000000000000000000000000	2500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	11300.000000000000000000000000000000	11300.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-09 10:11:15.209	REGULAR	\N	\N	FURNITURE	\N
1	1	1	1	14000.000000000000000000000000000000	2800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	14000.000000000000000000000000000000	16800.000000000000000000000000000000	-2800.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-05 04:28:00.222	REGULAR	\N	\N	FURNITURE	\N
15	15	14	1	11000.000000000000000000000000000000	500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	11000.000000000000000000000000000000	11000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-06 13:25:08.634	REGULAR	\N	\N	FURNITURE	\N
2	2	2	1	15000.000000000000000000000000000000	3000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	15000.000000000000000000000000000000	15000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-05 06:05:00.538	REGULAR	\N	\N	FURNITURE	\N
31	FURN-2026-0031	29	1	34000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	34000.000000000000000000000000000000	34000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-10 11:56:54.482	REGULAR	4	2026-11-10 11:56:54.482	FURNITURE	\N
16	16	15	1	14500.000000000000000000000000000000	2300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	14500.000000000000000000000000000000	14500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-07 08:41:26.278	REGULAR	\N	\N	FURNITURE	\N
17	17	16	1	12000.000000000000000000000000000000	2800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	12000.000000000000000000000000000000	12000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-07 11:43:08.429	REGULAR	\N	\N	FURNITURE	\N
4	4	4	1	35500.000000000000000000000000000000	6000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	35500.000000000000000000000000000000	35500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-05 08:12:05.86	REGULAR	\N	\N	FURNITURE	\N
5	5	1	1	3700.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	3700.000000000000000000000000000000	3700.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-05 08:25:53.141	REGULAR	\N	\N	FURNITURE	\N
25	25	24	1	21000.000000000000000000000000000000	6000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	21000.000000000000000000000000000000	21000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-09 11:03:36.581	REGULAR	\N	\N	FURNITURE	\N
6	6	5	1	34500.000000000000000000000000000000	10700.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	34500.000000000000000000000000000000	34500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-05 10:41:39.992	REGULAR	\N	\N	FURNITURE	\N
18	18	17	1	33500.000000000000000000000000000000	5400.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	33500.000000000000000000000000000000	33500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-07 12:29:44.709	REGULAR	\N	\N	FURNITURE	\N
7	7	6	1	20500.000000000000000000000000000000	7100.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	20500.000000000000000000000000000000	20500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-05 10:58:29.28	REGULAR	\N	\N	FURNITURE	\N
8	8	7	1	15000.000000000000000000000000000000	1800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	15000.000000000000000000000000000000	15000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-05 12:00:05.293	REGULAR	\N	\N	FURNITURE	\N
19	19	18	1	22500.000000000000000000000000000000	6100.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	22500.000000000000000000000000000000	22500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-08 08:13:27.839	REGULAR	\N	\N	FURNITURE	\N
10	10	9	1	21000.000000000000000000000000000000	5700.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	21000.000000000000000000000000000000	21000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-06 06:17:37.606	REGULAR	\N	\N	FURNITURE	\N
26	26	25	1	14000.000000000000000000000000000000	2800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	14000.000000000000000000000000000000	14000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-10 08:56:10.546	REGULAR	\N	\N	FURNITURE	\N
11	11	10	1	26000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	26000.000000000000000000000000000000	26000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-06 08:15:59.117	REGULAR	\N	\N	FURNITURE	\N
12	12	11	1	12500.000000000000000000000000000000	1300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	12500.000000000000000000000000000000	12500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-06 08:43:07.707	REGULAR	\N	\N	FURNITURE	\N
9	FURN-2026-0009	8	1	88000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	88000.000000000000000000000000000000	88000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-05 12:49:15.884	REGULAR	2	2026-11-05 12:49:15.884	FURNITURE	\N
13	13	12	1	30000.000000000000000000000000000000	5500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	30000.000000000000000000000000000000	30000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-06 09:39:49.324	REGULAR	\N	\N	FURNITURE	\N
14	14	13	1	23500.000000000000000000000000000000	4000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	23500.000000000000000000000000000000	23500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-06 10:00:14.372	REGULAR	\N	\N	FURNITURE	\N
41	41	36	1	50200.000000000000000000000000000000	10000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	50200.000000000000000000000000000000	50200.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-19 10:06:57.335	REGULAR	\N	\N	FURNITURE	\N
20	20	19	1	35000.000000000000000000000000000000	6200.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	35000.000000000000000000000000000000	35000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-08 09:39:58.408	REGULAR	\N	\N	FURNITURE	\N
27	27	26	1	9400.000000000000000000000000000000	2400.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	9400.000000000000000000000000000000	9400.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-10 09:51:43.45	REGULAR	\N	\N	FURNITURE	\N
21	21	20	1	13500.000000000000000000000000000000	1300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	13500.000000000000000000000000000000	13500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-08 10:12:03.429	REGULAR	\N	\N	FURNITURE	\N
23	23	22	1	22700.000000000000000000000000000000	4000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	22700.000000000000000000000000000000	22700.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-09 09:24:48.143	REGULAR	\N	\N	FURNITURE	\N
3	FURN-2026-0003	3	1	55000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	55000.000000000000000000000000000000	55000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-05 06:39:04.775	REGULAR	1	2026-11-05 06:39:04.775	FURNITURE	\N
28	28	27	1	21000.000000000000000000000000000000	2300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	21000.000000000000000000000000000000	21000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-10 10:06:55.831	REGULAR	\N	\N	FURNITURE	\N
33	33	31	1	28500.000000000000000000000000000000	7100.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	28500.000000000000000000000000000000	28500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-11 09:25:06.489	REGULAR	\N	\N	FURNITURE	\N
29	29	28	1	14500.000000000000000000000000000000	2300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	14500.000000000000000000000000000000	14500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-10 10:56:46.144	REGULAR	\N	\N	FURNITURE	\N
30	30	1	1	14000.000000000000000000000000000000	2800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	14000.000000000000000000000000000000	14000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-10 11:07:05.486	REGULAR	\N	\N	FURNITURE	\N
37	37	1	1	11500.000000000000000000000000000000	2300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	11500.000000000000000000000000000000	11500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-15 10:16:57.758	REGULAR	\N	\N	FURNITURE	\N
34	34	32	1	18000.000000000000000000000000000000	4500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	18000.000000000000000000000000000000	18000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-11 12:18:16.334	REGULAR	\N	\N	FURNITURE	\N
35	35	1	1	47000.000000000000000000000000000000	8200.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	47000.000000000000000000000000000000	47000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-12 06:30:51.247	REGULAR	\N	\N	FURNITURE	\N
40	40	35	1	34000.000000000000000000000000000000	6300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	34000.000000000000000000000000000000	34000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-17 11:44:59.104	REGULAR	\N	\N	FURNITURE	\N
36	36	1	1	8800.000000000000000000000000000000	2200.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	8800.000000000000000000000000000000	8800.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-14 07:30:09.535	REGULAR	\N	\N	FURNITURE	\N
38	38	33	1	13000.000000000000000000000000000000	1800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	13000.000000000000000000000000000000	13000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-16 07:25:22.328	REGULAR	\N	\N	FURNITURE	\N
32	FURN-2026-0032	30	1	43000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	43000.000000000000000000000000000000	43000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-10 12:13:59.619	REGULAR	5	2026-11-10 12:13:59.619	FURNITURE	\N
39	39	34	1	20500.000000000000000000000000000000	4000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	20500.000000000000000000000000000000	20500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-17 10:46:57.879	REGULAR	\N	\N	FURNITURE	\N
22	FURN-2026-0022	21	1	23000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	23000.000000000000000000000000000000	23000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-09 07:50:09.72	REGULAR	3	2026-11-09 07:50:09.72	FURNITURE	\N
47	FURN-2026-0047	40	1	52000.000000000000000000000000000000	1000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	51000.000000000000000000000000000000	51000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-20 08:07:07.465	REGULAR	8	2026-11-20 08:07:07.465	FURNITURE	\N
43	43	1	1	14000.000000000000000000000000000000	2800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	14000.000000000000000000000000000000	14000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-19 11:25:06.145	REGULAR	\N	\N	FURNITURE	\N
44	44	1	1	93003.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	93003.000000000000000000000000000000	93003.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-20 12:05:09.809	f	2026-11-19 14:44:40.789	REGULAR	\N	\N	FURNITURE	\N
45	45	38	1	6500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	6500.000000000000000000000000000000	6500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-20 05:53:45.956	REGULAR	\N	\N	FURNITURE	\N
46	FURN-2026-0046	39	1	28200.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	28200.000000000000000000000000000000	28200.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-20 07:47:26.218	REGULAR	7	2026-11-20 07:47:26.218	FURNITURE	\N
42	FURN-2026-0042	37	1	75000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	75000.000000000000000000000000000000	75000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-19 10:22:26.237	REGULAR	6	2026-11-19 10:22:26.237	FURNITURE	\N
48	FURN-2026-0048	41	1	68000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	68000.000000000000000000000000000000	53000.000000000000000000000000000000	15000.000000000000000000000000000000	PARTIAL	CASH	completed	failed	\N	f	2026-11-20 08:15:42.365	REGULAR	9	2026-11-20 08:15:42.365	FURNITURE	\N
49	FURN-2026-0049	42	1	61500.000000000000000000000000000000	500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	61000.000000000000000000000000000000	10000.000000000000000000000000000000	51000.000000000000000000000000000000	PARTIAL	CASH	completed	failed	\N	f	2026-11-20 08:26:16.074	REGULAR	10	2026-11-20 08:26:16.074	FURNITURE	\N
70	70	59	1	14000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	14000.000000000000000000000000000000	14000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-25 05:54:37.155	REGULAR	\N	\N	FURNITURE	\N
65	ELEC-2026-0065	37	1	21000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	21000.000000000000000000000000000000	21000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	f	2026-11-24 00:00:00	DELIVERY_INVOICE	6	2026-11-24 00:00:00	ELECTRONICS	2026-11-24 00:00:00
52	52	45	1	27000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	27000.000000000000000000000000000000	27000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-20 10:08:57.456	REGULAR	\N	\N	FURNITURE	\N
84	84	72	1	2200.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	2200.000000000000000000000000000000	2200.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-29 05:55:57.832	f	2026-11-29 05:55:47.653	REGULAR	\N	\N	FURNITURE	\N
75	75	63	1	16000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	16000.000000000000000000000000000000	16000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-26 07:15:06.377	REGULAR	\N	\N	FURNITURE	\N
53	FURN-2026-0053	46	1	46500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	46500.000000000000000000000000000000	46500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	f	2026-11-21 11:19:56.114	REGULAR	13	2026-11-21 11:19:56.114	FURNITURE	\N
63	63	55	1	28000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	28000.000000000000000000000000000000	28000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-27 17:24:14.341	t	2026-11-23 07:40:53.127	REGULAR	\N	\N	FURNITURE	\N
76	76	64	1	26000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	26000.000000000000000000000000000000	26000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-27 07:58:55.71	REGULAR	\N	\N	FURNITURE	\N
67	FURN-2026-0067	56	1	42000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	42000.000000000000000000000000000000	42000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-24 07:52:06.536	REGULAR	18	2026-11-24 07:52:06.536	FURNITURE	\N
82	FURN-2026-0082	70	1	42000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	42000.000000000000000000000000000000	42000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	sent	2026-11-28 10:41:14.692	f	2026-11-28 10:40:46.883	REGULAR	23	2026-11-28 10:40:46.883	FURNITURE	\N
60	FURN-2026-0060	52	1	14400.000000000000000000000000000000	2200.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	14400.000000000000000000000000000000	14400.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	t	2026-11-22 10:03:58.652	REGULAR	16	2026-11-22 10:03:58.652	FURNITURE	\N
51	FURN-2026-0051	44	1	34000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	34000.000000000000000000000000000000	34000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-20 09:15:38.541	REGULAR	12	2026-11-20 09:15:38.541	FURNITURE	\N
61	61	53	1	8000.000000000000000000000000000000	1500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	8000.000000000000000000000000000000	8000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-22 10:39:42.896	REGULAR	\N	\N	FURNITURE	\N
62	62	54	1	76000.000000000000000000000000000000	1700.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	76000.000000000000000000000000000000	76000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-22 13:18:31.297	f	2026-11-22 13:18:02.892	REGULAR	\N	\N	FURNITURE	\N
56	56	49	1	35000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	35000.000000000000000000000000000000	35000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-22 06:46:16.388	f	2026-11-22 06:46:07.052	REGULAR	\N	\N	FURNITURE	\N
57	ELEC-2026-0057	3	1	20800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	20800.000000000000000000000000000000	20800.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	f	2026-11-22 00:00:00	DELIVERY_INVOICE	1	2026-11-22 00:00:00	ELECTRONICS	2026-11-22 00:00:00
83	FURN-2026-0083	71	1	20000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	20000.000000000000000000000000000000	20000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	sent	2026-11-28 11:02:06.967	f	2026-11-28 11:01:44.473	REGULAR	24	2026-11-28 11:01:44.473	FURNITURE	\N
58	58	50	1	10000.000000000000000000000000000000	1500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	10000.000000000000000000000000000000	10000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-22 09:00:28.011	REGULAR	\N	\N	FURNITURE	\N
55	FURN-2026-0055	48	1	34200.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	34200.000000000000000000000000000000	34200.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-22 05:54:14.484	REGULAR	14	2026-11-22 05:54:14.484	FURNITURE	\N
72	ELEC-2026-0072	60	1	18000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	18000.000000000000000000000000000000	18000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	f	2026-11-25 00:00:00	DELIVERY_INVOICE	20	2026-11-25 00:00:00	ELECTRONICS	2026-11-25 00:00:00
59	FURN-2026-0059	51	1	135000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	135000.000000000000000000000000000000	135000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-22 09:45:28.227	REGULAR	15	2026-11-22 09:45:28.227	FURNITURE	\N
68	FURN-2026-0068	57	1	33000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	33000.000000000000000000000000000000	33000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	sent	2026-11-24 09:40:43.713	f	2026-11-24 09:40:23.373	REGULAR	19	2026-11-24 09:40:23.373	FURNITURE	\N
64	64	1	1	2400.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	2400.000000000000000000000000000000	2400.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-23 10:03:44.355	REGULAR	\N	\N	FURNITURE	\N
66	FURN-2026-0066	56	1	44000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	44000.000000000000000000000000000000	44000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	sent	2026-11-28 03:41:53.951	t	2026-11-24 07:48:08.403	REGULAR	17	2026-11-24 07:48:08.403	FURNITURE	\N
69	69	58	1	6500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	6500.000000000000000000000000000000	6500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-25 05:10:21.921	REGULAR	\N	\N	FURNITURE	\N
54	54	47	1	21800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	21800.000000000000000000000000000000	21800.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-21 12:31:47.574	REGULAR	\N	\N	FURNITURE	\N
86	FURN-2026-0086	73	1	78200.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	78200.000000000000000000000000000000	5100.000000000000000000000000000000	73100.000000000000000000000000000000	PARTIAL	CASH	completed	sent	2026-11-29 11:00:21.824	f	2026-11-29 10:53:21.438	REGULAR	25	2026-11-29 10:53:21.438	FURNITURE	\N
77	77	65	1	12000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	12000.000000000000000000000000000000	12000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	t	2026-11-27 08:51:57.434	REGULAR	\N	\N	FURNITURE	\N
74	74	62	1	13300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	13300.000000000000000000000000000000	13300.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-11-25 11:35:39.77	REGULAR	\N	\N	FURNITURE	\N
80	80	68	1	9500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	9500.000000000000000000000000000000	9500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-28 07:03:56.449	f	2026-11-28 07:03:44.855	REGULAR	\N	\N	FURNITURE	\N
50	FURN-2026-0050	43	1	82400.000000000000000000000000000000	1400.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	81000.000000000000000000000000000000	81000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-11-20 08:38:54.714	REGULAR	11	2026-11-20 08:38:54.714	FURNITURE	\N
78	FURN-2026-0078	66	1	52000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	52000.000000000000000000000000000000	52000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	\N	\N	f	2026-11-27 12:38:39.41	REGULAR	22	2026-11-27 12:38:39.41	FURNITURE	\N
85	85	1	1	2950.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	2950.000000000000000000000000000000	2950.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-29 06:32:35.464	f	2026-11-29 06:32:23.878	REGULAR	\N	\N	FURNITURE	\N
79	79	67	1	2100.000000000000000000000000000000	400.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	2100.000000000000000000000000000000	100.000000000000000000000000000000	2000.000000000000000000000000000000	PARTIAL	cash	completed	failed	\N	f	2026-11-27 14:34:57.615	REGULAR	\N	\N	ELECTRONICS	\N
73	FURN-2026-0073	61	1	8100.000000000000000000000000000000	1400.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	8100.000000000000000000000000000000	8100.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	t	2026-11-25 10:31:15.541	REGULAR	21	2026-11-25 10:31:15.541	FURNITURE	\N
81	81	69	1	10300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	10300.000000000000000000000000000000	10300.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	sent	2026-11-28 11:30:34.969	t	2026-11-28 08:22:20.49	REGULAR	\N	\N	FURNITURE	\N
87	87	74	1	28000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	28000.000000000000000000000000000000	28000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-29 11:14:46.574	f	2026-11-29 11:14:35.931	REGULAR	\N	\N	FURNITURE	\N
88	88	75	1	1300.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	1300.000000000000000000000000000000	1300.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-29 11:53:19.33	f	2026-11-29 11:53:09.201	REGULAR	\N	\N	FURNITURE	\N
89	89	76	1	15700.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	15700.000000000000000000000000000000	15700.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-29 11:59:22.859	t	2026-11-29 11:58:02.594	REGULAR	\N	\N	FURNITURE	\N
71	FURN-2026-0071	60	1	42000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	42000.000000000000000000000000000000	42000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	sent	2026-11-30 12:03:35.634	t	2026-11-25 07:53:33.201	REGULAR	20	2026-11-25 07:53:33.201	FURNITURE	\N
90	FURN-2026-0090	77	1	104100.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	104100.000000000000000000000000000000	104100.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	sent	2026-11-30 12:03:16.322	t	2026-11-30 06:19:55.8	REGULAR	26	2026-11-30 06:19:55.799	FURNITURE	\N
102	95	84	1	28000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	28000.000000000000000000000000000000	28000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-30 12:34:13.009	f	2026-11-30 12:33:43.202	REGULAR	\N	\N	FURNITURE	\N
92	ELEC-2026-0092	77	1	30900.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	30900.000000000000000000000000000000	30900.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-30 07:31:07.297	t	2026-11-30 00:00:00	DELIVERY_INVOICE	26	2026-11-30 00:00:00	ELECTRONICS	2026-11-30 00:00:00
103	FURN-2026-0096	85	1	7800.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	7800.000000000000000000000000000000	0.000000000000000000000000000000	7800.000000000000000000000000000000	UNPAID	CASH	completed	failed	\N	f	2026-12-01 05:51:31.57	REGULAR	29	2026-12-01 05:51:31.57	FURNITURE	\N
104	96	67	1	7000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	7000.000000000000000000000000000000	7000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-12-01 09:05:26.262	REGULAR	\N	\N	FURNITURE	\N
95	FURN-2026-0095	79	1	30000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	30000.000000000000000000000000000000	5000.000000000000000000000000000000	25000.000000000000000000000000000000	PARTIAL	CASH	completed	sent	2026-11-30 11:03:29.628	f	2026-11-30 11:03:08.512	REGULAR	28	2026-11-30 11:03:08.512	FURNITURE	\N
94	94	78	1	19000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	19000.000000000000000000000000000000	19000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	sent	2026-11-30 09:49:17.659	f	2026-11-30 09:49:06.713	REGULAR	\N	\N	FURNITURE	\N
106	97	87	1	8500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	8500.000000000000000000000000000000	8500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-12-02 10:03:43.668	REGULAR	\N	\N	FURNITURE	\N
107	98	88	1	27500.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	27500.000000000000000000000000000000	27500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	cash	completed	failed	\N	f	2026-12-02 11:02:44.027	REGULAR	\N	\N	ELECTRONICS	\N
108	99	89	1	14801.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	14801.000000000000000000000000000000	14801.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-12-02 12:44:06.882	REGULAR	\N	\N	FURNITURE	\N
105	FURN-2026-0097	86	1	80002.000000000000000000000000000000	2.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	80000.000000000000000000000000000000	80000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	CASH	completed	failed	\N	t	2026-12-01 14:06:42.53	REGULAR	30	2026-12-01 14:06:42.53	FURNITURE	\N
\.


--
-- Data for Name: booking_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.booking_items (id, booking_id, product_id, department, quantity, mrp, unit_price, line_total, customisations, is_billed, bill_id) FROM stdin;
3	2	7	FURNITURE	1	29000.000000000000000000000000000000	26000.000000000000000000000000000000	26000.000000000000000000000000000000	\N	t	9
4	2	42	FURNITURE	1	9900.000000000000000000000000000000	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	t	9
5	2	15	FURNITURE	1	14800.000000000000000000000000000000	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	t	9
6	2	21	FURNITURE	2	23800.000000000000000000000000000000	20500.000000000000000000000000000000	41000.000000000000000000000000000000	\N	t	9
7	3	27	FURNITURE	1	24500.000000000000000000000000000000	23000.000000000000000000000000000000	23000.000000000000000000000000000000	25'' BETAK KARNI HAI	t	22
8	4	57	FURNITURE	1	40500.000000000000000000000000000000	34000.000000000000000000000000000000	34000.000000000000000000000000000000	\N	t	31
9	5	61	FURNITURE	1	15000.000000000000000000000000000000	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	t	32
10	5	59	FURNITURE	1	7800.000000000000000000000000000000	5800.000000000000000000000000000000	5800.000000000000000000000000000000	\N	t	32
11	5	60	FURNITURE	4	600.000000000000000000000000000000	500.000000000000000000000000000000	2000.000000000000000000000000000000	\N	t	32
12	5	58	FURNITURE	2	8800.000000000000000000000000000000	6500.000000000000000000000000000000	13000.000000000000000000000000000000	\N	t	32
13	5	55	FURNITURE	1	11800.000000000000000000000000000000	9200.000000000000000000000000000000	9200.000000000000000000000000000000	\N	t	32
53	1	73	ELECTRONICS	1	30000.000000000000000000000000000000	20800.000000000000000000000000000000	20800.000000000000000000000000000000	\N	t	57
59	15	1	FURNITURE	3	16800.000000000000000000000000000000	14000.000000000000000000000000000000	42000.000000000000000000000000000000	\N	t	59
60	15	87	FURNITURE	3	3500.000000000000000000000000000000	4000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	t	59
61	15	13	FURNITURE	3	14500.000000000000000000000000000000	12800.000000000000000000000000000000	38400.000000000000000000000000000000	\N	t	59
62	15	123	FURNITURE	3	800.000000000000000000000000000000	500.000000000000000000000000000000	1500.000000000000000000000000000000	\N	t	59
14	6	72	FURNITURE	1	9800.000000000000000000000000000000	7500.000000000000000000000000000000	7500.000000000000000000000000000000	\N	t	42
15	6	5	FURNITURE	1	21500.000000000000000000000000000000	17500.000000000000000000000000000000	17500.000000000000000000000000000000	\N	t	42
16	6	13	FURNITURE	1	14500.000000000000000000000000000000	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	t	42
17	6	2	FURNITURE	1	16800.000000000000000000000000000000	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	t	42
18	6	71	FURNITURE	3	10800.000000000000000000000000000000	8000.000000000000000000000000000000	24000.000000000000000000000000000000	\N	t	42
39	11	32	FURNITURE	2	14800.000000000000000000000000000000	10500.000000000000000000000000000000	21000.000000000000000000000000000000	\N	t	50
63	15	90	FURNITURE	3	3550.000000000000000000000000000000	2500.000000000000000000000000000000	7500.000000000000000000000000000000	\N	t	59
64	15	69	FURNITURE	6	600.000000000000000000000000000000	500.000000000000000000000000000000	3000.000000000000000000000000000000	\N	t	59
21	7	109	FURNITURE	2	16500.000000000000000000000000000000	13500.000000000000000000000000000000	27000.000000000000000000000000000000	\N	t	46
22	7	106	FURNITURE	4	250.000000000000000000000000000000	300.000000000000000000000000000000	1200.000000000000000000000000000000	\N	t	46
32	10	113	FURNITURE	1	38000.000000000000000000000000000000	30000.000000000000000000000000000000	30000.000000000000000000000000000000	\N	t	49
33	10	51	FURNITURE	1	13500.000000000000000000000000000000	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	t	49
34	10	21	FURNITURE	1	23800.000000000000000000000000000000	21000.000000000000000000000000000000	21000.000000000000000000000000000000	\N	t	49
35	10	70	FURNITURE	1	500.000000000000000000000000000000	500.000000000000000000000000000000	500.000000000000000000000000000000	\N	t	49
41	12	1	FURNITURE	1	16800.000000000000000000000000000000	14000.000000000000000000000000000000	14000.000000000000000000000000000000	\N	t	51
42	12	54	FURNITURE	1	9900.000000000000000000000000000000	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	t	51
43	12	17	FURNITURE	1	13800.000000000000000000000000000000	12000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	t	51
44	13	1	FURNITURE	1	16800.000000000000000000000000000000	14000.000000000000000000000000000000	14000.000000000000000000000000000000	\N	t	53
45	13	16	FURNITURE	1	16800.000000000000000000000000000000	15000.000000000000000000000000000000	15000.000000000000000000000000000000	\N	t	53
46	13	86	FURNITURE	1	9000.000000000000000000000000000000	5700.000000000000000000000000000000	5700.000000000000000000000000000000	\N	t	53
47	13	34	FURNITURE	1	2200.000000000000000000000000000000	1600.000000000000000000000000000000	1600.000000000000000000000000000000	\N	t	53
48	13	30	FURNITURE	1	11000.000000000000000000000000000000	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	t	53
49	13	65	FURNITURE	2	100.000000000000000000000000000000	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	t	53
50	13	117	FURNITURE	1	2200.000000000000000000000000000000	1600.000000000000000000000000000000	1600.000000000000000000000000000000	\N	t	53
51	13	107	FURNITURE	1	375.000000000000000000000000000000	400.000000000000000000000000000000	400.000000000000000000000000000000	\N	t	53
65	15	117	FURNITURE	3	2200.000000000000000000000000000000	1700.000000000000000000000000000000	5100.000000000000000000000000000000	\N	t	59
66	15	107	FURNITURE	3	375.000000000000000000000000000000	400.000000000000000000000000000000	1200.000000000000000000000000000000	\N	t	59
67	15	35	FURNITURE	3	1800.000000000000000000000000000000	1400.000000000000000000000000000000	4200.000000000000000000000000000000	\N	t	59
1	1	14	FURNITURE	1	16800.000000000000000000000000000000	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	t	3
2	1	7	FURNITURE	1	29000.000000000000000000000000000000	24000.000000000000000000000000000000	24000.000000000000000000000000000000	\N	t	3
20	1	42	FURNITURE	1	9900.000000000000000000000000000000	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	t	3
52	1	119	FURNITURE	1	10937.500000000000000000000000000000	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	t	3
40	11	65	FURNITURE	4	100.000000000000000000000000000000	100.000000000000000000000000000000	400.000000000000000000000000000000	\N	t	50
76	19	4	FURNITURE	1	22500.000000000000000000000000000000	19000.000000000000000000000000000000	19000.000000000000000000000000000000	\N	t	68
77	19	44	FURNITURE	1	9900.000000000000000000000000000000	8500.000000000000000000000000000000	8500.000000000000000000000000000000	\N	t	68
54	14	95	FURNITURE	1	23125.000000000000000000000000000000	24000.000000000000000000000000000000	24000.000000000000000000000000000000	\N	t	55
55	14	85	FURNITURE	1	11300.000000000000000000000000000000	8500.000000000000000000000000000000	8500.000000000000000000000000000000	\N	t	55
57	14	107	FURNITURE	2	375.000000000000000000000000000000	500.000000000000000000000000000000	1000.000000000000000000000000000000	\N	t	55
58	14	120	FURNITURE	2	600.000000000000000000000000000000	350.000000000000000000000000000000	700.000000000000000000000000000000	\N	t	55
68	15	116	FURNITURE	3	8000.000000000000000000000000000000	6500.000000000000000000000000000000	19500.000000000000000000000000000000	\N	t	59
69	15	65	FURNITURE	6	100.000000000000000000000000000000	100.000000000000000000000000000000	600.000000000000000000000000000000	\N	t	59
19	6	73	ELECTRONICS	1	30000.000000000000000000000000000000	21000.000000000000000000000000000000	21000.000000000000000000000000000000	\N	t	65
74	18	95	FURNITURE	1	23125.000000000000000000000000000000	22000.000000000000000000000000000000	22000.000000000000000000000000000000	\N	t	67
75	18	66	FURNITURE	1	23709.000000000000000000000000000000	20000.000000000000000000000000000000	20000.000000000000000000000000000000	\N	t	67
36	11	1	FURNITURE	2	16800.000000000000000000000000000000	13000.000000000000000000000000000000	26000.000000000000000000000000000000	\N	t	50
37	11	54	FURNITURE	2	9900.000000000000000000000000000000	8000.000000000000000000000000000000	16000.000000000000000000000000000000	\N	t	50
38	11	18	FURNITURE	2	12800.000000000000000000000000000000	9500.000000000000000000000000000000	19000.000000000000000000000000000000	\N	t	50
78	19	112	FURNITURE	1	5800.000000000000000000000000000000	3500.000000000000000000000000000000	3500.000000000000000000000000000000	\N	t	68
79	19	60	FURNITURE	4	600.000000000000000000000000000000	500.000000000000000000000000000000	2000.000000000000000000000000000000	\N	t	68
80	20	10	FURNITURE	1	18800.000000000000000000000000000000	16000.000000000000000000000000000000	16000.000000000000000000000000000000	\N	t	71
81	20	17	FURNITURE	1	13800.000000000000000000000000000000	12000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	t	71
82	20	56	FURNITURE	1	6500.000000000000000000000000000000	4000.000000000000000000000000000000	4000.000000000000000000000000000000	\N	t	71
83	20	59	FURNITURE	1	7800.000000000000000000000000000000	6400.000000000000000000000000000000	6400.000000000000000000000000000000	\N	t	71
85	20	127	FURNITURE	2	737.500000000000000000000000000000	650.000000000000000000000000000000	1300.000000000000000000000000000000	\N	t	71
86	20	34	FURNITURE	1	2200.000000000000000000000000000000	1800.000000000000000000000000000000	1800.000000000000000000000000000000	\N	t	71
87	20	65	FURNITURE	2	100.000000000000000000000000000000	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	t	71
88	20	107	FURNITURE	1	375.000000000000000000000000000000	300.000000000000000000000000000000	300.000000000000000000000000000000	\N	t	71
84	20	130	ELECTRONICS	1	21000.000000000000000000000000000000	18000.000000000000000000000000000000	18000.000000000000000000000000000000	\N	t	72
72	17	7	FURNITURE	1	29000.000000000000000000000000000000	24500.000000000000000000000000000000	24500.000000000000000000000000000000	\N	t	66
73	17	66	FURNITURE	1	23709.000000000000000000000000000000	19500.000000000000000000000000000000	19500.000000000000000000000000000000	\N	t	66
23	8	110	FURNITURE	1	30500.000000000000000000000000000000	26000.000000000000000000000000000000	26000.000000000000000000000000000000	GYREY CLOUR	t	47
24	8	111	FURNITURE	1	16800.000000000000000000000000000000	12500.000000000000000000000000000000	12500.000000000000000000000000000000	\N	t	47
70	16	124	FURNITURE	1	16000.000000000000000000000000000000	16000.000000000000000000000000000000	16000.000000000000000000000000000000	\N	t	60
71	16	65	FURNITURE	2	100.000000000000000000000000000000	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	t	60
26	9	24	FURNITURE	1	20500.000000000000000000000000000000	19000.000000000000000000000000000000	19000.000000000000000000000000000000	\N	t	48
28	9	44	FURNITURE	1	9900.000000000000000000000000000000	7000.000000000000000000000000000000	7000.000000000000000000000000000000	\N	t	48
29	9	32	FURNITURE	1	14800.000000000000000000000000000000	14000.000000000000000000000000000000	14000.000000000000000000000000000000	\N	t	48
30	9	112	FURNITURE	1	5800.000000000000000000000000000000	4000.000000000000000000000000000000	4000.000000000000000000000000000000	\N	t	48
25	8	16	FURNITURE	1	16800.000000000000000000000000000000	13500.000000000000000000000000000000	13500.000000000000000000000000000000	\N	t	47
90	22	9	FURNITURE	2	13800.000000000000000000000000000000	11000.000000000000000000000000000000	22000.000000000000000000000000000000	\N	t	78
91	22	18	FURNITURE	2	12800.000000000000000000000000000000	10500.000000000000000000000000000000	21000.000000000000000000000000000000	\N	t	78
92	22	64	FURNITURE	2	3500.000000000000000000000000000000	2500.000000000000000000000000000000	5000.000000000000000000000000000000	\N	t	78
93	22	117	FURNITURE	2	2200.000000000000000000000000000000	1600.000000000000000000000000000000	3200.000000000000000000000000000000	\N	t	78
94	22	65	FURNITURE	4	100.000000000000000000000000000000	50.000000000000000000000000000000	200.000000000000000000000000000000	\N	t	78
95	22	107	FURNITURE	2	375.000000000000000000000000000000	300.000000000000000000000000000000	600.000000000000000000000000000000	\N	t	78
106	24	64	FURNITURE	1	3500.000000000000000000000000000000	2500.000000000000000000000000000000	2500.000000000000000000000000000000	\N	t	83
107	24	62	FURNITURE	1	9500.000000000000000000000000000000	7800.000000000000000000000000000000	7800.000000000000000000000000000000	\N	t	83
108	24	65	FURNITURE	2	100.000000000000000000000000000000	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	t	83
109	24	8	FURNITURE	1	10500.000000000000000000000000000000	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	t	83
110	25	138	FURNITURE	1	23800.000000000000000000000000000000	18500.000000000000000000000000000000	18500.000000000000000000000000000000	\N	t	86
111	25	51	FURNITURE	1	13500.000000000000000000000000000000	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	t	86
112	25	27	FURNITURE	1	24500.000000000000000000000000000000	19000.000000000000000000000000000000	19000.000000000000000000000000000000	\N	t	86
113	25	16	FURNITURE	1	16800.000000000000000000000000000000	15000.000000000000000000000000000000	15000.000000000000000000000000000000	\N	t	86
114	25	46	FURNITURE	1	11500.000000000000000000000000000000	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	t	86
115	25	59	FURNITURE	1	7800.000000000000000000000000000000	6000.000000000000000000000000000000	6000.000000000000000000000000000000	\N	t	86
116	25	65	FURNITURE	2	100.000000000000000000000000000000	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	t	86
117	25	140	ELECTRONICS	1	21000.000000000000000000000000000000	18000.000000000000000000000000000000	18000.000000000000000000000000000000	\N	f	\N
118	25	139	ELECTRONICS	1	18900.000000000000000000000000000000	15800.000000000000000000000000000000	15800.000000000000000000000000000000	\N	f	\N
101	23	97	FURNITURE	1	1762.500000000000000000000000000000	1600.000000000000000000000000000000	1600.000000000000000000000000000000	\N	t	82
102	23	107	FURNITURE	1	375.000000000000000000000000000000	200.000000000000000000000000000000	200.000000000000000000000000000000	\N	t	82
103	23	117	FURNITURE	1	2200.000000000000000000000000000000	1500.000000000000000000000000000000	1500.000000000000000000000000000000	\N	t	82
104	23	65	FURNITURE	2	100.000000000000000000000000000000	100.000000000000000000000000000000	200.000000000000000000000000000000	\N	t	82
105	23	87	FURNITURE	1	3500.000000000000000000000000000000	3500.000000000000000000000000000000	3500.000000000000000000000000000000	\N	t	82
154	29	163	ELECTRONICS	1	11000.000000000000000000000000000000	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	f	\N
155	29	157	ELECTRONICS	2	13800.000000000000000000000000000000	11800.000000000000000000000000000000	23600.000000000000000000000000000000	\N	f	\N
119	26	4	FURNITURE	1	22500.000000000000000000000000000000	20000.000000000000000000000000000000	20000.000000000000000000000000000000	\N	t	90
121	26	51	FURNITURE	1	13500.000000000000000000000000000000	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	t	90
122	26	13	FURNITURE	1	14500.000000000000000000000000000000	14800.000000000000000000000000000000	14800.000000000000000000000000000000	\N	t	90
123	26	49	FURNITURE	1	11500.000000000000000000000000000000	10500.000000000000000000000000000000	10500.000000000000000000000000000000	\N	t	90
124	26	59	FURNITURE	1	7800.000000000000000000000000000000	6000.000000000000000000000000000000	6000.000000000000000000000000000000	\N	t	90
126	26	120	FURNITURE	2	600.000000000000000000000000000000	300.000000000000000000000000000000	600.000000000000000000000000000000	\N	t	90
127	26	117	FURNITURE	1	2200.000000000000000000000000000000	1500.000000000000000000000000000000	1500.000000000000000000000000000000	\N	t	90
128	26	107	FURNITURE	1	375.000000000000000000000000000000	300.000000000000000000000000000000	300.000000000000000000000000000000	\N	t	90
130	26	94	FURNITURE	1	7950.000000000000000000000000000000	5000.000000000000000000000000000000	5000.000000000000000000000000000000	\N	t	90
131	26	98	FURNITURE	2	2487.487500000000000000000000000000	2000.000000000000000000000000000000	4000.000000000000000000000000000000	\N	t	90
132	26	127	FURNITURE	1	737.500000000000000000000000000000	600.000000000000000000000000000000	600.000000000000000000000000000000	\N	t	90
156	29	62	FURNITURE	1	9500.000000000000000000000000000000	7800.000000000000000000000000000000	7800.000000000000000000000000000000	\N	t	103
157	21	44	FURNITURE	1	9900.000000000000000000000000000000	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	t	73
158	30	4	FURNITURE	1	22500.000000000000000000000000000000	19000.000000000000000000000000000000	19000.000000000000000000000000000000	\N	t	105
159	30	18	FURNITURE	1	12800.000000000000000000000000000000	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	t	105
160	30	51	FURNITURE	4	13500.000000000000000000000000000000	9500.000000000000000000000000000000	38000.000000000000000000000000000000	\N	t	105
161	30	61	FURNITURE	1	15000.000000000000000000000000000000	12000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	t	105
162	30	107	FURNITURE	4	375.000000000000000000000000000000	375.000000000000000000000000000000	1500.000000000000000000000000000000	\N	t	105
163	30	65	FURNITURE	2	100.000000000000000000000000000000	1.000000000000000000000000000000	2.000000000000000000000000000000	\N	t	105
164	16	107	FURNITURE	1	375.000000000000000000000000000000	400.000000000000000000000000000000	400.000000000000000000000000000000	\N	t	60
31	9	70	FURNITURE	1	500.000000000000000000000000000000	500.000000000000000000000000000000	500.000000000000000000000000000000	\N	t	48
165	9	4	FURNITURE	1	22500.000000000000000000000000000000	18500.000000000000000000000000000000	18500.000000000000000000000000000000	\N	t	48
125	26	144	ELECTRONICS	1	21000.000000000000000000000000000000	17500.000000000000000000000000000000	17500.000000000000000000000000000000	\N	t	92
149	26	156	ELECTRONICS	1	15500.000000000000000000000000000000	13400.000000000000000000000000000000	13400.000000000000000000000000000000	\N	t	92
166	9	37	FURNITURE	1	6800.000000000000000000000000000000	5000.000000000000000000000000000000	5000.000000000000000000000000000000	\N	t	48
133	26	112	FURNITURE	1	5800.000000000000000000000000000000	5000.000000000000000000000000000000	5000.000000000000000000000000000000	\N	t	90
129	26	104	FURNITURE	1	2371.800000000000000000000000000000	2000.000000000000000000000000000000	2000.000000000000000000000000000000	\N	t	90
150	26	27	FURNITURE	1	24500.000000000000000000000000000000	23800.000000000000000000000000000000	23800.000000000000000000000000000000	\N	t	90
96	23	1	FURNITURE	1	16800.000000000000000000000000000000	13500.000000000000000000000000000000	13500.000000000000000000000000000000	\N	t	82
97	23	18	FURNITURE	1	12800.000000000000000000000000000000	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	t	82
98	23	30	FURNITURE	1	11000.000000000000000000000000000000	8000.000000000000000000000000000000	8000.000000000000000000000000000000	\N	t	82
99	23	35	FURNITURE	1	1800.000000000000000000000000000000	1500.000000000000000000000000000000	1500.000000000000000000000000000000	\N	t	82
100	23	104	FURNITURE	1	2371.800000000000000000000000000000	2000.000000000000000000000000000000	2000.000000000000000000000000000000	\N	t	82
151	28	1	FURNITURE	1	16800.000000000000000000000000000000	14000.000000000000000000000000000000	14000.000000000000000000000000000000	\N	t	95
153	28	86	FURNITURE	1	9000.000000000000000000000000000000	6000.000000000000000000000000000000	6000.000000000000000000000000000000	\N	t	95
167	28	18	FURNITURE	1	12800.000000000000000000000000000000	10000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	t	95
\.


--
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.bookings (id, booking_number, customer_id, event_date, expected_delivery_date, total_estimated_amount, advance_paid, remaining_balance, status, notes, created_at, updated_at) FROM stdin;
21	ADB-2026-0021	61	2026-11-29 00:00:00	2026-11-29 00:00:00	9500.000000000000000000000000000000	8500.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	Discount: ₹1400	2026-11-25 10:31:14.642	2026-12-01 11:37:10.328
2	ADB-2026-0002	8	2026-11-09 00:00:00	2026-11-09 00:00:00	88000.000000000000000000000000000000	1000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-05 12:49:14.978	2026-11-09 08:33:49.172
3	ADB-2026-0003	21	2026-11-17 00:00:00	2026-11-17 00:00:00	23000.000000000000000000000000000000	8000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	[DESIGNS]:["https://xxffxljimansvshqovrb.supabase.co/storage/v1/object/public/laxmi-designs/bookings/ADB-2026-0003/1794210615273_WhatsApp_Image_2026-11-08_at_2.27.59_PM.jpeg"]	2026-11-09 07:50:08.803	2026-11-19 07:07:11.501
5	ADB-2026-0005	30	2026-11-14 00:00:00	2026-11-14 00:00:00	43000.000000000000000000000000000000	21000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-10 12:13:58.715	2026-11-19 07:07:53.31
13	ADB-2026-0013	46	2026-11-25 00:00:00	2026-11-26 00:00:00	46500.000000000000000000000000000000	46500.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-21 11:19:55.213	2026-11-26 03:49:12.45
18	ADB-2026-0018	56	2026-11-29 00:00:00	2026-11-29 00:00:00	42000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-24 07:52:05.639	2026-12-02 06:33:16.517
4	ADB-2026-0004	29	2026-11-18 00:00:00	2026-11-18 00:00:00	34000.000000000000000000000000000000	10000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-10 11:56:53.569	2026-11-19 14:59:02.51
10	ADB-2026-0010	42	2027-01-10 00:00:00	2027-01-01 00:00:00	61000.000000000000000000000000000000	10000.000000000000000000000000000000	51000.000000000000000000000000000000	CONFIRMED	Discount: ₹500	2026-11-20 08:26:15.185	2026-11-20 08:26:15.185
8	ADB-2026-0008	40	2026-11-27 00:00:00	2026-11-25 00:00:00	51000.000000000000000000000000000000	11000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	Discount: ₹1000	2026-11-20 08:07:06.58	2026-11-27 07:17:24.443
12	ADB-2026-0012	44	2026-11-22 00:00:00	2026-11-22 00:00:00	34000.000000000000000000000000000000	1000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-20 09:15:37.659	2026-11-22 04:56:58.747
11	ADB-2026-0011	43	2026-11-30 00:00:00	2026-11-30 00:00:00	81000.000000000000000000000000000000	11000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	Discount: ₹1400	2026-11-20 08:38:53.83	2026-11-27 10:09:36.508
22	ADB-2026-0022	66	2026-11-27 00:00:00	2026-11-27 00:00:00	52000.000000000000000000000000000000	52000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-27 12:38:38.502	2026-11-27 12:39:07.41
1	ADB-2026-0001	3	2026-11-22 00:00:00	2026-11-22 00:00:00	75800.000000000000000000000000000000	10000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-05 06:39:03.87	2026-11-22 08:56:38.813
17	ADB-2026-0017	56	2026-11-27 00:00:00	2026-11-26 00:00:00	44000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-24 07:48:07.49	2026-11-28 03:42:02.713
7	ADB-2026-0007	39	2026-11-23 00:00:00	2026-11-22 00:00:00	28200.000000000000000000000000000000	13200.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-20 07:47:25.33	2026-11-22 09:02:58.853
24	ADB-2026-0024	71	2026-11-28 00:00:00	2026-11-28 00:00:00	20000.000000000000000000000000000000	20000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-28 11:01:43.552	2026-11-29 05:23:13.658
14	ADB-2026-0014	48	2026-11-22 00:00:00	2026-11-22 00:00:00	34200.000000000000000000000000000000	4000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-22 05:54:13.546	2026-11-23 04:56:38.082
15	ADB-2026-0015	51	2026-11-22 00:00:00	2026-11-22 00:00:00	135000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-22 09:45:27.333	2026-11-23 04:57:26.158
25	ADB-2026-0025	73	2027-02-18 00:00:00	2027-02-28 00:00:00	112000.000000000000000000000000000000	5100.000000000000000000000000000000	106900.000000000000000000000000000000	CONFIRMED	\N	2026-11-29 10:53:20.55	2026-11-29 10:59:06.88
6	ADB-2026-0006	37	2026-11-23 00:00:00	2026-11-23 00:00:00	96000.000000000000000000000000000000	16000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-19 10:22:25.289	2026-11-24 06:26:16.498
16	ADB-2026-0016	52	2026-11-28 00:00:00	2026-11-28 00:00:00	16600.000000000000000000000000000000	13500.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	Discount: ₹2200	2026-11-22 10:03:57.73	2026-12-02 06:59:05.584
19	ADB-2026-0019	57	2026-11-24 00:00:00	2026-11-24 00:00:00	33000.000000000000000000000000000000	33000.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-24 09:40:22.478	2026-11-24 09:40:47.468
9	ADB-2026-0009	41	2026-11-30 00:00:00	2026-11-30 00:00:00	68000.000000000000000000000000000000	53000.000000000000000000000000000000	15000.000000000000000000000000000000	CONFIRMED	\N	2026-11-20 08:15:41.48	2026-12-02 08:34:05.161
28	ADB-2026-0028	79	2026-12-01 00:00:00	2026-12-01 00:00:00	30000.000000000000000000000000000000	5000.000000000000000000000000000000	25000.000000000000000000000000000000	CONFIRMED	\N	2026-11-30 11:03:07.66	2026-12-02 09:31:41.631
30	ADB-2026-0030	86	2026-12-02 00:00:00	2026-12-02 00:00:00	80000.000000000000000000000000000000	50000.000000000000000000000000000000	0.000000000000000000000000000000	CONFIRMED	Discount: ₹2	2026-12-01 14:06:41.634	2026-12-02 13:43:45.036
26	ADB-2026-0026	77	2026-11-30 00:00:00	2026-11-30 00:00:00	135000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-30 06:19:54.953	2026-11-30 12:03:08.519
20	ADB-2026-0020	60	2026-11-29 00:00:00	2026-11-30 00:00:00	60000.000000000000000000000000000000	0.000000000000000000000000000000	0.000000000000000000000000000000	COMPLETED	\N	2026-11-25 07:53:32.274	2026-11-30 12:03:27.035
23	ADB-2026-0023	70	2026-12-11 00:00:00	2026-12-11 00:00:00	42000.000000000000000000000000000000	42000.000000000000000000000000000000	0.000000000000000000000000000000	CONFIRMED	\N	2026-11-28 10:40:46.009	2026-11-30 13:39:11.944
29	ADB-2026-0029	85	2026-12-01 00:00:00	2026-12-01 00:00:00	41400.000000000000000000000000000000	0.000000000000000000000000000000	41400.000000000000000000000000000000	CONFIRMED	\N	2026-12-01 05:51:30.658	2026-12-01 05:51:30.658
\.


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.categories (id, name, parent_category_id, is_active, department) FROM stdin;
1	BED	\N	t	FURNITURE
2	BED REGULAR	1	t	FURNITURE
3	AATA CHAKKI	\N	t	FURNITURE
4	CHAKKI	3	t	FURNITURE
5	BED HEAVY	1	t	FURNITURE
6	DIWAN	\N	t	FURNITURE
7	DIWAN M	6	t	FURNITURE
8	ALMARI	\N	t	FURNITURE
9	REGULAR	8	t	FURNITURE
10	DEEP	8	t	FURNITURE
11	POWODER CODED	8	t	FURNITURE
12	SOFA	\N	t	FURNITURE
13	SOFA CONER	12	t	FURNITURE
14	SOFA THREE ONE ONE	12	t	FURNITURE
15	T TABLE	\N	t	FURNITURE
16	T TABLE NORMAL	15	t	FURNITURE
17	SAGWAN	15	t	FURNITURE
18	MANDIR	\N	t	FURNITURE
19	MANDIR BIG	18	t	FURNITURE
20	MATTRES	\N	t	FURNITURE
21	MATTRES DUBLE	20	t	FURNITURE
22	GAYGER	\N	t	FURNITURE
23	GYEGER	22	t	FURNITURE
24	TV	\N	t	FURNITURE
25	TV S	24	t	FURNITURE
26	DAYANIG TABLE	\N	t	FURNITURE
27	CHAIR TABLE	26	t	FURNITURE
28	D FREZ	\N	t	FURNITURE
29	DF	28	t	FURNITURE
30	GAS CHULA	\N	t	FURNITURE
31	GAS THRE BUNNER	30	t	FURNITURE
32	COOLER	\N	t	FURNITURE
33	COOL	32	t	FURNITURE
34	CHAIR	\N	t	FURNITURE
35	PLATIC	34	t	FURNITURE
36	REF	\N	t	FURNITURE
37	HEAIR	36	t	FURNITURE
38	PILLOW	\N	t	FURNITURE
39	P	38	t	FURNITURE
40	SUMSUNG WM	\N	t	ELECTRONICS
41	WM	40	t	ELECTRONICS
42	SINGLE	20	t	FURNITURE
43	THO BUUNER	30	t	FURNITURE
44	FOR BUUNER	30	t	FURNITURE
45	DRESSING	\N	t	FURNITURE
46	DRESSING TEBLE	45	t	FURNITURE
47	kamble	\N	t	FURNITURE
48	K	47	t	FURNITURE
49	SAMSUNG	\N	t	ELECTRONICS
50	TV	49	t	ELECTRONICS
51	PRESS	\N	t	FURNITURE
52	PRE	51	t	FURNITURE
53	REF	49	t	ELECTRONICS
54	Gyger	\N	t	ELECTRONICS
55	Mini gyer	54	t	ELECTRONICS
56	BUSH	\N	t	ELECTRONICS
57	BUSH TV	56	t	ELECTRONICS
58	HEAIR	\N	t	ELECTRONICS
59	REFE	58	t	ELECTRONICS
60	JAJOT	\N	t	ELECTRONICS
61	JWM	60	t	ELECTRONICS
62	WHILPOOL	\N	t	ELECTRONICS
63	WM WHIL	62	t	ELECTRONICS
64	FOXSKY	\N	t	ELECTRONICS
65	FTV	64	t	ELECTRONICS
66	TVS	60	t	ELECTRONICS
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.customers (id, name, phone, address) FROM stdin;
2	Goving Ji Prajapt	7976717004	BHINDER
4	Bharat Ji Gayri	6375051249	NIMODRA
5	Kaniya Lal Ji	9784388582	KANOD
6	Shivam Furniture	8347463236	BHINDER
7	Pramila Kumari Ji Regar	9509214036	DABOK
8	PUSHKAR JI	8107663461	KHERODA
9	Yogesh Ji Suthar	9799828806	NAVANIYA
10	Vinod Ji Harijan	9664388837	KUTHWAS
11	Umesh Ji Das	9785928018	BHATEWAR
12	Sankar Lal Ji Suthar	9751739452	\N
13	Bhagirth Ji Pushrna	9352668643	KHARODA
14	Udai Lal Ji	9521883401	KHERODA
15	Kushal Jat	8890867828	BANSDA
16	Bheru Lal Ji	9909024370	BHINDER
17	Vikash Ji Ahir	8955793746	JETPURA
18	Kamledra Ji	9928152270	barudiya
19	Sambhu Singh Ji	9829677261	BANSHI
20	Bagdhi Lal Ji	7014805387	ARNIYA
21	VIKARAM CHARND JI	8740945077	BHINDER
22	Manoj Ji Choubisa	9660397141	BATHEDA
23	Jorawar Singh Ji	8769741661	VIJAYMAGRI
24	Bheru Singh Ji	9929776519	BARUDIYA
25	Bhawas Ji Choubisa	9214856067	NIMADI
26	Bhura Lal Ji	7689969446	KHEDARIYA
27	Balveer Singh Ji	7976516593	\N
28	Bhoth Lal Ji Jat	7600133835	SURATPURA
29	anurag ji	9950871984	bhinder
30	SURESH JI SUTHAR	8003951602	KHERODA
31	Shiv Singh Ji	7851028590	SHIHAD
32	Sowan Kuwar Ji	9116870386	BARUDIYA
33	Kishan Ji	9351825135	BEHADA
34	Yashwt Ji Sen	9079964467	CHARGDIYA
35	Bhawer Lal Ji	9660563630	PANHI KOTADA
36	Mohan Ji Meghwal	9784421045	KARAKLA
37	RATAN JI SINGH	9929228336	BAMBORI
38	Prem Ji Menaria	8003949185	MENAR
39	MUKESH JI KUMAR LAXKAR	9928131384	KANORE
42	PUSHKAR JI MENARIA	7357782352	UDAIPUR
44	MITUN JI GARG	6367671518	HITA GARIVA
45	Dhul Chand Ji	9784837118	BAMBORA
46	RAMESH JI MALI	8107799933	\N
47	Dashrath Singh Ji	9680178173	TELKHEDI
3	KISHAN LAL JI MENARIA	7738566584	MAHUDA
84	Ramesh Ji	5446666465	MENAR
48	VIJAYNDRA  KUMAR JI JHUTHWAT	9413094809	DHARIWAD LIC LE PAS NEW BUS STEND
49	Manju Ji Jawat	8279245976	KHARSHAN
50	Kailash Singh Ji	9511537846	PATIYA
51	GANPAT JI SHARMA	9024587351	GUMANANPURA
53	Pushakr Lal Ji Menna	8302101565	KUN
54	Balu Das Ji	9574951370	NADOLI BADI
55	Mohan Ji	8107379294	MRNAR
1	Cash	9887075739	B
43	MITHU LAL JI	8739890376	KIYA KHEDA
57	BABU LAL JI DANGI	9950239148	MAVLI
58	Mangi Lal Ji	9636208063	BHINDER
59	Bheru Lal Ji	7340265651	BORTALAI
60	RODI LAL JI MEGHWAL	9950164002	BARUDIYA
56	KULDEEP JI CHOUDHARY	8949374645	SUREDA
40	HUKUM SINGH JI	6376195447	SIH
62	Logar Ji	4456665555	LAL PURA
63	Om Prakash Ji Menaria	8696761395	\N
64	Viswa Nath Singh Ji Chohan	8239474139	BHINDER KAL KA MATA MANDIR KE PAS
65	Vinod Ji	9784262375	KIYA KHEDA
66	ROSHAN JI KIR	9875734230	HITA
68	Sadik Mohhamad Ji	8058722107	LASHADIYA 313604
69	Laxaman Ji Savana	7851028476	SAVNA
71	GABHI LAL JI	9945971524	SARADI
72	Hitesh Ji Menaria	9982433217	KALWAL
73	INDAR SINGH JI	9509787423	PATIYA
74	Kalu Singh Ji Shaktawat	7976267691	IDRA
75	Sankar Ji Dangi	7990479862	DANGI KHEDA
76	Kamlesh Ji Teli	9784243613	NAGDIYA
70	RAMESH JI KHEDAWAT	9024073754	KHARSHAN
77	Rahul Singh Ji Ranawat	6378754067	AKHOLA
78	Kailash Ji Menaria	9636113732	MRNAR
85	CHAMPA JI SUTHAR	9649451600	BHATOLI
67	Krish Sharma	0000000000	KHEDARIA
61	Kavita Ji Suthar	8619014465	\N
86	LOGAR JI	7688960135	KHERODA MANORPURA
52	Manoj Kumar Ji Bhoi	9680976654	BHINDER
41	BHERU SINGH JI	7568625312	GAJPURA
79	JAGDISH JI JAWAT	9571034728	VANA
87	Tahir Ji	9413754898	UDAIPUR KHERODA
88	Mahesh Ji Menaria	9667141846	VANA
89	Puran Ji Sharma	8290767637	KHEDARIA
\.


--
-- Data for Name: delivery_schedules; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.delivery_schedules (id, booking_id, scheduled_date, actual_delivery, status, driver_notes, created_at) FROM stdin;
2	2	2026-11-09 00:00:00	2026-11-09 08:33:48.948	DELIVERED	\N	2026-11-05 12:49:18.837
4	4	2026-11-18 00:00:00	2026-11-17 10:48:31.981	DELIVERED	\N	2026-11-10 11:56:55.403
3	3	2026-11-17 00:00:00	2026-11-19 07:07:11.283	DELIVERED	\N	2026-11-09 07:50:10.647
5	5	2026-11-14 00:00:00	2026-11-19 07:07:53.093	DELIVERED	\N	2026-11-10 12:14:03.214
10	10	2027-01-01 00:00:00	\N	SCHEDULED	\N	2026-11-20 08:26:18.957
12	12	2026-11-22 00:00:00	2026-11-22 04:56:58.515	DELIVERED	\N	2026-11-20 09:15:40.75
1	1	2026-11-22 00:00:00	2026-11-22 00:00:00	DELIVERED	\N	2026-11-05 06:39:06.45
7	7	2026-11-22 00:00:00	2026-11-22 09:02:58.621	DELIVERED	\N	2026-11-20 07:47:27.779
14	14	2026-11-22 00:00:00	2026-11-23 04:56:37.869	DELIVERED	\N	2026-11-22 05:54:17.531
15	15	2026-11-22 00:00:00	2026-11-23 04:57:25.936	DELIVERED	\N	2026-11-22 09:45:35.836
6	6	2026-11-23 00:00:00	2026-11-24 00:00:00	DELIVERED	\N	2026-11-19 10:22:29.983
19	19	2026-11-24 00:00:00	2026-11-24 09:40:47.24	DELIVERED	\N	2026-11-24 09:40:26.29
20	20	2026-11-30 00:00:00	2026-11-25 00:00:00	DELIVERED	\N	2026-11-25 07:53:39.126
13	13	2026-11-26 00:00:00	2026-11-26 03:49:12.228	DELIVERED	\N	2026-11-21 11:20:01.727
8	8	2026-11-25 00:00:00	2026-11-27 07:17:24.202	DELIVERED	Booking notes: Discount: ₹1000	2026-11-20 08:07:09.702
21	21	2026-11-29 00:00:00	2026-11-27 09:34:08.355	DELIVERED	\N	2026-11-25 10:31:16.444
11	11	2026-11-30 00:00:00	2026-11-27 10:09:36.274	DELIVERED	Booking notes: Discount: ₹1400	2026-11-20 08:38:58.286
22	22	2026-11-27 00:00:00	2026-11-27 12:39:07.191	DELIVERED	\N	2026-11-27 12:38:43.743
17	17	2026-11-26 00:00:00	2026-11-28 03:42:02.482	DELIVERED	\N	2026-11-24 07:48:10.025
24	24	2026-11-28 00:00:00	2026-11-29 05:23:13.439	DELIVERED	\N	2026-11-28 11:01:47.476
25	25	2027-02-28 00:00:00	\N	SCHEDULED	\N	2026-11-29 10:53:26.315
26	26	2026-11-30 00:00:00	2026-11-30 00:00:00	DELIVERED	\N	2026-11-30 06:20:05.108
23	23	2026-12-11 00:00:00	\N	SCHEDULED	\N	2026-11-28 10:40:53.668
29	29	2026-12-01 00:00:00	\N	SCHEDULED	\N	2026-12-01 05:51:32.95
30	30	2026-12-02 00:00:00	\N	SCHEDULED	\N	2026-12-01 14:06:46.777
18	18	2026-11-29 00:00:00	2026-12-02 06:33:16.297	DELIVERED	\N	2026-11-24 07:52:08.11
16	16	2026-11-28 00:00:00	2026-12-02 06:54:29.674	DELIVERED	\N	2026-11-22 10:04:00.269
9	9	2026-11-30 00:00:00	\N	SCHEDULED	\N	2026-11-20 08:15:46.573
28	28	2026-12-01 00:00:00	\N	SCHEDULED	\N	2026-11-30 11:03:10.657
\.


--
-- Data for Name: finance_provider_contacts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.finance_provider_contacts (id, finance_provider_id, name, phone, is_active, created_at) FROM stdin;
1	1	Vijay singh ji	9057382887	t	2026-11-27 13:14:35.443
\.


--
-- Data for Name: finance_providers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.finance_providers (id, name, is_active, created_at) FROM stdin;
1	BAJAJ FANCE	t	2026-11-05 06:05:33.333
\.


--
-- Data for Name: finance_records; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.finance_records (id, bill_id, finance_provider_id, emi_amount, months, created_at, invoice_number, customer_name, customer_phone, customer_address, product_name, hsn_sac, quantity, product_price, downpayment, net_amount_received, finance_date, updated_at, serial_number) FROM stdin;
1	\N	1	0.000000000000000000000000000000	\N	2026-11-26 03:45:35.389	1	Kavita Devi	8619014465	MRNAR	LOCAL FURNITURE SEATER	\N	1	8500.000000000000000000000000000000	1300.000000000000000000000000000000	7279.000000000000000000000000000000	2026-11-25 00:00:00	2026-11-26 12:16:37.708	\N
2	\N	1	0.000000000000000000000000000000	\N	2026-11-26 12:16:21.16	FIN-2026-0002	Dilip Vyas	870890943	\N	REF 3STAR	\N	1	19000.000000000000000000000000000000	0.000000000000000000000000000000	17159.000000000000000000000000000000	2026-11-25 00:00:00	2026-11-26 12:16:52.376	\N
3	\N	1	0.000000000000000000000000000000	\N	2026-11-26 12:19:07.286	FIN-2026-0003	Har Lal Meghval	9950164002	MOHJI KA KHEDA	LOCAL FURNITURE 1 SEATER	\N	1	45000.000000000000000000000000000000	0.000000000000000000000000000000	42853.000000000000000000000000000000	2026-11-26 00:00:00	2026-11-26 12:19:07.286	\N
4	\N	1	0.000000000000000000000000000000	\N	2026-11-26 12:20:16.875	FIN-2026-0004	Har Lal Megval	9950164002	MOHJI KA KHEDA	LOCAL FURNITURE	\N	1	45000.000000000000000000000000000000	5400.000000000000000000000000000000	42853.000000000000000000000000000000	2026-11-25 00:00:00	2026-11-26 12:21:09.511	\N
5	\N	1	0.000000000000000000000000000000	\N	2026-11-27 10:41:31.624	2351	Anita Kumawat	6377149029	W/O PRAKASH JI KUMAWATO KA,MOHALLA BADGAON BARGAON,BARGAON UDAIPUR RAJASTHAN,Badgaon,313603,UDAIPUR,RAJASTHAN	LSF-SEWING MACHINE - LSF Sewing machine	\N	1	26000.000000000000000000000000000000	3150.000000000000000000000000000000	22857.000000000000000000000000000000	2026-11-27 00:00:00	2026-11-27 13:17:20.691	\N
6	\N	1	0.000000000000000000000000000000	\N	2026-11-28 12:18:29.733	2302	Bharat Singh Rawat	9928998946	S/O LAL SINGH TH,VALLABHNAGAR KHERODA BAHEDA,BHAGGAR BHAGGAR UDAIPUR RAJASTHAN,Kheroda th vallabhnagar,313602,UDAIPUR,RAJASTHAN	LOCAL-FM - LOCAL FLOUR MILL	\N	1	12500.000000000000000000000000000000	2500.000000000000000000000000000000	10047.000000000000000000000000000000	2026-11-28 00:00:00	2026-11-28 12:18:29.733	\N
7	\N	1	0.000000000000000000000000000000	\N	2026-11-29 11:21:42.718	2304	Kalu Singh Shaktawat	7976267691	S/O MADHU SINGH SHAKTAWAT TEH,DUNGLA IDRA GAON KISHOR JI KA,KHEDA IDRA IDRA CHITTORGARH RAJASTHAN,Idra teh- dungla,gaon- kishor ji ka kheda,CHITTORGARH,RAJASTHAN,312024	SAMSUN-REF - RR19H2YC1CU/NL	\N	1	16500.000000000000000000000000000000	7300.000000000000000000000000000000	9345.000000000000000000000000000000	2026-11-29 00:00:00	2026-11-29 11:21:42.718	0APD4ZAL606242
8	\N	1	0.000000000000000000000000000000	\N	2026-11-29 11:25:26.882	2305	Kalu Singh Shaktawat	7976267691	S/O MADHU SINGH SHAKTAWAT TEH,DUNGLA IDRA GAON KISHOR JI KA,KHEDA IDRA IDRA CHITTORGARH RAJASTHAN,Idra teh- dungla,gaon- kishor ji ka kheda,CHITTORGARH,RAJASTHAN,312024	ITEL LED - itel TV 32 AOSP	\N	1	11500.000000000000000000000000000000	1850.000000000000000000000000000000	9678.000000000000000000000000000000	2026-11-29 00:00:00	2026-11-29 11:25:26.882	\N
9	\N	1	0.000000000000000000000000000000	\N	2026-11-30 12:15:18.282	2352	Raju Devi Menaria	9588249141	W/O RAMESH CHANDRA MOKSH,MARG MENAR MENAR MENAR,UDAIPUR RAJASTHAN,Menar moksh marg,313602,UDAIPUR,RAJASTHAN Mobile Number: 9588249141	SAMSUN-WM - WA40F08D1CTL	\N	1	30000.000000000000000000000000000000	8100.000000000000000000000000000000	21947.000000000000000000000000000000	2026-11-30 00:00:00	2026-11-30 12:15:18.282	060D5PBLA11175
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.password_reset_tokens (id, user_id, token, expires_at, created_at) FROM stdin;
\.


--
-- Data for Name: product_units; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_units (id, product_id, imei_number, status, cost_price, added_at, sold_at) FROM stdin;
3	133	2	in_stock	1700.000000000000000000000000000000	2026-11-27 14:33:37.905	\N
1	133	1	sold	1700.000000000000000000000000000000	2026-11-27 13:58:34.178	2026-11-27 14:34:57.15
6	136	BUSH11	sold	8400.000000000000000000000000000000	2026-11-28 07:00:59.97	2026-11-28 07:03:44.397
7	136	55	in_stock	8400.000000000000000000000000000000	2026-11-28 08:22:39.308	\N
8	141	SAM3	sold	15770.250000000000000000000000000000	2026-11-29 11:11:07.697	2026-11-29 11:14:35.487
9	141	SAM566	in_stock	15770.250000000000000000000000000000	2026-11-29 12:27:07.115	\N
10	141	SA555	in_stock	15770.250000000000000000000000000000	2026-11-29 12:31:15.106	\N
11	140	12	in_stock	19000.000000000000000000000000000000	2026-11-29 14:00:36.69	\N
12	156	J7777	in_stock	12500.000000000000000000000000000000	2026-11-30 06:22:56.851	\N
13	144	84774777	sold	17100.000000000000000000000000000000	2026-11-30 06:53:27.037	2026-11-30 00:00:00
14	156	847774	sold	12500.000000000000000000000000000000	2026-11-30 06:53:28.191	2026-11-30 00:00:00
15	144	JGY77	in_stock	17100.000000000000000000000000000000	2026-11-30 06:54:48.135	\N
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.products (id, category_id, name, barcode, brand, product_type, cost_price, selling_price, quantity_in_stock, low_stock_threshold, image_url, is_active, created_at, updated_at, department, warranty_months) FROM stdin;
25	11	3 DOOR NORMAL POWODER C	\N	R	quantity	15000.000000000000000000000000000000	19000.000000000000000000000000000000	2	2	\N	t	2026-11-05 05:24:00.89	2026-11-05 05:24:01.331	FURNITURE	12
24	11	3 DOOR HADROLIC HEAVY DICO	\N	R	quantity	15000.000000000000000000000000000000	20500.000000000000000000000000000000	1	2	\N	t	2026-11-05 05:21:54.687	2026-11-20 08:15:42.81	FURNITURE	12
8	2	BED SINGLE 6/4 REGULAR	\N	LAXMI	quantity	7000.000000000000000000000000000000	10500.000000000000000000000000000000	0	2	\N	t	2026-11-05 04:49:09.492	2026-11-28 11:01:46.319	FURNITURE	12
50	29	D FREZ 456 LITER CELFORET	\N	CELLRORET	quantity	25000.000000000000000000000000000000	26000.000000000000000000000000000000	0	2	\N	t	2026-11-06 08:10:25.207	2026-11-06 08:15:58.901	FURNITURE	12
26	13	SOFA SET CONER HEDREST HEAVY	\N	LAXMI	quantity	26500.000000000000000000000000000000	39000.000000000000000000000000000000	3	2	\N	t	2026-11-05 05:26:48.66	2026-11-05 05:26:49.115	FURNITURE	12
44	21	LUXURY LIFE 4'' PLATINUM 70/75	\N	ANKIT	quantity	5250.000000000000000000000000000000	9900.000000000000000000000000000000	3	2	\N	t	2026-11-05 09:42:11.333	2026-12-02 04:35:08.417	FURNITURE	12
27	13	SOFA SET CONER REGULAR	\N	LAXMI	quantity	17000.000000000000000000000000000000	24500.000000000000000000000000000000	0	2	\N	t	2026-11-05 05:29:05.984	2026-11-30 07:39:49.603	FURNITURE	12
5	5	BED 5/6 HAVY M	\N	LAXMI	quantity	15500.000000000000000000000000000000	21500.000000000000000000000000000000	0	2	\N	t	2026-11-05 04:45:56.469	2026-12-02 08:27:52.677	FURNITURE	12
55	25	NVY 32'' SMART FHD	\N	NVY	quantity	8300.000000000000000000000000000000	11800.000000000000000000000000000000	0	2	\N	t	2026-11-10 09:48:00.719	2026-11-10 12:14:01.866	FURNITURE	12
37	17	T TABLE SAGWAN 4/2 GLASS	\N	LAXMI	quantity	4800.000000000000000000000000000000	6800.000000000000000000000000000000	9	2	\N	t	2026-11-05 05:56:37.41	2026-12-02 08:34:03.797	FURNITURE	12
11	5	BED SAGWAN 6/6 HEAVY	\N	PANCHA MUCHI	quantity	22000.000000000000000000000000000000	29000.000000000000000000000000000000	2	2	\N	t	2026-11-05 04:53:58.966	2026-11-05 04:53:59.403	FURNITURE	12
12	7	DIWAN 3/6 	\N	MODII	quantity	5000.000000000000000000000000000000	6500.000000000000000000000000000000	1	2	\N	t	2026-11-05 04:55:28.075	2026-11-05 04:55:28.52	FURNITURE	12
33	14	SOFA SET CLASSIC 	\N	LAXMI	quantity	12000.000000000000000000000000000000	16800.000000000000000000000000000000	1	2	\N	t	2026-11-05 05:42:08.136	2026-11-25 11:35:39.11	FURNITURE	12
52	31	RICHLOOK GAS CHULA 3 BUNNER 	\N		quantity	6000.000000000000000000000000000000	8500.000000000000000000000000000000	1	2	\N	t	2026-11-06 09:54:08.247	2026-11-06 09:54:08.698	FURNITURE	12
9	5	BED SINGLE HEAVY M	\N	MODII	quantity	9800.000000000000000000000000000000	13800.000000000000000000000000000000	12	2	\N	t	2026-11-05 04:50:57.047	2026-12-01 07:12:50.304	FURNITURE	12
29	13	SOFA SET CONER  CLASSIC	\N	LAXMI	quantity	23000.000000000000000000000000000000	29000.000000000000000000000000000000	2	2	\N	t	2026-11-05 05:32:07.164	2026-11-30 07:37:04.678	FURNITURE	12
19	11	4 DOOR ALMARI 	\N	R	quantity	28500.000000000000000000000000000000	26000.000000000000000000000000000000	1	1	\N	t	2026-11-05 05:15:43.888	2026-11-05 05:15:44.321	FURNITURE	12
20	11	3 DOOR DRESSING POWODER HEAVY	\N	R	quantity	16500.000000000000000000000000000000	23000.000000000000000000000000000000	2	2	\N	t	2026-11-05 05:17:39.418	2026-11-05 05:17:39.855	FURNITURE	12
47	27	DAYANIG TABLE 6 SITER  GLASS	\N	LAXMI	quantity	22500.000000000000000000000000000000	26000.000000000000000000000000000000	3	2	\N	t	2026-11-06 03:37:28.949	2026-11-06 03:37:29.398	FURNITURE	12
22	11	6 DOOR POWODER CODED	\N	R	quantity	16500.000000000000000000000000000000	22500.000000000000000000000000000000	2	2	\N	t	2026-11-05 05:19:15.07	2026-11-05 05:19:15.502	FURNITURE	12
45	25	NVY 43'' FHD SMART	\N	NVY	quantity	13800.000000000000000000000000000000	16800.000000000000000000000000000000	0	2	\N	t	2026-11-05 11:58:43.76	2026-12-02 12:44:06.656	FURNITURE	12
21	11	3 DOOR SIDE DRESSING POWODER	\N	R	quantity	16500.000000000000000000000000000000	23800.000000000000000000000000000000	0	2	\N	t	2026-11-05 05:18:25.206	2026-11-20 08:26:17.406	FURNITURE	12
28	13	SOFA SET CONER LUNCHER	\N	R	quantity	26000.000000000000000000000000000000	39000.000000000000000000000000000000	1	1	\N	t	2026-11-05 05:30:35.232	2026-11-05 05:30:35.68	FURNITURE	12
46	25	ITEL TV FHD 32'' A32AQHX	\N	ITEL	quantity	9200.000000000000000000000000000000	11500.000000000000000000000000000000	2	2	\N	t	2026-11-06 03:32:10.285	2026-12-01 09:02:11.02	FURNITURE	12
15	10	ALMARI DEEP 22'' J M SINGLE	\N	G	quantity	9800.000000000000000000000000000000	14800.000000000000000000000000000000	8	2	\N	t	2026-11-05 05:04:02.355	2026-12-02 09:31:38.731	FURNITURE	12
31	14	SOFA WODEN 	\N	LAXMI	quantity	9000.000000000000000000000000000000	15000.000000000000000000000000000000	1	2	\N	t	2026-11-05 05:34:31.941	2026-11-05 05:34:32.402	FURNITURE	12
54	21	SLEEPWALL TARNG 6/6 MATTRESS	\N	SLEEPWALL	quantity	7350.000000000000000000000000000000	9900.000000000000000000000000000000	0	2	\N	t	2026-11-08 09:33:22.288	2026-11-21 05:52:38.913	FURNITURE	12
1	2	BED 6/6 REGULAR 	\N	NO	quantity	12000.000000000000000000000000000000	16800.000000000000000000000000000000	10	2	\N	t	2026-11-05 03:42:46.027	2026-12-02 04:32:55.3	FURNITURE	12
23	11	3 DOOR POWODER C	\N	R	quantity	14000.000000000000000000000000000000	19000.000000000000000000000000000000	2	2	\N	t	2026-11-05 05:20:45.843	2026-11-26 07:15:06.155	FURNITURE	12
42	21	MATTRESS REFRESH SHUBH 2.0	\N	REFRESH	quantity	6726.000000000000000000000000000000	9900.000000000000000000000000000000	1	2	\N	t	2026-11-05 06:43:29.945	2026-12-01 11:37:07.507	FURNITURE	12
36	17	T TABLE SAGWAN SAN MAIKA 4/2	\N	LAXMI	quantity	4500.000000000000000000000000000000	6800.000000000000000000000000000000	6	2	\N	t	2026-11-05 05:55:36.52	2026-11-05 05:55:36.965	FURNITURE	12
18	9	ALMARI JM SINGLE 	\N	G	quantity	8900.000000000000000000000000000000	12800.000000000000000000000000000000	-2	2	\N	t	2026-11-05 05:13:09.143	2026-12-02 09:31:40.289	FURNITURE	12
38	17	T TABLE 3/2 SAGWAN GLASS	\N	LAXMI	quantity	3500.000000000000000000000000000000	5500.000000000000000000000000000000	1	2	\N	t	2026-11-05 05:57:26.731	2026-11-05 05:57:27.166	FURNITURE	12
39	19	MANDIR BROWN BLACK 4F	\N	LAXMI	quantity	7000.000000000000000000000000000000	10000.000000000000000000000000000000	2	2	\N	t	2026-11-05 05:59:13.139	2026-11-05 05:59:13.603	FURNITURE	12
43	23	MAHARAJA WHITELINE 5L	\N	MAHARAJA 	quantity	3000.000000000000000000000000000000	3700.000000000000000000000000000000	0	2	\N	t	2026-11-05 08:23:29.107	2026-11-05 08:25:52.917	FURNITURE	12
40	19	MANDIR FREAM WALA HEAVY 	\N	LAXMI	quantity	13000.000000000000000000000000000000	18000.000000000000000000000000000000	0	2	\N	t	2026-11-05 06:01:12.006	2026-11-05 06:05:00.314	FURNITURE	12
41	19	MANDIR 4.5F 	\N	LAXMI	quantity	8500.000000000000000000000000000000	13000.000000000000000000000000000000	2	2	\N	t	2026-11-05 06:20:02.591	2026-11-05 06:20:03.054	FURNITURE	12
3	4	AATA CHAKKI 1HP 5KG	\N	SPHERHOTS	quantity	10200.000000000000000000000000000000	14800.000000000000000000000000000000	0	2	\N	t	2026-11-05 04:30:16.983	2026-11-16 07:25:22.109	FURNITURE	12
48	25	FOXSKY TV 43'' TV FHD	\N	FOXSKY	quantity	13200.000000000000000000000000000000	16800.000000000000000000000000000000	1	2	\N	t	2026-11-06 03:40:43.093	2026-11-06 03:40:43.523	FURNITURE	12
10	5	BED 6/6 BODER 	\N	LAXMI	quantity	13500.000000000000000000000000000000	18800.000000000000000000000000000000	0	2	\N	t	2026-11-05 04:52:59.832	2026-11-25 07:53:33.669	FURNITURE	12
30	14	SOFA SETH NORMAL 	\N	R	quantity	7500.000000000000000000000000000000	11000.000000000000000000000000000000	9	2	\N	t	2026-11-05 05:33:39.526	2026-12-02 10:03:43.441	FURNITURE	12
14	9	ALMARI ITALIN 	\N	G	quantity	11900.000000000000000000000000000000	16800.000000000000000000000000000000	2	2	\N	t	2026-11-05 05:01:29.015	2026-11-26 05:16:29.523	FURNITURE	12
4	5	BED 70/75 HEAVY M	\N	LAXMI	quantity	16500.000000000000000000000000000000	22500.000000000000000000000000000000	9	2	\N	t	2026-11-05 04:45:05.046	2026-12-02 08:27:55.643	FURNITURE	12
32	14	SOFA SET REGULAR	\N	LAXMI	quantity	10000.000000000000000000000000000000	14800.000000000000000000000000000000	0	2	\N	t	2026-11-05 05:35:45.972	2026-11-20 08:38:56.51	FURNITURE	12
7	5	BED 6/6 FARHA 8.5F 	\N	ANKIT	quantity	22000.000000000000000000000000000000	29000.000000000000000000000000000000	5	2	\N	t	2026-11-05 04:47:53.393	2026-11-28 04:39:42.737	FURNITURE	12
6	5	BED 6/6 DICO 	\N	ANKIT	quantity	15500.000000000000000000000000000000	22000.000000000000000000000000000000	2	2	\N	t	2026-11-05 04:47:01.07	2026-11-28 04:39:43.633	FURNITURE	12
53	31	RICHLOOK GAS CHULA 3 BUNNER 	\N		quantity	6000.000000000000000000000000000000	8500.000000000000000000000000000000	0	2	\N	t	2026-11-06 09:54:38.01	2026-11-06 10:00:13.698	FURNITURE	12
17	9	ALMARI SM 2 DOOR 	\N	G	quantity	10000.000000000000000000000000000000	13800.000000000000000000000000000000	2	2	\N	t	2026-11-05 05:10:30.43	2026-11-26 05:16:31.346	FURNITURE	12
34	16	T TABLE 4/2	\N	LAXMI	quantity	1400.000000000000000000000000000000	2200.000000000000000000000000000000	7	2	\N	t	2026-11-05 05:53:24.812	2026-11-25 07:53:35.943	FURNITURE	12
13	9	ALMARI ODUMBO 	\N	LAXMI	quantity	11300.000000000000000000000000000000	14500.000000000000000000000000000000	3	2	\N	t	2026-11-05 04:58:26.639	2026-11-30 07:34:01.133	FURNITURE	12
49	25	FOXSKY 32'' TV FHD	\N	FOXSKY	quantity	8200.000000000000000000000000000000	11500.000000000000000000000000000000	0	2	\N	t	2026-11-06 03:41:32.873	2026-11-30 07:34:01.355	FURNITURE	12
35	16	T TABLE 3/2	\N	LAXMI	quantity	1250.000000000000000000000000000000	1800.000000000000000000000000000000	13	2	\N	t	2026-11-05 05:54:20.9	2026-11-28 10:40:48.637	FURNITURE	12
62	9	ALMARI 18/35	\N	G	quantity	6900.000000000000000000000000000000	9500.000000000000000000000000000000	1	2	\N	t	2026-11-17 10:51:17.711	2026-12-01 05:51:32.037	FURNITURE	12
57	13	sofa set coner primum 	\N	sa	quantity	28000.000000000000000000000000000000	40500.000000000000000000000000000000	0	2	\N	t	2026-11-10 11:55:24.956	2026-11-10 11:56:54.944	FURNITURE	12
94	31	RICHLOOK 3 BUNNER ROSE GOLD 	\N	RICH	quantity	5500.000000000000000000000000000000	7950.000000000000000000000000000000	2	2	\N	t	2026-11-19 12:29:54.913	2026-11-30 07:34:02.689	FURNITURE	12
75	21	KURLON DUOREST ESSETIAL 70/78	\N	KURLON	quantity	15929.000000000000000000000000000000	22756.000000000000000000000000000000	1	2	\N	t	2026-11-19 11:30:31.176	2026-11-19 11:30:31.629	FURNITURE	12
76	21	KURLON FOMBED ORTHO 70/75 5 	\N	KURLON	quantity	17485.000000000000000000000000000000	24979.000000000000000000000000000000	1	2	\N	t	2026-11-19 11:32:48.621	2026-11-19 11:32:49.047	FURNITURE	12
58	21	LUXURY LIFE EURO TOP 6'' 70/75	\N	LUXURY	quantity	5800.000000000000000000000000000000	8800.000000000000000000000000000000	0	2	\N	t	2026-11-10 12:06:03.039	2026-11-10 12:14:01.418	FURNITURE	12
74	21	KURLON DUOREST ESSENTIAL 70/75 	\N	KURLON	quantity	16899.000000000000000000000000000000	21883.000000000000000000000000000000	2	2	\N	t	2026-11-19 11:28:31.312	2026-11-21 05:50:13.469	FURNITURE	12
77	21	KURLON DIAMOND 70/72 6	\N	KURLON	quantity	14340.000000000000000000000000000000	20487.000000000000000000000000000000	1	2	\N	t	2026-11-19 11:34:34.736	2026-11-19 11:34:35.203	FURNITURE	12
78	21	KURLON TEENSY ORTHO 75/70 6	\N	KURLON	quantity	10498.000000000000000000000000000000	14998.000000000000000000000000000000	1	2	\N	t	2026-11-19 11:37:37.163	2026-11-19 11:37:37.618	FURNITURE	12
86	21	HAPPY LIFE ZIVA 72/70 SOFT 4''	\N	HAPPY	quantity	4500.000000000000000000000000000000	9000.000000000000000000000000000000	1	2	\N	t	2026-11-19 12:06:15.328	2026-11-30 11:03:09.801	FURNITURE	12
66	21	KURLON DUOREST ESSENTIAL 70/72 	\N	KURLON	quantity	16985.000000000000000000000000000000	23709.000000000000000000000000000000	4	2	\N	t	2026-11-19 08:43:35.446	2026-11-24 07:52:07.436	FURNITURE	12
67	21	KURLON FOMBED ORTHO 70/72 5'' MATT	\N	KURLON	quantity	16786.000000000000000000000000000000	23981.000000000000000000000000000000	2	2	\N	t	2026-11-19 08:46:23.583	2026-11-19 08:46:24.051	FURNITURE	12
61	37	HAEIR REF 1 STAR 180L	\N	HAEIR	quantity	12500.000000000000000000000000000000	15000.000000000000000000000000000000	-1	2	\N	t	2026-11-10 12:10:15.697	2026-12-01 14:06:44.326	FURNITURE	12
68	21	KURLON FOMBED ORTHO 70/72 4'' MATT	\N	KURLON	quantity	13410.000000000000000000000000000000	19158.000000000000000000000000000000	2	2	\N	t	2026-11-19 09:54:45.394	2026-11-19 09:54:45.862	FURNITURE	12
79	21	KURLON TEENSY ESSENTIAL 72/70 4	\N	KURLON	quantity	7638.000000000000000000000000000000	10912.000000000000000000000000000000	1	2	\N	t	2026-11-19 11:39:26.961	2026-11-19 11:39:27.417	FURNITURE	12
80	21	REFRESH SAHARA EUROTOP 70/72 6	\N	REFRESH	quantity	12800.000000000000000000000000000000	16078.000000000000000000000000000000	2	2	\N	t	2026-11-19 11:40:56.323	2026-11-19 11:40:56.78	FURNITURE	12
82	21	LUXURY LIFE 70/72 PLATINUM	\N	LUXURY	quantity	320.000000000000000000000000000000	10000.000000000000000000000000000000	33	2	\N	t	2026-11-19 11:46:19	2026-12-02 04:46:54.082	FURNITURE	12
56	21	HAPPY LIFE MATTRESS REGULAR	\N	HAPPY LIFE	quantity	2820.000000000000000000000000000000	6500.000000000000000000000000000000	3	2	\N	t	2026-11-10 09:54:29.344	2026-11-30 04:46:54.113	FURNITURE	12
95	1	BED 8F 70/72 FARH	\N	\N	quantity	18500.000000000000000000000000000000	23125.000000000000000000000000000000	1	5	\N	t	2026-11-19 14:51:58.246	2026-11-27 04:31:46.241	FURNITURE	\N
88	21	KURLON TEENSY ESSENTIAL 47/72 4''	\N	KURLON	quantity	5093.000000000000000000000000000000	7277.000000000000000000000000000000	1	2	\N	t	2026-11-19 12:18:22.964	2026-11-19 12:18:23.42	FURNITURE	12
60	35	CHAIR SENRISE 8004	\N	SENRISE	quantity	430.000000000000000000000000000000	600.000000000000000000000000000000	20	2	\N	t	2026-11-10 12:09:02.612	2026-11-24 09:40:25.168	FURNITURE	12
81	21	LUXURY LIFE CLASSIC 70/66	\N	LUXURY	quantity	7000.000000000000000000000000000000	14500.000000000000000000000000000000	1	2	\N	t	2026-11-19 11:43:51.478	2026-11-19 11:43:51.932	FURNITURE	12
2	4	AATA CHAKKI 1.5HP 7KG	\N	SPHERHOTS	quantity	12200.000000000000000000000000000000	16800.000000000000000000000000000000	1	2	\N	t	2026-11-05 04:25:51.541	2026-11-25 05:54:36.936	FURNITURE	12
63	2	BED PELAN 6/4	\N	M	quantity	6000.000000000000000000000000000000	9000.000000000000000000000000000000	0	2	\N	t	2026-11-17 11:36:37.084	2026-11-28 08:24:14.949	FURNITURE	12
84	21	LUXURY LIFE OXFORD 70/72 6	\N	LUXURY 	quantity	5600.000000000000000000000000000000	11300.000000000000000000000000000000	1	2	\N	t	2026-11-19 12:00:26.733	2026-11-19 12:00:27.175	FURNITURE	12
69	35	CHAIR SENRISE 4444	\N	SENRISE	quantity	550.000000000000000000000000000000	600.000000000000000000000000000000	-6	2	\N	t	2026-11-19 09:58:33.08	2026-11-22 09:45:30.914	FURNITURE	12
97	3	CROMPTON FUN STARDRFT OPL WHT	\N	\N	quantity	1410.000000000000000000000000000000	1762.500000000000000000000000000000	3	5	\N	t	2026-11-20 05:17:41.386	2026-11-28 10:40:49.511	FURNITURE	\N
71	33	AROKING COOLER JET DLX	\N	AROKING	quantity	7150.000000000000000000000000000000	10800.000000000000000000000000000000	0	2	\N	t	2026-11-19 10:15:40.461	2026-11-22 11:01:53.731	FURNITURE	12
89	42	KURLON DUOREST ESSENTIAL 47/72 6	\N	KURLON	quantity	8410.000000000000000000000000000000	12015.000000000000000000000000000000	1	2	\N	t	2026-11-19 12:19:47.808	2026-11-19 12:19:48.274	FURNITURE	12
73	41	WA40F08D1CTL	\N	SUMSUNG	quantity	20575.000000000000000000000000000000	30000.000000000000000000000000000000	0	2	\N	t	2026-11-19 10:24:26.136	2026-11-27 08:24:53.739	ELECTRONICS	12
91	31	RICHLOOK 3 BUNNER GAS SUPERSTEEL 	\N	RICH	quantity	6800.000000000000000000000000000000	12000.000000000000000000000000000000	2	2	\N	t	2026-11-19 12:24:56.559	2026-11-19 12:24:56.988	FURNITURE	12
92	31	RICHLOOK 3 BUNNER UP DOWN GAS	\N	RICH	quantity	3400.000000000000000000000000000000	5100.000000000000000000000000000000	5	2	\N	t	2026-11-19 12:26:21.722	2026-11-19 12:26:22.169	FURNITURE	12
93	44	RICHLOOK 4 BUNNER UP DOWN	\N	RICH	quantity	3800.000000000000000000000000000000	6100.000000000000000000000000000000	2	2	\N	t	2026-11-19 12:28:33.039	2026-11-19 12:28:33.487	FURNITURE	12
65	39	PILLOW BR	\N		quantity	60.000000000000000000000000000000	100.000000000000000000000000000000	-24	2	\N	t	2026-11-17 11:39:40.053	2026-12-01 14:06:45.216	FURNITURE	12
87	21	HAPPY LIFE ZIVA EP 70/72	\N	LUXURY	quantity	2060.000000000000000000000000000000	3500.000000000000000000000000000000	0	2	\N	t	2026-11-19 12:09:01.294	2026-11-30 04:46:54.987	FURNITURE	12
51	21	LUXURY LIFE 6'' CLASSIC 70/75 6	\N	ANKIT	quantity	7850.000000000000000000000000000000	13500.000000000000000000000000000000	-1	2	\N	t	2026-11-06 09:37:34.888	2026-12-02 04:35:06.637	FURNITURE	12
96	22	CROMPTON FUN STARDRFT 1200IM46CS BRN 1N	\N	\N	quantity	1400.000000000000000000000000000000	1750.000000000000000000000000000000	8	5	\N	t	2026-11-20 05:17:40.926	2026-11-20 05:17:45.889	FURNITURE	\N
90	43	RICHLOOK GAS VS2 GOLD EDITION 2 BUNNER	\N	RICH	quantity	2200.000000000000000000000000000000	3550.000000000000000000000000000000	2	2	\N	t	2026-11-19 12:23:27.394	2026-11-29 05:55:47.431	FURNITURE	12
85	21	LUXURY LIFE OXFORD 70/72 6	\N	LUXURY 	quantity	5600.000000000000000000000000000000	11300.000000000000000000000000000000	0	2	\N	t	2026-11-19 12:01:06.688	2026-11-22 05:54:15.43	FURNITURE	12
72	21	LUXURY LIFE 6/5 CLASSIC	\N	LUXURY LIFE	quantity	6250.000000000000000000000000000000	9800.000000000000000000000000000000	2	2	\N	t	2026-11-19 10:17:07.125	2026-11-22 04:12:31.104	FURNITURE	12
64	21	MATTRESS 6/4 EP	\N	HAPPY	quantity	1370.000000000000000000000000000000	3500.000000000000000000000000000000	1	2	\N	t	2026-11-17 11:37:59.758	2026-11-30 04:46:56.736	FURNITURE	12
70	39	PILLOW BIG SIZE	\N		quantity	400.000000000000000000000000000000	500.000000000000000000000000000000	-2	2	\N	t	2026-11-19 09:59:50.993	2026-11-20 08:26:17.849	FURNITURE	12
59	33	AROKING TRBO 84 	\N	AROKING 	quantity	5446.000000000000000000000000000000	7800.000000000000000000000000000000	0	2	\N	t	2026-11-10 12:07:56.486	2026-11-30 07:34:01.578	FURNITURE	12
83	21	LUXURY LIFE CLASSIC 70/72 6	\N	LUXURY	quantity	7500.000000000000000000000000000000	15000.000000000000000000000000000000	4	2	\N	t	2026-11-19 11:49:17.024	2026-12-02 04:35:07.528	FURNITURE	12
16	10	ALMARI 2 DOOR S M 22'' DEEP 	\N	G	quantity	10900.000000000000000000000000000000	16800.000000000000000000000000000000	12	2	\N	t	2026-11-05 05:06:09.373	2026-11-29 11:58:02.375	FURNITURE	12
99	3	CROMPTON MONTAN GILD BGE  1200MI46CYB	\N	\N	quantity	1989.990000000000000000000000000000	2487.487500000000000000000000000000	4	5	\N	t	2026-11-20 05:17:42.286	2026-11-20 05:17:48.595	FURNITURE	\N
100	3	CROMPTON FUN EN ELEVATE 48 MT BLK RM	\N	\N	quantity	2449.990000000000000000000000000000	3062.487500000000000000000000000000	4	5	\N	t	2026-11-20 05:17:42.736	2026-11-20 05:17:49.493	FURNITURE	\N
103	3	CROMPTON ACENZA PRO ROUND BODY 15LITER	\N	\N	quantity	5700.000000000000000000000000000000	7125.000000000000000000000000000000	2	5	\N	t	2026-11-20 05:17:44.086	2026-11-20 05:17:52.189	FURNITURE	\N
105	3	ORPAT KITCHEN DYNA PLUS 900WATT	\N	\N	quantity	4399.920000000000000000000000000000	5499.900000000000000000000000000000	2	5	\N	t	2026-11-20 05:17:44.985	2026-11-20 05:17:53.986	FURNITURE	\N
124	21	REFRESH SAHRA 70/60 6''	\N	REFRESS	quantity	11100.000000000000000000000000000000	16000.000000000000000000000000000000	0	2	\N	t	2026-11-22 10:01:53.431	2026-12-02 05:57:05.757	FURNITURE	12
144	53	RR20H2712HV/NL REF SAMSUNG 	\N	SAMSUNG	quantity	17100.000000000000000000000000000000	21000.000000000000000000000000000000	0	2	\N	t	2026-11-29 13:50:34.297	2026-11-30 07:32:54.575	ELECTRONICS	12
143	53	RR20H2712HN/NL REF SAMSUNG	\N	SAMSUNG	quantity	17100.000000000000000000000000000000	21000.000000000000000000000000000000	2	2	\N	t	2026-11-29 12:33:09.595	2026-11-29 12:33:10.045	ELECTRONICS	12
102	3	CROMPTON 15 LITER AMICAPLUS VER MTG	\N	\N	quantity	6599.990000000000000000000000000000	8249.987499999999000000000000000000	0	5	\N	t	2026-11-20 05:17:43.636	2026-12-01 09:05:26.045	FURNITURE	\N
121	50	UA43U8400HULXL SAMSUNG TV 43'' 4K ULTRAHD	\N	SAMSUNG 	quantity	33700.000000000000000000000000000000	38999.000000000000000000000000000000	0	2	\N	t	2026-11-22 06:44:14.706	2026-11-22 06:46:06.836	ELECTRONICS	12
101	3	CROMPTON 10LITER AMICAPLUS VER MTG,8	\N	\N	quantity	5900.000000000000000000000000000000	7375.000000000000000000000000000000	0	5	\N	t	2026-11-20 05:17:43.187	2026-11-25 05:10:21.688	FURNITURE	\N
122	21	JAJOT WASHING MAHINE 7.5KG   SEMI 	\N	JAJOT	quantity	8700.000000000000000000000000000000	11500.000000000000000000000000000000	0	2	\N	t	2026-11-22 08:55:50.112	2026-11-22 09:00:27.792	FURNITURE	12
120	39	KURLON PILLOW 	\N	KURLON	quantity	300.000000000000000000000000000000	600.000000000000000000000000000000	19	2	\N	t	2026-11-22 05:58:08.538	2026-11-30 09:49:06.495	FURNITURE	12
123	52	MAHARAJ PRESS 	\N		quantity	400.000000000000000000000000000000	800.000000000000000000000000000000	0	2	\N	t	2026-11-22 09:36:08.782	2026-11-22 09:45:30.019	FURNITURE	12
113	5	BED FARHA 8.5F 70/75 FORT DROWER 	\N		quantity	26500.000000000000000000000000000000	38000.000000000000000000000000000000	0	2	\N	t	2026-11-20 08:20:36.38	2026-11-20 08:26:16.519	FURNITURE	12
114	33	SIDHAM COOLER 150 LITER 	\N		quantity	8800.000000000000000000000000000000	12500.000000000000000000000000000000	2	2	\N	t	2026-11-20 08:55:28.306	2026-11-20 08:55:28.769	FURNITURE	12
115	33	SENRISE COOLER 100LITER 	\N		quantity	7800.000000000000000000000000000000	10500.000000000000000000000000000000	1	2	\N	t	2026-11-20 08:56:22.974	2026-11-20 08:56:23.432	FURNITURE	12
133	55	3 LTER GYEGER 	\N	Relaxi 	serialized	1700.000000000000000000000000000000	2500.000000000000000000000000000000	1	2	\N	t	2026-11-27 13:28:07.035	2026-11-27 14:34:57.383	ELECTRONICS	12
106	3	PILLOW REFRESH	\N	\N	quantity	250.000000000000000000000000000000	250.000000000000000000000000000000	-1	5	\N	t	2026-11-20 05:22:10.86	2026-12-02 05:57:07.555	FURNITURE	\N
130	53	SAMSUNG REF RR20H2723UZ/NL	\N	SAMSUNG 	quantity	17300.000000000000000000000000000000	21000.000000000000000000000000000000	0	2	\N	t	2026-11-25 06:54:06.127	2026-11-25 10:09:48.162	ELECTRONICS	12
110	5	BED FARHA 8.5 F 70/78	\N	ANKIT	quantity	23500.000000000000000000000000000000	30500.000000000000000000000000000000	1	2	\N	t	2026-11-20 08:02:03.128	2026-11-22 04:12:27.563	FURNITURE	12
118	20	LUXURY LIFE CLASSIC 4/6	\N	\N	quantity	5000.000000000000000000000000000000	6250.000000000000000000000000000000	4	5	\N	t	2026-11-22 04:12:26.004	2026-11-22 04:12:28.455	FURNITURE	\N
116	33	AROKING SAMSON 	\N	AROKING	quantity	5600.000000000000000000000000000000	8000.000000000000000000000000000000	1	2	\N	t	2026-11-20 08:58:28.288	2026-11-22 09:45:32.703	FURNITURE	12
111	21	LUXURY LIFE CLASSIC 70/78 8''	\N	LUXURY LIFE	quantity	8150.000000000000000000000000000000	16800.000000000000000000000000000000	1	2	\N	t	2026-11-20 08:04:23.151	2026-11-22 04:12:30.22	FURNITURE	12
109	21	LUXURY LIFE 78/60 8''	\N	LUXURY LIFE	quantity	8600.000000000000000000000000000000	16500.000000000000000000000000000000	2	2	\N	t	2026-11-20 07:41:48.427	2026-11-22 04:12:31.987	FURNITURE	12
119	20	LUXURY LIFE CLASSIC 70/84 6''	\N	\N	quantity	8750.000000000000000000000000000000	10937.500000000000000000000000000000	0	5	\N	t	2026-11-22 04:12:26.451	2026-11-22 05:03:20.923	FURNITURE	\N
125	41	WA70BG4441BYTL SAMSUNG WM 7KG TOP LOAD	\N	SAMUSUNG	quantity	18500.000000000000000000000000000000	23000.000000000000000000000000000000	0	2	\N	t	2026-11-22 11:01:16.708	2026-11-22 13:18:00.959	ELECTRONICS	12
134	21	LUXURY LIFE DESIRE 70/72 8''	\N		quantity	9500.000000000000000000000000000000	19000.000000000000000000000000000000	1	5	\N	t	2026-11-28 04:39:41.389	2026-11-28 11:15:35.158	FURNITURE	\N
126	34	SENRISE CHAIR 1151	\N	\N	quantity	590.000000000000000000000000000000	737.500000000000000000000000000000	8	5	\N	t	2026-11-24 09:19:31.127	2026-11-29 11:53:08.984	FURNITURE	\N
128	15	SENRISE T TABLE 6021	\N	\N	quantity	1450.000000000000000000000000000000	1812.500000000000000000000000000000	5	5	\N	t	2026-11-24 09:19:32.024	2026-11-24 09:19:35.597	FURNITURE	\N
129	5	BED 6F FARHA 6/6	\N		quantity	13000.000000000000000000000000000000	16250.000000000000000000000000000000	3	2	\N	t	2026-11-25 04:40:13.824	2026-11-27 04:31:47.109	FURNITURE	\N
131	40	VT220 P VG	\N	\N	electronics	18660.000000000000000000000000000000	23325.000000000000000000000000000000	1	5	\N	t	2026-11-27 08:30:13.857	2026-11-27 08:30:15.196	ELECTRONICS	12
132	40	JAADOO 1150 MILI	\N	\N	electronics	5929.000000000000000000000000000000	7411.250000000000000000000000000000	1	5	\N	t	2026-11-27 08:30:14.306	2026-11-27 08:30:16.083	ELECTRONICS	12
142	53	RR19H2YC1CR/NL REF SAMSUNG 	\N	SAMSUNG	quantity	15800.000000000000000000000000000000	20000.000000000000000000000000000000	3	2	\N	t	2026-11-29 12:30:34.212	2026-11-29 12:30:34.638	ELECTRONICS	12
135	21	LUXURY LIFE REGULAR ENJOY 70/75 4''	\N		quantity	3500.000000000000000000000000000000	6800.000000000000000000000000000000	1	5	\N	t	2026-11-28 04:39:41.839	2026-11-28 11:16:03.78	FURNITURE	\N
108	3	6/3 FOLD BED	\N	\N	quantity	2300.000000000000000000000000000000	3250.000000000000000000000000000000	9	5	\N	t	2026-11-20 07:21:40.938	2026-11-29 06:32:23.651	FURNITURE	\N
137	42	4/6 COMBO MATT GADA	\N		quantity	1100.000000000000000000000000000000	2200.000000000000000000000000000000	4	2	\N	t	2026-11-28 08:19:24.372	2026-11-28 08:22:19.797	FURNITURE	12
136	57	BUSH 32'' TV FHD 	\N	BUSH	serialized	8400.000000000000000000000000000000	11500.000000000000000000000000000000	1	2	\N	t	2026-11-28 07:00:06.583	2026-11-28 08:22:39.77	ELECTRONICS	12
138	5	BED HEVY 70/78 M	\N	M	quantity	16500.000000000000000000000000000000	23800.000000000000000000000000000000	-1	2	\N	t	2026-11-29 10:48:28.701	2026-11-29 10:53:21.888	FURNITURE	12
139	41	WT80F4560GD/TL SAMSUNG WM	\N	SAMSUNG 	serialized	15200.000000000000000000000000000000	18900.000000000000000000000000000000	0	1	\N	t	2026-11-29 10:55:20.169	2026-11-29 10:55:20.169	ELECTRONICS	12
141	53	RR19H2YC1CU/NL SAMSUNG REF 	\N	SAMSUNG REF	serialized	15770.250000000000000000000000000000	20000.000000000000000000000000000000	2	1	\N	t	2026-11-29 11:09:14.203	2026-11-29 12:31:15.555	ELECTRONICS	12
145	53	RR20H2723UZ/NL SAMSUNG REF	\N	SAMSUNG	quantity	18300.000000000000000000000000000000	22000.000000000000000000000000000000	2	2	\N	t	2026-11-29 13:53:29.637	2026-11-29 13:53:30.08	ELECTRONICS	12
146	53	RR20H2723RZ/NL REF SAMSUNG 	\N		quantity	18200.000000000000000000000000000000	22000.000000000000000000000000000000	2	2	\N	t	2026-11-29 13:54:46.161	2026-11-29 13:54:46.605	ELECTRONICS	12
147	53	RR20H1723WB/HL REF SAMSUNG 	\N		quantity	18200.000000000000000000000000000000	22000.000000000000000000000000000000	1	2	\N	t	2026-11-29 13:56:27.542	2026-11-29 13:56:27.984	ELECTRONICS	12
148	53	RR20H2724S8/NL REF SAMSUNG 	\N		quantity	18900.000000000000000000000000000000	22500.000000000000000000000000000000	1	2	\N	t	2026-11-29 13:57:51.878	2026-11-29 13:57:52.346	ELECTRONICS	12
140	53	RR20H2823RZ/NL REF SAMSUNG	\N	SAMUSNG	serialized	19000.000000000000000000000000000000	21000.000000000000000000000000000000	1	2	\N	t	2026-11-29 10:56:33.201	2026-11-29 14:00:37.15	ELECTRONICS	12
149	53	RR20H2823UZ/NL REF SAMSUNG 	\N		quantity	19100.000000000000000000000000000000	24000.000000000000000000000000000000	2	2	\N	t	2026-11-29 13:59:35.947	2026-11-29 14:00:59.53	ELECTRONICS	12
150	53	RR21H2H24RZ/HL REF SAMSUNG 	\N		quantity	19300.000000000000000000000000000000	24300.000000000000000000000000000000	3	2	\N	t	2026-11-29 14:03:14.801	2026-11-29 14:03:15.232	ELECTRONICS	12
151	53	RR21H2H24UZ/HL REF SAMSUNG 	\N		quantity	19500.000000000000000000000000000000	24300.000000000000000000000000000000	1	2	\N	t	2026-11-29 14:05:24.973	2026-11-29 14:05:45.432	ELECTRONICS	12
152	53	RR21H2G25WR/HL REF SAMSUNG 	\N		quantity	19500.000000000000000000000000000000	24500.000000000000000000000000000000	2	2	\N	t	2026-11-29 14:07:56.115	2026-11-29 14:07:56.562	ELECTRONICS	12
153	53	RR21H2G25BB/HL REF SAMSUNG 	\N		quantity	19500.000000000000000000000000000000	24500.000000000000000000000000000000	1	2	\N	t	2026-11-29 14:09:20.587	2026-11-29 14:09:21.032	ELECTRONICS	12
154	50	UA43F5600FUXXL LED TV SAMSUNG FHD	\N		quantity	26500.000000000000000000000000000000	29000.000000000000000000000000000000	2	2	\N	t	2026-11-29 14:11:41.216	2026-11-29 14:11:41.677	ELECTRONICS	12
155	59	Haier 2 STAR REF 190L 	\N		quantity	13800.000000000000000000000000000000	16800.000000000000000000000000000000	2	2	\N	t	2026-11-29 14:15:41.713	2026-11-29 14:15:42.164	ELECTRONICS	12
156	61	JAJOT 12KG SEMI AUTO WM	\N		serialized	12500.000000000000000000000000000000	15500.000000000000000000000000000000	0	2	\N	t	2026-11-30 06:22:56.62	2026-11-30 06:53:28.653	ELECTRONICS	12
117	48	kamble 5kg 	\N	g	quantity	1350.000000000000000000000000000000	2200.000000000000000000000000000000	1	2	\N	t	2026-11-21 11:12:39.351	2026-11-30 07:34:02.022	FURNITURE	12
104	3	ORPAT KITCHEN MASTER MIXER GRINDER 650WATT	\N	\N	quantity	1897.440000000000000000000000000000	2371.800000000000000000000000000000	4	5	\N	t	2026-11-20 05:17:44.536	2026-11-30 07:34:02.466	FURNITURE	\N
98	3	CROMPTON 1200IM46CYB FUN MONTAN SMK BRN	\N	\N	quantity	1989.990000000000000000000000000000	2487.487500000000000000000000000000	2	5	\N	t	2026-11-20 05:17:41.836	2026-11-30 07:34:02.911	FURNITURE	\N
127	34	SENRISE CHAIR 1153	\N	\N	quantity	590.000000000000000000000000000000	737.500000000000000000000000000000	17	5	\N	t	2026-11-24 09:19:31.578	2026-11-30 07:34:03.134	FURNITURE	\N
112	46	DRESSING MOVING PA	\N		quantity	3000.000000000000000000000000000000	5800.000000000000000000000000000000	-2	2	\N	t	2026-11-20 08:10:01.74	2026-11-30 07:34:03.356	FURNITURE	12
157	41	WT70C3000RR WM SAMSUNG 	\N		quantity	10910.020000000000000000000000000000	13800.000000000000000000000000000000	2	2	\N	t	2026-11-30 10:12:09.775	2026-11-30 10:12:10.214	ELECTRONICS	12
158	41	WT80C4000RR WM SAMSUNG 	\N		quantity	13415.640000000000000000000000000000	16800.000000000000000000000000000000	2	2	\N	t	2026-11-30 10:13:35.191	2026-11-30 10:13:35.653	ELECTRONICS	12
161	63	HAX70BDSS WHIRLPOOL WM FORT LOAD	\N		quantity	30000.000000000000000000000000000000	35000.000000000000000000000000000000	1	2	\N	t	2026-11-30 10:28:49.183	2026-11-30 10:28:49.616	ELECTRONICS	12
162	65	40FSFHS FOXSKY 40''	\N		quantity	11500.000000000000000000000000000000	14800.000000000000000000000000000000	1	2	\N	t	2026-11-30 10:31:27.099	2026-11-30 10:31:27.553	ELECTRONICS	12
160	41	WA40F08D1CTL WM SAMSUNG	\N		quantity	20600.000000000000000000000000000000	25000.000000000000000000000000000000	0	2	\N	t	2026-11-30 10:27:01.237	2026-11-30 12:33:42.535	ELECTRONICS	12
163	66	JAJOT TV 32''  TV	\N		quantity	10000.000000000000000000000000000000	11000.000000000000000000000000000000	1	2	\N	t	2026-12-01 05:48:32.31	2026-12-01 05:48:32.757	ELECTRONICS	12
164	1	ITEL 1400WATT INDUCTION	\N	\N	quantity	2150.000000000000000000000000000000	2687.500000000000000000000000000000	2	5	\N	t	2026-12-01 09:02:10.086	2026-12-01 09:02:11.945	FURNITURE	\N
165	1	BAJOT SILVER	\N	\N	quantity	250.000000000000000000000000000000	312.500000000000000000000000000000	10	5	\N	t	2026-12-02 04:46:53.226	2026-12-02 04:46:54.936	FURNITURE	\N
107	3	BEDSHEET	\N	\N	quantity	350.000000000000000000000000000000	375.000000000000000000000000000000	52	5	\N	t	2026-11-20 05:22:11.296	2026-12-02 06:59:02.806	FURNITURE	\N
159	41	WT80F10E2CTL WM SAMSUNG 	\N		quantity	26500.000000000000000000000000000000	29000.000000000000000000000000000000	0	2	\N	t	2026-11-30 10:25:33.811	2026-12-02 11:02:43.796	ELECTRONICS	12
\.


--
-- Data for Name: purchase_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.purchase_items (id, purchase_id, product_id, item_name, quantity, unit_cost_price, line_total, serial_numbers, warranty_months, created_at) FROM stdin;
1	1	4	BED 70/75 HEAVY M	3	16500.000000000000000000000000000000	49500.000000000000000000000000000000	\N	12	2026-11-07 08:07:46.49
2	1	9	BED SINGLE HEAVY M	2	9800.000000000000000000000000000000	19600.000000000000000000000000000000	\N	12	2026-11-07 08:07:47.355
3	2	30	SOFA SETH NORMAL	4	7000.000000000000000000000000000000	28000.000000000000000000000000000000	\N	12	2026-11-14 04:42:07.846
4	2	56	HAPPY LIFE MATTRESS REGULAR	2	2820.000000000000000000000000000000	5640.000000000000000000000000000000	\N	12	2026-11-14 04:42:08.76
5	3	62	ALMARI 18/35	4	6900.000000000000000000000000000000	27600.000000000000000000000000000000	\N	12	2026-11-17 10:55:13.768
6	3	18	ALMARI JM SINGLE	2	9100.000000000000000000000000000000	18200.000000000000000000000000000000	\N	12	2026-11-17 10:55:14.683
7	3	13	ALMARI ODUMBO	6	11400.000000000000000000000000000000	68400.000000000000000000000000000000	\N	12	2026-11-17 10:55:15.592
8	4	1	BED 6/6 REGULAR	2	12000.000000000000000000000000000000	24000.000000000000000000000000000000	\N	12	2026-11-19 14:51:58.696
9	4	95	BED 8F 70/72 FARH	1	18500.000000000000000000000000000000	18500.000000000000000000000000000000	\N	\N	2026-11-19 14:51:59.592
10	5	96	CROMPTON FUN STARDRFT 1200IM46CS BRN 1N	8	1400.000000000000000000000000000000	11200.000000000000000000000000000000	\N	\N	2026-11-20 05:17:45.438
11	5	97	CROMPTON FUN STARDRFT OPL WHT	4	1410.000000000000000000000000000000	5640.000000000000000000000000000000	\N	\N	2026-11-20 05:17:46.348
12	5	98	CROMPTON 1200IM46CYB FUN MONTAN SMK BRN	4	1989.990000000000000000000000000000	7959.960000000000000000000000000000	\N	\N	2026-11-20 05:17:47.247
13	5	99	CROMPTON MONTAN GILD BGE  1200MI46CYB	4	1989.990000000000000000000000000000	7959.960000000000000000000000000000	\N	\N	2026-11-20 05:17:48.146
14	5	100	CROMPTON FUN EN ELEVATE 48 MT BLK RM	4	2449.990000000000000000000000000000	9799.959999999999000000000000000000	\N	\N	2026-11-20 05:17:49.045
15	5	101	CROMPTON 10LITER AMICAPLUS VER MTG,8	2	5900.000000000000000000000000000000	11800.000000000000000000000000000000	\N	\N	2026-11-20 05:17:49.943
16	5	102	CROMPTON 15 LITER AMICAPLUS VER MTG	2	6599.990000000000000000000000000000	13199.980000000000000000000000000000	\N	\N	2026-11-20 05:17:50.842
17	5	103	CROMPTON ACENZA PRO ROUND BODY 15LITER	2	5700.000000000000000000000000000000	11400.000000000000000000000000000000	\N	\N	2026-11-20 05:17:51.74
18	5	104	ORPAT KITCHEN MASTER MIXER GRINDER 650WATT	6	1897.440000000000000000000000000000	11384.640000000000000000000000000000	\N	\N	2026-11-20 05:17:52.639
19	5	105	ORPAT KITCHEN DYNA PLUS 900WATT	2	4399.920000000000000000000000000000	8799.840000000000000000000000000000	\N	\N	2026-11-20 05:17:53.537
20	6	42	MATTRESS REFRESH SHUBH 2.0	2	6726.000000000000000000000000000000	13452.000000000000000000000000000000	\N	12	2026-11-20 05:22:11.734
21	6	106	PILLOW REFRESH	2	200.000000000000000000000000000000	400.000000000000000000000000000000	\N	\N	2026-11-20 05:22:12.607
22	6	107	BEDSHEET	2	300.000000000000000000000000000000	600.000000000000000000000000000000	\N	\N	2026-11-20 05:22:13.483
23	7	108	6/3 FOLD BED	5	2600.000000000000000000000000000000	13000.000000000000000000000000000000	\N	\N	2026-11-20 07:21:41.615
24	7	108	6/3 FOLD BED	5	2300.000000000000000000000000000000	11500.000000000000000000000000000000	\N	\N	2026-11-20 07:21:42.514
25	8	74	KURLON DUOREST ESSENTIAL 70/75	1	16899.000000000000000000000000000000	16899.000000000000000000000000000000	\N	12	2026-11-21 05:50:13.022
26	8	66	KURLON DUOREST ESSENTIAL 70/72	1	16985.000000000000000000000000000000	16985.000000000000000000000000000000	\N	12	2026-11-21 05:50:13.926
27	9	54	SLEEPWALL TARNG 6/6 MATTRESS	2	7350.000000000000000000000000000000	14700.000000000000000000000000000000	\N	12	2026-11-21 05:52:38.482
28	10	110	BED FARHA 8.5 F 70/78	1	23500.000000000000000000000000000000	23500.000000000000000000000000000000	\N	12	2026-11-22 04:12:27.12
29	10	118	LUXURY LIFE CLASSIC 4/6	4	5000.000000000000000000000000000000	20000.000000000000000000000000000000	\N	\N	2026-11-22 04:12:28.014
30	10	119	LUXURY LIFE CLASSIC 70/84 6''	1	8750.000000000000000000000000000000	8750.000000000000000000000000000000	\N	\N	2026-11-22 04:12:28.897
31	10	111	LUXURY LIFE CLASSIC 70/78 8''	1	8150.000000000000000000000000000000	8150.000000000000000000000000000000	\N	12	2026-11-22 04:12:29.781
32	10	72	LUXURY LIFE 6/5 CLASSIC	1	6250.000000000000000000000000000000	6250.000000000000000000000000000000	\N	12	2026-11-22 04:12:30.662
33	10	109	LUXURY LIFE 78/60 8''	2	8600.000000000000000000000000000000	17200.000000000000000000000000000000	\N	\N	2026-11-22 04:12:31.545
34	11	30	SOFA SETH NORMAL	2	7500.000000000000000000000000000000	15000.000000000000000000000000000000	\N	12	2026-11-22 04:28:21.729
35	12	4	BED 70/75 HEAVY M	6	16500.000000000000000000000000000000	99000.000000000000000000000000000000	\N	12	2026-11-23 10:33:04.22
36	13	126	SENRISE CHAIR 1151	10	590.000000000000000000000000000000	5900.000000000000000000000000000000	\N	\N	2026-11-24 09:19:32.472
37	13	127	SENRISE CHAIR 1153	20	590.000000000000000000000000000000	11800.000000000000000000000000000000	\N	\N	2026-11-24 09:19:33.369
38	13	60	CHAIR SENRISE 8004	24	430.000000000000000000000000000000	10320.000000000000000000000000000000	\N	12	2026-11-24 09:19:34.261
39	13	128	SENRISE T TABLE 6021	5	1450.000000000000000000000000000000	7250.000000000000000000000000000000	\N	\N	2026-11-24 09:19:35.153
40	14	1	BED 6/6 REGULAR	4	13000.000000000000000000000000000000	52000.000000000000000000000000000000	\N	12	2026-11-25 04:40:14.271
41	14	129	BED 6F FARHA 6/6	1	13000.000000000000000000000000000000	13000.000000000000000000000000000000	\N	\N	2026-11-25 04:40:15.16
42	15	14	ALMARI ITALIN	2	11900.000000000000000000000000000000	23800.000000000000000000000000000000	\N	12	2026-11-26 05:16:29.067
43	15	13	ALMARI ODUMBO	3	11300.000000000000000000000000000000	33900.000000000000000000000000000000	\N	12	2026-11-26 05:16:29.986
44	15	17	ALMARI SM 2 DOOR	3	10000.000000000000000000000000000000	30000.000000000000000000000000000000	\N	12	2026-11-26 05:16:30.893
45	15	18	ALMARI JM SINGLE	3	8900.000000000000000000000000000000	26700.000000000000000000000000000000	\N	12	2026-11-26 05:16:31.8
46	15	16	ALMARI 2 DOOR S M 22'' DEEP	1	10900.000000000000000000000000000000	10900.000000000000000000000000000000	\N	12	2026-11-26 05:16:32.707
47	16	95	BED 8F 70/72 FARH	2	18500.000000000000000000000000000000	37000.000000000000000000000000000000	\N	\N	2026-11-27 04:31:45.808
48	16	129	BED 6F FARHA 6/6	2	13000.000000000000000000000000000000	26000.000000000000000000000000000000	\N	\N	2026-11-27 04:31:46.68
49	16	1	BED 6/6 REGULAR	1	12000.000000000000000000000000000000	12000.000000000000000000000000000000	\N	12	2026-11-27 04:31:47.54
50	17	73	WA40F08D1CTL	1	20575.000000000000000000000000000000	20575.000000000000000000000000000000	\N	12	2026-11-27 08:24:53.284
51	18	131	VT220 P VG	1	18660.000000000000000000000000000000	18660.000000000000000000000000000000	\N	\N	2026-11-27 08:30:14.751
52	18	132	JAADOO 1150 MILI	1	5929.000000000000000000000000000000	5929.000000000000000000000000000000	\N	\N	2026-11-27 08:30:15.639
53	19	7	BED 6/6 FARHA 8.5F	3	22000.000000000000000000000000000000	66000.000000000000000000000000000000	\N	12	2026-11-28 04:39:42.287
54	19	6	BED 6/6 DICO	2	15500.000000000000000000000000000000	31000.000000000000000000000000000000	\N	12	2026-11-28 04:39:43.189
55	19	83	LUXURY LIFE CLASSIC 70/72 6	2	7500.000000000000000000000000000000	15000.000000000000000000000000000000	\N	12	2026-11-28 04:39:44.08
56	19	51	LUXURY LIFE 6'' CLASSIC 70/75 6	2	7850.000000000000000000000000000000	15700.000000000000000000000000000000	\N	12	2026-11-28 04:39:44.972
57	19	44	LUXURY LIFE 4'' PLATINUM 70/75	1	5250.000000000000000000000000000000	5250.000000000000000000000000000000	\N	12	2026-11-28 04:39:45.863
58	19	134	LUXURY LIFE DESIRE 70/72 8''	1	9500.000000000000000000000000000000	9500.000000000000000000000000000000	\N	\N	2026-11-28 04:39:46.753
59	19	135	LUXURY LIFE REGULAR ENJOY 70/75 4''	1	3500.000000000000000000000000000000	3500.000000000000000000000000000000	\N	\N	2026-11-28 04:39:47.644
60	20	30	SOFA SETH NORMAL	6	7500.000000000000000000000000000000	45000.000000000000000000000000000000	\N	12	2026-11-30 04:40:16.073
61	21	56	HAPPY LIFE MATTRESS REGULAR	2	2820.000000000000000000000000000000	5640.000000000000000000000000000000	\N	12	2026-11-30 04:46:53.675
62	21	87	HAPPY LIFE ZIVA EP 70/72	2	2060.000000000000000000000000000000	4120.000000000000000000000000000000	\N	12	2026-11-30 04:46:54.551
63	21	86	HAPPY LIFE ZIVA 72/70 SOFT 4''	2	4500.000000000000000000000000000000	9000.000000000000000000000000000000	\N	12	2026-11-30 04:46:55.425
64	21	64	MATTRESS 6/4 EP	4	1370.000000000000000000000000000000	5480.000000000000000000000000000000	\N	12	2026-11-30 04:46:56.298
65	22	107	BEDSHEET	50	350.000000000000000000000000000000	17500.000000000000000000000000000000	\N	\N	2026-11-30 12:17:17.235
66	23	9	BED SINGLE HEAVY M	8	9800.000000000000000000000000000000	78400.000000000000000000000000000000	\N	12	2026-12-01 07:12:49.86
67	24	46	ITEL TV FHD 32'' A32AQHX	2	9200.000000000000000000000000000000	18400.000000000000000000000000000000	\N	12	2026-12-01 09:02:10.558
68	24	164	ITEL 1400WATT INDUCTION	2	2150.000000000000000000000000000000	4300.000000000000000000000000000000	\N	\N	2026-12-01 09:02:11.486
69	25	1	BED 6/6 REGULAR	5	12000.000000000000000000000000000000	60000.000000000000000000000000000000	\N	12	2026-12-02 04:32:54.842
70	26	51	LUXURY LIFE 6'' CLASSIC 70/75 6	3	7850.000000000000000000000000000000	23550.000000000000000000000000000000	\N	12	2026-12-02 04:35:06.191
71	26	83	LUXURY LIFE CLASSIC 70/72 6	1	7500.000000000000000000000000000000	7500.000000000000000000000000000000	\N	12	2026-12-02 04:35:07.082
72	26	44	LUXURY LIFE 4'' PLATINUM 70/75	2	5250.000000000000000000000000000000	10500.000000000000000000000000000000	\N	12	2026-12-02 04:35:07.972
73	26	82	LUXURY LIFE 70/72 PLATINUM	2	5000.000000000000000000000000000000	10000.000000000000000000000000000000	\N	12	2026-12-02 04:35:08.862
74	27	82	BAJOT BIG 18/18	30	320.000000000000000000000000000000	9600.000000000000000000000000000000	\N	12	2026-12-02 04:46:53.657
75	27	165	BAJOT SILVER	10	250.000000000000000000000000000000	2500.000000000000000000000000000000	\N	\N	2026-12-02 04:46:54.511
76	28	124	REFRESH SAHRA 70/60 6''	1	11100.000000000000000000000000000000	11100.000000000000000000000000000000	\N	12	2026-12-02 05:57:05.307
77	28	107	BEDSHEET	1	350.000000000000000000000000000000	350.000000000000000000000000000000	\N	\N	2026-12-02 05:57:06.216
78	28	106	PILLOW REFRESH	1	250.000000000000000000000000000000	250.000000000000000000000000000000	\N	\N	2026-12-02 05:57:07.109
\.


--
-- Data for Name: purchase_payments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.purchase_payments (id, purchase_id, amount_paid, payment_date, payment_mode, transaction_ref, notes, created_at) FROM stdin;
1	1	69100.000000000000000000000000000000	2026-11-07 08:08:02.268	CASH	\N	Installment settlement	2026-11-07 08:08:02.269
2	2	33640.000000000000000000000000000000	2026-11-14 00:00:00	CASH	\N	Initial payment upon purchase receipt	2026-11-14 04:42:09.66
3	3	114200.000000000000000000000000000000	2026-11-17 10:55:26.87	CASH	\N	Installment settlement	2026-11-17 10:55:26.871
4	4	42500.000000000000000000000000000000	2026-11-19 14:52:58.111	CASH	\N	Installment settlement	2026-11-19 14:52:58.112
5	6	14452.000000000000000000000000000000	2026-11-20 05:22:27.995	CASH	\N	Installment settlement	2026-11-20 05:22:27.996
6	7	24500.000000000000000000000000000000	2026-11-20 07:21:59.636	CASH	\N	Installment settlement	2026-11-20 07:21:59.637
7	10	83850.000000000000000000000000000000	2026-11-22 04:13:33.895	CASH	\N	Installment settlement	2026-11-22 04:13:33.895
8	11	15000.000000000000000000000000000000	2026-11-22 04:28:38.662	CASH	\N	Installment settlement	2026-11-22 04:28:38.663
9	12	99000.000000000000000000000000000000	2026-11-23 10:33:15.974	CASH	\N	Installment settlement	2026-11-23 10:33:15.975
10	13	35270.000000000000000000000000000000	2026-11-24 09:19:44.965	CASH	\N	Installment settlement	2026-11-24 09:19:44.966
11	14	65000.000000000000000000000000000000	2026-11-25 00:00:00	CASH	\N	Initial payment upon purchase receipt	2026-11-25 04:40:16.038
12	15	125300.000000000000000000000000000000	2026-11-26 00:00:00	CASH	\N	Initial payment upon purchase receipt	2026-11-26 05:16:33.613
13	16	75000.000000000000000000000000000000	2026-11-27 04:33:17.112	CASH	\N	Installment settlement	2026-11-27 04:33:17.113
14	17	20575.000000000000000000000000000000	2026-11-27 00:00:00	CASH	\N	Initial payment upon purchase receipt	2026-11-27 08:24:54.204
15	19	145950.000000000000000000000000000000	2026-11-28 00:00:00	CASH	\N	Initial payment upon purchase receipt	2026-11-28 04:39:48.538
16	20	45000.000000000000000000000000000000	2026-11-30 00:00:00	CASH	\N	Initial payment upon purchase receipt	2026-11-30 04:40:16.97
17	22	17500.000000000000000000000000000000	2026-11-30 00:00:00	CASH	\N	Initial payment upon purchase receipt	2026-11-30 12:17:18.108
18	21	24240.000000000000000000000000000000	2026-11-30 12:17:32.174	CASH	\N	Installment settlement	2026-11-30 12:17:32.174
19	23	78400.000000000000000000000000000000	2026-12-01 00:00:00	CASH	\N	Initial payment upon purchase receipt	2026-12-01 07:12:50.758
20	25	60000.000000000000000000000000000000	2026-12-02 04:38:24.81	CASH	\N	Installment settlement	2026-12-02 04:38:24.811
21	26	51550.000000000000000000000000000000	2026-12-02 04:43:01.91	CASH	\N	Installment settlement	2026-12-02 04:43:01.911
22	27	12100.000000000000000000000000000000	2026-12-02 00:00:00	CASH	\N	Initial payment upon purchase receipt	2026-12-02 04:46:55.363
\.


--
-- Data for Name: purchases; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.purchases (id, purchase_number, vendor_invoice_no, vendor_id, department, purchase_date, total_amount, paid_amount, due_amount, payment_status, is_stock_added, notes, created_by_user_id, created_at, updated_at) FROM stdin;
1	PUR-2026-0001	1	1	FURNITURE	2026-11-07 00:00:00	69100.000000000000000000000000000000	69100.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	TEJU	1	2026-11-07 08:07:46.275	2026-11-07 08:08:02.489
2	PUR-2026-0002	\N	2	FURNITURE	2026-11-14 00:00:00	33640.000000000000000000000000000000	33640.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	KAILASH JI	1	2026-11-14 04:42:07.615	2026-11-14 04:42:07.615
3	PUR-2026-0003	\N	3	FURNITURE	2026-11-17 00:00:00	114200.000000000000000000000000000000	114200.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	\N	1	2026-11-17 10:55:13.537	2026-11-17 10:55:27.099
4	PUR-2026-0004	\N	2	FURNITURE	2026-11-19 00:00:00	42500.000000000000000000000000000000	42500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Vehicle: KAILASH JI | Amount: 3800 | Notes: [TRANSPORT] Vehicle: KAILASH JI | Amount: 3800	1	2026-11-19 14:51:58.47	2026-11-19 14:52:58.342
5	PUR-2026-0005	2902	4	FURNITURE	2026-11-20 00:00:00	99144.340000000000000000000000000000	0.000000000000000000000000000000	99144.340000000000000000000000000000	UNPAID	t	[TRANSPORT] Vehicle: RAM SINGH JI | Amount: 1600 | Notes: [TRANSPORT] Vehicle: RAM SINGH JI | Amount: 1600	1	2026-11-20 05:17:45.21	2026-11-20 05:17:45.21
6	PUR-2026-0006	1904	5	FURNITURE	2026-11-20 00:00:00	14452.000000000000000000000000000000	14452.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Amount: 300 | Notes: [TRANSPORT] Amount: 300	1	2026-11-20 05:22:11.515	2026-11-20 05:22:28.227
7	PUR-2026-0007	\N	6	FURNITURE	2026-11-20 00:00:00	24500.000000000000000000000000000000	24500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	\N	1	2026-11-20 07:21:41.39	2026-11-20 07:21:59.858
8	PUR-2026-0008	\N	7	FURNITURE	2026-11-21 00:00:00	33884.000000000000000000000000000000	0.000000000000000000000000000000	33884.000000000000000000000000000000	UNPAID	t	[TRANSPORT] Vehicle: RAM SINGH JI | Amount: 400 | Notes: [TRANSPORT] Vehicle: RAM SINGH JI | Amount: 400	1	2026-11-21 05:50:12.793	2026-11-21 05:50:12.793
9	PUR-2026-0009	\N	8	FURNITURE	2026-11-21 00:00:00	14700.000000000000000000000000000000	0.000000000000000000000000000000	14700.000000000000000000000000000000	UNPAID	t	[TRANSPORT] Vehicle: RAM SINGH JI | Amount: 400 | Notes: [TRANSPORT] Vehicle: RAM SINGH JI | Amount: 400	1	2026-11-21 05:52:38.266	2026-11-21 05:52:38.266
10	PUR-2026-0010	\N	9	FURNITURE	2026-11-22 00:00:00	83850.000000000000000000000000000000	83850.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Vehicle: KAILASH JI | Amount: 3800 | Notes: [TRANSPORT] Vehicle: KAILASH JI | Amount: 3800	1	2026-11-22 04:12:26.894	2026-11-22 04:13:34.115
11	PUR-2026-0011	\N	10	FURNITURE	2026-11-22 00:00:00	15000.000000000000000000000000000000	15000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	\N	1	2026-11-22 04:28:21.496	2026-11-22 04:28:38.897
12	PUR-2026-0012	\N	1	FURNITURE	2026-11-23 00:00:00	99000.000000000000000000000000000000	99000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Vehicle: TEJ | Amount: 1500 | Notes: [TRANSPORT] Vehicle: TEJ | Amount: 1500	1	2026-11-23 10:33:03.988	2026-11-23 10:33:16.203
13	PUR-2026-0013	\N	11	FURNITURE	2026-11-24 00:00:00	35270.000000000000000000000000000000	35270.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Amount: 600 | Notes: [TRANSPORT] Amount: 600	1	2026-11-24 09:19:32.247	2026-11-24 09:19:45.196
14	PUR-2026-0014	\N	12	FURNITURE	2026-11-25 00:00:00	65000.000000000000000000000000000000	65000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Amount: 3800 | Notes: [TRANSPORT] Amount: 3800	1	2026-11-25 04:40:14.05	2026-11-25 04:40:14.05
15	PUR-2026-0015	\N	3	FURNITURE	2026-11-26 00:00:00	125300.000000000000000000000000000000	125300.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	\N	1	2026-11-26 05:16:28.826	2026-11-26 05:16:28.826
16	PUR-2026-0016	\N	13	FURNITURE	2026-11-27 00:00:00	75000.000000000000000000000000000000	75000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Amount: 3800 | Notes: [TRANSPORT] Amount: 3800	1	2026-11-27 04:31:45.586	2026-11-27 04:33:17.335
17	PUR-2026-0017	2179	14	ELECTRONICS	2026-11-27 00:00:00	20575.000000000000000000000000000000	20575.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	\N	1	2026-11-27 08:24:53.052	2026-11-27 08:24:53.052
18	PUR-2026-0018	2565	15	ELECTRONICS	2026-11-27 00:00:00	24589.000000000000000000000000000000	0.000000000000000000000000000000	24589.000000000000000000000000000000	UNPAID	t	\N	1	2026-11-27 08:30:14.529	2026-11-27 08:30:14.529
19	PUR-2026-0019	\N	9	FURNITURE	2026-11-28 00:00:00	145950.000000000000000000000000000000	145950.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Vehicle: KAILASH JI | Amount: 3800 | Notes: [TRANSPORT] Vehicle: KAILASH JI | Amount: 3800	1	2026-11-28 04:39:42.062	2026-11-28 04:39:42.062
20	PUR-2026-0020	\N	10	FURNITURE	2026-11-30 00:00:00	45000.000000000000000000000000000000	45000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Amount: 3800 | Notes: [TRANSPORT] Amount: 3800	1	2026-11-30 04:40:15.843	2026-11-30 04:40:15.843
22	PUR-2026-0022	\N	16	FURNITURE	2026-11-30 00:00:00	17500.000000000000000000000000000000	17500.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	\N	1	2026-11-30 12:17:17.016	2026-11-30 12:17:17.016
21	PUR-2026-0021	\N	2	FURNITURE	2026-11-30 00:00:00	24240.000000000000000000000000000000	24240.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	\N	1	2026-11-30 04:46:53.456	2026-11-30 12:17:32.395
23	PUR-2026-0023	\N	1	FURNITURE	2026-12-01 00:00:00	78400.000000000000000000000000000000	78400.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	\N	1	2026-12-01 07:12:49.63	2026-12-01 07:12:49.63
24	PUR-2026-0024	\N	17	FURNITURE	2026-12-01 00:00:00	22700.000000000000000000000000000000	0.000000000000000000000000000000	22700.000000000000000000000000000000	UNPAID	t	\N	1	2026-12-01 09:02:10.324	2026-12-01 09:02:10.324
25	PUR-2026-0025	\N	12	FURNITURE	2026-12-02 00:00:00	60000.000000000000000000000000000000	60000.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Amount: 3800 | Notes: [TRANSPORT] Amount: 3800	1	2026-12-02 04:32:54.605	2026-12-02 04:38:25.043
26	PUR-2026-0026	\N	9	FURNITURE	2026-12-02 00:00:00	51550.000000000000000000000000000000	51550.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	[TRANSPORT] Amount: 3800 | Notes: [TRANSPORT] Amount: 3800	1	2026-12-02 04:35:05.968	2026-12-02 04:43:02.143
27	PUR-2026-0027	\N	18	FURNITURE	2026-12-02 00:00:00	12100.000000000000000000000000000000	12100.000000000000000000000000000000	0.000000000000000000000000000000	PAID	t	\N	1	2026-12-02 04:46:53.443	2026-12-02 04:46:53.443
28	PUR-2026-0028	\N	5	FURNITURE	2026-12-02 00:00:00	11700.000000000000000000000000000000	0.000000000000000000000000000000	11700.000000000000000000000000000000	UNPAID	t	[TRANSPORT] Amount: 100 | Notes: [TRANSPORT] Amount: 100	1	2026-12-02 05:57:05.076	2026-12-02 05:57:05.076
\.


--
-- Data for Name: stock_in_records; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.stock_in_records (id, product_id, quantity_added, cost_price, added_by_user_id, created_at, purchase_id) FROM stdin;
1	1	5	12000.000000000000000000000000000000	1	2026-11-05 03:42:46.261	\N
2	2	4	12200.000000000000000000000000000000	1	2026-11-05 04:25:51.777	\N
3	3	4	10200.000000000000000000000000000000	1	2026-11-05 04:30:17.214	\N
4	2	1	12200.000000000000000000000000000000	1	2026-11-05 04:30:32.736	\N
5	1	11	12000.000000000000000000000000000000	1	2026-11-05 04:41:43.869	\N
6	4	7	16500.000000000000000000000000000000	1	2026-11-05 04:45:05.263	\N
7	5	1	15500.000000000000000000000000000000	1	2026-11-05 04:45:56.702	\N
8	6	2	15500.000000000000000000000000000000	1	2026-11-05 04:47:01.299	\N
9	7	6	22500.000000000000000000000000000000	1	2026-11-05 04:47:53.619	\N
10	8	1	7000.000000000000000000000000000000	1	2026-11-05 04:49:09.71	\N
11	4	1	16500.000000000000000000000000000000	1	2026-11-05 04:49:22.322	\N
12	4	1	16500.000000000000000000000000000000	1	2026-11-05 04:49:40.333	\N
13	9	7	9800.000000000000000000000000000000	1	2026-11-05 04:50:57.278	\N
14	10	1	13500.000000000000000000000000000000	1	2026-11-05 04:53:00.066	\N
15	11	2	22000.000000000000000000000000000000	1	2026-11-05 04:53:59.186	\N
16	12	1	5000.000000000000000000000000000000	1	2026-11-05 04:55:28.296	\N
17	13	1	11400.000000000000000000000000000000	1	2026-11-05 04:58:26.854	\N
18	14	2	11900.000000000000000000000000000000	1	2026-11-05 05:01:29.244	\N
19	15	10	9800.000000000000000000000000000000	1	2026-11-05 05:04:02.572	\N
20	16	19	10900.000000000000000000000000000000	1	2026-11-05 05:06:09.602	\N
21	17	9	10100.000000000000000000000000000000	1	2026-11-05 05:10:30.659	\N
22	18	1	9000.000000000000000000000000000000	1	2026-11-05 05:13:09.365	\N
23	17	1	10100.000000000000000000000000000000	1	2026-11-05 05:13:42.091	\N
24	19	1	28500.000000000000000000000000000000	1	2026-11-05 05:15:44.104	\N
25	20	2	16500.000000000000000000000000000000	1	2026-11-05 05:17:39.636	\N
26	21	3	16500.000000000000000000000000000000	1	2026-11-05 05:18:25.429	\N
27	22	2	16500.000000000000000000000000000000	1	2026-11-05 05:19:15.287	\N
28	23	3	14000.000000000000000000000000000000	1	2026-11-05 05:20:46.079	\N
29	24	2	15000.000000000000000000000000000000	1	2026-11-05 05:21:54.912	\N
30	25	2	15000.000000000000000000000000000000	1	2026-11-05 05:24:01.111	\N
31	26	3	26500.000000000000000000000000000000	1	2026-11-05 05:26:48.888	\N
32	27	3	17000.000000000000000000000000000000	1	2026-11-05 05:29:06.213	\N
33	28	1	26000.000000000000000000000000000000	1	2026-11-05 05:30:35.456	\N
34	29	3	23000.000000000000000000000000000000	1	2026-11-05 05:32:07.385	\N
35	30	2	7800.000000000000000000000000000000	1	2026-11-05 05:33:39.753	\N
36	31	1	9000.000000000000000000000000000000	1	2026-11-05 05:34:32.172	\N
37	32	3	10000.000000000000000000000000000000	1	2026-11-05 05:35:46.203	\N
38	33	4	12000.000000000000000000000000000000	1	2026-11-05 05:42:08.365	\N
39	34	11	1400.000000000000000000000000000000	1	2026-11-05 05:53:25.03	\N
40	35	19	1250.000000000000000000000000000000	1	2026-11-05 05:54:21.127	\N
41	36	6	4500.000000000000000000000000000000	1	2026-11-05 05:55:36.742	\N
42	37	10	4800.000000000000000000000000000000	1	2026-11-05 05:56:37.624	\N
43	38	1	3500.000000000000000000000000000000	1	2026-11-05 05:57:26.948	\N
44	39	2	7000.000000000000000000000000000000	1	2026-11-05 05:59:13.371	\N
45	40	1	13000.000000000000000000000000000000	1	2026-11-05 06:01:12.226	\N
46	41	2	8500.000000000000000000000000000000	1	2026-11-05 06:20:02.823	\N
47	42	3	6500.000000000000000000000000000000	1	2026-11-05 06:43:30.168	\N
48	43	1	3000.000000000000000000000000000000	1	2026-11-05 08:23:29.327	\N
49	44	2	5300.000000000000000000000000000000	1	2026-11-05 09:42:11.56	\N
50	45	2	13800.000000000000000000000000000000	1	2026-11-05 11:58:43.993	\N
51	46	2	9200.000000000000000000000000000000	1	2026-11-06 03:32:10.516	\N
52	47	3	22500.000000000000000000000000000000	1	2026-11-06 03:37:29.174	\N
53	48	1	13200.000000000000000000000000000000	1	2026-11-06 03:40:43.308	\N
54	49	1	8200.000000000000000000000000000000	1	2026-11-06 03:41:33.097	\N
55	50	1	26000.000000000000000000000000000000	1	2026-11-06 08:10:25.437	\N
56	51	3	7500.000000000000000000000000000000	1	2026-11-06 09:37:35.112	\N
57	52	1	6000.000000000000000000000000000000	1	2026-11-06 09:54:08.474	\N
58	53	1	6000.000000000000000000000000000000	1	2026-11-06 09:54:38.237	\N
59	2	2	12200.000000000000000000000000000000	1	2026-11-07 07:57:19.421	\N
60	4	3	16500.000000000000000000000000000000	1	2026-11-07 08:07:47.141	1
61	9	2	9800.000000000000000000000000000000	1	2026-11-07 08:07:48.003	1
62	44	1	5300.000000000000000000000000000000	1	2026-11-07 12:27:43.742	\N
63	54	1	6800.000000000000000000000000000000	1	2026-11-08 09:33:22.517	\N
64	51	1	7500.000000000000000000000000000000	1	2026-11-09 11:01:12.741	\N
65	55	2	8300.000000000000000000000000000000	1	2026-11-10 09:48:00.981	\N
66	56	2	3100.000000000000000000000000000000	1	2026-11-10 09:54:29.565	\N
67	57	1	28000.000000000000000000000000000000	1	2026-11-10 11:55:25.199	\N
68	58	2	5800.000000000000000000000000000000	1	2026-11-10 12:06:03.268	\N
69	59	2	5446.000000000000000000000000000000	1	2026-11-10 12:07:56.709	\N
70	60	4	390.000000000000000000000000000000	1	2026-11-10 12:09:02.837	\N
71	61	1	12500.000000000000000000000000000000	1	2026-11-10 12:10:15.93	\N
72	30	4	7000.000000000000000000000000000000	1	2026-11-14 04:42:08.527	2
73	56	2	2820.000000000000000000000000000000	1	2026-11-14 04:42:09.435	2
74	62	4	6900.000000000000000000000000000000	1	2026-11-17 10:55:14.452	3
75	18	2	9100.000000000000000000000000000000	1	2026-11-17 10:55:15.365	3
76	13	6	11400.000000000000000000000000000000	1	2026-11-17 10:55:16.274	3
77	63	1	6000.000000000000000000000000000000	1	2026-11-17 11:36:37.322	\N
78	64	1	1300.000000000000000000000000000000	1	2026-11-17 11:37:59.99	\N
79	65	6	60.000000000000000000000000000000	1	2026-11-17 11:39:40.282	\N
80	66	5	16596.000000000000000000000000000000	1	2026-11-19 08:43:35.686	\N
81	67	2	16786.000000000000000000000000000000	1	2026-11-19 08:46:23.817	\N
82	68	2	13410.000000000000000000000000000000	1	2026-11-19 09:54:45.629	\N
83	61	1	12500.000000000000000000000000000000	1	2026-11-19 09:56:18.928	\N
84	69	4	550.000000000000000000000000000000	1	2026-11-19 09:58:33.306	\N
85	70	2	400.000000000000000000000000000000	1	2026-11-19 09:59:51.229	\N
86	71	2	7150.000000000000000000000000000000	1	2026-11-19 10:15:40.705	\N
87	72	1	6700.000000000000000000000000000000	1	2026-11-19 10:17:07.353	\N
88	73	1	20600.000000000000000000000000000000	1	2026-11-19 10:24:26.363	\N
89	74	1	15318.000000000000000000000000000000	1	2026-11-19 11:28:31.545	\N
90	75	1	15929.000000000000000000000000000000	1	2026-11-19 11:30:31.402	\N
91	76	1	17485.000000000000000000000000000000	1	2026-11-19 11:32:48.834	\N
92	77	1	14340.000000000000000000000000000000	1	2026-11-19 11:34:34.97	\N
93	78	1	10498.000000000000000000000000000000	1	2026-11-19 11:37:37.392	\N
94	79	1	7638.000000000000000000000000000000	1	2026-11-19 11:39:27.188	\N
95	80	2	12800.000000000000000000000000000000	1	2026-11-19 11:40:56.551	\N
96	72	1	6700.000000000000000000000000000000	1	2026-11-19 11:42:11.541	\N
97	81	1	7000.000000000000000000000000000000	1	2026-11-19 11:43:51.706	\N
98	44	2	5300.000000000000000000000000000000	1	2026-11-19 11:45:01.408	\N
99	44	1	5300.000000000000000000000000000000	1	2026-11-19 11:45:18.813	\N
100	82	3	5300.000000000000000000000000000000	1	2026-11-19 11:46:19.225	\N
101	83	2	7300.000000000000000000000000000000	1	2026-11-19 11:49:17.252	\N
102	84	1	5600.000000000000000000000000000000	1	2026-11-19 12:00:26.954	\N
103	85	1	5600.000000000000000000000000000000	1	2026-11-19 12:01:06.916	\N
104	54	1	6800.000000000000000000000000000000	1	2026-11-19 12:02:46.443	\N
105	86	2	4500.000000000000000000000000000000	1	2026-11-19 12:06:15.556	\N
106	87	2	1500.000000000000000000000000000000	1	2026-11-19 12:09:01.518	\N
107	88	1	5093.000000000000000000000000000000	1	2026-11-19 12:18:23.192	\N
108	89	1	8410.000000000000000000000000000000	1	2026-11-19 12:19:48.041	\N
109	90	7	2200.000000000000000000000000000000	1	2026-11-19 12:23:27.622	\N
110	91	2	6800.000000000000000000000000000000	1	2026-11-19 12:24:56.774	\N
111	92	5	3400.000000000000000000000000000000	1	2026-11-19 12:26:21.945	\N
112	93	2	3800.000000000000000000000000000000	1	2026-11-19 12:28:33.263	\N
113	94	3	5500.000000000000000000000000000000	1	2026-11-19 12:29:55.147	\N
114	1	2	12000.000000000000000000000000000000	1	2026-11-19 14:51:59.367	4
115	95	1	18500.000000000000000000000000000000	1	2026-11-19 14:52:00.259	4
116	96	8	1400.000000000000000000000000000000	1	2026-11-20 05:17:46.117	5
117	97	4	1410.000000000000000000000000000000	1	2026-11-20 05:17:47.022	5
118	98	4	1989.990000000000000000000000000000	1	2026-11-20 05:17:47.921	5
119	99	4	1989.990000000000000000000000000000	1	2026-11-20 05:17:48.821	5
120	100	4	2449.990000000000000000000000000000	1	2026-11-20 05:17:49.719	5
121	101	2	5900.000000000000000000000000000000	1	2026-11-20 05:17:50.618	5
122	102	2	6599.990000000000000000000000000000	1	2026-11-20 05:17:51.515	5
123	103	2	5700.000000000000000000000000000000	1	2026-11-20 05:17:52.414	5
124	104	6	1897.440000000000000000000000000000	1	2026-11-20 05:17:53.312	5
125	105	2	4399.920000000000000000000000000000	1	2026-11-20 05:17:54.211	5
126	42	2	6726.000000000000000000000000000000	1	2026-11-20 05:22:12.389	6
127	106	2	200.000000000000000000000000000000	1	2026-11-20 05:22:13.263	6
128	107	2	300.000000000000000000000000000000	1	2026-11-20 05:22:14.137	6
129	108	5	2600.000000000000000000000000000000	1	2026-11-20 07:21:42.287	7
130	108	5	2300.000000000000000000000000000000	1	2026-11-20 07:21:43.183	7
131	109	2	8600.000000000000000000000000000000	1	2026-11-20 07:41:48.651	\N
132	110	1	23500.000000000000000000000000000000	1	2026-11-20 08:02:03.35	\N
133	111	1	8500.000000000000000000000000000000	1	2026-11-20 08:04:23.37	\N
134	112	1	3000.000000000000000000000000000000	1	2026-11-20 08:10:01.958	\N
135	113	1	26500.000000000000000000000000000000	1	2026-11-20 08:20:36.603	\N
136	114	2	8800.000000000000000000000000000000	1	2026-11-20 08:55:28.538	\N
137	115	1	7800.000000000000000000000000000000	1	2026-11-20 08:56:23.203	\N
138	59	4	5446.000000000000000000000000000000	1	2026-11-20 08:57:45.721	\N
139	116	4	5600.000000000000000000000000000000	1	2026-11-20 08:58:28.507	\N
140	51	1	7500.000000000000000000000000000000	1	2026-11-20 10:05:22.321	\N
141	51	1	7500.000000000000000000000000000000	1	2026-11-20 10:06:00.614	\N
142	74	1	16899.000000000000000000000000000000	1	2026-11-21 05:50:13.693	8
143	66	1	16985.000000000000000000000000000000	1	2026-11-21 05:50:14.594	8
144	54	2	7350.000000000000000000000000000000	1	2026-11-21 05:52:39.13	9
145	117	10	1350.000000000000000000000000000000	1	2026-11-21 11:12:39.574	\N
146	110	1	23500.000000000000000000000000000000	1	2026-11-22 04:12:27.787	10
147	118	4	5000.000000000000000000000000000000	1	2026-11-22 04:12:28.676	10
148	119	1	8750.000000000000000000000000000000	1	2026-11-22 04:12:29.56	10
149	111	1	8150.000000000000000000000000000000	1	2026-11-22 04:12:30.442	10
150	72	1	6250.000000000000000000000000000000	1	2026-11-22 04:12:31.325	10
151	109	2	8600.000000000000000000000000000000	1	2026-11-22 04:12:32.208	10
152	30	2	7500.000000000000000000000000000000	1	2026-11-22 04:28:22.426	11
153	120	24	300.000000000000000000000000000000	1	2026-11-22 05:58:08.765	\N
154	107	18	300.000000000000000000000000000000	1	2026-11-22 06:28:15.812	\N
155	121	1	33700.000000000000000000000000000000	1	2026-11-22 06:44:14.921	\N
156	122	1	8700.000000000000000000000000000000	1	2026-11-22 08:55:50.34	\N
157	123	3	400.000000000000000000000000000000	1	2026-11-22 09:36:09.005	\N
158	125	1	18500.000000000000000000000000000000	1	2026-11-22 11:01:16.93	\N
159	73	1	20600.000000000000000000000000000000	1	2026-11-22 11:01:26.951	\N
160	71	1	7150.000000000000000000000000000000	1	2026-11-22 11:01:53.517	\N
161	59	1	5446.000000000000000000000000000000	1	2026-11-22 11:02:17.677	\N
162	4	6	16500.000000000000000000000000000000	1	2026-11-23 10:33:04.89	12
163	126	10	590.000000000000000000000000000000	1	2026-11-24 09:19:33.143	13
164	127	20	590.000000000000000000000000000000	1	2026-11-24 09:19:34.038	13
165	60	24	430.000000000000000000000000000000	1	2026-11-24 09:19:34.93	13
166	128	5	1450.000000000000000000000000000000	1	2026-11-24 09:19:35.82	13
167	1	4	13000.000000000000000000000000000000	1	2026-11-25 04:40:14.934	14
168	129	1	13000.000000000000000000000000000000	1	2026-11-25 04:40:15.819	14
169	130	1	17300.000000000000000000000000000000	1	2026-11-25 06:54:06.348	\N
170	14	2	11900.000000000000000000000000000000	1	2026-11-26 05:16:29.752	15
171	13	3	11300.000000000000000000000000000000	1	2026-11-26 05:16:30.666	15
172	17	3	10000.000000000000000000000000000000	1	2026-11-26 05:16:31.573	15
173	18	3	8900.000000000000000000000000000000	1	2026-11-26 05:16:32.48	15
174	16	1	10900.000000000000000000000000000000	1	2026-11-26 05:16:33.386	15
175	95	2	18500.000000000000000000000000000000	1	2026-11-27 04:31:46.459	16
176	129	2	13000.000000000000000000000000000000	1	2026-11-27 04:31:47.325	16
177	1	1	12000.000000000000000000000000000000	1	2026-11-27 04:31:48.183	16
178	73	1	20575.000000000000000000000000000000	1	2026-11-27 08:24:53.968	17
179	131	1	18660.000000000000000000000000000000	1	2026-11-27 08:30:15.417	18
180	132	1	5929.000000000000000000000000000000	1	2026-11-27 08:30:16.306	18
181	133	1	1700.000000000000000000000000000000	1	2026-11-27 13:58:34.397	\N
182	133	1	1700.000000000000000000000000000000	1	2026-11-27 14:33:38.135	\N
183	7	3	22000.000000000000000000000000000000	1	2026-11-28 04:39:42.961	19
184	6	2	15500.000000000000000000000000000000	1	2026-11-28 04:39:43.857	19
185	83	2	7500.000000000000000000000000000000	1	2026-11-28 04:39:44.749	19
186	51	2	7850.000000000000000000000000000000	1	2026-11-28 04:39:45.64	19
187	44	1	5250.000000000000000000000000000000	1	2026-11-28 04:39:46.531	19
188	134	1	9500.000000000000000000000000000000	1	2026-11-28 04:39:47.421	19
189	135	1	3500.000000000000000000000000000000	1	2026-11-28 04:39:48.312	19
190	136	1	8400.000000000000000000000000000000	1	2026-11-28 07:01:00.189	\N
191	137	5	1100.000000000000000000000000000000	1	2026-11-28 08:19:24.604	\N
192	136	1	8400.000000000000000000000000000000	1	2026-11-28 08:22:39.539	\N
193	63	1	6000.000000000000000000000000000000	1	2026-11-28 08:23:18.29	\N
194	46	1	9200.000000000000000000000000000000	1	2026-11-29 11:10:08.55	\N
195	141	1	15770.250000000000000000000000000000	1	2026-11-29 11:11:07.933	\N
196	141	1	15770.250000000000000000000000000000	1	2026-11-29 12:27:07.347	\N
197	142	3	15800.000000000000000000000000000000	1	2026-11-29 12:30:34.425	\N
198	141	1	15770.250000000000000000000000000000	1	2026-11-29 12:31:15.329	\N
199	143	2	17100.000000000000000000000000000000	1	2026-11-29 12:33:09.821	\N
200	144	1	17100.000000000000000000000000000000	1	2026-11-29 13:50:34.53	\N
201	145	2	18300.000000000000000000000000000000	1	2026-11-29 13:53:29.858	\N
202	146	2	18200.000000000000000000000000000000	1	2026-11-29 13:54:46.383	\N
203	147	1	18200.000000000000000000000000000000	1	2026-11-29 13:56:27.763	\N
204	148	1	18900.000000000000000000000000000000	1	2026-11-29 13:57:52.112	\N
205	149	2	19500.000000000000000000000000000000	1	2026-11-29 13:59:36.179	\N
206	140	1	19000.000000000000000000000000000000	1	2026-11-29 14:00:36.92	\N
207	150	3	19300.000000000000000000000000000000	1	2026-11-29 14:03:15.017	\N
208	151	1	19500.000000000000000000000000000000	1	2026-11-29 14:05:25.191	\N
209	152	2	19500.000000000000000000000000000000	1	2026-11-29 14:07:56.339	\N
210	153	1	19500.000000000000000000000000000000	1	2026-11-29 14:09:20.809	\N
211	154	2	26500.000000000000000000000000000000	1	2026-11-29 14:11:41.446	\N
212	155	2	13800.000000000000000000000000000000	1	2026-11-29 14:15:41.938	\N
213	30	6	7500.000000000000000000000000000000	1	2026-11-30 04:40:16.741	20
214	56	2	2820.000000000000000000000000000000	1	2026-11-30 04:46:54.332	21
215	87	2	2060.000000000000000000000000000000	1	2026-11-30 04:46:55.206	21
216	86	2	4500.000000000000000000000000000000	1	2026-11-30 04:46:56.08	21
217	64	4	1370.000000000000000000000000000000	1	2026-11-30 04:46:56.954	21
218	156	1	12500.000000000000000000000000000000	1	2026-11-30 06:22:57.081	\N
219	27	2	17000.000000000000000000000000000000	1	2026-11-30 07:38:55.788	\N
220	157	2	10910.020000000000000000000000000000	1	2026-11-30 10:12:09.995	\N
221	158	2	13415.640000000000000000000000000000	1	2026-11-30 10:13:35.422	\N
222	159	1	26300.000000000000000000000000000000	1	2026-11-30 10:25:34.029	\N
223	160	1	20600.000000000000000000000000000000	1	2026-11-30 10:27:01.455	\N
224	161	1	30000.000000000000000000000000000000	1	2026-11-30 10:28:49.401	\N
225	162	1	11500.000000000000000000000000000000	1	2026-11-30 10:31:27.326	\N
226	107	50	350.000000000000000000000000000000	1	2026-11-30 12:17:17.89	22
227	163	1	10000.000000000000000000000000000000	1	2026-12-01 05:48:32.534	\N
228	9	8	9800.000000000000000000000000000000	1	2026-12-01 07:12:50.529	23
229	46	2	9200.000000000000000000000000000000	1	2026-12-01 09:02:11.251	24
230	164	2	2150.000000000000000000000000000000	1	2026-12-01 09:02:12.174	24
231	1	5	12000.000000000000000000000000000000	1	2026-12-02 04:32:55.532	25
232	51	3	7850.000000000000000000000000000000	1	2026-12-02 04:35:06.859	26
233	83	1	7500.000000000000000000000000000000	1	2026-12-02 04:35:07.749	26
234	44	2	5250.000000000000000000000000000000	1	2026-12-02 04:35:08.639	26
235	82	2	5000.000000000000000000000000000000	1	2026-12-02 04:35:09.533	26
236	82	30	320.000000000000000000000000000000	1	2026-12-02 04:46:54.295	27
237	165	10	250.000000000000000000000000000000	1	2026-12-02 04:46:55.15	27
238	124	1	11100.000000000000000000000000000000	1	2026-12-02 05:57:05.984	28
239	107	1	350.000000000000000000000000000000	1	2026-12-02 05:57:06.886	28
240	106	1	250.000000000000000000000000000000	1	2026-12-02 05:57:07.778	28
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, name, username, email, password_hash, role, is_active, created_at) FROM stdin;
1	Owner	admin	\N	$2b$10$8NMMWxyfoJf/9FCsS9Ak3erJ6D4KbgRZGjAC.gu1ja2ipYhZv9sz2	owner	t	2026-11-04 11:37:24.864
2	Staff Member	staff	\N	$2b$10$wvmdmUdY24hvwzJcWeJc/euhlM3cYltNmY.I/gi.TpBFIaHvaB72m	staff	t	2026-11-04 11:37:25.129
\.


--
-- Data for Name: vendors; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.vendors (id, name, phone, address, gstin, is_active, created_at, updated_at) FROM stdin;
1	GANPAT JI MODI BED	8094228254	MODI	\N	t	2026-11-07 08:07:45.194	2026-11-07 08:07:45.194
2	HAPPY LIFE FURNITURE	9887075739	\N	\N	t	2026-11-14 04:42:06.48	2026-11-14 04:42:06.48
3	GUJARAT FURNITURE	9737118538	\N	\N	t	2026-11-17 10:55:12.394	2026-11-17 10:55:12.394
4	UDAIPUR SALES AGENCY	9413665664	UDAIPUR	\N	t	2026-11-20 05:17:39.567	2026-11-20 05:17:39.567
5	KESHAV SALES REFRESH	9414164061	UDAIPUR	\N	t	2026-11-20 05:22:09.549	2026-11-20 05:22:09.549
6	CHOHAN FURNIUTE FOLD BED	8118837438	\N	\N	t	2026-11-20 07:21:39.597	2026-11-20 07:21:39.597
7	JANGID & CO	9829176087	UDAIPUR	\N	t	2026-11-21 05:50:11.668	2026-11-21 05:50:11.668
8	JAI SHREE SIDHI VINAYAK DISTRI	7014741567	UDAIPUR	\N	t	2026-11-21 05:52:37.186	2026-11-21 05:52:37.186
9	MAHALAXMI FURNITRE	8005765992	BHILWADA	\N	t	2026-11-22 04:12:24.67	2026-11-22 04:12:24.67
10	KALIASH JI	6551644666	\N	\N	t	2026-11-22 04:28:20.336	2026-11-22 04:28:20.336
11	SENRISE CHAIR	9460741230	UDAIPUR	\N	t	2026-11-24 09:19:29.786	2026-11-24 09:19:29.786
12	PANCHA MUCHI FURNIRURE	9950480003	BHILWADA	\N	t	2026-11-25 04:40:12.502	2026-11-25 04:40:12.502
13	GN FURNITURE	7737431169	B	\N	t	2026-11-27 04:31:44.505	2026-11-27 04:31:44.505
14	ANANT ENTERPRISE	5545555555	UDAIPUR	\N	t	2026-11-27 08:24:51.913	2026-11-27 08:24:51.913
15	SHIVAM ELECTRONICS	9413238575	UDAIPUR	\N	t	2026-11-27 08:30:12.524	2026-11-27 08:30:12.524
16	GOVIND JI KAMLBE BEDSHEET	0000000000	UDAIPUR	\N	t	2026-11-30 12:17:15.925	2026-11-30 12:17:15.925
17	JAINICOM ITEL TV	9829394141	UDAIPUR	\N	t	2026-12-01 09:02:08.697	2026-12-01 09:02:08.697
18	BAJOT BHILWADA	6661545444	B	\N	t	2026-12-02 04:46:51.948	2026-12-02 04:46:51.948
\.


--
-- Data for Name: whatsapp_audit_logs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.whatsapp_audit_logs (id, bill_id, bill_number, event, details, created_at) FROM stdin;
1	1	1	WhatsApp Queued	Invoice PDF delivery queued for RAMESH JI AHIR (9887075739)	2026-11-05 04:28:06.564
2	1	1	WhatsApp Attempted	Attempting to send PDF to RAMESH JI AHIR (9887075739)	2026-11-05 04:28:07.479
3	1	1	WhatsApp Failed	Delivery failed to 9887075739. Reason: WhatsApp service not configured or disconnected	2026-11-05 04:28:08.164
4	2	2	WhatsApp Queued	Invoice PDF delivery queued for GOVING JI PRAJAPT (7976717004)	2026-11-05 06:05:04.475
5	2	2	WhatsApp Attempted	Attempting to send PDF to GOVING JI PRAJAPT (7976717004)	2026-11-05 06:05:05.37
6	2	2	WhatsApp Failed	Delivery failed to 7976717004. Reason: WhatsApp service not configured or disconnected	2026-11-05 06:05:06.044
7	3	ADB-2026-0001	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-05 06:39:14.374
8	3	FURN-2026-0003	WhatsApp Queued	Invoice PDF delivery queued for KISHAN LAL JI MENARIA (7738566584)	2026-11-05 06:39:16.917
9	3	FURN-2026-0003	WhatsApp Attempted	Attempting to send PDF to KISHAN LAL JI MENARIA (7738566584)	2026-11-05 06:39:17.822
10	3	FURN-2026-0003	WhatsApp Failed	Delivery failed to 7738566584. Reason: WhatsApp service not configured or disconnected	2026-11-05 06:39:18.502
11	4	4	WhatsApp Queued	Invoice PDF delivery queued for BHARAT JI GAYRI (6375051249)	2026-11-05 08:12:12.758
12	4	4	WhatsApp Attempted	Attempting to send PDF to BHARAT JI GAYRI (6375051249)	2026-11-05 08:12:13.663
13	4	4	WhatsApp Failed	Delivery failed to 6375051249. Reason: WhatsApp service not configured or disconnected	2026-11-05 08:12:14.34
14	4	4	WhatsApp Queued	Invoice PDF delivery queued for Bharat Ji Gayri (6375051249)	2026-11-05 08:13:48.186
15	4	4	WhatsApp Attempted	Attempting to send PDF to Bharat Ji Gayri (6375051249)	2026-11-05 08:13:49.099
16	4	4	WhatsApp Failed	Delivery failed to 6375051249. Reason: WhatsApp service not configured or disconnected	2026-11-05 08:13:49.785
17	4	4	WhatsApp Queued	Invoice PDF delivery queued for Bharat Ji Gayri (6375051249)	2026-11-05 08:14:59.538
18	4	4	WhatsApp Attempted	Attempting to send PDF to Bharat Ji Gayri (6375051249)	2026-11-05 08:15:00.427
19	4	4	WhatsApp Failed	Delivery failed to 6375051249. Reason: WhatsApp service not configured or disconnected	2026-11-05 08:15:01.094
20	5	5	WhatsApp Queued	Invoice PDF delivery queued for SHIV PAL JI (9887075739)	2026-11-05 08:25:57.258
21	5	5	WhatsApp Attempted	Attempting to send PDF to SHIV PAL JI (9887075739)	2026-11-05 08:25:58.152
22	5	5	WhatsApp Failed	Delivery failed to 9887075739. Reason: WhatsApp service not configured or disconnected	2026-11-05 08:25:58.824
23	6	6	WhatsApp Queued	Invoice PDF delivery queued for KANIYA LAL JI (9784388582)	2026-11-05 10:41:43.688
24	6	6	WhatsApp Attempted	Attempting to send PDF to KANIYA LAL JI (9784388582)	2026-11-05 10:41:44.552
25	6	6	WhatsApp Failed	Delivery failed to 9784388582. Reason: WhatsApp service not configured or disconnected	2026-11-05 10:41:45.199
26	7	7	WhatsApp Queued	Invoice PDF delivery queued for SHIVAM FURNITURE (8347463236)	2026-11-05 10:58:33.272
27	7	7	WhatsApp Attempted	Attempting to send PDF to SHIVAM FURNITURE (8347463236)	2026-11-05 10:58:34.144
28	7	7	WhatsApp Failed	Delivery failed to 8347463236. Reason: WhatsApp service not configured or disconnected	2026-11-05 10:58:34.8
29	8	8	WhatsApp Queued	Invoice PDF delivery queued for PRAMILA KUMARI JI REGAR (9509214036)	2026-11-05 12:00:08.955
30	8	8	WhatsApp Attempted	Attempting to send PDF to PRAMILA KUMARI JI REGAR (9509214036)	2026-11-05 12:00:09.837
31	8	8	WhatsApp Failed	Delivery failed to 9509214036. Reason: WhatsApp service not configured or disconnected	2026-11-05 12:00:10.499
32	9	ADB-2026-0002	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-05 12:49:25.464
33	9	FURN-2026-0009	WhatsApp Queued	Invoice PDF delivery queued for PUSHKAR JI  (8107663461)	2026-11-05 12:49:27.482
34	9	FURN-2026-0009	WhatsApp Attempted	Attempting to send PDF to PUSHKAR JI  (8107663461)	2026-11-05 12:49:28.389
35	9	FURN-2026-0009	WhatsApp Failed	Delivery failed to 8107663461. Reason: WhatsApp service not configured or disconnected	2026-11-05 12:49:29.069
36	10	10	WhatsApp Queued	Invoice PDF delivery queued for YOGESH JI SUTHAR (9799828806)	2026-11-06 06:17:41.987
37	10	10	WhatsApp Attempted	Attempting to send PDF to YOGESH JI SUTHAR (9799828806)	2026-11-06 06:17:42.92
38	10	10	WhatsApp Failed	Delivery failed to 9799828806. Reason: WhatsApp service not configured or disconnected	2026-11-06 06:17:43.613
39	11	11	WhatsApp Queued	Invoice PDF delivery queued for VINOD JI HARIJAN (9664388837)	2026-11-06 08:16:23.92
40	11	11	WhatsApp Attempted	Attempting to send PDF to VINOD JI HARIJAN (9664388837)	2026-11-06 08:16:24.819
41	11	11	WhatsApp Failed	Delivery failed to 9664388837. Reason: WhatsApp service not configured or disconnected	2026-11-06 08:16:25.487
42	12	12	WhatsApp Queued	Invoice PDF delivery queued for UMESH JI DAS (9785928018)	2026-11-06 08:43:11.671
43	12	12	WhatsApp Attempted	Attempting to send PDF to UMESH JI DAS (9785928018)	2026-11-06 08:43:12.549
44	12	12	WhatsApp Failed	Delivery failed to 9785928018. Reason: WhatsApp service not configured or disconnected	2026-11-06 08:43:13.206
45	13	13	WhatsApp Queued	Invoice PDF delivery queued for SANKAR LAL JI SUTHAR (9751739452)	2026-11-06 09:40:12.787
46	13	13	WhatsApp Attempted	Attempting to send PDF to SANKAR LAL JI SUTHAR (9751739452)	2026-11-06 09:40:13.719
47	13	13	WhatsApp Failed	Delivery failed to 9751739452. Reason: WhatsApp service not configured or disconnected	2026-11-06 09:40:14.407
48	14	14	WhatsApp Queued	Invoice PDF delivery queued for BHAGIRTH JI PUSHRNA (9352668643)	2026-11-06 10:00:17.913
49	14	14	WhatsApp Attempted	Attempting to send PDF to BHAGIRTH JI PUSHRNA (9352668643)	2026-11-06 10:00:18.812
50	14	14	WhatsApp Failed	Delivery failed to 9352668643. Reason: WhatsApp service not configured or disconnected	2026-11-06 10:00:19.621
51	15	15	WhatsApp Queued	Invoice PDF delivery queued for UDAI LAL JI (9521883401)	2026-11-06 13:25:12.099
52	15	15	WhatsApp Attempted	Attempting to send PDF to UDAI LAL JI (9521883401)	2026-11-06 13:25:12.953
53	15	15	WhatsApp Failed	Delivery failed to 9521883401. Reason: WhatsApp service not configured or disconnected	2026-11-06 13:25:13.591
54	0	PUR-2026-0001	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-07 08:08:03.586
55	16	16	WhatsApp Queued	Invoice PDF delivery queued for KUSHAL JAT (8890867828)	2026-11-07 08:41:50.176
56	16	16	WhatsApp Attempted	Attempting to send PDF to KUSHAL JAT (8890867828)	2026-11-07 08:41:51.056
57	16	16	WhatsApp Failed	Delivery failed to 8890867828. Reason: WhatsApp service not configured or disconnected	2026-11-07 08:41:51.714
58	17	17	WhatsApp Queued	Invoice PDF delivery queued for BHERU LAL JI (9909024370)	2026-11-07 11:43:12.645
59	17	17	WhatsApp Attempted	Attempting to send PDF to BHERU LAL JI (9909024370)	2026-11-07 11:43:13.57
60	17	17	WhatsApp Failed	Delivery failed to 9909024370. Reason: WhatsApp service not configured or disconnected	2026-11-07 11:43:14.262
61	18	18	WhatsApp Queued	Invoice PDF delivery queued for VIKASH JI AHIR (8955793746)	2026-11-07 12:29:48.649
62	18	18	WhatsApp Attempted	Attempting to send PDF to VIKASH JI AHIR (8955793746)	2026-11-07 12:29:49.529
63	18	18	WhatsApp Failed	Delivery failed to 8955793746. Reason: WhatsApp service not configured or disconnected	2026-11-07 12:29:50.187
64	19	19	WhatsApp Queued	Invoice PDF delivery queued for kamledra ji (9928152270)	2026-11-08 08:13:33.896
65	19	19	WhatsApp Attempted	Attempting to send PDF to kamledra ji (9928152270)	2026-11-08 08:13:34.813
66	19	19	WhatsApp Failed	Delivery failed to 9928152270. Reason: WhatsApp service not configured or disconnected	2026-11-08 08:13:35.54
67	9	FURN-2026-0009	WhatsApp Queued	Invoice PDF delivery queued for PUSHKAR JI (8107663461)	2026-11-08 08:21:07.7
68	9	FURN-2026-0009	WhatsApp Attempted	Attempting to send PDF to PUSHKAR JI (8107663461)	2026-11-08 08:21:08.587
69	9	FURN-2026-0009	WhatsApp Failed	Delivery failed to 8107663461. Reason: WhatsApp service not configured or disconnected	2026-11-08 08:21:09.253
70	20	20	WhatsApp Queued	Invoice PDF delivery queued for SAMBHU SINGH JI (9829677261)	2026-11-08 09:40:02.444
71	20	20	WhatsApp Attempted	Attempting to send PDF to SAMBHU SINGH JI (9829677261)	2026-11-08 09:40:03.315
72	20	20	WhatsApp Failed	Delivery failed to 9829677261. Reason: WhatsApp service not configured or disconnected	2026-11-08 09:40:03.963
73	21	21	WhatsApp Queued	Invoice PDF delivery queued for BAGDHI LAL JI (7014805387)	2026-11-08 10:12:07.2
74	21	21	WhatsApp Attempted	Attempting to send PDF to BAGDHI LAL JI (7014805387)	2026-11-08 10:12:08.092
75	21	21	WhatsApp Failed	Delivery failed to 7014805387. Reason: WhatsApp service not configured or disconnected	2026-11-08 10:12:08.759
76	22	ADB-2026-0003	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-09 07:50:21.636
77	22	FURN-2026-0022	WhatsApp Queued	Invoice PDF delivery queued for VIKARAM CHARND JI  (8740945077)	2026-11-09 07:50:23.823
78	22	FURN-2026-0022	WhatsApp Attempted	Attempting to send PDF to VIKARAM CHARND JI  (8740945077)	2026-11-09 07:50:24.736
79	22	FURN-2026-0022	WhatsApp Failed	Delivery failed to 8740945077. Reason: WhatsApp service not configured or disconnected	2026-11-09 07:50:25.423
80	0	ADB-2026-0002	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-09 08:33:49.877
81	23	23	WhatsApp Queued	Invoice PDF delivery queued for MANOJ JI CHOUBISA (9660397141)	2026-11-09 09:24:52.158
82	23	23	WhatsApp Attempted	Attempting to send PDF to MANOJ JI CHOUBISA (9660397141)	2026-11-09 09:24:53.066
83	23	23	WhatsApp Failed	Delivery failed to 9660397141. Reason: WhatsApp service not configured or disconnected	2026-11-09 09:24:53.741
84	24	24	WhatsApp Queued	Invoice PDF delivery queued for JORAWAR SINGH JI (8769741661)	2026-11-09 10:11:18.753
85	24	24	WhatsApp Attempted	Attempting to send PDF to JORAWAR SINGH JI (8769741661)	2026-11-09 10:11:19.631
86	24	24	WhatsApp Failed	Delivery failed to 8769741661. Reason: WhatsApp service not configured or disconnected	2026-11-09 10:11:20.286
87	25	25	WhatsApp Queued	Invoice PDF delivery queued for BHERU SINGH JI (9929776519)	2026-11-09 11:03:41.194
88	25	25	WhatsApp Attempted	Attempting to send PDF to BHERU SINGH JI (9929776519)	2026-11-09 11:03:42.105
89	25	25	WhatsApp Failed	Delivery failed to 9929776519. Reason: WhatsApp service not configured or disconnected	2026-11-09 11:03:42.783
90	26	26	WhatsApp Queued	Invoice PDF delivery queued for BHAWAS JI CHOUBISA (9214856067)	2026-11-10 08:56:14.433
91	26	26	WhatsApp Attempted	Attempting to send PDF to BHAWAS JI CHOUBISA (9214856067)	2026-11-10 08:56:15.345
92	26	26	WhatsApp Failed	Delivery failed to 9214856067. Reason: WhatsApp service not configured or disconnected	2026-11-10 08:56:16.028
93	27	27	WhatsApp Queued	Invoice PDF delivery queued for BHURA LAL JI (7689969446)	2026-11-10 09:51:50.002
94	27	27	WhatsApp Attempted	Attempting to send PDF to BHURA LAL JI (7689969446)	2026-11-10 09:51:50.917
95	27	27	WhatsApp Failed	Delivery failed to 7689969446. Reason: WhatsApp service not configured or disconnected	2026-11-10 09:51:51.6
96	28	28	WhatsApp Queued	Invoice PDF delivery queued for BALVEER SINGH JI (7976516593)	2026-11-10 10:07:00.088
97	28	28	WhatsApp Attempted	Attempting to send PDF to BALVEER SINGH JI (7976516593)	2026-11-10 10:07:00.979
98	28	28	WhatsApp Failed	Delivery failed to 7976516593. Reason: WhatsApp service not configured or disconnected	2026-11-10 10:07:01.649
99	29	29	WhatsApp Queued	Invoice PDF delivery queued for BHOTH LAL JI JAT (7600133835)	2026-11-10 10:56:49.906
100	29	29	WhatsApp Attempted	Attempting to send PDF to BHOTH LAL JI JAT (7600133835)	2026-11-10 10:56:50.803
101	29	29	WhatsApp Failed	Delivery failed to 7600133835. Reason: WhatsApp service not configured or disconnected	2026-11-10 10:56:51.473
102	30	30	WhatsApp Queued	Invoice PDF delivery queued for KRISH (9887075739)	2026-11-10 11:07:09.221
103	30	30	WhatsApp Attempted	Attempting to send PDF to KRISH (9887075739)	2026-11-10 11:07:10.116
104	30	30	WhatsApp Failed	Delivery failed to 9887075739. Reason: WhatsApp service not configured or disconnected	2026-11-10 11:07:10.789
105	31	ADB-2026-0004	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-10 11:57:01.596
106	31	FURN-2026-0031	WhatsApp Queued	Invoice PDF delivery queued for anurag ji (9950871984)	2026-11-10 11:57:04.236
107	31	FURN-2026-0031	WhatsApp Attempted	Attempting to send PDF to anurag ji (9950871984)	2026-11-10 11:57:05.208
108	31	FURN-2026-0031	WhatsApp Failed	Delivery failed to 9950871984. Reason: WhatsApp service not configured or disconnected	2026-11-10 11:57:05.892
109	32	ADB-2026-0005	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-10 12:14:09.832
110	32	FURN-2026-0032	WhatsApp Queued	Invoice PDF delivery queued for SURESH JI SUTHAR  (8003951602)	2026-11-10 12:14:12.081
111	32	FURN-2026-0032	WhatsApp Attempted	Attempting to send PDF to SURESH JI SUTHAR  (8003951602)	2026-11-10 12:14:12.978
112	32	FURN-2026-0032	WhatsApp Failed	Delivery failed to 8003951602. Reason: WhatsApp service not configured or disconnected	2026-11-10 12:14:13.653
113	33	33	WhatsApp Queued	Invoice PDF delivery queued for SHIV SINGH JI (7851028590)	2026-11-11 09:25:10.176
114	33	33	WhatsApp Attempted	Attempting to send PDF to SHIV SINGH JI (7851028590)	2026-11-11 09:25:11.084
115	33	33	WhatsApp Failed	Delivery failed to 7851028590. Reason: WhatsApp service not configured or disconnected	2026-11-11 09:25:11.76
116	34	34	WhatsApp Queued	Invoice PDF delivery queued for SOWAN KUWAR JI (9116870386)	2026-11-11 12:18:20.441
117	34	34	WhatsApp Attempted	Attempting to send PDF to SOWAN KUWAR JI (9116870386)	2026-11-11 12:18:21.377
118	34	34	WhatsApp Failed	Delivery failed to 9116870386. Reason: WhatsApp service not configured or disconnected	2026-11-11 12:18:22.076
119	35	35	WhatsApp Queued	Invoice PDF delivery queued for SANTHI LAL MEENA (9887075739)	2026-11-12 06:31:15.194
120	35	35	WhatsApp Attempted	Attempting to send PDF to SANTHI LAL MEENA (9887075739)	2026-11-12 06:31:16.198
121	35	35	WhatsApp Failed	Delivery failed to 9887075739. Reason: WhatsApp service not configured or disconnected	2026-11-12 06:31:16.851
122	36	36	WhatsApp Queued	Invoice PDF delivery queued for NANA LAL JI MENARIA (9887075739)	2026-11-14 07:30:13.563
123	36	36	WhatsApp Attempted	Attempting to send PDF to NANA LAL JI MENARIA (9887075739)	2026-11-14 07:30:14.432
124	36	36	WhatsApp Failed	Delivery failed to 9887075739. Reason: WhatsApp service not configured or disconnected	2026-11-14 07:30:15.08
125	37	37	WhatsApp Queued	Invoice PDF delivery queued for KISHAN JI VED (9887075739)	2026-11-15 10:17:01.368
126	37	37	WhatsApp Attempted	Attempting to send PDF to KISHAN JI VED (9887075739)	2026-11-15 10:17:02.253
127	37	37	WhatsApp Failed	Delivery failed to 9887075739. Reason: WhatsApp service not configured or disconnected	2026-11-15 10:17:02.914
128	38	38	WhatsApp Queued	Invoice PDF delivery queued for KISHAN JI (9351825135)	2026-11-16 07:25:26.167
129	38	38	WhatsApp Attempted	Attempting to send PDF to KISHAN JI (9351825135)	2026-11-16 07:25:27.024
130	38	38	WhatsApp Failed	Delivery failed to 9351825135. Reason: WhatsApp service not configured or disconnected	2026-11-16 07:25:27.663
131	39	39	WhatsApp Queued	Invoice PDF delivery queued for YASHWT JI SEN (9079964467)	2026-11-17 10:47:01.707
132	39	39	WhatsApp Attempted	Attempting to send PDF to YASHWT JI SEN (9079964467)	2026-11-17 10:47:02.616
133	39	39	WhatsApp Failed	Delivery failed to 9079964467. Reason: WhatsApp service not configured or disconnected	2026-11-17 10:47:03.295
134	0	ADB-2026-0004	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-17 10:48:32.901
135	0	PUR-2026-0003	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-17 10:55:28.236
136	40	40	WhatsApp Queued	Invoice PDF delivery queued for BHAWER LAL JI (9660563630)	2026-11-17 11:45:02.854
137	40	40	WhatsApp Attempted	Attempting to send PDF to BHAWER LAL JI (9660563630)	2026-11-17 11:45:03.752
138	40	40	WhatsApp Failed	Delivery failed to 9660563630. Reason: WhatsApp service not configured or disconnected	2026-11-17 11:45:04.423
139	22	FURN-2026-0022	WhatsApp Queued	Invoice PDF delivery queued for VIKARAM CHARND JI (8740945077)	2026-11-19 07:07:02.703
140	22	FURN-2026-0022	WhatsApp Attempted	Attempting to send PDF to VIKARAM CHARND JI (8740945077)	2026-11-19 07:07:03.584
141	22	FURN-2026-0022	WhatsApp Failed	Delivery failed to 8740945077. Reason: WhatsApp service not configured or disconnected	2026-11-19 07:07:04.238
142	0	ADB-2026-0003	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-19 07:07:12.186
143	32	FURN-2026-0032	WhatsApp Queued	Invoice PDF delivery queued for SURESH JI SUTHAR (8003951602)	2026-11-19 07:07:41.645
144	32	FURN-2026-0032	WhatsApp Attempted	Attempting to send PDF to SURESH JI SUTHAR (8003951602)	2026-11-19 07:07:42.532
145	32	FURN-2026-0032	WhatsApp Failed	Delivery failed to 8003951602. Reason: WhatsApp service not configured or disconnected	2026-11-19 07:07:43.198
146	0	ADB-2026-0005	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-19 07:07:53.99
147	41	41	WhatsApp Queued	Invoice PDF delivery queued for MOHAN JI MEGHWAL (9784421045)	2026-11-19 10:07:03.903
148	41	41	WhatsApp Attempted	Attempting to send PDF to MOHAN JI MEGHWAL (9784421045)	2026-11-19 10:07:04.842
149	41	41	WhatsApp Failed	Delivery failed to 9784421045. Reason: WhatsApp service not configured or disconnected	2026-11-19 10:07:05.543
150	42	ADB-2026-0006	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-19 10:22:36.826
151	42	FURN-2026-0042	WhatsApp Queued	Invoice PDF delivery queued for RATAN JI SINGH  (9929228336)	2026-11-19 10:22:39.118
152	42	FURN-2026-0042	WhatsApp Attempted	Attempting to send PDF to RATAN JI SINGH  (9929228336)	2026-11-19 10:22:40.048
153	42	FURN-2026-0042	WhatsApp Failed	Delivery failed to 9929228336. Reason: WhatsApp service not configured or disconnected	2026-11-19 10:22:40.747
154	43	43	WhatsApp Queued	Invoice PDF delivery queued for bhawer singh ji (9887075739)	2026-11-19 11:25:09.725
155	43	43	WhatsApp Attempted	Attempting to send PDF to bhawer singh ji (9887075739)	2026-11-19 11:25:10.598
156	43	43	WhatsApp Failed	Delivery failed to 9887075739. Reason: WhatsApp service not configured or disconnected	2026-11-19 11:25:11.254
157	44	44	WhatsApp Queued	Invoice PDF delivery queued for JAMANA LAL JI JANWA (9887075739)	2026-11-19 14:44:45.007
158	44	44	WhatsApp Attempted	Attempting to send PDF to JAMANA LAL JI JANWA (9887075739)	2026-11-19 14:44:45.909
159	44	44	WhatsApp Failed	Delivery failed to 9887075739. Reason: WhatsApp service not configured or disconnected	2026-11-19 14:44:46.582
160	0	PUR-2026-0004	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-19 14:52:59.488
161	31	FURN-2026-0031	WhatsApp Queued	Invoice PDF delivery queued for anurag ji (9950871984)	2026-11-19 14:59:05.204
162	31	FURN-2026-0031	WhatsApp Attempted	Attempting to send PDF to anurag ji (9950871984)	2026-11-19 14:59:06.139
163	31	FURN-2026-0031	WhatsApp Failed	Delivery failed to 9950871984. Reason: WhatsApp service not configured or disconnected	2026-11-19 14:59:06.842
164	24	24	WhatsApp Queued	Invoice PDF delivery queued for Jorawar Singh Ji (8769741661)	2026-11-19 15:00:01.484
165	24	24	WhatsApp Attempted	Attempting to send PDF to Jorawar Singh Ji (8769741661)	2026-11-19 15:00:02.391
166	24	24	WhatsApp Failed	Delivery failed to 8769741661. Reason: WhatsApp service not configured or disconnected	2026-11-19 15:00:03.069
167	0	PUR-2026-0006	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-20 05:22:29.39
168	45	45	WhatsApp Queued	Invoice PDF delivery queued for PREM JI MENARIA (8003949185)	2026-11-20 05:54:09.836
169	45	45	WhatsApp Attempted	Attempting to send PDF to PREM JI MENARIA (8003949185)	2026-11-20 05:54:10.775
170	45	45	WhatsApp Failed	Delivery failed to 8003949185. Reason: WhatsApp service not configured or disconnected	2026-11-20 05:54:11.478
171	0	PUR-2026-0007	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-20 07:22:00.958
172	46	ADB-2026-0007	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-20 07:47:34.48
173	46	FURN-2026-0046	WhatsApp Queued	Invoice PDF delivery queued for MUKESH JI KUMAR LAXKAR  (9928131384)	2026-11-20 07:47:37.033
174	46	FURN-2026-0046	WhatsApp Attempted	Attempting to send PDF to MUKESH JI KUMAR LAXKAR  (9928131384)	2026-11-20 07:47:37.923
175	46	FURN-2026-0046	WhatsApp Failed	Delivery failed to 9928131384. Reason: WhatsApp service not configured or disconnected	2026-11-20 07:47:38.59
176	47	ADB-2026-0008	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-20 08:07:17.181
332	0	ADB-2026-0019	WhatsApp Sent	Message successfully delivered to 9950239148	2026-11-24 09:40:50.982
177	47	FURN-2026-0047	WhatsApp Queued	Invoice PDF delivery queued for HUKUM SINGH JI  (6376195447)	2026-11-20 08:07:19.366
178	47	FURN-2026-0047	WhatsApp Attempted	Attempting to send PDF to HUKUM SINGH JI  (6376195447)	2026-11-20 08:07:20.251
179	47	FURN-2026-0047	WhatsApp Failed	Delivery failed to 6376195447. Reason: WhatsApp service not configured or disconnected	2026-11-20 08:07:20.915
180	48	ADB-2026-0009	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-20 08:15:52.765
181	48	FURN-2026-0048	WhatsApp Queued	Invoice PDF delivery queued for BHERU SINGH JI  (7568625312)	2026-11-20 08:15:54.727
182	48	FURN-2026-0048	WhatsApp Attempted	Attempting to send PDF to BHERU SINGH JI  (7568625312)	2026-11-20 08:15:55.613
183	48	FURN-2026-0048	WhatsApp Failed	Delivery failed to 7568625312. Reason: WhatsApp service not configured or disconnected	2026-11-20 08:15:56.278
184	49	ADB-2026-0010	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-20 08:26:24.704
185	49	ADB-2026-0010	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-20 08:26:51.068
186	49	FURN-2026-0049	WhatsApp Queued	Invoice PDF delivery queued for PUSHKAR JI MENARIA (7357782352)	2026-11-20 08:26:53.46
187	49	FURN-2026-0049	WhatsApp Attempted	Attempting to send PDF to PUSHKAR JI MENARIA (7357782352)	2026-11-20 08:26:54.378
188	49	FURN-2026-0049	WhatsApp Failed	Delivery failed to 7357782352. Reason: WhatsApp service not configured or disconnected	2026-11-20 08:26:55.068
189	50	ADB-2026-0011	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-20 08:39:05.629
190	50	FURN-2026-0050	WhatsApp Queued	Invoice PDF delivery queued for MITHU LAL JI  (8739890376)	2026-11-20 08:39:07.951
191	50	FURN-2026-0050	WhatsApp Attempted	Attempting to send PDF to MITHU LAL JI  (8739890376)	2026-11-20 08:39:08.858
192	50	FURN-2026-0050	WhatsApp Failed	Delivery failed to 8739890376. Reason: WhatsApp service not configured or disconnected	2026-11-20 08:39:09.538
193	51	ADB-2026-0012	WhatsApp Disabled	WHATSAPP_BOT_URL or WHATSAPP_API_KEY is not configured	2026-11-20 09:16:06.233
194	51	FURN-2026-0051	WhatsApp Queued	Invoice PDF delivery queued for MITUN JI GARG  (6367671518)	2026-11-20 09:16:08.675
195	51	FURN-2026-0051	WhatsApp Attempted	Attempting to send PDF to MITUN JI GARG  (6367671518)	2026-11-20 09:16:09.564
196	51	FURN-2026-0051	WhatsApp Failed	Delivery failed to 6367671518. Reason: WhatsApp service not configured or disconnected	2026-11-20 09:16:10.233
197	52	52	WhatsApp Queued	Invoice PDF delivery queued for DHUL CHAND JI (9784837118)	2026-11-20 10:09:01.416
198	52	52	WhatsApp Attempted	Attempting to send PDF to DHUL CHAND JI (9784837118)	2026-11-20 10:09:02.297
199	52	52	WhatsApp Failed	Delivery failed to 9784837118. Reason: WhatsApp service not configured or disconnected	2026-11-20 10:09:02.956
200	44	44	WhatsApp Queued	Invoice PDF delivery queued for Jamana Lal Ji Janwa (9887075739)	2026-11-20 12:05:05.191
201	44	44	WhatsApp Attempted	Attempting to send PDF to Jamana Lal Ji Janwa (9887075739)	2026-11-20 12:05:06.086
202	44	44	WhatsApp Sent	PDF delivered successfully to 9887075739	2026-11-20 12:05:10.033
203	53	ADB-2026-0013	WhatsApp Attempted	Dispatching to RAMESH JI MALI (8107799933)	2026-11-21 11:20:10.044
204	53	ADB-2026-0013	WhatsApp Failed	Failed to send to 8107799933. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-21 11:20:10.949
205	53	FURN-2026-0053	WhatsApp Queued	Invoice PDF delivery queued for RAMESH JI MALI (8107799933)	2026-11-21 11:20:13.895
206	53	FURN-2026-0053	WhatsApp Attempted	Attempting to send PDF to RAMESH JI MALI (8107799933)	2026-11-21 11:20:14.794
207	53	FURN-2026-0053	WhatsApp Failed	Delivery failed to 8107799933. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-21 11:20:15.671
208	54	54	WhatsApp Queued	Invoice PDF delivery queued for DASHRATH SINGH JI (9680178173)	2026-11-21 12:31:53.087
209	54	54	WhatsApp Attempted	Attempting to send PDF to DASHRATH SINGH JI (9680178173)	2026-11-21 12:31:54.027
210	54	54	WhatsApp Failed	Delivery failed to 9680178173. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-21 12:31:55.027
211	54	54	WhatsApp Queued	Invoice PDF delivery queued for Dashrath Singh Ji (9680178173)	2026-11-21 12:32:05.825
212	54	54	WhatsApp Attempted	Attempting to send PDF to Dashrath Singh Ji (9680178173)	2026-11-21 12:32:06.764
213	54	54	WhatsApp Failed	Delivery failed to 9680178173. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-21 12:32:07.711
214	54	54	WhatsApp Queued	Invoice PDF delivery queued for Dashrath Singh Ji (9680178173)	2026-11-21 12:33:08.251
215	54	54	WhatsApp Attempted	Attempting to send PDF to Dashrath Singh Ji (9680178173)	2026-11-21 12:33:09.161
216	54	54	WhatsApp Sent	PDF delivered successfully to 9680178173	2026-11-21 12:33:15.025
217	0	PUR-2026-0010	WhatsApp Attempted	Dispatching to MAHALAXMI FURNITRE (8005765992)	2026-11-22 04:13:35.473
218	0	PUR-2026-0010	WhatsApp Failed	Failed to send to 8005765992. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 04:13:36.045
219	0	PUR-2026-0011	WhatsApp Attempted	Dispatching to KALIASH JI (6551644666)	2026-11-22 04:28:40.324
220	0	PUR-2026-0011	WhatsApp Failed	Failed to send to 6551644666. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 04:28:40.93
221	51	FURN-2026-0051	WhatsApp Queued	Invoice PDF delivery queued for MITUN JI GARG (6367671518)	2026-11-22 04:56:49.757
222	51	FURN-2026-0051	WhatsApp Attempted	Attempting to send PDF to MITUN JI GARG (6367671518)	2026-11-22 04:56:50.684
223	51	FURN-2026-0051	WhatsApp Failed	Delivery failed to 6367671518. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 04:56:51.604
224	0	ADB-2026-0012	WhatsApp Attempted	Dispatching to MITUN JI GARG (6367671518)	2026-11-22 04:56:59.699
225	0	ADB-2026-0012	WhatsApp Failed	Failed to send to 6367671518. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 04:57:00.26
226	46	FURN-2026-0046	WhatsApp Queued	Invoice PDF delivery queued for MUKESH JI KUMAR LAXKAR (9928131384)	2026-11-22 04:57:34.107
227	46	FURN-2026-0046	WhatsApp Attempted	Attempting to send PDF to MUKESH JI KUMAR LAXKAR (9928131384)	2026-11-22 04:57:34.969
228	46	FURN-2026-0046	WhatsApp Failed	Delivery failed to 9928131384. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 04:57:35.826
229	46	ADB-2026-0007	WhatsApp Attempted	Dispatching to MUKESH JI KUMAR LAXKAR (9928131384)	2026-11-22 05:10:12.397
279	55	FURN-2026-0055	WhatsApp Queued	Invoice PDF delivery queued for VIJAYNDRA  KUMAR JI JHUTHWAT (9413094809)	2026-11-23 04:56:28.88
230	46	ADB-2026-0007	WhatsApp Failed	Failed to send to 9928131384. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 05:10:13.268
231	55	ADB-2026-0014	WhatsApp Attempted	Dispatching to VIJAYNDRA  KUMAR JI JHUTHWAT (9413094809)	2026-11-22 05:54:24.822
232	55	ADB-2026-0014	WhatsApp Failed	Failed to send to 9413094809. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 05:54:25.766
233	55	FURN-2026-0055	WhatsApp Queued	Invoice PDF delivery queued for VIJAYNDRA  KUMAR JI JHUTHWAT  (9413094809)	2026-11-22 05:54:29.467
234	55	FURN-2026-0055	WhatsApp Attempted	Attempting to send PDF to VIJAYNDRA  KUMAR JI JHUTHWAT  (9413094809)	2026-11-22 05:54:30.401
235	55	FURN-2026-0055	WhatsApp Failed	Delivery failed to 9413094809. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 05:54:31.343
236	55	ADB-2026-0014	WhatsApp Attempted	Dispatching to VIJAYNDRA  KUMAR JI JHUTHWAT (9413094809)	2026-11-22 06:04:52.523
237	55	ADB-2026-0014	WhatsApp Sent	Message successfully delivered to 9413094809	2026-11-22 06:05:07.783
238	56	56	WhatsApp Queued	Invoice PDF delivery queued for MANJU JI JAWAT (8279245976)	2026-11-22 06:46:11.505
239	56	56	WhatsApp Attempted	Attempting to send PDF to MANJU JI JAWAT (8279245976)	2026-11-22 06:46:12.369
240	56	56	WhatsApp Sent	PDF delivered successfully to 8279245976	2026-11-22 06:46:16.605
241	3	FURN-2026-0003	WhatsApp Queued	Invoice PDF delivery queued for KISHAN LAL JI MENARIA (7738566584)	2026-11-22 08:56:25.184
242	3	FURN-2026-0003	WhatsApp Attempted	Attempting to send PDF to KISHAN LAL JI MENARIA (7738566584)	2026-11-22 08:56:26.117
243	3	FURN-2026-0003	WhatsApp Failed	Delivery failed to 7738566584. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 08:56:27.039
244	57	ELEC-2026-0057	WhatsApp Queued	Invoice PDF delivery queued for KISHAN LAL JI MENARIA (7738566584)	2026-11-22 08:56:41.389
245	57	ELEC-2026-0057	WhatsApp Attempted	Attempting to send PDF to KISHAN LAL JI MENARIA (7738566584)	2026-11-22 08:56:42.238
246	57	ELEC-2026-0057	WhatsApp Failed	Delivery failed to 7738566584. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 08:56:43.075
247	46	FURN-2026-0046	WhatsApp Queued	Invoice PDF delivery queued for MUKESH JI KUMAR LAXKAR (9928131384)	2026-11-22 08:58:44.239
248	46	FURN-2026-0046	WhatsApp Attempted	Attempting to send PDF to MUKESH JI KUMAR LAXKAR (9928131384)	2026-11-22 08:58:45.15
249	46	FURN-2026-0046	WhatsApp Failed	Delivery failed to 9928131384. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 08:58:46.038
250	58	58	WhatsApp Queued	Invoice PDF delivery queued for KAILASH SINGH JI (9511537846)	2026-11-22 09:00:32.164
251	58	58	WhatsApp Attempted	Attempting to send PDF to KAILASH SINGH JI (9511537846)	2026-11-22 09:00:33.04
252	58	58	WhatsApp Failed	Delivery failed to 9511537846. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 09:00:33.962
253	0	ADB-2026-0007	WhatsApp Attempted	Dispatching to MUKESH JI KUMAR LAXKAR (9928131384)	2026-11-22 09:02:59.809
254	0	ADB-2026-0007	WhatsApp Failed	Failed to send to 9928131384. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 09:03:00.453
255	59	ADB-2026-0015	WhatsApp Attempted	Dispatching to GANPAT JI SHARMA (9024587351)	2026-11-22 09:46:02.22
256	59	ADB-2026-0015	WhatsApp Failed	Failed to send to 9024587351. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 09:46:03.208
257	59	FURN-2026-0059	WhatsApp Queued	Invoice PDF delivery queued for GANPAT JI SHARMA  (9024587351)	2026-11-22 09:46:05.267
258	59	FURN-2026-0059	WhatsApp Attempted	Attempting to send PDF to GANPAT JI SHARMA  (9024587351)	2026-11-22 09:46:06.196
259	59	FURN-2026-0059	WhatsApp Failed	Delivery failed to 9024587351. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 09:46:07.041
260	59	FURN-2026-0059	WhatsApp Queued	Invoice PDF delivery queued for GANPAT JI SHARMA (9024587351)	2026-11-22 09:54:39.886
261	59	FURN-2026-0059	WhatsApp Attempted	Attempting to send PDF to GANPAT JI SHARMA (9024587351)	2026-11-22 09:54:40.818
262	59	FURN-2026-0059	WhatsApp Failed	Delivery failed to 9024587351. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 09:54:41.804
263	59	FURN-2026-0059	WhatsApp Queued	Invoice PDF delivery queued for GANPAT JI SHARMA (9024587351)	2026-11-22 09:54:58.919
264	59	FURN-2026-0059	WhatsApp Attempted	Attempting to send PDF to GANPAT JI SHARMA (9024587351)	2026-11-22 09:54:59.848
265	59	FURN-2026-0059	WhatsApp Failed	Delivery failed to 9024587351. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 09:55:00.755
266	60	ADB-2026-0016	WhatsApp Attempted	Dispatching to MANOJ KUMAR JI BHOI (9680976654)	2026-11-22 10:04:07.551
267	60	ADB-2026-0016	WhatsApp Failed	Failed to send to 9680976654. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 10:04:08.449
268	60	FURN-2026-0060	WhatsApp Queued	Invoice PDF delivery queued for MANOJ KUMAR JI BHOI (9680976654)	2026-11-22 10:04:10.944
269	60	FURN-2026-0060	WhatsApp Attempted	Attempting to send PDF to MANOJ KUMAR JI BHOI (9680976654)	2026-11-22 10:04:11.871
270	60	FURN-2026-0060	WhatsApp Failed	Delivery failed to 9680976654. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 10:04:12.786
271	60	ADB-2026-0016	WhatsApp Attempted	Dispatching to MANOJ KUMAR JI BHOI (9680976654)	2026-11-22 10:04:19.811
272	60	ADB-2026-0016	WhatsApp Failed	Failed to send to 9680976654. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 10:04:20.708
273	61	61	WhatsApp Queued	Invoice PDF delivery queued for PUSHAKR LAL JI MENNA (8302101565)	2026-11-22 10:39:46.78
274	61	61	WhatsApp Attempted	Attempting to send PDF to PUSHAKR LAL JI MENNA (8302101565)	2026-11-22 10:39:47.687
275	61	61	WhatsApp Failed	Delivery failed to 8302101565. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-22 10:39:48.631
276	62	62	WhatsApp Queued	Invoice PDF delivery queued for BALU DAS JI (9574951370)	2026-11-22 13:18:26.519
277	62	62	WhatsApp Attempted	Attempting to send PDF to BALU DAS JI (9574951370)	2026-11-22 13:18:27.417
278	62	62	WhatsApp Sent	PDF delivered successfully to 9574951370	2026-11-22 13:18:31.522
280	55	FURN-2026-0055	WhatsApp Attempted	Attempting to send PDF to VIJAYNDRA  KUMAR JI JHUTHWAT (9413094809)	2026-11-23 04:56:29.798
281	55	FURN-2026-0055	WhatsApp Failed	Delivery failed to 9413094809. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-23 04:56:30.748
282	0	ADB-2026-0014	WhatsApp Attempted	Dispatching to VIJAYNDRA  KUMAR JI JHUTHWAT (9413094809)	2026-11-23 04:56:38.972
283	0	ADB-2026-0014	WhatsApp Failed	Failed to send to 9413094809. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-23 04:56:39.493
284	59	FURN-2026-0059	WhatsApp Queued	Invoice PDF delivery queued for GANPAT JI SHARMA (9024587351)	2026-11-23 04:57:16.722
285	59	FURN-2026-0059	WhatsApp Attempted	Attempting to send PDF to GANPAT JI SHARMA (9024587351)	2026-11-23 04:57:17.611
286	59	FURN-2026-0059	WhatsApp Failed	Delivery failed to 9024587351. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-23 04:57:18.513
287	0	ADB-2026-0015	WhatsApp Attempted	Dispatching to GANPAT JI SHARMA (9024587351)	2026-11-23 04:57:27.047
288	0	ADB-2026-0015	WhatsApp Failed	Failed to send to 9024587351. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-23 04:57:27.588
289	63	63	WhatsApp Queued	Invoice PDF delivery queued for MOHAN JI (8107379294)	2026-11-23 07:40:56.982
290	63	63	WhatsApp Attempted	Attempting to send PDF to MOHAN JI (8107379294)	2026-11-23 07:40:57.921
291	63	63	WhatsApp Failed	Delivery failed to 8107379294. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-23 07:40:58.888
292	64	64	WhatsApp Queued	Invoice PDF delivery queued for CASH (9887075739)	2026-11-23 10:03:47.615
293	64	64	WhatsApp Attempted	Attempting to send PDF to CASH (9887075739)	2026-11-23 10:03:48.473
294	64	64	WhatsApp Failed	Delivery failed to 9887075739. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-23 10:03:49.43
295	0	PUR-2026-0012	WhatsApp Attempted	Dispatching to GANPAT JI MODI BED (8094228254)	2026-11-23 10:33:17.596
296	0	PUR-2026-0012	WhatsApp Failed	Failed to send to 8094228254. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-23 10:33:18.183
297	65	ELEC-2026-0065	WhatsApp Queued	Invoice PDF delivery queued for RATAN JI SINGH (9929228336)	2026-11-24 06:06:12.308
298	65	ELEC-2026-0065	WhatsApp Attempted	Attempting to send PDF to RATAN JI SINGH (9929228336)	2026-11-24 06:06:13.189
299	65	ELEC-2026-0065	WhatsApp Failed	Delivery failed to 9929228336. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-24 06:06:14.09
300	47	FURN-2026-0047	WhatsApp Queued	Invoice PDF delivery queued for HUKUM SINGH JI (6376195447)	2026-11-24 06:06:21.866
301	47	FURN-2026-0047	WhatsApp Attempted	Attempting to send PDF to HUKUM SINGH JI (6376195447)	2026-11-24 06:06:22.739
302	47	FURN-2026-0047	WhatsApp Failed	Delivery failed to 6376195447. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-24 06:06:23.622
303	42	FURN-2026-0042	WhatsApp Queued	Invoice PDF delivery queued for RATAN JI SINGH (9929228336)	2026-11-24 06:26:18.706
304	42	FURN-2026-0042	WhatsApp Attempted	Attempting to send PDF to RATAN JI SINGH (9929228336)	2026-11-24 06:26:19.612
305	42	FURN-2026-0042	WhatsApp Failed	Delivery failed to 9929228336. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-24 06:26:20.515
306	66	ADB-2026-0017	WhatsApp Attempted	Dispatching to KULDEEP JI CHOUDHARY (8949374645)	2026-11-24 07:48:16.09
307	66	ADB-2026-0017	WhatsApp Failed	Failed to send to 8949374645. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-24 07:48:16.981
308	66	FURN-2026-0066	WhatsApp Queued	Invoice PDF delivery queued for KULDEEP JI CHOUDHARY  (8949374645)	2026-11-24 07:48:18.714
309	66	FURN-2026-0066	WhatsApp Attempted	Attempting to send PDF to KULDEEP JI CHOUDHARY  (8949374645)	2026-11-24 07:48:19.585
310	66	FURN-2026-0066	WhatsApp Failed	Delivery failed to 8949374645. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-24 07:48:20.386
311	67	ADB-2026-0018	WhatsApp Attempted	Dispatching to KULDEEP JI CHOUDHARY (8949374645)	2026-11-24 07:52:34.833
312	67	ADB-2026-0018	WhatsApp Failed	Failed to send to 8949374645. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-24 07:52:35.67
313	67	FURN-2026-0067	WhatsApp Queued	Invoice PDF delivery queued for KULDEEP JI CHOUDHARY  (8949374645)	2026-11-24 07:52:37.909
314	67	FURN-2026-0067	WhatsApp Attempted	Attempting to send PDF to KULDEEP JI CHOUDHARY  (8949374645)	2026-11-24 07:52:38.805
315	67	FURN-2026-0067	WhatsApp Failed	Delivery failed to 8949374645. Reason: Bot API error (500): {"error":"Cannot read properties of undefined (reading 'id')"}	2026-11-24 07:52:39.632
316	66	ADB-2026-0017	WhatsApp Attempted	Dispatching to KULDEEP JI CHOUDHARY (8949374645)	2026-11-24 07:53:48.7
317	67	ADB-2026-0018	WhatsApp Attempted	Dispatching to KULDEEP JI CHOUDHARY (8949374645)	2026-11-24 07:53:48.758
318	66	ADB-2026-0017	WhatsApp Sent	Message successfully delivered to 8949374645	2026-11-24 07:54:02.006
319	67	ADB-2026-0018	WhatsApp Sent	Message successfully delivered to 8949374645	2026-11-24 07:54:04.793
320	66	ADB-2026-0017	WhatsApp Attempted	Dispatching to KULDEEP JI CHOUDHARY (8949374645)	2026-11-24 07:55:01.629
321	67	ADB-2026-0018	WhatsApp Attempted	Dispatching to KULDEEP JI CHOUDHARY (8949374645)	2026-11-24 07:55:04.149
322	66	ADB-2026-0017	WhatsApp Sent	Message successfully delivered to 8949374645	2026-11-24 07:55:04.899
323	67	ADB-2026-0018	WhatsApp Sent	Message successfully delivered to 8949374645	2026-11-24 07:55:07.119
324	0	PUR-2026-0013	WhatsApp Attempted	Dispatching to SENRISE CHAIR (9460741230)	2026-11-24 09:19:46.566
325	0	PUR-2026-0013	WhatsApp Sent	Message successfully delivered to 9460741230	2026-11-24 09:19:49.605
326	68	ADB-2026-0019	WhatsApp Attempted	Dispatching to BABU LAL JI DANGI (9950239148)	2026-11-24 09:40:34.005
327	68	ADB-2026-0019	WhatsApp Sent	Message successfully delivered to 9950239148	2026-11-24 09:40:37.643
328	68	FURN-2026-0068	WhatsApp Queued	Invoice PDF delivery queued for BABU LAL JI DANGI  (9950239148)	2026-11-24 09:40:39.941
329	68	FURN-2026-0068	WhatsApp Attempted	Attempting to send PDF to BABU LAL JI DANGI  (9950239148)	2026-11-24 09:40:40.837
330	68	FURN-2026-0068	WhatsApp Sent	PDF delivered successfully to 9950239148	2026-11-24 09:40:43.939
331	0	ADB-2026-0019	WhatsApp Attempted	Dispatching to BABU LAL JI DANGI (9950239148)	2026-11-24 09:40:48.407
333	69	69	WhatsApp Queued	Invoice PDF delivery queued for MANGI LAL JI (9636208063)	2026-11-25 05:10:27.629
334	69	69	WhatsApp Attempted	Attempting to send PDF to MANGI LAL JI (9636208063)	2026-11-25 05:10:28.546
335	69	69	WhatsApp Failed	Delivery failed to 9636208063. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-25 05:10:29.493
336	70	70	WhatsApp Queued	Invoice PDF delivery queued for BHERU LAL JI (7340265651)	2026-11-25 05:54:40.924
337	70	70	WhatsApp Attempted	Attempting to send PDF to BHERU LAL JI (7340265651)	2026-11-25 05:54:41.788
338	70	70	WhatsApp Failed	Delivery failed to 7340265651. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-25 05:54:42.7
339	71	ADB-2026-0020	WhatsApp Attempted	Dispatching to RODI LAL JI MEGHWAL (9950164002)	2026-11-25 07:53:46.727
340	71	ADB-2026-0020	WhatsApp Failed	Failed to send to 9950164002. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-25 07:53:47.678
341	71	FURN-2026-0071	WhatsApp Queued	Invoice PDF delivery queued for RODI LAL JI MEGHWAL (9950164002)	2026-11-25 07:53:50.376
342	71	FURN-2026-0071	WhatsApp Attempted	Attempting to send PDF to RODI LAL JI MEGHWAL (9950164002)	2026-11-25 07:53:51.301
343	71	FURN-2026-0071	WhatsApp Failed	Delivery failed to 9950164002. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-25 07:53:52.236
344	71	FURN-2026-0071	WhatsApp Queued	Invoice PDF delivery queued for RODI LAL JI MEGHWAL (9950164002)	2026-11-25 10:08:09.997
345	71	FURN-2026-0071	WhatsApp Attempted	Attempting to send PDF to RODI LAL JI MEGHWAL (9950164002)	2026-11-25 10:08:10.858
346	71	FURN-2026-0071	WhatsApp Failed	Delivery failed to 9950164002. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-25 10:08:11.731
347	72	ELEC-2026-0072	WhatsApp Queued	Invoice PDF delivery queued for RODI LAL JI MEGHWAL (9950164002)	2026-11-25 10:09:52.896
348	72	ELEC-2026-0072	WhatsApp Attempted	Attempting to send PDF to RODI LAL JI MEGHWAL (9950164002)	2026-11-25 10:09:53.824
349	72	ELEC-2026-0072	WhatsApp Failed	Delivery failed to 9950164002. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-25 10:09:54.788
350	73	ADB-2026-0021	WhatsApp Attempted	Dispatching to KAVITA JI SUTHAR (8619014465)	2026-11-25 10:31:24.41
351	73	ADB-2026-0021	WhatsApp Failed	Failed to send to 8619014465. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-25 10:31:25.309
352	73	FURN-2026-0073	WhatsApp Queued	Invoice PDF delivery queued for KAVITA JI SUTHAR (8619014465)	2026-11-25 10:31:27.918
353	73	FURN-2026-0073	WhatsApp Attempted	Attempting to send PDF to KAVITA JI SUTHAR (8619014465)	2026-11-25 10:31:28.818
354	73	FURN-2026-0073	WhatsApp Failed	Delivery failed to 8619014465. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-25 10:31:29.726
355	74	74	WhatsApp Queued	Invoice PDF delivery queued for LOGAR JI (4456665555)	2026-11-25 11:35:43.547
356	74	74	WhatsApp Attempted	Attempting to send PDF to LOGAR JI (4456665555)	2026-11-25 11:35:44.427
357	74	74	WhatsApp Failed	Delivery failed to 4456665555. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-25 11:35:45.368
358	0	ADB-2026-0013	WhatsApp Attempted	Dispatching to RAMESH JI MALI (8107799933)	2026-11-26 03:49:13.414
359	0	ADB-2026-0013	WhatsApp Failed	Failed to send to 8107799933. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-26 03:49:13.98
360	75	75	WhatsApp Queued	Invoice PDF delivery queued for OM PRAKASH JI MENARIA (8696761395)	2026-11-26 07:15:30.711
361	75	75	WhatsApp Attempted	Attempting to send PDF to OM PRAKASH JI MENARIA (8696761395)	2026-11-26 07:15:31.617
362	75	75	WhatsApp Failed	Delivery failed to 8696761395. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-26 07:15:32.574
363	47	FURN-2026-0047	WhatsApp Queued	Invoice PDF delivery queued for HUKUM SINGH JI (6376195447)	2026-11-27 07:17:14.532
364	47	FURN-2026-0047	WhatsApp Attempted	Attempting to send PDF to HUKUM SINGH JI (6376195447)	2026-11-27 07:17:15.469
365	47	FURN-2026-0047	WhatsApp Failed	Delivery failed to 6376195447. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-27 07:17:16.426
366	0	ADB-2026-0008	WhatsApp Attempted	Dispatching to HUKUM SINGH JI (6376195447)	2026-11-27 07:17:25.4
367	0	ADB-2026-0008	WhatsApp Failed	Failed to send to 6376195447. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-27 07:17:25.955
368	76	76	WhatsApp Queued	Invoice PDF delivery queued for VISWA NATH SINGH JI CHOHAN (8239474139)	2026-11-27 07:58:59.995
369	76	76	WhatsApp Attempted	Attempting to send PDF to VISWA NATH SINGH JI CHOHAN (8239474139)	2026-11-27 07:59:00.94
370	76	76	WhatsApp Failed	Delivery failed to 8239474139. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-27 07:59:01.936
371	77	77	WhatsApp Queued	Invoice PDF delivery queued for VINOD JI (9784262375)	2026-11-27 08:52:01.881
372	77	77	WhatsApp Attempted	Attempting to send PDF to VINOD JI (9784262375)	2026-11-27 08:52:02.752
373	77	77	WhatsApp Failed	Delivery failed to 9784262375. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-27 08:52:03.715
374	77	77	WhatsApp Queued	Invoice PDF delivery queued for Vinod Ji (9784262375)	2026-11-27 08:54:20.891
375	77	77	WhatsApp Attempted	Attempting to send PDF to Vinod Ji (9784262375)	2026-11-27 08:54:21.802
376	77	77	WhatsApp Failed	Delivery failed to 9784262375. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-27 08:54:22.72
377	0	ADB-2026-0021	WhatsApp Attempted	Dispatching to KAVITA JI SUTHAR (8619014465)	2026-11-27 09:34:09.563
378	0	ADB-2026-0021	WhatsApp Failed	Failed to send to 8619014465. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-27 09:34:10.213
379	50	FURN-2026-0050	WhatsApp Queued	Invoice PDF delivery queued for MITHU LAL JI (8739890376)	2026-11-27 10:09:01.721
380	50	FURN-2026-0050	WhatsApp Attempted	Attempting to send PDF to MITHU LAL JI (8739890376)	2026-11-27 10:09:02.633
381	50	FURN-2026-0050	WhatsApp Failed	Delivery failed to 8739890376. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-27 10:09:03.548
382	0	ADB-2026-0011	WhatsApp Attempted	Dispatching to MITHU LAL JI (8739890376)	2026-11-27 10:09:37.453
383	0	ADB-2026-0011	WhatsApp Failed	Failed to send to 8739890376. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-27 10:09:38.031
384	0	ADB-2026-0022	WhatsApp Attempted	Dispatching to ROSHAN JI KIR (9875734230)	2026-11-27 12:39:08.312
385	0	ADB-2026-0022	WhatsApp Failed	Failed to send to 9875734230. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-11-27 12:39:08.889
386	79	79	WhatsApp Queued	Invoice PDF delivery queued for Kamal singh ji Sundarpura (0000000000)	2026-11-27 14:35:02.196
387	79	79	WhatsApp Attempted	Attempting to send PDF to Kamal singh ji Sundarpura (0000000000)	2026-11-27 14:35:03.124
388	79	79	WhatsApp Failed	Delivery failed to 0000000000. Reason: Invalid Number	2026-11-27 14:35:03.82
389	79	79	WhatsApp Queued	Invoice PDF delivery queued for Kamal Singh Ji Sundarpura (0000000000)	2026-11-27 14:36:22.461
390	79	79	WhatsApp Attempted	Attempting to send PDF to Kamal Singh Ji Sundarpura (0000000000)	2026-11-27 14:36:23.346
391	79	79	WhatsApp Failed	Delivery failed to 0000000000. Reason: Invalid Number	2026-11-27 14:36:24.012
392	79	79	WhatsApp Queued	Invoice PDF delivery queued for Kamal Singh Ji Sundarpura (0000000000)	2026-11-27 14:36:42.895
393	79	79	WhatsApp Attempted	Attempting to send PDF to Kamal Singh Ji Sundarpura (0000000000)	2026-11-27 14:36:43.823
394	79	79	WhatsApp Failed	Delivery failed to 0000000000. Reason: Invalid Number	2026-11-27 14:36:44.521
395	79	79	WhatsApp Queued	Invoice PDF delivery queued for Kamal Singh Ji Sundarpura (0000000000)	2026-11-27 14:37:40.886
396	79	79	WhatsApp Attempted	Attempting to send PDF to Kamal Singh Ji Sundarpura (0000000000)	2026-11-27 14:37:41.778
397	79	79	WhatsApp Failed	Delivery failed to 0000000000. Reason: Invalid Number	2026-11-27 14:37:42.448
398	63	63	WhatsApp Queued	Invoice PDF delivery queued for Mohan Ji (8107379294)	2026-11-27 17:24:07.519
399	63	63	WhatsApp Attempted	Attempting to send PDF to Mohan Ji (8107379294)	2026-11-27 17:24:08.442
400	63	63	WhatsApp Sent	PDF delivered successfully to 8107379294	2026-11-27 17:24:14.574
401	66	FURN-2026-0066	WhatsApp Queued	Invoice PDF delivery queued for KULDEEP JI CHOUDHARY (8949374645)	2026-11-28 03:41:47.836
402	66	FURN-2026-0066	WhatsApp Attempted	Attempting to send PDF to KULDEEP JI CHOUDHARY (8949374645)	2026-11-28 03:41:48.703
403	66	FURN-2026-0066	WhatsApp Sent	PDF delivered successfully to 8949374645	2026-11-28 03:41:54.169
404	0	ADB-2026-0017	WhatsApp Attempted	Dispatching to KULDEEP JI CHOUDHARY (8949374645)	2026-11-28 03:42:03.636
405	0	ADB-2026-0017	WhatsApp Sent	Message successfully delivered to 8949374645	2026-11-28 03:42:08.2
406	80	80	WhatsApp Queued	Invoice PDF delivery queued for SADIK MOHHAMAD JI (8058722107)	2026-11-28 07:03:49.424
407	80	80	WhatsApp Attempted	Attempting to send PDF to SADIK MOHHAMAD JI (8058722107)	2026-11-28 07:03:50.338
408	80	80	WhatsApp Sent	PDF delivered successfully to 8058722107	2026-11-28 07:03:56.679
409	81	81	WhatsApp Queued	Invoice PDF delivery queued for LAXAMAN JI SAVANA (7851028476)	2026-11-28 08:22:24.412
410	81	81	WhatsApp Attempted	Attempting to send PDF to LAXAMAN JI SAVANA (7851028476)	2026-11-28 08:22:25.335
411	81	81	WhatsApp Sent	PDF delivered successfully to 7851028476	2026-11-28 08:22:30.681
412	81	81	WhatsApp Queued	Invoice PDF delivery queued for Laxaman Ji Savana (7851028476)	2026-11-28 08:24:19.243
413	81	81	WhatsApp Attempted	Attempting to send PDF to Laxaman Ji Savana (7851028476)	2026-11-28 08:24:20.118
414	81	81	WhatsApp Sent	PDF delivered successfully to 7851028476	2026-11-28 08:24:25.557
415	82	ADB-2026-0023	WhatsApp Attempted	Dispatching to RAMESH JI KHEDAWAT (9024073754)	2026-11-28 10:41:01.634
416	82	ADB-2026-0023	WhatsApp Sent	Message successfully delivered to 9024073754	2026-11-28 10:41:07.166
417	82	FURN-2026-0082	WhatsApp Queued	Invoice PDF delivery queued for RAMESH JI KHEDAWAT  (9024073754)	2026-11-28 10:41:10.112
418	82	FURN-2026-0082	WhatsApp Attempted	Attempting to send PDF to RAMESH JI KHEDAWAT  (9024073754)	2026-11-28 10:41:10.988
419	82	FURN-2026-0082	WhatsApp Sent	PDF delivered successfully to 9024073754	2026-11-28 10:41:14.913
420	83	ADB-2026-0024	WhatsApp Attempted	Dispatching to GABHI LAL JI (9945971524)	2026-11-28 11:01:54.431
421	83	ADB-2026-0024	WhatsApp Sent	Message successfully delivered to 9945971524	2026-11-28 11:01:59.994
422	83	FURN-2026-0083	WhatsApp Queued	Invoice PDF delivery queued for GABHI LAL JI  (9945971524)	2026-11-28 11:02:02.455
423	83	FURN-2026-0083	WhatsApp Attempted	Attempting to send PDF to GABHI LAL JI  (9945971524)	2026-11-28 11:02:03.328
424	83	FURN-2026-0083	WhatsApp Sent	PDF delivered successfully to 9945971524	2026-11-28 11:02:07.186
425	81	81	WhatsApp Queued	Invoice PDF delivery queued for Laxaman Ji Savana (7851028476)	2026-11-28 11:30:28.698
426	81	81	WhatsApp Attempted	Attempting to send PDF to Laxaman Ji Savana (7851028476)	2026-11-28 11:30:29.597
427	81	81	WhatsApp Sent	PDF delivered successfully to 7851028476	2026-11-28 11:30:35.196
428	0	ADB-2026-0024	WhatsApp Attempted	Dispatching to GABHI LAL JI (9945971524)	2026-11-29 05:23:14.551
429	0	ADB-2026-0024	WhatsApp Sent	Message successfully delivered to 9945971524	2026-11-29 05:23:19.489
430	84	84	WhatsApp Queued	Invoice PDF delivery queued for HITESH JI MENARIA (9982433217)	2026-11-29 05:55:51.451
431	84	84	WhatsApp Attempted	Attempting to send PDF to HITESH JI MENARIA (9982433217)	2026-11-29 05:55:52.331
432	84	84	WhatsApp Sent	PDF delivered successfully to 9982433217	2026-11-29 05:55:58.054
433	85	85	WhatsApp Queued	Invoice PDF delivery queued for CASH (9887075739)	2026-11-29 06:32:27.881
434	85	85	WhatsApp Attempted	Attempting to send PDF to CASH (9887075739)	2026-11-29 06:32:28.773
435	85	85	WhatsApp Sent	PDF delivered successfully to 9887075739	2026-11-29 06:32:35.688
436	86	ADB-2026-0025	WhatsApp Attempted	Dispatching to INDAR SINGH JI (9509787423)	2026-11-29 10:53:34.655
437	86	ADB-2026-0025	WhatsApp Sent	Message successfully delivered to 9509787423	2026-11-29 10:53:40.541
438	86	FURN-2026-0086	WhatsApp Queued	Invoice PDF delivery queued for INDAR SINGH JI  (9509787423)	2026-11-29 10:53:43.47
439	86	FURN-2026-0086	WhatsApp Attempted	Attempting to send PDF to INDAR SINGH JI  (9509787423)	2026-11-29 10:53:44.356
440	86	FURN-2026-0086	WhatsApp Sent	PDF delivered successfully to 9509787423	2026-11-29 10:53:48.168
441	86	ADB-2026-0025	WhatsApp Attempted	Dispatching to INDAR SINGH JI (9509787423)	2026-11-29 11:00:16.382
442	86	ADB-2026-0025	WhatsApp Sent	Message successfully delivered to 9509787423	2026-11-29 11:00:22.055
443	87	87	WhatsApp Queued	Invoice PDF delivery queued for KALU SINGH JI SHAKTAWAT (7976267691)	2026-11-29 11:14:40.139
444	87	87	WhatsApp Attempted	Attempting to send PDF to KALU SINGH JI SHAKTAWAT (7976267691)	2026-11-29 11:14:41.069
445	87	87	WhatsApp Sent	PDF delivered successfully to 7976267691	2026-11-29 11:14:46.808
446	88	88	WhatsApp Queued	Invoice PDF delivery queued for SANKAR JI DANGI (7990479862)	2026-11-29 11:53:13.02
447	88	88	WhatsApp Attempted	Attempting to send PDF to SANKAR JI DANGI (7990479862)	2026-11-29 11:53:13.894
448	88	88	WhatsApp Sent	PDF delivered successfully to 7990479862	2026-11-29 11:53:19.549
449	89	89	WhatsApp Queued	Invoice PDF delivery queued for KAMLESH JI TELI (9784243613)	2026-11-29 11:58:06.419
450	89	89	WhatsApp Attempted	Attempting to send PDF to KAMLESH JI TELI (9784243613)	2026-11-29 11:58:07.293
451	89	89	WhatsApp Sent	PDF delivered successfully to 9784243613	2026-11-29 11:58:12.926
452	89	89	WhatsApp Queued	Invoice PDF delivery queued for Kamlesh Ji Teli (9784243613)	2026-11-29 11:59:16.564
453	89	89	WhatsApp Attempted	Attempting to send PDF to Kamlesh Ji Teli (9784243613)	2026-11-29 11:59:17.456
454	89	89	WhatsApp Sent	PDF delivered successfully to 9784243613	2026-11-29 11:59:23.084
455	90	ADB-2026-0026	WhatsApp Attempted	Dispatching to RAHUL SINGH JI RANAWAT (6378754067)	2026-11-30 06:20:31.65
456	90	ADB-2026-0026	WhatsApp Sent	Message successfully delivered to 6378754067	2026-11-30 06:20:35.956
457	90	FURN-2026-0090	WhatsApp Queued	Invoice PDF delivery queued for RAHUL SINGH JI RANAWAT (6378754067)	2026-11-30 06:20:38.689
458	90	FURN-2026-0090	WhatsApp Attempted	Attempting to send PDF to RAHUL SINGH JI RANAWAT (6378754067)	2026-11-30 06:20:39.547
459	90	FURN-2026-0090	WhatsApp Sent	PDF delivered successfully to 6378754067	2026-11-30 06:20:43.421
465	90	ADB-2026-0026	WhatsApp Attempted	Dispatching to RAHUL SINGH JI RANAWAT (6378754067)	2026-11-30 06:27:09.632
466	90	ADB-2026-0026	WhatsApp Sent	Message successfully delivered to 6378754067	2026-11-30 06:27:15.399
467	92	ELEC-2026-0092	WhatsApp Queued	Invoice PDF delivery queued for RAHUL SINGH JI RANAWAT (6378754067)	2026-11-30 06:54:11.879
468	92	ELEC-2026-0092	WhatsApp Attempted	Attempting to send PDF to RAHUL SINGH JI RANAWAT (6378754067)	2026-11-30 06:54:12.764
469	92	ELEC-2026-0092	WhatsApp Sent	PDF delivered successfully to 6378754067	2026-11-30 06:54:18.277
476	92	ELEC-2026-0092	WhatsApp Queued	Invoice PDF delivery queued for Rahul Singh Ji Ranawat (6378754067)	2026-11-30 07:31:00.776
477	92	ELEC-2026-0092	WhatsApp Attempted	Attempting to send PDF to Rahul Singh Ji Ranawat (6378754067)	2026-11-30 07:31:01.658
478	92	ELEC-2026-0092	WhatsApp Sent	PDF delivered successfully to 6378754067	2026-11-30 07:31:07.52
482	90	FURN-2026-0090	WhatsApp Queued	Invoice PDF delivery queued for Rahul Singh Ji Ranawat (6378754067)	2026-11-30 07:35:57.28
483	90	FURN-2026-0090	WhatsApp Attempted	Attempting to send PDF to Rahul Singh Ji Ranawat (6378754067)	2026-11-30 07:35:58.183
484	90	FURN-2026-0090	WhatsApp Sent	PDF delivered successfully to 6378754067	2026-11-30 07:36:04.145
485	90	FURN-2026-0090	WhatsApp Queued	Invoice PDF delivery queued for Rahul Singh Ji Ranawat (6378754067)	2026-11-30 07:37:56.962
486	90	FURN-2026-0090	WhatsApp Attempted	Attempting to send PDF to Rahul Singh Ji Ranawat (6378754067)	2026-11-30 07:37:57.86
487	90	FURN-2026-0090	WhatsApp Sent	PDF delivered successfully to 6378754067	2026-11-30 07:38:02.326
488	90	FURN-2026-0090	WhatsApp Queued	Invoice PDF delivery queued for Rahul Singh Ji Ranawat (6378754067)	2026-11-30 07:39:55.556
489	90	FURN-2026-0090	WhatsApp Attempted	Attempting to send PDF to Rahul Singh Ji Ranawat (6378754067)	2026-11-30 07:39:56.427
490	90	FURN-2026-0090	WhatsApp Sent	PDF delivered successfully to 6378754067	2026-11-30 07:40:01.959
491	94	94	WhatsApp Queued	Invoice PDF delivery queued for KAILASH JI MENARIA (9636113732)	2026-11-30 09:49:11.212
492	94	94	WhatsApp Attempted	Attempting to send PDF to KAILASH JI MENARIA (9636113732)	2026-11-30 09:49:12.089
493	94	94	WhatsApp Sent	PDF delivered successfully to 9636113732	2026-11-30 09:49:17.88
494	95	ADB-2026-0028	WhatsApp Attempted	Dispatching to JAGDISH JI JAWAT (9571034728)	2026-11-30 11:03:18.524
495	95	ADB-2026-0028	WhatsApp Sent	Message successfully delivered to 9571034728	2026-11-30 11:03:22.821
496	95	FURN-2026-0095	WhatsApp Queued	Invoice PDF delivery queued for JAGDISH JI JAWAT (9571034728)	2026-11-30 11:03:25.168
497	95	FURN-2026-0095	WhatsApp Attempted	Attempting to send PDF to JAGDISH JI JAWAT (9571034728)	2026-11-30 11:03:26.073
498	95	FURN-2026-0095	WhatsApp Sent	PDF delivered successfully to 9571034728	2026-11-30 11:03:29.854
499	90	FURN-2026-0090	WhatsApp Queued	Invoice PDF delivery queued for Rahul Singh Ji Ranawat (6378754067)	2026-11-30 12:03:11.106
500	90	FURN-2026-0090	WhatsApp Attempted	Attempting to send PDF to Rahul Singh Ji Ranawat (6378754067)	2026-11-30 12:03:11.985
501	90	FURN-2026-0090	WhatsApp Sent	PDF delivered successfully to 6378754067	2026-11-30 12:03:16.543
502	71	FURN-2026-0071	WhatsApp Queued	Invoice PDF delivery queued for RODI LAL JI MEGHWAL (9950164002)	2026-11-30 12:03:29.347
503	71	FURN-2026-0071	WhatsApp Attempted	Attempting to send PDF to RODI LAL JI MEGHWAL (9950164002)	2026-11-30 12:03:30.248
504	71	FURN-2026-0071	WhatsApp Sent	PDF delivered successfully to 9950164002	2026-11-30 12:03:35.859
505	102	95	WhatsApp Queued	Invoice PDF delivery queued for RAMESH JI (5446666465)	2026-11-30 12:34:06.732
506	102	95	WhatsApp Attempted	Attempting to send PDF to RAMESH JI (5446666465)	2026-11-30 12:34:07.628
507	102	95	WhatsApp Sent	PDF delivered successfully to 5446666465	2026-11-30 12:34:13.238
508	54	54	WhatsApp Queued	Invoice PDF delivery queued for Dashrath Singh Ji (9680178173)	2026-11-30 12:36:28.642
509	54	54	WhatsApp Attempted	Attempting to send PDF to Dashrath Singh Ji (9680178173)	2026-11-30 12:36:29.569
510	54	54	WhatsApp Sent	PDF delivered successfully to 9680178173	2026-11-30 12:36:35.629
511	103	ADB-2026-0029	WhatsApp Attempted	Dispatching to CHAMPA JI SUTHAR (9649451600)	2026-12-01 05:51:41.67
512	103	ADB-2026-0029	WhatsApp Failed	Failed to send to 9649451600. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-01 05:51:42.568
513	103	FURN-2026-0096	WhatsApp Queued	Invoice PDF delivery queued for CHAMPA JI SUTHAR  (9649451600)	2026-12-01 05:51:45.678
514	103	FURN-2026-0096	WhatsApp Attempted	Attempting to send PDF to CHAMPA JI SUTHAR  (9649451600)	2026-12-01 05:51:46.563
515	103	FURN-2026-0096	WhatsApp Failed	Delivery failed to 9649451600. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-01 05:51:47.431
516	104	96	WhatsApp Queued	Invoice PDF delivery queued for KRISH SHARMA (0000000000)	2026-12-01 09:05:29.976
517	104	96	WhatsApp Attempted	Attempting to send PDF to KRISH SHARMA (0000000000)	2026-12-01 09:05:30.846
518	104	96	WhatsApp Failed	Delivery failed to 0000000000. Reason: Invalid Number	2026-12-01 09:05:31.495
519	73	FURN-2026-0073	WhatsApp Queued	Invoice PDF delivery queued for KAVITA JI SUTHAR (8619014465)	2026-12-01 11:37:14.057
520	73	FURN-2026-0073	WhatsApp Attempted	Attempting to send PDF to KAVITA JI SUTHAR (8619014465)	2026-12-01 11:37:14.952
521	73	FURN-2026-0073	WhatsApp Failed	Delivery failed to 8619014465. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-01 11:37:15.871
522	54	54	WhatsApp Queued	Invoice PDF delivery queued for Dashrath Singh Ji (9680178173)	2026-12-01 12:15:47.632
523	54	54	WhatsApp Attempted	Attempting to send PDF to Dashrath Singh Ji (9680178173)	2026-12-01 12:15:48.498
524	54	54	WhatsApp Failed	Delivery failed to 9680178173. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-01 12:15:49.42
525	105	ADB-2026-0030	WhatsApp Attempted	Dispatching to LOGAR JI (7688960135)	2026-12-01 14:07:03.356
526	105	ADB-2026-0030	WhatsApp Failed	Failed to send to 7688960135. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-01 14:07:04.298
527	105	FURN-2026-0097	WhatsApp Queued	Invoice PDF delivery queued for LOGAR JI  (7688960135)	2026-12-01 14:07:06.599
528	105	FURN-2026-0097	WhatsApp Attempted	Attempting to send PDF to LOGAR JI  (7688960135)	2026-12-01 14:07:07.476
529	105	FURN-2026-0097	WhatsApp Failed	Delivery failed to 7688960135. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-01 14:07:08.282
530	67	FURN-2026-0067	WhatsApp Queued	Invoice PDF delivery queued for KULDEEP JI CHOUDHARY (8949374645)	2026-12-02 06:33:07.102
531	67	FURN-2026-0067	WhatsApp Attempted	Attempting to send PDF to KULDEEP JI CHOUDHARY (8949374645)	2026-12-02 06:33:07.99
532	67	FURN-2026-0067	WhatsApp Failed	Delivery failed to 8949374645. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-02 06:33:08.808
533	0	ADB-2026-0018	WhatsApp Attempted	Dispatching to KULDEEP JI CHOUDHARY (8949374645)	2026-12-02 06:33:17.441
534	0	ADB-2026-0018	WhatsApp Failed	Failed to send to 8949374645. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-02 06:33:17.983
535	60	FURN-2026-0060	WhatsApp Queued	Invoice PDF delivery queued for MANOJ KUMAR JI BHOI (9680976654)	2026-12-02 06:54:16.588
536	60	FURN-2026-0060	WhatsApp Attempted	Attempting to send PDF to MANOJ KUMAR JI BHOI (9680976654)	2026-12-02 06:54:17.495
537	60	FURN-2026-0060	WhatsApp Failed	Delivery failed to 9680976654. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-02 06:54:18.318
538	0	ADB-2026-0016	WhatsApp Attempted	Dispatching to MANOJ KUMAR JI BHOI (9680976654)	2026-12-02 06:54:30.835
539	0	ADB-2026-0016	WhatsApp Failed	Failed to send to 9680976654. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-02 06:54:31.389
540	60	FURN-2026-0060	WhatsApp Queued	Invoice PDF delivery queued for MANOJ KUMAR JI BHOI (9680976654)	2026-12-02 06:59:09.592
541	60	FURN-2026-0060	WhatsApp Attempted	Attempting to send PDF to MANOJ KUMAR JI BHOI (9680976654)	2026-12-02 06:59:10.483
542	60	FURN-2026-0060	WhatsApp Failed	Delivery failed to 9680976654. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-02 06:59:11.303
543	106	97	WhatsApp Queued	Invoice PDF delivery queued for TAHIR JI (9413754898)	2026-12-02 10:03:47.686
544	106	97	WhatsApp Attempted	Attempting to send PDF to TAHIR JI (9413754898)	2026-12-02 10:03:48.586
545	106	97	WhatsApp Failed	Delivery failed to 9413754898. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-02 10:03:49.46
546	107	98	WhatsApp Queued	Invoice PDF delivery queued for MAHESH JI MENARIA (9667141846)	2026-12-02 11:02:47.995
547	107	98	WhatsApp Attempted	Attempting to send PDF to MAHESH JI MENARIA (9667141846)	2026-12-02 11:02:48.919
548	107	98	WhatsApp Failed	Delivery failed to 9667141846. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-02 11:02:49.803
549	108	99	WhatsApp Queued	Invoice PDF delivery queued for PURAN JI SHARMA (8290767637)	2026-12-02 12:44:10.622
550	108	99	WhatsApp Attempted	Attempting to send PDF to PURAN JI SHARMA (8290767637)	2026-12-02 12:44:11.511
551	108	99	WhatsApp Failed	Delivery failed to 8290767637. Reason: Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	2026-12-02 12:44:12.376
552	108	99	WhatsApp Queued	Invoice PDF delivery queued for Puran Ji Sharma (8290767637)	2026-12-02 13:43:36.447
553	108	99	WhatsApp Attempted	Attempting to send PDF to Puran Ji Sharma (8290767637)	2026-12-02 13:43:37.354
554	108	99	WhatsApp Failed	Delivery failed to 8290767637. Reason: Bot API error (503): no healthy upstream	2026-12-02 13:43:38.171
555	105	FURN-2026-0097	WhatsApp Queued	Invoice PDF delivery queued for LOGAR JI (7688960135)	2026-12-02 13:43:47.391
556	105	FURN-2026-0097	WhatsApp Attempted	Attempting to send PDF to LOGAR JI (7688960135)	2026-12-02 13:43:48.289
557	105	FURN-2026-0097	WhatsApp Failed	Delivery failed to 7688960135. Reason: Bot API error (503): no healthy upstream	2026-12-02 13:43:49.084
\.


--
-- Data for Name: whatsapp_auth_state; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.whatsapp_auth_state (session_id, key_id, value, updated_at) FROM stdin;
\.


--
-- Data for Name: whatsapp_deliveries; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.whatsapp_deliveries (id, bill_id, bill_number, customer_name, mobile_number, pdf_path, custom_message, status, failure_reason, sent_at, created_at) FROM stdin;
1	1	1	RAMESH JI AHIR	9887075739	uploads/invoices/Laxmi_Invoice_1.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 04:28:06.105
2	2	2	GOVING JI PRAJAPT	7976717004	uploads/invoices/Laxmi_Invoice_2.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 06:05:04.025
3	3	FURN-2026-0003	KISHAN LAL JI MENARIA	7738566584	uploads/invoices/Laxmi_Invoice_FURN-2026-0003.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 06:39:16.462
4	4	4	BHARAT JI GAYRI	6375051249	uploads/invoices/Laxmi_Invoice_4.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 08:12:12.305
5	4	4	Bharat Ji Gayri	6375051249	uploads/invoices/Laxmi_Invoice_4.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 08:13:46.288
6	4	4	Bharat Ji Gayri	6375051249	uploads/invoices/Laxmi_Invoice_4.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 08:14:59.093
7	5	5	SHIV PAL JI	9887075739	uploads/invoices/Laxmi_Invoice_5.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 08:25:56.81
8	6	6	KANIYA LAL JI	9784388582	uploads/invoices/Laxmi_Invoice_6.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 10:41:43.249
9	7	7	SHIVAM FURNITURE	8347463236	uploads/invoices/Laxmi_Invoice_7.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 10:58:32.834
10	8	8	PRAMILA KUMARI JI REGAR	9509214036	uploads/invoices/Laxmi_Invoice_8.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 12:00:08.51
11	9	FURN-2026-0009	PUSHKAR JI 	8107663461	uploads/invoices/Laxmi_Invoice_FURN-2026-0009.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-05 12:49:27.025
12	10	10	YOGESH JI SUTHAR	9799828806	uploads/invoices/Laxmi_Invoice_10.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-06 06:17:41.521
13	11	11	VINOD JI HARIJAN	9664388837	uploads/invoices/Laxmi_Invoice_11.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-06 08:16:22.118
14	12	12	UMESH JI DAS	9785928018	uploads/invoices/Laxmi_Invoice_12.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-06 08:43:11.23
15	13	13	SANKAR LAL JI SUTHAR	9751739452	uploads/invoices/Laxmi_Invoice_13.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-06 09:40:11.631
16	14	14	BHAGIRTH JI PUSHRNA	9352668643	uploads/invoices/Laxmi_Invoice_14.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-06 10:00:17.462
17	15	15	UDAI LAL JI	9521883401	uploads/invoices/Laxmi_Invoice_15.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-06 13:25:11.671
18	16	16	KUSHAL JAT	8890867828	uploads/invoices/Laxmi_Invoice_16.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-07 08:41:49.074
19	17	17	BHERU LAL JI	9909024370	uploads/invoices/Laxmi_Invoice_17.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-07 11:43:12.18
20	18	18	VIKASH JI AHIR	8955793746	uploads/invoices/Laxmi_Invoice_18.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-07 12:29:48.207
21	19	19	kamledra ji	9928152270	uploads/invoices/Laxmi_Invoice_19.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-08 08:13:33.436
22	9	FURN-2026-0009	PUSHKAR JI	8107663461	uploads/invoices/Laxmi_Invoice_FURN-2026-0009.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *PUSHKAR JI* ji 🙏,\r\nThank you! Your payment of *₹87,000* for Invoice *#FURN-2026-0009* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹88,000*\r\n• Total Paid: *₹88,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	WhatsApp service not configured or disconnected	\N	2026-11-08 08:21:07.257
23	20	20	SAMBHU SINGH JI	9829677261	uploads/invoices/Laxmi_Invoice_20.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-08 09:40:02.007
24	21	21	BAGDHI LAL JI	7014805387	uploads/invoices/Laxmi_Invoice_21.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-08 10:12:06.751
25	22	FURN-2026-0022	VIKARAM CHARND JI 	8740945077	uploads/invoices/Laxmi_Invoice_FURN-2026-0022.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-09 07:50:23.363
26	23	23	MANOJ JI CHOUBISA	9660397141	uploads/invoices/Laxmi_Invoice_23.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-09 09:24:51.704
27	24	24	JORAWAR SINGH JI	8769741661	uploads/invoices/Laxmi_Invoice_24.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-09 10:11:18.303
28	25	25	BHERU SINGH JI	9929776519	uploads/invoices/Laxmi_Invoice_25.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-09 11:03:40.739
29	26	26	BHAWAS JI CHOUBISA	9214856067	uploads/invoices/Laxmi_Invoice_26.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-10 08:56:13.974
30	27	27	BHURA LAL JI	7689969446	uploads/invoices/Laxmi_Invoice_27.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-10 09:51:49.544
31	28	28	BALVEER SINGH JI	7976516593	uploads/invoices/Laxmi_Invoice_28.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-10 10:06:59.633
32	29	29	BHOTH LAL JI JAT	7600133835	uploads/invoices/Laxmi_Invoice_29.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-10 10:56:49.455
33	30	30	KRISH	9887075739	uploads/invoices/Laxmi_Invoice_30.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-10 11:07:08.771
34	31	FURN-2026-0031	anurag ji	9950871984	uploads/invoices/Laxmi_Invoice_FURN-2026-0031.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-10 11:57:03.776
35	32	FURN-2026-0032	SURESH JI SUTHAR 	8003951602	uploads/invoices/Laxmi_Invoice_FURN-2026-0032.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-10 12:14:11.63
36	33	33	SHIV SINGH JI	7851028590	uploads/invoices/Laxmi_Invoice_33.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-11 09:25:09.721
37	34	34	SOWAN KUWAR JI	9116870386	uploads/invoices/Laxmi_Invoice_34.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-11 12:18:19.972
38	35	35	SANTHI LAL MEENA	9887075739	uploads/invoices/Laxmi_Invoice_35.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-12 06:31:14.066
39	36	36	NANA LAL JI MENARIA	9887075739	uploads/invoices/Laxmi_Invoice_36.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-14 07:30:13.126
40	37	37	KISHAN JI VED	9887075739	uploads/invoices/Laxmi_Invoice_37.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-15 10:17:00.923
41	38	38	KISHAN JI	9351825135	uploads/invoices/Laxmi_Invoice_38.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-16 07:25:25.738
42	39	39	YASHWT JI SEN	9079964467	uploads/invoices/Laxmi_Invoice_39.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-17 10:47:01.245
43	40	40	BHAWER LAL JI	9660563630	uploads/invoices/Laxmi_Invoice_40.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-17 11:45:02.403
44	22	FURN-2026-0022	VIKARAM CHARND JI	8740945077	uploads/invoices/Laxmi_Invoice_FURN-2026-0022.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *VIKARAM CHARND JI* ji 🙏,\r\nThank you! Your payment of *₹15,000* for Invoice *#FURN-2026-0022* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹23,000*\r\n• Total Paid: *₹23,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	WhatsApp service not configured or disconnected	\N	2026-11-19 07:07:02.256
45	32	FURN-2026-0032	SURESH JI SUTHAR	8003951602	uploads/invoices/Laxmi_Invoice_FURN-2026-0032.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *SURESH JI SUTHAR* ji 🙏,\r\nThank you! Your payment of *₹22,000* for Invoice *#FURN-2026-0032* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹43,000*\r\n• Total Paid: *₹43,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	WhatsApp service not configured or disconnected	\N	2026-11-19 07:07:41.197
46	41	41	MOHAN JI MEGHWAL	9784421045	uploads/invoices/Laxmi_Invoice_41.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-19 10:07:03.431
47	42	FURN-2026-0042	RATAN JI SINGH 	9929228336	uploads/invoices/Laxmi_Invoice_FURN-2026-0042.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-19 10:22:38.65
48	43	43	bhawer singh ji	9887075739	uploads/invoices/Laxmi_Invoice_43.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-19 11:25:09.288
49	44	44	JAMANA LAL JI JANWA	9887075739	uploads/invoices/Laxmi_Invoice_44.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-19 14:44:44.547
50	31	FURN-2026-0031	anurag ji	9950871984	uploads/invoices/Laxmi_Invoice_FURN-2026-0031.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *anurag ji* ji 🙏,\r\nThank you! Your payment of *₹24,000* for Invoice *#FURN-2026-0031* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹34,000*\r\n• Total Paid: *₹34,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	WhatsApp service not configured or disconnected	\N	2026-11-19 14:59:04.735
51	24	24	Jorawar Singh Ji	8769741661	uploads/invoices/Laxmi_Invoice_24.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *Jorawar Singh Ji* ji 🙏,\r\nThank you! Your payment of *₹4,000* for Invoice *#24* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹11,300*\r\n• Total Paid: *₹11,300*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	WhatsApp service not configured or disconnected	\N	2026-11-19 15:00:01.025
52	45	45	PREM JI MENARIA	8003949185	uploads/invoices/Laxmi_Invoice_45.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-20 05:54:08.64
53	46	FURN-2026-0046	MUKESH JI KUMAR LAXKAR 	9928131384	uploads/invoices/Laxmi_Invoice_FURN-2026-0046.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-20 07:47:36.585
54	47	FURN-2026-0047	HUKUM SINGH JI 	6376195447	uploads/invoices/Laxmi_Invoice_FURN-2026-0047.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-20 08:07:18.922
55	48	FURN-2026-0048	BHERU SINGH JI 	7568625312	uploads/invoices/Laxmi_Invoice_FURN-2026-0048.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-20 08:15:54.283
56	49	FURN-2026-0049	PUSHKAR JI MENARIA	7357782352	uploads/invoices/Laxmi_Invoice_FURN-2026-0049.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-20 08:26:52.999
57	50	FURN-2026-0050	MITHU LAL JI 	8739890376	uploads/invoices/Laxmi_Invoice_FURN-2026-0050.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-20 08:39:07.498
58	51	FURN-2026-0051	MITUN JI GARG 	6367671518	uploads/invoices/Laxmi_Invoice_FURN-2026-0051.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-20 09:16:08.23
59	52	52	DHUL CHAND JI	9784837118	uploads/invoices/Laxmi_Invoice_52.pdf	\N	failed	WhatsApp service not configured or disconnected	\N	2026-11-20 10:09:00.973
60	44	44	Jamana Lal Ji Janwa	9887075739	uploads/invoices/Laxmi_Invoice_44.pdf	\N	sent	\N	2026-11-20 12:05:09.586	2026-11-20 12:05:04.738
61	53	ADB-2026-0013	RAMESH JI MALI	8107799933	BookingSlip_ADB-2026-0013.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *RAMESH JI MALI* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0013*\n📅 *Target Delivery Date:* *26 Nov 2026*\n🎊 *Event Date:* 25 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹46,500*\n• Advance Paid: *₹46,500*\n• Balance Due on Delivery: *₹0*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-21 11:20:09.815
62	53	FURN-2026-0053	RAMESH JI MALI	8107799933	uploads/invoices/Laxmi_Invoice_FURN-2026-0053.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-21 11:20:13.438
63	54	54	DASHRATH SINGH JI	9680178173	uploads/invoices/Laxmi_Invoice_54.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-21 12:31:51.209
64	54	54	Dashrath Singh Ji	9680178173	uploads/invoices/Laxmi_Invoice_54.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-21 12:32:05.355
65	54	54	Dashrath Singh Ji	9680178173	uploads/invoices/Laxmi_Invoice_54.pdf	\N	sent	\N	2026-11-21 12:33:14.569	2026-11-21 12:33:07.793
66	0	PUR-2026-0010	MAHALAXMI FURNITRE	8005765992	none	🤝 *FULL SETTLEMENT ADVICE: LAXMI ELECTRONICS & FURNITURES*\n\nDear *MAHALAXMI FURNITRE*,\nWe have disbursed the final settlement payment of *₹83,850* for Purchase *#PUR-2026-0010*.\n\n✅ *Settlement Details:*\n• Purchase Total: *₹83,850*\n• Total Disbursed: *₹83,850*\n• Outstanding Balance: *₹0 (Fully Settled)*\n• Payment Mode: CASH\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 04:13:35.252
67	0	PUR-2026-0011	KALIASH JI	6551644666	none	🤝 *FULL SETTLEMENT ADVICE: LAXMI ELECTRONICS & FURNITURES*\n\nDear *KALIASH JI*,\nWe have disbursed the final settlement payment of *₹15,000* for Purchase *#PUR-2026-0011*.\n\n✅ *Settlement Details:*\n• Purchase Total: *₹15,000*\n• Total Disbursed: *₹15,000*\n• Outstanding Balance: *₹0 (Fully Settled)*\n• Payment Mode: CASH\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 04:28:40.089
68	51	FURN-2026-0051	MITUN JI GARG	6367671518	uploads/invoices/Laxmi_Invoice_FURN-2026-0051.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *MITUN JI GARG* ji 🙏,\r\nThank you! Your payment of *₹33,000* for Invoice *#FURN-2026-0051* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹34,000*\r\n• Total Paid: *₹34,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 04:56:49.288
69	0	ADB-2026-0012	MITUN JI GARG	6367671518	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *MITUN JI GARG* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0012* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹34,000*\n• Total Paid: *₹34,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 04:56:59.469
70	46	FURN-2026-0046	MUKESH JI KUMAR LAXKAR	9928131384	uploads/invoices/Laxmi_Invoice_FURN-2026-0046.pdf	💳 *PAYMENT RECEIPT: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *MUKESH JI KUMAR LAXKAR* ji 🙏,\r\nWe have received an installment payment against Invoice *#FURN-2026-0046*.\r\n\r\n💰 *Transaction Details:*\r\n• Installment Received: *₹9,000*\r\n• Payment Mode: CASH\r\n• Date: 22 Nov 2026\r\n\r\n📊 *Updated Account Status:*\r\n• Total Bill Amount: *₹28,200*\r\n• Total Paid: *₹22,200*\r\n• Balance Due: *₹6,000*\r\n\r\n📄 Your updated payment receipt is attached.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 04:57:33.675
71	46	ADB-2026-0007	MUKESH JI KUMAR LAXKAR	9928131384	BookingSlip_ADB-2026-0007.pdf	📋 *BOOKING SLIP: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *MUKESH JI KUMAR LAXKAR* ji 🙏,\nHere is your Booking Slip for Booking *#ADB-2026-0007*.\n\n• Target Delivery: *22 Nov 2026*\n• Total Package: *₹28,200*\n• Advance Paid: *₹13,200*\n• Balance Due on Delivery: *₹6,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 05:10:12.181
94	63	63	MOHAN JI	8107379294	uploads/invoices/Laxmi_Invoice_63.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-23 07:40:56.51
105	67	ADB-2026-0018	KULDEEP JI CHOUDHARY	8949374645	BookingSlip_ADB-2026-0018.pdf	📋 *BOOKING SLIP: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\nHere is your Booking Slip for Booking *#ADB-2026-0018*.\n\n• Target Delivery: *29 Nov 2026*\n• Total Package: *₹42,000*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹42,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-24 07:54:03.068	2026-11-24 07:53:48.525
106	66	ADB-2026-0017	KULDEEP JI CHOUDHARY	8949374645	BookingSlip_ADB-2026-0017.pdf	📋 *BOOKING SLIP: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\nHere is your Booking Slip for Booking *#ADB-2026-0017*.\n\n• Target Delivery: *26 Nov 2026*\n• Total Package: *₹44,000*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹44,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-24 07:55:04.466	2026-11-24 07:55:01.414
107	67	ADB-2026-0018	KULDEEP JI CHOUDHARY	8949374645	BookingSlip_ADB-2026-0018.pdf	📋 *BOOKING SLIP: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\nHere is your Booking Slip for Booking *#ADB-2026-0018*.\n\n• Target Delivery: *29 Nov 2026*\n• Total Package: *₹42,000*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹42,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-24 07:55:06.685	2026-11-24 07:55:03.933
72	55	ADB-2026-0014	VIJAYNDRA  KUMAR JI JHUTHWAT	9413094809	BookingSlip_ADB-2026-0014.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *VIJAYNDRA  KUMAR JI JHUTHWAT* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0014*\n📅 *Target Delivery Date:* *22 Nov 2026*\n🎊 *Event Date:* 22 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹34,200*\n• Advance Paid: *₹4,000*\n• Balance Due on Delivery: *₹30,200*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 05:54:24.585
73	55	FURN-2026-0055	VIJAYNDRA  KUMAR JI JHUTHWAT 	9413094809	uploads/invoices/Laxmi_Invoice_FURN-2026-0055.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 05:54:28.999
74	55	ADB-2026-0014	VIJAYNDRA  KUMAR JI JHUTHWAT	9413094809	BookingSlip_ADB-2026-0014.pdf	📋 *BOOKING SLIP: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *VIJAYNDRA  KUMAR JI JHUTHWAT* ji 🙏,\nHere is your Booking Slip for Booking *#ADB-2026-0014*.\n\n• Target Delivery: *22 Nov 2026*\n• Total Package: *₹34,200*\n• Advance Paid: *₹4,000*\n• Balance Due on Delivery: *₹30,200*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-22 06:05:05.97	2026-11-22 06:04:52.295
75	56	56	MANJU JI JAWAT	8279245976	uploads/invoices/Laxmi_Invoice_56.pdf	\N	sent	\N	2026-11-22 06:46:16.172	2026-11-22 06:46:11.074
76	3	FURN-2026-0003	KISHAN LAL JI MENARIA	7738566584	uploads/invoices/Laxmi_Invoice_FURN-2026-0003.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *KISHAN LAL JI MENARIA* ji 🙏,\r\nThank you! Your payment of *₹45,000* for Invoice *#FURN-2026-0003* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹55,000*\r\n• Total Paid: *₹55,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 08:56:24.715
77	57	ELEC-2026-0057	KISHAN LAL JI MENARIA	7738566584	uploads/invoices/Laxmi_Invoice_ELEC-2026-0057.pdf	⚡ *DELIVERY INVOICE: LAXMI ELECTRONICS*\r\n\r\nNamaste *KISHAN LAL JI MENARIA* ji 🙏,\r\nYour electronics delivery for Booking *#ADB-2026-0001* has been billed and prepared!\r\n\r\n🧾 *Invoice Number:* *ELEC-2026-0057*\r\n📅 *Dispatch Date:* 2026-11-22\r\n\r\n📺 *Items Delivered:*\r\n• *WA40F08D1CTL* (Qty: 1)\r\n\r\n💳 *Payment Ledger:*\r\n• Invoice Total: *₹20,800*\r\n• Paid with Delivery: *₹20,800*\r\n• Remaining Booking Balance: *₹0*\r\n\r\n📄 Attached is your delivery tax invoice with warranty coverage.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 08:56:40.962
78	46	FURN-2026-0046	MUKESH JI KUMAR LAXKAR	9928131384	uploads/invoices/Laxmi_Invoice_FURN-2026-0046.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *MUKESH JI KUMAR LAXKAR* ji 🙏,\r\nThank you! Your payment of *₹6,000* for Invoice *#FURN-2026-0046* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹28,200*\r\n• Total Paid: *₹28,200*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 08:58:43.093
79	58	58	KAILASH SINGH JI	9511537846	uploads/invoices/Laxmi_Invoice_58.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 09:00:31.725
80	0	ADB-2026-0007	MUKESH JI KUMAR LAXKAR	9928131384	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *MUKESH JI KUMAR LAXKAR* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0007* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹28,200*\n• Total Paid: *₹28,200*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 09:02:59.577
81	59	ADB-2026-0015	GANPAT JI SHARMA	9024587351	BookingSlip_ADB-2026-0015.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *GANPAT JI SHARMA* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0015*\n📅 *Target Delivery Date:* *22 Nov 2026*\n🎊 *Event Date:* 22 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹1,35,000*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹1,35,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 09:46:01.987
82	59	FURN-2026-0059	GANPAT JI SHARMA 	9024587351	uploads/invoices/Laxmi_Invoice_FURN-2026-0059.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 09:46:04.801
83	59	FURN-2026-0059	GANPAT JI SHARMA	9024587351	uploads/invoices/Laxmi_Invoice_FURN-2026-0059.pdf	💳 *PAYMENT RECEIPT: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *GANPAT JI SHARMA* ji 🙏,\r\nWe have received an installment payment against Invoice *#FURN-2026-0059*.\r\n\r\n💰 *Transaction Details:*\r\n• Installment Received: *₹80,000*\r\n• Payment Mode: UPI\r\n• Date: 22 Nov 2026\r\n\r\n📊 *Updated Account Status:*\r\n• Total Bill Amount: *₹1,35,000*\r\n• Total Paid: *₹80,000*\r\n• Balance Due: *₹55,000*\r\n\r\n📄 Your updated payment receipt is attached.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 09:54:39.42
84	59	FURN-2026-0059	GANPAT JI SHARMA	9024587351	uploads/invoices/Laxmi_Invoice_FURN-2026-0059.pdf	💳 *PAYMENT RECEIPT: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *GANPAT JI SHARMA* ji 🙏,\r\nWe have received an installment payment against Invoice *#FURN-2026-0059*.\r\n\r\n💰 *Transaction Details:*\r\n• Installment Received: *₹50,000*\r\n• Payment Mode: CASH\r\n• Date: 22 Nov 2026\r\n\r\n📊 *Updated Account Status:*\r\n• Total Bill Amount: *₹1,35,000*\r\n• Total Paid: *₹1,30,000*\r\n• Balance Due: *₹5,000*\r\n\r\n📄 Your updated payment receipt is attached.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 09:54:58.452
85	60	ADB-2026-0016	MANOJ KUMAR JI BHOI	9680976654	BookingSlip_ADB-2026-0016.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *MANOJ KUMAR JI BHOI* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0016*\n📅 *Target Delivery Date:* *28 Nov 2026*\n🎊 *Event Date:* 28 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹14,000*\n• Advance Paid: *₹13,500*\n• Balance Due on Delivery: *₹500*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 10:04:07.318
86	60	FURN-2026-0060	MANOJ KUMAR JI BHOI	9680976654	uploads/invoices/Laxmi_Invoice_FURN-2026-0060.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 10:04:10.474
87	60	ADB-2026-0016	MANOJ KUMAR JI BHOI	9680976654	BookingSlip_ADB-2026-0016.pdf	📋 *BOOKING SLIP: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *MANOJ KUMAR JI BHOI* ji 🙏,\nHere is your Booking Slip for Booking *#ADB-2026-0016*.\n\n• Target Delivery: *28 Nov 2026*\n• Total Package: *₹14,000*\n• Advance Paid: *₹13,500*\n• Balance Due on Delivery: *₹500*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 10:04:19.579
88	61	61	PUSHAKR LAL JI MENNA	8302101565	uploads/invoices/Laxmi_Invoice_61.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-22 10:39:46.325
89	62	62	BALU DAS JI	9574951370	uploads/invoices/Laxmi_Invoice_62.pdf	\N	sent	\N	2026-11-22 13:18:31.073	2026-11-22 13:18:26.067
90	55	FURN-2026-0055	VIJAYNDRA  KUMAR JI JHUTHWAT	9413094809	uploads/invoices/Laxmi_Invoice_FURN-2026-0055.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *VIJAYNDRA  KUMAR JI JHUTHWAT* ji 🙏,\r\nThank you! Your payment of *₹30,200* for Invoice *#FURN-2026-0055* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹34,200*\r\n• Total Paid: *₹34,200*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-23 04:56:28.417
91	0	ADB-2026-0014	VIJAYNDRA  KUMAR JI JHUTHWAT	9413094809	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *VIJAYNDRA  KUMAR JI JHUTHWAT* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0014* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹34,200*\n• Total Paid: *₹34,200*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-23 04:56:38.76
92	59	FURN-2026-0059	GANPAT JI SHARMA	9024587351	uploads/invoices/Laxmi_Invoice_FURN-2026-0059.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *GANPAT JI SHARMA* ji 🙏,\r\nThank you! Your payment of *₹5,000* for Invoice *#FURN-2026-0059* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹1,35,000*\r\n• Total Paid: *₹1,35,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-23 04:57:16.277
93	0	ADB-2026-0015	GANPAT JI SHARMA	9024587351	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *GANPAT JI SHARMA* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0015* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹1,35,000*\n• Total Paid: *₹1,35,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-23 04:57:26.824
95	64	64	CASH	9887075739	uploads/invoices/Laxmi_Invoice_64.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-23 10:03:47.181
96	0	PUR-2026-0012	GANPAT JI MODI BED	8094228254	none	🤝 *FULL SETTLEMENT ADVICE: LAXMI ELECTRONICS & FURNITURES*\n\nDear *GANPAT JI MODI BED*,\nWe have disbursed the final settlement payment of *₹99,000* for Purchase *#PUR-2026-0012*.\n\n✅ *Settlement Details:*\n• Purchase Total: *₹99,000*\n• Total Disbursed: *₹99,000*\n• Outstanding Balance: *₹0 (Fully Settled)*\n• Payment Mode: CASH\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-23 10:33:17.365
178	103	FURN-2026-0096	CHAMPA JI SUTHAR 	9649451600	uploads/invoices/Laxmi_Invoice_FURN-2026-0096.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-01 05:51:45.234
97	65	ELEC-2026-0065	RATAN JI SINGH	9929228336	uploads/invoices/Laxmi_Invoice_ELEC-2026-0065.pdf	⚡ *DELIVERY INVOICE: LAXMI ELECTRONICS*\r\n\r\nNamaste *RATAN JI SINGH* ji 🙏,\r\nYour electronics delivery for Booking *#ADB-2026-0006* has been billed and prepared!\r\n\r\n🧾 *Invoice Number:* *ELEC-2026-0065*\r\n📅 *Dispatch Date:* 2026-11-24\r\n\r\n📺 *Items Delivered:*\r\n• *WA40F08D1CTL* (Qty: 1)\r\n\r\n💳 *Payment Ledger:*\r\n• Invoice Total: *₹21,000*\r\n• Paid with Delivery: *₹21,000*\r\n• Remaining Booking Balance: *₹59,000*\r\n\r\n📄 Attached is your delivery tax invoice with warranty coverage.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-24 06:06:11.866
98	47	FURN-2026-0047	HUKUM SINGH JI	6376195447	uploads/invoices/Laxmi_Invoice_FURN-2026-0047.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *HUKUM SINGH JI* ji 🙏,\r\nThank you! Your payment of *₹40,000* for Invoice *#FURN-2026-0047* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹51,000*\r\n• Total Paid: *₹51,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-24 06:06:21.429
99	42	FURN-2026-0042	RATAN JI SINGH	9929228336	uploads/invoices/Laxmi_Invoice_FURN-2026-0042.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *RATAN JI SINGH* ji 🙏,\r\nThank you! Your payment of *₹59,000* for Invoice *#FURN-2026-0042* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹75,000*\r\n• Total Paid: *₹75,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-24 06:26:18.251
100	66	ADB-2026-0017	KULDEEP JI CHOUDHARY	8949374645	BookingSlip_ADB-2026-0017.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0017*\n📅 *Target Delivery Date:* *26 Nov 2026*\n🎊 *Event Date:* 26 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹44,000*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹44,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-24 07:48:15.867
101	66	FURN-2026-0066	KULDEEP JI CHOUDHARY 	8949374645	uploads/invoices/Laxmi_Invoice_FURN-2026-0066.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-24 07:48:18.278
102	67	ADB-2026-0018	KULDEEP JI CHOUDHARY	8949374645	BookingSlip_ADB-2026-0018.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0018*\n📅 *Target Delivery Date:* *29 Nov 2026*\n🎊 *Event Date:* 29 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹42,000*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹42,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-24 07:52:34.607
103	67	FURN-2026-0067	KULDEEP JI CHOUDHARY 	8949374645	uploads/invoices/Laxmi_Invoice_FURN-2026-0067.pdf	\N	failed	Bot API error (500): {"error":"Cannot read properties of undefined (reading 'id')"}	\N	2026-11-24 07:52:37.461
104	66	ADB-2026-0017	KULDEEP JI CHOUDHARY	8949374645	BookingSlip_ADB-2026-0017.pdf	📋 *BOOKING SLIP: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\nHere is your Booking Slip for Booking *#ADB-2026-0017*.\n\n• Target Delivery: *26 Nov 2026*\n• Total Package: *₹44,000*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹44,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-24 07:54:00.173	2026-11-24 07:53:48.476
108	0	PUR-2026-0013	SENRISE CHAIR	9460741230	none	🤝 *FULL SETTLEMENT ADVICE: LAXMI ELECTRONICS & FURNITURES*\n\nDear *SENRISE CHAIR*,\nWe have disbursed the final settlement payment of *₹35,270* for Purchase *#PUR-2026-0013*.\n\n✅ *Settlement Details:*\n• Purchase Total: *₹35,270*\n• Total Disbursed: *₹35,270*\n• Outstanding Balance: *₹0 (Fully Settled)*\n• Payment Mode: CASH\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-24 09:19:49.377	2026-11-24 09:19:46.338
109	68	ADB-2026-0019	BABU LAL JI DANGI	9950239148	BookingSlip_ADB-2026-0019.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *BABU LAL JI DANGI* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0019*\n📅 *Target Delivery Date:* *24 Nov 2026*\n🎊 *Event Date:* 24 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹33,000*\n• Advance Paid: *₹33,000*\n• Balance Due on Delivery: *₹0*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-24 09:40:37.176	2026-11-24 09:40:33.771
110	68	FURN-2026-0068	BABU LAL JI DANGI 	9950239148	uploads/invoices/Laxmi_Invoice_FURN-2026-0068.pdf	\N	sent	\N	2026-11-24 09:40:43.489	2026-11-24 09:40:39.493
111	0	ADB-2026-0019	BABU LAL JI DANGI	9950239148	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *BABU LAL JI DANGI* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0019* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹33,000*\n• Total Paid: *₹33,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-24 09:40:50.753	2026-11-24 09:40:48.178
112	69	69	MANGI LAL JI	9636208063	uploads/invoices/Laxmi_Invoice_69.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-25 05:10:27.169
113	70	70	BHERU LAL JI	7340265651	uploads/invoices/Laxmi_Invoice_70.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-25 05:54:40.492
179	104	96	KRISH SHARMA	0000000000	uploads/invoices/Laxmi_Invoice_96.pdf	\N	failed	Invalid Number	\N	2026-12-01 09:05:29.539
114	71	ADB-2026-0020	RODI LAL JI MEGHWAL	9950164002	BookingSlip_ADB-2026-0020.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *RODI LAL JI MEGHWAL* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0020*\n📅 *Target Delivery Date:* *30 Nov 2026*\n🎊 *Event Date:* 29 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹60,000*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹60,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-25 07:53:46.49
115	71	FURN-2026-0071	RODI LAL JI MEGHWAL	9950164002	uploads/invoices/Laxmi_Invoice_FURN-2026-0071.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-25 07:53:49.914
116	71	FURN-2026-0071	RODI LAL JI MEGHWAL	9950164002	uploads/invoices/Laxmi_Invoice_FURN-2026-0071.pdf	💳 *PAYMENT RECEIPT: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *RODI LAL JI MEGHWAL* ji 🙏,\r\nWe have received an installment payment against Invoice *#FURN-2026-0071*.\r\n\r\n💰 *Transaction Details:*\r\n• Installment Received: *₹39,000*\r\n• Payment Mode: CASH\r\n• Date: 25 Nov 2026\r\n\r\n📊 *Updated Account Status:*\r\n• Total Bill Amount: *₹42,000*\r\n• Total Paid: *₹39,000*\r\n• Balance Due: *₹3,000*\r\n\r\n📄 Your updated payment receipt is attached.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-25 10:08:09.56
117	72	ELEC-2026-0072	RODI LAL JI MEGHWAL	9950164002	uploads/invoices/Laxmi_Invoice_ELEC-2026-0072.pdf	⚡ *DELIVERY INVOICE: LAXMI ELECTRONICS*\r\n\r\nNamaste *RODI LAL JI MEGHWAL* ji 🙏,\r\nYour electronics delivery for Booking *#ADB-2026-0020* has been billed and prepared!\r\n\r\n🧾 *Invoice Number:* *ELEC-2026-0072*\r\n📅 *Dispatch Date:* 2026-11-25\r\n\r\n📺 *Items Delivered:*\r\n• *SAMSUNG REF RR20H2723UZ/NL* (Qty: 1)\r\n\r\n💳 *Payment Ledger:*\r\n• Invoice Total: *₹18,000*\r\n• Paid with Delivery: *₹18,000*\r\n• Remaining Booking Balance: *₹3,000*\r\n\r\n📄 Attached is your delivery tax invoice with warranty coverage.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-25 10:09:51.067
118	73	ADB-2026-0021	KAVITA JI SUTHAR	8619014465	BookingSlip_ADB-2026-0021.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KAVITA JI SUTHAR* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0021*\n📅 *Target Delivery Date:* *29 Nov 2026*\n🎊 *Event Date:* 29 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹8,500*\n• Advance Paid: *₹8,500*\n• Balance Due on Delivery: *₹0*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-25 10:31:24.185
119	73	FURN-2026-0073	KAVITA JI SUTHAR	8619014465	uploads/invoices/Laxmi_Invoice_FURN-2026-0073.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-25 10:31:27.469
120	74	74	LOGAR JI	4456665555	uploads/invoices/Laxmi_Invoice_74.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-25 11:35:43.104
121	0	ADB-2026-0013	RAMESH JI MALI	8107799933	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *RAMESH JI MALI* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0013* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹46,500*\n• Total Paid: *₹46,500*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-26 03:49:13.147
122	75	75	OM PRAKASH JI MENARIA	8696761395	uploads/invoices/Laxmi_Invoice_75.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-26 07:15:30.257
123	47	FURN-2026-0047	HUKUM SINGH JI	6376195447	uploads/invoices/Laxmi_Invoice_FURN-2026-0047.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *HUKUM SINGH JI* ji 🙏,\r\nThank you! Your payment of *₹40,000* for Invoice *#FURN-2026-0047* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹51,000*\r\n• Total Paid: *₹51,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-27 07:17:14.052
124	0	ADB-2026-0008	HUKUM SINGH JI	6376195447	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *HUKUM SINGH JI* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0008* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹51,000*\n• Total Paid: *₹51,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-27 07:17:25.168
125	76	76	VISWA NATH SINGH JI CHOHAN	8239474139	uploads/invoices/Laxmi_Invoice_76.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-27 07:58:59.52
126	77	77	VINOD JI	9784262375	uploads/invoices/Laxmi_Invoice_77.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-27 08:52:01.444
127	77	77	Vinod Ji	9784262375	uploads/invoices/Laxmi_Invoice_77.pdf	Hello Vinod Ji, your invoice #77 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹12,000 (Paid). Please find your updated bill attached.	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-27 08:54:20.434
128	0	ADB-2026-0021	KAVITA JI SUTHAR	8619014465	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KAVITA JI SUTHAR* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0021* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹8,500*\n• Total Paid: *₹8,500*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-27 09:34:09.325
129	50	FURN-2026-0050	MITHU LAL JI	8739890376	uploads/invoices/Laxmi_Invoice_FURN-2026-0050.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *MITHU LAL JI* ji 🙏,\r\nThank you! Your payment of *₹70,000* for Invoice *#FURN-2026-0050* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹81,000*\r\n• Total Paid: *₹81,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-27 10:09:01.26
130	0	ADB-2026-0011	MITHU LAL JI	8739890376	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *MITHU LAL JI* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0011* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹81,000*\n• Total Paid: *₹81,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-27 10:09:37.219
131	0	ADB-2026-0022	ROSHAN JI KIR	9875734230	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *ROSHAN JI KIR* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0022* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹52,000*\n• Total Paid: *₹52,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-11-27 12:39:08.093
132	79	79	Kamal singh ji Sundarpura	0000000000	uploads/invoices/Laxmi_Invoice_79.pdf	\N	failed	Invalid Number	\N	2026-11-27 14:35:01.731
133	79	79	Kamal Singh Ji Sundarpura	0000000000	uploads/invoices/Laxmi_Invoice_79.pdf	Hello Kamal Singh Ji Sundarpura, your invoice #79 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹2,000 (Paid). Please find your updated bill attached.	failed	Invalid Number	\N	2026-11-27 14:36:22.018
134	79	79	Kamal Singh Ji Sundarpura	0000000000	uploads/invoices/Laxmi_Invoice_79.pdf	Hello Kamal Singh Ji Sundarpura, your invoice #79 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹2,000 (Paid). Please find your updated bill attached.	failed	Invalid Number	\N	2026-11-27 14:36:42.429
135	79	79	Kamal Singh Ji Sundarpura	0000000000	uploads/invoices/Laxmi_Invoice_79.pdf	Hello Kamal Singh Ji Sundarpura, your invoice #79 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹2,100 (Due: ₹2,000). Please find your updated bill attached.	failed	Invalid Number	\N	2026-11-27 14:37:40.439
136	63	63	Mohan Ji	8107379294	uploads/invoices/Laxmi_Invoice_63.pdf	Hello Mohan Ji, your invoice #63 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹28,000 (Paid). Please find your updated bill attached.	sent	\N	2026-11-27 17:24:14.114	2026-11-27 17:24:07.061
137	66	FURN-2026-0066	KULDEEP JI CHOUDHARY	8949374645	uploads/invoices/Laxmi_Invoice_FURN-2026-0066.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\r\nThank you! Your payment of *₹44,000* for Invoice *#FURN-2026-0066* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹44,000*\r\n• Total Paid: *₹44,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-28 03:41:53.734	2026-11-28 03:41:47.4
138	0	ADB-2026-0017	KULDEEP JI CHOUDHARY	8949374645	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0017* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹44,000*\n• Total Paid: *₹44,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-28 03:42:07.969	2026-11-28 03:42:03.408
139	80	80	SADIK MOHHAMAD JI	8058722107	uploads/invoices/Laxmi_Invoice_80.pdf	\N	sent	\N	2026-11-28 07:03:56.221	2026-11-28 07:03:48.966
140	81	81	LAXAMAN JI SAVANA	7851028476	uploads/invoices/Laxmi_Invoice_81.pdf	\N	sent	\N	2026-11-28 08:22:29.227	2026-11-28 08:22:23.949
141	81	81	Laxaman Ji Savana	7851028476	uploads/invoices/Laxmi_Invoice_81.pdf	Hello Laxaman Ji Savana, your invoice #81 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹10,300 (Due: ₹5,300). Please find your updated bill attached.	sent	\N	2026-11-28 08:24:25.118	2026-11-28 08:24:18.805
142	82	ADB-2026-0023	RAMESH JI KHEDAWAT	9024073754	BookingSlip_ADB-2026-0023.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *RAMESH JI KHEDAWAT* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0023*\n📅 *Target Delivery Date:* *30 Nov 2026*\n🎊 *Event Date:* 30 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹42,000*\n• Advance Paid: *₹42,000*\n• Balance Due on Delivery: *₹0*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-28 10:41:06.726	2026-11-28 10:41:01.414
143	82	FURN-2026-0082	RAMESH JI KHEDAWAT 	9024073754	uploads/invoices/Laxmi_Invoice_FURN-2026-0082.pdf	\N	sent	\N	2026-11-28 10:41:14.472	2026-11-28 10:41:09.673
144	83	ADB-2026-0024	GABHI LAL JI	9945971524	BookingSlip_ADB-2026-0024.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *GABHI LAL JI* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0024*\n📅 *Target Delivery Date:* *28 Nov 2026*\n🎊 *Event Date:* 28 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹20,000*\n• Advance Paid: *₹20,000*\n• Balance Due on Delivery: *₹0*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-28 11:01:59.55	2026-11-28 11:01:54.206
145	83	FURN-2026-0083	GABHI LAL JI 	9945971524	uploads/invoices/Laxmi_Invoice_FURN-2026-0083.pdf	\N	sent	\N	2026-11-28 11:02:06.748	2026-11-28 11:02:02.014
146	81	81	Laxaman Ji Savana	7851028476	uploads/invoices/Laxmi_Invoice_81.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *Laxaman Ji Savana* ji 🙏,\r\nThank you! Your payment of *₹5,300* for Invoice *#81* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹10,300*\r\n• Total Paid: *₹10,300*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-28 11:30:34.744	2026-11-28 11:30:28.24
147	0	ADB-2026-0024	GABHI LAL JI	9945971524	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *GABHI LAL JI* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0024* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹20,000*\n• Total Paid: *₹20,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-29 05:23:19.27	2026-11-29 05:23:14.327
148	84	84	HITESH JI MENARIA	9982433217	uploads/invoices/Laxmi_Invoice_84.pdf	\N	sent	\N	2026-11-29 05:55:57.611	2026-11-29 05:55:51.008
149	85	85	CASH	9887075739	uploads/invoices/Laxmi_Invoice_85.pdf	\N	sent	\N	2026-11-29 06:32:33.9	2026-11-29 06:32:27.434
150	86	ADB-2026-0025	INDAR SINGH JI	9509787423	BookingSlip_ADB-2026-0025.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *INDAR SINGH JI* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0025*\n📅 *Target Delivery Date:* *28 Feb 2027*\n🎊 *Event Date:* 18 Feb 2027\n\n💰 *Payment Details:*\n• Total Package: *₹98,100*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹98,100*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-29 10:53:40.097	2026-11-29 10:53:34.429
151	86	FURN-2026-0086	INDAR SINGH JI 	9509787423	uploads/invoices/Laxmi_Invoice_FURN-2026-0086.pdf	\N	sent	\N	2026-11-29 10:53:47.724	2026-11-29 10:53:43.026
152	86	ADB-2026-0025	INDAR SINGH JI	9509787423	BookingSlip_ADB-2026-0025.pdf	📋 *BOOKING SLIP: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *INDAR SINGH JI* ji 🙏,\nHere is your Booking Slip for Booking *#ADB-2026-0025*.\n\n• Target Delivery: *28 Feb 2027*\n• Total Package: *₹1,12,000*\n• Advance Paid: *₹5,100*\n• Balance Due on Delivery: *₹1,06,900*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-29 11:00:21.591	2026-11-29 11:00:16.152
153	87	87	KALU SINGH JI SHAKTAWAT	7976267691	uploads/invoices/Laxmi_Invoice_87.pdf	\N	sent	\N	2026-11-29 11:14:46.342	2026-11-29 11:14:39.674
154	88	88	SANKAR JI DANGI	7990479862	uploads/invoices/Laxmi_Invoice_88.pdf	\N	sent	\N	2026-11-29 11:53:19.112	2026-11-29 11:53:12.584
155	89	89	KAMLESH JI TELI	9784243613	uploads/invoices/Laxmi_Invoice_89.pdf	\N	sent	\N	2026-11-29 11:58:12.496	2026-11-29 11:58:05.98
156	89	89	Kamlesh Ji Teli	9784243613	uploads/invoices/Laxmi_Invoice_89.pdf	Hello Kamlesh Ji Teli, your invoice #89 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹15,700 (Paid). Please find your updated bill attached.	sent	\N	2026-11-29 11:59:22.636	2026-11-29 11:59:16.117
157	90	ADB-2026-0026	RAHUL SINGH JI RANAWAT	6378754067	BookingSlip_ADB-2026-0026.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *RAHUL SINGH JI RANAWAT* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0026*\n📅 *Target Delivery Date:* *30 Nov 2026*\n🎊 *Event Date:* 30 Nov 2026\n\n💰 *Payment Details:*\n• Total Package: *₹1,45,409.275*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹1,45,409.275*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-30 06:20:35.527	2026-11-30 06:20:31.432
158	90	FURN-2026-0090	RAHUL SINGH JI RANAWAT	6378754067	uploads/invoices/Laxmi_Invoice_FURN-2026-0090.pdf	\N	sent	\N	2026-11-30 06:20:42.99	2026-11-30 06:20:38.259
161	90	ADB-2026-0026	RAHUL SINGH JI RANAWAT	6378754067	BookingSlip_ADB-2026-0026.pdf	📋 *BOOKING SLIP: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *RAHUL SINGH JI RANAWAT* ji 🙏,\nHere is your Booking Slip for Booking *#ADB-2026-0026*.\n\n• Target Delivery: *30 Nov 2026*\n• Total Package: *₹1,35,000*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹1,35,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-30 06:27:14.959	2026-11-30 06:27:09.409
180	73	FURN-2026-0073	KAVITA JI SUTHAR	8619014465	uploads/invoices/Laxmi_Invoice_FURN-2026-0073.pdf	Hello KAVITA JI SUTHAR, your invoice #FURN-2026-0073 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹8,100 (Paid). Please find your updated bill attached.	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-01 11:37:12.272
162	92	ELEC-2026-0092	RAHUL SINGH JI RANAWAT	6378754067	uploads/invoices/Laxmi_Invoice_ELEC-2026-0092.pdf	⚡ *DELIVERY INVOICE: LAXMI ELECTRONICS*\r\n\r\nNamaste *RAHUL SINGH JI RANAWAT* ji 🙏,\r\nYour electronics delivery for Booking *#ADB-2026-0026* has been billed and prepared!\r\n\r\n🧾 *Invoice Number:* *ELEC-2026-0092*\r\n📅 *Dispatch Date:* 2026-11-30\r\n\r\n📺 *Items Delivered:*\r\n• *RR20H2712HV/NL REF SAMSUNG * (Qty: 1)\r\n  - Serial: `84774777`\r\n• *JAJOT 12KG SEMI AUTO WM* (Qty: 1)\r\n  - Serial: `847774`\r\n\r\n💳 *Payment Ledger:*\r\n• Invoice Total: *₹30,900*\r\n• Paid with Delivery: *₹30,900*\r\n• Remaining Booking Balance: *₹1,04,100*\r\n\r\n📄 Attached is your delivery tax invoice with warranty coverage.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-30 06:54:17.835	2026-11-30 06:54:10.774
174	71	FURN-2026-0071	RODI LAL JI MEGHWAL	9950164002	uploads/invoices/Laxmi_Invoice_FURN-2026-0071.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *RODI LAL JI MEGHWAL* ji 🙏,\r\nThank you! Your payment of *₹3,000* for Invoice *#FURN-2026-0071* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹42,000*\r\n• Total Paid: *₹42,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-30 12:03:35.407	2026-11-30 12:03:28.89
165	92	ELEC-2026-0092	Rahul Singh Ji Ranawat	6378754067	uploads/invoices/Laxmi_Invoice_ELEC-2026-0092.pdf	Hello Rahul Singh Ji Ranawat, your invoice #ELEC-2026-0092 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹30,900 (Paid). Please find your updated bill attached.	sent	\N	2026-11-30 07:31:07.077	2026-11-30 07:31:00.335
167	90	FURN-2026-0090	Rahul Singh Ji Ranawat	6378754067	uploads/invoices/Laxmi_Invoice_FURN-2026-0090.pdf	Hello Rahul Singh Ji Ranawat, your invoice #FURN-2026-0090 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹1,04,100 (Due: ₹1,04,100). Please find your updated bill attached.	sent	\N	2026-11-30 07:36:03.695	2026-11-30 07:35:56.828
168	90	FURN-2026-0090	Rahul Singh Ji Ranawat	6378754067	uploads/invoices/Laxmi_Invoice_FURN-2026-0090.pdf	Hello Rahul Singh Ji Ranawat, your invoice #FURN-2026-0090 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹80,300 (Due: ₹80,300). Please find your updated bill attached.	sent	\N	2026-11-30 07:38:01.873	2026-11-30 07:37:55.19
169	90	FURN-2026-0090	Rahul Singh Ji Ranawat	6378754067	uploads/invoices/Laxmi_Invoice_FURN-2026-0090.pdf	Hello Rahul Singh Ji Ranawat, your invoice #FURN-2026-0090 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹1,04,100 (Due: ₹1,04,100). Please find your updated bill attached.	sent	\N	2026-11-30 07:40:01.521	2026-11-30 07:39:55.12
170	94	94	KAILASH JI MENARIA	9636113732	uploads/invoices/Laxmi_Invoice_94.pdf	\N	sent	\N	2026-11-30 09:49:17.439	2026-11-30 09:49:10.773
171	95	ADB-2026-0028	JAGDISH JI JAWAT	9571034728	BookingSlip_ADB-2026-0028.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *JAGDISH JI JAWAT* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0028*\n📅 *Target Delivery Date:* *1 Dec 2026*\n🎊 *Event Date:* 1 Dec 2026\n\n💰 *Payment Details:*\n• Total Package: *₹30,000*\n• Advance Paid: *₹5,000*\n• Balance Due on Delivery: *₹25,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-30 11:03:22.368	2026-11-30 11:03:18.299
172	95	FURN-2026-0095	JAGDISH JI JAWAT	9571034728	uploads/invoices/Laxmi_Invoice_FURN-2026-0095.pdf	\N	sent	\N	2026-11-30 11:03:29.403	2026-11-30 11:03:24.717
173	90	FURN-2026-0090	Rahul Singh Ji Ranawat	6378754067	uploads/invoices/Laxmi_Invoice_FURN-2026-0090.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *Rahul Singh Ji Ranawat* ji 🙏,\r\nThank you! Your payment of *₹1,04,100* for Invoice *#FURN-2026-0090* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹1,04,100*\r\n• Total Paid: *₹1,04,100*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	sent	\N	2026-11-30 12:03:16.102	2026-11-30 12:03:10.665
175	102	95	RAMESH JI	5446666465	uploads/invoices/Laxmi_Invoice_95.pdf	\N	sent	\N	2026-11-30 12:34:12.781	2026-11-30 12:34:06.283
176	54	54	Dashrath Singh Ji	9680178173	uploads/invoices/Laxmi_Invoice_54.pdf	🔔 *Payment Due Reminder*\r\n\r\nHello Dashrath Singh Ji,\r\nThis is a gentle reminder regarding the outstanding balance for Invoice #54.\r\n\r\n*Total Amount:* ₹21,800\r\n*Paid so far:* ₹19,500\r\n*Pending Due:* ₹2,300\r\n\r\nPlease arrange the payment at your earliest convenience.\r\n\r\n*Laxmi Electronics & Furnitures*\r\nPhone: +91 820 939 9683	sent	\N	2026-11-30 12:36:35.163	2026-11-30 12:36:27.483
177	103	ADB-2026-0029	CHAMPA JI SUTHAR	9649451600	BookingSlip_ADB-2026-0029.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *CHAMPA JI SUTHAR* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0029*\n📅 *Target Delivery Date:* *1 Dec 2026*\n🎊 *Event Date:* 1 Dec 2026\n\n💰 *Payment Details:*\n• Total Package: *₹41,400*\n• Advance Paid: *₹0*\n• Balance Due on Delivery: *₹41,400*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-01 05:51:41.445
181	54	54	Dashrath Singh Ji	9680178173	uploads/invoices/Laxmi_Invoice_54.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *Dashrath Singh Ji* ji 🙏,\r\nThank you! Your payment of *₹2,300* for Invoice *#54* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹21,800*\r\n• Total Paid: *₹21,800*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-01 12:15:47.193
182	105	ADB-2026-0030	LOGAR JI	7688960135	BookingSlip_ADB-2026-0030.pdf	🎉 *BOOKING CONFIRMATION: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *LOGAR JI* ji 🙏,\nYour advance package booking has been confirmed!\n\n🔖 *Booking Reference:* *ADB-2026-0030*\n📅 *Target Delivery Date:* *2 Dec 2026*\n🎊 *Event Date:* 2 Dec 2026\n\n💰 *Payment Details:*\n• Total Package: *₹80,000*\n• Advance Paid: *₹50,000*\n• Balance Due on Delivery: *₹30,000*\n\n📄 Your official Booking Slip PDF is attached below.\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-01 14:07:03.132
183	105	FURN-2026-0097	LOGAR JI 	7688960135	uploads/invoices/Laxmi_Invoice_FURN-2026-0097.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-01 14:07:06.154
184	67	FURN-2026-0067	KULDEEP JI CHOUDHARY	8949374645	uploads/invoices/Laxmi_Invoice_FURN-2026-0067.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\r\nThank you! Your payment of *₹42,000* for Invoice *#FURN-2026-0067* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹42,000*\r\n• Total Paid: *₹42,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-02 06:33:06.655
185	0	ADB-2026-0018	KULDEEP JI CHOUDHARY	8949374645	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *KULDEEP JI CHOUDHARY* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0018* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹42,000*\n• Total Paid: *₹42,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-02 06:33:17.212
186	60	FURN-2026-0060	MANOJ KUMAR JI BHOI	9680976654	uploads/invoices/Laxmi_Invoice_FURN-2026-0060.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *MANOJ KUMAR JI BHOI* ji 🙏,\r\nThank you! Your payment of *₹500* for Invoice *#FURN-2026-0060* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹14,000*\r\n• Total Paid: *₹14,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-02 06:54:16.131
187	0	ADB-2026-0016	MANOJ KUMAR JI BHOI	9680976654	none	🎊 *ORDER COMPLETED: LAXMI ELECTRONICS & FURNITURES*\n\nNamaste *MANOJ KUMAR JI BHOI* ji 🙏,\nHeartiest congratulations! Your order *#ADB-2026-0016* has been fully delivered and all accounts are settled.\n\n✨ *Settlement Summary:*\n• Total Order Value: *₹14,000*\n• Total Paid: *₹14,000*\n• Outstanding Balance: *₹0 (Fully Paid)*\n• Delivery Status: *All Items Delivered* ✅\n\nThank you for choosing Laxmi Electronics & Furnitures!\n\n📞 Helpline & Support: +91 820 939 9683\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-02 06:54:30.609
188	60	FURN-2026-0060	MANOJ KUMAR JI BHOI	9680976654	uploads/invoices/Laxmi_Invoice_FURN-2026-0060.pdf	Hello MANOJ KUMAR JI BHOI, your invoice #FURN-2026-0060 at Laxmi Electronics & Furniture has been updated. Revised Total: ₹14,400 (Paid). Please find your updated bill attached.	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-02 06:59:08.234
189	106	97	TAHIR JI	9413754898	uploads/invoices/Laxmi_Invoice_97.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-02 10:03:47.235
190	107	98	MAHESH JI MENARIA	9667141846	uploads/invoices/Laxmi_Invoice_98.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-02 11:02:47.532
191	108	99	PURAN JI SHARMA	8290767637	uploads/invoices/Laxmi_Invoice_99.pdf	\N	failed	Bot API error (500): {"error":"WhatsApp daemon is not connected. Call POST /connect to link a device."}	\N	2026-12-02 12:44:10.177
192	108	99	Puran Ji Sharma	8290767637	uploads/invoices/Laxmi_Invoice_99.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *Puran Ji Sharma* ji 🙏,\r\nThank you! Your payment of *₹14,800* for Invoice *#99* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹14,801*\r\n• Total Paid: *₹14,801*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (503): no healthy upstream	\N	2026-12-02 13:43:35.99
193	105	FURN-2026-0097	LOGAR JI	7688960135	uploads/invoices/Laxmi_Invoice_FURN-2026-0097.pdf	🎉 *FULL PAYMENT RECEIVED - ZERO DUES: LAXMI ELECTRONICS & FURNITURES*\r\n\r\nNamaste *LOGAR JI* ji 🙏,\r\nThank you! Your payment of *₹30,000* for Invoice *#FURN-2026-0097* has fully settled your account.\r\n\r\n✅ *Account Status:*\r\n• Total Bill Amount: *₹80,000*\r\n• Total Paid: *₹80,000*\r\n• Outstanding Balance: *₹0 (NIL DUES)*\r\n\r\n📄 Attached is your final zero-dues receipt.\r\n\r\n📞 Helpline & Support: +91 820 939 9683\r\n_Laxmi Electronics & Furnitures, Main Market, Bhinder_	failed	Bot API error (503): no healthy upstream	\N	2026-12-02 13:43:46.939
\.


--
-- Data for Name: whatsapp_settings; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.whatsapp_settings (id, owner_phone, status, qr_code, simulate_failures, simulate_session_error, owner_name) FROM stdin;
1	8209399683	disconnected	\N	f	f	Suraj
\.


--
-- Name: bill_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.bill_items_id_seq', 281, true);


--
-- Name: bills_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.bills_id_seq', 108, true);


--
-- Name: booking_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.booking_items_id_seq', 167, true);


--
-- Name: bookings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.bookings_id_seq', 30, true);


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.categories_id_seq', 66, true);


--
-- Name: customers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.customers_id_seq', 89, true);


--
-- Name: delivery_schedules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.delivery_schedules_id_seq', 30, true);


--
-- Name: finance_provider_contacts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.finance_provider_contacts_id_seq', 1, true);


--
-- Name: finance_providers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.finance_providers_id_seq', 1, true);


--
-- Name: finance_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.finance_records_id_seq', 9, true);


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.password_reset_tokens_id_seq', 1, false);


--
-- Name: product_units_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.product_units_id_seq', 15, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.products_id_seq', 165, true);


--
-- Name: purchase_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.purchase_items_id_seq', 78, true);


--
-- Name: purchase_payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.purchase_payments_id_seq', 22, true);


--
-- Name: purchases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.purchases_id_seq', 28, true);


--
-- Name: stock_in_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.stock_in_records_id_seq', 240, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 4, true);


--
-- Name: vendors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vendors_id_seq', 18, true);


--
-- Name: whatsapp_audit_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.whatsapp_audit_logs_id_seq', 557, true);


--
-- Name: whatsapp_deliveries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.whatsapp_deliveries_id_seq', 193, true);


--
-- Name: whatsapp_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.whatsapp_settings_id_seq', 1, true);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: bill_items bill_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bill_items
    ADD CONSTRAINT bill_items_pkey PRIMARY KEY (id);


--
-- Name: bills bills_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bills
    ADD CONSTRAINT bills_pkey PRIMARY KEY (id);


--
-- Name: booking_items booking_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_items
    ADD CONSTRAINT booking_items_pkey PRIMARY KEY (id);


--
-- Name: bookings bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_pkey PRIMARY KEY (id);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (id);


--
-- Name: delivery_schedules delivery_schedules_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.delivery_schedules
    ADD CONSTRAINT delivery_schedules_pkey PRIMARY KEY (id);


--
-- Name: finance_provider_contacts finance_provider_contacts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_provider_contacts
    ADD CONSTRAINT finance_provider_contacts_pkey PRIMARY KEY (id);


--
-- Name: finance_providers finance_providers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_providers
    ADD CONSTRAINT finance_providers_pkey PRIMARY KEY (id);


--
-- Name: finance_records finance_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_records
    ADD CONSTRAINT finance_records_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (id);


--
-- Name: product_units product_units_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_units
    ADD CONSTRAINT product_units_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: purchase_items purchase_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_items
    ADD CONSTRAINT purchase_items_pkey PRIMARY KEY (id);


--
-- Name: purchase_payments purchase_payments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_payments
    ADD CONSTRAINT purchase_payments_pkey PRIMARY KEY (id);


--
-- Name: purchases purchases_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchases
    ADD CONSTRAINT purchases_pkey PRIMARY KEY (id);


--
-- Name: stock_in_records stock_in_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_in_records
    ADD CONSTRAINT stock_in_records_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: vendors vendors_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vendors
    ADD CONSTRAINT vendors_pkey PRIMARY KEY (id);


--
-- Name: whatsapp_audit_logs whatsapp_audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.whatsapp_audit_logs
    ADD CONSTRAINT whatsapp_audit_logs_pkey PRIMARY KEY (id);


--
-- Name: whatsapp_auth_state whatsapp_auth_state_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.whatsapp_auth_state
    ADD CONSTRAINT whatsapp_auth_state_pkey PRIMARY KEY (session_id, key_id);


--
-- Name: whatsapp_deliveries whatsapp_deliveries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.whatsapp_deliveries
    ADD CONSTRAINT whatsapp_deliveries_pkey PRIMARY KEY (id);


--
-- Name: whatsapp_settings whatsapp_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.whatsapp_settings
    ADD CONSTRAINT whatsapp_settings_pkey PRIMARY KEY (id);


--
-- Name: bill_items_bill_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bill_items_bill_id_idx ON public.bill_items USING btree (bill_id);


--
-- Name: bill_items_product_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bill_items_product_id_idx ON public.bill_items USING btree (product_id);


--
-- Name: bills_bill_number_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX bills_bill_number_key ON public.bills USING btree (bill_number);


--
-- Name: bills_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bills_created_at_idx ON public.bills USING btree (created_at);


--
-- Name: bills_customer_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bills_customer_id_idx ON public.bills USING btree (customer_id);


--
-- Name: bills_department_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bills_department_status_idx ON public.bills USING btree (department, status);


--
-- Name: bills_status_created_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bills_status_created_at_idx ON public.bills USING btree (status, created_at);


--
-- Name: booking_items_booking_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX booking_items_booking_id_idx ON public.booking_items USING btree (booking_id);


--
-- Name: booking_items_product_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX booking_items_product_id_idx ON public.booking_items USING btree (product_id);


--
-- Name: bookings_booking_number_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX bookings_booking_number_key ON public.bookings USING btree (booking_number);


--
-- Name: bookings_customer_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bookings_customer_id_idx ON public.bookings USING btree (customer_id);


--
-- Name: bookings_expected_delivery_date_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bookings_expected_delivery_date_idx ON public.bookings USING btree (expected_delivery_date);


--
-- Name: bookings_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bookings_status_idx ON public.bookings USING btree (status);


--
-- Name: categories_department_is_active_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX categories_department_is_active_idx ON public.categories USING btree (department, is_active);


--
-- Name: customers_name_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX customers_name_idx ON public.customers USING btree (name);


--
-- Name: customers_phone_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX customers_phone_idx ON public.customers USING btree (phone);


--
-- Name: delivery_schedules_booking_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX delivery_schedules_booking_id_idx ON public.delivery_schedules USING btree (booking_id);


--
-- Name: delivery_schedules_scheduled_date_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX delivery_schedules_scheduled_date_status_idx ON public.delivery_schedules USING btree (scheduled_date, status);


--
-- Name: finance_provider_contacts_finance_provider_id_is_active_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX finance_provider_contacts_finance_provider_id_is_active_idx ON public.finance_provider_contacts USING btree (finance_provider_id, is_active);


--
-- Name: finance_providers_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX finance_providers_name_key ON public.finance_providers USING btree (name);


--
-- Name: finance_records_bill_id_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX finance_records_bill_id_key ON public.finance_records USING btree (bill_id);


--
-- Name: finance_records_finance_date_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX finance_records_finance_date_idx ON public.finance_records USING btree (finance_date);


--
-- Name: password_reset_tokens_token_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX password_reset_tokens_token_key ON public.password_reset_tokens USING btree (token);


--
-- Name: product_units_imei_number_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX product_units_imei_number_key ON public.product_units USING btree (imei_number);


--
-- Name: product_units_product_id_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX product_units_product_id_status_idx ON public.product_units USING btree (product_id, status);


--
-- Name: products_barcode_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX products_barcode_key ON public.products USING btree (barcode);


--
-- Name: products_brand_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_brand_idx ON public.products USING btree (brand);


--
-- Name: products_department_is_active_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_department_is_active_idx ON public.products USING btree (department, is_active);


--
-- Name: products_is_active_category_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_is_active_category_id_idx ON public.products USING btree (is_active, category_id);


--
-- Name: products_name_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX products_name_idx ON public.products USING btree (name);


--
-- Name: purchase_items_product_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX purchase_items_product_id_idx ON public.purchase_items USING btree (product_id);


--
-- Name: purchase_items_purchase_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX purchase_items_purchase_id_idx ON public.purchase_items USING btree (purchase_id);


--
-- Name: purchase_payments_purchase_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX purchase_payments_purchase_id_idx ON public.purchase_payments USING btree (purchase_id);


--
-- Name: purchases_payment_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX purchases_payment_status_idx ON public.purchases USING btree (payment_status);


--
-- Name: purchases_purchase_date_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX purchases_purchase_date_idx ON public.purchases USING btree (purchase_date);


--
-- Name: purchases_purchase_number_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX purchases_purchase_number_key ON public.purchases USING btree (purchase_number);


--
-- Name: purchases_vendor_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX purchases_vendor_id_idx ON public.purchases USING btree (vendor_id);


--
-- Name: users_email_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX users_email_key ON public.users USING btree (email);


--
-- Name: users_username_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX users_username_key ON public.users USING btree (username);


--
-- Name: vendors_name_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX vendors_name_idx ON public.vendors USING btree (name);


--
-- Name: vendors_phone_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX vendors_phone_idx ON public.vendors USING btree (phone);


--
-- Name: bill_items bill_items_bill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bill_items
    ADD CONSTRAINT bill_items_bill_id_fkey FOREIGN KEY (bill_id) REFERENCES public.bills(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: bill_items bill_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bill_items
    ADD CONSTRAINT bill_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: bill_items bill_items_product_unit_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bill_items
    ADD CONSTRAINT bill_items_product_unit_id_fkey FOREIGN KEY (product_unit_id) REFERENCES public.product_units(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: bills bills_booking_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bills
    ADD CONSTRAINT bills_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: bills bills_created_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bills
    ADD CONSTRAINT bills_created_by_user_id_fkey FOREIGN KEY (created_by_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: bills bills_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bills
    ADD CONSTRAINT bills_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: booking_items booking_items_bill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_items
    ADD CONSTRAINT booking_items_bill_id_fkey FOREIGN KEY (bill_id) REFERENCES public.bills(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: booking_items booking_items_booking_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_items
    ADD CONSTRAINT booking_items_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: booking_items booking_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.booking_items
    ADD CONSTRAINT booking_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: bookings bookings_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: categories categories_parent_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_parent_category_id_fkey FOREIGN KEY (parent_category_id) REFERENCES public.categories(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: delivery_schedules delivery_schedules_booking_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.delivery_schedules
    ADD CONSTRAINT delivery_schedules_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: finance_provider_contacts finance_provider_contacts_finance_provider_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_provider_contacts
    ADD CONSTRAINT finance_provider_contacts_finance_provider_id_fkey FOREIGN KEY (finance_provider_id) REFERENCES public.finance_providers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: finance_records finance_records_bill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_records
    ADD CONSTRAINT finance_records_bill_id_fkey FOREIGN KEY (bill_id) REFERENCES public.bills(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: finance_records finance_records_finance_provider_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.finance_records
    ADD CONSTRAINT finance_records_finance_provider_id_fkey FOREIGN KEY (finance_provider_id) REFERENCES public.finance_providers(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: password_reset_tokens password_reset_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: product_units product_units_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_units
    ADD CONSTRAINT product_units_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: purchase_items purchase_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_items
    ADD CONSTRAINT purchase_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: purchase_items purchase_items_purchase_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_items
    ADD CONSTRAINT purchase_items_purchase_id_fkey FOREIGN KEY (purchase_id) REFERENCES public.purchases(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: purchase_payments purchase_payments_purchase_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchase_payments
    ADD CONSTRAINT purchase_payments_purchase_id_fkey FOREIGN KEY (purchase_id) REFERENCES public.purchases(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: purchases purchases_vendor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.purchases
    ADD CONSTRAINT purchases_vendor_id_fkey FOREIGN KEY (vendor_id) REFERENCES public.vendors(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: stock_in_records stock_in_records_added_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_in_records
    ADD CONSTRAINT stock_in_records_added_by_user_id_fkey FOREIGN KEY (added_by_user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: stock_in_records stock_in_records_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_in_records
    ADD CONSTRAINT stock_in_records_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: stock_in_records stock_in_records_purchase_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_in_records
    ADD CONSTRAINT stock_in_records_purchase_id_fkey FOREIGN KEY (purchase_id) REFERENCES public.purchases(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict nPMAWNOHk0hWrrpvWqRxSCiHmaqaf3hem0JjJOW24a7FcDKOescNfdHM4Pf10Gr

