--Exercice1
--Q1
CREATE OR REPLACE PROCEDURE ADD_PROD(
    p_id IN product.product_id%TYPE,
    p_desc IN product.description%TYPE
) is
    v_count NUMBER;
BEGIN
    SELECT count(*) into v_count from product
    where product_id = p_id;

    if v_count>0 then
        DBMS_OUTPUT.PUT_LINE('produit avec id ' || p_id ||' deja existe');
    else
        INSERT INTO product 
        VALUES(p_id, p_desc);
        COMMIT; 
    END if;

END;
/ 

BEGIN
    ADD_PROD(383, 'sndala nadia');
END;
/


--Q2
CREATE OR REPLACE PROCEDURE UPD_PROD(
    p_id IN product.product_id%TYPE,
    p_desc IN product.description%TYPE
)IS
    BEGIN
        UPDATE PRODUCT SET DESCRIPTION = p_desc
        WHERE PRODUCT_ID = p_id;
        COMMIT;
-- SQL%ROWCOUNT :indique le nombre de lignes affectées par la dernière
-- instruction DML (INSERT, UPDATE, DELETE, MERGE).
        if SQL%ROWCOUNT = 0 THEN 
            DBMS_OUTPUT.PUT_LINE('aucun modif a affectuer! '); 
        ELSE    
            DBMS_OUTPUT.PUT_LINE('modif ave"c success! '); 
        end if;

    EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur lors de la mise à jour : ' || SQLERRM);

    END;
/

SELECT * FROM PRODUCT;

BEGIN
    UPD_PROD(1, 'redmi note 8');
END;
/

--Q3
CREATE OR REPLACE PROCEDURE DEL_PROD(
    p_id IN product.product_id%type
)IS
    BEGIN
        DELETE FROM PRODUCT
        WHERE PRODUCT_ID = p_id;
        COMMIT;
        if SQL%ROWCOUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('aucun modif effectue!');
        else 
            DBMS_OUTPUT.PUT_LINE('modif avec success!');
        end if;
    EXCEPTION 
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erreur lors de la suppression : ' || SQLERRM);
    END;
/

BEGIN 
    DEL_PROD(100860);
END;
/

--Q4

VARIABLE G_SAL NUMBER
VARIABLE G_JOB VARCHAR2

CREATE or REPLACE PROCEDURE QUERY_EMP(
    v_emp IN emp.empno%TYPE,
    v_sal OUT emp.sal%TYPE,
    v_job OUT emp.job%TYPE
)IS
BEGIN
    SELECT job, sal into v_job, v_sal from emp
    WHERE empno = v_emp;
END;
/

BEGIN
    QUERY_EMP(7369, :G_SAL, :G_JOB);
END;
/
PRINT G_JOB
PRINT G_SAL

--Exercice2
--Q1

CREATE OR REPLACE FUNCTION Q_PROD(
    v_emp IN product.product_id%TYPE
)RETURN product.description%TYPE
IS
v_desc product.description%TYPE;
BEGIN
    SELECT description into v_desc FROM product 
    WHERE product_id = v_emp;
    RETURN v_desc;
END;
/
VARIABLE G_DESC VARCHAR2(20)

BEGIN
    :G_DESC := Q_PROD(383);
END;
/
PRINT G_DESC

--Q2
CREATE OR REPLACE FUNCTION ANNUAL_COMP(
    p_sal  IN emp.sal%TYPE,
    p_comm IN emp.comm%TYPE
) RETURN NUMBER
IS
    v_sal  NUMBER;
    v_comm NUMBER;
BEGIN
    v_sal  := NVL(p_sal, 0);
    v_comm := NVL(p_comm, 0);

    RETURN (v_sal * 12) + v_comm;
END;
/

DECLARE
v_res emp.SAL%TYPE;
BEGIN
    v_res := ANNUAL_COMP(5000, 200);
    DBMS_OUTPUT.PUT_LINE('resultat = '|| v_res);
END;
/

SELECT empno, ename, sal, comm, ANNUAL_COMP(sal, comm) AS annual_salary
FROM emp;

--Q3
--a) VALID_DEPTNO 
CREATE OR REPLACE FUNCTION VALID_DEPTNO(
    v_dept IN dept.deptno%TYPE
)RETURN boolean
IS
v_dummy dept.DEPTNO%TYPE;
BEGIN
    SELECT deptno INTO v_dummy FROM DEPT
    WHERE deptno = v_dept;
    RETURN true;
Exception
    WHEN no_data_found THEN
        return false;
END;
/
SELECT * FROM emp;

