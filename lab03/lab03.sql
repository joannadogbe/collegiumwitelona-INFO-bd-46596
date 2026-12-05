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

SELECT *
FROM produkty
WHERE nazwa LIKE 'P%';

-- Zadanie 6 -- 

SELECT *
FROM produkty 
WHERE ilosc_magazyn < 5;

-- Zadanie 7 -- 

SELECT *
FROM klienci 
WHERE data_rejestracji > CURRENT_DATE - INTERVAL '500 days';

-- Zadanie 8 -- 

SELECT *
FROM produkty
ORDER BY cena ASC
LIMIT 5;

SELECT *
FROM produkty
ORDER BY cena DESC
LIMIT 5;

-- Zadanie 9 --

SELECT *
FROM produkty
WHERE data_dodania >= CURRENT_DATE - INTERVAL '30 days'
ORDER BY data_dodania;

-- Zadanie 10 -- 



-- Zadanie 11 -- 



-- Zadanie 12 -- 



-- Zadanie 13 -- 



-- Zadanie 14 -- 



-- Zadanie 15 -- 



-- Zadanie 16 -- 
