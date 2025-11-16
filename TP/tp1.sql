--pour ovrire bdd
--sqlplus / as sysdba;
ALTER PLUGGABLE DATABASE ALL OPEN;
--donner le quota a l'utilisateur
ALTER USER nom_utilisateur QUOTA UNLIMITED ON users;

-- Creation de la table DEPT
CREATE TABLE DEPT (
    DEPTNO NUMBER(2) PRIMARY KEY,
    DNAME VARCHAR2(14),
    LOC VARCHAR2(13)
);

-- Creation de la table EMP
CREATE TABLE EMP (
    EMPNO NUMBER(4) PRIMARY KEY,
    ENAME VARCHAR2(10),
    JOB VARCHAR2(9),
    MGR NUMBER(4),
    HIREDATE DATE,
    SAL NUMBER(7,2),
    COMM NUMBER(7,2),
    DEPTNO NUMBER(2),
    FOREIGN KEY (DEPTNO) REFERENCES DEPT(DEPTNO)
);
-- Insertion des departements
INSERT INTO DEPT (DEPTNO, DNAME, LOC) VALUES (10, 'ACCOUNTING', 'NEW-YORK');
INSERT INTO DEPT (DEPTNO, DNAME, LOC) VALUES (20, 'RESEARCH', 'DALLAS');
INSERT INTO DEPT (DEPTNO, DNAME, LOC) VALUES (30, 'SALES', 'CHICAGO');

-- Insertion des employés
INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7369, 'SMITH', 'CLERK', 7902, TO_DATE('17/12/1980', 'DD/MM/YYYY'), 800.00, NULL, 20);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7499, 'ALLEN', 'SALESMAN', 7698, TO_DATE('20/02/1981', 'DD/MM/YYYY'), 1600.00, 300.00, 30);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7521, 'WARD', 'SALESMAN', 7698, TO_DATE('22/02/1981', 'DD/MM/YYYY'), 1250.00, 500.00, 30);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7566, 'JONES', 'MANAGER', 7839, TO_DATE('02/04/1981', 'DD/MM/YYYY'), 2975.00, NULL, 20);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7654, 'MARTIN', 'SALESMAN', 7698, TO_DATE('28/09/1981', 'DD/MM/YYYY'), 1250.00, 1400.00, 30);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7698, 'BLAKE', 'MANAGER', 7839, TO_DATE('01/05/1981', 'DD/MM/YYYY'), 2850.00, NULL, 30);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7782, 'CLARK', 'MANAGER', 7839, TO_DATE('09/06/1981', 'DD/MM/YYYY'), 2450.00, NULL, 10);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7788, 'SCOTT', 'ANALYST', 7566, TO_DATE('09/11/1981', 'DD/MM/YYYY'), 3000.00, NULL, 20);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7839, 'KING', 'PRESIDENT', NULL, TO_DATE('17/11/1981', 'DD/MM/YYYY'), 5000.00, NULL, 10);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7844, 'TURNER', 'SALESMAN', 7698, TO_DATE('08/09/1981', 'DD/MM/YYYY'), 1500.00, 0.00, 30);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7876, 'ADAMS', 'CLERK', 7788, TO_DATE('23/09/1981', 'DD/MM/YYYY'), 1100.00, NULL, 20);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7900, 'JAMES', 'CLERK', 7698, TO_DATE('03/12/1981', 'DD/MM/YYYY'), 950.00, NULL, 30);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7902, 'FORD', 'ANALYST', 7566, TO_DATE('03/12/1981', 'DD/MM/YYYY'), 3000.00, NULL, 20);

INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES 
(7934, 'MILLER', 'CLERK', 7782, TO_DATE('23/01/1982', 'DD/MM/YYYY'), 1300.00, NULL, 10);

------------------EXERCICE 01-----------------------
--Q1
SELECT ename, sal, comm, (sal + nvl(comm, 0))as total
FROM emp 
WHERE job = 'SALESMAN';

----------------modification des ligne ----------------
UPDATE emp SET job = 'ALESMAN'
WHERE ename = 'TURNER';

UPDATE emp SET job = 'RESIDENT'
WHERE ename = 'KING';
--------------------------------------------------------

--Q2
select ename, (nvl(comm, 0)/sal) as ratio
from emp
order by ratio desc;

--Q3
select ename 
from emp 
where comm < (sal * 0.25);

--Q4
select COUNT(*) as nbr_empl
from EMP
where DEPTNO = 10;

--Q5
select COUNT(*) as nbr_emp
from EMP
where comm is not null;

