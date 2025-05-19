/*
FIT3171 Databases Applied 10 Class Sample Solution
applied10_plsql_soln.sql

Databases Units
Author: FIT Database Teaching Team
License: Copyright Monash University, unless otherwise stated. All Rights Reserved.
COPYRIGHT WARNING
Warning
This material is protected by copyright. For use within Monash University only. NOT FOR RESALE.
Do not remove this notice.
*/

set serveroutput on

set echo on

-------------------------------------------------------------------------
--Q1 Insert new enrolment procedure

CREATE OR REPLACE PROCEDURE prc_new_enrolment (
    p_stu_nbr IN NUMBER,
    p_unit_code IN CHAR,
    p_enrol_year IN DATE,
    p_enrol_sem IN CHAR,
    p_output OUT VARCHAR2
) IS
    var_stu_nbr_found   NUMBER;
    var_unit_code_found NUMBER;
    var_enrolment_found NUMBER;
BEGIN
    SELECT
        COUNT(*) INTO var_stu_nbr_found
    FROM
        student
    WHERE
        stu_nbr = p_stu_nbr;

    SELECT
        COUNT(*) INTO var_unit_code_found
    FROM
        unit
    WHERE
        upper(unit_code) = upper(p_unit_code);

    -- Note: IF blocks are used here to indicate the relevant issue
    IF ( var_stu_nbr_found = 0 ) THEN
        p_output := 'Invalid student number, new enrolment process cancelled';
    ELSE
        IF ( var_unit_code_found = 0 ) THEN
            p_output := 'Invalid unit code, new enrolment process cancelled';
        ELSE
            SELECT
                COUNT(*) INTO var_enrolment_found
            FROM
                enrolment
            WHERE
                stu_nbr = p_stu_nbr
                AND upper(unit_code) = upper(p_unit_code)
                AND to_char(enrol_year,'yyyy') = to_char(p_enrol_year,'yyyy')
                AND enrol_semester = p_enrol_sem;
            IF(var_enrolment_found <> 0 ) THEN
                p_output := 'Enrolment exists in the system';
            ELSE
                INSERT INTO enrolment VALUES (
                    p_stu_nbr,
                    p_unit_code,
                    p_enrol_year,
                    p_enrol_sem,
                    NULL,
                    NULL
                );
                p_output := 'The new enrolment for student number '
                            || p_stu_nbr
                            || ' has been recorded';
            END IF;
        END IF;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        p_output := SQLERRM;
END;
/

--Test harness
--before value
SELECT
    stu_nbr,
    unit_code,
    to_char(enrol_year,'yyyy') AS year,
    enrol_semester,
    enrol_mark,
    enrol_grade
FROM
    enrolment
WHERE
    stu_nbr = 11111121;

--execute the procedure - invalid student number
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_new_enrolment(21111121, 'FIT9131', to_date(2025,'YYYY'), '1', output);
    dbms_output.put_line(output);
END;
/

--after value
SELECT
    stu_nbr,
    unit_code,
    to_char(enrol_year,'yyyy') AS year,
    enrol_semester,
    enrol_mark,
    enrol_grade
FROM
    enrolment
WHERE
    stu_nbr = 11111121;

--execute the procedure - invalid unitcode
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_new_enrolment(11111121, 'FIT9999',to_date(2025,'YYYY'), '1', output);
    dbms_output.put_line(output);
END;
/

--after value
SELECT
    stu_nbr,
    unit_code,
    to_char(enrol_year,'yyyy') AS year,
    enrol_semester,
    enrol_mark,
    enrol_grade
FROM
    enrolment
WHERE
    stu_nbr = 11111121;

--execute the procedure - success
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_new_enrolment(11111121, 'FIT9131', to_date(2025,'YYYY'), '1', output);
    dbms_output.put_line(output);
END;
/

--after value
SELECT
    stu_nbr,
    unit_code,
    to_char(enrol_year,'yyyy') AS year,
    enrol_semester,
    enrol_mark,
    enrol_grade
FROM
    enrolment
WHERE
    stu_nbr = 11111121;

--execute the procedure - fail, duplicate
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_new_enrolment(11111121, 'FIT9131', to_date(2025,'YYYY'), '1', output);
    dbms_output.put_line(output);
END;
/

--after value
SELECT
    stu_nbr,
    unit_code,
    to_char(enrol_year,'yyyy') AS year,
    enrol_semester,
    enrol_mark,
    enrol_grade
FROM
    enrolment
WHERE
    stu_nbr = 11111121;

--close the transaction
ROLLBACK;
--End of Test Harness

-------------------------------------------------------------------------
--Q2 Update enrolment mark procedure

