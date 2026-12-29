INSERT INTO species (name) VALUES 
	('dog'), 
	('cat'), 
	('rabbit'),
	('hedgehog'), 
	('turtle'), 
	('parrot');

INSERT INTO animals (species_id, intake_date, chip, name, status) VALUES 
	-- 10 dogs (all walkable)
  	(1, '2025-09-10', 900100001, 'Burek', 'ready for adoption'),
  	(1, '2025-09-14', 900100002, 'Reksio', 'ready for adoption'),
  	(1, '2025-09-20', 900100003, 'Azor', 'ready for adoption'),
  	(1, '2025-10-01', 900100004, 'Saba', 'ready for adoption'),
  	(1, '2025-10-04', 900100005, 'Kajtek', 'ready for adoption'),
  	(1, '2025-10-09', 900100006, 'Luna', 'ready for adoption'),
  	(1, '2025-10-15', NULL,      'Fafik', 'ready for adoption'),
  	(1, '2025-10-22', 900100008, 'Max', 'ready for adoption'),
  	(1, '2025-11-02', 900100009, 'Kora', 'ready for adoption'),
  	(1, '2025-11-08', 900100010, 'Rambo', 'ready for adoption'),
  	-- 5 cats (only 1 walkable: Mruczek)
  	(2, '2025-09-12', 900100011, 'Mruczek', 'ready for adoption'),
  	(2, '2025-09-18', 900100012, 'Filemon', 'not ready for adoption'),
  	(2, '2025-09-27', NULL,      'Pusia', 'not ready for adoption'),
  	(2, '2025-10-11', 900100014, 'Bonifacy', 'adopted'),
  	(2, '2025-10-19', 900100015, 'Tosia', 'not ready for adoption'),
  	-- 2 hedgehogs (unwalkable)
  	(4, '2025-10-02', NULL,      'Kolczatek', 'ready for adoption'),
  	(4, '2025-10-16', NULL,      'Jezyk', 'not ready for adoption'),
  	-- 2 parrots (unwalkable)
  	(6, '2025-10-08', NULL,      'Ara', 'ready for adoption'),
  	(6, '2025-10-24', NULL,      'Koko', 'ready for adoption'),
  	-- 1 turtle (unwalkable)
  	(5, '2025-09-30', NULL,      'Zolwik', 'ready for adoption');

INSERT INTO volonteers (name, surname, email, phone) VALUES 
	('Anna', 'Kowalska', 'anna.kowalska@shelter.local', '600100101'),
 	('Piotr', 'Nowak', 'piotr.nowak@shelter.local', '600100102'),
 	('Katarzyna', 'Wojcik', 'katarzyna.wojcik@shelter.local', '600100103'),
 	('Tomasz', 'Kaminski', 'tomasz.kaminski@shelter.local', '600100104'),
 	('Magdalena', 'Lewandowska', 'magdalena.lewandowska@shelter.local', '600100105'),
 	('Michal', 'Zielinski', 'michal.zielinski@shelter.local', '600100106'),
 	('Agnieszka', 'Szymanska', 'agnieszka.szymanska@shelter.local', '600100107'),
 	('Pawel', 'Wozniak', 'pawel.wozniak@shelter.local', '600100108'),
 	('Natalia', 'Dabrowska', 'natalia.dabrowska@shelter.local', '600100109'),
 	('Jakub', 'Kozlowski', 'jakub.kozlowski@shelter.local', '600100110'),
 	('Karolina', 'Jankowska', 'karolina.jankowska@shelter.local', '600100111'),
 	('Mateusz', 'Mazur', 'mateusz.mazur@shelter.local', '600100112'),
 	('Zofia', 'Krawczyk', 'zofia.krawczyk@shelter.local', '600100113'),
 	('Lukasz', 'Piotrowski', 'lukasz.piotrowski@shelter.local', '600100114'),
 	('Monika', 'Grabowska', 'monika.grabowska@shelter.local', '600100115'),
 	('Krzysztof', 'Nowakowski', 'krzysztof.nowakowski@shelter.local', '600100116'),
 	('Aleksandra', 'Pawlowska', 'aleksandra.pawlowska@shelter.local', '600100117'),
 	('Dawid', 'Michalski', 'dawid.michalski@shelter.local', '600100118'),
 	('Patrycja', 'Krzyzanowska', 'patrycja.krzyzanowska@shelter.local', '600100119'),
 	('Bartosz', 'Adamczyk', 'bartosz.adamczyk@shelter.local', '600100120');

INSERT INTO walks (animal_id, volonteer_id, walk_date, status) VALUES
	  (1,  1,  '2025-10-05', 'completed'),
  	(1,  2,  '2025-10-12', 'completed'),
  	(2,  3,  '2025-10-06', 'completed'),
  	(2,  3,  '2025-10-13', 'scheduled'),
  	(3,  4,  '2025-10-07', 'completed'),
  	(4,  5,  '2025-10-08', 'completed'),
  	(5,  6,  '2025-10-09', 'completed'),
  	(6,  7,  '2025-10-10', 'completed'),
  	(7,  8,  '2025-10-11', 'completed'),
  	(8,  9,  '2025-10-14', 'scheduled'),
  	(9,  10, '2025-10-15', 'completed'),
  	(10, 11, '2025-10-16', 'completed'),
  	(11, 12, '2025-10-17', 'completed'),
  	(11, 13, '2025-10-24', 'scheduled'),
  	(1,  14, '2025-10-19', 'scheduled'),
  	(3,  15, '2025-10-20', 'cancelled'),
  	(4,  16, '2025-10-21', 'completed'),
  	(6,  17, '2025-10-22', 'scheduled'),
  	(8,  18, '2025-10-23', 'completed'),
  	(10, 19, '2025-10-25', 'scheduled');
