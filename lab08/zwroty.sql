-- CREATE TABLE & INSERT -- 

CREATE TABLE zwroty (
	id SERIAL PRIMARY KEY,
	zamowienie_id INTEGER NOT NULL REFERENCES zamowienia(id),
	data_zwrotu DATE NOT NULL DEFAULT CURRENT_DATE,
	powod TEXT NOT NULL,
	status VARCHAR (50) NOT NULL DEFAULT 'zgloszony', 
		CHECK (status IN ('zgloszony', 'w trakcie', 'zaakceptowany', 'odrzucony'))
);

INSERT INTO zwroty (zamowienie_id, data_zwrotu, powod, status) VALUES
	(1,  CURRENT_DATE - 5,  'Uszkodzone opakowanie',      'zaakceptowany'),
    (2,  CURRENT_DATE - 3,  'Nie taki rozmiar',           'w trakcie'),
    (3,  CURRENT_DATE - 2,  'Przyszedl inny model',       'zgloszony'),
    (4,  CURRENT_DATE - 10, 'Rozmyslilem sie',            'odrzucony'),
    (5,  CURRENT_DATE - 1,  'Nie dziala po uruchomieniu', 'zgloszony'),
    (6,  CURRENT_DATE - 7,  'Brak akcesorium',            'zaakceptowany'
);

CREATE TABLE zwracane_pozycje (
	zwrot_id INTEGER NOT NULL REFERENCES zwroty(id) ON DELETE CASCADE,
	zamowiona_pozycja_id INTEGER NOT NULL REFERENCES pozycje_zamowien(id),
	ilosc INTEGER NOT NULL CHECK (ilosc > 0),
	PRIMARY KEY (zwrot_id, zamowiona_pozycja_id)
	
);

INSERT INTO zwracane_pozycje (zwrot_id, zamowiona_pozycja_id, ilosc) VALUES 
    (1, 1, 1),
    (1, 2, 1),
    (2, 5, 1),
    (3, 9, 1),
    (4, 12, 1),
    (5, 15, 2),
    (6, 18, 1);

-- WALIDACJA FK -- 

INSERT INTO zwroty (zamowienie_id, powod)
VALUES (1001, 'Zamówienie nie istnieje');

/*
  ERROR:  insert or update on table "zwroty" violates foreign key constraint "zwroty_zamowienie_id_fkey"
  Key (zamowienie_id)=(1001) is not present in table "zamowienia". 

  SQL state: 23503
  Detail: Key (zamowienie_id)=(1001) is not present in table "zamowienia".
*/

-- JOIN -- 

SELECT zwroty.id, zwroty.data_zwrotu, produkty.nazwa, zwracane_pozycje.ilosc, zwroty.powod, zwroty.status
FROM zwracane_pozycje
JOIN zwroty ON zwroty.id = zwracane_pozycje.zwrot_id
JOIN pozycje_zamowien ON pozycje_zamowien.id = zwracane_pozycje.zamowiona_pozycja_id
JOIN produkty ON produkty.id = pozycje_zamowien.produkt_id;
