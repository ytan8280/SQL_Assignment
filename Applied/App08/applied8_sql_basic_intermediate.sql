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


-- B2


-- B3


-- B4


-- B5


-- B6


-- B7


-- B8



/* Part C - Aggregate Function, Group By and Having */

-- C1


-- C2


-- C3


-- C4


-- C5


-- C6


-- C7