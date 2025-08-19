--
-- PostgreSQL database dump
--

-- Dumped from database version 14.6 (Ubuntu 14.6-1.pgdg20.04+1)
-- Dumped by pg_dump version 14.5 (Ubuntu 14.5-0ubuntu0.22.04.1)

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
-- Name: heroku_ext; Type: SCHEMA; Schema: -; Owner: ufkaursdid16iv
--

CREATE SCHEMA heroku_ext;


ALTER SCHEMA heroku_ext OWNER TO ufkaursdid16iv;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: auth_group; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.auth_group (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public.auth_group OWNER TO itroarxnbkfnje;

--
-- Name: auth_group_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.auth_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_group_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: auth_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.auth_group_id_seq OWNED BY public.auth_group.id;


--
-- Name: auth_group_permissions; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.auth_group_permissions (
    id bigint NOT NULL,
    group_id integer NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.auth_group_permissions OWNER TO itroarxnbkfnje;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.auth_group_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_group_permissions_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.auth_group_permissions_id_seq OWNED BY public.auth_group_permissions.id;


--
-- Name: auth_permission; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.auth_permission (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    content_type_id integer NOT NULL,
    codename character varying(100) NOT NULL
);


ALTER TABLE public.auth_permission OWNER TO itroarxnbkfnje;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.auth_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_permission_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.auth_permission_id_seq OWNED BY public.auth_permission.id;


--
-- Name: django_admin_log; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.django_admin_log (
    id integer NOT NULL,
    action_time timestamp with time zone NOT NULL,
    object_id text,
    object_repr character varying(200) NOT NULL,
    action_flag smallint NOT NULL,
    change_message text NOT NULL,
    content_type_id integer,
    user_id bigint NOT NULL,
    CONSTRAINT django_admin_log_action_flag_check CHECK ((action_flag >= 0))
);


ALTER TABLE public.django_admin_log OWNER TO itroarxnbkfnje;

--
-- Name: django_admin_log_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.django_admin_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_admin_log_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: django_admin_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.django_admin_log_id_seq OWNED BY public.django_admin_log.id;


--
-- Name: django_content_type; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.django_content_type (
    id integer NOT NULL,
    app_label character varying(100) NOT NULL,
    model character varying(100) NOT NULL
);


ALTER TABLE public.django_content_type OWNER TO itroarxnbkfnje;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.django_content_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_content_type_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.django_content_type_id_seq OWNED BY public.django_content_type.id;


--
-- Name: django_migrations; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.django_migrations (
    id bigint NOT NULL,
    app character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    applied timestamp with time zone NOT NULL
);


ALTER TABLE public.django_migrations OWNER TO itroarxnbkfnje;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.django_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_migrations_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.django_migrations_id_seq OWNED BY public.django_migrations.id;


--
-- Name: django_session; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.django_session (
    session_key character varying(40) NOT NULL,
    session_data text NOT NULL,
    expire_date timestamp with time zone NOT NULL
);


ALTER TABLE public.django_session OWNER TO itroarxnbkfnje;

--
-- Name: fcm_django_fcmdevice; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.fcm_django_fcmdevice (
    id integer NOT NULL,
    name character varying(255),
    active boolean NOT NULL,
    date_created timestamp with time zone,
    device_id character varying(255),
    registration_id text NOT NULL,
    type character varying(10) NOT NULL,
    user_id bigint
);


ALTER TABLE public.fcm_django_fcmdevice OWNER TO itroarxnbkfnje;

--
-- Name: fcm_django_fcmdevice_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.fcm_django_fcmdevice_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.fcm_django_fcmdevice_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: fcm_django_fcmdevice_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.fcm_django_fcmdevice_id_seq OWNED BY public.fcm_django_fcmdevice.id;


--
-- Name: rentawi_address; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_address (
    id bigint NOT NULL,
    longitude numeric(12,6),
    latitude numeric(12,6),
    city character varying(256),
    area character varying(256),
    street_number character varying(256),
    is_default boolean NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.rentawi_address OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_address_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_address_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_address_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_address_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_address_id_seq OWNED BY public.rentawi_address.id;


--
-- Name: rentawi_banner; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_banner (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    title character varying(256) NOT NULL,
    image character varying(100) NOT NULL
);


ALTER TABLE public.rentawi_banner OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_banner_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_banner_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_banner_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_banner_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_banner_id_seq OWNED BY public.rentawi_banner.id;


--
-- Name: rentawi_cart; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_cart (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.rentawi_cart OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_cart_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_cart_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_cart_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_cart_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_cart_id_seq OWNED BY public.rentawi_cart.id;


--
-- Name: rentawi_cart_items; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_cart_items (
    id bigint NOT NULL,
    cart_id bigint NOT NULL,
    cartitem_id bigint NOT NULL
);


ALTER TABLE public.rentawi_cart_items OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_cart_items_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_cart_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_cart_items_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_cart_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_cart_items_id_seq OWNED BY public.rentawi_cart_items.id;


--
-- Name: rentawi_cartitem; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_cartitem (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    quantity integer NOT NULL,
    item_id bigint NOT NULL
);


ALTER TABLE public.rentawi_cartitem OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_cartitem_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_cartitem_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_cartitem_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_cartitem_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_cartitem_id_seq OWNED BY public.rentawi_cartitem.id;


--
-- Name: rentawi_category; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_category (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    title character varying(256) NOT NULL,
    image character varying(100) NOT NULL
);


ALTER TABLE public.rentawi_category OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_category_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_category_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_category_id_seq OWNED BY public.rentawi_category.id;


--
-- Name: rentawi_chance; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_chance (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    name character varying(256) NOT NULL,
    description text NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.rentawi_chance OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_chance_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_chance_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_chance_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_chance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_chance_id_seq OWNED BY public.rentawi_chance.id;


--
-- Name: rentawi_chanceimage; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_chanceimage (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    image character varying(100) NOT NULL,
    chance_id bigint NOT NULL
);


ALTER TABLE public.rentawi_chanceimage OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_chanceimage_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_chanceimage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_chanceimage_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_chanceimage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_chanceimage_id_seq OWNED BY public.rentawi_chanceimage.id;


--
-- Name: rentawi_coupon; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_coupon (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    amount numeric(4,2),
    percentage numeric(4,2),
    uses integer NOT NULL
);


ALTER TABLE public.rentawi_coupon OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_coupon_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_coupon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_coupon_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_coupon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_coupon_id_seq OWNED BY public.rentawi_coupon.id;


--
-- Name: rentawi_faq; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_faq (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    question character varying(256) NOT NULL,
    answer text NOT NULL
);


ALTER TABLE public.rentawi_faq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_faq_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_faq_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_faq_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_faq_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_faq_id_seq OWNED BY public.rentawi_faq.id;


--
-- Name: rentawi_favorite; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_favorite (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.rentawi_favorite OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_favorite_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_favorite_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_favorite_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_favorite_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_favorite_id_seq OWNED BY public.rentawi_favorite.id;


--
-- Name: rentawi_favorite_product; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_favorite_product (
    id bigint NOT NULL,
    favorite_id bigint NOT NULL,
    product_id bigint NOT NULL
);


ALTER TABLE public.rentawi_favorite_product OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_favorite_product_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_favorite_product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_favorite_product_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_favorite_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_favorite_product_id_seq OWNED BY public.rentawi_favorite_product.id;


--
-- Name: rentawi_image; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_image (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    image character varying(100) NOT NULL,
    product_id bigint NOT NULL
);


ALTER TABLE public.rentawi_image OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_image_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_image_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_image_id_seq OWNED BY public.rentawi_image.id;


--
-- Name: rentawi_more; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_more (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    about_us text NOT NULL,
    privacy_and_terms text NOT NULL
);


ALTER TABLE public.rentawi_more OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_more_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_more_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_more_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_more_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_more_id_seq OWNED BY public.rentawi_more.id;


--
-- Name: rentawi_notification; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_notification (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    title character varying(256),
    type character varying(20) NOT NULL,
    receiver_id bigint NOT NULL,
    sender_id bigint NOT NULL,
    CONSTRAINT rentawi_notification_type_valid CHECK (((type)::text = ANY ((ARRAY['Order'::character varying, 'Rate'::character varying, 'Others'::character varying])::text[])))
);


ALTER TABLE public.rentawi_notification OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_notification_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_notification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_notification_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_notification_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_notification_id_seq OWNED BY public.rentawi_notification.id;


--
-- Name: rentawi_order; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_order (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    paied boolean NOT NULL,
    total numeric(6,2) NOT NULL,
    order_status character varying(10) NOT NULL,
    is_confirmed boolean NOT NULL,
    date_from date NOT NULL,
    date_to date NOT NULL,
    address_id bigint NOT NULL,
    user_id bigint NOT NULL,
    receipt_url character varying(200),
    payment_method character varying(20) NOT NULL,
    CONSTRAINT rentawi_order_type_valid CHECK ((((order_status)::text = ANY ((ARRAY['PLACED'::character varying, 'APPROVED'::character varying, 'PROCESSING'::character varying, 'SHIPPED'::character varying, 'COMPLETED'::character varying, 'DELIVERED'::character varying, 'RETURNED'::character varying, 'CANCELED'::character varying])::text[])) AND ((payment_method)::text = ANY ((ARRAY['STRIPE'::character varying, 'CASH_ON_DELIVERY'::character varying])::text[]))))
);


ALTER TABLE public.rentawi_order OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_order_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_order_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_order_id_seq OWNED BY public.rentawi_order.id;


--
-- Name: rentawi_order_items; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_order_items (
    id bigint NOT NULL,
    order_id bigint NOT NULL,
    orderitem_id bigint NOT NULL
);


ALTER TABLE public.rentawi_order_items OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_order_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_order_items_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_order_items_id_seq OWNED BY public.rentawi_order_items.id;


--
-- Name: rentawi_orderitem; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_orderitem (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    quantity integer NOT NULL,
    item_id bigint NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.rentawi_orderitem OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_orderitem_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_orderitem_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_orderitem_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_orderitem_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_orderitem_id_seq OWNED BY public.rentawi_orderitem.id;


--
-- Name: rentawi_product; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_product (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    name character varying(256) NOT NULL,
    description text NOT NULL,
    available_from timestamp with time zone NOT NULL,
    available_to timestamp with time zone NOT NULL,
    original_price double precision NOT NULL,
    rent_price double precision NOT NULL,
    address_id bigint,
    product_status character varying(256) NOT NULL,
    insurance_option character varying(256) NOT NULL,
    product_delivery_method character varying(256) NOT NULL,
    delivery_fee double precision NOT NULL,
    length numeric(5,2),
    width numeric(5,2),
    height numeric(5,2),
    category_id bigint NOT NULL,
    owner_id bigint NOT NULL,
    renter_id bigint,
    ref_number character varying(20) NOT NULL,
    CONSTRAINT rentawi_product_type_valid CHECK ((((insurance_option)::text = ANY (ARRAY[('INSURANCE_DEPOSIT'::character varying)::text, ('SUPERVISION_BY_HIMSELF'::character varying)::text])) AND ((product_delivery_method)::text = ANY (ARRAY[('DOOR_TO_DOOR'::character varying)::text, ('CABINET_TOCABINET'::character varying)::text, ('FREE_DELIVERY'::character varying)::text, ('WITH_FEES'::character varying)::text])) AND ((product_status)::text = ANY (ARRAY[('AVAILABLE'::character varying)::text, ('REQUESTED'::character varying)::text, ('SHIPPED'::character varying)::text, ('DELIVERED'::character varying)::text, ('RETURNED'::character varying)::text]))))
);


ALTER TABLE public.rentawi_product OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_product_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_product_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_product_id_seq OWNED BY public.rentawi_product.id;


--
-- Name: rentawi_rate; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_rate (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    message text NOT NULL,
    rate numeric(2,1) NOT NULL,
    creator_id bigint NOT NULL,
    product_id bigint NOT NULL
);


ALTER TABLE public.rentawi_rate OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_rate_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_rate_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_rate_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_rate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_rate_id_seq OWNED BY public.rentawi_rate.id;


--
-- Name: rentawi_stripecardinfo; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_stripecardinfo (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    payment_method_id character varying(256) NOT NULL,
    brand character varying(100) NOT NULL,
    last_4 integer NOT NULL,
    exp_year integer NOT NULL,
    exp_month integer NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.rentawi_stripecardinfo OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_stripecardinfo_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_stripecardinfo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_stripecardinfo_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_stripecardinfo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_stripecardinfo_id_seq OWNED BY public.rentawi_stripecardinfo.id;


--
-- Name: rentawi_timeotp; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_timeotp (
    id bigint NOT NULL,
    created timestamp with time zone NOT NULL,
    key character varying(250),
    verified boolean NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.rentawi_timeotp OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_timeotp_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_timeotp_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_timeotp_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_timeotp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_timeotp_id_seq OWNED BY public.rentawi_timeotp.id;


--
-- Name: rentawi_user; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_user (
    id bigint NOT NULL,
    password character varying(128) NOT NULL,
    last_login timestamp with time zone,
    is_superuser boolean NOT NULL,
    email character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    is_active boolean NOT NULL,
    is_staff boolean NOT NULL,
    phone character varying(128),
    avatar character varying(100),
    gender character varying(5),
    stripe_customer_id character varying(256) NOT NULL,
    verified boolean NOT NULL,
    CONSTRAINT rentawi_user_gender_valid CHECK (((gender)::text = ANY (ARRAY[('M'::character varying)::text, ('F'::character varying)::text])))
);


ALTER TABLE public.rentawi_user OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_user_groups; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_user_groups (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    group_id integer NOT NULL
);


ALTER TABLE public.rentawi_user_groups OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_user_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_user_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_user_groups_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_user_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_user_groups_id_seq OWNED BY public.rentawi_user_groups.id;


--
-- Name: rentawi_user_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_user_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_user_id_seq OWNED BY public.rentawi_user.id;


--
-- Name: rentawi_user_user_permissions; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_user_user_permissions (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.rentawi_user_user_permissions OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_user_user_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_user_user_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_user_user_permissions_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_user_user_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_user_user_permissions_id_seq OWNED BY public.rentawi_user_user_permissions.id;


--
-- Name: rentawi_userrequest; Type: TABLE; Schema: public; Owner: itroarxnbkfnje
--

CREATE TABLE public.rentawi_userrequest (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    request_status character varying(10) NOT NULL,
    from_user_id bigint NOT NULL,
    order_id bigint NOT NULL,
    to_user_id bigint NOT NULL,
    CONSTRAINT rentawi_userrequest_type_valid CHECK (((request_status)::text = ANY ((ARRAY['ACCEPTED'::character varying, 'DECLINED'::character varying, 'PENDING'::character varying])::text[])))
);


ALTER TABLE public.rentawi_userrequest OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_userrequest_id_seq; Type: SEQUENCE; Schema: public; Owner: itroarxnbkfnje
--

CREATE SEQUENCE public.rentawi_userrequest_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rentawi_userrequest_id_seq OWNER TO itroarxnbkfnje;

--
-- Name: rentawi_userrequest_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itroarxnbkfnje
--

ALTER SEQUENCE public.rentawi_userrequest_id_seq OWNED BY public.rentawi_userrequest.id;


--
-- Name: auth_group id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_group ALTER COLUMN id SET DEFAULT nextval('public.auth_group_id_seq'::regclass);


--
-- Name: auth_group_permissions id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_group_permissions ALTER COLUMN id SET DEFAULT nextval('public.auth_group_permissions_id_seq'::regclass);


--
-- Name: auth_permission id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_permission ALTER COLUMN id SET DEFAULT nextval('public.auth_permission_id_seq'::regclass);


--
-- Name: django_admin_log id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_admin_log ALTER COLUMN id SET DEFAULT nextval('public.django_admin_log_id_seq'::regclass);


--
-- Name: django_content_type id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_content_type ALTER COLUMN id SET DEFAULT nextval('public.django_content_type_id_seq'::regclass);


--
-- Name: django_migrations id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_migrations ALTER COLUMN id SET DEFAULT nextval('public.django_migrations_id_seq'::regclass);


--
-- Name: fcm_django_fcmdevice id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.fcm_django_fcmdevice ALTER COLUMN id SET DEFAULT nextval('public.fcm_django_fcmdevice_id_seq'::regclass);


--
-- Name: rentawi_address id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_address ALTER COLUMN id SET DEFAULT nextval('public.rentawi_address_id_seq'::regclass);


--
-- Name: rentawi_banner id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_banner ALTER COLUMN id SET DEFAULT nextval('public.rentawi_banner_id_seq'::regclass);


--
-- Name: rentawi_cart id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cart ALTER COLUMN id SET DEFAULT nextval('public.rentawi_cart_id_seq'::regclass);


--
-- Name: rentawi_cart_items id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cart_items ALTER COLUMN id SET DEFAULT nextval('public.rentawi_cart_items_id_seq'::regclass);


--
-- Name: rentawi_cartitem id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cartitem ALTER COLUMN id SET DEFAULT nextval('public.rentawi_cartitem_id_seq'::regclass);


--
-- Name: rentawi_category id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_category ALTER COLUMN id SET DEFAULT nextval('public.rentawi_category_id_seq'::regclass);


--
-- Name: rentawi_chance id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_chance ALTER COLUMN id SET DEFAULT nextval('public.rentawi_chance_id_seq'::regclass);


--
-- Name: rentawi_chanceimage id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_chanceimage ALTER COLUMN id SET DEFAULT nextval('public.rentawi_chanceimage_id_seq'::regclass);


--
-- Name: rentawi_coupon id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_coupon ALTER COLUMN id SET DEFAULT nextval('public.rentawi_coupon_id_seq'::regclass);


--
-- Name: rentawi_faq id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_faq ALTER COLUMN id SET DEFAULT nextval('public.rentawi_faq_id_seq'::regclass);


--
-- Name: rentawi_favorite id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_favorite ALTER COLUMN id SET DEFAULT nextval('public.rentawi_favorite_id_seq'::regclass);


--
-- Name: rentawi_favorite_product id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_favorite_product ALTER COLUMN id SET DEFAULT nextval('public.rentawi_favorite_product_id_seq'::regclass);


--
-- Name: rentawi_image id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_image ALTER COLUMN id SET DEFAULT nextval('public.rentawi_image_id_seq'::regclass);


--
-- Name: rentawi_more id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_more ALTER COLUMN id SET DEFAULT nextval('public.rentawi_more_id_seq'::regclass);


--
-- Name: rentawi_notification id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_notification ALTER COLUMN id SET DEFAULT nextval('public.rentawi_notification_id_seq'::regclass);


--
-- Name: rentawi_order id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_order ALTER COLUMN id SET DEFAULT nextval('public.rentawi_order_id_seq'::regclass);


--
-- Name: rentawi_order_items id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_order_items ALTER COLUMN id SET DEFAULT nextval('public.rentawi_order_items_id_seq'::regclass);


--
-- Name: rentawi_orderitem id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_orderitem ALTER COLUMN id SET DEFAULT nextval('public.rentawi_orderitem_id_seq'::regclass);


--
-- Name: rentawi_product id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_product ALTER COLUMN id SET DEFAULT nextval('public.rentawi_product_id_seq'::regclass);


--
-- Name: rentawi_rate id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_rate ALTER COLUMN id SET DEFAULT nextval('public.rentawi_rate_id_seq'::regclass);


--
-- Name: rentawi_stripecardinfo id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_stripecardinfo ALTER COLUMN id SET DEFAULT nextval('public.rentawi_stripecardinfo_id_seq'::regclass);


--
-- Name: rentawi_timeotp id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_timeotp ALTER COLUMN id SET DEFAULT nextval('public.rentawi_timeotp_id_seq'::regclass);


--
-- Name: rentawi_user id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user ALTER COLUMN id SET DEFAULT nextval('public.rentawi_user_id_seq'::regclass);


--
-- Name: rentawi_user_groups id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_groups ALTER COLUMN id SET DEFAULT nextval('public.rentawi_user_groups_id_seq'::regclass);


--
-- Name: rentawi_user_user_permissions id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_user_permissions ALTER COLUMN id SET DEFAULT nextval('public.rentawi_user_user_permissions_id_seq'::regclass);


--
-- Name: rentawi_userrequest id; Type: DEFAULT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_userrequest ALTER COLUMN id SET DEFAULT nextval('public.rentawi_userrequest_id_seq'::regclass);


--
-- Data for Name: auth_group; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.auth_group (id, name) FROM stdin;
\.


--
-- Data for Name: auth_group_permissions; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.auth_group_permissions (id, group_id, permission_id) FROM stdin;
\.


--
-- Data for Name: auth_permission; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.auth_permission (id, name, content_type_id, codename) FROM stdin;
1	Can add log entry	1	add_logentry
2	Can change log entry	1	change_logentry
3	Can delete log entry	1	delete_logentry
4	Can view log entry	1	view_logentry
5	Can add permission	2	add_permission
6	Can change permission	2	change_permission
7	Can delete permission	2	delete_permission
8	Can view permission	2	view_permission
9	Can add group	3	add_group
10	Can change group	3	change_group
11	Can delete group	3	delete_group
12	Can view group	3	view_group
13	Can add content type	4	add_contenttype
14	Can change content type	4	change_contenttype
15	Can delete content type	4	delete_contenttype
16	Can view content type	4	view_contenttype
17	Can add session	5	add_session
18	Can change session	5	change_session
19	Can delete session	5	delete_session
20	Can view session	5	view_session
21	Can add user	6	add_user
22	Can change user	6	change_user
23	Can delete user	6	delete_user
24	Can view user	6	view_user
25	Can add Category	7	add_category
26	Can change Category	7	change_category
27	Can delete Category	7	delete_category
28	Can view Category	7	view_category
29	Can add product	8	add_product
30	Can change product	8	change_product
31	Can delete product	8	delete_product
32	Can view product	8	view_product
33	Can add image	9	add_image
34	Can change image	9	change_image
35	Can delete image	9	delete_image
36	Can view image	9	view_image
37	Can add Address	10	add_address
38	Can change Address	10	change_address
39	Can delete Address	10	delete_address
40	Can view Address	10	view_address
41	Can add chance image	11	add_chanceimage
42	Can change chance image	11	change_chanceimage
43	Can delete chance image	11	delete_chanceimage
44	Can view chance image	11	view_chanceimage
45	Can add chance	12	add_chance
46	Can change chance	12	change_chance
47	Can delete chance	12	delete_chance
48	Can view chance	12	view_chance
49	Can add favorite	13	add_favorite
50	Can change favorite	13	change_favorite
51	Can delete favorite	13	delete_favorite
52	Can view favorite	13	view_favorite
53	Can add FAQ	14	add_faq
54	Can change FAQ	14	change_faq
55	Can delete FAQ	14	delete_faq
56	Can view FAQ	14	view_faq
57	Can add more	15	add_more
58	Can change more	15	change_more
59	Can delete more	15	delete_more
60	Can view more	15	view_more
61	Can add cart item	16	add_cartitem
62	Can change cart item	16	change_cartitem
63	Can delete cart item	16	delete_cartitem
64	Can view cart item	16	view_cartitem
65	Can add cart	17	add_cart
66	Can change cart	17	change_cart
67	Can delete cart	17	delete_cart
68	Can view cart	17	view_cart
69	Can add coupon	18	add_coupon
70	Can change coupon	18	change_coupon
71	Can delete coupon	18	delete_coupon
72	Can view coupon	18	view_coupon
73	Can add order item	19	add_orderitem
74	Can change order item	19	change_orderitem
75	Can delete order item	19	delete_orderitem
76	Can view order item	19	view_orderitem
77	Can add order	20	add_order
78	Can change order	20	change_order
79	Can delete order	20	delete_order
80	Can view order	20	view_order
81	Can add user request	21	add_userrequest
82	Can change user request	21	change_userrequest
83	Can delete user request	21	delete_userrequest
84	Can view user request	21	view_userrequest
85	Can add stripe card info	22	add_stripecardinfo
86	Can change stripe card info	22	change_stripecardinfo
87	Can delete stripe card info	22	delete_stripecardinfo
88	Can view stripe card info	22	view_stripecardinfo
89	Can add notification	23	add_notification
90	Can change notification	23	change_notification
91	Can delete notification	23	delete_notification
92	Can view notification	23	view_notification
93	Can add FCM device	24	add_fcmdevice
94	Can change FCM device	24	change_fcmdevice
95	Can delete FCM device	24	delete_fcmdevice
96	Can view FCM device	24	view_fcmdevice
97	Can add rate	25	add_rate
98	Can change rate	25	change_rate
99	Can delete rate	25	delete_rate
100	Can view rate	25	view_rate
101	Can add timeotp	26	add_timeotp
102	Can change timeotp	26	change_timeotp
103	Can delete timeotp	26	delete_timeotp
104	Can view timeotp	26	view_timeotp
105	Can add banner	27	add_banner
106	Can change banner	27	change_banner
107	Can delete banner	27	delete_banner
108	Can view banner	27	view_banner
\.


--
-- Data for Name: django_admin_log; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.django_admin_log (id, action_time, object_id, object_repr, action_flag, change_message, content_type_id, user_id) FROM stdin;
1	2022-09-19 22:20:12.655879+00	1	test category	1	[{"added": {}}]	7	1
2	2022-09-19 22:24:48.828133+00	6	qq	3		9	1
3	2022-09-19 22:24:48.831891+00	5	qq	3		9	1
4	2022-09-19 22:24:48.833563+00	4	qq	3		9	1
5	2022-09-19 22:24:48.835604+00	3	qq	3		9	1
6	2022-09-19 22:24:48.837192+00	2	qq	3		9	1
7	2022-09-19 22:24:48.838925+00	1	qq	3		9	1
8	2022-09-20 22:50:29.524619+00	4	11	3		8	1
9	2022-09-20 22:50:29.687292+00	3	11	3		8	1
10	2022-09-20 22:50:29.84955+00	2	qq	3		8	1
11	2022-09-20 22:50:30.011301+00	1	qq	3		8	1
12	2022-09-20 22:52:30.416019+00	5	ali	1	[{"added": {}}]	8	1
13	2022-09-20 22:55:52.723753+00	6	ali	1	[{"added": {}}]	8	1
14	2022-09-21 12:10:33.154989+00	3	3	2	[{"changed": {"fields": ["City", "Area", "Street number"]}}]	10	1
15	2022-09-21 12:12:18.336561+00	5	ali	2	[{"changed": {"fields": ["Address"]}}]	8	1
16	2022-09-21 23:29:00.069316+00	2	test	2	[{"changed": {"fields": ["Name", "Description"]}}]	12	1
17	2022-09-22 11:56:20.278879+00	1	ali12@ali.com	2	[{"changed": {"fields": ["Product"]}}]	13	1
18	2022-09-24 14:08:24.716338+00	1	test question	1	[{"added": {}}]	14	1
19	2022-09-24 14:20:36.647543+00	1	1	1	[{"added": {}}]	15	1
20	2022-09-24 14:48:30.314174+00	1	ali	1	[{"added": {}}]	16	1
21	2022-09-24 14:48:37.03146+00	2	ali@ali.com	1	[{"added": {}}]	17	1
22	2022-09-24 14:51:35.902675+00	2	ali	1	[{"added": {}}]	16	1
23	2022-09-24 14:51:42.248093+00	2	ali@ali.com	2	[{"changed": {"fields": ["Items"]}}]	17	1
24	2022-09-24 20:01:24.496305+00	4	ali@ali.com	1	[{"added": {}}]	13	1
25	2022-09-24 20:04:39.618048+00	3	ali	3		16	1
26	2022-09-24 20:04:39.770888+00	2	ali	3		16	1
27	2022-09-24 20:04:39.932321+00	1	ali	3		16	1
28	2022-10-02 13:13:40.146347+00	5	ali	2	[{"changed": {"fields": ["Available to"]}}]	8	1
29	2022-10-02 13:14:11.110712+00	6	ali	2	[{"changed": {"fields": ["Available to"]}}]	8	1
30	2022-10-03 15:36:46.146862+00	2	ali12@ali.com	1	[{"added": {}}]	20	1
31	2022-10-03 18:44:46.673981+00	2	ali@ali.com request ali from ali12@ali.com	2	[{"changed": {"fields": ["To user"]}}]	21	1
32	2022-10-03 19:04:52.923508+00	1	ali@ali.com request ali from ali12@ali.com	2	[{"changed": {"fields": ["To user"]}}]	21	1
33	2022-10-13 22:56:17.72328+00	1	ali@ali.com	2	[{"changed": {"fields": ["Stripe customer id"]}}]	6	1
34	2022-10-13 23:57:36.427012+00	6	ali@ali.com	2	[{"changed": {"fields": ["Paied"]}}]	20	1
35	2022-10-14 00:10:56.518778+00	6	ali@ali.com	2	[{"changed": {"fields": ["Paied", "Order status"]}}]	20	1
36	2022-10-18 13:21:03.000666+00	1	ali@ali.com	2	[{"changed": {"fields": ["Paied"]}}]	20	1
37	2022-10-18 13:21:53.51954+00	1	ali@ali.com	2	[{"changed": {"fields": ["Paied"]}}]	20	1
38	2022-10-18 13:40:16.595755+00	1	ali@ali.com	2	[{"changed": {"fields": ["Paied"]}}]	20	1
39	2022-10-18 16:23:25.788911+00	1	ali	1	[{"added": {}}]	24	1
40	2022-10-24 16:23:08.764281+00	1	ali@ali.com	2	[{"changed": {"fields": ["Phone"]}}]	6	1
41	2022-10-24 16:25:55.272127+00	4	4	2	[{"changed": {"fields": ["City"]}}]	10	1
42	2022-10-24 19:12:49.327843+00	26	ali@ali.com	2	[{"changed": {"fields": ["Paied"]}}]	20	1
43	2022-11-01 10:47:59.890607+00	1	ali@ali.com	2	[{"changed": {"fields": ["Phone"]}}]	6	1
44	2022-11-18 13:49:04.625894+00	1	test category	2	[{"changed": {"fields": ["Image"]}}]	7	1
45	2022-11-18 13:57:01.956461+00	2	Electronics	1	[{"added": {}}]	7	1
46	2022-11-18 14:13:26.038482+00	7	test product	1	[{"added": {}}]	8	1
47	2022-11-18 20:47:52.713+00	2	Electronics	2	[{"changed": {"fields": ["Image"]}}]	7	1
48	2022-11-18 20:48:10.448998+00	1	test category	2	[{"changed": {"fields": ["Image"]}}]	7	1
49	2022-11-18 21:23:27.576486+00	11	ali	2	[]	9	1
50	2022-11-18 21:23:43.794889+00	11	ali	2	[{"changed": {"fields": ["Image"]}}]	9	1
51	2022-11-18 21:24:27.204553+00	5	ali	3		8	1
52	2022-11-18 21:24:27.206435+00	6	ali	3		8	1
53	2022-11-18 21:25:15.977234+00	13	test product	1	[{"added": {}}]	9	1
54	2022-11-19 12:55:41.002524+00	16	test@gmail.com	2	[{"changed": {"fields": ["Product"]}}]	13	1
55	2022-11-19 14:11:05.776049+00	1	test category	2	[{"changed": {"fields": ["Image"]}}]	7	1
56	2022-11-19 16:16:48.775121+00	13	test product	2	[{"changed": {"fields": ["Image"]}}]	9	1
57	2022-11-19 16:32:14.219247+00	8	car	1	[{"added": {}}]	8	1
58	2022-11-19 16:32:41.747021+00	14	car	1	[{"added": {}}]	9	1
59	2022-11-19 20:33:55.480072+00	1	test category	2	[{"changed": {"fields": ["Image"]}}]	7	1
60	2022-11-23 22:22:22.351824+00	1	test bannar	1	[{"added": {}}]	27	1
61	2022-11-23 22:23:02.743086+00	2	test bannar	1	[{"added": {}}]	27	1
62	2022-11-24 11:28:30.824454+00	7	test product	3		8	1
63	2022-11-24 11:29:02.606167+00	8	car	3		8	1
64	2022-11-24 11:36:32.645453+00	9	test kpi	1	[{"added": {}}]	8	1
65	2022-11-24 11:39:45.365833+00	10	efw	1	[{"added": {}}]	8	1
66	2022-11-26 10:41:10.039242+00	9	test kpi	2	[{"changed": {"fields": ["Product status"]}}]	8	1
67	2022-11-26 10:41:18.954273+00	10	efw	2	[{"changed": {"fields": ["Product status"]}}]	8	1
68	2022-11-26 10:53:51.884425+00	10	updated product	2	[{"changed": {"fields": ["Product status"]}}]	8	1
69	2022-11-26 10:54:08.056188+00	10	updated product	2	[{"changed": {"fields": ["Product status"]}}]	8	1
\.


--
-- Data for Name: django_content_type; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.django_content_type (id, app_label, model) FROM stdin;
1	admin	logentry
2	auth	permission
3	auth	group
4	contenttypes	contenttype
5	sessions	session
6	rentawi	user
7	rentawi	category
8	rentawi	product
9	rentawi	image
10	rentawi	address
11	rentawi	chanceimage
12	rentawi	chance
13	rentawi	favorite
14	rentawi	faq
15	rentawi	more
16	rentawi	cartitem
17	rentawi	cart
18	rentawi	coupon
19	rentawi	orderitem
20	rentawi	order
21	rentawi	userrequest
22	rentawi	stripecardinfo
23	rentawi	notification
24	fcm_django	fcmdevice
25	rentawi	rate
26	rentawi	timeotp
27	rentawi	banner
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2022-09-19 22:00:29.116647+00
2	contenttypes	0002_remove_content_type_name	2022-09-19 22:00:30.084508+00
3	auth	0001_initial	2022-09-19 22:00:33.12378+00
4	auth	0002_alter_permission_name_max_length	2022-09-19 22:00:33.746292+00
5	auth	0003_alter_user_email_max_length	2022-09-19 22:00:34.428606+00
6	auth	0004_alter_user_username_opts	2022-09-19 22:00:35.115491+00
7	auth	0005_alter_user_last_login_null	2022-09-19 22:00:35.759834+00
8	auth	0006_require_contenttypes_0002	2022-09-19 22:00:36.415125+00
9	auth	0007_alter_validators_add_error_messages	2022-09-19 22:00:37.139203+00
10	auth	0008_alter_user_username_max_length	2022-09-19 22:00:37.81599+00
11	auth	0009_alter_user_last_name_max_length	2022-09-19 22:00:38.495199+00
12	auth	0010_alter_group_name_max_length	2022-09-19 22:00:39.362025+00
13	auth	0011_update_proxy_permissions	2022-09-19 22:00:40.042539+00
14	auth	0012_alter_user_first_name_max_length	2022-09-19 22:00:40.686446+00
15	rentawi	0001_initial	2022-09-19 22:00:46.923587+00
16	admin	0001_initial	2022-09-19 22:00:48.512502+00
17	admin	0002_logentry_remove_auto_add	2022-09-19 22:00:49.026987+00
18	admin	0003_logentry_add_action_flag_choices	2022-09-19 22:00:49.658475+00
19	sessions	0001_initial	2022-09-19 22:00:51.333213+00
20	rentawi	0002_address	2022-09-19 22:56:39.39347+00
21	rentawi	0003_alter_product_address	2022-09-19 23:11:44.724235+00
22	rentawi	0004_chance_chanceimage	2022-09-21 22:48:36.171994+00
23	rentawi	0005_chance_user	2022-09-21 23:06:42.505449+00
24	rentawi	0006_favorite	2022-09-22 11:36:07.081626+00
25	rentawi	0007_auto_20220922_1138	2022-09-22 11:38:47.830625+00
26	rentawi	0008_alter_favorite_user	2022-09-22 11:39:25.223005+00
27	rentawi	0009_faq	2022-09-24 13:59:38.389758+00
28	rentawi	0010_more	2022-09-24 14:18:32.711782+00
29	rentawi	0011_cart_cartitem	2022-09-24 14:38:56.898252+00
30	rentawi	0012_auto_20221002_1230	2022-10-02 12:36:34.185856+00
31	rentawi	0012_auto_20221003_1450	2022-10-03 14:53:53.477865+00
32	rentawi	0013_userrequest	2022-10-03 17:32:39.861091+00
33	rentawi	0014_auto_20221003_1834	2022-10-03 18:34:57.820332+00
34	rentawi	0013_auto_20221003_1902	2022-10-03 19:02:39.226245+00
35	rentawi	0014_auto_20221013_2247	2022-10-13 22:48:03.738925+00
36	rentawi	0015_alter_user_stripe_customer_id	2022-10-13 22:53:53.53561+00
37	rentawi	0016_order_receipt_url	2022-10-13 23:33:19.604221+00
38	fcm_django	0001_initial	2022-10-16 22:16:37.76872+00
39	fcm_django	0002_auto_20160808_1645	2022-10-16 22:16:38.42899+00
40	fcm_django	0003_auto_20170313_1314	2022-10-16 22:16:39.065279+00
41	fcm_django	0004_auto_20181128_1642	2022-10-16 22:16:39.756323+00
42	fcm_django	0005_auto_20170808_1145	2022-10-16 22:16:40.426899+00
43	fcm_django	0006_auto_20210802_1140	2022-10-16 22:16:41.327099+00
44	fcm_django	0007_alter_fcmdevice_id	2022-10-16 22:16:42.964137+00
45	rentawi	0017_auto_20221016_2215	2022-10-16 22:16:44.905472+00
46	rentawi	0018_rate	2022-10-16 23:34:34.808348+00
47	rentawi	0019_auto_20221018_1309	2022-10-18 13:09:17.849303+00
48	fcm_django	0007_auto_20211001_1440	2022-10-18 16:41:24.05978+00
49	fcm_django	0008_auto_20211224_1205	2022-10-18 16:41:26.926594+00
50	fcm_django	0009_alter_fcmdevice_user	2022-10-18 16:41:27.745599+00
51	fcm_django	0010_merge_20221018_1641	2022-10-18 16:41:28.668091+00
52	fcm_django	0011_alter_fcmdevice_id	2022-10-24 19:15:26.29373+00
53	rentawi	0020_auto_20221024_1915	2022-10-24 19:15:27.259109+00
54	rentawi	0021_category_image	2022-10-29 16:52:54.891224+00
55	rentawi	0022_timeotp	2022-11-01 10:29:47.49973+00
56	rentawi	0023_user_verified	2022-11-01 10:30:52.89596+00
57	rentawi	0024_auto_20221119_2247	2022-11-19 22:48:15.173942+00
58	rentawi	0025_product_ref_number	2022-11-24 11:23:11.323491+00
59	rentawi	0026_alter_product_ref_number	2022-11-24 11:34:17.455175+00
60	rentawi	0027_alter_product_ref_number	2022-11-24 11:37:31.955345+00
61	rentawi	0028_auto_20221126_1043	2022-11-26 10:43:36.700541+00
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
tb7gm5gnky8n0r6wmphaq1rb9cptjtk1	.eJxVjEEOwiAURO_C2hB-pfPFpXvPQIAPUjVtUtqV8e7apAvdzntvXsqHdal-bXn2g6izInX43WJIjzxuQO5hvE06TeMyD1Fvit5p09dJ8vOyu38HNbT6rUHsJEIiM8EehTkYaw0DxmU2bIkYEZ2kwsVS4RMB6BJcQe57Vu8PsBk2dg:1oaP7N:jsepJvXygB1O63D0suFH3WYq293Pa5Cfy1ZhL9US6CY	2022-10-03 22:19:57.893137+00
ypyatqu1wt58c8di41ef7fd12jq1565v	.eJxVjEEOwiAURO_C2hB-pfPFpXvPQIAPUjVtUtqV8e7apAvdzntvXsqHdal-bXn2g6izInX43WJIjzxuQO5hvE06TeMyD1Fvit5p09dJ8vOyu38HNbT6rUHsJEIiM8EehTkYaw0DxmU2bIkYEZ2kwsVS4RMB6BJcQe57Vu8PsBk2dg:1ob98a:5ICZ1gFH9eZmiKHVUxkg8qv4yjcez3UkEph8putJHiQ	2022-10-05 23:28:16.549855+00
6vtkvx4aualvujsggn1spjtq8cmzplm8	.eJxVjEEOwiAURO_C2hB-pfPFpXvPQIAPUjVtUtqV8e7apAvdzntvXsqHdal-bXn2g6izInX43WJIjzxuQO5hvE06TeMyD1Fvit5p09dJ8vOyu38HNbT6rUHsJEIiM8EehTkYaw0DxmU2bIkYEZ2kwsVS4RMB6BJcQe57Vu8PsBk2dg:1obqB9:xGqBmSwvfXOJZNjkvdN7-ysGoBTKB9cUZxWnHVzNfcM	2022-10-07 21:25:47.474135+00
7l68qe3tqd5srmaulr7c3o9jxv62edbi	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1oc5oV:TKO6y5I18lDwPnOZjJO1CRFMuds678Jy4qJDZo_Usb4	2022-10-08 14:07:27.030204+00
f5imnbq0u4tkn4t9wubw9mtfmdcsshym	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1offZi:BnLJJbomjXyz8lbbqbNCZzji73c2f1b7p3L9aRqxluk	2022-10-18 10:54:58.981105+00
ymhzn7xx3dctasfknc03ofwc8gf4cj64	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1oj76n:N9iPKeOgTrGxRN0qJbuFsPur_lOwqc3wUzAJkGDS_1A	2022-10-27 22:55:21.840076+00
j4xueci853fi7yr890o5vhe5xbjzn5zz	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1oj8HW:u3FSTM42YHw2MlbAERR7UN_G8-u0TXqxqVzlTqoG6Lg	2022-10-28 00:10:30.195763+00
kjcgm2s5lqei556glpjfcjo1hm5grdrr	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1okCjO:wtvocdnj27dXI1l7HokdCBcDsHFN7uAailORUHZkW0E	2022-10-30 23:07:42.089296+00
3zx165gvrkfcsmj2fhzzb22onm7ekas5	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1okmW3:ulr8O-w3IXe9LwQlcIJmDOPzZgXTpCT5UwpXpdyS2Wo	2022-11-01 13:20:19.985263+00
dvgi4paeala0ij49syp2aefcebn2s1i2	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1on0BO:BdoDlvXZSNvARyPPJwkj_2vcLbcNJnveJPDJjhExuwQ	2022-11-07 16:20:10.583598+00
unjohya1ubwclp5338z1zg58eazbnfex	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1opom8:_knZcwsj7ASkmHf8oaoqGEAcKN4pnwFE1AQWh8T2xi0	2022-11-15 10:45:44.394505+00
8c0hjr81ocp58cwlnnw1uel6fc5w1jzk	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1ow1j6:Fv71CugxuA8yaGe1GdqQFLqz5ptHADzr7cjBY6WLen8	2022-12-02 13:48:16.700767+00
hbo3piledtqpo0wdkjh974cct48hcpc1	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1owWHk:06WQOToxcT7kLs5UEB6r6wN-ixijvXmNNj1G-hjNTMU	2022-12-03 22:26:04.046639+00
ywwc8x5x05derr9xqn9r4wyojo42xh1j	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1oyALm:GhDg1zouEbSImJiAJB8hqpq-Q3_FMfHjryMVPmrtQ9c	2022-12-08 11:25:02.726583+00
o9efazwmsc0xfv5wiva7kaalog44mxp4	.eJxVjMsOwiAURP-FtSEFGgou3fsN5D64UjU0Ke2q8d-1pgvdzGLOmdlUgnUpaW15TiOrszLq9Nsh0CPXHfAd6m3SNNVlHlHvij5o09eJ8_NyuH8HBVr5rD067gENdWAwSHQZByInIII2Wp8dxQG_YZ0zliUGCsTQWekFvXq9ARM6ORw:1oytMW:KLFK1bcmCOSjSt9JhQUBMuwoh0SXPv27EzLeC-8E_2A	2022-12-10 11:28:48.143607+00
\.


--
-- Data for Name: fcm_django_fcmdevice; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.fcm_django_fcmdevice (id, name, active, date_created, device_id, registration_id, type, user_id) FROM stdin;
1	ali	f	2022-10-18 16:23:25.377458+00	\N	1	web	1
2	\N	t	2022-10-18 16:24:07.550149+00	string	string	web	1
\.


--
-- Data for Name: rentawi_address; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_address (id, longitude, latitude, city, area, street_number, is_default, user_id) FROM stdin;
4	122.000000	1222.000000	Dammam	string	string	f	1
\.


--
-- Data for Name: rentawi_banner; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_banner (id, created_at, updated_at, title, image) FROM stdin;
1	2022-11-23 22:22:22.168317+00	2022-11-23 22:22:22.168341+00	test bannar	banners/7a97d044e2dc4c28b8561c429e53e2ef.png
2	2022-11-23 22:23:02.741639+00	2022-11-23 22:23:02.741661+00	test bannar	banners/bd9fb5331ca44ebf93d706daf4900736.png
\.


--
-- Data for Name: rentawi_cart; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_cart (id, created_at, updated_at, user_id) FROM stdin;
1	2022-09-24 14:39:46.221193+00	2022-09-24 14:39:46.22123+00	4
2	2022-09-24 14:48:36.571579+00	2022-09-24 14:51:41.732361+00	1
3	2022-09-24 21:08:12.281514+00	2022-09-24 21:08:12.281529+00	5
4	2022-10-24 20:31:58.244736+00	2022-10-24 20:31:58.244758+00	6
5	2022-10-28 18:34:14.360596+00	2022-10-28 18:34:14.360614+00	7
6	2022-10-28 18:56:11.747147+00	2022-10-28 18:56:11.747162+00	10
7	2022-10-28 19:02:13.046526+00	2022-10-28 19:02:13.046542+00	16
8	2022-10-28 19:03:51.595767+00	2022-10-28 19:03:51.595787+00	19
9	2022-10-28 21:46:58.07053+00	2022-10-28 21:46:58.07055+00	20
10	2022-10-28 21:59:58.686967+00	2022-10-28 21:59:58.686993+00	21
11	2022-10-28 22:01:07.359472+00	2022-10-28 22:01:07.359499+00	22
12	2022-10-28 22:04:14.176668+00	2022-10-28 22:04:14.176682+00	23
13	2022-10-28 22:06:34.602195+00	2022-10-28 22:06:34.602218+00	24
14	2022-10-28 22:47:50.067898+00	2022-10-28 22:47:50.067913+00	25
15	2022-11-30 10:49:37.468677+00	2022-11-30 10:49:37.468736+00	26
\.


--
-- Data for Name: rentawi_cart_items; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_cart_items (id, cart_id, cartitem_id) FROM stdin;
\.


--
-- Data for Name: rentawi_cartitem; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_cartitem (id, created_at, updated_at, quantity, item_id) FROM stdin;
\.


--
-- Data for Name: rentawi_category; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_category (id, created_at, updated_at, title, image) FROM stdin;
2	2022-11-18 13:57:01.779775+00	2022-11-18 20:47:52.315443+00	Electronics	categories/93911edc05834f6b82a66f2570f4f2f7.jpg
1	2022-09-19 22:20:12.651173+00	2022-11-19 20:33:55.394738+00	test category	categories/acca18663b39408bba2d0446bf093314.jpg
\.


--
-- Data for Name: rentawi_chance; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_chance (id, created_at, updated_at, name, description, user_id) FROM stdin;
1	2022-09-21 23:10:42.702007+00	2022-09-21 23:10:42.702067+00	string	string	1
2	2022-09-21 23:17:14.12103+00	2022-09-21 23:28:59.865956+00	test	test	1
\.


--
-- Data for Name: rentawi_chanceimage; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_chanceimage (id, created_at, updated_at, image, chance_id) FROM stdin;
1	2022-09-21 23:21:50.502163+00	2022-09-21 23:21:50.502235+00	chances/30cc8fdb2ae34c43a13204394c5fb623.png	1
2	2022-09-21 23:31:58.871174+00	2022-09-21 23:31:58.871228+00	chances/fde5f830aad4488face5e138108744d3.png	1
3	2022-09-21 23:31:59.780582+00	2022-09-21 23:31:59.780614+00	chances/3f9c4fbf4de54d8bb44fc5645c9566fc.png	1
4	2022-09-21 23:32:00.396208+00	2022-09-21 23:32:00.396261+00	chances/071a8f86084448239ca50bc83e92cce9.png	1
5	2022-09-21 23:32:01.12159+00	2022-09-21 23:32:01.121621+00	chances/66cbc9384b0c483c88d8dbcc1da1b55c.png	1
6	2022-09-21 23:37:30.242066+00	2022-09-21 23:37:30.242089+00	chances/8b297623b35743ba8beaa342c4ebcff7.png	1
7	2022-09-21 23:37:30.247233+00	2022-09-21 23:37:30.247251+00	chances/02546ebaf60f4bc799484cef359f47cf.png	1
8	2022-09-21 23:37:30.251051+00	2022-09-21 23:37:30.251067+00	chances/2939c636b59c41c382522e200f16f953.png	1
9	2022-09-21 23:37:30.254981+00	2022-09-21 23:37:30.254996+00	chances/846e2a2bf02d436fae506309339c8e10.png	1
\.


--
-- Data for Name: rentawi_coupon; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_coupon (id, created_at, updated_at, amount, percentage, uses) FROM stdin;
\.


--
-- Data for Name: rentawi_faq; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_faq (id, created_at, updated_at, question, answer) FROM stdin;
1	2022-09-24 14:08:24.390866+00	2022-09-24 14:08:24.390925+00	test question	test answer
\.


--
-- Data for Name: rentawi_favorite; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_favorite (id, created_at, updated_at, user_id) FROM stdin;
2	2022-09-22 11:40:31.188362+00	2022-09-22 11:40:31.18842+00	3
1	2022-09-22 11:37:03.864855+00	2022-09-22 12:25:42.773399+00	2
3	2022-09-24 14:39:45.966172+00	2022-09-24 14:39:45.966234+00	4
4	2022-09-24 20:01:23.612538+00	2022-09-24 20:02:35.437257+00	1
5	2022-09-24 21:08:12.280191+00	2022-09-24 21:08:12.280212+00	5
6	2022-10-24 20:31:58.240548+00	2022-10-24 20:31:58.240583+00	6
7	2022-10-28 18:34:14.35589+00	2022-10-28 18:34:14.355917+00	7
8	2022-10-28 18:56:11.745292+00	2022-10-28 18:56:11.745325+00	10
9	2022-10-28 19:02:13.044774+00	2022-10-28 19:02:13.044797+00	16
10	2022-10-28 19:03:51.594346+00	2022-10-28 19:03:51.594369+00	19
11	2022-10-28 21:46:58.068543+00	2022-10-28 21:46:58.068588+00	20
12	2022-10-28 21:59:58.685233+00	2022-10-28 21:59:58.685258+00	21
13	2022-10-28 22:01:07.357034+00	2022-10-28 22:01:07.357066+00	22
14	2022-10-28 22:04:14.175413+00	2022-10-28 22:04:14.175433+00	23
15	2022-10-28 22:06:34.600809+00	2022-10-28 22:06:34.600834+00	24
16	2022-10-28 22:47:50.066407+00	2022-11-19 12:55:40.757394+00	25
17	2022-11-30 10:49:37.236027+00	2022-11-30 10:49:37.23605+00	26
\.


--
-- Data for Name: rentawi_favorite_product; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_favorite_product (id, favorite_id, product_id) FROM stdin;
12	4	10
\.


--
-- Data for Name: rentawi_image; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_image (id, created_at, updated_at, image, product_id) FROM stdin;
\.


--
-- Data for Name: rentawi_more; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_more (id, created_at, updated_at, about_us, privacy_and_terms) FROM stdin;
1	2022-09-24 14:20:36.293854+00	2022-09-24 14:20:36.293925+00	Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.\r\n\r\nLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.\r\n\r\nLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.	Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.\r\n\r\nLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.\r\n\r\nLorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.
\.


--
-- Data for Name: rentawi_notification; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_notification (id, created_at, updated_at, title, type, receiver_id, sender_id) FROM stdin;
1	2022-10-16 23:07:15.874307+00	2022-10-16 23:07:15.874366+00	user ali@ali.com ordered your item ali	Order	1	1
2	2022-10-16 23:13:13.661505+00	2022-10-16 23:13:13.661529+00	user ali@ali.com ordered your item	Order	1	1
3	2022-10-16 23:20:51.753677+00	2022-10-16 23:20:51.753743+00	order updated	Order	1	1
4	2022-10-24 14:51:59.928758+00	2022-10-24 14:51:59.928786+00	item ali ordered	Order	1	1
19	2022-10-24 16:33:17.257633+00	2022-10-24 16:33:17.257692+00	item ali ordered	Order	1	1
20	2022-10-24 16:38:10.426126+00	2022-10-24 16:38:10.426153+00	item ali ordered	Order	1	1
21	2022-10-24 16:38:17.583169+00	2022-10-24 16:38:17.583197+00	item ali ordered	Order	1	1
\.


--
-- Data for Name: rentawi_order; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_order (id, created_at, updated_at, paied, total, order_status, is_confirmed, date_from, date_to, address_id, user_id, receipt_url, payment_method) FROM stdin;
2	2022-10-03 15:36:45.526462+00	2022-10-03 15:36:45.526522+00	f	10.00	PLACED	f	2022-10-03	2022-10-03	4	2	\N	CASH_ON_DELIVERY
3	2022-10-03 18:32:45.46052+00	2022-10-03 18:32:45.783053+00	f	390.00	PLACED	f	2022-10-03	2022-10-03	4	1	\N	CASH_ON_DELIVERY
6	2022-10-03 19:04:20.808151+00	2022-10-14 00:10:56.51148+00	t	1885.00	PROCESSING	f	2022-10-03	2022-10-03	4	1	https://pay.stripe.com/receipts/payment/CAcaFwoVYWNjdF8xSEp3UW5EaG9sbFoxRzNCKKLSopoGMgbYhkTHUU06LBZUfE6DRblZFNo-hJ8WpA3dhtu5e3t4Svf57JD3dGPBFFcSonmkU7HQ-VSD	CASH_ON_DELIVERY
24	2022-10-24 16:33:15.41474+00	2022-10-24 16:33:15.824948+00	f	1989.00	PLACED	f	2022-09-22	2022-10-17	4	1	\N	CASH_ON_DELIVERY
25	2022-10-24 16:38:10.40446+00	2022-10-24 16:38:10.412214+00	f	2002.00	PLACED	f	2022-09-22	2022-10-17	4	1	\N	CASH_ON_DELIVERY
26	2022-10-24 16:38:17.569321+00	2022-10-24 19:12:49.003631+00	t	2015.00	PLACED	f	2022-09-22	2022-10-17	4	1	\N	CASH_ON_DELIVERY
5	2022-10-03 18:42:52.601568+00	2022-10-03 18:42:53.008858+00	t	1820.00	PROCESSING	f	2022-10-03	2022-10-03	4	1	https://pay.stripe.com/receipts/payment/CAcaFwoVYWNjdF8xSEp3UW5EaG9sbFoxRzNCKOjYupoGMgaDY0KfJ_Q6LBZzs66V2kL0IBMXlpsCEgHqwC6-mtn5KF8p7b5O_PQbytC-aQ7tc2Vd1Q4m	STRIPE
8	2022-10-16 23:07:13.826225+00	2022-10-16 23:07:14.44356+00	t	1950.00	PROCESSING	f	2022-10-16	2022-10-16	4	1	https://pay.stripe.com/receipts/payment/CAcaFwoVYWNjdF8xSEp3UW5EaG9sbFoxRzNCKPPYupoGMgaBvHDVQ2w6LBaiiNHxQzm1ia1-EBR3eNppLUPFt-_9wirdc91D8cn6h1hLCTrKKZBROn-6	STRIPE
1	2022-10-03 14:56:40.787864+00	2022-10-18 13:40:16.212394+00	t	260.00	PROCESSING	f	2022-10-03	2022-10-03	4	1	https://pay.stripe.com/receipts/payment/CAcaFwoVYWNjdF8xSEp3UW5EaG9sbFoxRzNCKMjZupoGMgYgScJAysk6LBbPi8g1T6328B_6PkxyBbc8I5_896Z2lQK3zBOEl4Khoh_z4OJ9df5-Shn4	STRIPE
9	2022-10-24 14:51:58.634438+00	2022-10-24 14:51:58.942228+00	f	1976.00	PLACED	f	2022-09-24	2022-10-17	4	1	\N	CASH_ON_DELIVERY
\.


--
-- Data for Name: rentawi_order_items; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_order_items (id, order_id, orderitem_id) FROM stdin;
\.


--
-- Data for Name: rentawi_orderitem; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_orderitem (id, created_at, updated_at, quantity, item_id, user_id) FROM stdin;
\.


--
-- Data for Name: rentawi_product; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_product (id, created_at, updated_at, name, description, available_from, available_to, original_price, rent_price, address_id, product_status, insurance_option, product_delivery_method, delivery_fee, length, width, height, category_id, owner_id, renter_id, ref_number) FROM stdin;
9	2022-11-24 11:36:31.857911+00	2022-11-26 10:41:09.997415+00	test kpi	qq	2022-11-24 11:35:43+00	2022-11-24 11:35:44+00	10	10	4	AVAILABLE	INSURANCE_DEPOSIT	DOOR_TO_DOOR	10	0.00	0.00	0.00	1	1	25	e6c88395
10	2022-11-24 11:39:45.176333+00	2022-11-26 10:54:08.054236+00	updated product	rggvrg	2022-11-24 11:39:16+00	2022-11-24 11:39:17+00	9	10	\N	AVAILABLE	INSURANCE_DEPOSIT	DOOR_TO_DOOR	10	0.00	0.00	0.00	1	1	\N	A0955CB2
\.


--
-- Data for Name: rentawi_rate; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_rate (id, created_at, updated_at, message, rate, creator_id, product_id) FROM stdin;
\.


--
-- Data for Name: rentawi_stripecardinfo; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_stripecardinfo (id, created_at, updated_at, payment_method_id, brand, last_4, exp_year, exp_month, user_id) FROM stdin;
1	2022-10-13 23:00:02.560768+00	2022-10-13 23:00:02.560812+00	pm_1LsaNiDhollZ1G3BL3fdSryq	visa	4242	2033	10	1
2	2022-10-13 23:25:48.028259+00	2022-10-13 23:25:48.028354+00	pm_1LsamdDhollZ1G3BuhN7WrZg	visa	4242	2033	10	1
3	2022-10-13 23:25:53.254513+00	2022-10-13 23:25:53.254574+00	pm_1LsamiDhollZ1G3B3vViWDhN	visa	4242	2033	10	1
4	2022-10-13 23:26:54.837765+00	2022-10-13 23:26:54.837834+00	pm_1LsaniDhollZ1G3BKzmPVHYZ	visa	4242	2033	10	1
5	2022-10-13 23:46:44.70426+00	2022-10-13 23:46:44.704369+00	pm_1Lsb6uDhollZ1G3Byb0ybRim	visa	4242	2034	12	1
6	2022-10-13 23:49:59.050804+00	2022-10-13 23:49:59.050838+00	pm_1LsbA2DhollZ1G3BKYu9GvUq	visa	4242	2034	12	1
7	2022-10-14 00:10:00.598354+00	2022-10-14 00:10:00.598406+00	pm_1LsbTQDhollZ1G3BgbXJb9lN	visa	4242	2033	12	1
\.


--
-- Data for Name: rentawi_timeotp; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_timeotp (id, created, key, verified, user_id) FROM stdin;
1	2022-11-01 10:48:53.555443+00	262e358ec87871ba8d79ee4fd6c98d3d259350cf	t	1
2	2022-11-01 11:04:25.158935+00	0cb57eda3fbf0322e6832337471eec39102f372d	t	1
\.


--
-- Data for Name: rentawi_user; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_user (id, password, last_login, is_superuser, email, name, is_active, is_staff, phone, avatar, gender, stripe_customer_id, verified) FROM stdin;
2	pbkdf2_sha256$260000$IxXN6NzRmb9XYOEUN2rRSe$Fv7vT8Ozc0NTggbAPvb31DKAGUlZ1P6rNGSJeWvvfxg=	\N	f	ali12@ali.com	aliharby12	t	f	\N		M	jjbubmcwlxazscxqqnoujmwbg	f
3	pbkdf2_sha256$260000$ge7t6JmRASJof4Rl32DUGG$hL9604XPM2/3gvpBSBU+exzNjE0eGd/r0aW+mCPVdOw=	\N	f	ali121@ali.com	aliharby12	t	f	\N		M	jjbubmcwlxazscxqqnoujmwbg	f
4	pbkdf2_sha256$260000$OWA7WRxKcdHSOLsjvTJV4h$ClpNLgCakU6pCpCxchrqEgQmsjIinyG2WKaVSS2qKiY=	\N	f	ali+12@gmail.com	ali	t	f	\N	users/00fffdf0d8b24c438ed6fda48ed257d9.png	M	jjbubmcwlxazscxqqnoujmwbg	f
5	pbkdf2_sha256$260000$WTJDuUfOl2HOIUv8rDezrH$QkcKbeskxyzLasgkHnD+WfScr5GM9kpyUQWg2F0EsgY=	\N	f	mohammed.hamdy1471@eng.svu.edu.eg	mohamed hamde	t	f	01063486871		M	jjbubmcwlxazscxqqnoujmwbg	f
6	pbkdf2_sha256$260000$k19fH3aWn1x4Y4515ilwgS$uzvslWvDR1gAbvIi9Pmun5y3r2tES9UqXOtPLn2+jRU=	\N	f	m@test.com	mohamed	t	f	01063486877	users/36af69a638dc490aa19abb4e07da7af8.jpg	M	cus_Mft5hhA7vFCsGv	f
7	pbkdf2_sha256$260000$cASM6hCRNYpM1QKZPQwXe5$PTfKdi/z9hYXRC5RDs6+dyAeypBs9XgErRSJj1nkLu8=	\N	f	test@test.com	moaaloa	t	f	\N		\N	cus_MhM51oaDvq0rLB	f
10	pbkdf2_sha256$260000$Wvl7GzIr8qJX9SJAHe4gGo$eHhCnwb12eCBNTllxmgvxNHC6e6A6YRQaiuwlgEmEds=	\N	f	test@h.com	df	t	f	\N		\N	cus_MhMRwhcRAhKTmB	f
16	pbkdf2_sha256$260000$PUD8RsVBokLx9i14ymVAGY$SuS9kONBrUSlU6eU+FtIuthxXKkwDQJ7Gi0vMdzG/UU=	\N	f	dfsk@gmail.com	dfdf	t	f	133454545456488		\N	cus_MhMXQ60xaR83RP	f
19	pbkdf2_sha256$260000$AcK2UabA8wrg8yUzhPC1Tq$qWV1ywzSIVq3gmgskKYLGLYnooEWI8uxDZwsP5BaXb8=	\N	f	alrrni@gmail.com	Alirr	t	f	3436355555		\N	cus_MhMZixmYApsPRQ	f
20	pbkdf2_sha256$260000$R1pO5kcm4v4h82Ya59OShw$p3tBzZBrHBPZ+oOKJR9KyWjBCNiKpSYtPcwj++i7xbU=	\N	f	ggjhj@df.com	asd	t	f	01065660665		\N	cus_MhPC6OhdEjaKmg	f
21	pbkdf2_sha256$260000$L0VGzIFaAATKr7bwQicUvM$bShjg/RS2FgHZkh/d2iRqkcsK9qjtDmJ0ObmTDzVJFs=	\N	f	fgg@zx.com	JK h	t	f	5454508858		\N	cus_MhPPkdFwuDoN3p	f
22	pbkdf2_sha256$260000$mHv2JTy8LhM3Ux33zpkffF$svE9BxuS99jk8OoblK88lOpzgqVk/lEBlNKlLhSRTYA=	\N	f	fgyyg@zx.com	JK hgg	t	f	545450885855		\N	cus_MhPQeQ1krQ0d6I	f
23	pbkdf2_sha256$260000$XF9h81m3vHmsUhIOp3qdJZ$zpasISUHRW4Czf8y7YFl0TCvaVK2a/kd+uHVsdRywwM=	\N	f	vv@cc.com	rrr	t	f	55450855		\N	cus_MhPTh75Rrbl4ET	f
24	pbkdf2_sha256$260000$7Ti9sH8TfwP0wG3gkdHncS$i5WvSmRQBg2zXMpHKBkpT9sOU2F0EVFUmk+4RhT1SQ8=	\N	f	gg@ggg.com	cccc	t	f	5553833222		\N	cus_MhPWqfXOC8v197	f
25	pbkdf2_sha256$260000$O4jRVxHBHhWIlyXX0TrNqg$/RYIEic0x+CjBkyWlH0MhHrAAJePWGQyqRev25vRBVw=	\N	f	test@gmail.com	test	t	f	787177411		M	cus_MhQBdCtRkowFzL	f
1	pbkdf2_sha256$260000$QfZ8V1AsFREpORRSrqZBkN$IuAtU9TRMEgBQrNBULH5M5rAS8rQUndBC5jd2qJGpfQ=	2022-11-26 11:28:48.140878+00	t	ali@ali.com	test name	t	t	+201066852477		\N	cus_MbmlWvo2lZd3Lt	t
26	pbkdf2_sha256$260000$cQcKWTXBfYt2UmcDjf9EoQ$j7fYuzliOazbydcCbBy+TTKOn8HwwX6GBZtAflIrOeY=	\N	f	afasgf@asas.cp	frwegheth	t	f	\N		\N	cus_Mtb3MH7gm3IWXE	f
\.


--
-- Data for Name: rentawi_user_groups; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_user_groups (id, user_id, group_id) FROM stdin;
\.


--
-- Data for Name: rentawi_user_user_permissions; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_user_user_permissions (id, user_id, permission_id) FROM stdin;
\.


--
-- Data for Name: rentawi_userrequest; Type: TABLE DATA; Schema: public; Owner: itroarxnbkfnje
--

COPY public.rentawi_userrequest (id, created_at, updated_at, request_status, from_user_id, order_id, to_user_id) FROM stdin;
1	2022-10-03 19:04:21.763053+00	2022-10-03 19:04:52.439715+00	ACCEPTED	1	6	2
3	2022-10-16 23:07:15.46464+00	2022-10-16 23:07:15.464721+00	PENDING	1	8	1
4	2022-10-24 14:51:59.604937+00	2022-10-24 14:51:59.604962+00	PENDING	1	9	1
19	2022-10-24 16:33:16.849497+00	2022-10-24 16:33:16.849562+00	PENDING	1	24	1
20	2022-10-24 16:38:10.423321+00	2022-10-24 16:38:10.423343+00	PENDING	1	25	1
21	2022-10-24 16:38:17.580524+00	2022-10-24 16:38:17.580553+00	PENDING	1	26	1
\.


--
-- Name: auth_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.auth_group_id_seq', 1, false);


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.auth_group_permissions_id_seq', 1, false);


--
-- Name: auth_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.auth_permission_id_seq', 108, true);


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.django_admin_log_id_seq', 69, true);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 27, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 61, true);


--
-- Name: fcm_django_fcmdevice_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.fcm_django_fcmdevice_id_seq', 2, true);


--
-- Name: rentawi_address_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_address_id_seq', 36, true);


--
-- Name: rentawi_banner_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_banner_id_seq', 2, true);


--
-- Name: rentawi_cart_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_cart_id_seq', 15, true);


--
-- Name: rentawi_cart_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_cart_items_id_seq', 4, true);


--
-- Name: rentawi_cartitem_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_cartitem_id_seq', 5, true);


--
-- Name: rentawi_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_category_id_seq', 2, true);


--
-- Name: rentawi_chance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_chance_id_seq', 2, true);


--
-- Name: rentawi_chanceimage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_chanceimage_id_seq', 9, true);


--
-- Name: rentawi_coupon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_coupon_id_seq', 1, false);


--
-- Name: rentawi_faq_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_faq_id_seq', 1, true);


--
-- Name: rentawi_favorite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_favorite_id_seq', 17, true);


--
-- Name: rentawi_favorite_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_favorite_product_id_seq', 12, true);


--
-- Name: rentawi_image_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_image_id_seq', 14, true);


--
-- Name: rentawi_more_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_more_id_seq', 1, true);


--
-- Name: rentawi_notification_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_notification_id_seq', 21, true);


--
-- Name: rentawi_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_order_id_seq', 26, true);


--
-- Name: rentawi_order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_order_items_id_seq', 26, true);


--
-- Name: rentawi_orderitem_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_orderitem_id_seq', 26, true);


--
-- Name: rentawi_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_product_id_seq', 10, true);


--
-- Name: rentawi_rate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_rate_id_seq', 7, true);


--
-- Name: rentawi_stripecardinfo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_stripecardinfo_id_seq', 7, true);


--
-- Name: rentawi_timeotp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_timeotp_id_seq', 2, true);


--
-- Name: rentawi_user_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_user_groups_id_seq', 1, false);


--
-- Name: rentawi_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_user_id_seq', 26, true);


--
-- Name: rentawi_user_user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_user_user_permissions_id_seq', 1, false);


--
-- Name: rentawi_userrequest_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itroarxnbkfnje
--

SELECT pg_catalog.setval('public.rentawi_userrequest_id_seq', 21, true);


--
-- Name: auth_group auth_group_name_key; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_name_key UNIQUE (name);


--
-- Name: auth_group_permissions auth_group_permissions_group_id_permission_id_0cd325b0_uniq; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_permission_id_0cd325b0_uniq UNIQUE (group_id, permission_id);


--
-- Name: auth_group_permissions auth_group_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_group auth_group_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_pkey PRIMARY KEY (id);


--
-- Name: auth_permission auth_permission_content_type_id_codename_01ab375a_uniq; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_codename_01ab375a_uniq UNIQUE (content_type_id, codename);


--
-- Name: auth_permission auth_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_pkey PRIMARY KEY (id);


--
-- Name: django_admin_log django_admin_log_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_pkey PRIMARY KEY (id);


--
-- Name: django_content_type django_content_type_app_label_model_76bd3d3b_uniq; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_app_label_model_76bd3d3b_uniq UNIQUE (app_label, model);


--
-- Name: django_content_type django_content_type_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_pkey PRIMARY KEY (id);


--
-- Name: django_migrations django_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_migrations
    ADD CONSTRAINT django_migrations_pkey PRIMARY KEY (id);


--
-- Name: django_session django_session_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_session
    ADD CONSTRAINT django_session_pkey PRIMARY KEY (session_key);


--
-- Name: fcm_django_fcmdevice fcm_django_fcmdevice_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.fcm_django_fcmdevice
    ADD CONSTRAINT fcm_django_fcmdevice_pkey PRIMARY KEY (id);


--
-- Name: rentawi_address rentawi_address_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_address
    ADD CONSTRAINT rentawi_address_pkey PRIMARY KEY (id);


--
-- Name: rentawi_banner rentawi_banner_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_banner
    ADD CONSTRAINT rentawi_banner_pkey PRIMARY KEY (id);


--
-- Name: rentawi_cart_items rentawi_cart_items_cart_id_cartitem_id_e238b78e_uniq; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cart_items
    ADD CONSTRAINT rentawi_cart_items_cart_id_cartitem_id_e238b78e_uniq UNIQUE (cart_id, cartitem_id);


--
-- Name: rentawi_cart_items rentawi_cart_items_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cart_items
    ADD CONSTRAINT rentawi_cart_items_pkey PRIMARY KEY (id);


--
-- Name: rentawi_cart rentawi_cart_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cart
    ADD CONSTRAINT rentawi_cart_pkey PRIMARY KEY (id);


--
-- Name: rentawi_cart rentawi_cart_user_id_key; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cart
    ADD CONSTRAINT rentawi_cart_user_id_key UNIQUE (user_id);


--
-- Name: rentawi_cartitem rentawi_cartitem_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cartitem
    ADD CONSTRAINT rentawi_cartitem_pkey PRIMARY KEY (id);


--
-- Name: rentawi_category rentawi_category_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_category
    ADD CONSTRAINT rentawi_category_pkey PRIMARY KEY (id);


--
-- Name: rentawi_chance rentawi_chance_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_chance
    ADD CONSTRAINT rentawi_chance_pkey PRIMARY KEY (id);


--
-- Name: rentawi_chanceimage rentawi_chanceimage_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_chanceimage
    ADD CONSTRAINT rentawi_chanceimage_pkey PRIMARY KEY (id);


--
-- Name: rentawi_coupon rentawi_coupon_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_coupon
    ADD CONSTRAINT rentawi_coupon_pkey PRIMARY KEY (id);


--
-- Name: rentawi_faq rentawi_faq_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_faq
    ADD CONSTRAINT rentawi_faq_pkey PRIMARY KEY (id);


--
-- Name: rentawi_favorite rentawi_favorite_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_favorite
    ADD CONSTRAINT rentawi_favorite_pkey PRIMARY KEY (id);


--
-- Name: rentawi_favorite_product rentawi_favorite_product_favorite_id_product_id_8b75b8fd_uniq; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_favorite_product
    ADD CONSTRAINT rentawi_favorite_product_favorite_id_product_id_8b75b8fd_uniq UNIQUE (favorite_id, product_id);


--
-- Name: rentawi_favorite_product rentawi_favorite_product_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_favorite_product
    ADD CONSTRAINT rentawi_favorite_product_pkey PRIMARY KEY (id);


--
-- Name: rentawi_favorite rentawi_favorite_user_id_61eca125_uniq; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_favorite
    ADD CONSTRAINT rentawi_favorite_user_id_61eca125_uniq UNIQUE (user_id);


--
-- Name: rentawi_image rentawi_image_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_image
    ADD CONSTRAINT rentawi_image_pkey PRIMARY KEY (id);


--
-- Name: rentawi_more rentawi_more_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_more
    ADD CONSTRAINT rentawi_more_pkey PRIMARY KEY (id);


--
-- Name: rentawi_notification rentawi_notification_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_notification
    ADD CONSTRAINT rentawi_notification_pkey PRIMARY KEY (id);


--
-- Name: rentawi_order_items rentawi_order_items_order_id_orderitem_id_b62f01dd_uniq; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_order_items
    ADD CONSTRAINT rentawi_order_items_order_id_orderitem_id_b62f01dd_uniq UNIQUE (order_id, orderitem_id);


--
-- Name: rentawi_order_items rentawi_order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_order_items
    ADD CONSTRAINT rentawi_order_items_pkey PRIMARY KEY (id);


--
-- Name: rentawi_order rentawi_order_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_order
    ADD CONSTRAINT rentawi_order_pkey PRIMARY KEY (id);


--
-- Name: rentawi_orderitem rentawi_orderitem_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_orderitem
    ADD CONSTRAINT rentawi_orderitem_pkey PRIMARY KEY (id);


--
-- Name: rentawi_product rentawi_product_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_product
    ADD CONSTRAINT rentawi_product_pkey PRIMARY KEY (id);


--
-- Name: rentawi_rate rentawi_rate_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_rate
    ADD CONSTRAINT rentawi_rate_pkey PRIMARY KEY (id);


--
-- Name: rentawi_stripecardinfo rentawi_stripecardinfo_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_stripecardinfo
    ADD CONSTRAINT rentawi_stripecardinfo_pkey PRIMARY KEY (id);


--
-- Name: rentawi_timeotp rentawi_timeotp_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_timeotp
    ADD CONSTRAINT rentawi_timeotp_pkey PRIMARY KEY (id);


--
-- Name: rentawi_user rentawi_user_email_key; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user
    ADD CONSTRAINT rentawi_user_email_key UNIQUE (email);


--
-- Name: rentawi_user_groups rentawi_user_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_groups
    ADD CONSTRAINT rentawi_user_groups_pkey PRIMARY KEY (id);


--
-- Name: rentawi_user_groups rentawi_user_groups_user_id_group_id_46b2eeaa_uniq; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_groups
    ADD CONSTRAINT rentawi_user_groups_user_id_group_id_46b2eeaa_uniq UNIQUE (user_id, group_id);


--
-- Name: rentawi_user rentawi_user_phone_key; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user
    ADD CONSTRAINT rentawi_user_phone_key UNIQUE (phone);


--
-- Name: rentawi_user rentawi_user_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user
    ADD CONSTRAINT rentawi_user_pkey PRIMARY KEY (id);


--
-- Name: rentawi_user_user_permissions rentawi_user_user_permis_user_id_permission_id_f59d6f32_uniq; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_user_permissions
    ADD CONSTRAINT rentawi_user_user_permis_user_id_permission_id_f59d6f32_uniq UNIQUE (user_id, permission_id);


--
-- Name: rentawi_user_user_permissions rentawi_user_user_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_user_permissions
    ADD CONSTRAINT rentawi_user_user_permissions_pkey PRIMARY KEY (id);


--
-- Name: rentawi_userrequest rentawi_userrequest_order_id_key; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_userrequest
    ADD CONSTRAINT rentawi_userrequest_order_id_key UNIQUE (order_id);


--
-- Name: rentawi_userrequest rentawi_userrequest_pkey; Type: CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_userrequest
    ADD CONSTRAINT rentawi_userrequest_pkey PRIMARY KEY (id);


--
-- Name: auth_group_name_a6ea08ec_like; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX auth_group_name_a6ea08ec_like ON public.auth_group USING btree (name varchar_pattern_ops);


--
-- Name: auth_group_permissions_group_id_b120cbf9; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX auth_group_permissions_group_id_b120cbf9 ON public.auth_group_permissions USING btree (group_id);


--
-- Name: auth_group_permissions_permission_id_84c5c92e; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX auth_group_permissions_permission_id_84c5c92e ON public.auth_group_permissions USING btree (permission_id);


--
-- Name: auth_permission_content_type_id_2f476e4b; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX auth_permission_content_type_id_2f476e4b ON public.auth_permission USING btree (content_type_id);


--
-- Name: django_admin_log_content_type_id_c4bce8eb; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX django_admin_log_content_type_id_c4bce8eb ON public.django_admin_log USING btree (content_type_id);


--
-- Name: django_admin_log_user_id_c564eba6; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX django_admin_log_user_id_c564eba6 ON public.django_admin_log USING btree (user_id);


--
-- Name: django_session_expire_date_a5c62663; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX django_session_expire_date_a5c62663 ON public.django_session USING btree (expire_date);


--
-- Name: django_session_session_key_c0390e0f_like; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX django_session_session_key_c0390e0f_like ON public.django_session USING btree (session_key varchar_pattern_ops);


--
-- Name: fcm_django_fcmdevice_device_id_a9406c36; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX fcm_django_fcmdevice_device_id_a9406c36 ON public.fcm_django_fcmdevice USING btree (device_id);


--
-- Name: fcm_django_fcmdevice_user_id_6cdfc0a2; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX fcm_django_fcmdevice_user_id_6cdfc0a2 ON public.fcm_django_fcmdevice USING btree (user_id);


--
-- Name: rentawi_address_user_id_192bcddf; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_address_user_id_192bcddf ON public.rentawi_address USING btree (user_id);


--
-- Name: rentawi_banner_created_at_e477ae8f; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_banner_created_at_e477ae8f ON public.rentawi_banner USING btree (created_at);


--
-- Name: rentawi_cart_created_at_a30ea0ca; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_cart_created_at_a30ea0ca ON public.rentawi_cart USING btree (created_at);


--
-- Name: rentawi_cart_items_cart_id_b7cc8bb8; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_cart_items_cart_id_b7cc8bb8 ON public.rentawi_cart_items USING btree (cart_id);


--
-- Name: rentawi_cart_items_cartitem_id_65cd58a2; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_cart_items_cartitem_id_65cd58a2 ON public.rentawi_cart_items USING btree (cartitem_id);


--
-- Name: rentawi_cartitem_created_at_0038ceb4; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_cartitem_created_at_0038ceb4 ON public.rentawi_cartitem USING btree (created_at);


--
-- Name: rentawi_cartitem_item_id_49638002; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_cartitem_item_id_49638002 ON public.rentawi_cartitem USING btree (item_id);


--
-- Name: rentawi_category_created_at_99565900; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_category_created_at_99565900 ON public.rentawi_category USING btree (created_at);


--
-- Name: rentawi_chance_created_at_5bf4f8b5; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_chance_created_at_5bf4f8b5 ON public.rentawi_chance USING btree (created_at);


--
-- Name: rentawi_chance_user_id_a5a6ce9a; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_chance_user_id_a5a6ce9a ON public.rentawi_chance USING btree (user_id);


--
-- Name: rentawi_chanceimage_chance_id_cc5af2c5; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_chanceimage_chance_id_cc5af2c5 ON public.rentawi_chanceimage USING btree (chance_id);


--
-- Name: rentawi_chanceimage_created_at_ae6b1748; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_chanceimage_created_at_ae6b1748 ON public.rentawi_chanceimage USING btree (created_at);


--
-- Name: rentawi_coupon_created_at_f1b23ac3; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_coupon_created_at_f1b23ac3 ON public.rentawi_coupon USING btree (created_at);


--
-- Name: rentawi_faq_created_at_44fbee46; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_faq_created_at_44fbee46 ON public.rentawi_faq USING btree (created_at);


--
-- Name: rentawi_favorite_created_at_377780e4; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_favorite_created_at_377780e4 ON public.rentawi_favorite USING btree (created_at);


--
-- Name: rentawi_favorite_product_favorite_id_581094bb; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_favorite_product_favorite_id_581094bb ON public.rentawi_favorite_product USING btree (favorite_id);


--
-- Name: rentawi_favorite_product_product_id_06eceb21; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_favorite_product_product_id_06eceb21 ON public.rentawi_favorite_product USING btree (product_id);


--
-- Name: rentawi_image_created_at_9645a00f; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_image_created_at_9645a00f ON public.rentawi_image USING btree (created_at);


--
-- Name: rentawi_image_product_id_4e5ffb55; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_image_product_id_4e5ffb55 ON public.rentawi_image USING btree (product_id);


--
-- Name: rentawi_more_created_at_1f6519f0; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_more_created_at_1f6519f0 ON public.rentawi_more USING btree (created_at);


--
-- Name: rentawi_notification_created_at_730dd7ac; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_notification_created_at_730dd7ac ON public.rentawi_notification USING btree (created_at);


--
-- Name: rentawi_notification_receiver_id_b6729d58; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_notification_receiver_id_b6729d58 ON public.rentawi_notification USING btree (receiver_id);


--
-- Name: rentawi_notification_sender_id_e1ce06c4; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_notification_sender_id_e1ce06c4 ON public.rentawi_notification USING btree (sender_id);


--
-- Name: rentawi_order_address_id_8ff037e2; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_order_address_id_8ff037e2 ON public.rentawi_order USING btree (address_id);


--
-- Name: rentawi_order_created_at_5847c3c7; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_order_created_at_5847c3c7 ON public.rentawi_order USING btree (created_at);


--
-- Name: rentawi_order_items_order_id_127dac56; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_order_items_order_id_127dac56 ON public.rentawi_order_items USING btree (order_id);


--
-- Name: rentawi_order_items_orderitem_id_0f6c0dca; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_order_items_orderitem_id_0f6c0dca ON public.rentawi_order_items USING btree (orderitem_id);


--
-- Name: rentawi_order_user_id_0cc34798; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_order_user_id_0cc34798 ON public.rentawi_order USING btree (user_id);


--
-- Name: rentawi_orderitem_created_at_7f8e691c; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_orderitem_created_at_7f8e691c ON public.rentawi_orderitem USING btree (created_at);


--
-- Name: rentawi_orderitem_item_id_50bdc324; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_orderitem_item_id_50bdc324 ON public.rentawi_orderitem USING btree (item_id);


--
-- Name: rentawi_orderitem_user_id_b5100062; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_orderitem_user_id_b5100062 ON public.rentawi_orderitem USING btree (user_id);


--
-- Name: rentawi_product_address_id_3094612f; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_product_address_id_3094612f ON public.rentawi_product USING btree (address_id);


--
-- Name: rentawi_product_category_id_3e66301d; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_product_category_id_3e66301d ON public.rentawi_product USING btree (category_id);


--
-- Name: rentawi_product_created_at_b3492c88; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_product_created_at_b3492c88 ON public.rentawi_product USING btree (created_at);


--
-- Name: rentawi_product_owner_id_a67abaa0; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_product_owner_id_a67abaa0 ON public.rentawi_product USING btree (owner_id);


--
-- Name: rentawi_product_renter_id_b58d1f2b; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_product_renter_id_b58d1f2b ON public.rentawi_product USING btree (renter_id);


--
-- Name: rentawi_rate_created_at_3d956158; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_rate_created_at_3d956158 ON public.rentawi_rate USING btree (created_at);


--
-- Name: rentawi_rate_creator_id_c3033319; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_rate_creator_id_c3033319 ON public.rentawi_rate USING btree (creator_id);


--
-- Name: rentawi_rate_product_id_7efefd75; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_rate_product_id_7efefd75 ON public.rentawi_rate USING btree (product_id);


--
-- Name: rentawi_stripecardinfo_created_at_683efbbb; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_stripecardinfo_created_at_683efbbb ON public.rentawi_stripecardinfo USING btree (created_at);


--
-- Name: rentawi_stripecardinfo_user_id_418a4abf; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_stripecardinfo_user_id_418a4abf ON public.rentawi_stripecardinfo USING btree (user_id);


--
-- Name: rentawi_timeotp_user_id_3423398c; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_timeotp_user_id_3423398c ON public.rentawi_timeotp USING btree (user_id);


--
-- Name: rentawi_user_email_c9a7f94f_like; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_user_email_c9a7f94f_like ON public.rentawi_user USING btree (email varchar_pattern_ops);


--
-- Name: rentawi_user_groups_group_id_088a5f19; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_user_groups_group_id_088a5f19 ON public.rentawi_user_groups USING btree (group_id);


--
-- Name: rentawi_user_groups_user_id_839b62fa; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_user_groups_user_id_839b62fa ON public.rentawi_user_groups USING btree (user_id);


--
-- Name: rentawi_user_phone_5fbd8b98_like; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_user_phone_5fbd8b98_like ON public.rentawi_user USING btree (phone varchar_pattern_ops);


--
-- Name: rentawi_user_user_permissions_permission_id_5590957b; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_user_user_permissions_permission_id_5590957b ON public.rentawi_user_user_permissions USING btree (permission_id);


--
-- Name: rentawi_user_user_permissions_user_id_f1b6b364; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_user_user_permissions_user_id_f1b6b364 ON public.rentawi_user_user_permissions USING btree (user_id);


--
-- Name: rentawi_userrequest_created_at_1961bff7; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_userrequest_created_at_1961bff7 ON public.rentawi_userrequest USING btree (created_at);


--
-- Name: rentawi_userrequest_from_user_id_fb2c3940; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_userrequest_from_user_id_fb2c3940 ON public.rentawi_userrequest USING btree (from_user_id);


--
-- Name: rentawi_userrequest_to_user_id_fe06b623; Type: INDEX; Schema: public; Owner: itroarxnbkfnje
--

CREATE INDEX rentawi_userrequest_to_user_id_fe06b623 ON public.rentawi_userrequest USING btree (to_user_id);


--
-- Name: auth_group_permissions auth_group_permissio_permission_id_84c5c92e_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissio_permission_id_84c5c92e_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissions_group_id_b120cbf9_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_b120cbf9_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_permission auth_permission_content_type_id_2f476e4b_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_2f476e4b_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_content_type_id_c4bce8eb_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_content_type_id_c4bce8eb_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_user_id_c564eba6_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_user_id_c564eba6_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: fcm_django_fcmdevice fcm_django_fcmdevice_user_id_6cdfc0a2_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.fcm_django_fcmdevice
    ADD CONSTRAINT fcm_django_fcmdevice_user_id_6cdfc0a2_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_address rentawi_address_user_id_192bcddf_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_address
    ADD CONSTRAINT rentawi_address_user_id_192bcddf_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_cart_items rentawi_cart_items_cart_id_b7cc8bb8_fk_rentawi_cart_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cart_items
    ADD CONSTRAINT rentawi_cart_items_cart_id_b7cc8bb8_fk_rentawi_cart_id FOREIGN KEY (cart_id) REFERENCES public.rentawi_cart(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_cart_items rentawi_cart_items_cartitem_id_65cd58a2_fk_rentawi_cartitem_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cart_items
    ADD CONSTRAINT rentawi_cart_items_cartitem_id_65cd58a2_fk_rentawi_cartitem_id FOREIGN KEY (cartitem_id) REFERENCES public.rentawi_cartitem(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_cart rentawi_cart_user_id_6d537dc8_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cart
    ADD CONSTRAINT rentawi_cart_user_id_6d537dc8_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_cartitem rentawi_cartitem_item_id_49638002_fk_rentawi_product_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_cartitem
    ADD CONSTRAINT rentawi_cartitem_item_id_49638002_fk_rentawi_product_id FOREIGN KEY (item_id) REFERENCES public.rentawi_product(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_chance rentawi_chance_user_id_a5a6ce9a_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_chance
    ADD CONSTRAINT rentawi_chance_user_id_a5a6ce9a_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_chanceimage rentawi_chanceimage_chance_id_cc5af2c5_fk_rentawi_chance_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_chanceimage
    ADD CONSTRAINT rentawi_chanceimage_chance_id_cc5af2c5_fk_rentawi_chance_id FOREIGN KEY (chance_id) REFERENCES public.rentawi_chance(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_favorite_product rentawi_favorite_pro_favorite_id_581094bb_fk_rentawi_f; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_favorite_product
    ADD CONSTRAINT rentawi_favorite_pro_favorite_id_581094bb_fk_rentawi_f FOREIGN KEY (favorite_id) REFERENCES public.rentawi_favorite(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_favorite_product rentawi_favorite_pro_product_id_06eceb21_fk_rentawi_p; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_favorite_product
    ADD CONSTRAINT rentawi_favorite_pro_product_id_06eceb21_fk_rentawi_p FOREIGN KEY (product_id) REFERENCES public.rentawi_product(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_favorite rentawi_favorite_user_id_61eca125_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_favorite
    ADD CONSTRAINT rentawi_favorite_user_id_61eca125_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_image rentawi_image_product_id_4e5ffb55_fk_rentawi_product_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_image
    ADD CONSTRAINT rentawi_image_product_id_4e5ffb55_fk_rentawi_product_id FOREIGN KEY (product_id) REFERENCES public.rentawi_product(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_notification rentawi_notification_receiver_id_b6729d58_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_notification
    ADD CONSTRAINT rentawi_notification_receiver_id_b6729d58_fk_rentawi_user_id FOREIGN KEY (receiver_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_notification rentawi_notification_sender_id_e1ce06c4_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_notification
    ADD CONSTRAINT rentawi_notification_sender_id_e1ce06c4_fk_rentawi_user_id FOREIGN KEY (sender_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_order rentawi_order_address_id_8ff037e2_fk_rentawi_address_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_order
    ADD CONSTRAINT rentawi_order_address_id_8ff037e2_fk_rentawi_address_id FOREIGN KEY (address_id) REFERENCES public.rentawi_address(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_order_items rentawi_order_items_order_id_127dac56_fk_rentawi_order_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_order_items
    ADD CONSTRAINT rentawi_order_items_order_id_127dac56_fk_rentawi_order_id FOREIGN KEY (order_id) REFERENCES public.rentawi_order(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_order_items rentawi_order_items_orderitem_id_0f6c0dca_fk_rentawi_o; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_order_items
    ADD CONSTRAINT rentawi_order_items_orderitem_id_0f6c0dca_fk_rentawi_o FOREIGN KEY (orderitem_id) REFERENCES public.rentawi_orderitem(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_order rentawi_order_user_id_0cc34798_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_order
    ADD CONSTRAINT rentawi_order_user_id_0cc34798_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_orderitem rentawi_orderitem_item_id_50bdc324_fk_rentawi_product_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_orderitem
    ADD CONSTRAINT rentawi_orderitem_item_id_50bdc324_fk_rentawi_product_id FOREIGN KEY (item_id) REFERENCES public.rentawi_product(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_orderitem rentawi_orderitem_user_id_b5100062_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_orderitem
    ADD CONSTRAINT rentawi_orderitem_user_id_b5100062_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_product rentawi_product_address_id_3094612f_fk_rentawi_address_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_product
    ADD CONSTRAINT rentawi_product_address_id_3094612f_fk_rentawi_address_id FOREIGN KEY (address_id) REFERENCES public.rentawi_address(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_product rentawi_product_category_id_3e66301d_fk_rentawi_category_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_product
    ADD CONSTRAINT rentawi_product_category_id_3e66301d_fk_rentawi_category_id FOREIGN KEY (category_id) REFERENCES public.rentawi_category(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_product rentawi_product_owner_id_a67abaa0_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_product
    ADD CONSTRAINT rentawi_product_owner_id_a67abaa0_fk_rentawi_user_id FOREIGN KEY (owner_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_product rentawi_product_renter_id_b58d1f2b_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_product
    ADD CONSTRAINT rentawi_product_renter_id_b58d1f2b_fk_rentawi_user_id FOREIGN KEY (renter_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_rate rentawi_rate_creator_id_c3033319_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_rate
    ADD CONSTRAINT rentawi_rate_creator_id_c3033319_fk_rentawi_user_id FOREIGN KEY (creator_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_rate rentawi_rate_product_id_7efefd75_fk_rentawi_product_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_rate
    ADD CONSTRAINT rentawi_rate_product_id_7efefd75_fk_rentawi_product_id FOREIGN KEY (product_id) REFERENCES public.rentawi_product(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_stripecardinfo rentawi_stripecardinfo_user_id_418a4abf_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_stripecardinfo
    ADD CONSTRAINT rentawi_stripecardinfo_user_id_418a4abf_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_timeotp rentawi_timeotp_user_id_3423398c_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_timeotp
    ADD CONSTRAINT rentawi_timeotp_user_id_3423398c_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_user_groups rentawi_user_groups_group_id_088a5f19_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_groups
    ADD CONSTRAINT rentawi_user_groups_group_id_088a5f19_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_user_groups rentawi_user_groups_user_id_839b62fa_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_groups
    ADD CONSTRAINT rentawi_user_groups_user_id_839b62fa_fk_rentawi_user_id FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_user_user_permissions rentawi_user_user_pe_permission_id_5590957b_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_user_permissions
    ADD CONSTRAINT rentawi_user_user_pe_permission_id_5590957b_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_user_user_permissions rentawi_user_user_pe_user_id_f1b6b364_fk_rentawi_u; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_user_user_permissions
    ADD CONSTRAINT rentawi_user_user_pe_user_id_f1b6b364_fk_rentawi_u FOREIGN KEY (user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_userrequest rentawi_userrequest_from_user_id_fb2c3940_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_userrequest
    ADD CONSTRAINT rentawi_userrequest_from_user_id_fb2c3940_fk_rentawi_user_id FOREIGN KEY (from_user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_userrequest rentawi_userrequest_order_id_cb2ed21d_fk_rentawi_order_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_userrequest
    ADD CONSTRAINT rentawi_userrequest_order_id_cb2ed21d_fk_rentawi_order_id FOREIGN KEY (order_id) REFERENCES public.rentawi_order(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: rentawi_userrequest rentawi_userrequest_to_user_id_fe06b623_fk_rentawi_user_id; Type: FK CONSTRAINT; Schema: public; Owner: itroarxnbkfnje
--

ALTER TABLE ONLY public.rentawi_userrequest
    ADD CONSTRAINT rentawi_userrequest_to_user_id_fe06b623_fk_rentawi_user_id FOREIGN KEY (to_user_id) REFERENCES public.rentawi_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: SCHEMA heroku_ext; Type: ACL; Schema: -; Owner: ufkaursdid16iv
--

GRANT USAGE ON SCHEMA heroku_ext TO itroarxnbkfnje;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: itroarxnbkfnje
--

REVOKE ALL ON SCHEMA public FROM postgres;
REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO itroarxnbkfnje;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- Name: LANGUAGE plpgsql; Type: ACL; Schema: -; Owner: postgres
--

GRANT ALL ON LANGUAGE plpgsql TO itroarxnbkfnje;


--
-- PostgreSQL database dump complete
--

