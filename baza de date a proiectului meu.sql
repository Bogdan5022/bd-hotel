DROP TABLE SERVICII_REZERVARI_P CASCADE CONSTRAINTS;
DROP TABLE PARCARE_P CASCADE CONSTRAINTS;
DROP TABLE PLATI_P CASCADE CONSTRAINTS;
DROP TABLE REZERVARI_P CASCADE CONSTRAINTS;
DROP TABLE SERVICII_P CASCADE CONSTRAINTS;
DROP TABLE ANGAJATI_P CASCADE CONSTRAINTS;
DROP TABLE CAMERE_P CASCADE CONSTRAINTS;
DROP TABLE CLIENTI_P CASCADE CONSTRAINTS;
DROP TABLE FEEDBACK_P CASCADE CONSTRAINTS;



CREATE TABLE CLIENTI_P (
id_client NUMBER(6) PRIMARY KEY,
nume VARCHAR2(25) NOT NULL,
prenume VARCHAR2(25) NOT NULL,
telefon VARCHAR2(20),
email VARCHAR2(35),
oras VARCHAR2(35),
tara VARCHAR2(35),
data_inregistrare DATE DEFAULT SYSDATE
);

CREATE TABLE CAMERE_P (
id_camera NUMBER(6) PRIMARY KEY,
numar_camera VARCHAR2(10) NOT NULL,
tip_camera VARCHAR2(30) NOT NULL,
pret_noapte NUMBER(8) NOT NULL,
nr_locuri NUMBER(2),
stare_camera VARCHAR2(20)
);

CREATE TABLE ANGAJATI_P (
id_angajat NUMBER(6) PRIMARY KEY,
nume VARCHAR2(25) NOT NULL,
prenume VARCHAR2(25) NOT NULL,
functie VARCHAR2(30),
salariu NUMBER(10),
data_angajare DATE
);

CREATE TABLE SERVICII_P (
id_serviciu NUMBER(6) PRIMARY KEY,
denumire VARCHAR2(50) NOT NULL,
descriere VARCHAR2(500),
pret_serviciu NUMBER(8),
id_angajat NUMBER(6),
CONSTRAINT fk_serv_ang FOREIGN KEY (id_angajat)
REFERENCES ANGAJATI_P(id_angajat)
);

CREATE TABLE REZERVARI_P (
id_rezervare NUMBER(8) PRIMARY KEY,
id_client NUMBER(6) NOT NULL,
id_camera NUMBER(6) NOT NULL,
data_checkin DATE NOT NULL,
data_checkout DATE NOT NULL,
nr_persoane NUMBER(2),
status_rezervare VARCHAR2(20),
observatii VARCHAR2(200),
CONSTRAINT fk_rez_client FOREIGN KEY (id_client)
REFERENCES CLIENTI_P(id_client),
CONSTRAINT fk_rez_camera FOREIGN KEY (id_camera)
REFERENCES CAMERE_P(id_camera),
CONSTRAINT chk_perioada CHECK (data_checkout > data_checkin)
);

CREATE TABLE SERVICII_REZERVARI_P (
id_rezervare NUMBER(8) NOT NULL,
id_serviciu NUMBER(6) NOT NULL,
cantitate NUMBER(3),
pret_total NUMBER(10),
CONSTRAINT servicii_rezervari_p_pk PRIMARY KEY (id_rezervare, id_serviciu),
CONSTRAINT fk_sr_rez FOREIGN KEY (id_rezervare)
REFERENCES REZERVARI_P(id_rezervare) ON DELETE CASCADE,
CONSTRAINT fk_sr_serv FOREIGN KEY (id_serviciu)
REFERENCES SERVICII_P(id_serviciu)
);

CREATE TABLE PLATI_P (
id_plata NUMBER(8) PRIMARY KEY,
id_client NUMBER(6) NOT NULL,
id_rezervare NUMBER(8),
suma NUMBER(12) NOT NULL,
data_plata DATE,
metoda_plata VARCHAR2(20),
observatii VARCHAR2(200),
CONSTRAINT fk_plata_client FOREIGN KEY (id_client)
REFERENCES CLIENTI_P(id_client),
CONSTRAINT fk_plata_rez FOREIGN KEY (id_rezervare)
REFERENCES REZERVARI_P(id_rezervare)
);

CREATE TABLE PARCARE_P (
id_loc NUMBER(6) PRIMARY KEY,
nr_loc VARCHAR2(10) NOT NULL,
stare_loc VARCHAR2(20) DEFAULT 'liber',
id_rezervare NUMBER(8),
CONSTRAINT fk_parcare_rez FOREIGN KEY (id_rezervare)
REFERENCES REZERVARI_P(id_rezervare)
);

