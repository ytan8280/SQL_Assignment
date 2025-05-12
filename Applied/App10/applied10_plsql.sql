set SERVEROUTPUT ON

set echo ON

-----------------------------------------------------------------------
--01 Insert new enrolment procedure

-- CREATE OR REPLACE PROCEDURE prc_new_enrolment (
--     p_stu_nbr IN NUMBER,

--     p_unit_code IN CHAR,

--     p_enrol_year IN DATE,

--     p_enrol_sem IN CHAR,

--     p_output OUT VARCHAR2

-- ) IS

-- var_stu_nbr_found NUMBER;
-- var_unit_code_found CHAR;
-- var_enrolment_found NUMBER;

-- BEGIN
-- SELECT COUNT(*) into var_stu_nbr_found
-- FROM student
-- where stu_nbr = p_stu_nbr;

-- SELECT COUNT(*) into var_unit_code_found
-- FROM UNIT
-- WHERE upper(unit_code) = upper(p_unit_code);

-- IF (var_stu_nbr_found = 0) THEN
-- p_output := 'Invalid student number, new enrolment process cancelled';
-- else
--     if (var_unit_code_found = 0) THEN
--     p_output := 'Invalid unit code, new enrolment process cancelled';
--     ELSE 
--     SELECT COUNT(*) into var_enrolment_found
--     FROM enrolment
--     WHERE stu_nbr = p_stu_nbr and upper(unit_code) = upper(p_unit_code) AND
--     to_char(enrol_year, 'yyyy') = to_char(p_enrol_year, 'yyyy') and 
--     ENROL_SEMESTER = p_enrol_sem;
--     if (var_enrolment_found <> 0) THEN
--     p_output := 'enrolment exist in the system';
--     ELSE
--         INSERT into enrolment values (
--             p_stu_nbr,
--             p_unit_code,
--             p_enrol_year,
--             p_enrol_sem,
--             NULL,
--             NULL
--         );
--         p_output := 'the new enrolment for student number' || p_stu_nbr || 'has been recorded';
--     end if;
-- end if;
-- end if;

-- EXCEPTION
--     WHEN OTHERS THEN
--     p_output := SQLERRM;
-- END;
-- /

-- --Test harness
-- --before value
-- SELECT stu_nbr, unit_code, to_char(enrol_year, 'yyyy') as year, ENROL_SEMESTER, ENROL_MARK,
-- ENROL_GRADE
-- from ENROLMENT
-- where STU_NBR = 11111121;

-- --execute the procedure - invalid student number
-- DECLARE
-- output VARCHAR2(200);
-- BEGIN
--     prc_new_enrolment(21111121, 'FIT9132', TO_DATE('2025', 'YYYY'), '1', output);
--     DBMS_OUTPUT.PUT_LINE(output);
-- end;
-- /

-- DECLARE
-- output VARCHAR2(200);
-- BEGIN
--     prc_new_enrolment(11111121, 'FIT4913', TO_DATE('2025', 'YYYY'), '1', output);
--     DBMS_OUTPUT.PUT_LINE(output);
-- end;
-- /

-- ROLLBACK;

-----------------------------------------------------------------------
--02 Update enrolment mark procedure

-- CREATE OR REPLACE PROCEDURE prc_update_enrolment (
--     p_stu_nbr IN NUMBER,

--     p_unit_code IN CHAR,

--     p_enrol_year IN DATE,

--     p_enrol_sem IN CHAR,

--     p_enrol_mark in NUMBER,

--     p_output OUT VARCHAR2

-- ) IS

-- var_current_enrol_mark NUMBER;

-- BEGIN
-- SELECT ENROL_MARK into var_current_enrol_mark
-- FROM ENROLMENT
-- where STU_NBR = p_stu_nbr and upper(unit_code) = upper(p_unit_code) AND
-- to_char(enrol_year, 'yyyy') = to_char(p_enrol_year, 'yyyy') AND
-- ENROL_SEMESTER = p_enrol_sem;

-- update ENROLMENT
-- set ENROL_MARK = p_enrol_mark
-- where STU_NBR = p_stu_nbr and upper(unit_code) = upper(p_unit_code) AND
-- to_char(enrol_year, 'yyyy') = to_char(p_enrol_year, 'yyyy') AND
-- ENROL_SEMESTER = p_enrol_sem;

-- update STUDENT
-- set STU_AVG_MARK = (
--     select avg(enrol_mark)
--     from ENROLMENT
--     where stu_nbr = p_stu_nbr
-- )
-- where STU_NBR = p_stu_nbr;

-- insert into audit_log values(AUDIT_SEQ.nextval, SYSDATE, user, 'U',
-- p_stu_nbr, p_unit_code, p_enrol_year, p_enrol_sem, p_enrol_mark);

-- p_output := 'The new enrolment mark has been update from' || NVL(to_char(var_current_enrol_mark, '999'), 'N/A') || 'to' || p_enrol_mark;

-- EXCEPTION
-- when No_data_found then p_output := ' The new enrolment mark cannot be rocrded as it does not exist';

-- end;
-- /

-- DECLARE
-- output VARCHAR2(200);
-- BEGIN
--     prc_update_enrolment(11111121, 'FIT9135', TO_DATE('2024', 'YYYY'), '2', 50, output);
--     DBMS_OUTPUT.PUT_LINE(output);
-- end;
-- /

-----------------------------------------------------------------------
--02 Display unit's average mark procedure

create or replace procedure prc_show_unit_avg (p_unit_code in char)
is

--declare output variables
    p_unit_name VARCHAR2(50);
    p_enrol_year char(4);
    p_enrol_sem CHAR(1);
    p_avg_mark varchar2(3);

cursor c_unitmark IS
    select to_char(enrol_year, 'yyyy'),
    ENROL_SEMESTER, NVL(to_char(avg(enrol_mark), '990'), '-')
    from ENROLMENT
    where UNIT_CODE = p_unit_code
    group by to_char(enrol_year, 'yyyy'), ENROL_SEMESTER
    order by to_char(enrol_year, 'yyyy'), ENROL_SEMESTER;

    BEGIN
        select unit_name into p_unit_name
        from unit 
        where UNIT_CODE = p_unit_code;

        DBMS_OUTPUT.PUT_LINE('Unit Code: ' || p_unit_code || '; Unit Name: ' || p_unit_name);

        open c_unitmark;
        LOOP 
            fetch c_unitmark into p_enrol_year, p_enrol_sem, p_avg_mark;
            exit when c_unitmark%NOTFOUND;
            DBMS_OUTPUT.PUT_LINE('- Year: ' || p_enrol_year || ' Semester: ' || p_enrol_sem || ' Average: ' || p_avg_mark);
        end loop;
    END;
    /

end;
/

set echo OFF
set SERVEROUTPUT off

