Rozszerzenie prezentuje zwroty.<br>
Do fragmentu schematu sklepu (`produkty`, `zamowienia`, `pozycje_zamowien`)<br>
zostały dodane dwie tabele: `zwroty` i `zwracane_pozycje`.<br>
`zwroty` łączą zgłoszenie zwrotu z zamówieniem (`zamowienia`, relacja 1:N),<br>
a `zwracane_pozycje` to tabela łącząca `zwroty` z `pozycje_zamowien` (relacja N:M).
