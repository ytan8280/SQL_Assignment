--****PLEASE ENTER YOUR DETAILS BELOW****
--T3-rm-dm.sql

--Student ID: 33524378
--Student Name: Tan Yan Yi

/* Comments for your marker:




*/

--(a)
drop sequence competitor_seq;
drop sequence team_seq;

create sequence competitor_seq start with 100 increment by 5;
create sequence team_seq start with 100 increment by 5;

--(b)
insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( competitor_seq.nextval,
           'Keith',
           'Rose',
           'M',
           to_date('11/FEB/2003','DD/MON/YYYY'),
           'keithrose0281@student.monash.edu',
           'Y',
           '0422141112' );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( (
    select e.event_id
      from carnival c
      join event e
    on c.carn_date = e.carn_date
      join eventtype et
    on et.eventtype_code = e.eventtype_code
     where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
       and upper(eventtype_desc) = upper('10 Km run')
),
           (
               select nvl(
                   max(entry_no),
                   0
               ) + 1
                 from entry e
                 join event ev
               on e.event_id = ev.event_id
                 join carnival c
               on ev.carn_date = c.carn_date
                 join eventtype et
               on et.eventtype_code = ev.eventtype_code
                where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
                  and upper(eventtype_desc) = upper('10 Km run')
           ),
           null,
           null,
           null,
           competitor_seq.currval,
           null,
           (
               select char_id
                 from charity
                where upper(char_name) = upper('Salvation Army')
           ) );

insert into competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) values ( competitor_seq.nextval,
           'Jackson',
           'Bull',
           'M',
           to_date('29/DEC/2002','DD/MON/YYYY'),
           'jacksonbull2671@student.monash.edu',
           'Y',
           '0422412524' );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) values ( (
    select e.event_id
      from carnival c
      join event e
    on c.carn_date = e.carn_date
      join eventtype et
    on et.eventtype_code = e.eventtype_code
     where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
       and upper(eventtype_desc) = upper('10 Km run')
),
           (
               select nvl(
                   max(entry_no),
                   0
               ) + 1
                 from entry e
                 join event ev
               on e.event_id = ev.event_id
                 join carnival c
               on ev.carn_date = c.carn_date
                 join eventtype et
               on et.eventtype_code = ev.eventtype_code
                where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
                  and upper(eventtype_desc) = upper('10 Km run')
           ),
           null,
           null,
           null,
           competitor_seq.currval,
           null,
           (
               select char_id
                 from charity
                where upper(char_name) = upper('RSPCA')
           ) );

insert into team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) values ( team_seq.nextval,
           'Super Runners',
           (
               select c.carn_date
                 from carnival c
                 join event e
               on c.carn_date = e.carn_date
                 join eventtype et
               on et.eventtype_code = e.eventtype_code
                where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
                  and upper(eventtype_desc) = upper('10 Km run')
           ),
           (
               select e.event_id
                 from carnival c
                 join event e
               on c.carn_date = e.carn_date
                 join eventtype et
               on et.eventtype_code = e.eventtype_code
                where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
                  and upper(eventtype_desc) = upper('10 Km run')
           ),
           (
               select e.entry_no
                 from entry e
                 join competitor c
               on e.comp_no = c.comp_no
                where upper(comp_fname) = upper('Keith')
                  and upper(comp_lname) = upper('Rose')
                  and comp_phone = '0422141112'
           ) );

update entry
   set
    team_id = team_seq.currval
 where event_id = (
        select e.event_id
          from carnival c
          join event e
        on c.carn_date = e.carn_date
          join eventtype et
        on et.eventtype_code = e.eventtype_code
         where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
           and upper(eventtype_desc) = upper('10 Km run')
    )
   and entry_no = (
    select e.entry_no
      from entry e
      join competitor c
    on e.comp_no = c.comp_no
     where upper(comp_fname) = upper('Keith')
       and upper(comp_lname) = upper('Rose')
       and comp_phone = '0422141112'
);

update entry
   set
    team_id = team_seq.currval
 where event_id = (
        select e.event_id
          from carnival c
          join event e
        on c.carn_date = e.carn_date
          join eventtype et
        on et.eventtype_code = e.eventtype_code
         where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
           and upper(eventtype_desc) = upper('10 Km run')
    )
   and entry_no = (
    select e.entry_no
      from entry e
      join competitor c
    on e.comp_no = c.comp_no
     where upper(comp_fname) = upper('Jackson')
       and upper(comp_lname) = upper('Bull')
       and comp_phone = '0422412524'
);

commit;

--(c)
update entry
   set event_id = (
    select e.event_id
      from carnival c
      join event e
    on c.carn_date = e.carn_date
      join eventtype et
    on et.eventtype_code = e.eventtype_code
     where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
       and upper(eventtype_desc) = upper('5 Km run')
),
       char_id = (
           select char_id
             from charity
            where upper(char_name) = upper('Beyond Blue')
       )
 where event_id = (
        select e.event_id
          from carnival c
          join event e
        on c.carn_date = e.carn_date
          join eventtype et
        on et.eventtype_code = e.eventtype_code
         where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
           and upper(eventtype_desc) = upper('10 Km run')
    )
   and entry_no = (
    select e.entry_no
      from entry e
      join competitor c
    on e.comp_no = c.comp_no
     where upper(comp_fname) = upper('Jackson')
       and upper(comp_lname) = upper('Bull')
       and comp_phone = '0422412524'
);

commit;

--(d)
update entry
   set
    team_id = null
 where team_id = (
    select team_id
      from team
     where upper(team_name) = upper('Super Runners')
);

delete from team
 where upper(team_name) = upper('Super Runners');

delete from entry
 where event_id = (
        select e.event_id
          from carnival c
          join event e
        on c.carn_date = e.carn_date
          join eventtype et
        on et.eventtype_code = e.eventtype_code
         where upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
           and upper(eventtype_desc) = upper('10 Km run')
    )
   and entry_no = (
    select e.entry_no
      from entry e
      join competitor c
    on e.comp_no = c.comp_no
     where upper(comp_fname) = upper('Keith')
       and upper(comp_lname) = upper('Rose')
       and comp_phone = '0422141112'
);

commit;