CREATE OR REPLACE PROCEDURE prc_update_enrolment (
    p_stu_nbr IN NUMBER,
    p_unit_code IN CHAR,
    p_enrol_year IN DATE,
    p_enrol_sem IN CHAR,
    p_enrol_mark IN NUMBER,
    p_output OUT VARCHAR2
) IS
    var_current_enrol_mark NUMBER;
BEGIN
    
        SELECT
            enrol_mark INTO var_current_enrol_mark
        FROM
            enrolment
        WHERE
            stu_nbr = p_stu_nbr
            AND upper(unit_code) = upper(p_unit_code)
            AND to_char(enrol_year,'yyyy') = to_char(p_enrol_year,'yyyy')
            AND enrol_semester = p_enrol_sem;

        UPDATE enrolment
        SET
            enrol_mark = p_enrol_mark
        WHERE
            stu_nbr = p_stu_nbr
            AND upper(unit_code) = upper(p_unit_code)
            AND to_char(enrol_year,'yyyy') = to_char(p_enrol_year,'yyyy')
            AND enrol_semester = p_enrol_sem;

        UPDATE student
        SET stu_avg_mark = (
            SELECT
                AVG(enrol_mark)
            FROM
                enrolment
            WHERE
                stu_nbr = p_stu_nbr
        )
        WHERE stu_nbr = p_stu_nbr
        ;

        INSERT INTO audit_log VALUES (
            AUDIT_SEQ.NEXTVAL,
            sysdate,
            user,
            'U',
            p_stu_nbr,
            p_unit_code,
            p_enrol_year,
            p_enrol_sem,
            var_current_enrol_mark
        );

        p_output := 'The new enrolment mark has been updated from '
                    || NVL(to_char(var_current_enrol_mark,'999'),'N/A')
                    || ' to '
                    || p_enrol_mark;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_output := 'The new enrolment mark cannot be recorded because the enrolment doesn''t exist';
END;
/

--Test harness
--before value
SELECT
    stu_nbr,
    unit_code,
    to_char(enrol_year,'yyyy') AS year,
    enrol_semester,
    enrol_mark,
    enrol_grade
FROM
    enrolment
WHERE
    stu_nbr = 11111121;

SELECT
    stu_nbr,
    stu_avg_mark
FROM
    student
WHERE
    stu_nbr= 11111121;

SELECT
    al_id,
    to_char(al_date,'DD-MON-YYYY HH24:mi:ss') as auditlog_date,
    al_user,
    al_type,
    al_stu_nbr,
    al_unit_code,
    al_year,
    al_semester,
    al_prevmark
FROM
    audit_log
ORDER BY
    al_id;

--execute the procedure - invalid since the enrolment does not exist
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_update_enrolment(11111121, 'FIT9135', to_date(2025,'YYYY'), '1', 50, output);
    dbms_output.put_line(output);
END;
/

--after value
SELECT
    stu_nbr,
    unit_code,
    to_char(enrol_year,'yyyy') AS year,
    enrol_semester,
    enrol_mark,
    enrol_grade
FROM
    enrolment
WHERE
    stu_nbr = 11111121;

SELECT
    stu_nbr,
    stu_avg_mark
FROM
    student
WHERE
    stu_nbr= 11111121;

SELECT
    al_id,
    to_char(al_date,'DD-MON-YYYY HH24:mi:ss') as auditlog_date,
    al_user,
    al_type,
    al_stu_nbr,
    al_unit_code,
    al_year,
    al_semester,
    al_prevmark
FROM
    audit_log
ORDER BY
    al_id;

--execute the procedure - success
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_update_enrolment(11111121, 'FIT9135', to_date(2024,'YYYY'), '2', 50, output);
    dbms_output.put_line(output);
END;
/

--After value
SELECT
    stu_nbr,
    unit_code,
    to_char(enrol_year,'yyyy') AS year,
    enrol_semester,
    enrol_mark,
    enrol_grade
FROM
    enrolment
WHERE
    stu_nbr = 11111121;

SELECT
    stu_nbr,
    stu_avg_mark
FROM
    student
WHERE
    stu_nbr= 11111121;

SELECT
    al_id,
    to_char(al_date,'DD-MON-YYYY HH24:mi:ss') as auditlog_date,
    al_user,
    al_type,
    al_stu_nbr,
    al_unit_code,
    al_year,
    al_semester,
    al_prevmark
FROM
    audit_log
ORDER BY
    al_id;

--close the transaction
ROLLBACK;
--End of Test Harness

-- NOTE the value of the al_id which was generated by a sequence does not rollback, 
-- once sequences called via nextval must advance to the next available value, no rollback is possible

