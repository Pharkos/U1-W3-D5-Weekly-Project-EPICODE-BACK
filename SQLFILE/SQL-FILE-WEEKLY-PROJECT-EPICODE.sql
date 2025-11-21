


CREATE DATABASE PoliziaMunicipaleDB;

USE PoliziaMunicipaleDB;

CREATE TABLE TipoViolazione (


	IdViolazione INT IDENTITY (1,1) PRIMARY KEY ,
	Descrizione NVARCHAR(max)  NOT NULL,

);


CREATE TABLE Anagrafica (
    
	IdAnagrafica INT IDENTITY (1,1) PRIMARY KEY ,
	Nome NVARCHAR (50) NOT NULL , 
	Cognome NVARCHAR (100) NOT NULL , 
	Indirizzo NVARCHAR (50) NOT NULL , 
	Citta NVARCHAR (20) NOT NULL , 
	CAP DECIMAL (5,0) NOT NULL ,
	CF NVARCHAR (16) NOT NULL UNIQUE, 

);

CREATE TABLE VERBALE (

    IdVerbale INT IDENTITY (1,1) PRIMARY KEY , 
	DataViolazione DATETIME DEFAULT GETDATE(),
	IndirizzoViolazione NVARCHAR(50) NOT NULL , 
	NominativoAgente NVARCHAR (50) NOT NULL, 
	DataTrascrizioneVerbale DATETIME DEFAULT GETDATE(),
	Importo DECIMAL (10,2) NOT NULL 
	CHECK (Importo > 0),
	DecurtamentoPunti SMALLINT NOT NULL 
	CHECK ( DecurtamentoPunti BETWEEN 0 AND 20)
	
   
);


ALTER TABLE Verbale
ADD IdAnagrafica INT NOT NULL;


ALTER TABLE Verbale
ADD IdViolazione INT NOT NULL;

ALTER TABLE Verbale
ADD CONSTRAINT FK_Verbale_Anagrafica
FOREIGN KEY (IdAnagrafica)
REFERENCES Anagrafica(IdAnagrafica);

ALTER TABLE Verbale
ADD CONSTRAINT FK_Verbale_TipoViolazione
FOREIGN KEY (IdViolazione)
REFERENCES TipoViolazione(IdViolazione);


SELECT * FROM VERBALE;




INSERT INTO TipoViolazione (Descrizione) VALUES ('Eccesso di velocità' );

INSERT INTO TipoViolazione (Descrizione) VALUES ('Divieto di sosta' );

INSERT INTO TipoViolazione (Descrizione) VALUES ('Guida con utilizzo del cellulare' );


SELECT * FROM TipoViolazione;


INSERT INTO Anagrafica (Nome , Cognome , Indirizzo ,  Citta , CAP , CF) VALUES (

		'Mario',
		'Rossi',
		'Via Roma 12',
		'Palermo',
		'90100',
		'RSSMRA80A01H501X'

);

INSERT INTO Anagrafica (Nome , Cognome , Indirizzo ,  Citta , CAP , CF) VALUES (

		'Giulia',
		'Bianchi',
		'Via Libertà 45',
		'Milano',
		'20100',
		'BNCGLI85C41F205T'

		
);

INSERT INTO Anagrafica (Nome , Cognome , Indirizzo ,  Citta , CAP , CF) VALUES (

		'Antonio',
		'Greco',
		'Via Garibaldi 77',
		'Palermo',
		'90100',
		'GRCNTN75D22H501B'

);

INSERT INTO Anagrafica (Nome , Cognome , Indirizzo ,  Citta , CAP , CF) VALUES (

		'Francesca',
		'Esposito',
		'Corso Italia 30',
		'Catania',
		'95100',
		'SPSFNC90E15C351H'

);

INSERT INTO Anagrafica (Nome , Cognome , Indirizzo ,  Citta , CAP , CF) VALUES (

		'Luca',
		'Conti',
		'Via Dante 5',
		'Torino',
		'10100',
		'CNTLCU82M10L219Q'

);


SELECT * FROM Anagrafica;

SELECT * FROM TipoViolazione;




INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Via Roma 12', 
'Mario Rossi', 
 120.00, 
 3, 
 2, 
 1
);

INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Via Roma 12', 
'Mario Rossi', 
 120.00, 
 3, 
 2, 
 1
);

INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Via Libertà 45', 
'Luca Esposito', 
80.00, 
2, 
3, 
2
);

INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Via Garibaldi 77', 
'Marco Russo', 
200.00, 
6, 
4, 
3
);

INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Corso Italia 30', 
'Giovanni Ferraro', 
150.00, 
4, 
5, 
1
);

INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Via Dante 5', 
'Paolo Conti', 
300.00, 
8, 
6, 
3
);


INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Via Roma 15', 
'Mario Bianchi', 
60.00, 
1, 
2, 
2
);



INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Via Libertà 50', 
'Luca Esposito', 
90.00, 
2, 
3, 
1
);


INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Via Garibaldi 80', 
'Marco Russo', 
250.00, 
7, 
4, 
2
);


INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Corso Italia 35', 
'Giovanni Ferraro', 
400.00, 
10, 
5, 
3
);

INSERT INTO VERBALE (IndirizzoViolazione , NominativoAgente , Importo , DecurtamentoPunti , IdAnagrafica, IdViolazione) VALUES (

'Via Dante 10',
'Paolo Conti', 
500.00, 
12, 
6, 
1
);


