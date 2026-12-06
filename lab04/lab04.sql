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

SELECT klienci.id, klienci.imie, klienci.nazwisko, COUNT(zamowienia.id) AS liczba_zamowien
FROM klienci
LEFT JOIN zamowienia
ON klienci.id = zamowienia.klient_id
GROUP BY klienci.id
ORDER BY liczba_zamowien;

-- Zadanie 9 --

SELECT kategorie.nazwa, SUM(pozycje_zamowien.ilosc * pozycje_zamowien.cena_jednostkowa) AS laczna_wartosc_sprzedazy
FROM kategorie
LEFT JOIN produkty ON kategorie.id = produkty.kategoria_id
LEFT JOIN pozycje_zamowien ON produkty.id = pozycje_zamowien.produkt_id
GROUP BY kategorie.nazwa
ORDER BY laczna_wartosc_sprzedazy DESC 
LIMIT 5;

-- Zadanie 10 --

SELECT kategorie.nazwa, produkty.nazwa, produkty.cena
FROM kategorie
INNER JOIN produkty ON kategorie.id = produkty.kategoria_id
WHERE produkty.cena > (SELECT AVG(cena) FROM produkty WHERE produkty.kategoria_id = kategorie.id)
ORDER BY kategorie.nazwa;

-- Zadanie 11 --

SELECT klienci.id, klienci.imie, klienci.nazwisko, zamowienia.id
FROM klienci
LEFT JOIN zamowienia ON klienci.id = zamowienia.klient_id
WHERE zamowienia.id IS NULL

-- Zadanie 12--

SELECT kategorie.nazwa, SUM(pozycje_zamowien.ilosc) AS liczba_sprzedanych_sztuk
FROM kategorie 
LEFT JOIN produkty ON kategorie.id = produkty.kategoria_id
LEFT JOIN pozycje_zamowien ON produkty.id = pozycje_zamowien.produkt_id
GROUP BY kategorie.nazwa
ORDER BY kategorie.nazwa;

-- Zadanie 13 --

SELECT pracownicy.id, pracownicy.imie, pracownicy.nazwisko, COUNT(zamowienia.id) AS liczba_zamowien
FROM pracownicy
LEFT JOIN zamowienia ON pracownicy.id = zamowienia.pracownik_id
GROUP BY pracownicy.id
-- filtruje główne zapytanie (powyżej) wg poniższego warunku
HAVING COUNT(zamowienia.id) < (
	-- liczy średnią liczbę zamówień z kolumny/tabeli stworzonej przez podzapytanie
    SELECT AVG(liczba_zamowien)
    FROM (
	--  ilość zamoweń na pracownika
        SELECT COUNT(zamowienia.id) AS liczba_zamowien
        FROM pracownicy
		-- pracownik <-- zamówienie, które obsługuje pracownik
        LEFT JOIN zamowienia ON pracownicy.id = zamowienia.pracownik_id
        GROUP BY pracownicy.id
		-- alias after subquery needed
    ) podzapytanie
);

-- Zadanie 14 --

SELECT produkty.id, produkty.nazwa, COUNT(pozycje_zamowien.id) AS kupiono
FROM produkty
INNER JOIN pozycje_zamowien ON produkty.id = pozycje_zamowien.produkt_id
GROUP BY produkty.id
ORDER BY kupiono DESC
LIMIT 3;