-------------------------------------------------------------------------
--Q3 Display unit's average mark procedure
CREATE OR REPLACE PROCEDURE prc_show_unit_avg (p_unit_code IN CHAR ) IS
    p_unit_name     VARCHAR2(50);
    p_enrol_year   CHAR(4);
    p_enrol_sem    CHAR(1);
    p_avg_mark   VARCHAR2(3);
    
    CURSOR c_unitmarks IS
    SELECT to_char(enrol_year,'yyyy'),
       enrol_semester,
       TRIM(nvl(to_char(avg(enrol_mark),'990'),'-'))
    FROM enrolment
    WHERE unit_code = p_unit_code
    GROUP BY to_char(enrol_year,'yyyy'),enrol_semester
    ORDER BY to_char(enrol_year,'yyyy'),enrol_semester;
BEGIN
    SELECT unit_name INTO p_unit_name
    FROM unit
    WHERE unit_code = p_unit_code;

    DBMS_OUTPUT.PUT_LINE ('Unit Code: ' || p_unit_code
        ||'; Unit Name: ' || p_unit_name);

    OPEN c_unitmarks;
    LOOP
        FETCH c_unitmarks INTO p_enrol_year, p_enrol_sem, p_avg_mark;
        EXIT WHEN c_unitmarks%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('- Year: '||p_enrol_year
        ||' Semester: '|| p_enrol_sem
        ||' Average: '|| p_avg_mark);
    END LOOP;
IF (c_unitmarks%ROWCOUNT = 0) THEN
        DBMS_OUTPUT.PUT_LINE ('There is no enrolment record for ' || p_unit_code);
    END IF;

    CLOSE c_unitmarks;

EXCEPTION
    WHEN no_data_found THEN
        dbms_output.put_line('Unit '
                             || p_unit_code
                             || ' does not exist');
END;
/

--execute procedure - error unit code
BEGIN
    prc_show_unit_avg('FIT3171');
END;
/

--execute procedure - no enrolments
BEGIN
    prc_show_unit_avg('FIT9000');
END;
/

--execute procedure - no error
BEGIN
    prc_show_unit_avg('FIT9132');
END;
/

-------------------------------------------------------------------------
--Q4 Display student's academic record procedure
CREATE OR REPLACE PROCEDURE prc_show_acc_record (p_stu_nbr IN NUMBER ) IS
    p_stu_name     VARCHAR2(50);
    p_unit_code    CHAR(7);
    p_unit_name     VARCHAR2(50);
    p_enrol_year   CHAR(4);
    p_enrol_sem    CHAR(1);
    p_enrol_mark   VARCHAR2(3);
    p_enrol_grade  VARCHAR2(3);

    CURSOR c_enrolments IS
    SELECT unit_code,
       unit_name,
       to_char(enrol_year,'yyyy'),
       enrol_semester,
       TRIM(nvl(to_char(enrol_mark,'990'),'-')),
       nvl(enrol_grade,'-')
    FROM enrolment
        NATURAL JOIN unit
    WHERE stu_nbr = p_stu_nbr
    ORDER BY enrol_year,
          enrol_semester;
BEGIN
    SELECT trim(stu_fname || ' ' || stu_lname) INTO p_stu_name
    FROM student
    WHERE stu_nbr = p_stu_nbr;

    DBMS_OUTPUT.PUT_LINE ('Student Number:' || to_char(p_stu_nbr, '99999999')
        ||' Student Name: ' || p_stu_name);

    OPEN c_enrolments;
    LOOP
        FETCH c_enrolments INTO p_unit_code,p_unit_name,p_enrol_year,
        p_enrol_sem, p_enrol_mark, p_enrol_grade;
        EXIT WHEN c_enrolments%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(c_enrolments%ROWCOUNT||'. '||p_unit_code
        ||' ('|| p_unit_name
        ||') '|| p_enrol_year
        ||'-'|| p_enrol_sem
        ||': '|| p_enrol_mark
        ||' ('|| p_enrol_grade ||')');
    END LOOP;

    IF (c_enrolments%ROWCOUNT = 0) THEN
        DBMS_OUTPUT.PUT_LINE ('There is no academic record for student number ' || to_char(p_stu_nbr, '99999999'));
    END IF;

    CLOSE c_enrolments;

EXCEPTION
    WHEN no_data_found THEN
        dbms_output.put_line('Student number '
                             || p_stu_nbr
                             || ' does not exist');
END;
/

--execute procedure - error student number
BEGIN
    prc_show_acc_record(11111128);
END;
/

--execute procedure - no enrolments
BEGIN
    prc_show_acc_record(11111126);
END;
/

--execute procedure - no error
BEGIN
    prc_show_acc_record(11111122);
END;
/


set echo OFF
set serveroutput OFF

