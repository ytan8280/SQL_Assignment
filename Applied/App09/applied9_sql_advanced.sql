/*
FIT3171 Databases Applied 9
applied9_sql_advanced.sql

student id: 33524378
student name: Tan Yan Yi
last modified date: 5/05/2025
*/

--1
select s.stuid, stufname ||' '|| stulname as fullname, studob
from uni.student s join uni.enrolment e on e.stuid = s.stuid
where upper(unitcode) = upper('FIT9132') and 
studob = (select min(studob)
from uni.student s join uni.enrolment e on e.stuid = s.stuid
where upper(unitcode) = upper('FIT9132'))
order by s.stuid;






--2

select UNITCODE, OFSEMESTER, count(stuid) as numstu
from uni.enrolment
where to_char(ofyear, 'YYYY') = '2019'
group by unitcode, ofsemester
having count(stuid) = 
(select max(count(stuid))
from uni.enrolment
where to_char(ofyear, 'YYYY') = '2019'
group by unitcode, ofsemester)
order by ofsemester, unitcode;


--3



--4



--5



--6



--7
/* Using outer join */
select u.unitcode,unitname
from uni.unit u left outer join uni.prereq p on u.unitcode = p.unitcode
where PREREQUNITCODE is null
order by unitcode;


/* Using set operator MINUS */
select unitcode,unitname
from uni.unit
minus (select u.unitcode, unitname
    from uni.unit u join uni.prereq p on u.unitcode = p.unitcode
    )
order by unitcode;



/* Using subquery */
select unitcode, unitname
from uni.UNIT
where unitcode != all(
    select UNITCODE
    from uni.PREREQ
)
order by unitcode;


--8



--9



--10



--11
-- staff and schedclass
SELECT
    STAFFID,
    STAFFFNAME
    || ' '
    || STAFFLNAME AS STAFFNAME,     
    CASE UPPER(cltype)
    When 'L' then 'Lecture'
    When 'T' then 'Tutorial'
    END AS TYPE,
    count(*) as NO_OF_CLASSES,
    sum(clduration) as total_hours,
    case upper(cltype)
    when 'L' then lpad(ltrim(to_char(sum(clduration) * 75.60, '$990.00')), '10', '*')
    when 'T' then lpad(ltrim(to_char(sum(clduration) * 42.85, '$990.00')), '10', '*')
    end as weekly_payment
FROM
         UNI.STAFF
    NATURAL JOIN UNI.SCHEDCLASS
WHERE
        OFSEMESTER = 1
    AND TO_CHAR(OFYEAR, 'YYYY') = '2020'

GROUP BY STAFFID,
    STAFFFNAME
    || ' '
    || STAFFLNAME,     
    UPPER(cltype)

ORDER BY STAFFID;

    
--12


    
--13
