-- zadanie 1 -- 

UPDATE produkty 
SET ilosc_magazyn = ilosc_magazyn + 25 
WHERE kategoria_id = 5

/*
  UPDATE 11
  Query returned successfully in 33 msec.
*/

-- zadanie 2 --

DELETE FROM pozycje_zamowien 
WHERE ilosc = 1 AND pozycje_zamowien.zamowienie_id IN (
	SELECT zamowienia.id FROM zamowienia
	WHERE zamowienia.data_zamowienia < CURRENT_DATE - INTERVAL '180 DAYS'
);

/*
  DELETE 165
  Query returned successfully in 20 msec.
*/

-- zadanie 3 -- 

BEGIN;

INSERT INTO zamowienia (klient_id, pracownik_id, data_zamowienia, status)
VALUES (1, 1, CURRENT_DATE, 'nowe') RETURNING id;

/*
	Successfully run. Total query runtime: 30 msec.
	1 rows affected.
*/

INSERT INTO pozycje_zamowien (zamowienie_id, produkt_id ,ilosc, cena_jednostkowa)
VALUES
	(1005, 1, 2, 50.00),
    (1005, 2, 1, 25.00);

COMMIT;

/* 
	COMMIT
	Query returned successfully in 20 msec.
*/


-- zadanie 4 -- 

SELECT klienci.id, klienci.imie, klienci.nazwisko, COUNT(zamowienia.id) AS ilosc_zamowien
FROM klienci 
JOIN zamowienia 
	ON klienci.id = zamowienia.klient_id
GROUP BY klienci.id, klienci.imie, klienci.nazwisko
HAVING COUNT(zamowienia.id) > 0
ORDER BY ilosc_zamowien

/* 
	Successfully run. Total query runtime: 38 msec.
	199 rows affected.
*/

DELETE FROM klienci 
WHERE id = 7;

/*
	ERROR:  update or delete on table "klienci" violates foreign key constraint "zamowienia_klient_id_fkey" on table "zamowienia"
	Key (id)=(7) is still referenced from table "zamowienia". 

	SQL state: 23503
	Detail: Key (id)=(7) is still referenced from table "zamowienia".
*/

-- usunięcie klienta zostawiłoby osierocone rekordy w tabeli zamówień, które na niego wskazują

-- zadanie 5 -- 

-- ON DELETE CASCADE

CREATE TABLE plants (
	id SERIAL PRIMARY KEY,
	name_lat VARCHAR(100),
	price NUMERIC(10,2)
);

CREATE TABLE sell (
	id SERIAL PRIMARY KEY,
	date DATE DEFAULT CURRENT_DATE,
	plant_id INTEGER REFERENCES plants(id) ON DELETE CASCADE,
	plant VARCHAR (100),
	unit_price NUMERIC (10,2)
);

INSERT INTO plants (name_lat, price) VALUES 
	('Hedera', 50.00),
	('Aloe vera', 30.00),
	('Tulipa', 5.00);

INSERT INTO sell (date, plant_id, plant, unit_price) VALUES 
	(CURRENT_DATE, 3, 'Tulip', 5.00),
	(CURRENT_DATE, 3, 'Tulip', 5.00),
	(CURRENT_DATE, 1, 'Ivy', 50.00);

/*
	Successfully run. Total query runtime: 36 msec.
	3 rows affected.
*/

DELETE FROM plants WHERE id = 1;

/*
	DELETE 1
	Query returned successfully in 19 msec.
*/

SELECT * FROM sell;

-- 	Usunięto rekord "rodzic" oraz rekord "dziecko"

DROP TABLE sell;
DROP TABLE plants;

-- ON DELETE SET NULL 

CREATE TABLE plants (
    id SERIAL PRIMARY KEY,
    name_lat VARCHAR(100),
    price NUMERIC(10,2)
);

CREATE TABLE sell (
    id SERIAL PRIMARY KEY,
    date DATE DEFAULT CURRENT_DATE,
    plant_id INTEGER REFERENCES plants(id) ON DELETE SET NULL,
    plant VARCHAR(100),
    unit_price NUMERIC(10,2) NOT NULL
);

INSERT INTO plants (name_lat, price) VALUES
    ('Hedera', 50.00),
    ('Aloe vera', 30.00),
    ('Tulipa', 5.00);

INSERT INTO sell (date, plant_id, plant, unit_price) VALUES
    (CURRENT_DATE, 3, 'Tulip', 5.00),
    (CURRENT_DATE, 3, 'Tulip', 5.00),
    (CURRENT_DATE, 1, 'Ivy', 50.00);

/*
	Successfully run. Total query runtime: 36 msec.
	3 rows affected.
*/

DELETE FROM plants WHERE price = 50.00;

/*
	DELETE 1
	Query returned successfully in 39 msec.
*/

SELECT * FROM sell;

-- Po usunięciu rekordu "rodzic", rokerdowi, który na niego wskazywał, została przypisana wartość NULL

-- ZADANIE 6 -- 

UPDATE zamowienia 
SET status = 'w realizacji'
WHERE status = 'nowe'
RETURNING id, data_zamowienia, status;

/*
	Successfully run. Total query runtime: 35 msec.
	214 rows affected.
*/ 

-- ZADANIE 7 -- 

/*
	Stan magazynowy nie ma nic wspołnego z historią zamówień i sprzedaży poza informacją o ilości produktów dla przyszłych sprzedaży. 
	Usuwanie historii zamówień na bazie stanu magazynowego jest nielogiczne i niebezpieczne
*/

DELETE FROM pozycje_zamowien AS pz
WHERE pz.produkt_id IN (
	SELECT id
	FROM produkty
	WHERE ilosc_magazyn < 5
);

/*
	DELETE 87
	Query returned successfully in 21 msec.
*/

-- ZADANIE 8 -- 

BEGIN;

INSERT INTO zamowienia VALUES
    (1055, 66, 14, CURRENT_DATE, 'anulowane')
RETURNING id;

INSERT INTO pozycje_zamowien VALUES
    (999999, 1055, 77, 4, 471.20);

COMMIT;

/*
	COMMIT
	Query returned successfully in 44 msec.
*/

BEGIN;

INSERT INTO zamowienia VALUES
    (1065, 66, 14, CURRENT_DATE, 'anulowane')
RETURNING id;

INSERT INTO pozycje_zamowien VALUES
    (1000001, 1065, 999999, 1, 10.00);

ROLLBACK;

/*
	ERROR:  insert or update on table "pozycje_zamowien" violates foreign key constraint "pozycje_zamowien_produkt_id_fkey"
	Key (produkt_id)=(999999) is not present in table "produkty". 

	SQL state: 23503
	Detail: Key (produkt_id)=(999999) is not present in table "produkty".
*/
