--Q1
create table piece(
    nop NUMBER(4),
    designation VARCHAR2(20),
    couleur VARCHAR2(20),
    poids NUMBER(4)
)

create table service(
    nos NUMBER(4),
    intitue VARCHAR2(20),
    localisation VARCHAR2(20)
)

CREATE TABLE commande(
    nop NUMBER(4),
    nos NUMBER(4),
    quantite NUMBER(4)
)

INSERT INTO piece VALUES (1001, 'Vis M6', 'Argent', 12);
INSERT INTO piece VALUES (1002, 'Ecrou M6', 'Gris', 8);
INSERT INTO piece VALUES (1003, 'Rondelle', 'Argent', 5);

INSERT INTO service VALUES (2001, 'Maintenance', 'Atelier');
INSERT INTO service VALUES (2002, 'Production', 'Bloc A');
INSERT INTO service VALUES (2003, 'Magasin', 'Depot');

INSERT INTO commande VALUES (1001, 2001, 50);
INSERT INTO commande VALUES (1002, 2003, 120);
INSERT INTO commande VALUES (1003, 2002, 75);

--Q2
ALTER table piece 
add CONSTRAINT pk_nop PRIMARY key(nop)

ALTER table service
add CONSTRAINT pk_nos PRIMARY key(nos)

ALTER TABLE commande
add CONSTRAINT pk_com PRIMARY KEY(nop, nos)

ALTER TABLE commande
add CONSTRAINT fk_nop FOREIGN key(nop)
references piece(nop)

ALTER TABLE commande
add CONSTRAINT fk_nos FOREIGN key(nos)
references service(nos)

ALTER TABLE piece
add CONSTRAINT chk_col_piece 
CHECK(upper(couleur) IN ('ROUGE', 'VERTE', 'BLEUE', 'JAUNE'))

SELECT * from PIECE;
--les valeur qui j'ai fait pour les couleur est different qui dans le constraint
--alors il faut moddify

UPDATE PIECE set COULEUR = 'ROUGE'
WHERE couleur = 'Argent';

UPDATE PIECE set COULEUR = 'verte'
WHERE couleur = 'Gris';

UPDATE PIECE set COULEUR = 'BLEUE'
WHERE poids = 5;

--Q3
--Q3.1
SELECT s.nos
FROM SERVICE s, COMMANDE c, PIECE p
WHERE s.nos = c.nos
and p.nop = c.nop
and p.nop = 1001
and QUANTITE > 10
ORDER BY s.nos asc;

--Q3.2
SELECT nop , poids, (poids + (poids * 0.20)) as poids_total_embalage
FROM PIECE
ORDER by poids_total_embalage DESC;

--Q3.3
SELECT COUNT(distinct s.NOS)
FROM SERVICE s, COMMANDE c
WHERE s.nos = c.nos
and quantite is not NULL;

--Q3.4
SELECT avg(quantite) as moyenne
from COMMANDE c, PIECE p
where p.nop = c.nop
and p.nop = 1003;

--Q3.5
SELECT p.nop, designation, poids
FROM PIECE p, SERVICE s, COMMANDE c
WHERE p.nop = c.nop
and s.NOS = c.NOS
and s.nos = 2001;

--Q3.6
-- nos du service qui commande p1 && p2 meme quantite
SELECT s.nos
from SERVICE s, COMMANDE c1, COMMANDE c2
WHERE s.nos = c1.NOS
and s.nos = c2.NOS
and c1.nop = 1001
and c2.nop = 1002
and c1.QUANTITE = c2.QUANTITE;

--Q3.7 
--nos de serive => commande p3 avec quantite< avg(quantite(p3))
SELECT s.nos
from SERVICE s, COMMANDE c , PIECE p
where s.nos = c.nos
and p.nop = c.NOP
and p.nop = 1003
and c.QUANTITE < (select avg(c1.quantite)
                    from COMMANDE c1, PIECE p1
                    WHERE p1.nop = c1.NOP
                    and p1.NOP = 1003);

--Q3.8 
-- nos servis => commande au moins une piece 
-- + quantite > chaque quantite de piece commande par s1
SELECT s.nos
from SERVICE s, PIECE p , COMMANDE c
WHERE s.nos = c.nos
and p.nop = c.nop
and c.QUANTITE > (select max(c2.QUANTITE)
                from COMMANDE c2, SERVICE s2
                WHERE s2.nos = c2.NOS
                and s2.nos = 2001
                );

--Q3.9 
--nos qui n'ont pas commande de piece
SELECT s.nos
FROM SERVICE s
WHERE s.nos NOT IN (
    SELECT c.nos
    FROM COMMANDE c
);

--Q3.10 
--quantite totale commande par p1, p2, p2
SELECT sum(c.QUANTITE)
from COMMANDE c
WHERE c.NOP in (1001, 1002, 1003);
