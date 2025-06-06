--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T5-rm-plsql.sql

--Student ID: 33524378
--Student Name: Tan Yan Yi

/* Comments for your marker:


*/

SET SERVEROUTPUT ON

SET ECHO ON


--(a)
-- Write your create function statemet,
-- finish it with a slash(/) followed by a blank line
CREATE OR REPLACE FUNCTION calc_elapsed_time(
    f_entry_starttime IN DATE,
    f_entry_finishtime IN DATE
) RETURN DATE IS 
    f_entry_elapsedtime DATE;
BEGIN
    f_entry_elapsedtime := TO_DATE('11-AUG-2007', 'DD-MON-YYYY') + (f_entry_finishtime - f_entry_starttime);
    RETURN f_entry_elapsedtime;
END;
/


-- Write Test Harness for (a)
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (3, 6, TO_DATE('09:00:00', 'HH24:MI:SS'), TO_DATE('09:30:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 6, NULL, NULL);

INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values (12, 7, TO_DATE('08:45:00', 'HH24:MI:SS'), TO_DATE('09:15:00', 'HH24:MI:SS'), TO_DATE('00:30:00', 'HH24:MI:SS'), 7, NULL, 3);

SELECT  entry_no,
        TO_CHAR(entry_starttime, 'HH24:MI:SS') AS start_time,
        TO_CHAR(entry_finishtime, 'HH24:MI:SS') AS finish_time,
        TO_CHAR(calc_elapsed_time(entry_starttime, entry_finishtime), 'HH24:MI:SS') AS elapsed_time
FROM entry
WHERE entry_starttime IS NOT NULL
ORDER BY entry_no;

ROLLBACK;

--(b)
-- Write your create trigger statement,
-- finish it with a slash(/) followed by a blank line
CREATE OR REPLACE TRIGGER maintain_entry BEFORE
    INSERT OR 
        UPDATE ON entry FOR EACH ROW
    BEGIN
        IF :new.entry_starttime IS NOT NULL AND :new.entry_finishtime IS NOT NULL THEN
            IF :new.entry_starttime = :new.entry_finishtime THEN
                RAISE_APPLICATION_ERROR(-20001, 'Start time and finish time cannot be the same');
            ELSIF :new.entry_finishtime < :new.entry_starttime THEN
                RAISE_APPLICATION_ERROR(-20002, 'Finisih time cannot be before start time');
            ELSE
                :new.entry_elapsedtime := calc_elapsed_time(:new.entry_starttime, :new.entry_finishtime);

                IF INSERTING THEN
                    IF :new.entry_finishtime IS NOT NULL THEN
                        UPDATE competitor
                        SET comp_completed_event = comp_completed_event + 1
                        WHERE comp_no = :new.comp_no;
                    END IF;
                ELSIF UPDATING THEN
                    IF :new.entry_finishtime IS NOT NULL THEN
                        UPDATE competitor
                        SET comp_completed_event = comp_completed_event + 1
                        WHERE comp_no = :new.comp_no;
                    END IF;
                END IF;
                DBMS_OUTPUT.PUT_LINE('Elapsed time updated to ' || to_char(:new.entry_elapsedtime, 'HH24:MI:SS'));
            END IF;
        ELSE
            :new.entry_elapsedtime := NULL;
        END IF;
    END;
/


-- Write Test Harness for (b)

-- Before insert: SHow existing entries for competitor 1
SELECT
    entry_no,
    event_id,
    comp_no,
    to_char(entry_starttime, 'HH24:MI:SS') AS start_time,
    to_char(entry_finishtime, 'HH24:MI:SS') AS finish_time,
    to_char(entry_elapsedtime, 'HH24:MI:SS') AS elapsed_time
FROM 
    entry
WHERE
    comp_no = 1;

SELECT 
    comp_no,
    comp_completed_event
FROM
    competitor
WHERE 
    comp_no = 1;

DECLARE
    output VARCHAR2(200);
BEGIN
    INSERT INTO entry (entry_no, event_id, comp_no, entry_starttime, entry_finishtime)
    VALUES (999, 1, 1, to_date('09:00:00', 'HH24:MI:SS'), to_date('09:30:00', 'HH24:MI:SS'));
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Inserted entry with elapsed time calculated');
END;
/

-- After insert: Check if trigger worked (elapsed time)
SELECT
    entry_no,
    event_id,
    comp_no,
    to_char(entry_starttime, 'HH24:MI:SS') AS start_time,
    to_char(entry_finishtime, 'HH24:MI:SS') AS finish_time,
    to_char(entry_elapsedtime, 'HH24:MI:SS') AS elapsed_time
FROM 
    entry
WHERE
    comp_no = 1;

SELECT 
    comp_no,
    comp_completed_event
FROM
    competitor
WHERE 
    comp_no = 1;

ROLLBACK;

--(c)
-- Write your create procedure statement,
-- finish it with a slash(/) followed by a blank line