------------------------EXERCICE1------------------------
--Q1
ALTER SESSION SET CONTAINER = orclpdb;

CREATE USER superviseur IDENTIFIED BY secret;

--Q2
GRANT CREATE SESSION, CREATE TABLE, CREATE SEQUENCE TO superviseur;
--REVOKE en base de données (BDD) sert à retirer des privilèges
--privilege sys -> administrateur
--privilege objet -> proprietere de l'objet

--Q3
CREATE table piece(
    nop NUMBER,
    designation VARCHAR2(50),
    couleur VARCHAR2(25),
    poids NUMBER(6, 2)
)

CREATE TABLE service(
    nos NUMBER,
    intittule VARCHAR2(50),
    location VARCHAR2(50)
)

CREATE TABLE ordre(
    nop NUMBER,
    nos NUMBER,
    quantite NUMBER
)

CREATE table nomenclature(
    nopa NUMBER,
    nopc NUMBER,
    quantite NUMBER
)

--piece de meme num
INSERT into PIECE(nop, designation, couleur, poids)
VALUES(1, 'Vis', 'Rouge', 5.2);

INSERT into PIECE(nop, designation, couleur, poids)
VALUES(1, 'Boulon', 'Bleu', 8.2);

--service de meme num
INSERT into service(nos, intittule, location )
VALUES(1, 'Peinture', 'Casablanca');

INSERT into service(nos, intittule, location )
VALUES(1, 'Electricité', 'Rabat');

--num d'order qui n'existe pas dans service
INSERT into ordre(nop, nos, quantite )
VALUES(1, 4, 50);

INSERT into ordre(nop, nos, quantite )
VALUES(1, 5, 60);

--inserer dans la table nomenclature pieces inexistantes
INSERT INTO nomenclature 
VALUES (99, 88, 10);

INSERT INTO nomenclature 
VALUES (55, 68, 10);

--ajouter a toutes les tables PK AND FK
alter TABLE piece
add CONSTRAINT nop_pk PRIMARY key (nop);
--refuser Il y a des valeurs dupliquées dans la colonne NOP
--suprimer les valeur duppliquer
DELETE from PIECE
where DESIGNATION = 'Boulon';

--le meme pour les autre table
--SERVICE
alter TABLE service
add CONSTRAINT nos_pk PRIMARY key (nos)
--resoudre le probleme
DELETE FROM SERVICE
where intittule = 'Electricité';

--ORDER
ALTER table ordre
add CONSTRAINT nop_fk FOREIGN KEY (nop) REFERENCES piece(nop);

ALTER table ordre
add CONSTRAINT nos_fk FOREIGN KEY (nos) REFERENCES service(nos);

alter table ordre
add constraint order_pk PRIMARY key (nop, nos);

update ordre set nos= 1;
delete from ORDRE
where quantite = 60;

--NOMENCLATURE

alter table nomenclature
add constraint nopa_fk FOREIGN key (nopa) REFERENCES piece(nop);

alter TABLE nomenclature
add CONSTRAINT nopc_fk FOREIGN key (nopc) REFERENCES service(nos);

alter table nomenclature
add CONSTRAINT nomen_pk PRIMARY key (nopa, nopc);

SELECT * FROM NOMENCLATURE;
delete from nomenclature
where nopc = 68;

UPDATE NOMENCLATURE set nopa = 1,
                        nopc = 1;

--contraint de domain couleur
ALTER TABLE PIECE
ADD CONSTRAINT piece_couleur_ck
CHECK (couleur IN ('Rouge', 'VERTE', 'BLEUE', 'JAUNE'));

---Q5
--modify le type d'un attribut
alter table piece
MODIFY designation VARCHAR2(10)

UPDATE SERVICE
SET location = SUBSTR(location, 1, 10);
--La chaîne d’origine → ici location
--La position de départ → 1 (le premier caractère)
--La longueur → 20 (on prend au maximum 20 caractères)

alter table SERVICE
MODIFY location VARCHAR2(10)

--ajouter un attribut a une table
alter table service
add directeur VARCHAR2(10)

--supprimer une attribut 
alter table service
DROP COLUMN location;

--desactiver fk de emp
ALTER TABLE piece
disable CONSTRAINT PIECE_COULEUR_CK;

ALTER TABLE ordre
disable CONSTRAINT nop_fk;

ALTER TABLE nomenclature
disable CONSTRAINT nopa_fk;

--supprimer pk
alter TABLE piece
drop CONSTRAINT nop_pk
-----------------------
------MODIFICATION-------
select table_name,
constraint_name,
constraint_type,
status
from user_constraints;

SELECT table_name, constraint_name, status
FROM user_constraints
WHERE r_constraint_name = 'NOP_PK';

ALTER TABLE ordre DROP CONSTRAINT NOP_FK;
ALTER TABLE NOMENCLATURE DROP CONSTRAINT NOPA_FK;
----------------------------------------------------
--supprimer une table
drop table nomenclature

--supprimer table ordre avec option CASCADE CONSTRANTS
--Supprime toutes les contraintes qui référencent ORDRE (PK ou FK) dans cette table et 
--dans les autres tables qui dépendent de cette table.
DROP TABLE ORDRE CASCADE CONSTRAINTS;