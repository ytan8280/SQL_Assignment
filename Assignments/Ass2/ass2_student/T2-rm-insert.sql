/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T2-rm-insert.sql

--Student ID: 33524378
--Student Name: Tan Yan Yi

/* Comments for your marker:




*/

-- Task 2 Load the COMPETITOR, ENTRY and TEAM tables with your own
-- test data following the data requirements expressed in the brief

-- =======================================
-- COMPETITOR
-- =======================================
INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 1,
            'John',
            'Lee',
            'M',
            TO_DATE('21/MAR/2004','DD/MON/YYY'),
            'johnlee9209@student.monash.edu',
            'Y',
            '0412345678' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 2,
            'Alice',
            'Chang',
            'F',
            TO_DATE('05/MAR/2001','DD/MON/YYY'),
            'alicechange4289@student.monash.edu',
            'Y',
            '0464783745' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 3,
           'Adeline',
           'Chang',
           'F',
           TO_DATE('10/MAY/1990','DD/MON/YYYY'),
           'adeline.chang@monash.edu',
           'Y',
           '0423456789' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 4,
           'David',
           'Ong',
           'M',
           TO_DATE('30/JUL/2005','DD/MON/YYYY'),
           'davidong2893@student.monash.edu',
           'Y',
           '0487654321' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 5,
           'Li',
           'Hom',
           'M',
           TO_DATE('01/DEC/1988','DD/MON/YYYY'),
           'li.hom@monash.edu',
           'Y',
           '0400123456' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 6,
           'John',
           'Wick',
           'M',
           TO_DATE('24/JUN/1970','DD/MON/YYYY'),
           'johnwick66@gmail.com',
           'N',
           '0472879389' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 7,
           'Tom',
           'Brown',
           'M',
           TO_DATE('18/MAR/1988','DD/MON/YYYY'),
           'tombrown@gmail.com',
           'N',
           '0404040404' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 8,
           'Grace',
           'Liu',
           'F',
           TO_DATE('03/MAY/1999','DD/MON/YYYY'),
           'grace.liu@gmail.com',
           'N',
           '0409090909' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 9,
           'Marcus',
           'Lim',
           'M',
           to_date('17/JUL/1998','DD/MON/YYYY'),
           'marcuslim277@gmail.com',
           'N',
           '0466667777' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 10,
           'Yet',
           'Ge',
           'M',
           to_date('27/AUG/1997','DD/MON/YYYY'),
           'yetge@hotmail.com',
           'N',
           '0444443333' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 11,
           'Ethan',
           'Kong',
           'U',
           to_date('02/FEB/2004','DD/MON/YYYY'),
           'ethankong2623@student.monash.edu',
           'Y',
           '0433221100' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 12,
           'Henry',
           'Liu',
           'M',
           to_date('18/NOV/1992','DD/MON/YYYY'),
           'henryliu7777@student.monash.edu',
           'Y',
           '0446297289' );
    
INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 13,
           'Jason',
           'Aw',
           'M',
           to_date('18/NOV/1977','DD/MON/YYYY'),
           'jasonaw267@gmail.com',
           'N',
           '0419378444' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 14,
           'Bryan',
           'Wee',
           'M',
           to_date('27/FEB/2002','DD/MON/YYYY'),
           'bryanwee8278@student.monash.edu',
           'Y',
           '0433759028' );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( 15,
           'Rosmah',
           'Mansor',
           'F',
           to_date('16/JUL/1960','DD/MON/YYYY'),
           'rosmahmansor278@gmail.com',
           'N',
           '0415267839' );


-- =======================================
-- ENTRY
-- =======================================


-- =======================================
-- TEAM
-- =======================================
