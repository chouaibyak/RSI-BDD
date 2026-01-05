CREATE OR REPLACE TRIGGER tg_track_abonnement
AFTER INSERT ON abonnement
FOR EACH ROW
DECLARE
    v_count NUMBER;
    v_titre livre.liv_titre%TYPE;
BEGIN
    -- Récupérer le titre du livre inséré
    SELECT liv_titre
    INTO v_titre
    FROM livre
    WHERE liv_id = :NEW.liv_id;

    -- Vérifier si le livre existe déjà dans TRACK_ABONNEMENT
    SELECT COUNT(*)
    INTO v_count
    FROM track_abonnement
    WHERE liv_titre = v_titre;

    IF v_count = 0 THEN
        INSERT INTO track_abonnement(liv_titre, nb_abonn)
        VALUES (v_titre, 1);
    ELSE
        UPDATE track_abonnement
        SET nb_abonn = nb_abonn + 1
        WHERE liv_titre = v_titre;
    END IF;
END;
/

--Q2
CREATE OR REPLACE TRIGGER tg_verif_date
BEFORE INSERT ON abonnement
FOR EACH ROW
BEGIN
    IF :NEW.date_fin <= :NEW.date_debut THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'La date de fin doit être supérieure à la date de début'
        );
    END IF;
END;
/
