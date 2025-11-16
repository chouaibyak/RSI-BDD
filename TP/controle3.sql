--Q1
SELECT titre
from film
WHERE duree BETWEEN 90 and 120;

--Q2
SELECT nomVille, nomCinema, numsalle, capacite
from ville v, cinema c, salle s
where v.codepostal = c.codepostal
and c.numcine = s.numcine
order by NomVille ASC, NomCiné ASC, NumSalle ASC;

--Q3
SELECT avg(duree)
from film; 

--Q4
SELECT nomcine, sum(nombreEntree)
FROM cinema c, salle s, projection p
where c.numcine = s.numcine
and s.NumSalle = p.numsalle
group by nomcine
order by sum(nombreEntree) desc;


--Q5
SELECT titre
from film f
WHERE f.numexploit 
    not in (SELECT p.numexploit from projection p);