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

alter TABLE course add constraint course_pk PRIMARY KEY (course_code);

CREATE TABLE course_unit (
    course_code          CHAR(5) NOT NULL,
    unit_code            CHAR(7) NOT NULL
);

alter TABLE course_unit add constraint course_unit_pk PRIMARY KEY (course_code, unit_code);

ALTER TABLE course_unit
    ADD CONSTRAINT course_unit_fk FOREIGN KEY ( course_code )
        REFERENCES course ( course_code );

ALTER TABLE course_unit
    ADD CONSTRAINT unit_course_fk FOREIGN KEY ( unit_code )
        REFERENCES unit ( unit_code );


