/*
FIT3171 PL/SQL Applied
studentEnrolmentSchemaInsert.sql

Create and populate unit,student and enrolment tables
Create audit_log table and sequence

Databases Units
Author: FIT Database Teaching Team
License: Copyright © Monash University, unless otherwise stated. All Rights Reserved.
COPYRIGHT WARNING
Warning
This material is protected by copyright. For use within Monash University only. NOT FOR RESALE.
Do not remove this notice.

*/

SET ECHO ON

--creating tables

drop table AUDIT_LOG cascade constraints purge;

drop table ENROLMENT cascade constraints purge;

drop table STUDENT cascade constraints purge;

drop table UNIT cascade constraints purge;

create table AUDIT_LOG (
    AL_ID        number(6) not null,
    AL_DATE      date not null,
    AL_USER      varchar2(50) not null,
    AL_TYPE      char(1) not null,
    AL_STU_NBR   number(8) not null,
    AL_UNIT_CODE char(7) not null,
    AL_YEAR      date not null,
    AL_SEMESTER  char(1) not null,
    AL_PREVMARK  number(3)
);

alter table AUDIT_LOG
    add check ( AL_TYPE in ( 'D',
                             'U' ) );

comment on column AUDIT_LOG.AL_ID is
    'Audit log number (identifier)';

comment on column AUDIT_LOG.AL_DATE is
    'Audit log date';

comment on column AUDIT_LOG.AL_USER is
    'User who run the command';

comment on column AUDIT_LOG.AL_TYPE is
    'Audit log type (D - delete, U - update)';

comment on column AUDIT_LOG.AL_STU_NBR is
    'Impacted enrolment student number';

comment on column AUDIT_LOG.AL_UNIT_CODE is
    'Impacted enrolment unit code';

comment on column AUDIT_LOG.AL_YEAR is
    'Impacted enrolment year';

comment on column AUDIT_LOG.AL_SEMESTER is
    'Impacted enrolment semester';

comment on column AUDIT_LOG.AL_PREVMARK is
    'Impacted enrolment previous mark';

alter table AUDIT_LOG add constraint AUDIT_LOG_PK primary key ( AL_ID );

create table ENROLMENT (
    STU_NBR        number(8) not null,
    UNIT_CODE      char(7) not null,
    ENROL_YEAR     date not null,
    ENROL_SEMESTER char(1) not null,
    ENROL_MARK     number(3),
    ENROL_GRADE    varchar2(2)
);

alter table ENROLMENT
    add constraint CK_ENROL_SEM
        check ( ENROL_SEMESTER in ( '1',
                                    '2',
                                    '3' ) );

comment on column ENROLMENT.STU_NBR is
    'Student number';

comment on column ENROLMENT.UNIT_CODE is
    'Unit code';

comment on column ENROLMENT.ENROL_YEAR is
    'Enrolment year';

comment on column ENROLMENT.ENROL_SEMESTER is
    'Enrolment semester';

comment on column ENROLMENT.ENROL_MARK is
    'Enrolment mark (real)';

comment on column ENROLMENT.ENROL_GRADE is
    'Enrolment grade (letter)';

alter table ENROLMENT
    add constraint ENROLMENT_PK
        primary key ( STU_NBR,
                      UNIT_CODE,
                      ENROL_YEAR,
                      ENROL_SEMESTER );

create table STUDENT (
    STU_NBR      number(8) not null,
    STU_LNAME    varchar2(50),
    STU_FNAME    varchar2(50),
    STU_DOB      date not null,
    STU_AVG_MARK number(5,2)
);

alter table STUDENT add constraint CK_STU_NBR check ( STU_NBR > 10000000 );

comment on column STUDENT.STU_NBR is
    'Student number';

comment on column STUDENT.STU_LNAME is
    'Student last name';

comment on column STUDENT.STU_FNAME is
    'Student first name';

comment on column STUDENT.STU_DOB is
    'Student date of birth';

comment on column STUDENT.STU_AVG_MARK is
    'Student current average mark';

alter table STUDENT add constraint STUDENT_PK primary key ( STU_NBR );

create table UNIT (
    UNIT_CODE       char(7) not null,
    UNIT_NAME       varchar2(50) not null,
    UNIT_NO_STUDENT number(4) default 0 not null
);

comment on column UNIT.UNIT_CODE is
    'Unit code';

comment on column UNIT.UNIT_NAME is
    'Unit name';

comment on column UNIT.UNIT_NO_STUDENT is
    'Unit number of students';

alter table UNIT add constraint UNIT_PK primary key ( UNIT_CODE );

