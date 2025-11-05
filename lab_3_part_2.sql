select * from departments
select * from employee
select * from dependent
select * from project
select * from works_for

====================================1=====================================
select dname, dnum,CONCAT(fname,' ', lname) as name , SSN
from departments d, employee e
where d.mgrssn = e.ssn


====================================2=====================================
select dname, pname
from departments d, project p
where d.dnum = p.dnum

====================================3=====================================
select d.*, CONCAT(fname,' ', lname) as name
from dependent d, employee e
where e.ssn = d.essn

====================================4=====================================

select dependent_name, d.sex
from dependent d, employee e
where e.ssn = d.essn AND d.sex = 'F' AND e.sex = 'F' 

UNION

select dependent_name, d.sex
from dependent d, employee e
where e.ssn = d.essn AND d.sex = 'M' AND e.sex = 'M' 


====================================5=====================================

Select Pnumber, Pname, Plocation
from project
where City in ('Cairo' , 'Alex')

====================================6=====================================
select * from project
where pname like 'A%'

====================================7=====================================
select * from employee
where dno =30 AND salary between 1000 And 1200

====================================8=====================================

SELECT CONCAT(e.fname, ' ', e.lname) AS name, p.pname
FROM employee e
JOIN works_for w ON e.ssn = w.essn
JOIN project p ON e.dno = p.dnum
WHERE e.dno = 10
  AND w.hours >= 10
  AND p.pname = 'AL Rabwah';


====================================9=====================================


SELECT CONCAT(e.fname, ' ', e.lname) AS name
FROM employee e
Join employee es on e.superssn = es.ssn
where es.fname = 'Omar'
AND es.lname = 'Amer'


====================================10=====================================
Select p.pname, sum(w.hours) as totalHours
From project p, works_for w
where p.pnumber = w.pno
Group By p.pname

====================================11=====================================
SELECT CONCAT(e.fname, ' ', e.lname) AS name, p.pname
FROM employee e
JOIN project p ON e.dno = p.dnum
Order BY p.pname

====================================12=====================================

Select d.*
From departments d
Join employee e ON e.dno = d.dnum
where e.ssn = (select min(ssn) From employee)

====================================13=====================================

Select dname, MAX(salary), MIN(salary), AVG(salary)
From employee e
Join departments d ON e.dno = d.dnum
Group By dname

====================================14=====================================

Select lname 
From employee e
Join departments d ON e.ssn = d.mgrssn
Where ssn NOT IN (Select essn From  dependent)

====================================15=====================================

Select dnum, dname, count(*)
From departments d
Join employee e ON d.dnum = e.dno
GROUP BY d.dnum, d.dname
HAVING AVG(e.salary) < (SELECT AVG(salary) FROM employee)


====================================16=====================================


SELECT CONCAT(e.fname, ' ', e.lname) AS name, p.pname
FROM employee e
JOIN works_for w ON e.ssn = w.essn
Join project p ON w.pno = p.pnumber
Order By  e.dno, e.lname, e.fname


====================================17=====================================

select pnumber, dname, e.lname,e.address, e.BDATE
From project p
Join departments d ON d.dnum = p.dnum
Join employee e ON d.mgrssn = e.ssn
Where p.city = 'Cairo'