SELECT * FROM VERBALE ;



---------------------- START EXERCISING ---------------------------------------



-- Exercise 1 -- 

SELECT COUNT(*) FROM VERBALE;

--Exercise 2 -- Conteggio dei verbali trascritti raggruppati per anagrafe



SELECT IdAnagrafica, COUNT(*) AS ConteggioVerbali FROM VERBALE GROUP BY IdAnagrafica;

-- Exercise 3 -- Conteggio dei verbali trascritti raggruppati per tipo di violazione

SELECT IdViolazione, COUNT(*) AS ConteggioVerbale FROM VERBALE GROUP BY IdViolazione;

--Exercise 4 --  Totale dei punti decurtati per ogni anagrafe

SELECT * FROM VERBALE ;

SELECT SUM(DecurtamentoPunti) FROM VERBALE GROUP BY IdAnagrafica ;

--Exercise 5 -- Cognome, Nome, Data violazione, Indirizzo violazione, importo e punti decurtati per residenti a Palermo


SELECT Anagrafica.nome , Anagrafica.Cognome , VERBALE.DataViolazione , VERBALE.IndirizzoViolazione , VERBALE.Importo , VERBALE.DecurtamentoPunti 
       
	   FROM VERBALE 
	   INNER JOIN 

	   Anagrafica ON VERBALE.IdAnagrafica  = Anagrafica.IdAnagrafica

	   WHERE Anagrafica.Citta = 'Palermo'

--Exercise 6 -- Cognome, Nome, Indirizzo, Data violazione, Importo e punti decurtati per le violazioni fatte tra il febbraio 2009 e luglio 2009


INSERT INTO VERBALE 
(DataViolazione, IndirizzoViolazione, NominativoAgente, Importo, DecurtamentoPunti, IdAnagrafica, IdViolazione)
VALUES 
('2009-03-15', 'Via Roma 10', 'Mario Rossi', 100.00, 2, 2, 1);

INSERT INTO VERBALE 
(DataViolazione, IndirizzoViolazione, NominativoAgente, Importo, DecurtamentoPunti, IdAnagrafica, IdViolazione)
VALUES 
('2009-04-05', 'Corso Italia 5', 'Antonio Greco', 150.00, 3, 4, 1);

INSERT INTO VERBALE 
(DataViolazione, IndirizzoViolazione, NominativoAgente, Importo, DecurtamentoPunti, IdAnagrafica, IdViolazione)
VALUES 
('2009-06-18', 'Via Garibaldi 33', 'Francesca Esposito', 200.00, 4, 5, 3);

--Exercise 6 -- Cognome, Nome, Indirizzo, Data violazione, Importo e punti decurtati per le violazioni fatte tra il febbraio 2009 e luglio 2009


SELECT Anagrafica.nome , Anagrafica.Cognome , VERBALE.DataViolazione ,  VERBALE.Importo , VERBALE.DecurtamentoPunti 
       
	   FROM VERBALE 
	   INNER JOIN 

	   Anagrafica ON VERBALE.IdAnagrafica  = Anagrafica.IdAnagrafica 
       
	   WHERE Verbale.DataViolazione BETWEEN '2009-04-05' AND '2009-07-31';

-- Exercise 7 -- Totale degli importi per ogni anagrafico

SELECT * FROM VERBALE;

SELECT SUM(Importo) FROM VERBALE GROUP BY IdAnagrafica;


-- Exercise 8 ----- “Visualizzazione di tutti gli anagrafici residenti a Palermo”

SELECT * FROM Anagrafica WHERE Citta ='Palermo'

-- Exercise 9 ------ Query che visualizzi Data violazione, Importo e decurtamento punti relativi ad una certa data

SELECT DataViolazione , Importo , DecurtamentoPunti , DataTrascrizioneVerbale FROM VERBALE  WHERE DataViolazione = '2009-03-15';

-- Exercise 10 ------ Conteggio delle violazioni contestate raggruppate per Nominativo dell’agente di Polizia


SELECT NominativoAgente, COUNT(*) FROM VERBALE GROUP BY NominativoAgente;

-- Exercise 11 ----- Cognome, Nome, Indirizzo, Data violazione, Importo e punti decurtati per tutte le violazioni che superino il decurtamento di 5 punti

SELECT Anagrafica.Nome , Anagrafica.Cognome , Anagrafica.Indirizzo , VERBALE.DataViolazione , VERBALE.Importo , VERBALE.DecurtamentoPunti 
      
	   FROM VERBALE
	   INNER JOIN 
	   Anagrafica
	   ON VERBALE.IdAnagrafica = Anagrafica.IdAnagrafica 
	    WHERE VERBALE.DecurtamentoPunti > 5;

-- EXERCISE 12 ---- Cognome, Nome, Indirizzo, Data violazione, Importo e punti decurtati per tutte le violazioni che superino l’importo di 400 euro

SELECT Anagrafica.Nome , Anagrafica.Cognome , Anagrafica.Indirizzo , VERBALE.DataViolazione , VERBALE.Importo , VERBALE.DecurtamentoPunti 
      
	   FROM VERBALE
	   INNER JOIN 
	   Anagrafica
	   ON VERBALE.IdAnagrafica = Anagrafica.IdAnagrafica 
	    WHERE VERBALE.Importo > 400;