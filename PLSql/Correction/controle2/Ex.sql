--Q1
CREATE or REPLACE FUNCTION funct1
RETURN NUMBER
IS
nALL_count NUMBER;
nNot_count NUMBER;
BEGIN
    SELECT count(*) into nALL_count
    FROM event;

    SELECT count(*) into nNot_count
    FROM event
    WHERE status <> 'Approved';

    if nALL_count = 0 THEN
        RAISE_application_error(
            -20001,
            'Aucun evenement!'
        );
    END IF;

    RETURN nNot_count + nALL_count;
END;
/

--Q2
CREATE OR REPLACE PROCEDURE showPlan(
    v_no IN EventPlan.planNo%TYPE
)
IS
    v_count NUMBER;
    v_ev EventPlan.eventNo#%TYPE;
    v_workdate EventPlan.workdate%TYPE;
    v_notes EventPlan.notes%TYPE;
    v_activity EventPlan.activity%TYPE;
    v_empno EventPlan.empNo#%TYPE;
BEGIN
    -- Vérifier si le plan existe
    SELECT COUNT(*) INTO v_count
    FROM EventPlan
    WHERE planNo = v_no;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Ce numero n''existe pas !');
    END IF;

    -- Récupérer les informations de la planification
    SELECT planNo, eventNo#, workdate, notes, activity, empNo#
    INTO v_no, v_ev, v_workdate, v_notes, v_activity, v_empno
    FROM EventPlan
    WHERE planNo = v_no;

    -- Afficher les informations
    DBMS_OUTPUT.PUT_LINE(
        'PlanNo: ' || v_no ||
        ', EventNo: ' || v_ev ||
        ', Workdate: ' || v_workdate ||
        ', Notes: ' || v_notes ||
        ', Activity: ' || v_activity ||
        ', EmpNo: ' || v_empno
    );
END;
/

--Q3
BEGIN
    for r in(
    SELECT evp.planNo
    FROM EventPlan evp, Event ev
    WHERE evp.eventNo = ev.eventNo
    and workdate <> dateheld
    )LOOP
        DBMS_OUTPUT.PUT_LINE(r.planNo);
    END LOOP;

END;
/

--Q4
CREATE OR REPLACE TRIGGER SetDate
BEFORE INSERT OR UPDATE ON EventPlan
FOR EACH ROW
BEGIN
    SELECT dateHeld
    INTO :NEW.workdate
    FROM Event
    WHERE eventNo = :NEW.eventNo;
END;
/
