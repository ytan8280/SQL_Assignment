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
            TO_DATE('21/MAR/2004','DD/MON/YYYY'),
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
            TO_DATE('05/MAR/2001','DD/MON/YYYY'),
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
-- Competitor 1: enters 4 events
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (1, 1, TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('10:00:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 1, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (3, 1, TO_DATE('09:00:00', 'HH24:MI:SS'), TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 1, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (8, 1, TO_DATE('08:00:00', 'HH24:MI:SS'), TO_DATE('08:50:00', 'HH24:MI:SS'), TO_DATE('00:50:00', 'HH24:MI:SS'), 1, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (13, 1, TO_DATE('08:30:00', 'HH24:MI:SS'), TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('01:00:00', 'HH24:MI:SS'), 1, NULL, NULL);

-- Competitor 2: enters 3 events
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (2, 2, TO_DATE('08:30:00', 'HH24:MI:SS'), TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('01:00:00', 'HH24:MI:SS'), 2, NULL, 1);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (4, 2, TO_DATE('08:30:00', 'HH24:MI:SS'), TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('01:00:00', 'HH24:MI:SS'), 2, NULL, 1);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (12, 2, TO_DATE('08:45:00', 'HH24:MI:SS'), TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('00:45:00', 'HH24:MI:SS'), 2, NULL, 1);

-- Competitor 3: enters 4 events
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (5, 3, TO_DATE('08:30:00', 'HH24:MI:SS'), TO_DATE('10:30:00', 'HH24:MI:SS'), TO_DATE('02:00:00', 'HH24:MI:SS'), 3, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (9, 3, TO_DATE('08:00:00', 'HH24:MI:SS'), TO_DATE('10:00:00', 'HH24:MI:SS'), TO_DATE('02:00:00', 'HH24:MI:SS'), 3, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (11, 3, TO_DATE('07:45:00', 'HH24:MI:SS'), TO_DATE('12:00:00', 'HH24:MI:SS'), TO_DATE('04:15:00', 'HH24:MI:SS'), 3, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (14, 3, TO_DATE('08:00:00', 'HH24:MI:SS'), TO_DATE('10:00:00', 'HH24:MI:SS'), TO_DATE('02:00:00', 'HH24:MI:SS'), 3, NULL, NULL);

-- Competitor 4: 3 entries
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (1, 4, TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('10:15:00', 'HH24:MI:SS'), TO_DATE('00:45:00', 'HH24:MI:SS'), 4, NULL, 2);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (3, 4, TO_DATE('09:00:00', 'HH24:MI:SS'), TO_DATE('09:40:00', 'HH24:MI:SS'), TO_DATE('00:40:00', 'HH24:MI:SS'), 4, NULL, 2);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (7, 4, TO_DATE('08:30:00', 'HH24:MI:SS'), TO_DATE('09:00:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 4, NULL, 2);

-- Competitor 5: 3 entries
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (1, 5, TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('10:00:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 5, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (10, 5, TO_DATE('08:00:00', 'HH24:MI:SS'), TO_DATE('08:20:00', 'HH24:MI:SS'), TO_DATE('00:20:00', 'HH24:MI:SS'), 5, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (12, 5, TO_DATE('08:45:00', 'HH24:MI:SS'), TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('00:45:00', 'HH24:MI:SS'), 5, NULL, NULL);

-- Competitor 6: 2 entries (one is uncompleted)
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (7, 6, TO_DATE('08:30:00', 'HH24:MI:SS'), TO_DATE('09:00:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 6, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (12, 6, NULL, NULL, NULL, 6, NULL, NULL);

-- Competitor 7: 1 entry
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (10, 7, TO_DATE('08:00:00', 'HH24:MI:SS'), TO_DATE('08:20:00', 'HH24:MI:SS'), TO_DATE('00:20:00', 'HH24:MI:SS'), 7, NULL, 3);

-- Competitor 8: 2 entries (one uncompleted)
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (11, 8, NULL, NULL, NULL, 8, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (14, 8, TO_DATE('08:00:00', 'HH24:MI:SS'), TO_DATE('10:00:00', 'HH24:MI:SS'), TO_DATE('02:00:00', 'HH24:MI:SS'), 8, NULL, NULL);

-- Competitor 9: 2 entries
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (3, 9, TO_DATE('09:00:00', 'HH24:MI:SS'), TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 9, NULL, 4);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (8, 9, TO_DATE('08:00:00', 'HH24:MI:SS'), TO_DATE('09:00:00', 'HH24:MI:SS'), TO_DATE('01:00:00', 'HH24:MI:SS'), 9, NULL, 4);

-- Competitor 10: 3 entries
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (9, 10, TO_DATE('08:00:00', 'HH24:MI:SS'), TO_DATE('10:00:00', 'HH24:MI:SS'), TO_DATE('02:00:00', 'HH24:MI:SS'), 10, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (11, 10, TO_DATE('07:45:00', 'HH24:MI:SS'), TO_DATE('11:45:00', 'HH24:MI:SS'), TO_DATE('04:00:00', 'HH24:MI:SS'), 10, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (14, 10, TO_DATE('08:00:00', 'HH24:MI:SS'), TO_DATE('10:00:00', 'HH24:MI:SS'), TO_DATE('02:00:00', 'HH24:MI:SS'), 10, NULL, NULL);

-- Competitor 11: 3 entries
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (3, 11, TO_DATE('09:00:00', 'HH24:MI:SS'), TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 11, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (7, 11, TO_DATE('08:30:00', 'HH24:MI:SS'), TO_DATE('09:10:00', 'HH24:MI:SS'), TO_DATE('00:40:00', 'HH24:MI:SS'), 11, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (12, 11, TO_DATE('08:45:00', 'HH24:MI:SS'), TO_DATE('09:15:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 11, NULL, NULL);

-- =======================================
-- TEAM
-- =======================================
INSERT INTO team(
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values (1, 'Spurs', TO_DATE('22/SEP/2024', 'DD/MON/YYYY'), 1, 4);

INSERT INTO team(
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values (2, 'Chicago Bulls', TO_DATE('05/OCT/2024', 'DD/MON/YYYY'), 3, 9);

INSERT INTO team(
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values (3, 'Spurs', TO_DATE('02/FEB/2025', 'DD/MON/YYYY'), 7, 6);

INSERT INTO team(
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values (4, 'Lakers', TO_DATE('15/MAR/2025', 'DD/MON/YYYY'), 10, 7);

INSERT INTO team(
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values (5, 'Thunders', TO_DATE('29/JUN/2025', 'DD/MON/YYYY'), 14, 8);

-- team 1
UPDATE ENTRY
SET team_id = 1
WHERE event_id = 1 AND entry_no = 4;

UPDATE ENTRY
SET team_id = 1
WHERE event_id = 1 AND entry_no = 1;

UPDATE ENTRY
SET team_id = 1
WHERE event_id = 1 AND entry_no = 5;

-- team 2
UPDATE ENTRY
SET team_id = 2
WHERE event_id = 3 AND entry_no = 9;

UPDATE ENTRY
SET team_id = 2
WHERE event_id = 3 AND entry_no = 1;

UPDATE ENTRY
SET team_id = 2
WHERE event_id = 3 AND entry_no = 4;

-- team 3
UPDATE ENTRY
SET team_id = 3
WHERE event_id = 7 AND entry_no = 6;

UPDATE ENTRY
SET team_id = 3
WHERE event_id = 7 AND entry_no = 4;

UPDATE ENTRY
SET team_id = 3
WHERE event_id = 7 AND entry_no = 11;

-- team 4
UPDATE ENTRY
SET team_id = 4
WHERE event_id = 10 AND entry_no = 7;

UPDATE ENTRY
SET team_id = 4
WHERE event_id = 10 AND entry_no = 5;

-- team 5
UPDATE ENTRY
SET team_id = 5
WHERE event_id = 14 AND entry_no = 8;

UPDATE ENTRY
SET team_id = 5
WHERE event_id = 14 AND entry_no = 3;

UPDATE ENTRY
SET team_id = 5
WHERE event_id = 14 AND entry_no = 10;

COMMIT;