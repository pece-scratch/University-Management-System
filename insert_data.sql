INSERT INTO professors VALUES
(1, 'Mario', 'Rossi', 'm.rossi@uni.it'),
(2, 'Laura', 'Bianchi', 'l.bianchi@uni.it'),
(3, 'Paolo', 'Verdi', 'p.verdi@uni.it'),
(4, 'Giulia', 'Neri', 'g.neri@uni.it');

INSERT INTO students VALUES
(1001, 'Federico', 'Scardina', '2000-05-15', 'f.scardina@studenti.it'),
(1002, 'Anna', 'Russo', '2001-02-10', 'a.russo@studenti.it'),
(1003, 'Marco', 'Ferrari', '2000-11-20', 'm.ferrari@studenti.it'),
(1004, 'Sara', 'Conti', '2001-07-08', 's.conti@studenti.it'),
(1005, 'Luca', 'Moretti', '1999-09-12', 'l.moretti@studenti.it'),
(1006, 'Chiara', 'Greco', '2000-03-30', 'c.greco@studenti.it'),
(1007, 'Davide', 'Romano', '2001-12-01', 'd.romano@studenti.it'),
(1008, 'Elena', 'Galli', '2000-06-18', 'e.galli@studenti.it'),
(1009, 'Matteo', 'Costa', '1999-08-22', 'm.costa@studenti.it'),
(1010, 'Alessia', 'Marini', '2001-01-14', 'a.marini@studenti.it');

INSERT INTO courses VALUES
(101, 'Database', 9, 1),
(102, 'Algebra', 6, 2),
(103, 'Programming', 12, 3),
(104, 'Statistics', 6, 4),
(105, 'Networks', 9, 1);

INSERT INTO enrollments VALUES
(1001, 101, '2024-09-15', 30, 28),
(1001, 103, '2024-09-15', 28, 25),
(1002, 101, '2024-09-15', 24, 20),
(1002, 102, '2024-09-15', 27, 24),
(1003, 103, '2024-09-15', 30, 30),
(1003, 104, '2024-09-15', 29, 27),
(1004, 101, '2024-09-15', 22, 18),
(1004, 105, '2024-09-15', 25, 21),
(1005, 102, '2024-09-15', 30, 29),
(1005, 104, '2024-09-15', 28, 26),
(1006, 103, '2024-09-15', 26, 23),
(1006, 105, '2024-09-15', 27, 24),
(1007, 101, '2024-09-15', 21, 16),
(1007, 104, '2024-09-15', 24, 19),
(1008, 102, '2024-09-15', 29, 28),
(1008, 103, '2024-09-15', 30, 30),
(1009, 105, '2024-09-15', 23, 20),
(1009, 101, '2024-09-15', 26, 24),
(1010, 102, '2024-09-15', 28, 25),
(1010, 104, '2024-09-15', 27, 23);