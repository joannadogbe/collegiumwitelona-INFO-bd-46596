-- 1:N to animals
CREATE TABLE species (
	id SERIAL PRIMARY KEY,
	name VARCHAR (150) NOT NULL UNIQUE
);


CREATE TABLE animals (
	id SERIAL PRIMARY KEY,
	species_id INTEGER NOT NULL REFERENCES species(id) NOT NULL,
	intake_date DATE 
		NOT NULL
		DEFAULT CURRENT_DATE
		CHECK ( intake_date <= CURRENT_DATE),
	chip INTEGER UNIQUE,
	name VARCHAR (150) NOT NULL DEFAULT 'unnamed',
	status VARCHAR (150) NOT NULL DEFAULT ('not ready for adoption')
		CHECK (status IN ('not ready for adoption', 'ready for adoption', 'adopted'))
);

CREATE TABLE volonteers (
	id SERIAL PRIMARY KEY,
	name VARCHAR (150) NOT NULL,
	surname VARCHAR (150) NOT NULL,
	email VARCHAR (150) NOT NULL UNIQUE,
	phone VARCHAR (20) NOT NULL UNIQUE
);

-- N:M to animals and volonteers
CREATE TABLE walks (
	id SERIAL PRIMARY KEY,
	animal_id INTEGER NOT NULL REFERENCES animals(id) ON DELETE CASCADE,
	volonteer_id INTEGER NOT NULL REFERENCES volonteers(id) ON DELETE CASCADE,
	walk_date DATE NOT NULL DEFAULT CURRENT_DATE,
	status VARCHAR (50) NOT NULL DEFAULT 'scheduled' 
		CHECK (status IN ('scheduled', 'completed', 'cancelled'))
);
