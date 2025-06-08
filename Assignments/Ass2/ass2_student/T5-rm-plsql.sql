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
CREATE OR REPLACE FUNCTION CALC_ELAPSED_TIME (
    F_ENTRY_STARTTIME  IN DATE,
    F_ENTRY_FINISHTIME IN DATE
) RETURN DATE IS
    F_ENTRY_ELAPSEDTIME DATE;
BEGIN
    F_ENTRY_ELAPSEDTIME := TO_DATE ( '11-AUG-2007', 'DD-MON-YYYY' ) + ( F_ENTRY_FINISHTIME - F_ENTRY_STARTTIME );
    RETURN F_ENTRY_ELAPSEDTIME;
END;
/


-- Write Test Harness for (a)
--Insert sample entries
INSERT INTO ENTRY (
    EVENT_ID,
    ENTRY_NO,
    ENTRY_STARTTIME,
    ENTRY_FINISHTIME,
    ENTRY_ELAPSEDTIME,
    COMP_NO,
    TEAM_ID,
    CHAR_ID
) VALUES ( 3,
           6,
           TO_DATE('09:00:00', 'HH24:MI:SS'),
           TO_DATE('09:30:00', 'HH24:MI:SS'),
           TO_DATE('00:30:00', 'HH24:MI:SS'),
           6,
           NULL,
           NULL );

INSERT INTO ENTRY (
    EVENT_ID,
    ENTRY_NO,
    ENTRY_STARTTIME,
    ENTRY_FINISHTIME,
    ENTRY_ELAPSEDTIME,
    COMP_NO,
    TEAM_ID,
    CHAR_ID
) VALUES ( 12,
           7,
           TO_DATE('08:45:00', 'HH24:MI:SS'),
           TO_DATE('09:15:00', 'HH24:MI:SS'),
           TO_DATE('00:30:00', 'HH24:MI:SS'),
           7,
           NULL,
           3 );

SELECT
    ENTRY_NO,
    TO_CHAR(ENTRY_STARTTIME, 'HH24:MI:SS')  AS START_TIME,
    TO_CHAR(ENTRY_FINISHTIME, 'HH24:MI:SS') AS FINISH_TIME,
    TO_CHAR(
        CALC_ELAPSED_TIME(ENTRY_STARTTIME, ENTRY_FINISHTIME),
        'HH24:MI:SS'
    )                                       AS ELAPSED_TIME
FROM
    ENTRY
WHERE
    ENTRY_STARTTIME IS NOT NULL
ORDER BY
    ENTRY_NO;

ROLLBACK;

--(b)
-- Write your create trigger statement,
-- finish it with a slash(/) followed by a blank line
CREATE OR REPLACE TRIGGER MAINTAIN_ENTRY BEFORE
    INSERT OR UPDATE ON ENTRY
    FOR EACH ROW
BEGIN
    IF
        :NEW.ENTRY_STARTTIME IS NOT NULL
        AND :NEW.ENTRY_FINISHTIME IS NOT NULL
    THEN
        IF :NEW.ENTRY_STARTTIME = :NEW.ENTRY_FINISHTIME THEN
            RAISE_APPLICATION_ERROR(-20001, 'Start time and finish time cannot be the same');
        ELSIF :NEW.ENTRY_FINISHTIME < :NEW.ENTRY_STARTTIME THEN
            RAISE_APPLICATION_ERROR(-20002, 'Finish time cannot be before start time');
        ELSE
            :NEW.ENTRY_ELAPSEDTIME := CALC_ELAPSED_TIME(:NEW.ENTRY_STARTTIME,
                                                        :NEW.ENTRY_FINISHTIME);

            IF INSERTING THEN
                IF :NEW.ENTRY_FINISHTIME IS NOT NULL THEN
                    UPDATE COMPETITOR
                    SET
                        COMP_COMPLETED_EVENT = COMP_COMPLETED_EVENT + 1
                    WHERE
                        COMP_NO = :NEW.COMP_NO;

                END IF;

            ELSIF UPDATING THEN
                IF :NEW.ENTRY_FINISHTIME IS NOT NULL THEN
                    UPDATE COMPETITOR
                    SET
                        COMP_COMPLETED_EVENT = COMP_COMPLETED_EVENT + 1
                    WHERE
                        COMP_NO = :NEW.COMP_NO;

                END IF;
            END IF;

            DBMS_OUTPUT.PUT_LINE('Elapsed time updated to '
                                 || TO_CHAR(:NEW.ENTRY_ELAPSEDTIME,
                                            'HH24:MI:SS'));
        END IF;

    ELSE
        :NEW.ENTRY_ELAPSEDTIME := NULL;
    END IF;