CREATE TABLE FEEDBACK_P (
id_feedback NUMBER(6) PRIMARY KEY,
id_client NUMBER(6) NOT NULL,
id_rezervare NUMBER(8) NOT NULL,
rating NUMBER(1) NOT NULL,
comentariu VARCHAR2(300),
data_feedback DATE DEFAULT SYSDATE,
CONSTRAINT fk_feedback_client FOREIGN KEY (id_client)
REFERENCES CLIENTI_P(id_client),
CONSTRAINT fk_feedback_rez FOREIGN KEY (id_rezervare)
REFERENCES REZERVARI_P(id_rezervare),
CONSTRAINT chk_rating CHECK (rating BETWEEN 1 AND 5)
);

ALTER TABLE FEEDBACK_P
ADD recomandare VARCHAR2(10);

ALTER TABLE FEEDBACK_P
MODIFY comentariu NOT NULL;

ALTER TABLE FEEDBACK_P
ADD CONSTRAINT chk_recomandare
CHECK (recomandare IN ('DA', 'NU'));

ALTER TABLE FEEDBACK_P
RENAME COLUMN comentariu TO mesaj;

ALTER TABLE FEEDBACK_P
ADD CONSTRAINT uq_feedback_rez UNIQUE (id_rezervare);

ALTER TABLE FEEDBACK_P
DISABLE CONSTRAINT chk_recomandare;


DROP TABLE FEEDBACK_P CASCADE CONSTRAINTS;

INSERT INTO CLIENTI_P VALUES (1,'Popia','Laurentiu-Bogdan-Marian','0711111111','popialaurentiu24@stud.ase.ro','Bucuresti','Romania',SYSDATE);
INSERT INTO CLIENTI_P VALUES (2,'Ionescu','Ana','0722222222','ana@gmail.com','Cluj','Romania',SYSDATE);
INSERT INTO CLIENTI_P VALUES (3,'Popescu','Mihai',NULL,'mihai@yahoo.com','Brasov','Romania',SYSDATE);
INSERT INTO CLIENTI_P VALUES (4,'Georgescu','Dan','0733333333',NULL,'Iasi','Romania',SYSDATE);
INSERT INTO CLIENTI_P VALUES (5,'Dumitru','Elena','0744444444','elena@mail.com','Constanta','Romania',SYSDATE);
INSERT INTO CLIENTI_P VALUES (6,'Stan','Radu','0755555555','radu@mail.com','Bucuresti','Romania',SYSDATE);
INSERT INTO CLIENTI_P VALUES (7,'Ilie','Cristina','0766666666','cristina@mail.com','Timisoara','Romania',SYSDATE);
INSERT INTO CLIENTI_P VALUES (8,'Marin','Alex','0777777777','alex@mail.com','Sibiu','Romania',SYSDATE);
INSERT INTO CLIENTI_P VALUES (9,'Petrescu','Ioana',NULL,'ioana@mail.com','Oradea','Romania',SYSDATE);
INSERT INTO CLIENTI_P VALUES (10,'Smith','John','0788888888','john@mail.com','London','UK',SYSDATE);
INSERT INTO CLIENTI_P VALUES (11,'Brown','Emma','0799999999','emma@mail.com','Manchester','UK',SYSDATE);
INSERT INTO CLIENTI_P VALUES (12,'Garcia','Luis','0700000000','luis@mail.com','Madrid','Spania',SYSDATE);


INSERT INTO CAMERE_P VALUES (101,'101','Single',220,1,'libera');
INSERT INTO CAMERE_P VALUES (102,'102','Single',230,1,'libera');
INSERT INTO CAMERE_P VALUES (103,'103','Double',320,2,'ocupata');
INSERT INTO CAMERE_P VALUES (104,'104','Double',340,2,'ocupata');
INSERT INTO CAMERE_P VALUES (105,'105','Double',360,2,'libera');
INSERT INTO CAMERE_P VALUES (201,'201','Suite',550,3,'ocupata');
INSERT INTO CAMERE_P VALUES (202,'202','Suite',580,3,'libera');
INSERT INTO CAMERE_P VALUES (203,'203','Suite',600,4,'libera');
INSERT INTO CAMERE_P VALUES (204,'204','Single',240,1,'libera');
INSERT INTO CAMERE_P VALUES (205,'205','Double',380,2,'libera');
INSERT INTO CAMERE_P VALUES (301,'301','Suite',650,4,'ocupata');
INSERT INTO CAMERE_P VALUES (302,'302','Single',210,1,'libera');