--Q6
SELECT COUNT(distinct job) as nbr_job
from emp;

--Q7
select job, avg(SAL) as moyenne
from emp
GROUP BY job; --regroupe les employes pr type de poste

--Q8
select dname, SUM(sal) as totale_sal
from emp, DEPT
where emp.DEPTNO = DEPT.DEPTNO
and dname = 'SALES'
GROUP by dname;

--Q9
SELECT ename, dname
from emp, DEPT
where emp.DEPTNO = dept.DEPTNO;

--Q10
SELECT ename, job, sal
from emp
where sal = (select max(sal) from emp);

--Q11
select ename, sal
from emp
where sal > (select sal from emp WHERE ename = 'JONES' );

--Q12
SELECT ename, job
from emp
where job = (select job from emp where ename = 'JONES')
AND ename <> 'JONES';

--Q13
SELECT ename, mgr
from emp
where mgr = (select mgr from emp where ename ='CLARK')
and ename <> 'CLARK';

--Q14
select ename, job 
from emp
where job = (select job from emp where ename ='TURNER')
and mgr = (select mgr from emp where ename ='TURNER')
and ename <> 'TURNER';

--Q15
select ename, hiredate 
from emp
where HIREDATE < (SELECT min(HIREDATE) from EMP where deptno = 10);

--Q16
SELECT e.ename AS employe, m.ename AS manager
FROM emp e, emp m
WHERE e.mgr = m.empno;

--Q17
select e.ename, m.ENAME
from emp e, emp m
where e.mgr = m.empno
and e.deptno <> m.deptno;

-----------------EXERCICE2-----------------------------
--Q1
SELECT DNAME, dept.DEPTNO, JOB
FROM EMP, DEPT
WHERE EMP.DEPTNO = DEPT.DEPTNO
AND LOC = 'DALLAS';
--dept.DEPTNO :Cela fonctionnera uniquement si la colonne DEPTNO n’existe pas dans les deux tables avec le même nom au moment du SELECT.

--Q2
SELECT dept.deptno, ename, job
from emp, DEPT
where emp.DEPTNO = DEPT.DEPTNO
and dname = 'SALES';

--Q3
SELECT ename, hiredate, sal, comm
from EMP
where SAL = (select sal from emp where ename = 'SCOTT')
    and (comm = (select comm from emp where ename = 'SCOTT')) or
        (comm is NULL and (select comm from emp where ename = 'SCOTT') is NULL);
        --si l’employe comm = null, cette partie sera TRUE
        --si scott aussi comm = null => null and null = true
--Q4
SELECT ename, dname, sal
FROM emp, dept
WHERE emp.deptno = dept.deptno
  AND sal IN (
        SELECT sal 
        FROM emp, dept 
        WHERE emp.deptno = dept.deptno
          AND loc = 'DALLAS'
      )
  AND (comm IN (
        SELECT comm
        FROM emp, dept
        WHERE emp.deptno = dept.deptno
          AND loc = 'DALLAS'
      ) OR comm IS NULL);

--Q5
select e1.ename as employe1, e1.hiredate, e1.SAL , e2.ename as employe2, e2.sal as sal2
from emp e1, emp e2
where e1.hiredate > e2.hiredate --emboche apres(e1 jdid)
and e1.sal > e2.sal --sal superieur
and e1.deptno = e2.deptno; -- meme departement

--Q6
select e1.empno , e1.sal, e1.DEPTNO, avg(e2.sal) as moyenne
from emp e1, emp e2
where e1.DEPTNO = e2.deptno
GROUP by e1.empno , e1.sal, e1.DEPTNO
HAVING e1.sal > avg(e2.sal)
order by moyenne;


--Exercice (intro les fonction en sql)
--methode 1
SELECT sal,
    case 
        when sal<1000 then 'pauvre'
        when sal>=1000 AND sal<5000 then 'class moynne'
        when sal>=5000 AND sal<10000 then 'class moynne+'
        when sal >= 10000 AND sal <20000 then 'class riche'
        else  'super riche'
    end case
FROM emp;

--methode 2
SELECT sal,
       DECODE(
           SIGN(sal - 1000) + SIGN(5000 - sal) +
           SIGN(sal - 5000) + SIGN(10000 - sal) +
           SIGN(sal - 10000) + SIGN(20000 - sal) +
           SIGN(sal - 20000),
           2, 'classe_moyenne',
           1, 'classe_moyenne+',
           -1, 'pauvre',
           3, 'riche',
           4, 'super_riche'
       ) AS message1
FROM emp;