--creation de sequende
CREATE SEQUENCE SEQ_EMPNO
START WITH 7900
INCREMENT BY 1
NOCACHE
NOCYCLE;
/

--b Procedure NEW_EMP
CREATE OR REPLACE PROCEDURE NEW_EMP(
    v_ename    IN emp.ename%TYPE,
    v_job      IN emp.job%TYPE DEFAULT 'SALESMAN',
    v_mgr      IN emp.mgr%TYPE DEFAULT 7839,
    v_hiredate IN emp.hiredate%TYPE DEFAULT SYSDATE,
    v_sal      IN emp.sal%TYPE DEFAULT 1000,
    v_comm     IN emp.comm%TYPE DEFAULT 0,
    v_deptno   IN emp.deptno%TYPE DEFAULT 30
)IS
v_empno emp.EMPNO%TYPE;
BEGIN
    SELECT SEQ_EMPNO.nextVal into v_empno from dual;

    if VALID_DEPTNO(v_deptno) THEN
        INSERT INTO emp(empno, ename, job, mgr, hiredate, sal, comm, deptno) 
        VALUES(v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno);
        COMMIT;
    ELSE
        DBMS_OUTPUT.PUT_LINE('la valeur de deptno : '||v_deptno||' n existe pas dans la table dept !!');
    END IF;
END;
/

--Ecercice3
--Q1
--specification
CREATE OR REPLACE PACKAGE PROD_PACK IS
    PROCEDURE ADD_PROD(
        p_id IN product.product_id%TYPE,
        p_desc IN product.description%TYPE
    );

    PROCEDURE UPD_PROD(
        p_id IN product.product_id%TYPE,
        p_desc IN product.description%TYPE
    );

    PROCEDURE DEL_PROD(
        p_id IN product.product_id%type
    );

    FUNCTION Q_PROD(
        v_emp IN product.product_id%TYPE
    ) return product.description%TYPE;

END PROD_PACK;
/
--body
CREATE OR REPLACE PACKAGE BODY PROD_PACK IS

    PROCEDURE ADD_PROD(
        p_id IN product.product_id%TYPE,
        p_desc IN product.description%TYPE
    ) IS
        v_count NUMBER;
    BEGIN
        SELECT count(*) INTO v_count FROM product
        WHERE product_id = p_id;

        IF v_count > 0 THEN
            DBMS_OUTPUT.PUT_LINE('Produit avec id ' || p_id || ' deja existe');
        ELSE
            INSERT INTO product(product_id, description) 
            VALUES(p_id, p_desc);
            COMMIT; 
        END IF;

    END ADD_PROD;

    PROCEDURE UPD_PROD(
        p_id IN product.product_id%TYPE,
        p_desc IN product.description%TYPE
    ) IS
    BEGIN
        UPDATE product
        SET description = p_desc
        WHERE product_id = p_id;

        IF SQL%ROWCOUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Aucune modification effectuée !');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Modification effectuée avec succès !');
        END IF;
    END UPD_PROD;

    PROCEDURE DEL_PROD(
        p_id IN product.product_id%TYPE
    ) IS
    BEGIN
        DELETE FROM product
        WHERE product_id = p_id;

        IF SQL%ROWCOUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Aucune suppression effectuée !');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Suppression effectuée avec succès !');
        END IF;

    EXCEPTION 
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erreur lors de la suppression : ' || SQLERRM);
    END DEL_PROD;

    FUNCTION Q_PROD(
        v_id IN product.product_id%TYPE
    ) RETURN product.description%TYPE IS
        v_desc product.description%TYPE;
    BEGIN
        SELECT description INTO v_desc
        FROM product
        WHERE product_id = v_id;

        RETURN v_desc;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 'Produit non trouvé';
    END Q_PROD;

END PROD_PACK;
/

--utilisation
-- Ajouter un produit
BEGIN
    PROD_PACK.ADD_PROD(101, 'Produit Test');
END;
/

-- Mettre à jour un produit
BEGIN
    PROD_PACK.UPD_PROD(101, 'Produit Modifié');
END;
/

-- Supprimer un produit
BEGIN
    PROD_PACK.DEL_PROD(101);
END;
/

-- Vérifier un produit
DECLARE
    v_desc product.description%TYPE;
BEGIN
    v_desc := PROD_PACK.Q_PROD(101);
    DBMS_OUTPUT.PUT_LINE('Description : ' || v_desc);
END;
/

