CREATE DATABASE BibliotecaBritanica;

---TABELE---

CREATE TABLE Autor(
ID int PRIMARY KEY,
NumeLiteral nvarchar(60) NULL,
NumeReal nvarchar(60) NOT NULL,
DataNasterii date NOT NULL,
)


CREATE TABLE Categorii(
ID int PRIMARY KEY,
DenumireCategorie nvarchar(70) NOT NULL,
) 


CREATE TABLE Carte(
ID int PRIMARY KEY,
Titlu nvarchar(100) NOT NULL,
IdAutor int NOT NULL,
FOREIGN KEY(IdAutor)REFERENCES Autor(ID),
IdCategorie int NOT NULL,
FOREIGN KEY (IdCategorie) REFERENCES Categorii(ID),
NumeSerie nvarchar(70) NULL, 
NrVolum int NULL,
DataPrimeiPublicari date NULL,
Limba nvarchar(70) NOT NULL,
)


CREATE TABLE Inventar(
ID int PRIMARY KEY,
IdCarte int NOT NULL,
FOREIGN KEY(IdCarte) REFERENCES Carte(ID),
Total int NOT NULL,
DisponibilPentruImprumut int NOT NULL, 
Imprumutate int NOT NULL,
)


CREATE TABLE Abonat(
ID int PRIMARY KEY,
Nume nvarchar(60) NOT NULL,
Adresa nvarchar(100) NOT NULL, 
DataNasterii date NOT NULL,
E_mail nvarchar(60) NOT NULL,
Penalizari int NOT NULL,
Telefon int NULL,
)


CREATE TABLE Imprumut(
ID int PRIMARY KEY, 
IdAbonat int NOT NULL,
FOREIGN KEY(IdAbonat) REFERENCES Abonat(ID),
IdCarte int NOT NULL,
FOREIGN KEY(IdCarte) REFERENCES Carte(ID),
DataImprumut date NOT NULL,
DataRealaRetur date NOT NULL,
NrNotificari int NOT NULL,
)


---INSERT INTO Autor---

INSERT INTO Autor(ID,NumeReal,DataNasterii) VALUES (1,'Jane Austen','1775-12-16')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (2,'Charles Dickens','Charles John Huffam Dickens','1812-02-07')
INSERT INTO Autor(ID,NumeReal,DataNasterii) VALUES (3,'Thomas Hardy','1840-06-02')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (4,'Virginia Woolf','	Adeline Virginia Stephen','1882-01-25')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (5,'C.S.Lewis','Clive Staples Lewis','1898-11-29')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (6,'George Orwell','	Eric Arthur Blair','1903-06-25')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (7,'George R. R. Martin','George Raymond Martin','1948-09-20')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (8,'J. K. Rowling','Joanne Rowling','1965-07-31')
INSERT INTO Autor(ID,NumeReal,DataNasterii) VALUES (9,'Enoch Arnold Bennett','1867-05-27')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (10,'Acton Bell','Anne Brontë','1820-01-17')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (11,'Lewis Carroll','Charles Lutwidge Dodgson','1832-01-27')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (12,'Agatha Christie','Agatha Mary Clarissa Miller','1890-09-15')
INSERT INTO Autor(ID,NumeReal,DataNasterii) VALUES (13,'Charlotte Brontë','1816-04-21')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (14,'George Eliot','Mary Anne Evans','1819-11-22')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (15,'Jack Higgins','Henry Patterson','1929-07-27')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (16,'Evelyn Waugh','Arthur Evelyn St. John Waugh','1903-10-28')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (17,'Amy Silver','Paula Hawkins','1972-08-26')
INSERT INTO Autor(ID,NumeReal,DataNasterii) VALUES (18,'Alex Michaelides','1977-09-04')
INSERT INTO Autor(ID,NumeReal,DataNasterii) VALUES (19,'Adam Silvera','1990-06-07')
INSERT INTO Autor(ID,NumeReal,DataNasterii) VALUES (20, 'Heather Morris','1953-04-02')
INSERT INTO Autor(ID,NumeReal,DataNasterii) VALUES (21,'William Shakespeare','1564-04-23')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (22,'Lawrence Durrell','Lawrence George Durrell','1912-02-27')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (23,'Danielle Steel','Danielle Fernandes Dominique Schuelein-Steel','1947-08-14')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (24,'Piers Anthony','Piers Anthony Dillingham Jacob','1934-08-06')
INSERT INTO Autor(ID,NumeReal,DataNasterii) VALUES (25,'Emily Gunis','1975')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (26,'J. Lynn','Jennifer Lynn Armentrout','1980-06-11')
INSERT INTO Autor(ID,NumeLiteral,NumeReal,DataNasterii) VALUES (27,'James Oliver Rigney Jr.','Robert Jordan','1948-10-17')
SELECT *FROM Autor;


