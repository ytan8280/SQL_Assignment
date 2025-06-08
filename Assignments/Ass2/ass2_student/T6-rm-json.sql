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
FROM team t

JOIN entry leader_entry ON t.event_id = leader_entry.event_id AND t.entry_no = leader_entry.entry_no
JOIN competitor comp_lead ON leader_entry.comp_no = comp_lead.comp_no

JOIN event ev ON leader_entry.event_id = ev.event_id
JOIN carnival c ON ev.carn_date = c.carn_date

JOIN entry e ON e.team_id = t.team_id
JOIN competitor comp ON e.comp_no = comp.comp_no
JOIN event ev2 ON e.event_id = ev2.event_id
JOIN eventtype et ON ev2.eventtype_code = et.eventtype_code

GROUP BY
    t.team_id,
    c.carn_name,
    c.carn_date,
    t.team_name,
    comp_lead.comp_fname,
    comp_lead.comp_lname,
    comp_lead.comp_phone,
    comp_lead.comp_email
ORDER BY t.team_id;





