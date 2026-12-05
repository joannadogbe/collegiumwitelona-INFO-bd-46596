-- Zadanie 1 --

SELECT nazwa, cena 
FROM produkty
WHERE cena > 200
ORDER BY cena DESC;

-- Zadanie 2 -- 

SELECT imie, nazwisko, miasto
FROM klienci
WHERE miasto IN ('Wroclaw', 'Poznan');

-- Zadanie 3 -- 

SELECT nazwa, cena 
FROM produkty
ORDER BY cena
LIMIT 10;

-- Zadanie 4 --

SELECT *
FROM zamowienia
WHERE status = 'anulowane'
ORDER BY data_zamowienia DESC;

-- zADANIE 5 -- 

