------------------------EXERCICE1---------------------
--Q1
CREATE TABLE DEPT (
    DEPTNO NUMBER(2) CONSTRAINT pk_dept PRIMARY KEY,
    DNAME  VARCHAR2(20)
        CONSTRAINT chk_dept_dname
        CHECK (UPPER(DNAME) IN ('ACCOUNTING', 'RESEARCH', 'SALES', 'OPERATIONS')),
    LOC    VARCHAR2(20)
);
--Q2
--Q3
CREATE TABLE EMPc as SELECT * FROM scott.emp;
SELECT * FROM EMPC;
--Q4
INSERT INTO EMP(empno, ename, job, mgr, hiredate, sal, comm, deptno) VALUES
(7369, 'Bidon', null, null, null, null, null, null);
-- impossible de le faire il existe deja ce valeur dans un colonne PRIMARY KEY

--Q5
ROLLBACK;

desc user_constraints

--Q6
ALTER TABLE emp 
ADD CONSTRAINT emp_pk PRIMARY key (EMPNO);
--pour fk deja creer
ALTER TABLE EMP
ADD CONSTRAINT fk_emp_dept
FOREIGN KEY (DEPTNO)
REFERENCES DEPT (DEPTNO);

--activer une constraint
ALTER TABLE EMP
ENABLE CONSTRAINT FK_EMP_DEPT;

--Q7
INSERT INTO emp(empno, ename, job, mgr, hiredate, sal, comm, deptno)VALUES
(7369, 'WILSON', 'MANAGER', 7839, TO_DATE('17/11/1991', 'DD/MM/YYYY'), 3500.00, 600.00, 10);
--ne execite pas car deja existe 7369 ce valeur et empno considerer comme PK

INSERT INTO emp(empno, ename, job, mgr, hiredate, sal, comm, deptno)VALUES
(7657, 'WILSON', 'MANAGER', 7839, TO_DATE('17/11/1991', 'DD/MM/YYYY'), 3500.00, 600.00, 50);
--deptno FK => 50 n'exite pas sans la table dept

INSERT INTO emp(empno, ename, job, mgr, hiredate, sal, comm, deptno)VALUES
(7657, 'WILSON', 'MANAGER', 7000, TO_DATE('17/11/1991', 'DD/MM/YYYY'), 3500.00, 600.00, 10);
-- row inserted

INSERT INTO emp(empno, ename, job, mgr, hiredate, sal, comm, deptno)VALUES
(7657, 'WILSON', 'MANAGER', 7839, TO_DATE('17/11/1991', 'DD/MM/YYYY'), 3500.00, 600.00, 10);
--mgr = 7657 doit exist dans empno

--Q8
commit;


------------------------EXERCICE2-------------------------
--Q1
UPDATE DEPT set loc = 'PITTSBURGH'
WHERE DNAME = 'SALES';

--Q2
UPDATE emp set sal = sal*0.10
where comm > sal * 0.50
and job = 'SALESMAN';

--Q3
UPDATE EMP set comm = (select avg(comm)
                     from emp
                     where comm is not null) 
WHERE HIREDATE < to_date('01/01/1982', 'DD/MM/YYYY')
and comm is not null;

--Q4
ROLLBACK;

--Q5
delete FROM DEPT
where deptno = 20;
--on ne peux pas supprimer DEPTNO 20 si des employe 
--y sont encore lies, sauf si on gere les dependances.

--------------------------EXERCICE3---------------------
--Q1
CREATE TABLE departement(
    id NUMBER(2) CONSTRAINT id_pk PRIMARY KEY,
    name VARCHAR2(25)
);

--Q2
INSERT INTO DEPARTEMENT (ID, NAME)
SELECT DEPTNO, DNAME
FROM DEPT;

--Q3
CREATE table employee(
    id NUMBER(2) PRIMARY KEY,
    last_name VARCHAR2(25),
    first_name VARCHAR2(25),
    dept_id NUMBER(2),
    FOREIGN KEY (dept_id) REFERENCES dept(DEPTNO)
);
--verfication
SELECT table_name 
FROM user_tables;

--Q4
ALTER TABLE employee
MODIFY last_name VARCHAR2(50)
MODIFY id NUMBER(7);

--Q5
SELECT TABLE_NAME
FROM USER_TABLES
WHERE TABLE_NAME IN ('DEPARTEMENT', 'EMPLOYEE');

--Q6
CREATE TABLE EMPLOYEE2 AS
SELECT empno as id,
       ename as LAST_NAME,
       ename as FIRST_NAME,
       deptno as DEP_ID
FROM EMP;

--Q7
DROP TABLE employee;

--Q8
RENAME EMPLOYEE2 to employee;

--Q9
COMMENT ON TABLE departement IS 'Table contenant les informations des départements';
COMMENT ON TABLE EMPLOYEE IS 'Table contenant les informations des employés';

--verfication
DESCRIBE departement

SELECT comments
FROM user_tab_comments
WHERE table_name = 'DEPARTEMENT';

-------------------------EXERCICE4--------------------------------
--Q1
alter table employee 
add constraint id_pk PRIMARY key (id)
enable;

--Q2
--verifier que id deja un pk dans la table departement
SELECT cols.column_name, cons.constraint_name, cons.constraint_type
FROM user_constraints cons
JOIN user_cons_columns cols
  ON cons.constraint_name = cols.constraint_name
WHERE cons.table_name = 'DEPARTEMENT'
  AND cons.constraint_type = 'P';

--Q3
ALTER table employee
add constraint dep_id_fk FOREIGN key (DEP_ID) REFERENCES departement(id)

--Q4
select table_name, constraint_name , constraint_type, status
from user_constraints
where table_name in ('EMPLOYEE', 'DEPARTEMENT');

--Q5
SELECT object_name, object_type
FROM user_objects;

--Q6
--si il y'a de temps
alter table employee
add salary NUMBER(7);

select * from EMPLOYEE;
--------------------------EXERCICE5---------------------------
--Q1

--Une séquence est un objet qui sert à générer automatiquement des nombres uniques, 
--souvent utilisés pour remplir des colonnes de type ID ou clé primaire.
--Un point de départ (START WITH)
--Un incrément (INCREMENT BY)
--Des limites (MINVALUE, MAXVALUE)
--Et parfois si elle boucle ou pas (CYCLE ou NOCYCLE)

CREATE SEQUENCE dept_id_seq
start WITH 60
INCREMENT by 10
MAXVALUE 200
NOCYCLE
NOCACHE; -- evite de stocker les val en memoire cache(plus lent)

--Q2
SELECT sequence_name,
        max_value,
        increment_by,
        last_number
FROM USER_SEQUENCES;

--Q3
--saisie par user le nom de departement
ACCEPT name PROMPT 'Entrer le nom du département : '

INSERT INTO DEPARTEMENT (ID, NAME)
VALUES (DEPT_ID_SEQ.NEXTVAL, '&name');

select * from DEPARTEMENT;

--supprimer une ligne d'une table
DELETE FROM departement
WHERE id = 60;

--Q4
select * from EMPLOYEE;

CREATE INDEX dep_id_index
on employee(dep_id);

--Q5
SELECT index_name,
       table_name,
       uniqueness
FROM user_indexes;

