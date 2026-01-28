02_quieries_clinica_greco

# 1. Mostrare tutto il contenuto della tabella medici.
SELECT * FROM medici;
+----+-----------+---------+--------------+--------------------+
| id | nome      | cognome | data_nascita | specializzazione   |
+----+-----------+---------+--------------+--------------------+
|  1 | Mario     | Rossi   | 1975-03-12   | Cardiologia        |
|  2 | Laura     | Bianchi | 1980-07-25   | Pediatria          |
|  3 | Giuseppe  | Verdi   | 1968-11-09   | Ortopedia          |
|  4 | Anna      | Neri    | 1985-02-18   | Neurologia         |
|  5 | Paolo     | Galli   | 1972-06-30   | Medicina Interna   |
|  6 | Francesca | Conti   | 1990-09-04   | Dermatologia       |
|  7 | Luca      | Moretti | 1978-01-11   | Chirurgia Generale |
+----+-----------+---------+--------------+--------------------+
7 rows in set (0.022 sec)

# Mostrare solo il contenuto di alcune colonne della tabella.
SELECT cognome,
specializzazione
FROM medici;
+---------+--------------------+
| cognome | specializzazione   |
+---------+--------------------+
| Rossi   | Cardiologia        |
| Bianchi | Pediatria          |
| Verdi   | Ortopedia          |
| Neri    | Neurologia         |
| Galli   | Medicina Interna   |
| Conti   | Dermatologia       |
| Moretti | Chirurgia Generale |
+---------+--------------------+
7 rows in set (0.011 sec)

# 2. FILTRARE (LOGICA SEMPLICE)
# Trova i pazienti di sesso maschile.
SELECT *
FROM pazienti
WHERE sesso ='M';
+----+------------+----------+-------+--------------+------+
| id | nome       | cognome  | sesso | data_nascita | peso |
+----+------------+----------+-------+--------------+------+
|  1 | Luca       | Ferrari  | M     | 1990-04-15   | 75.5 |
|  3 | Marco      | Esposito | M     | 1978-12-03   | 82.3 |
|  5 | Paolo      | Rinaldi  | M     | 1965-01-28   | 90.1 |
|  7 | Davide     | Conti    | M     | 1988-11-09   | 78.9 |
|  9 | Alessandro | Greco    | M     | 1975-02-14   | 85.0 |
| 11 | Stefano    | Barbieri | M     | 1982-06-19   | 88.4 |
| 13 | Matteo     | Galli    | M     | 2004-12-21   | 70.2 |
| 15 | Roberto    | Fontana  | M     | 1969-09-05   | 92.7 |
+----+------------+----------+-------+--------------+------+
8 rows in set (0.024 sec)

3. OPERATORI BOOLEANI

# ==> AND
# Trova pazienti donne e con peso > 60
SELECT * 
FROM pazienti
WHERE sesso = 'F' AND peso > 60;
+----+-----------+---------+-------+--------------+------+
| id | nome      | cognome | sesso | data_nascita | peso |
+----+-----------+---------+-------+--------------+------+
|  2 | Anna      | Romano  | F     | 1985-09-22   | 62.0 |
| 10 | Francesca | Marini  | F     | 1997-10-30   | 60.8 |
| 14 | Valentina | Ricci   | F     | 1986-07-11   | 64.5 |
+----+-----------+---------+-------+--------------+------+

# ==> OR
# Trova i pazienti che hanno sesso maschile o età minore a 35 anni
SELECT *,
TIMESTAMPDIFF(YEAR, data_nascita, CURDATE()) AS eta
FROM pazienti
WHERE peso > 60 OR TIMESTAMPDIFF(YEAR, data_nascita, CURDATE()) < 35;
+----+------------+----------+-------+--------------+------+------+
| id | nome       | cognome  | sesso | data_nascita | peso | eta  |
+----+------------+----------+-------+--------------+------+------+
|  1 | Luca       | Ferrari  | M     | 1990-04-15   | 75.5 |   35 |
|  2 | Anna       | Romano   | F     | 1985-09-22   | 62.0 |   40 |
|  3 | Marco      | Esposito | M     | 1978-12-03   | 82.3 |   47 |
|  4 | Giulia     | Colombo  | F     | 2000-06-10   | 58.7 |   25 |
|  5 | Paolo      | Rinaldi  | M     | 1965-01-28   | 90.1 |   61 |
|  6 | Sara       | De Luca  | F     | 1993-08-17   | 55.4 |   32 |
|  7 | Davide     | Conti    | M     | 1988-11-09   | 78.9 |   37 |
|  8 | Chiara     | Mancini  | F     | 2002-05-01   | 52.6 |   23 |
|  9 | Alessandro | Greco    | M     | 1975-02-14   | 85.0 |   50 |
| 10 | Francesca  | Marini   | F     | 1997-10-30   | 60.8 |   28 |
| 11 | Stefano    | Barbieri | M     | 1982-06-19   | 88.4 |   43 |
| 12 | Elena      | Moretti  | F     | 1991-03-07   | 57.9 |   34 |
| 13 | Matteo     | Galli    | M     | 2004-12-21   | 70.2 |   21 |
| 14 | Valentina  | Ricci    | F     | 1986-07-11   | 64.5 |   39 |
| 15 | Roberto    | Fontana  | M     | 1969-09-05   | 92.7 |   56 |
+----+------------+----------+-------+--------------+------+------+

