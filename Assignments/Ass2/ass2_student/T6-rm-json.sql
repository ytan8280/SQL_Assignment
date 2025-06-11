/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T6-rm-json.sql

--Student ID: 33524378
--Student Name: Tan Yan Yi


/* Comments for your marker:




*/


-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
select
    json_object(
        '_id' value t.team_id,
                'carn_name' value c.carn_name,
                'carn_date' value to_char(
            c.carn_date,
            'dd-Mon-yyyy'
        ),
                'team_name' value t.team_name,
                'team_leader' value
            json_object(
                'name' value
                    case
                        when comp_lead.comp_fname is null
                           and comp_lead.comp_lname is null then
                            '-'
                        when comp_lead.comp_fname is null then
                            comp_lead.comp_lname
                        when comp_lead.comp_lname is null then
                            comp_lead.comp_fname
                        else
                            comp_lead.comp_fname
                            || ' '
                            || comp_lead.comp_lname
                    end,
                        'phone' value comp_lead.comp_phone,
                        'email' value comp_lead.comp_email
            ),
                'team_no_of_members' value count(distinct comp.comp_no),
                'team_members' value json_arrayagg(
            json_object(
                'competitor_name' value
                    case
                        when comp.comp_fname is null
                           and comp.comp_lname is null then
                            '-'
                        when comp.comp_fname is null then
                            comp.comp_lname
                        when comp.comp_lname is null then
                            comp.comp_fname
                        else
                            comp.comp_fname
                            || ' '
                            || comp.comp_lname
                    end,
                        'competitor_phone' value comp.comp_phone,
                        'event_type' value et.eventtype_desc,
                        'entry_no' value e.entry_no,
                        'starttime' value nvl(
                    to_char(
                        e.entry_starttime,
                        'HH24:MI:SS'
                    ),
                    '-'
                ),
                        'finishtime' value nvl(
                    to_char(
                        e.entry_finishtime,
                        'HH24:MI:SS'
                    ),
                    '-'
                ),
                        'elapsedtime' value nvl(
                    to_char(
                        calc_elapsed_time(
                            e.entry_starttime,
                            e.entry_finishtime
                        ),
                        'HH24:MI:SS'
                    ),
                    '-'
                )
            )
        )
    format json)
    || ','
  from team t
  join entry leader_entry
on t.event_id = leader_entry.event_id
   and t.entry_no = leader_entry.entry_no
  join competitor comp_lead
on leader_entry.comp_no = comp_lead.comp_no
  join event ev
on leader_entry.event_id = ev.event_id
  join carnival c
on ev.carn_date = c.carn_date
  join entry e
on e.team_id = t.team_id
  join competitor comp
on e.comp_no = comp.comp_no
  join event ev2
on e.event_id = ev2.event_id
  join eventtype et
on ev2.eventtype_code = et.eventtype_code
 group by t.team_id,
          c.carn_name,
          c.carn_date,
          t.team_name,
          comp_lead.comp_fname,
          comp_lead.comp_lname,
          comp_lead.comp_phone,
          comp_lead.comp_email
 order by t.team_id;