END;
/


-- Write Test Harness for (b)

-- Before insert: SHow existing entries for competitor 1
SELECT
    ENTRY_NO,
    EVENT_ID,
    COMP_NO,
    TO_CHAR(ENTRY_STARTTIME, 'HH24:MI:SS')   AS START_TIME,
    TO_CHAR(ENTRY_FINISHTIME, 'HH24:MI:SS')  AS FINISH_TIME,
    TO_CHAR(ENTRY_ELAPSEDTIME, 'HH24:MI:SS') AS ELAPSED_TIME
FROM
    ENTRY
WHERE
    COMP_NO = 1;

SELECT
    COMP_NO,
    COMP_COMPLETED_EVENT
FROM
    COMPETITOR
WHERE
    COMP_NO = 1;

BEGIN
    INSERT INTO ENTRY (
        ENTRY_NO,
        EVENT_ID,
        COMP_NO,
        ENTRY_STARTTIME,
        ENTRY_FINISHTIME
    ) VALUES ( 999,
               1,
               1,
               TO_DATE('09:30:00', 'HH24:MI:SS'),
               TO_DATE('10:00:00', 'HH24:MI:SS') );

    DBMS_OUTPUT.PUT_LINE('Inserted entry with elapsed time calculated');
END;
/

-- After insert: Check if trigger worked (elapsed time)
SELECT
    ENTRY_NO,
    EVENT_ID,
    COMP_NO,
    TO_CHAR(ENTRY_STARTTIME, 'HH24:MI:SS')   AS START_TIME,
    TO_CHAR(ENTRY_FINISHTIME, 'HH24:MI:SS')  AS FINISH_TIME,
    TO_CHAR(ENTRY_ELAPSEDTIME, 'HH24:MI:SS') AS ELAPSED_TIME
FROM
    ENTRY
WHERE
    ENTRY_NO = 999;

SELECT
    COMP_NO,
    COMP_COMPLETED_EVENT
FROM
    COMPETITOR
WHERE
    COMP_NO = 1;

-- Test trigger: update finish time – success
BEGIN
    UPDATE ENTRY
    SET
        ENTRY_FINISHTIME = TO_DATE('10:15:00', 'HH24:MI:SS')
    WHERE
        ENTRY_NO = 999;

END;
/

-- After value: confirm new elapsed time and increment
SELECT
    ENTRY_NO,
    TO_CHAR(ENTRY_ELAPSEDTIME, 'HH24:MI:SS') AS ELAPSED_TIME
FROM
    ENTRY
WHERE
    ENTRY_NO = 999;

SELECT
    COMP_NO,
    COMP_COMPLETED_EVENT
FROM
    COMPETITOR
WHERE
    COMP_NO = 1;

-- Test trigger: insert with start = finish – error
BEGIN
    INSERT INTO ENTRY (
        ENTRY_NO,
        EVENT_ID,
        COMP_NO,
        ENTRY_STARTTIME,
        ENTRY_FINISHTIME
    ) VALUES ( 2001,
               1,
               1,
               TO_DATE('09:30:00', 'HH24:MI:SS'),
               TO_DATE('09:30:00', 'HH24:MI:SS') );

END;
/

-- Test trigger: insert with finish before start – error
BEGIN
    INSERT INTO ENTRY (
        ENTRY_NO,
        EVENT_ID,
        COMP_NO,
        ENTRY_STARTTIME,
        ENTRY_FINISHTIME
    ) VALUES ( 2002,
               1,
               1,
               TO_DATE('09:30:00', 'HH24:MI:SS'),
               TO_DATE('09:00:00', 'HH24:MI:SS') );

END;
/

-- Test trigger: insert with only start time – success, elapsed_time is null
BEGIN
    INSERT INTO ENTRY (
        ENTRY_NO,
        EVENT_ID,
        COMP_NO,
        ENTRY_STARTTIME
    ) VALUES ( 2003,
               1,
               1,
               TO_DATE('09:30:00', 'HH24:MI:SS') );

END;
/