# ==> NOT
# Trova i pazienti che non pesano meno di 70
SELECT *
FROM pazienti
WHERE NOT peso < 70;
+----+------------+----------+-------+--------------+------+
| id | nome       | cognome  | sesso | data_nascita | peso |
+----+------------+----------+-------+--------------+------+
|  1 | Luca       | Ferrari  | M     | 1990-04-15   | 75.5 |
|  3 | Marco      | Esposito | M     | 1978-12-03   | 82.3 |
|  5 | Paolo      | Rinaldi  | M     | 1965-01-28   | 90.1 |
|  7 | Davide     | Conti    | M     | 1988-11-09   | 78.9 |
|  9 | Alessandro | Greco    | M     | 1975-02-14   | 85.0 |
| 11 | Stefano    | Barbieri | M     | 1982-06-19   | 88.4 |
| 13 | Matteo     | Galli    | M     | 2004-12-21   | 70.2 |
| 15 | Roberto    | Fontana  | M     | 1969-09-05   | 92.7 |
+----+------------+----------+-------+--------------+------+

4. Filtri avanzati
Trova i pazienti con peso compreso tra 60.2 e 77.7
SELECT *
FROM pazienti
WHERE peso BETWEEN 60.2 AND 77.7;
+----+-----------+---------+-------+--------------+------+
| id | nome      | cognome | sesso | data_nascita | peso |
+----+-----------+---------+-------+--------------+------+
|  1 | Luca      | Ferrari | M     | 1990-04-15   | 75.5 |
|  2 | Anna      | Romano  | F     | 1985-09-22   | 62.0 |
| 10 | Francesca | Marini  | F     | 1997-10-30   | 60.8 |
| 13 | Matteo    | Galli   | M     | 2004-12-21   | 70.2 |
| 14 | Valentina | Ricci   | F     | 1986-07-11   | 64.5 |
+----+-----------+---------+-------+--------------+------+

Trova i medici che sono specializzati sia in Cardiologia che in 
Neurologia
SELECT * 
FROM medici
WHERE specializzazione IN ('Cardiologia', 'Neurologia');
+----+-------+---------+--------------+------------------+
| id | nome  | cognome | data_nascita | specializzazione |
+----+-------+---------+--------------+------------------+
|  1 | Mario | Rossi   | 1975-03-12   | Cardiologia      |
|  4 | Anna  | Neri    | 1985-02-18   | Neurologia       |
+----+-------+---------+--------------+------------------+

5. LIKE - Match di un pattern

Trova i pazienti i cui cognomi iniziano con la lettera R
SELECT *
FROM pazienti
WHERE cognome LIKE 'R%';
+----+-----------+---------+-------+--------------+------+
| id | nome      | cognome | sesso | data_nascita | peso |
+----+-----------+---------+-------+--------------+------+
|  2 | Anna      | Romano  | F     | 1985-09-22   | 62.0 |
|  5 | Paolo     | Rinaldi | M     | 1965-01-28   | 90.1 |
| 14 | Valentina | Ricci   | F     | 1986-07-11   | 64.5 |
+----+-----------+---------+-------+--------------+------+

Trova i pazienti i cui cognomi finiscono con la lettera i
SELECT *
FROM pazienti
WHERE cognome LIKE '%i';
+----+-----------+----------+-------+--------------+------+
| id | nome      | cognome  | sesso | data_nascita | peso |
+----+-----------+----------+-------+--------------+------+
|  1 | Luca      | Ferrari  | M     | 1990-04-15   | 75.5 |
|  5 | Paolo     | Rinaldi  | M     | 1965-01-28   | 90.1 |
|  7 | Davide    | Conti    | M     | 1988-11-09   | 78.9 |
|  8 | Chiara    | Mancini  | F     | 2002-05-01   | 52.6 |
| 10 | Francesca | Marini   | F     | 1997-10-30   | 60.8 |
| 11 | Stefano   | Barbieri | M     | 1982-06-19   | 88.4 |
| 12 | Elena     | Moretti  | F     | 1991-03-07   | 57.9 |
| 13 | Matteo    | Galli    | M     | 2004-12-21   | 70.2 |
| 14 | Valentina | Ricci    | F     | 1986-07-11   | 64.5 |
+----+-----------+----------+-------+--------------+------+