INSERT INTO ANGAJATI_P VALUES (1,'Popescu','Mihai','Receptioner',4200,SYSDATE-900);
INSERT INTO ANGAJATI_P VALUES (2,'Ionescu','Raluca','Manager',8000,SYSDATE-1500);
INSERT INTO ANGAJATI_P VALUES (3,'Marin','Alex','Curatenie',3500,SYSDATE-600);
INSERT INTO ANGAJATI_P VALUES (4,'Stan','Ioana','Curatenie',3400,SYSDATE-500);
INSERT INTO ANGAJATI_P VALUES (5,'Dumitru','Paul','Tehnic',4500,SYSDATE-800);
INSERT INTO ANGAJATI_P VALUES (6,'Georgescu','Ana','Spa',4000,SYSDATE-700);
INSERT INTO ANGAJATI_P VALUES (7,'Ilie','Dan','Restaurant',3800,SYSDATE-650);
INSERT INTO ANGAJATI_P VALUES (8,'Radu','Elena','Restaurant',3700,SYSDATE-620);
INSERT INTO ANGAJATI_P VALUES (9,'Pop','Cristian','Paza',3600,SYSDATE-900);
INSERT INTO ANGAJATI_P VALUES (10,'Lazar','Monica','HR',5000,SYSDATE-1200);
INSERT INTO ANGAJATI_P VALUES (11,'Matei','Bogdan','IT',6000,SYSDATE-1000);
INSERT INTO ANGAJATI_P VALUES (12,'Barbu','Andrei','Marketing',5200,SYSDATE-1100);


INSERT INTO SERVICII_P VALUES (1,'Mic dejun','Mic dejun bufet',50,7);
INSERT INTO SERVICII_P VALUES (2,'Pranz','Meniu pranz',80,7);
INSERT INTO SERVICII_P VALUES (3,'Cina','Meniu cina',90,8);
INSERT INTO SERVICII_P VALUES (4,'Spa','Acces spa',150,6);
INSERT INTO SERVICII_P VALUES (5,'Masaj','Masaj relaxare',200,6);
INSERT INTO SERVICII_P VALUES (6,'Room service','Servire camera',40,1);
INSERT INTO SERVICII_P VALUES (7,'Spalatorie','Spalat haine',60,3);
INSERT INTO SERVICII_P VALUES (8,'Parcare','Loc parcare',30,9);
INSERT INTO SERVICII_P VALUES (9,'Transfer','Transfer aeroport',120,5);
INSERT INTO SERVICII_P VALUES (10,'Sala fitness','Acces fitness',70,6);
INSERT INTO SERVICII_P VALUES (11,'Early check-in','Check-in anticipat',100,1);
INSERT INTO SERVICII_P VALUES (12,'Late check-out','Check-out tarziu',120,1);



INSERT INTO REZERVARI_P VALUES (1,1,103,SYSDATE-10,SYSDATE-7,2,'confirmata','');
INSERT INTO REZERVARI_P VALUES (2,2,104,SYSDATE-20,SYSDATE-15,2,'confirmata','');
INSERT INTO REZERVARI_P VALUES (3,3,105,SYSDATE-5,SYSDATE+2,2,'confirmata','');
INSERT INTO REZERVARI_P VALUES (4,4,101,SYSDATE-30,SYSDATE-25,1,'finalizata','');
INSERT INTO REZERVARI_P VALUES (5,5,201,SYSDATE-12,SYSDATE-8,3,'confirmata','');
INSERT INTO REZERVARI_P VALUES (6,6,202,SYSDATE+1,SYSDATE+5,2,'confirmata','');
INSERT INTO REZERVARI_P VALUES (7,7,203,SYSDATE-3,SYSDATE+1,4,'confirmata','');
INSERT INTO REZERVARI_P VALUES (8,8,204,SYSDATE-40,SYSDATE-35,1,'finalizata','');
INSERT INTO REZERVARI_P VALUES (9,9,205,SYSDATE-6,SYSDATE-2,2,'confirmata','');
INSERT INTO REZERVARI_P VALUES (10,10,301,SYSDATE+10,SYSDATE+15,3,'confirmata','');
INSERT INTO REZERVARI_P VALUES (11,11,302,SYSDATE-18,SYSDATE-12,1,'confirmata','');
INSERT INTO REZERVARI_P VALUES (12,12,102,SYSDATE-8,SYSDATE-4,1,'confirmata','');



