set serveroutput on

set echo on

--Function Q1
-- create or replace function cal_gpa(
--     f_stu_nbr in NUMBER
--     )
--     return number
--     is 
--     f_gpa number(3, 2);
--     BEGIN
--         select SUM(
--             CASE
--                 when enrol_mark is not null AND
--                     upper(enrol_grade) = 'N' THEN
--                         0.3
--                 when enrol_mark is not null AND
--                     upper(enrol_grade) = 'P' THEN
--                         1
--                 when enrol_mark is not null AND
--                     upper(enrol_grade) = 'C' THEN
--                         2
--                 when enrol_mark is not null AND
--                     upper(enrol_grade) = 'D' THEN
--                         3
--                 when enrol_mark is not null AND
--                     upper(enrol_grade) = 'HD' THEN
--                         4


--         end * 6) / (COUNT(enrol_mark) * 6)
--         into f_gpa
--     from enrolment
--     where stu_nbr = f_stu_nbr;

--     return f_gpa;
    
--     END;
--     /

-- SELECT stu_nbr, (stu_fname || ' ' || stu_lname) as stu_name,
--     cal_gpa(stu_nbr) as stu_gpa
-- from STUDENT;

create or replace function to_grade(
    f_enrol_mark in NUMBER
    )
    return VARCHAR2
    is 
    f_enrol_grade VARCHAR2(2);
    BEGIN
        f_enrol_grade := null;
        if f_enrol_mark >= 80 AND f_enrol_mark <= 100 THEN
            f_enrol_grade := 'HD';
        elsif f_enrol_mark >= 70 AND f_enrol_mark < 80 THEN
            f_enrol_grade := 'D';
        elsif f_enrol_mark >= 60 AND f_enrol_mark < 70 THEN
            f_enrol_grade := 'C';
        elsif f_enrol_mark >= 50 AND f_enrol_mark < 60 THEN
            f_enrol_grade := 'P';
        elsif f_enrol_mark >= 0 AND f_enrol_mark <= 50 THEN
            f_enrol_grade := 'N';
        end if;
    return f_enrol_grade;
    END;
    /

select to_grade(45) as test_n,
        to_grade(56) as test_p,
        to_grade(64) as test_c,
        to_grade(71) as test_d,
        to_grade(90) as test_hd,
        to_grade(105) as test_null
from dual;