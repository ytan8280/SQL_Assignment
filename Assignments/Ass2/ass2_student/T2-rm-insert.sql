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
insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 1,
           'John',
           'Lee',
           'M',
           to_date('21/MAR/2004','DD/MON/YYYY'),
           'johnlee9209@student.monash.edu',
           'Y',
           '0412345678' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 2,
           'Alice',
           'Chang',
           'F',
           to_date('05/MAR/2001','DD/MON/YYYY'),
           'alicechange4289@student.monash.edu',
           'Y',
           '0464783745' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 3,
           'Adeline',
           'Chang',
           'F',
           to_date('10/MAY/1990','DD/MON/YYYY'),
           'adeline.chang@monash.edu',
           'Y',
           '0423456789' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 4,
           'David',
           'Ong',
           'M',
           to_date('30/JUL/2005','DD/MON/YYYY'),
           'davidong2893@student.monash.edu',
           'Y',
           '0487654321' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 5,
           'Li',
           'Hom',
           'M',
           to_date('01/DEC/1988','DD/MON/YYYY'),
           'li.hom@monash.edu',
           'Y',
           '0400123456' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 6,
           'John',
           'Wick',
           'M',
           to_date('24/JUN/1970','DD/MON/YYYY'),
           'johnwick66@gmail.com',
           'N',
           '0472879389' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 7,
           'Tom',
           'Brown',
           'M',
           to_date('18/MAR/1988','DD/MON/YYYY'),
           'tombrown@gmail.com',
           'N',
           '0404040404' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 8,
           'Grace',
           'Liu',
           'F',
           to_date('03/MAY/1999','DD/MON/YYYY'),
           'grace.liu@gmail.com',
           'N',
           '0409090909' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 9,
           'Marcus',
           'Lim',
           'M',
           to_date('17/JUL/1998','DD/MON/YYYY'),
           'marcuslim277@gmail.com',
           'N',
           '0466667777' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 10,
           'Yet',
           'Ge',
           'M',
           to_date('27/AUG/1997','DD/MON/YYYY'),
           'yetge@hotmail.com',
           'N',
           '0444443333' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 11,
           'Ethan',
           'Kong',
           'U',
           to_date('02/FEB/2004','DD/MON/YYYY'),
           'ethankong2623@student.monash.edu',
           'Y',
           '0433221100' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 12,
           'Henry',
           'Liu',
           'M',
           to_date('18/NOV/1992','DD/MON/YYYY'),
           'henryliu7777@student.monash.edu',
           'Y',
           '0446297289' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 13,
           'Jason',
           'Aw',
           'M',
           to_date('18/NOV/1977','DD/MON/YYYY'),
           'jasonaw267@gmail.com',
           'N',
           '0419378444' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 14,
           'Bryan',
           'Wee',
           'M',
           to_date('27/FEB/2002','DD/MON/YYYY'),
           'bryanwee8278@student.monash.edu',
           'Y',
           '0433759028' );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( 15,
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
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 1,
           1,
           to_date('09:30:00','HH24:MI:SS'),
           to_date('10:00:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           1,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 3,
           1,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           1,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 8,
           1,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('08:50:00','HH24:MI:SS'),
           to_date('00:50:00','HH24:MI:SS'),
           1,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 13,
           1,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('01:00:00','HH24:MI:SS'),
           1,
           null,
           null );

-- Competitor 2: enters 3 events
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 2,
           2,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('01:00:00','HH24:MI:SS'),
           2,
           null,
           1 );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 4,
           2,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('01:00:00','HH24:MI:SS'),
           2,
           null,
           1 );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 12,
           2,
           to_date('08:45:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('00:45:00','HH24:MI:SS'),
           2,
           null,
           1 );

-- Competitor 3: enters 4 events
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 5,
           3,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('10:30:00','HH24:MI:SS'),
           to_date('02:00:00','HH24:MI:SS'),
           3,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 9,
           3,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('10:00:00','HH24:MI:SS'),
           to_date('02:00:00','HH24:MI:SS'),
           3,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 11,
           3,
           to_date('07:45:00','HH24:MI:SS'),
           to_date('12:00:00','HH24:MI:SS'),
           to_date('04:15:00','HH24:MI:SS'),
           3,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 14,
           3,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('10:00:00','HH24:MI:SS'),
           to_date('02:00:00','HH24:MI:SS'),
           3,
           null,
           null );

-- Competitor 4: 3 entries
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 1,
           4,
           to_date('09:30:00','HH24:MI:SS'),
           to_date('10:15:00','HH24:MI:SS'),
           to_date('00:45:00','HH24:MI:SS'),
           4,
           null,
           2 );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 3,
           4,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:40:00','HH24:MI:SS'),
           to_date('00:40:00','HH24:MI:SS'),
           4,
           null,
           2 );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 7,
           4,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:00:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           4,
           null,
           2 );