INSERT INTO SERVICII_REZERVARI_P VALUES (1,1,2,100);
INSERT INTO SERVICII_REZERVARI_P VALUES (1,4,1,150);
INSERT INTO SERVICII_REZERVARI_P VALUES (2,1,2,100);
INSERT INTO SERVICII_REZERVARI_P VALUES (3,5,1,200);
INSERT INTO SERVICII_REZERVARI_P VALUES (4,8,5,150);
INSERT INTO SERVICII_REZERVARI_P VALUES (5,4,2,300);
INSERT INTO SERVICII_REZERVARI_P VALUES (6,9,1,120);
INSERT INTO SERVICII_REZERVARI_P VALUES (7,10,3,210);
INSERT INTO SERVICII_REZERVARI_P VALUES (8,7,2,120);
INSERT INTO SERVICII_REZERVARI_P VALUES (9,2,2,160);
INSERT INTO SERVICII_REZERVARI_P VALUES (10,6,1,40);
INSERT INTO SERVICII_REZERVARI_P VALUES (11,11,1,100);



INSERT INTO PLATI_P VALUES (1,1,1,1250,SYSDATE-7,'card','');
INSERT INTO PLATI_P VALUES (2,2,2,1400,SYSDATE-15,'cash','');
INSERT INTO PLATI_P VALUES (3,3,3,900,SYSDATE-2,'card','');
INSERT INTO PLATI_P VALUES (4,4,4,700,SYSDATE-25,'card','');
INSERT INTO PLATI_P VALUES (5,5,5,2000,SYSDATE-8,'card','');
INSERT INTO PLATI_P VALUES (6,6,6,1800,SYSDATE-1,'transfer','');
INSERT INTO PLATI_P VALUES (7,7,7,2200,SYSDATE-1,'card','');
INSERT INTO PLATI_P VALUES (8,8,8,600,SYSDATE-35,'cash','');
INSERT INTO PLATI_P VALUES (9,9,9,950,SYSDATE-2,'card','');
INSERT INTO PLATI_P VALUES (10,10,10,2600,SYSDATE,'card','');
INSERT INTO PLATI_P VALUES (11,11,11,1100,SYSDATE-12,'cash','');
INSERT INTO PLATI_P VALUES (12,12,12,800,SYSDATE-4,'card','');



INSERT INTO PARCARE_P VALUES (1, 'P1', 'ocupat', 1);
INSERT INTO PARCARE_P VALUES (2, 'P2', 'ocupat', 2);
INSERT INTO PARCARE_P VALUES (3, 'P3', 'ocupat', 3);
INSERT INTO PARCARE_P VALUES (4, 'P4', 'liber', NULL);
INSERT INTO PARCARE_P VALUES (5, 'P5', 'ocupat', 4);
INSERT INTO PARCARE_P VALUES (6, 'P6', 'ocupat', 5);
INSERT INTO PARCARE_P VALUES (7, 'P7', 'liber', NULL);
INSERT INTO PARCARE_P VALUES (8, 'P8', 'ocupat', 6);
INSERT INTO PARCARE_P VALUES (9, 'P9', 'ocupat', 7);
INSERT INTO PARCARE_P VALUES (10, 'P10', 'liber', NULL);
INSERT INTO PARCARE_P VALUES (11, 'P11', 'ocupat', 8);
INSERT INTO PARCARE_P VALUES (12, 'P12', 'ocupat', 9);

COMMIT;

--1 Anularea de rezervari viitoare fara observatii
UPDATE REZERVARI_P
SET status_rezervare = 'anulata'
WHERE data_checkin > SYSDATE
AND observatii IS NULL;
--2 Bonus pentru angajatii cu funcţia Manager
UPDATE ANGAJATI_P
SET salariu = salariu + 1000
WHERE UPPER(functie) = 'MANAGER';
--3 Eliberare parcare pentru rezervări finalizate
UPDATE PARCARE_P
SET stare_loc = 'liber',
id_rezervare = NULL
WHERE id_rezervare IN (
SELECT id_rezervare
FROM REZERVARI_P
WHERE status_rezervare = 'finalizata'
);


UPDATE CAMERE_P
SET pret_noapte = pret_noapte * 0.9
WHERE id_camera NOT IN (
SELECT DISTINCT id_camera
FROM REZERVARI_P
);






UPDATE SERVICII_P
SET pret_serviciu = pret_serviciu * 1.10
WHERE id_serviciu IN (
SELECT id_serviciu
FROM SERVICII_REZERVARI_P
GROUP BY id_serviciu
HAVING SUM(cantitate) >= 5
);






