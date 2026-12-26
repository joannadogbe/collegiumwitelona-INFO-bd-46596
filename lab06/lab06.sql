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

