--****PLEASE ENTER YOUR DETAILS BELOW****
--T3-rm-dm.sql

--Student ID: 33524378
--Student Name: Tan Yan Yi

/* Comments for your marker:




*/

--(a)
DROP SEQUENCE competitor_seq;
DROP SEQUENCE team_seq;

CREATE SEQUENCE competitor_seq START WITH 100 INCREMENT BY 5;
CREATE SEQUENCE team_seq START WITH 100 INCREMENT BY 5;

--(b)
INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( competitor_seq.NEXTVAL,
            'Keith',
            'Rose',
            'M',
            TO_DATE('11/FEB/2003','DD/MON/YYYY'),
            'keithrose0281@student.monash.edu',
            'Y',
            '0422141112' );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (
    (
        SELECT 
            e.event_id
        FROM 
            carnival c
        JOIN event e ON c.carn_date = e.carn_date
        JOIN eventtype et on et.eventtype_code = e.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
    ),
    (
        SELECT NVL(MAX(entry_no), 0) + 1
        FROM 
            entry e
        JOIN event ev ON e.event_id = ev.event_id
        JOIN carnival c ON ev.carn_date = c.carn_date 
        JOIN eventtype et on et.eventtype_code = ev.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
    ),
    NULL,
    NULL,
    NULL,
    competitor_seq.CURRVAL,
    NULL,
    (
        SELECT 
            char_id
        FROM 
            charity
        WHERE upper(char_name) = upper('Salvation Army')
    )
    );

INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( competitor_seq.NEXTVAL,
            'Jackson',
            'Bull',
            'M',
            TO_DATE('29/DEC/2002','DD/MON/YYYY'),
            'jacksonbull2671@student.monash.edu',
            'Y',
            '0422412524' );

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (
    (
        SELECT 
            e.event_id
        FROM 
            carnival c
        JOIN event e ON c.carn_date = e.carn_date
        JOIN eventtype et on et.eventtype_code = e.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
    ),
    (
        SELECT NVL(MAX(entry_no), 0) + 1
        FROM 
            entry e
        JOIN event ev ON e.event_id = ev.event_id
        JOIN carnival c ON ev.carn_date = c.carn_date 
        JOIN eventtype et on et.eventtype_code = ev.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
    ),
    NULL,
    NULL,
    NULL,
    competitor_seq.CURRVAL,
    NULL,
    (
        SELECT 
            char_id
        FROM 
            charity
        WHERE upper(char_name) = upper('RSPCA')
    )
    );

INSERT INTO team(
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values (
    team_seq.NEXTVAL,
    'Super Runners', 
    (
        SELECT 
            c.carn_date
        FROM 
            carnival c
        JOIN event e ON c.carn_date = e.carn_date
        JOIN eventtype et on et.eventtype_code = e.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
    ), 
    (
        SELECT 
            e.event_id
        FROM 
            carnival c
        JOIN event e ON c.carn_date = e.carn_date
        JOIN eventtype et on et.eventtype_code = e.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
    ), 
    (
        SELECT
            e.entry_no
        FROM entry e
        JOIN competitor c ON e.comp_no = c.comp_no
        WHERE upper(comp_fname) = upper('Keith') and upper(comp_lname) = upper('Rose') and comp_phone = '0422141112'
    )
    );

UPDATE entry
SET team_id = team_seq.CURRVAL
WHERE event_id = (
    SELECT 
            e.event_id
        FROM 
            carnival c
        JOIN event e ON c.carn_date = e.carn_date
        JOIN eventtype et on et.eventtype_code = e.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
) and entry_no = (
    SELECT
            e.entry_no
        FROM entry e
        JOIN competitor c ON e.comp_no = c.comp_no
        WHERE upper(comp_fname) = upper('Keith') and upper(comp_lname) = upper('Rose') and comp_phone = '0422141112'
);

UPDATE entry
SET team_id = team_seq.CURRVAL
WHERE event_id = (
    SELECT 
            e.event_id
        FROM 
            carnival c
        JOIN event e ON c.carn_date = e.carn_date
        JOIN eventtype et on et.eventtype_code = e.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
) and entry_no = (
    SELECT
            e.entry_no
        FROM entry e
        JOIN competitor c ON e.comp_no = c.comp_no
        WHERE upper(comp_fname) = upper('Jackson') and upper(comp_lname) = upper('Bull') and comp_phone = '0422412524'
);


--(c)
UPDATE entry
SET event_id = (
    SELECT 
            e.event_id
        FROM 
            carnival c
        JOIN event e ON c.carn_date = e.carn_date
        JOIN eventtype et on et.eventtype_code = e.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('5 Km run')
),
char_id = (
    SELECT char_id
    FROM charity 
    WHERE upper(char_name) = upper('Beyond Blue')
)
WHERE event_id = (
    SELECT 
            e.event_id
        FROM 
            carnival c
        JOIN event e ON c.carn_date = e.carn_date
        JOIN eventtype et on et.eventtype_code = e.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
) and entry_no = (
    SELECT
            e.entry_no
        FROM entry e
        JOIN competitor c ON e.comp_no = c.comp_no
        WHERE upper(comp_fname) = upper('Jackson') and upper(comp_lname) = upper('Bull') and comp_phone = '0422412524'
);


--(d)
UPDATE entry
SET team_id = NULL
WHERE team_id = (
    SELECT team_id
    FROM TEAM
    WHERE UPPER(team_name) = UPPER('Super Runners')
);

DELETE FROM team
WHERE upper(team_name) = upper('Super Runners');

DELETE FROM entry
WHERE event_id = (
    SELECT 
            e.event_id
        FROM 
            carnival c
        JOIN event e ON c.carn_date = e.carn_date
        JOIN eventtype et on et.eventtype_code = e.eventtype_code
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(eventtype_desc) = upper('10 Km run')
) and entry_no = (
    SELECT
            e.entry_no
        FROM entry e
        JOIN competitor c ON e.comp_no = c.comp_no
        WHERE upper(comp_fname) = upper('Keith') and upper(comp_lname) = upper('Rose') and comp_phone = '0422141112'
);

COMMIT;