UPDATE SERVICII_P
SET pret_serviciu = pret_serviciu * 0.95
WHERE id_serviciu NOT IN (
SELECT DISTINCT id_serviciu
FROM SERVICII_REZERVARI_P
);






UPDATE SERVICII_P
SET pret_serviciu = pret_serviciu * 1.15
WHERE id_serviciu IN (
SELECT id_serviciu
FROM SERVICII_REZERVARI_P
GROUP BY id_serviciu
HAVING COUNT(*) > 2
);






UPDATE ANGAJATI_P
SET salariu = salariu * 1.05
WHERE data_angajare < ADD_MONTHS(SYSDATE, -24);





UPDATE CAMERE_P
SET pret_noapte = pret_noapte * 0.9
WHERE tip_camera = 'Single'
AND stare_camera = 'libera';






UPDATE CAMERE_P
SET pret_noapte = pret_noapte * 1.3
WHERE id_camera IN (
SELECT id_camera
FROM REZERVARI_P
GROUP BY id_camera
HAVING COUNT(*) >= 2
);



drop table ANGAJATI_P cascade constraints;
flashback table ANGAJATI_P to before drop;

describe ANGAJATI_P;

select * from ANGAJATI_P;

alter table servicii_p
add constraint fk_serv_ang_p
foreign key (id_angajat)
references angajati_p(id_angajat);





select distinct c.id_client, c.nume
from clienti_p c
join rezervari_p r ON c.id_client = r.id_client
join servicii_rezervari_p sr on r.id_rezervare = sr.id_rezervare
join servicii_p s on sr.id_serviciu = s.id_serviciu
where lower(s.denumire) like '%spa';


select id_rezervare
from servicii_rezervari_p
group by id_rezervare
having sum(pret_total) > 200;


select id_rezervare, sum(pret_total) total
from servicii_rezervari_p
group by id_rezervare;


select r.id_rezervare
from rezervari_p r
left join servicii_rezervari_p sr
on r.id_rezervare = sr.id_rezervare
where sr.id_serviciu is null;




select * from servicii_p
where pret_serviciu > (select avg(pret_serviciu) from servicii_p);


select tip_camera, avg(pret_noapte) pret_mediu
from camere_p
group by tip_camera
having avg(pret_noapte) > 400;


select * from camere_p
where id_camera not in ( select id_camera from rezervari_p where sysdate between data_checkin and data_checkout );



select distinct c.id_client, c.nume
from clienti_p c
join rezervari_p r on c.id_client = r.id_client

where r.data_checkin >= sysdate - 30;


delete from plati_p
where id_client in ( select id_client
from clienti_p
where email is null );


INSERT INTO PLATI_P (id_plata, id_client, suma)
SELECT 999, id_client, 100
FROM CLIENTI_P
WHERE id_client NOT IN (SELECT id_client FROM PLATI_P);




SELECT id_client FROM CLIENTI_P
MINUS
SELECT id_client FROM PLATI_P;



SELECT id_client FROM REZERVARI_P
INTERSECT
SELECT id_client FROM PLATI_P;



SELECT id_client FROM CLIENTI_P WHERE tara = 'Romania'
UNION
SELECT id_client FROM CLIENTI_P WHERE tara = 'Bulgaria';



SELECT id_rezervare,
NVL(observatii, 'FARA OBSERVATII') AS observatii
FROM REZERVARI_P;



SELECT numar_camera,
CASE
WHEN pret_noapte < 300 THEN 'IEFTINA'
WHEN pret_noapte BETWEEN 300 AND 600 THEN 'MEDIE'
ELSE 'SCUMPA'
END AS categorie
FROM CAMERE_P;



SELECT id_rezervare,
DECODE(status_rezervare,
'confirmata','ACTIVA',
'anulata','INACTIVA',
'finalizata','INCHISA',
'NECUNOSCUT') AS interpretare
FROM REZERVARI_P;



SELECT id_rezervare,
TO_CHAR(data_checkin, 'DD-MM-YYYY') AS checkin
FROM REZERVARI_P;




SELECT c.id_client, c.nume
FROM CLIENTI_P c
LEFT JOIN REZERVARI_P r ON c.id_client = r.id_client
WHERE r.id_rezervare IS NULL;



SELECT c.nume, c.prenume, r.id_rezervare
FROM CLIENTI_P c
JOIN REZERVARI_P r ON c.id_client = r.id_client;


select * from clienti_p
where telefon like '%111';