alter table UNIT add constraint UQ_UNIT_NAME unique ( UNIT_NAME );

alter table ENROLMENT
    add constraint STUDENT_ENROLMENT_FK foreign key ( STU_NBR )
        references STUDENT ( STU_NBR );

alter table ENROLMENT
    add constraint UNIT_ENROLMENT_FK foreign key ( UNIT_CODE )
        references UNIT ( UNIT_CODE );
        
--Creating sequence for AUDIT_LOG table
drop sequence AUDIT_SEQ;
create sequence AUDIT_SEQ start with 1 increment by 1;

--Inserting data
insert into STUDENT values (11111121,'Bloggs','Fred',to_date('01-FEB-2001','DD-MON-YYYY'),46);
insert into STUDENT values (11111122,'Nice',null,to_date('15-SEP-2001','DD-MON-YY'),66);
insert into STUDENT values (11111123,'Wheat','Wendy',to_date('23-OCT-2000','DD-MON-YY'),75);
insert into STUDENT values (11111124,'Sheen','Cindy',to_date('12-MAR-2002','DD-MON-YY'),75.5);
insert into STUDENT values (11111125,null,'Andrew',to_date('11-AUG-2002','DD-MON-YY'),null);
insert into STUDENT values (11111126,'Duck','Dessy',to_date('18-MAY-2003','DD-MON-YY'),null);


insert into UNIT values ('FIT9131','Programming foundations',5);
insert into UNIT values ('FIT9132','Introduction to databases',5);
insert into UNIT values ('FIT9134','Computer architecture and operating systems',5); 
insert into UNIT values ('FIT9135','Data communications',5);
insert into UNIT values ('FIT5057','Project management',4);
insert into UNIT values ('FIT9000','Placeholder unit',0);

insert into ENROLMENT values (11111121,'FIT9131',to_date(2024,'YYYY'),'1',35,'N');
insert into ENROLMENT values (11111122,'FIT9131',to_date(2024,'YYYY'),'1',62,'C');
insert into ENROLMENT values (11111123,'FIT9131',to_date(2024,'YYYY'),'1',76,'D');
insert into ENROLMENT values (11111124,'FIT9131',to_date(2024,'YYYY'),'1',85,'HD');
insert into ENROLMENT values (11111125,'FIT9131',to_date(2025,'YYYY'),'1',null,null);

insert into ENROLMENT values (11111121,'FIT9132',to_date(2024,'YYYY'),'1',55,'P');
insert into ENROLMENT values (11111122,'FIT9132',to_date(2024,'YYYY'),'1',67,'C');
insert into ENROLMENT values (11111123,'FIT9132',to_date(2024,'YYYY'),'1',62,'C');
insert into ENROLMENT values (11111124,'FIT9132',to_date(2024,'YYYY'),'1',45,'N');
insert into ENROLMENT values (11111125,'FIT9132',to_date(2025,'YYYY'),'1',null,null);

insert into ENROLMENT values (11111121,'FIT9134',to_date(2024,'YYYY'),'2',48,'N');
insert into ENROLMENT values (11111122,'FIT9134',to_date(2024,'YYYY'),'2',65,'C');
insert into ENROLMENT values (11111123,'FIT9134',to_date(2024,'YYYY'),'2',79,'D');
insert into ENROLMENT values (11111124,'FIT9134',to_date(2024,'YYYY'),'2',80,'HD');
insert into ENROLMENT values (11111125,'FIT9134',to_date(2025,'YYYY'),'1',null,null);

insert into ENROLMENT values (11111121,'FIT9135',to_date(2024,'YYYY'),'2',46,'N');
insert into ENROLMENT values (11111122,'FIT9135',to_date(2024,'YYYY'),'2',70,'D');
insert into ENROLMENT values (11111123,'FIT9135',to_date(2024,'YYYY'),'2',83,'HD');
insert into ENROLMENT values (11111124,'FIT9135',to_date(2024,'YYYY'),'2',92,'HD');
insert into ENROLMENT values (11111125,'FIT9135',to_date(2025,'YYYY'),'1',null,null);

insert into ENROLMENT values (11111121,'FIT5057',to_date(2025,'YYYY'),'1',null,null);
insert into ENROLMENT values (11111122,'FIT5057',to_date(2025,'YYYY'),'1',null,null);
insert into ENROLMENT values (11111123,'FIT5057',to_date(2025,'YYYY'),'1',null,null);
insert into ENROLMENT values (11111124,'FIT5057',to_date(2025,'YYYY'),'1',null,null);


commit;
SET ECHO OFF