--Q2
CREATE OR REPLACE PACKAGE EMP_PACK IS
    PROCEDURE NEW_EMP(
        v_ename    IN emp.ename%TYPE,
        v_job      IN emp.job%TYPE DEFAULT 'SALESMAN',
        v_mgr      IN emp.mgr%TYPE DEFAULT 7839,
        v_hiredate IN emp.hiredate%TYPE DEFAULT SYSDATE,
        v_sal      IN emp.sal%TYPE DEFAULT 1000,
        v_comm     IN emp.comm%TYPE DEFAULT 0,
        v_deptno   IN emp.deptno%TYPE DEFAULT 30
    );
END EMP_PACK;
/

CREATE OR REPLACE PACKAGE BODY EMP_PACK IS

    -- fonction privée (déclarée avant utilisation)
    FUNCTION VALID_DEPTNO(
        v_dept IN dept.deptno%TYPE
    ) RETURN BOOLEAN IS
        v_dummy dept.deptno%TYPE;
    BEGIN
        SELECT deptno INTO v_dummy FROM dept
        WHERE deptno = v_dept;
        RETURN TRUE;
    EXCEPTION
        WHEN no_data_found THEN
            RETURN FALSE;
    END VALID_DEPTNO;

    -- procédure publique
    PROCEDURE NEW_EMP(
        v_ename    IN emp.ename%TYPE,
        v_job      IN emp.job%TYPE DEFAULT 'SALESMAN',
        v_mgr      IN emp.mgr%TYPE DEFAULT 7839,
        v_hiredate IN emp.hiredate%TYPE DEFAULT SYSDATE,
        v_sal      IN emp.sal%TYPE DEFAULT 1000,
        v_comm     IN emp.comm%TYPE DEFAULT 0,
        v_deptno   IN emp.deptno%TYPE DEFAULT 30
    ) IS
        v_empno emp.empno%TYPE;
    BEGIN
        SELECT SEQ_EMPNO.NEXTVAL INTO v_empno FROM dual;

        IF VALID_DEPTNO(v_deptno) THEN
            INSERT INTO emp(empno, ename, job, mgr, hiredate, sal, comm, deptno) 
            VALUES(v_empno, v_ename, v_job, v_mgr, v_hiredate, v_sal, v_comm, v_deptno);
            COMMIT;
        ELSE
            DBMS_OUTPUT.PUT_LINE('La valeur de deptno : ' || v_deptno || ' n existe pas dans la table dept !!');
        END IF;
    END NEW_EMP;

END EMP_PACK;
/



--appel 
BEGIN
    EMP_PACK.NEW_EMP('harris', v_deptno => 30);
END;
/

--Q3

create or replace package CHK_PACK is
    procedure CHK_HIREDATE(v_hiredate in emp.hiredate%type);

    procedure CHK_DEPT_MGR(
        v_empno in emp.empno%type,
        v_mgr in emp.mgr%type
    );
end CHK_PACK;
/

CREATE OR REPLACE PACKAGE BODY CHK_PACK IS

    -- Procédure CHK_HIREDATE
    PROCEDURE CHK_HIREDATE(p_hiredate IN DATE) IS
    BEGIN
        IF p_hiredate IS NULL THEN
            DBMS_OUTPUT.PUT_LINE('Erreur : date non renseignée !');
        ELSIF p_hiredate < ADD_MONTHS(SYSDATE, -12*50) OR p_hiredate > ADD_MONTHS(SYSDATE, 3) THEN
            DBMS_OUTPUT.PUT_LINE('Date d''embauche hors plage autorisée.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Date d''embauche valide.');
        END IF;
    END CHK_HIREDATE;

    -- Procédure CHK_DEPT_MGR
    PROCEDURE CHK_DEPT_MGR(p_empno IN emp.empno%TYPE, p_mgrno IN emp.empno%TYPE) IS
        v_emp_dept emp.deptno%TYPE;
        v_mgr_dept emp.deptno%TYPE;
        v_mgr_job  emp.job%TYPE;
    BEGIN
        -- Récupération du département de l'employé
        SELECT deptno INTO v_emp_dept FROM emp WHERE empno = p_empno;

        -- Récupération du département et du poste du manager
        SELECT deptno, job INTO v_mgr_dept, v_mgr_job FROM emp WHERE empno = p_mgrno;

        -- Vérification
        IF v_emp_dept != v_mgr_dept THEN
            DBMS_OUTPUT.PUT_LINE('Erreur : employé et manager ne sont pas dans le même département.');
        ELSIF UPPER(v_mgr_job) != 'MANAGER' THEN
            DBMS_OUTPUT.PUT_LINE('Erreur : le manager n''a pas le poste MANAGER.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Vérification OK : employé et manager corrects.');
        END IF;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('Erreur : employé ou manager inexistant.');
    END CHK_DEPT_MGR;

END CHK_PACK;
/