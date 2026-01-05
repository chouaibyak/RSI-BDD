--Q1
CREATE OR REPLACE PROCEDURE Pri_max(p_sponsor IN SPONSOR.Nom%TYPE) IS
  v_min_annee NUMBER;
  v_max_annee NUMBER;
  v_exists    NUMBER;
BEGIN
  -- Vérifier existence sponsor
  SELECT COUNT(*) INTO v_exists
  FROM SPONSOR
  WHERE Nom = p_sponsor;

  IF v_exists = 0 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Sponsor inexistant');
  END IF;

  -- Première et dernière année
  SELECT MIN(EXTRACT(YEAR FROM Date)),
         MAX(EXTRACT(YEAR FROM Date))
  INTO v_min_annee, v_max_annee
  FROM GAIN
  WHERE NomSponsor = p_sponsor;

  DBMS_OUTPUT.PUT_LINE(
    'Période : '||  v_min_annee||
    ' - '||  v_max_annee
  );

  -- Pour chaque joueur : prime max
  FOR r IN (
    SELECT NomJoueur, MAX(Prime) AS MaxPrime
    FROM GAIN
    WHERE EXTRACT(YEAR FROM Date)
          BETWEEN v_min_annee AND v_max_annee
    GROUP BY NomJoueur
  ) LOOP
    DBMS_OUTPUT.PUT_LINE(
      r.NomJoueur ||  ' → ' || r.MaxPrime
    );
  END LOOP;
END;
/
--Q2
CREATE OR REPLACE PROCEDURE Jouspon(p_sponsor SPONSOR.nom%TYPE) IS
BEGIN
    FOR j IN (
        SELECT DISTINCT NomJoueur
        FROM GAIN
        WHERE NomSponsor = p_sponsor
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(j.NomJoueur);
    END LOOP;
END;
/

--Q3
CREATE or REPLACE PROCEDURE Jouspon(
  p_sponsor IN sponsor.nom%type
)IS
  v_gagne BOOLEAN;
BEGIN
  for j in(
    SELECT nom FROM GAIN
    WHERE NomSponsor = p_sponsor
  )LOOP
    DBMS_OUTPUT.PUT_LINE("joueur : "||j.NomJoueur);
    v_gagne := false;
    for r in(
      SELECT LieuTournoi from rencontre
      WHERE NomGagnant = j.NomJoueur
    )LOOP
      DBMS_OUTPUT.PUT_LINE("Gagnant a  : "|| r.LieuTournoi);
      v_gagne := TRUE;
    END LOOP;

    IF NOT v_gagne THEN
      DBMS_OUTPUT.PUT_LINE('aucun tournoi gangne');
    END if;
    
  END LOOP;
END;
/