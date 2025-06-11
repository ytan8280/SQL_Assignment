--****PLEASE ENTER YOUR DETAILS BELOW****
--T4-rm-mods.sql

--Student ID: 33524378
--Student Name: Tan Yan Yi

/* Comments for your marker:




*/

--(a)
ALTER TABLE competitor ADD (
    comp_completed_event NUMBER(3) DEFAULT 0 NOT NULL
);

COMMENT ON COLUMN competitor.comp_completed_event IS
    'The number of events completed by the competitor';

UPDATE competitor c
SET comp_completed_event = (
    SELECT COUNT(EVENT_ID)
    FROM entry e
    WHERE e.comp_no = c.comp_no and e.entry_finishtime is not null
);

DESC competitor;

SELECT *
FROM competitor
ORDER BY comp_no;

COMMIT;

--(b)
DROP TABLE entry_charity CASCADE CONSTRAINTS PURGE;

CREATE TABLE entry_charity (
    event_id            NUMBER(6) NOT NULL,
    entry_no            NUMBER(5) NOT NULL,
    char_id             NUMBER(3) NOT NULL,
    support_percentage  NUMBER(3) NOT NULL
);

COMMENT ON COLUMN entry_charity.event_id IS
    'Event id (surrogate primary key)';

COMMENT ON COLUMN entry_charity.entry_no IS
    'Entry number (unique only within an event)';

COMMENT ON COLUMN entry_charity.char_id IS
    'Charity unique identifier';

COMMENT ON COLUMN entry_charity.support_percentage IS
    'Percentage of the total funds raised to the charity (0 to 100) ';

ALTER TABLE entry_charity
    ADD CONSTRAINT entry_charity_pk PRIMARY KEY ( event_id, entry_no, char_id );

ALTER TABLE entry_charity
    ADD CONSTRAINT chk_supportpercentage CHECK ( support_percentage BETWEEN 0 AND 100 );

ALTER TABLE entry_charity
    ADD CONSTRAINT entry_charity_entry_fk FOREIGN KEY ( event_id, entry_no )
        REFERENCES entry ( event_id, entry_no );

ALTER TABLE entry_charity
    ADD CONSTRAINT charity_charity_entry FOREIGN KEY ( char_id )
        REFERENCES charity ( char_id );

DESC entry_charity;

INSERT INTO entry_charity (
    event_id,
    entry_no,
    char_id,
    support_percentage
) VALUES (
    (
        SELECT 
            e.event_id
        FROM 
            entry e
        JOIN event ev ON e.event_id = ev.event_id
        JOIN carnival c ON ev.carn_date = c.carn_date
        JOIN competitor com ON e.comp_no = com.comp_no
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(comp_fname) = upper('Jackson') and upper(comp_lname) = upper('Bull')
    ),
    (
        SELECT 
            e.entry_no
        FROM 
            entry e
        JOIN event ev ON e.event_id = ev.event_id
        JOIN carnival c ON ev.carn_date = c.carn_date
        JOIN competitor com ON e.comp_no = com.comp_no
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(comp_fname) = upper('Jackson') and upper(comp_lname) = upper('Bull')
    ),
    (
        SELECT char_id
        FROM charity
        WHERE upper(char_name) = upper('RSPCA')
    ),
    70
);

INSERT INTO entry_charity (
    event_id,
    entry_no,
    char_id,
    support_percentage
) VALUES (
    (
        SELECT 
            e.event_id
        FROM 
            entry e
        JOIN event ev ON e.event_id = ev.event_id
        JOIN carnival c ON ev.carn_date = c.carn_date
        JOIN competitor com ON e.comp_no = com.comp_no
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(comp_fname) = upper('Jackson') and upper(comp_lname) = upper('Bull')
    ),
    (
        SELECT 
            e.entry_no
        FROM 
            entry e
        JOIN event ev ON e.event_id = ev.event_id
        JOIN carnival c ON ev.carn_date = c.carn_date
        JOIN competitor com ON e.comp_no = com.comp_no
        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025') and upper(comp_fname) = upper('Jackson') and upper(comp_lname) = upper('Bull')
    ),
    (
        SELECT char_id
        FROM charity
        WHERE upper(char_name) = upper('Beyond Blue')
    ),
    30
);

SELECT * 
FROM entry_charity;

COMMIT;


