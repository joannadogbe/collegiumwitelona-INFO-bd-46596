-- 3 tabele: klienci, produkty, sprzedaż --

CREATE TABLE klienci3nf (
    id SERIAL PRIMARY KEY,
    imie VARCHAR(50),
    nazwisko VARCHAR(100),
    email VARCHAR(150) UNIQUE NOT NULL,
    miasto VARCHAR(150) NOT NULL
);

INSERT INTO klienci3nf (imie, nazwisko, email, miasto)
SELECT DISTINCT
    klient_imie,
    klient_nazwisko,
    klient_email,
    klient_miasto
FROM sprzedaz_flat;


CREATE TABLE produkty3nf (
    id SERIAL PRIMARY KEY,
    nazwa VARCHAR(150) NOT NULL,
    kategoria VARCHAR(100) NOT NULL,
    cena NUMERIC(10,2) NOT NULL
);

INSERT INTO produkty3nf (nazwa, kategoria, cena)
SELECT DISTINCT
    produkt_nazwa,
    produkt_kategoria,
    produkt_cena
FROM sprzedaz_flat;


CREATE TABLE sprzedaz3nf (
    id SERIAL PRIMARY KEY,
    klient_id INTEGER NOT NULL REFERENCES klienci3nf(id),
    produkt_id INTEGER NOT NULL REFERENCES produkty3nf(id),
    data_sprzedazy DATE NOT NULL,
    ilosc INTEGER NOT NULL
)

INSERT INTO sprzedaz3nf (klient_id, produkt_id, data_sprzedazy, ilosc)
SELECT 
	klienci3nf.id,
    produkty3nf.id,
    sprzedaz_flat.data_sprzedazy,
    sprzedaz_flat.ilosc
FROM sprzedaz_flat
JOIN klienci3nf
ON klienci3nf.email = sprzedaz_flat.klient_email
JOIN produkty3nf 
ON produkty3nf.nazwa = sprzedaz_flat.produkt_nazwa
AND produkty3nf.kategoria = sprzedaz_flat.produkt_kategoria
AND produkty3nf.cena = sprzedaz_flat.produkt_cena;
