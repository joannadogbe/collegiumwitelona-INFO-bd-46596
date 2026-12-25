-- TABELA -- 

CREATE TABLE recenzje (
	id 
		SERIAL
		PRIMARY KEY,
	produkt_id INTEGER 
		NOT NULL
		REFERENCES  produkty(id),
	klient_id INTEGER
		NOT NULL
		REFERENCES klienci(id),
	ocena INTEGER 
		NOT NULL,
	tresc_recenzji VARCHAR(1000)
);

-- CHECK -- 

ALTER TABLE recenzje
ADD CONSTRAINT ocena_chk CHECK (ocena BETWEEN 1 AND 5);

-- UNIQUE -- 

ALTER TABLE recenzje 
ADD CONSTRAINT uniq_recenzja UNIQUE (klient_id, produkt_id);

-- #1 --- 

ALTER TABLE recenzje
ADD COLUMN data_dodania DATE DEFAULT CURRENT_DATE;

-- #2 -- 

ALTER TABLE recenzje
ALTER COLUMN tresc_recenzji TYPE TEXT;

-- #3 -- 

ALTER TABLE recenzje
RENAME COLUMN tresc_recenzji TO tresc;

-- #1 error --

--    ERROR:  new row for relation "recenzje" violates check constraint "ocena_chk"
--    Failing row contains (2, 1, 1, 6, Za wysoka ocena, 2026-12-25). 

--    SQL state: 23514
--    Detail: Failing row contains (2, 1, 1, 6, Za wysoka ocena, 2026-12-25).

-- #2 error -- 

--    ERROR:  duplicate key value violates unique constraint "uniq_recenzja"
--    Key (klient_id, produkt_id)=(1, 1) already exists. 

--    SQL state: 23505
--    Detail: Key (klient_id, produkt_id)=(1, 1) already exists.