---INSERT INTO Categorii---

INSERT INTO Categorii(ID,DenumireCategorie) VALUES (1, 'Roman de dragoste')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (2, 'Nuvela')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (3,'Roman social')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (4,'Roman')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (5,'Roman despre caracter si natura')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (6,'Poezii')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (7,'Autobiografie')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (8,'Roman Contemporan')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (9,'Roman Modern')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (10,'Aventura')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (11,'Fictiune')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (12,'Studii si eseuri')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (13,'Nuvela Alegorica Satirica')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (14,'Literatura universala')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (15,'Roman pentru copii')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (16,'Roman psihologic')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (17,'Roman politist')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (18,'Thriller')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (19,'Povesti scurte')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (20,'Fictiune pentru tineri')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (21,'Non-fictiune')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (22,'Fictiune psihologica')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (23,'Autobiografie fictiva')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (24,'Fictiune istorica')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (25,'Thriller psihologic')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (26,'Fictiune biografica')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (27,' Bildungsroman')
INSERT INTO Categorii(ID,DenumireCategorie) VALUES (28,'Tragedie')
SELECT*FROM Categorii;


---INSERT INTO Carte---

INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (1,'Going Home',23,1,'1973','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (2,'Now And Forever',23,1,'1978-02-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (3,'Mandrie si prejudecata',1,1,'1813-01-28','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (4,'Emma',1,2,'1815-12-23','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NrVolum,DataPrimeiPublicari,Limba) VALUES (5,'Great Expectations',2,27,1,'1861-10-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NrVolum,DataPrimeiPublicari,Limba) VALUES (6,'Great Expectations',2,27,2,'1861-10-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NrVolum,DataPrimeiPublicari,Limba) VALUES (7,'Great Expectations',2,27,3,'1861-10-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES  (8,'OliverTwist',2,3,'1838','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (9,'A Christmas Carol',2,19,'1843-12-19','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (10,'Micile Ironii ale Vietii',3,5,'1894','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (11,'Far From The Madding Crowd',3,5,'1874','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (12,'Cuvinte de iarna in diverse moduri si metrici',3,6,'1928',
'Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (13,'Jurnalul unei scriitoare',4,7,'1953','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (14,'Spre Far',4,10,'1927-05-05','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (15,'The New Dress And Other Stories',4,9,'1973','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (16,'Out Of The Silent Planet',5,11,'The Space Trilogy',1,'1938',
'Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (17,'Out Of The Silent Planet',5,11,'The Space Trilogy',2,'1943'
,'Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (18,'Out Of The Silent Planet',5,11,'The Space Trilogy',3,'1945'
,'Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (19,'Prince Caspian',5,11,'The Chronicles of Narnia',2,
'1951-10-15','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (20,'The Voyage of the Dawn Treader',5,11,'The Chronicles of Narnia'
,3,'1952-09-15','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (21,'Beyond Personality',5,12,'1944','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (22,'Ferma Animalelor',6,13,'1945-08-17','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (23,'O gura de aer',6,11,'1939-06-12','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (24,'Dragonul de gheata',7,15,'1980','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (25,'Songs Of Stars and Shadows',7,19,'1977-07-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (26,'A Game Of Thrones',7,4,'1996-08-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (27,'A Storm Of Swords',7,4,'2000-08-08','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (28,'Philosopher`s Stone',8,20,'Harry Potter',1,'1997','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (29,'Chamber of Secrets ',8,20,'Harry Potter',2,'1998','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (30,'Prisoner of Azkaban ',8,20,'Harry Potter',3,'1999','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (31,'Goblet of Fire ',8,20,'Harry Potter',4,'2000','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (32,'The Single Mother`s Manifesto',8,21,'2010-04-14','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (33, 'Masina Umana',9,4,'1925','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (34, 'Necunoscuta de la Wildfall Hall',10,4,'1848-06-01','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (35, 'Alice in Tara Minunilor',11,11,'1865-11-01','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (36, 'Crima Din Orient Express',12,17,'1943-01-01','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (37, 'O supradoza de moarte',12,17,'1940-11-01','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (38, 'Moara de pe Floss',14,23,'1860','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (39, 'Middlemarch',14,24,'1871','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (40, 'Vulturul a aterizat',15,18,'1990','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (41, 'The Day Of The Triffids',16,4,'1951-12-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (42, 'Fata din tren',17,22,'2015-01-06','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (43, 'Into the water',17,18,'2017-05-02','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (44, 'Pacienta tacuta',18,16,'2019-02-05','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (45, 'They Both Die At The End',19,11,'2017-09-05','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (46, 'Tatuatorul de la Auschwitz',20,26,'2017','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (47, 'Hamlet',21,28,'1603','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (48, 'Romeo si Julieta',21,28,'1597','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (49, 'Justine ',22,4,'The Alexandria Quartet',1,'1957','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,NumeSerie,NrVolum,DataPrimeiPublicari,Limba) VALUES (50, 'Balthazar',22,9,'The Alexandria Quartet',2,'1958','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (51, 'Zombie Lover',24,11,'1990-10-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (52, 'Split Infinity',24,11,'1980-04-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (53, 'Unicorn Point',24,11,'1989-04-01','Engleza')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (54, 'Camera secreta',25,11,'2022-04-01','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (55, 'Din sange si cenusa',26,11,'2021-04-01','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (56, 'Lumina din flacara',26,11,'2023-04-01','Romana')
INSERT INTO Carte(ID,Titlu,IdAutor,IdCategorie,DataPrimeiPublicari,Limba) VALUES (57, 'Dragonul renascut',27,11,'2020-04-01','Romana')
SELECT*FROM Carte;


---INSERT INTO Inventar---
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (1,3,5,3,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (2,5,2,0,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (3,8,2,2,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (4,4,3,2,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (5,1,1,1,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (6,6,2,2,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (7,13,2,1,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (8,2,1,1,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (9,22,5,3,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (10,14,5,4,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (11,21,1,1,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (12,23,3,1,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (13,32,1,1,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (14,28,5,2,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (15,29,5,4,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (16,30,5,5,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (17,31,5,1,4)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (18,36,3,0,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (19,37,2,1,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (20,42,4,1,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (21,43,4,0,4)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (22,46,3,0,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (23,38,4,3,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (24,44,2,0,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (25,39,2,2,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (26,49,2,1,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (27,50,2,0,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (28,45,5,2,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (29,40,2,1,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (30,35,4,1,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (31,24,3,2,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (32,11,3,1,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (33,15,2,0,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (34,16,4,1,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (35,17,4,0,4)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (36,18,4,2,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (37,12,1,1,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (38,19,3,1,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (39,20,3,2,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (40,10,3,3,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (41,9,3,0,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (42,7,3,1,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (43,25,4,1,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (44,26,4,0,4)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (45,27,4,4,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (46,33,2,0,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (47,34,2,2,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (48,41,1,1,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (49,47,3,1,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (50,48,3,0,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (51,57,3,0,3)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (52,56,2,1,1)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (53,55,2,0,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (54,54,3,1,2)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (55,53,1,1,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (56,52,1,1,0)
INSERT INTO Inventar(ID,IdCarte,Total,DisponibilPentruImprumut,Imprumutate) VALUES (57,51,3,1,2)
SELECT*FROM Inventar;


---INSERT INTO Abonat---

INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(1, 'Popa Alina','Str.A.I.Cuza,Slatina,Olt','2000-06-29','popalina@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(2, 'Tudor Andrei','Str. Macului, Slatina,Olt','1977-01-05', 'andrei@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(3, 'Toma Adelina', 'Str. Argeseanu, Criva,Olt','2006-05-31', 'toma@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(4, 'Racoviceanu Daniel', 'Str. Florilor, Bucuresti','2002-08-03','rdaniela@mymail.ro',1)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(5, 'Simion Magda', 'Str. Calea Bucuresti, Craiova, Dolj','1999-07-14','magda@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(6, 'Tanase Luca', 'Str. Teiului, Iasi','2005-05-28','tluca@mymail.ro',1)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(7, 'Radu Andreea', 'Str. Aleea Buia, Sibiu','1998-03-14','andreeara@mymail.ro',1)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(8, 'Popoescu Ana', 'Str. Plevnei, Slatina, Olt','1977-11-21','anapop@mymail.ro',2)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(9, 'Vasilescu Andrei','Str. Aleea Petuniei, Brasov','1997-12-25','vasilescu@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(10,'Radu Denisa','Str. Ilie Macelaru, Cluj-Napoca, Cluj','2000-01-14','denisa@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(11,'Stana Mihai','Str. Nicolae Balcescu, Slatina, Olt','1998-04-24','stana@mymail.ro',1)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(12,'Matei Dana','Str. Petru Rares, Craiova, Dolj','1979-03-18','danam@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(13,'Serban Victor','Str. Ioan Slavici, Cluj-Napoca, Cluj','2001-08-18','serban@mymail.ro',2)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(14,'Pop Lucia', 'Bulevardul Fraþii Goleºti, Pitesti, Arges','2000-10-06','pop@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(15,'Ivancu Dana','Str. Calea Bucuresti, Craiova, Dolj','1998-09-18','ivancu@mymail.ro',1)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(16,'Neata Sorina','Str. Aleea Traian, Pitesti, Arges', '2007-07-23','neatas@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(17,'Nastase Nicolae','Str. Aleea Scolii, Ploiesti, Prahova','1977-05-17','nicu@mymail',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(18,'Toma Gabriel','Str. Cartierul Triaj, Ploiesti, Prahova','1990-07-20','gabriel@mymail.ro',1)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(19,'Vulcan Noah','Str. Aleea Inului, Timisoara, Timis','1998-02-28','noah@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(20,'Apostol Laura','Str. Piata Sfatului, Brasov','2001-09-03','apostol@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(21,'Nemoianu Robert','Str. Piata Garii, Brasov','1999-09-12','robert@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(22,'Mihaescu Ada','Str. Piata Cibin, Sibiu','1989-05-24','mihaescu@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(23,'Boboc Tatiana','Str. Piata Mica, Sibiu','1990-10-18','tboboc@mymail.ro',0)
INSERT INTO Abonat(ID,Nume,Adresa,DataNasterii,E_mail,Penalizari)VALUES(24,'Eremencu David','Str. 9 Mai, Sibiu','1997-01-23','eremencu@mymail.ro',1)
SELECT*FROM Abonat;


---INSERT INTO Imprumut---

INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(1,2,3,'2024-05-21','2024-06-21',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(2,5,5,'2024-01-08','2024-03-08',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(3,1,8,'2023-11-01','2024-01-12',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(4,8,4,'2023-12-03','2024-01-11',2)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(5,7,1,'2024-01-03','2024-04-09',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(6,3,6,'2024-02-28','2024-04-07',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(7,13,13,'2023-09-09','2024-03-01',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(8,13,2,'2024-02-19','2024-05-27',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(9,10,22,'2023-11-13','2013-12-17',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(10,14,32,'2024-01-07','2024-02-10',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(11,24,21,'2023-12-20','2024-02-25',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(12,23,14,'2024-03-02','2024-03-30',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(13,22,23,'2023-09-11','2023-12-16',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(14,17,28,'2024-03-09','2024-05-21',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(15,18,29,'2023-10-10','2023-12-04',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(16,19,30,'2024-02-02','2024-05-07',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(17,12,31,'2023-10-17','2024-01-14',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(18,12,36,'2023-12-28','2025-01-08',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(19,4,37,'2024-01-09','2024-02-03',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(20,5,42,'2024-03-15','2024-05-09',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(21,16,46,'2023-12-29','2024-01-20',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(22,15,43,'2024-04-23','2024-05-26',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(23,6,38,'2024-03-13','2024-04-30',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(24,9,44,'2024-04-05','2024-05-15',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(25,8,39,'2024-02-09','2024-05-31',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(26,11,49,'2023-08-08','2024-03-09',1)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(27,20,45,'2024-03-30','2024-04-30',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(28,21,50,'2024-04-18','2024-05-20',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(29,1,16,'2024-04-30','2024-05-28',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(30,22,48,'2024-05-01','2024-06-01',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(31,22,50,'2024-05-01','2024-06-01',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(32,3,57,'2024-04-06','2024-05-09',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(33,6,52,'2024-02-01','2024-04-07',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(34,11,51,'2024-04-10','2024-04-30',0)
INSERT INTO Imprumut(ID,IdAbonat,IdCarte,DataImprumut,DataRealaRetur,NrNotificari)VALUES(35,16,55,'2024-01-26','2024-03-05',0)
SELECT*FROM Imprumut;



---EXERCITIUL 2---

SELECT c.ID, c.Titlu, c.DataPrimeiPublicari
FROM Carte c
JOIN (
    SELECT MONTH(DataNasterii) AS LunaNasterii
    FROM Abonat
    WHERE ID = 11
) sub ON MONTH(c.DataPrimeiPublicari) = sub.LunaNasterii
WHERE c.IdCategorie = 11 
ORDER BY c.DataPrimeiPublicari
OFFSET 0 ROWS FETCH FIRST 5 ROWS ONLY

/* Selectam ID, Titlu si DataPrimeiPublicari din tabelul Carte,realizam o subinterogare interna si vom obtine luna nasterii abonatului cu ID=11,dupa care se va face
un JOIN intre Tabelul Carte si subinterogare.Se stabileste conditia de selectare prin clauza WHERE,dupa care se ordoneaza cartile dupa DataPrimeiPublicari. Ultima 
instructiune permite afisarea primelor 5 carti. */

---EXERCITIUL 3---

GO
CREATE VIEW Raport 
AS
SELECT
	A.Nume AS NumeAbonat,
	A.Telefon AS Telefon,
	A.E_mail AS E_mail,
	C.Titlu AS TitlulCartiiImprumutate,
	I.DataImprumut AS DataImprumutului,
	I.DataRealaRetur AS DataRetur
FROM Imprumut I
	INNER JOIN Abonat A ON I.IdAbonat=A.ID
	INNER JOIN Carte C ON I.IdCarte=C.ID
WHERE
	I.DataRealaRetur IS NOT NULL
		AND MONTH(I.DataRealaRetur)=MONTH(GETDATE())
		AND YEAR(I.DataRealaRetur)=YEAR(GETDATE());

SELECT*FROM Raport;

/* Executam instructiunea Create View. Selectam informatiile din tabele, cream un join intre tabelele care contin aceste informatii(Abonat, Carte, Imprumut). Prin
clauza WHERE se introduce o constrangere care selecteaza doar cartile returnate . De asememea, WHERE conditioneaza selectarea cartilor din luna si anul curent.
Prin interogarea SELECT se vizualizeaza raportul. */

---EXERCITIUL 4---

GO
CREATE PROCEDURE CarteCautata
AS
BEGIN
    DECLARE @CarteCautata INT;
    DECLARE @MaxImprumuturi INT;

    SELECT TOP 1
        i.IdCarte,
        COUNT(*) AS NrImprumuturi
    INTO #RezultateTemporare
    FROM Carte ca
    INNER JOIN Imprumut i ON ca.ID = i.IdCarte
    GROUP BY i.IdCarte
    ORDER BY NrImprumuturi DESC;

    SELECT 
        @CarteCautata = IdCarte,
        @MaxImprumuturi = NrImprumuturi
    FROM #RezultateTemporare;

    SELECT
        @CarteCautata AS CarteaCautata,
        @MaxImprumuturi AS NrImprumuturi;

    DROP TABLE #RezultateTemporare;
END;

EXEC CarteCautata;

/* Se creaza procedura stocata si sunt declarate 2 variabile in care vor fi stocate ID-ul cartii si nr.max de imprumuturi. Se selecteaza cartea si numarul de imprumuturi
dupa se realizeaza inner join intre tabelele carte , categorie, imprumut. Rezultatele vor fi grupate dupa id-ul cartii si ordonate dupa numarul de imprumuturi in ordine
descrescatoare. Se alege doar primul rezultat, iar acesta va fi stocat intr-un tabel temporar. Datele din tabelul temporar sunte selctate in variabilele declarate. Se 
afiseaza valorile variabilelor, tabelul este sters si se incheie procedura. La final se executa. */
---EXERCITIUL 5---


GO
CREATE TRIGGER Actualizare_Inventar
ON Imprumut
AFTER UPDATE
AS
BEGIN
	UPDATE Inventar
    SET Imprumutate = Imprumutate - 1
    FROM Inventar i
    INNER JOIN Inserted ins ON i.IdCarte = ins.IdCarte
    INNER JOIN Deleted del ON del.IdCarte = ins.IdCarte
    WHERE ins.DataRealaRetur = 1 AND del.DataRealaRetur = 0;
END;

/* Cream trigger-ul cu numele Actualizare_Inventar. Trigger-ul este declansat pe tabelul Imprumut, iar timpul declansarii este dupa ce operatia de actualizare are loc.
AS BEGIN si END cuprind blocul de instructiuni executate de trigger. Actualizam coloana Imprumutate din tabelul Inventar prin scaderea numarului de carti imprumutate
Prin INNER JOIN unim tabelele Inserted,Deleted si Inventar. Tabelul Inserted contine valorile noi, iar Deleted contine valorile vechi. Clauza WHERE prin care se 
verifica daca o carte a fost returnat(verifica daca s-a schimbat coloana DataRealaRetur). */