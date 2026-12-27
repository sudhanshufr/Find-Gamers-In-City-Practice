CREATE TABLE cities(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL CHECK (name = TRIM(name) AND name <> ''),
    state VARCHAR(100) NOT NULL CHECK (state = TRIM(state) AND state <> '')
);

CREATE UNIQUE INDEX cities_name_state_unique ON cities (LOWER(name), LOWER(state));