-- Test trigger: insert with no times – success, elapsed_time is null
BEGIN
    INSERT INTO ENTRY (
        ENTRY_NO,
        EVENT_ID,
        COMP_NO
    ) VALUES ( 2004,
               1,
               1 );

END;
/

-- After value: check entries
SELECT
    ENTRY_NO,
    TO_CHAR(ENTRY_STARTTIME, 'HH24:MI:SS')   AS START_TIME,
    TO_CHAR(ENTRY_FINISHTIME, 'HH24:MI:SS')  AS FINISH_TIME,
    TO_CHAR(ENTRY_ELAPSEDTIME, 'HH24:MI:SS') AS ELAPSED_TIME
FROM
    ENTRY
WHERE
    ENTRY_NO IN ( 2003, 2004 )
ORDER BY
    ENTRY_NO;

-- After value: final check on competitor's completed events
SELECT
    COMP_NO,
    COMP_COMPLETED_EVENT
FROM
    COMPETITOR
WHERE
    COMP_NO = 1;

ROLLBACK;

--(c)
-- Write your create procedure statement,
-- finish it with a slash(/) followed by a blank line

CREATE OR REPLACE PROCEDURE PRC_ENTRY_REGISTRATION (
    P_COMP_NO        IN NUMBER,
    P_CARN_NAME      IN VARCHAR2,
    P_EVENTTYPE_DESC IN VARCHAR2,
    P_TEAM_NAME      IN VARCHAR2,
    P_CHAR_NAME      IN VARCHAR2,
    P_OUTPUT         OUT VARCHAR2
) IS

    VAR_CARN_DATE DATE;
    VAR_EVENT_ID    NUMBER;
    VAR_TEAM_ID     NUMBER := NULL;
    VAR_CHAR_ID     NUMBER := NULL;
    VAR_ENTRY_NO    NUMBER;
    VAR_EXISTS      NUMBER;
    VAR_COMP_COUNT  NUMBER;
BEGIN
    SELECT COUNT(*) INTO VAR_COMP_COUNT
    FROM COMPETITOR
    WHERE COMP_NO = P_COMP_NO;

    IF VAR_COMP_COUNT = 0 THEN
        P_OUTPUT := 'Invalid competitor: Competitor number ' || P_COMP_NO || ' not found.';
        RETURN;
    END IF;

    SELECT
        CARN_DATE
    INTO VAR_CARN_DATE
    FROM
        CARNIVAL
    WHERE
        UPPER(CARN_NAME) = UPPER(P_CARN_NAME);

    SELECT
        E.EVENT_ID
    INTO VAR_EVENT_ID
    FROM
             EVENT E
        JOIN EVENTTYPE EV ON E.EVENTTYPE_CODE = EV.EVENTTYPE_CODE
    WHERE
            UPPER(EVENTTYPE_DESC) = UPPER(P_EVENTTYPE_DESC)
        AND CARN_DATE = VAR_CARN_DATE;

    SELECT
        COUNT(*)
    INTO VAR_EXISTS
    FROM
        ENTRY
    WHERE
            COMP_NO = P_COMP_NO
        AND EVENT_ID = VAR_EVENT_ID;

    IF VAR_EXISTS > 0 THEN
        P_OUTPUT := 'Competitor already registered for this event.';
        RETURN;
    END IF;
    
    SELECT
        NVL(
            MAX(ENTRY_NO),
            0
        ) + 1
    INTO VAR_ENTRY_NO
    FROM
        ENTRY
    WHERE
        EVENT_ID = VAR_EVENT_ID;

    INSERT INTO ENTRY (
        EVENT_ID,
        ENTRY_NO,
        COMP_NO,
        TEAM_ID,
        CHAR_ID
    ) VALUES ( VAR_EVENT_ID,
               VAR_ENTRY_NO,
               P_COMP_NO,
               NULL,
               NULL );

    IF P_TEAM_NAME IS NOT NULL THEN
        BEGIN
            SELECT
                TEAM_ID
            INTO VAR_TEAM_ID
            FROM
                TEAM
            WHERE
                    UPPER(TEAM_NAME) = UPPER(P_TEAM_NAME)
                AND CARN_DATE = VAR_CARN_DATE;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                SELECT
                    TEAM_SEQ.NEXTVAL
                INTO VAR_TEAM_ID
                FROM
                    DUAL;

                INSERT INTO TEAM (
                    TEAM_ID,
                    TEAM_NAME,
                    CARN_DATE,
                    EVENT_ID,
                    ENTRY_NO
                ) VALUES ( VAR_TEAM_ID,
                           P_TEAM_NAME,
                           VAR_CARN_DATE,
                           VAR_EVENT_ID,
                           VAR_ENTRY_NO );

        END;

        UPDATE ENTRY
        SET
            TEAM_ID = VAR_TEAM_ID
        WHERE
                EVENT_ID = VAR_EVENT_ID
            AND ENTRY_NO = VAR_ENTRY_NO;

    END IF;

    IF P_CHAR_NAME IS NOT NULL THEN
        BEGIN
            SELECT
                CHAR_ID
            INTO VAR_CHAR_ID
            FROM
                CHARITY
            WHERE
                UPPER(CHAR_NAME) = UPPER(P_CHAR_NAME);

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                P_OUTPUT := 'Charity not found: ' || P_CHAR_NAME;
                RETURN;
        END;

        UPDATE ENTRY
        SET
            CHAR_ID = VAR_CHAR_ID
        WHERE
                EVENT_ID = VAR_EVENT_ID
            AND ENTRY_NO = VAR_ENTRY_NO;

        INSERT INTO ENTRY_CHARITY (
            EVENT_ID,
            ENTRY_NO,
            CHAR_ID,
            SUPPORT_PERCENTAGE
        ) VALUES ( VAR_EVENT_ID,
                   VAR_ENTRY_NO,
                   VAR_CHAR_ID,
                   100 );

    END IF;

    P_OUTPUT := 'Registration successful. Entry number is ' || VAR_ENTRY_NO;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        P_OUTPUT := 'Carnival or event not found.';
    WHEN OTHERS THEN
        P_OUTPUT := 'Unexpected error: ' || SQLERRM;
