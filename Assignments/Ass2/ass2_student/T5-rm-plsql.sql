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

CREATE OR REPLACE PROCEDURE prc_entry_registration (
    p_comp_no           IN NUMBER,
    p_carn_name         IN VARCHAR2,
    p_eventtype_desc    IN VARCHAR2,
    p_team_name         IN VARCHAR2,
    p_char_name         IN VARCHAR2,
    p_output            OUT VARCHAR2
) IS
    var_carn_date       DATE;
    var_event_id        NUMBER;
    var_team_id         NUMBER := NULL;
    var_char_id         NUMBER := NULL;
    var_entry_no        NUMBER;
    var_exists          NUMBER;

BEGIN
    SELECT carn_date INTO var_carn_date
    FROM carnival
    WHERE upper(carn_name) = upper(p_carn_name);

    SELECT e.event_id INTO var_event_id
    FROM event e
    JOIN eventtype ev ON e.eventtype_code = ev.eventtype_code
    WHERE upper(eventtype_desc) = upper(p_eventtype_desc)
        AND carn_date = var_carn_date;

    SELECT COUNT(*) INTO var_exists
    FROM entry
    WHERE comp_no = p_comp_no
        AND event_id = var_event_id;
    
    IF var_exists > 0 THEN
        p_output := 'Competitor already registered for this event.';
        RETURN;
    END IF;

    SELECT NVL(MAX(entry_no), 0) + 1 INTO var_entry_no
    FROM entry
    WHERE event_id = var_event_id;

    
    INSERT INTO entry (event_id, entry_no, comp_no, team_id, char_id)
    VALUES (var_event_id, var_entry_no, p_comp_no, NULL, NULL);

    IF p_team_name IS NOT NULL THEN
        BEGIN
            SELECT team_id INTO var_team_id
            FROM team
            WHERE upper(team_name) = upper(p_team_name)
                AND carn_date = var_carn_date;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                SELECT team_seq.NEXTVAL INTO var_team_id FROM dual;
                INSERT INTO team (
                    team_id, team_name, carn_date, event_id, entry_no
                ) VALUES (
                    var_team_id, p_team_name, var_carn_date, var_event_id, var_entry_no
                );
        END;

        UPDATE entry
        SET team_id = var_team_id
        WHERE event_id = var_event_id AND entry_no = var_entry_no;
    END IF;

    IF p_char_name IS NOT NULL THEN
        BEGIN 
            SELECT char_id INTO var_char_id
            FROM charity
            WHERE upper(char_name) = upper(p_char_name);
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                p_output := 'Charity not found: ' || p_char_name;
                RETURN;
        END;

        UPDATE entry
        SET char_id = var_char_id
        WHERE event_id = var_event_id AND entry_no = var_entry_no;

        INSERT INTO entry_charity (event_id, entry_no, char_id, support_percentage)
        VALUES (var_event_id, var_entry_no, var_char_id, 100);
    END IF;

    p_output := 'Registration successful. Entry number is ' || var_entry_no;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_output := 'Carnival or event not found.';
    WHEN OTHERS THEN
        p_output := 'Unexpected error: ' || SQLERRM;

END;
/


-- Write Test Harness for (c)
-- BEFORE: Check existing entries for competitor 1
SELECT * FROM entry where comp_no = 1;

-- TEST 1: Invalid competitor (e.g, doesn't exist)
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_entry_registration(9999, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Amnesty International', output);
    DBMS_OUTPUT.PUT_LINE(output);
END;
/

-- AFTER
SELECT * FROM entry WHERE comp_no = 9999;

-- TEST 2: Valid competitor, new team creation
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_entry_registration(1, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Amnesty International', output);
    DBMS_OUTPUT.PUT_LINE(output);
END;
/

SELECT * FROM entry WHERE comp_no = 1;
SELECT * FROM team WHERE upper(team_name) = upper('Super Runners');

-- TEST 3: Same team, second competitor joins as a member
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_entry_registration(3, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Amnesty International', output);
    DBMS_OUTPUT.PUT_LINE(output);
END;
/

SELECT * FROM entry WHERE comp_no = 3;
SELECT * FROM team WHERE upper(team_name) = upper('Super Runners');

-- TEST 4: Competitor tries to register with a different charity
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_entry_registration(1, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Beyond Blue', output);
    DBMS_OUTPUT.PUT_LINE(output);
END;
/

SELECT * FROM entry WHERE comp_no = 1;

-- TEST 5: Duplicate entry for same event (should not insert again)
DECLARE
    output VARCHAR2(200);
BEGIN
    prc_entry_registration(1, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Amnesty International', output);
    DBMS_OUTPUT.PUT_LINE(output);
END;
/

SELECT * FROM entry WHERE comp_no = 1;

ROLLBACK;