Trova i pazienti i cui cognomi hanno lunghezza di 5 lettere
SELECT *
FROM pazienti
WHERE cognome LIKE '_____';
+----+------------+---------+-------+--------------+------+
| id | nome       | cognome | sesso | data_nascita | peso |
+----+------------+---------+-------+--------------+------+
|  7 | Davide     | Conti   | M     | 1988-11-09   | 78.9 |
|  9 | Alessandro | Greco   | M     | 1975-02-14   | 85.0 |
| 13 | Matteo     | Galli   | M     | 2004-12-21   | 70.2 |
| 14 | Valentina  | Ricci   | F     | 1986-07-11   | 64.5 |
+----+------------+---------+-------+--------------+------+

Trova i pazienti i cui cognomi iniziano per R e hanno 5 lettere
SELECT *
FROM pazienti
WHERE cognome LIKE 'R____';
+----+-----------+---------+-------+--------------+------+
| id | nome      | cognome | sesso | data_nascita | peso |
+----+-----------+---------+-------+--------------+------+
| 14 | Valentina | Ricci   | F     | 1986-07-11   | 64.5 |
+----+-----------+---------+-------+--------------+------+

Trova i pazienti i cui cognomi hanno la lettera a come seconda lettera
SELECT *
FROM pazienti
WHERE cognome LIKE '_a%';
+----+-----------+----------+-------+--------------+------+
| id | nome      | cognome  | sesso | data_nascita | peso |
+----+-----------+----------+-------+--------------+------+
|  8 | Chiara    | Mancini  | F     | 2002-05-01   | 52.6 |
| 10 | Francesca | Marini   | F     | 1997-10-30   | 60.8 |
| 11 | Stefano   | Barbieri | M     | 1982-06-19   | 88.4 |
| 13 | Matteo    | Galli    | M     | 2004-12-21   | 70.2 |
+----+-----------+----------+-------+--------------+------+

Trova i pazienti i cui cognomi NON iniziano con R
SELECT *
FROM pazienti
WHERE cognome NOT LIKE 'R%';
+----+------------+----------+-------+--------------+------+
| id | nome       | cognome  | sesso | data_nascita | peso |
+----+------------+----------+-------+--------------+------+
|  1 | Luca       | Ferrari  | M     | 1990-04-15   | 75.5 |
|  3 | Marco      | Esposito | M     | 1978-12-03   | 82.3 |
|  4 | Giulia     | Colombo  | F     | 2000-06-10   | 58.7 |
|  6 | Sara       | De Luca  | F     | 1993-08-17   | 55.4 |
|  7 | Davide     | Conti    | M     | 1988-11-09   | 78.9 |
|  8 | Chiara     | Mancini  | F     | 2002-05-01   | 52.6 |
|  9 | Alessandro | Greco    | M     | 1975-02-14   | 85.0 |
| 10 | Francesca  | Marini   | F     | 1997-10-30   | 60.8 |
| 11 | Stefano    | Barbieri | M     | 1982-06-19   | 88.4 |
| 12 | Elena      | Moretti  | F     | 1991-03-07   | 57.9 |
| 13 | Matteo     | Galli    | M     | 2004-12-21   | 70.2 |
| 15 | Roberto    | Fontana  | M     | 1969-09-05   | 92.7 |
+----+------------+----------+-------+--------------+------+