END;
/


-- Write Test Harness for (c)
-- BEFORE: Check existing entries for competitor 1
SELECT
    *
FROM
    ENTRY
WHERE
    COMP_NO = 1;

-- TEST 1: Invalid competitor (e.g, doesn't exist)
DECLARE
    OUTPUT VARCHAR2(200);
BEGIN
    PRC_ENTRY_REGISTRATION(9999, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Amnesty International',
                           OUTPUT);
    DBMS_OUTPUT.PUT_LINE(OUTPUT);
END;
/

-- AFTER
SELECT
    *
FROM
    ENTRY
WHERE
    COMP_NO = 9999;

-- TEST 2: Valid competitor, new team creation
DECLARE
    OUTPUT VARCHAR2(200);
BEGIN
    PRC_ENTRY_REGISTRATION(1, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Amnesty International',
                           OUTPUT);
    DBMS_OUTPUT.PUT_LINE(OUTPUT);
END;
/

SELECT
    *
FROM
    ENTRY
WHERE
    COMP_NO = 1;

SELECT
    *
FROM
    TEAM
WHERE
    UPPER(TEAM_NAME) = UPPER('Super Runners');

-- TEST 3: Same team, second competitor joins as a member
DECLARE
    OUTPUT VARCHAR2(200);
BEGIN
    PRC_ENTRY_REGISTRATION(3, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Amnesty International',
                           OUTPUT);
    DBMS_OUTPUT.PUT_LINE(OUTPUT);
END;
/

SELECT
    *
FROM
    ENTRY
WHERE
    COMP_NO = 3;

SELECT
    *
FROM
    TEAM
WHERE
    UPPER(TEAM_NAME) = UPPER('Super Runners');

-- TEST 4: Competitor tries to register with a different charity
DECLARE
    OUTPUT VARCHAR2(200);
BEGIN
    PRC_ENTRY_REGISTRATION(1, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Beyond Blue',
                           OUTPUT);
    DBMS_OUTPUT.PUT_LINE(OUTPUT);
END;
/

SELECT
    *
FROM
    ENTRY
WHERE
    COMP_NO = 1;

-- TEST 5: Duplicate entry for same event (should not insert again)
DECLARE
    OUTPUT VARCHAR2(200);
BEGIN
    PRC_ENTRY_REGISTRATION(1, 'RM WINTER SERIES CAULFIELD 2025', '5 km Run', 'Super Runners', 'Amnesty International',
                           OUTPUT);
    DBMS_OUTPUT.PUT_LINE(OUTPUT);
END;
/

SELECT
    *
FROM
    ENTRY
WHERE
    COMP_NO = 1;

ROLLBACK;