-- Zadanie 1 --

SELECT zamowienia.id, zamowienia.data_zamowienia, zamowienia.status, klienci.imie, klienci.nazwisko
FROM zamowienia
INNER JOIN klienci
ON zamowienia.klient_id = klienci.id;

-- Zadanie 2 --

SELECT kategorie.nazwa, ROUND(AVG(cena), 2) AS srednia_cena
FROM kategorie
LEFT JOIN produkty
ON kategorie.id = produkty.kategoria_id
GROUP BY kategorie.id;

-- Zadanie 3 --

SELECT klienci.id, klienci.imie, klienci.nazwisko, SUM(pozycje_zamowien.ilosc * pozycje_zamowien.cena_jednostkowa) AS suma_wydanej_kwoty
FROM klienci
LEFT JOIN zamowienia ON klienci.id = zamowienia.klient_id
LEFT JOIN pozycje_zamowien ON zamowienia.id = pozycje_zamowien.zamowienie_id
GROUP BY klienci.id
ORDER BY suma_wydanej_kwoty DESC NULLS LAST
LIMIT 5;

-- Zadanie 4 --

SELECT kategorie.id, kategorie.nazwa, COUNT(produkty.id) AS liczba_produktow
FROM kategorie
INNER JOIN produkty
ON kategorie.id = produkty.kategoria_id
GROUP BY kategorie.id
HAVING COUNT(produkty.id) > 5
ORDER BY liczba_produktow;

-- Zadanie 5 --
-- brak produktów, które nigdy nie były zamówione

SELECT produkty.id, produkty.nazwa 
FROM produkty
LEFT JOIN pozycje_zamowien ON produkty.id = pozycje_zamowien.produkt_id
WHERE pozycje_zamowien.zamowienie_id IS NULL;

-- Zadanie 6 --

SELECT status, COUNT(zamowienia.id) AS liczba_zamowien
FROM zamowienia
GROUP BY status;

-- Zadanie 7 --

SELECT pracownicy.id, pracownicy.imie, pracownicy.nazwisko, COUNT(zamowienia.id) AS calkowita_liczba_obsluzonych_zamowien
FROM zamowienia
INNER JOIN pracownicy
ON zamowienia.pracownik_id = pracownicy.id
GROUP BY pracownicy.id
ORDER BY COUNT(zamowienia.id) DESC
LIMIT 1;

-- Zadanie 8 --
-- Zadanie 9 --
-- Zadanie 10 --
-- Zadanie 11 --
-- Zadanie 12--
-- Zadanie 13 --
-- Zadanie 14 --
