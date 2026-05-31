-- Crear base de datos
CREATE DATABASE universe;
\c universe

-- Tablas
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    is_spherical BOOLEAN NOT NULL,
    age_in_millions_of_years INT,
    description TEXT
);

CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    is_spherical BOOLEAN NOT NULL,
    age_in_millions_of_years INT
);

CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    star_id INT NOT NULL REFERENCES star(star_id),
    has_life BOOLEAN NOT NULL,
    distance_from_earth NUMERIC
);

CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    is_spherical BOOLEAN NOT NULL,
    has_life BOOLEAN NOT NULL,
    age_in_millions_of_years INT
);

CREATE TABLE planet_type (
    planet_type_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    has_life BOOLEAN NOT NULL
);

-- Datos
INSERT INTO galaxy (name, is_spherical, age_in_millions_of_years, description) VALUES
('Milky Way', true, 13600, 'Our home galaxy'),
('Andromeda', true, 10000, 'Nearest large galaxy'),
('Triangulum', false, 9000, 'Third largest in group'),
('Whirlpool', true, 400, 'Has a companion galaxy'),
('Sombrero', true, 13250, 'Resembles a hat'),
('Cartwheel', false, 500, 'Ring shaped galaxy');

INSERT INTO star (name, galaxy_id, is_spherical, age_in_millions_of_years) VALUES
('Sun', 1, true, 4600),
('Sirius', 1, true, 300),
('Betelgeuse', 1, false, 8),
('Rigel', 1, true, 8),
('Proxima Centauri', 1, true, 4850),
('Vega', 1, true, 455);

INSERT INTO planet (name, star_id, has_life, distance_from_earth) VALUES
('Mercury', 1, false, 0.61),
('Venus', 1, false, 0.28),
('Earth', 1, true, 0),
('Mars', 1, false, 0.52),
('Jupiter', 1, false, 4.20),
('Saturn', 1, false, 8.50),
('Uranus', 1, false, 18.20),
('Neptune', 1, false, 29.10),
('Kepler-22b', 3, false, 619.00),
('Proxima b', 5, false, 4.20),
('Gliese 667Cc', 4, false, 23.62),
('TRAPPIST-1e', 2, false, 39.46);

INSERT INTO moon (name, planet_id, is_spherical, has_life, age_in_millions_of_years) VALUES
('Moon', 3, true, false, 4500),
('Phobos', 4, false, false, 4500),
('Deimos', 4, false, false, 4500),
('Io', 5, true, false, 4500),
('Europa', 5, true, false, 4500),
('Ganymede', 5, true, false, 4500),
('Callisto', 5, true, false, 4500),
('Titan', 6, true, false, 4500),
('Enceladus', 6, true, false, 4500),
('Mimas', 6, true, false, 4500),
('Dione', 6, true, false, 4500),
('Rhea', 6, true, false, 4500),
('Miranda', 7, false, false, 4500),
('Ariel', 7, true, false, 4500),
('Umbriel', 7, true, false, 4500),
('Titania', 7, true, false, 4500),
('Oberon', 7, true, false, 4500),
('Triton', 8, true, false, 4500),
('Charon', 1, true, false, 4500),
('Nix', 1, false, false, 4500);

INSERT INTO planet_type (name, has_life) VALUES
('Terrestrial', true),
('Gas Giant', false),
('Ice Giant', false);