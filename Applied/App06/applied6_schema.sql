SET ECHO ON

SPOOL applied6_schema_soln_output.txt

/*
FIT3171 Applied 6 Sample Solution
applied6_schema_soln.sql

Author: FIT Database Teaching Team
License: Copyright Monash University, unless otherwise stated. All Rights Reserved.
COPYRIGHT WARNING
Warning
This material is protected by copyright. For use within Monash University only. NOT FOR RESALE.
Do not remove this notice.
*/

-- 6.2
-- DDL for Student-Unit-Enrolment model (using ALTER TABLE)
--

--
-- Place DROP commands at head of schema file
--

DROP TABLE enrolment CASCADE CONSTRAINTS PURGE;

DROP TABLE student CASCADE CONSTRAINTS PURGE;

DROP TABLE unit CASCADE CONSTRAINTS PURGE;

-- Create Tables
-- Here using both table and column constraints
--

CREATE TABLE student (
    stu_nbr     NUMBER(8) NOT NULL,
    stu_lname   VARCHAR2(50),
    stu_fname   VARCHAR2(50),
    stu_dob     DATE NOT NULL
);

COMMENT ON COLUMN student.stu_nbr IS
    'Student number';

COMMENT ON COLUMN student.stu_lname IS
    'Student last name';

COMMENT ON COLUMN student.stu_fname IS
    'Student first name';

COMMENT ON COLUMN student.stu_dob IS
    'Student date of birth';

ALTER TABLE student ADD CONSTRAINT student_pk PRIMARY KEY ( stu_nbr );

ALTER TABLE student ADD CONSTRAINT ck_stu_nbr CHECK ( stu_nbr > 10000000 );

CREATE TABLE unit (
    unit_code   CHAR(7) NOT NULL,
    unit_name   VARCHAR2(50) NOT NULL
);

COMMENT ON COLUMN unit.unit_code IS
    'Unit code';

COMMENT ON COLUMN unit.unit_name IS
    'Unit name';

ALTER TABLE unit ADD CONSTRAINT unit_pk PRIMARY KEY ( unit_code );

ALTER TABLE unit ADD CONSTRAINT uq_unit_name UNIQUE ( unit_name );

CREATE TABLE enrolment (
    stu_nbr          NUMBER(8) NOT NULL,
    unit_code        CHAR(7) NOT NULL,
    enrol_year       DATE NOT NULL,
    enrol_semester   CHAR(1) NOT NULL,
    enrol_mark       NUMBER(3),
    enrol_grade      VARCHAR2(2)
);

COMMENT ON COLUMN enrolment.stu_nbr IS
    'Student number';

COMMENT ON COLUMN enrolment.unit_code IS
    'Unit code';

COMMENT ON COLUMN enrolment.enrol_year IS
    'Enrolment year';

COMMENT ON COLUMN enrolment.enrol_semester IS
    'Enrolment semester';

COMMENT ON COLUMN enrolment.enrol_mark IS
    'Enrolment mark (real)';

COMMENT ON COLUMN enrolment.enrol_grade IS
    'Enrolment grade (letter)';

ALTER TABLE enrolment
    ADD CONSTRAINT enrolment_pk PRIMARY KEY ( stu_nbr,
                                              unit_code,
                                              enrol_year,
                                              enrol_semester );

ALTER TABLE enrolment
    ADD CONSTRAINT student_enrolment_fk FOREIGN KEY ( stu_nbr )
        REFERENCES student ( stu_nbr );

ALTER TABLE enrolment
    ADD CONSTRAINT unit_enrolment_fk FOREIGN KEY ( unit_code )
        REFERENCES unit ( unit_code );

ALTER TABLE enrolment
    ADD CONSTRAINT ck_enrol_sem CHECK ( enrol_semester IN (
        '1',
        '2',
        '3'
    ) );

SPOOL OFF

SET ECHO OFF

A6-3 Modifying the structure of a database
spool applied6_alter_soln_output.txt
set echo on

/*
FIT3171 Applied 6 Sample Solution
applied6_alter_soln.sql

Databases units
Author: FIT Database Teaching Team
License: Copyright Monash University, unless otherwise stated. All Rights Reserved.
COPYRIGHT WARNING
Warning
This material is protected by copyright. For use within Monash University only. NOT FOR RESALE.
Do not remove this notice. 
*/

-- 6.3
-- 1. Changing a tables structure
-- ================================================================

ALTER TABLE unit ADD (
    unit_credit_points NUMBER(2, 0) DEFAULT 6 NOT NULL,
    constraint chk_unitcreditpoints check (unit_credit_points in (3,6,12))
);

COMMENT ON COLUMN unit.unit_credit_points IS
    'Unit credit points';

DESC unit;

-- 2. Changing a database structure
-- ================================================================
-- drop table statements
DROP TABLE course CASCADE CONSTRAINTS PURGE;

DROP TABLE course_unit CASCADE CONSTRAINTS PURGE;

-- adding COURSE table
CREATE TABLE course (
    course_code        CHAR(5) NOT NULL,
    course_name        VARCHAR2(30) NOT NULL,
    course_totalpoints NUMBER(3) NOT NULL
);

COMMENT ON COLUMN course.course_code IS
    'Course code';

COMMENT ON COLUMN course.course_name IS
    'Course name';

COMMENT ON COLUMN course.course_totalpoints IS
    'Course total credit points';

ALTER TABLE course ADD CONSTRAINT course_pk PRIMARY KEY ( course_code );

-- adding COURSE_UNIT table

CREATE TABLE course_unit (
    course_code CHAR(5) NOT NULL,
    unit_code   CHAR(7) NOT NULL
);

COMMENT ON COLUMN course_unit.course_code IS
    'Course code';

COMMENT ON COLUMN course_unit.unit_code IS
    'Unit code';

ALTER TABLE course_unit ADD CONSTRAINT course_unit_pk PRIMARY KEY ( course_code,
                                                                    unit_code );

-- adding FKs

ALTER TABLE course_unit
    ADD CONSTRAINT course_courseunit_fk FOREIGN KEY ( course_code )
        REFERENCES course ( course_code );

ALTER TABLE course_unit
    ADD CONSTRAINT unit_courseunit_fk FOREIGN KEY ( unit_code )
        REFERENCES unit ( unit_code );

DESC course;
DESC course_unit;

spool off
set echo off