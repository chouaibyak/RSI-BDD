--Q1
CREATE or REPLACE PACKAGE pack_bibliotheque AS
    FUNCTION nbr_client_livre(v_titre in livre.liv_titre%TYPE)
    RETURN NUMBER;

    PROCEDURE type_abonnement_client(
        v_nomcl in client.cl_nom%TYPE
    );

    PROCEDURE montant_total_client(
        v_idcl in client.cl_id%TYPE
    );
END;

CREATE OR REPLACE PACKAGE BODY pack_bibliotheque AS
    --pour fct et procedure  sont la meme que question 1

    PROCEDURE montant_total_client(
        v_idcl in client.cl_id%TYPE
    )IS
    v_somme NUMBER;
    BEGIN
        SELECT nvl(l.sum(prix), 0) into v_somme
        FROM abonnement a, livre l 
        WHERE a.liv_id = l.liv_id
        and a.cl_id = v_idcl;

        DBMS_OUTPUT.PUT_LINE(
            'Montant total des abonnements : ' || v_somme
        );
    END;
END;
/