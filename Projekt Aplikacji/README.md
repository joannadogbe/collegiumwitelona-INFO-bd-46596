# Temat: Schronisko

## Opis tematu
Aplikacja wspierająca zarządzanie schroniskiem dla zwierząt. <br>
System pozwala porządkować informacje o gatunkach zwierząt, samych podopiecznych <br>
(w tym numerze czipa, dacie przyjęcia oraz statusie adopcyjnym), <br>
wolontariuszach oraz historii i planowaniu spacerów <br>
(relacja N:M pomiędzy zwierzętami a wolontariuszami poprzez tabelę łączącą `walks`).

## Diagram ERD
![Diagram ERD](shelter.png)

## Uruchomienie bazy danych:
1. Uruchomić środowisko poprzez komendę `docker compose up -d`.<br>
2. Sprawdzić, czy oba kontenery działają: `docker compose ps`.<br>
3. Otworzyć w przeglądarce `http://localhost:8080/`, zalogować się (`student@example.com` / `student`) i połączyć z bazą `cwiczenia` (prawy przycisk myszy -> **Query Tool**)<br>
4. Skopiować z repozytorium i uruchomić po kolei w **pgAdmin** `schema.sql` i `seed.sql`<br>
(`Schemas` -> `public` -> `Tables` tam powinny znajdować się `species`, `animals`, `volonteers` i `walks`).<br>
5. Sprawdzić komendą `SELECT`, czy wszystkie tabele zawierają odpowiednie dane.
