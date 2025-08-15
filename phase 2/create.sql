-- CPRG250 PROJECT 2 --
-- PHASE TWO: DATABASE IMPLEMENTATION
-- Author: Dominique Anne Lee

--deletes all existing tables from public
DROP TABLE IF EXISTS wishlist CASCADE;
DROP TABLE IF EXISTS rental CASCADE;
DROP TABLE IF EXISTS movie_actor CASCADE;
DROP TABLE IF EXISTS movie_category CASCADE;
DROP TABLE IF EXISTS movie_advisory CASCADE;
DROP TABLE IF EXISTS customer CASCADE;
DROP TABLE IF EXISTS movie CASCADE;
DROP TABLE IF EXISTS advisory CASCADE;
DROP TABLE IF EXISTS category CASCADE;
DROP TABLE IF EXISTS actor CASCADE;
DROP TABLE IF EXISTS director CASCADE;


-- P A R E N T  T A B L E S --
--CUSTOMER
CREATE TABLE customer (
    customer_id NUMERIC PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    province CHAR(2) NOT NULL,
    postal_code CHAR(6) NOT NULL,
    phone_number VARCHAR(12),
    default_cc_num VARCHAR(16),
    default_cc_type CHAR(2),
    CHECK (email LIKE '_%@_%._%'),
    CHECK (postal_code SIMILAR TO '[A-Z][0-9][A-Z][0-9][A-Z][0-9]'),
    CHECK (phone_number SIMILAR TO '[0-9]{3}.[0-9]{3}.[0-9]{4}'),
    CHECK (default_cc_num SIMILAR TO '[0-9]{16}'),
    CHECK (default_cc_type IN ('AX', 'MC', 'VS'))
);

--ADVISORY
CREATE TABLE advisory (
    advisory_id NUMERIC PRIMARY KEY,
    short_description VARCHAR(100) NOT NULL,
    full_description VARCHAR(500)
);

--CATEGORY
CREATE TABLE category (
    category_id NUMERIC PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    parent_category_id NUMERIC
);
ALTER TABLE category
    ADD CONSTRAINT fk_parent_category
    FOREIGN KEY (parent_category_id)
        REFERENCES category(category_id);

--ACTOR
CREATE TABLE actor (
    actor_id NUMERIC PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

--DIRECTOR
CREATE TABLE director (
    director_id NUMERIC PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

--MOVIE
CREATE TABLE movie (
    movie_id NUMERIC PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes NUMERIC NOT NULL,
    sd_price NUMERIC(10, 2) NOT NULL,
    hd_price NUMERIC(10, 2) NOT NULL,
    is_new_release CHAR(1) DEFAULT '0',
    is_most_popular CHAR(1) DEFAULT '0',
    is_coming_soon CHAR(1) DEFAULT '0',
    rating VARCHAR(5),
    director_id NUMERIC NOT NULL,
    CHECK (duration_minutes > 0),
    CHECK (sd_price >= 0),
    CHECK (hd_price >= 0),
    CHECK (is_new_release IN ('0', '1')),
    CHECK (is_most_popular IN ('0', '1')),
    CHECK (is_coming_soon IN ('0', '1')),
    CHECK (rating IN ('G', 'PG', '14A', '18A', 'R', 'E')),
    FOREIGN KEY (director_id) REFERENCES director(director_id)
);


-- C H I L D  T A B L E S --
--RENTAL
CREATE TABLE rental (
    rental_id NUMERIC PRIMARY KEY,
    customer_id NUMERIC NOT NULL,
    movie_id NUMERIC NOT NULL,
    rental_date DATE NOT NULL,
    view_start_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    price_paid NUMERIC(10, 2) NOT NULL,
    cc_num VARCHAR(16) NOT NULL,
    cc_type CHAR(2) NOT NULL,
    customer_rating NUMERIC(1),
    CHECK(view_start_date > rental_date),
    CHECK(expiry_date > view_start_date),
    CHECK(price_paid >= 0),
    CHECK(customer_rating BETWEEN 1 AND 5),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id)
);

--WISHLIST
CREATE TABLE wishlist (
    customer_id NUMERIC NOT NULL,
    movie_id NUMERIC NOT NULL,
    added_date DATE NOT NULL,
    PRIMARY KEY (customer_id, movie_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id)
);

--MOVIE_ACTOR
CREATE TABLE movie_actor (
    movie_id NUMERIC NOT NULL,
    actor_id NUMERIC NOT NULL,
    role_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (movie_id, actor_id),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id),
    FOREIGN KEY (actor_id) REFERENCES actor(actor_id)
);

--MOVIE_CATEGORY
CREATE TABLE movie_category (
    movie_id NUMERIC NOT NULL,
    category_id NUMERIC NOT NULL,
    PRIMARY KEY (movie_id, category_id),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id),
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);

--MOVIE_ADVISORY
CREATE TABLE movie_advisory (
    movie_id NUMERIC NOT NULL,
    advisory_id NUMERIC NOT NULL,
    PRIMARY KEY (movie_id, advisory_id),
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id),
    FOREIGN KEY (advisory_id) REFERENCES advisory(advisory_id)
);