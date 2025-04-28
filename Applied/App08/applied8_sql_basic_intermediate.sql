/*
FIT3171 Databases Applied 08
applied8_sql_basic_intermediate.sql

student id: 33524378
student name: Tan Yan Yi
applied class number: Applied 05
last modified date: 28/04/2025

*/

/* Part A - Retrieving data from a single table */

-- A1
select stuid,
       stufname,
       stulname,
       to_char(
           studob,
           'dd-Mon-yyyy'
       ) as studob,
       stuaddress,
       stuphone,
       stuemail
  from uni.student
 where upper(stuaddress) like upper('%Caulfield')
 order by stuid;

-- A2


-- A3
select stuid,
       stulname,
       stufname,
       stuaddress
  from uni.student
 where upper(stulname) like upper('S%')
   and lower(stufname) like lower('%i%')
 order by stuid;

-- A4


-- A5


-- A6




/* Part B - Retrieving data from multiple tables */

-- B1
SELECT UNITCODE, OFSEMESTER, STAFFLNAME, STAFFFNAME
FROM uni.OFFERING O
JOIN uni.STAFF S
ON O.STAFFID = S.STAFFID
WHERE TO_CHAR(OFYEAR, 'YYYY') = '2021'
ORDER BY OFSEMESTER, UNITCODE;

-- B2


-- B3


-- B4
SELECT U.UNITCODE, UNITNAME, OFSEMESTER, TO_CHAR (OFYEAR, 'YYYY') as StudyYear, NVL(TO_CHAR(E.ENROLMARK, '999'), 'N/A') AS Mark, NVL(ENROLGRADE, 'N/A') AS Grade
FROM uni.STUDENT S
JOIN uni.ENROLMENT E
ON S.stuid = e.stuid
JOIN uni.UNIT U
ON U.UNITCODE = E.UNITCODE
WHERE UPPER(S.STUFNAME) = UPPER('Brier') and UPPER(S.STULNAME) = UPPER('Kilgour')
ORDER BY OFYEAR, OFSEMESTER, U.UNITCODE;

-- B5


-- B6


-- B7


-- B8



/* Part C - Aggregate Function, Group By and Having */

-- C1


-- C2


-- C3
SELECT p.UNITCODE, count(p.PREREQUNITCODE) as no_prereqs
FROM UNI.PREREQ p
GROUP BY p.UNITCODE
ORDER BY p.UNITCODE;


-- C4


-- C5
select UNITCODE, OFSEMESTER, count(STUID) as total_enrolment
from uni.ENROLMENT
where to_char(OFYEAR, 'YYYY') = '2019'
GROUP BY UNITCODE, OFSEMESTER
ORDER BY total_enrolment DESC, UNITCODE, OFSEMESTER;

-- C6


-- C7