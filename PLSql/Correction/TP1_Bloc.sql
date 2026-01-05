--Partie 1
--Q1

SET SERVEROUTPUT ON

BEGIN
    DBMS_OUTPUT.PUT_LINE('G_MESSAGE');
    DBMS_OUTPUT.PUT_LINE('---------');
    DBMS_OUTPUT.PUT_LINE('Mon bloc PL/SQL marche');
END;
/

--Deuxieme methode
VARIABLE G_MESSAGE VARCHAR2(20)
DECLARE
v_msg VARCHAR2(20);
BEGIN
    v_msg := ' sndala nadia ';
    :G_MESSAGE := v_msg;
END;
/
PRINT G_MESSAGE
SELECT * from PRODUCT
WHERE DESCRIPTION = :G_MESSAGE;


--Q2
SET SERVEROUTPUT ON
VARIABLE G_CHAR VARCHAR2(42)
VARIABLE G_NUM  NUMBER
DECLARE
    V_CHAR VARCHAR2(42);
    V_NUM NUMBER;
BEGIN
    V_CHAR := '42 is the answer';
    V_NUM := 42; 

    :G_CHAR := V_CHAR;
    :G_NUM := TO_NUMBER(SUBSTR(V_CHAR,1,2));

END;
/
PRINT G_CHAR
PRINT G_NUM

--Partie2
--Q1
--a
SET SERVEROUTPUT ON

DECLARE
    v_num1 NUMBER;
    v_num2 NUMBER;
    v_Result NUMBER;
BEGIN
    v_num1 := TO_NUMBER('&Enter_first_number');
    v_num2 := TO_NUMBER('&Enter_second_number');

    v_Result := (v_num1 / v_num2) + v_num2;

    DBMS_OUTPUT.PUT_LINE(v_Result);
    DBMS_OUTPUT.PUT_LINE('PL/SQL procedure successfully completed');
END;
/

--b
SET SERVEROUTPUT ON

VARIABLE G_RESULT NUMBER

DECLARE
    v_num1 NUMBER;
    v_num2 NUMBER;
    v_Result NUMBER;
BEGIN
    v_num1 := TO_NUMBER('&Enter_first_number');
    v_num2 := TO_NUMBER('&Enter_second_number');

    v_Result := (v_num1 / v_num2) + v_num2;

    :G_RESULT := v_Result;
    DBMS_OUTPUT.PUT_LINE('PL/SQL procedure successfully completed');
END;
/
PRINT G_RESULT

-- Partie 3
SET SERVEROUTPUT ON
VARIABLE G_MAX_DEPTNO NUMBER

DECLARE
    v_deptno dept.DEPTNO%TYPE;
BEGIN
    SELECT MAX(DEPTNO) INTO v_deptno FROM dept;
    :G_MAX_DEPTNO := v_deptno;
END;
/
PRINT G_MAX_DEPTNO


-- Q2
SET SERVEROUTPUT ON

DECLARE 
    d_num NUMBER;
    d_nom VARCHAR2(50);
BEGIN
    
    d_num := :G_MAX_DEPTNO + 10;
    d_nom := '&DEPT_NAME';

    -- Insertion du nouveau département
    INSERT INTO dept(DEPTNO, DNAME, LOC)
    VALUES(d_num, d_nom, NULL);
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('New department inserted with DEPTNO = ' || d_num);
END;
/
