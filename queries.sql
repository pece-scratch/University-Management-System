-- Query 1
-- Mostra tutti gli studenti con i corsi a cui sono iscritti

SELECT students.matricola, students.first_name, students.last_name, courses.course_name
FROM students
INNER JOIN enrollments ON students.matricola = enrollments.matricola
INNER JOIN courses ON courses.course_id = enrollments.course_id;


-- Query 2
-- Conta quanti corsi frequenta ogni studente

SELECT students.first_name, students.last_name,
    COUNT(enrollments.course_id) AS Corsi_frequentati
FROM students
INNER JOIN enrollments ON students.matricola = enrollments.matricola
GROUP BY students.matricola, students.first_name, students.last_name;


-- Query 3
-- Calcola la media voti di ogni studente

SELECT students.first_name, students.last_name,
    AVG(enrollments.final_grade) AS Voto_Medio
FROM students
INNER JOIN enrollments ON students.matricola = enrollments.matricola
GROUP BY students.matricola, students.first_name, students.last_name;


-- Query 4
-- Trova il corso con la media voti più alta

SELECT courses.course_name,
    AVG(enrollments.final_grade) AS Voto_Medio
FROM courses
INNER JOIN enrollments ON courses.course_id = enrollments.course_id
GROUP BY courses.course_id, courses.course_name
ORDER BY Voto_Medio DESC
LIMIT 1;


-- Query 5
-- Mostra gli studenti con media voti almeno pari a 27

SELECT students.first_name, students.last_name,
    AVG(enrollments.final_grade) AS Voto_Medio
FROM students
INNER JOIN enrollments ON students.matricola = enrollments.matricola
GROUP BY students.matricola, students.first_name, students.last_name
HAVING Voto_Medio >= 27;


-- Query 6
-- Trova il professore con la media voti più alta nei propri corsi

SELECT professors.first_name, professors.last_name,
    AVG(enrollments.final_grade) AS Voto_Medio
FROM professors
INNER JOIN courses ON courses.professor_id = professors.professor_id
INNER JOIN enrollments ON courses.course_id = enrollments.course_id
GROUP BY professors.professor_id, professors.first_name, professors.last_name
ORDER BY Voto_Medio DESC
LIMIT 1;


-- Query 7
-- Mostra i corsi con meno di 5 studenti iscritti

SELECT courses.course_name,
    COUNT(enrollments.matricola) AS Studenti_Frequentanti
FROM courses
INNER JOIN enrollments ON courses.course_id = enrollments.course_id
GROUP BY courses.course_id, courses.course_name
HAVING Studenti_Frequentanti < 5;


-- Query 8
-- Mostra tutti i corsi, inclusi quelli senza studenti iscritti

SELECT courses.course_name,
    COUNT(enrollments.matricola) AS Studenti_Frequentanti
FROM courses
LEFT JOIN enrollments ON courses.course_id = enrollments.course_id
GROUP BY courses.course_id, courses.course_name;


-- Query 9
-- Trova lo studente con la media voti più alta

SELECT students.first_name, students.last_name,
    AVG(enrollments.final_grade) AS Voto_Medio
FROM students
INNER JOIN enrollments ON students.matricola = enrollments.matricola
GROUP BY students.matricola, students.first_name, students.last_name
ORDER BY Voto_Medio DESC
LIMIT 1;


-- Query 10
-- Trova gli studenti con media voti superiore a 27 e almeno 25 presenze medie

SELECT students.first_name, students.last_name,
    AVG(enrollments.final_grade) AS Voto_Medio,
    AVG(enrollments.attendance_count) AS Presenze_Medie
FROM students
INNER JOIN enrollments ON students.matricola = enrollments.matricola
GROUP BY students.matricola, students.first_name, students.last_name
HAVING Voto_Medio > 27 AND Presenze_Medie >= 25;


-- Query 11
-- Mostra gli studenti che hanno preso almeno un voto sopra la propria media personale

SELECT students.first_name, students.last_name,
    tabella_medie.Voto_Medio,
    enrollments.final_grade AS voto_sopra_media
FROM students
INNER JOIN enrollments ON students.matricola = enrollments.matricola
INNER JOIN (
    SELECT matricola,
        AVG(final_grade) AS Voto_Medio
    FROM enrollments
    GROUP BY matricola
) AS tabella_medie ON students.matricola = tabella_medie.matricola
WHERE enrollments.final_grade > tabella_medie.Voto_Medio;


-- Query 12
-- Trova il corso con il maggior numero di studenti iscritti

SELECT courses.course_name,
    COUNT(enrollments.matricola) AS Studenti_Frequentanti
FROM courses
LEFT JOIN enrollments ON courses.course_id = enrollments.course_id
GROUP BY courses.course_id, courses.course_name
ORDER BY Studenti_Frequentanti DESC
LIMIT 1;


-- Query 13
-- Mostra per ogni professore quanti studenti unici segue nei suoi corsi

SELECT professors.professor_id, professors.first_name, professors.last_name,
    COUNT(DISTINCT enrollments.matricola) AS Studenti_Unici
FROM professors
INNER JOIN courses ON courses.professor_id = professors.professor_id
INNER JOIN enrollments ON courses.course_id = enrollments.course_id
GROUP BY professors.professor_id, professors.first_name, professors.last_name;


-- Query 14
-- Trova gli studenti con media voti superiore alla media generale dell'università

SELECT students.first_name, students.last_name,
    tabella_medie.Voto_Medio_per_studente,
    istituto.Media_istituto
FROM students
INNER JOIN (
    SELECT matricola,
        AVG(final_grade) AS Voto_Medio_per_studente
    FROM enrollments
    GROUP BY matricola
) AS tabella_medie ON students.matricola = tabella_medie.matricola
INNER JOIN (
    SELECT AVG(final_grade) AS Media_istituto
    FROM enrollments
) AS istituto ON 1 = 1
WHERE tabella_medie.Voto_Medio_per_studente > istituto.Media_istituto;