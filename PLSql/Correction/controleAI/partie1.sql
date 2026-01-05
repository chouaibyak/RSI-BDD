--Q1
CREATE or REPLACE FUNCTION nbr_client_livre(
    v_titre in livre.liv_titre%TYPE
)RETURN NUMBER IS
v_nbrcl NUMBER;
BEGIN

    SELECT COUNT(*) into v_nbrcl FROM client c, livre l, abonnement a 
    WHERE l.liv_titre = v_titre
    AND a.cl_id = c.cl_id
    and a.liv_id = a.liv_id
    and c.cl_ville = 'casablanca'
    and a.date_debut > TO_DATE('01/01/2022', 'DD/MM/YYY');

    if v_nbrcl = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'il existe aucun client de casa prendre ce livre!'
        );
    END if;

    RETURN v_nbrcl;

END;
/

--Q2
CREATE or REPLACE PROCEDURE type_abonnement_client(
    v_nomcl in client.cl_nom%TYPE
)IS
v_nbrcl NUMBER;
BEGIN
    SELECT count(*) into v_nbrcl from client
    WHERE cl_nom = v_nomcl;

    if v_nbrcl = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'aucun client trouver!'
        );
    END IF;

    for r in (
        SELECT l.type_livre from livre l, client c, abonnement a
        WHERE a.cl_id = c.cl_id
        and a.liv_id = l.liv_id
        and cl_nom = v_nomcl
    )LOOP
    DBMS_OUTPUT.PUT_LINE('type livre de client '|| v_nomcl || 'est : '|| r.type_livre);
    END LOOP;

    if v_nbrcl = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'aucun client trouver!'
        );
    END IF;
END;
/

