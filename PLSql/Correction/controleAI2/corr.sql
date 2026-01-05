--Q1
CREATE or REPLACE TRIGGER tg_valid_note 
BEFORE INSERT on note
FOR EACH ROW
BEGIN
    IF :new.note_obtenue>20 or :new.note_obtenue<0 THEN
        RAISE_application_error(
            -20001,
            'entrer une note convenable'
        );
    END IF;
END;

--Q2
create OR REPLACE TRIGGER tg_tr
AFTER INSERT on note
FOR EACH ROW
DECLARE
v_count NUMBER;
BEGIN
    SELECT COUNT(*) into v_count
    FROM track_note
    WHERE mat_id = :new.mat_id;

    if v_count = 0 THEN
        INSERT INTO track_note(mat_id, nb_notes)
        VALUES(:new.mat_id, 1);
    ELSE
        update track_note set nb_notes = nb_notes+1
        WHERE mat_id = :new.mat_id;
    END if;
END;
/

--Q3
CREATE or REPLACE FUNCTION f_moy_etudiant(
    v_idEtud in etudiant.etu_id%TYPE
)RETURN NUMBER
IS
v_somme_ponderee NUMBER;
v_somme_coef NUMBER;
BEGIN
    v_somme_ponderee := 0;
    v_somme_coef := 0;
    
    for r in(
        SELECT m.coefficient, n.note_obtenue from matiere m , note n 
        WHERE n.etu_id = v_idEtud
        and n.mat_id = m.mat_id
    )LOOP
        v_somme_ponderee := v_somme_ponderee + (r.coefficient * r.note_obtenue);
        v_somme_coef := v_somme_coef+r.coefficient;
    END LOOP;

    IF v_somme_coef = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Cet étudiant n’a aucune note.');
    END IF;

    RETURN v_somme_ponderee/v_somme_coef;
END;

--Q4
CREATE or REPLACE PROCEDURE p_liste_notes_etudiant(
    v_idEtud in etudiant.etu_id%TYPE
)IS
BEGIN
    for r in(
        select mat_nom, note_obtenue 
        FROM matiere m, note n 
        where etu_id = v_idEtud
        and n.mat_id = m.mat_id
    )LOOP
        DBMS_OUTPUT.PUT_LINE('matiere : '||r.mat_nom ||'note : '||r.note_obtenue);
    END LOOP;
END;
/

--Q5
VARIABLE G_MOY NUMBER;
CREATE or REPLACE PROCEDURE p_moy_total_etudiant(
    v_idEtud in etudiant.etu_id%TYPE
)IS
v_moyenne NUMBER;
BEGIN
    SELECT sum(n.note_obtenue*m.coefficient)/sum(m.coefficient)
    into v_moyenne
    FROM note n , matiere m 
    WHERE etud_id = v_idEtud
    and n.mat_id = m.mat_id;

    :G_MOY := v_moyenne;
END;
/
EXEC p_moy_total_etudiant(101);
PRINT G_MOY;

--Q7
ACCEPT nom_etud CHAR PROMPT 'Entrez le nom de l''étudiant : '

DECLARE
    v_idEtud etudiant.etu_id%TYPE;
BEGIN
    SELECT etu_id INTO v_idEtud
    FROM etudiant
    WHERE nom = '&nom_etud';

    p_moy_total_etudiant(v_idEtud);
END;
/

PRINT G_MOY;


        

