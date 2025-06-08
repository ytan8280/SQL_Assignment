/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T6-rm-json.sql

--Student ID: 33524378
--Student Name: Tan Yan Yi


/* Comments for your marker:




*/


-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SELECT
    JSON_OBJECT (
        '_id' VALUE t.team_id,
        'carn_name' VALUE c.carn_name,
        'carn_date' VALUE to_char(c.carn_date, 'dd-Mon-yyyy'),
        'team_name' VALUE t.team_name,
        'team_leader' VALUE JSON_OBJECT(
            'name' VALUE CASE
                WHEN comp_lead.comp_fname IS NULL AND comp_lead.comp_lname IS NULL THEN '-'
                WHEN comp_lead.comp_fname IS NULL THEN comp_lead.comp_lname
                WHEN comp_lead.comp_lname IS NULL THEN comp_lead.comp_fname
                ELSE comp_lead.comp_fname || ' ' || comp_lead.comp_lname
            END,
            'phone' VALUE comp_lead.comp_phone,
            'email' VALUE comp_lead.comp_email
        ),
        'team_no_of_members' VALUE COUNT(DISTINCT comp.comp_no),
        'team_members' VALUE JSON_ARRAYAGG(
            JSON_OBJECT(
                'competitor_name' VALUE CASE
                WHEN comp.comp_fname IS NULL AND comp.comp_lname IS NULL THEN '-'
                WHEN comp.comp_fname IS NULL THEN comp.comp_lname
                WHEN comp.comp_lname IS NULL THEN comp.comp_fname
                ELSE comp.comp_fname || ' ' || comp.comp_lname
            END,
                'competitor_phone' VALUE comp.comp_phone,
                'event_type' VALUE et.eventtype_desc,
                'entry_no' VALUE e.entry_no,
                'starttime' VALUE NVL(to_char(e.entry_starttime, 'HH24:MI:SS'), '-'),
                'finishtime' VALUE NVL(to_char(e.entry_finishtime, 'HH24:MI:SS'), '-'),
                'elapsedtime' VALUE NVL(to_char(calc_elapsed_time(e.entry_starttime, e.entry_finishtime), 'HH24:MI:SS'), '-')
            )
        )
    FORMAT JSON )
    || ','




