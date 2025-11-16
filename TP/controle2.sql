----------Exercice 1 -----------------------
--Q1
-- numclient + nom => pas compte dans meme agence 
--que ridaoui
SELECT cl.numclient, cl.nom 
from client cl, compte cp 
WHERE cl.numclient = cp.numclient
and cp.numAgence not IN (SELECT cp2.numAgence 
                        FROM client cl2, compte cp2 
                        WHERE cl2.numclient = cp2.numclient
                        and cl2.nom = 'ridaoui');

--Q2
--NumAgence + nom acgence
-- => ayant une actif plus eleve 
--que tout les agence de casa 
select a.numAgence, a.nom
FROM agence a
where a.actif > (select MAX(a2.actif) FROM agence a2
                where a2.ville = 'casa');

--Q3
--numagence + avg(sold) compte client 
-- => chaque agence avg(sold)> 1000
SELECT a.numagence, AVG(cp.sold) as sold_moyenne
from agence a, compte cp
where a.numAgence = cp.numAgence
GROUP BY a.numagence
having AVG(sp.sold) > 10000;

--Q4
--nbr client de agence(casa centre) 
--la ville pas renseignee dans la table client
SELECT COUNT(*) 
FROM agence a, compte cp, client cl
WHERE a.NumAgence = cp.NumAgence
AND cp.NumClient = cl.NumClient
and a.nom = 'casa centre'
and cl.ville is NULL;

--Q5
--numclient + nom client 
-- compte solde> summ(actif) agence ville "casablanca"
select cl.numclient, cl.nom
from client cl, compte cp
where cl.numclient = cp.numclient
and cp.sold > (select sum(a.actif) from agence a
            where a.ville = "casa");

--Q6
--numclient + nom 
--compte dans toutes les agence de ville casa
SELECT DISTINCT cl.NumClient, cl.Nom
FROM CLIENT cl, COMPTE cp
WHERE cl.NumClient = cp.NumClient
AND NOT EXISTS (
      SELECT *
      FROM AGENCE a
      WHERE a.Ville = 'Casablanca'
      AND NOT EXISTS (
           SELECT *
           FROM COMPTE cp2
           WHERE cp2.NumClient = cl.NumClient
           AND cp2.NumAgence = a.NumAgence
      )
);

-----------------Exercice 2 -------------------------
--Q1
SELECT numimmeuble, nomproprietaire
from immeuble
where nbEtages > 5
and dateConstruction < TO_DATE('01-01-1950', 'DD-MM-YYYY');

--Q2
--nbr personne qui habite a un immeuble dont
--elles sont proprietaire
SELECT COUNT(*)
FROM immeuble i, personne p, appartement a
WHERE a.numimmeuble = i.numimmeuble
and a.numappartement = p.numappartement
and p.nom = i.nomproprietaire;
--Q3
SELECT p.nom, i.numimmeuble
from personne p , immeuble i , appartement a 
WHERE a.numimmeuble = i.numimmeuble
and a.numappartement = p.numappartement
and p.nom not in (SELECT i2.nomproprietaire from immeuble i2);

--Q4
--nom + profession des proprietaire immeuble
-- il y'a des appartement vide
SELECT DISTINCT pr.nom, pr.profession
FROM immeuble i, appartement a, personne pr
WHERE i.numImmeuble = a.numImmeuble
  AND pr.nom = i.nomProprietaire
  AND a.numAppartement NOT IN (
        SELECT p.numAppartement 
        FROM personne p
        WHERE p.numAppartement IS NOT NULL
      );
    
