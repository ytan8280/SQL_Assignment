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
    WHERE e.comp_no = c.comp_no and e.entry_elapsedtime is not null
);

DESC competitor;

SELECT *
FROM competitor
ORDER BY comp_no;

COMMIT;

--(b)