-- Competitor 5: 3 entries
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 1,
           5,
           to_date('09:30:00','HH24:MI:SS'),
           to_date('10:00:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           5,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 10,
           5,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('08:20:00','HH24:MI:SS'),
           to_date('00:20:00','HH24:MI:SS'),
           5,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 12,
           5,
           to_date('08:45:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('00:45:00','HH24:MI:SS'),
           5,
           null,
           null );

-- Competitor 6: 2 entries (one is uncompleted)
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 7,
           6,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:00:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           6,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 12,
           6,
           null,
           null,
           null,
           6,
           null,
           null );

-- Competitor 7: 1 entry
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 10,
           7,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('08:20:00','HH24:MI:SS'),
           to_date('00:20:00','HH24:MI:SS'),
           7,
           null,
           3 );

-- Competitor 8: 2 entries (one uncompleted)
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 11,
           8,
           null,
           null,
           null,
           8,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 14,
           8,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('10:00:00','HH24:MI:SS'),
           to_date('02:00:00','HH24:MI:SS'),
           8,
           null,
           null );

-- Competitor 9: 2 entries
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 3,
           9,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           9,
           null,
           4 );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 8,
           9,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('09:00:00','HH24:MI:SS'),
           to_date('01:00:00','HH24:MI:SS'),
           9,
           null,
           4 );

-- Competitor 10: 3 entries
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 9,
           10,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('10:00:00','HH24:MI:SS'),
           to_date('02:00:00','HH24:MI:SS'),
           10,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 11,
           10,
           to_date('07:45:00','HH24:MI:SS'),
           to_date('11:45:00','HH24:MI:SS'),
           to_date('04:00:00','HH24:MI:SS'),
           10,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 14,
           10,
           to_date('08:00:00','HH24:MI:SS'),
           to_date('10:00:00','HH24:MI:SS'),
           to_date('02:00:00','HH24:MI:SS'),
           10,
           null,
           null );

-- Competitor 11: 3 entries
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 3,
           11,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           11,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 7,
           11,
           to_date('08:30:00','HH24:MI:SS'),
           to_date('09:10:00','HH24:MI:SS'),
           to_date('00:40:00','HH24:MI:SS'),
           11,
           null,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( 12,
           11,
           to_date('08:45:00','HH24:MI:SS'),
           to_date('09:15:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           11,
           null,
           null );

-- =======================================
-- TEAM
-- =======================================
insert into team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values ( 1,
           'Spurs',
           to_date('22/SEP/2024','DD/MON/YYYY'),
           1,
           4 );

insert into team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values ( 2,
           'Chicago Bulls',
           to_date('05/OCT/2024','DD/MON/YYYY'),
           3,
           9 );

insert into team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values ( 3,
           'Spurs',
           to_date('02/FEB/2025','DD/MON/YYYY'),
           7,
           6 );

insert into team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values ( 4,
           'Lakers',
           to_date('15/MAR/2025','DD/MON/YYYY'),
           10,
           7 );

insert into team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values ( 5,
           'Thunders',
           to_date('29/JUN/2025','DD/MON/YYYY'),
           14,
           8 );

-- team 1
update entry
   set
    team_id = 1
 where event_id = 1
   and entry_no = 4;

update entry
   set
    team_id = 1
 where event_id = 1
   and entry_no = 1;

update entry
   set
    team_id = 1
 where event_id = 1
   and entry_no = 5;

-- team 2
update entry
   set
    team_id = 2
 where event_id = 3
   and entry_no = 9;

update entry
   set
    team_id = 2
 where event_id = 3
   and entry_no = 1;

update entry
   set
    team_id = 2
 where event_id = 3
   and entry_no = 4;

-- team 3
update entry
   set
    team_id = 3
 where event_id = 7
   and entry_no = 6;

update entry
   set
    team_id = 3
 where event_id = 7
   and entry_no = 4;

update entry
   set
    team_id = 3
 where event_id = 7
   and entry_no = 11;

-- team 4
update entry
   set
    team_id = 4
 where event_id = 10
   and entry_no = 7;

update entry
   set
    team_id = 4
 where event_id = 10
   and entry_no = 5;

-- team 5
update entry
   set
    team_id = 5
 where event_id = 14
   and entry_no = 8;

update entry
   set
    team_id = 5
 where event_id = 14
   and entry_no = 3;

update entry
   set
    team_id = 5
 where event_id = 14
   and entry_no = 10;

commit;