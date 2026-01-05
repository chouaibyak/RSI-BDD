--Excercice 2
--Q1
CREATE OR REPLACE PROCEDURE secure_dml IS
    v_day  VARCHAR2(10);
    v_time NUMBER;
BEGIN
   
    v_day := TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH');
    v_time := TO_NUMBER(TO_CHAR(SYSDATE, 'HH24MI'));

    IF v_day NOT IN ('MON','TUE','WED','THU','FRI')
       OR v_time < 845        
       OR v_time > 1730     
    THEN
        RAISE_APPLICATION_ERROR(
            -20050,
            'You may only make data changes during normal office hours.'
        );
    END IF;
END secure_dml;
/



--Q2
CREATE OR REPLACE TRIGGER trg_modif
BEFORE INSERT ON product
BEGIN
    secure_dml;
END;
/

--il faut crrer un nv user car oracl ne donne pas permission au trigger pour SYS
-- CREATE USER chouaib IDENTIFIED BY chouaib;
-- GRANT CONNECT, RESOURCE TO chouaib;

-- Essai d'insertion
INSERT INTO product(product_id, description) VALUES (1, 'Produit Test');


--Q3
CREATE OR REPLACE PROCEDURE UPD_COMM(
    p_cust_id   IN CUSTOMER.cust_id%TYPE,
    p_old_total IN NUMBER,
    p_new_total IN NUMBER
) IS
    v_empno EMP.empno%TYPE;
    v_diff  NUMBER;
BEGIN
    -- Trouver le vendeur du client
    SELECT empno INTO v_empno
    FROM CUSTOMER
    WHERE cust_id = p_cust_id;

    -- Différence de commande
    v_diff := p_new_total - p_old_total;

    -- Mise à jour de la commission (5 %)
    UPDATE EMP
    SET comm = NVL(comm, 0) + (v_diff * 0.05)
    WHERE empno = v_empno;
END UPD_COMM;
/

--Q3
CREATE OR REPLACE TRIGGER TRG_ORD_COMM
AFTER INSERT OR UPDATE ON ORD
FOR EACH ROW
BEGIN
    UPD_COMM(
        :NEW.cust_id,
        NVL(:OLD.total, 0),
        :NEW.total
    );
END;
/

--c
BEGIN
    ITEM_PACK.ADD_ITEM(610, 100, 2);
    ITEM_PACK.UPD_ITEM(610, 100, 3);
END;
/


--d
SELECT ename, comm
FROM emp
WHERE ename = 'WARD';
