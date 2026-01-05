--Q1
CREATE or REPLACE PACKAGE pack as
FUNCTION NBR_CLIENT_AB;
PROCEDURE TYPE_ABB(v_nomcl client.CL_NOM%TYPE);
END;

CREATE OR REPLACE PACKAGE body pack as
    --fonction
    FUNCTION NBR_CLIENT_AB
    RETURN NUMBER
    IS
    v_nbr NUMBER;
    BEGIN
        SELECT count(*) into v_nbr
        from client c, magazine m, abonnement a
        WHERE m.MAG_NOM = 'Vogue'
        AND m.START_DATE = to_date('01/08/2010', 'DD/MM/YYYY')
        AND c.CL_VILLE = 'settat'
        AND c.CL_ID = a.CL_ID
        AND m.MAG_ID = a.MAG_ID;

        if v_nbr = 0 THEN
        RAISE_APPLICATION_ERROR(
                -20001,
                'aucun personne trouver'
            );
        END IF;

        RETURN v_nbr;
            
    END;

    --Procedure
    PROCEDURE TYPE_ABB(
        v_nomcl IN client.CL_NOM%TYPE,
        v_type_abb OUT magazine.TYPE_ABONNEMENT%TYPE
    )
    IS
    v_idCL client.CL_ID%TYPE;
    BEGIN
        SELECT CL_ID into v_idv_idCL
        from client
        WHERE CL_NOM = v_nomcl;

        SELECT TYPE_ABONNEMENT into v_type_abb
        from abonnement a, magazine m
        WHERE a.CL_ID = v_idCL
        AND a.MAG_ID = m.MAG_ID;
    END;
  
END;

DECLARE
v_type magazine.TYPE_ABONNEMENT%TYPE;
BEGIN
    pack.TYPE_ABB('salah', typeabb);
    DBMS_OUT_PUT.PUT_LINE(typeabb);
END;

 --Q2
CREATE or replace TRIGGER tg_nbr_ab
AFTER INSERT on abonnement
For EACH ROW
DECLARE
    v_count NUMBER;
    v_MAG_NOM magazine.MAG_NOM%TYPE;
BEGIN
    v_count := pack.NBR_CLIENT_AB;

    SELECT MAG_NOM into v_MAG_NOM
    FROM magazine
    WHERE MAG_ID = :new.MAG_ID;

    UPDATE track_abonnement set nb_abonn = v_count
    WHERE MAG_NOM = v_MAG_NOM;
END;