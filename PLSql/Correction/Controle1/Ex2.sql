create or REPLACE TRIGGER tg_par 
BEFORE INSERT on partition
FOR EACH ROW
DECLARE
    v_capacite disque.capacite%TYPE;
    v_total NUMBER;
BEGIN
    SELECT capacite
    into v_capacite
    FROM disque
    WHERE nomDisque = :New.nomDisque;

    -- somme des partitions existantes
    SELECT NVL(SUM(taille), 0)
    INTO v_total
    FROM partition
    WHERE nomDisque = :NEW.nomDisque;

    v_total := v_total + :NEW.taille;

    IF v_total > v_capacite THEN
    RAISE_application_error(
        -20001,
        'Taille de partition plus grand que disque'
    );
    end IF;
END;
/

    