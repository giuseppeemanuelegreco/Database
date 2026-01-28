00_scheme_clinica_greco
CREATE TABLE medici (
id INT NOT NULL AUTO_INCREMENT,
nome VARCHAR(50) NOT NULL,
cognome VARCHAR(50) NOT NULL,
data_nascita DATE,
specializzazione VARCHAR(50) NOT NULL,
PRIMARY KEY (id)
);

CREATE TABLE pazienti (
id INT NOT NULL AUTO_INCREMENT,
nome VARCHAR(50) NOT NULL,
cognome VARCHAR(50) NOT NULL,
data_nascita DATE NOT NULL,
peso DECIMAL(4,1),
PRIMARY KEY (id)
);

ALTER TABLE pazienti
ADD sesso ENUM('M','F') AFTER cognome;

CREATE TABLE visite (
id INT NOT NULL AUTO_INCREMENT,
id_medici INT NOT NULL,
id_pazienti INT NOT NULL,
data_visita DATE NOT NULL,
PRIMARY KEY (id),
FOREIGN KEY (id_medici) REFERENCES medici(id),
FOREIGN KEY (id_pazienti) REFERENCES pazienti(id)
);

ALTER TABLE visite
MODIFY COLUMN id_medici INT NOT NULL AFTER id_pazienti;