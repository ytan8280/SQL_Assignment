ALTER TABLE unit ADD (
    unit_credit_points NUMBER(2, 0) default 6 NOT NULL
    constraint chk_unit_point CHECK (unit_credit_points in (3, 6, 12))
);

--COMMENT ON

drop table course CASCADE CONSTRAINTS purge;

CREATE TABLE course (
    course_code          CHAR(5) NOT NULL,
    course_name          VARCHAR2(30) NOT NULL,
    course_totalpoints   NUMBER(3) NOT NULL
);