6. ORDER BY 
Visualizza i pazienti in base ai cognomi in ordine alfabetico CRESCENTE
SELECT *
FROM pazienti
ORDER BY cognome ASC; 
+----+------------+----------+-------+--------------+------+
| id | nome       | cognome  | sesso | data_nascita | peso |
+----+------------+----------+-------+--------------+------+
| 11 | Stefano    | Barbieri | M     | 1982-06-19   | 88.4 |
|  4 | Giulia     | Colombo  | F     | 2000-06-10   | 58.7 |
|  7 | Davide     | Conti    | M     | 1988-11-09   | 78.9 |
|  6 | Sara       | De Luca  | F     | 1993-08-17   | 55.4 |
|  3 | Marco      | Esposito | M     | 1978-12-03   | 82.3 |
|  1 | Luca       | Ferrari  | M     | 1990-04-15   | 75.5 |
| 15 | Roberto    | Fontana  | M     | 1969-09-05   | 92.7 |
| 13 | Matteo     | Galli    | M     | 2004-12-21   | 70.2 |
|  9 | Alessandro | Greco    | M     | 1975-02-14   | 85.0 |
|  8 | Chiara     | Mancini  | F     | 2002-05-01   | 52.6 |
| 10 | Francesca  | Marini   | F     | 1997-10-30   | 60.8 |
| 12 | Elena      | Moretti  | F     | 1991-03-07   | 57.9 |
| 14 | Valentina  | Ricci    | F     | 1986-07-11   | 64.5 |
|  5 | Paolo      | Rinaldi  | M     | 1965-01-28   | 90.1 |
|  2 | Anna       | Romano   | F     | 1985-09-22   | 62.0 |
+----+------------+----------+-------+--------------+------+

Visualizza i pazienti in base al'età in ordine DECRESCENTE
SELECT *,
TIMESTAMPDIFF(YEAR, data_nascita, CURDATE()) AS eta
FROM pazienti
ORDER BY TIMESTAMPDIFF(YEAR, data_nascita, CURDATE()) DESC;
+----+------------+----------+-------+--------------+------+------+
| id | nome       | cognome  | sesso | data_nascita | peso | eta  |
+----+------------+----------+-------+--------------+------+------+
|  5 | Paolo      | Rinaldi  | M     | 1965-01-28   | 90.1 |   61 |
| 15 | Roberto    | Fontana  | M     | 1969-09-05   | 92.7 |   56 |
|  9 | Alessandro | Greco    | M     | 1975-02-14   | 85.0 |   50 |
|  3 | Marco      | Esposito | M     | 1978-12-03   | 82.3 |   47 |
| 11 | Stefano    | Barbieri | M     | 1982-06-19   | 88.4 |   43 |
|  2 | Anna       | Romano   | F     | 1985-09-22   | 62.0 |   40 |
| 14 | Valentina  | Ricci    | F     | 1986-07-11   | 64.5 |   39 |
|  7 | Davide     | Conti    | M     | 1988-11-09   | 78.9 |   37 |
|  1 | Luca       | Ferrari  | M     | 1990-04-15   | 75.5 |   35 |
| 12 | Elena      | Moretti  | F     | 1991-03-07   | 57.9 |   34 |
|  6 | Sara       | De Luca  | F     | 1993-08-17   | 55.4 |   32 |
| 10 | Francesca  | Marini   | F     | 1997-10-30   | 60.8 |   28 |
|  4 | Giulia     | Colombo  | F     | 2000-06-10   | 58.7 |   25 |
|  8 | Chiara     | Mancini  | F     | 2002-05-01   | 52.6 |   23 |
| 13 | Matteo     | Galli    | M     | 2004-12-21   | 70.2 |   21 |
+----+------------+----------+-------+--------------+------+------+

7. Funzione di Aggregazione (AVG, SUM, COUNT, MIN, MAX)

Conta il n° totale di pazienti
SELECT COUNT(*) AS n_totale_pazienti
FROM pazienti;
+-------------------+
| n_totale_pazienti |
+-------------------+
|                15 |
+-------------------+

Calcola il numero di pazienti di sesso maschile
SELECT sesso,
COUNT(*)
FROM pazienti
GROUP BY sesso;
+-------+----------+
| sesso | COUNT(*) |
+-------+----------+
| M     |        8 |
| F     |        7 |
+-------+----------+

Calcola la media del peso di tutti i pazienti
SELECT AVG(peso) AS media_peso_tutti
FROM pazienti;
+------------------+
| media_peso_tutti |
+------------------+
|         71.66667 |
+------------------+

Calcola la media dei pesi per ciascun genere (attributo = sesso)
SELECT sesso, AVG(peso) AS media_peso_genere
FROM pazienti
GROUP BY sesso;
+-------+-------------------+
| sesso | media_peso_genere |
+-------+-------------------+
| M     |          82.88750 |
| F     |          58.84286 |
+-------+-------------------+

Mostra il sesso dei pazienti e la loro media dei pesi solo se inferiore a 75

SELECT sesso,
AVG(peso) AS media_peso_genere
FROM pazienti
GROUP BY sesso
HAVING AVG(peso) < 75;
+-------+-------------------+
| sesso | media_peso_genere |
+-------+-------------------+
| F     |          58.84286 |
+-------+-------------------+

















