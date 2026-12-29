# Temat: Schronisko

## Opis tematu
Aplikacja wspierająca zarządzanie schroniskiem dla zwierząt w ujęciu relacyjnym <br>
(schemat w 3NF w PostgreSQL). <br>
System pozwala porządkować informacje o gatunkach zwierząt, samych podopiecznych <br>
(w tym numerze czipa, dacie przyjęcia oraz statusie adopcyjnym), <br>
wolontariuszach oraz historii i planowaniu spacerów <br>
(relacja N:M pomiędzy zwierzętami a wolontariuszami poprzez tabelę łącznikową `walks`).

## Diagram ERD
![Diagram ERD](shelter.png)
