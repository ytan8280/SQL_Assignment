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
create or replace function calc_elapsed_time (
    f_entry_starttime  in date,
    f_entry_finishtime in date
) return date is
    f_entry_elapsedtime date;
begin
    f_entry_elapsedtime := to_date ( '11-AUG-2007','DD-MON-YYYY' ) + ( f_entry_finishtime - f_entry_starttime
    );
    return f_entry_elapsedtime;
end;
/


-- Write Test Harness for (a)
--Insert sample entries
insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id
) values ( 3,
           6,
           to_date('09:00:00','HH24:MI:SS'),
           to_date('09:30:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           6,
           null );

insert into entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id
) values ( 12,
           7,
           to_date('08:45:00','HH24:MI:SS'),
           to_date('09:15:00','HH24:MI:SS'),
           to_date('00:30:00','HH24:MI:SS'),
           7,
           null);

select entry_no,
       lpad(to_char(
           entry_starttime,
           'HH24:MI:SS'
       ), 10, ' ') as start_time,
       lpad(to_char(
           entry_finishtime,
           'HH24:MI:SS'
       ), 11, ' ') as finish_time,
       lpad(to_char(
           calc_elapsed_time(
               entry_starttime,
               entry_finishtime
           ),
           'HH24:MI:SS'
       ), 12, ' ') as elapsed_time
  from entry
 where entry_starttime is not null
 order by entry_no;

rollback;

--(b)
-- Write your create trigger statement,
-- finish it with a slash(/) followed by a blank line
create or replace trigger maintain_entry before
    insert or update on entry
    for each row
begin
    if :new.entry_finishtime is not null then
        if :new.entry_starttime is null then
            raise_application_error(
                -20001,
                'Start time cannot be null'
            );
        elsif :new.entry_starttime = :new.entry_finishtime then
            raise_application_error(
                -20002,
                'Start time and finish time cannot be the same'
            );
        elsif :new.entry_finishtime < :new.entry_starttime then
            raise_application_error(
                -20003,
                'Finish time cannot be before start time'
            );
        else
            :new.entry_elapsedtime := calc_elapsed_time(
                :new.entry_starttime,
                :new.entry_finishtime
            );

            if :new.entry_finishtime is not null then
                update competitor
                    set
                    comp_completed_event = comp_completed_event + 1
                    where comp_no = :new.comp_no;

            end if;

            dbms_output.put_line('Elapsed time updated to '
                                 || to_char(
                :new.entry_elapsedtime,
                'HH24:MI:SS'
            ));
        end if;

    else
        :new.entry_elapsedtime := null;
    end if;
end;
/


-- Write Test Harness for (b)

-- Before insert: SHow existing entries for competitor 1
select entry_no,
       event_id,
       comp_no,
       lpad(to_char(
           entry_starttime,
           'HH24:MI:SS'
       ), 10, ' ') as start_time,
       lpad(to_char(
           entry_finishtime,
           'HH24:MI:SS'
       ), 11, ' ') as finish_time,
       lpad(to_char(
           entry_elapsedtime,
           'HH24:MI:SS'
       ), 13, ' ') as elapsed_time
  from entry
 where comp_no = 1;

select comp_no,
       comp_completed_event
  from competitor
 where comp_no = 1;

begin
    insert into entry (
        entry_no,
        event_id,
        comp_no,
        entry_starttime,
        entry_finishtime
    ) values ( 999,
               1,
               1,
               to_date('09:30:00','HH24:MI:SS'),
               to_date('10:00:00','HH24:MI:SS') );

    dbms_output.put_line('Inserted entry with elapsed time calculated');
end;
/

-- After insert: Check if trigger worked (elapsed time)
select entry_no,
       event_id,
       comp_no,
       lpad(to_char(
           entry_starttime,
           'HH24:MI:SS'
       ), 10, ' ') as start_time,
       lpad(to_char(
           entry_finishtime,
           'HH24:MI:SS'
       ), 11, ' ') as finish_time,
       lpad(to_char(
           entry_elapsedtime,
           'HH24:MI:SS'
       ), 13, ' ') as elapsed_time
  from entry
 where entry_no = 999;

select comp_no,
       comp_completed_event
  from competitor
 where comp_no = 1;

-- Test trigger: update finish time – success
begin
    update entry
       set
        entry_finishtime = to_date('10:15:00','HH24:MI:SS')
     where entry_no = 999;

end;
/

-- After value: confirm new elapsed time and increment
select entry_no,
       lpad(to_char(
           entry_elapsedtime,
           'HH24:MI:SS'
       ), 13, ' ') as elapsed_time
  from entry
 where entry_no = 999;

select comp_no,
       comp_completed_event
  from competitor
 where comp_no = 1;

-- Test trigger: insert with start = finish – error
begin
    insert into entry (
        entry_no,
        event_id,
        comp_no,
        entry_starttime,
        entry_finishtime
    ) values ( 2001,
               1,
               1,
               to_date('09:30:00','HH24:MI:SS'),
               to_date('09:30:00','HH24:MI:SS') );

end;
/

-- Test trigger: insert with finish before start – error
begin
    insert into entry (
        entry_no,
        event_id,
        comp_no,
        entry_starttime,
        entry_finishtime
    ) values ( 2002,
               1,
               1,
               to_date('09:30:00','HH24:MI:SS'),
               to_date('09:00:00','HH24:MI:SS') );

end;
/

-- Test trigger: insert with only start time – success, elapsed_time is null
begin
    insert into entry (
        entry_no,
        event_id,
        comp_no,
        entry_starttime
    ) values ( 2003,
               1,
               1,
               to_date('09:30:00','HH24:MI:SS') );

end;
/

-- Test trigger: insert with no times – success, elapsed_time is null
begin
    insert into entry (
        entry_no,
        event_id,
        comp_no
    ) values ( 2004,
               1,
               1 );

end;
/

-- After value: check entries
select entry_no,
       lpad(to_char(
           entry_starttime,
           'HH24:MI:SS'
       ), 10, ' ') as start_time,
       lpad(to_char(
           entry_finishtime,
           'HH24:MI:SS'
       ), 11, ' ') as finish_time,
       lpad(to_char(
           entry_elapsedtime,
           'HH24:MI:SS'
       ), 13, ' ') as elapsed_time
  from entry
 where entry_no in ( 2003,
                     2004 )
 order by entry_no;

-- After value: final check on competitor's completed events
select comp_no,
       comp_completed_event
  from competitor
 where comp_no = 1;

rollback;

--(c)
-- Write your create procedure statement,
-- finish it with a slash(/) followed by a blank line

create or replace procedure prc_entry_registration (
    p_comp_no        in number,
    p_carn_name      in varchar2,
    p_eventtype_desc in varchar2,
    p_team_name      in varchar2,
    p_char_name      in varchar2,
    p_output         out varchar2
) is

    var_carn_date  date;
    var_event_id   number;
    var_team_id    number := null;
    var_char_id    number := null;
    var_entry_no   number;
    var_exists     number;
    var_comp_count number;
begin
    select count(*)
      into var_comp_count
      from competitor
     where comp_no = p_comp_no;

    if var_comp_count = 0 then
        p_output := 'Invalid competitor: Competitor number '
                    || p_comp_no
                    || ' not found.';
        return;
    end if;

    select carn_date
      into var_carn_date
      from carnival
     where upper(carn_name) = upper(p_carn_name);

    select e.event_id
      into var_event_id
      from event e
      join eventtype ev
    on e.eventtype_code = ev.eventtype_code
     where upper(eventtype_desc) = upper(p_eventtype_desc)
       and carn_date = var_carn_date;

    select count(*)
      into var_exists
      from entry
     where comp_no = p_comp_no
       and event_id = var_event_id;

    if var_exists > 0 then
        p_output := 'Competitor already registered for this event.';
        return;
    end if;
    select nvl(
        max(entry_no),
        0
    ) + 1
      into var_entry_no
      from entry
     where event_id = var_event_id;

    insert into entry (
        event_id,
        entry_no,
        comp_no,
        team_id
    ) values ( var_event_id,
               var_entry_no,
               p_comp_no,
               null );

    if p_team_name is not null then
        begin
            select team_id
              into var_team_id
              from team
             where upper(team_name) = upper(p_team_name)
               and carn_date = var_carn_date;

        exception
            when no_data_found then
                select team_seq.nextval
                  into var_team_id
                  from dual;

                insert into team (
                    team_id,
                    team_name,
                    carn_date,
                    event_id,
                    entry_no
                ) values ( var_team_id,
                           p_team_name,
                           var_carn_date,
                           var_event_id,
                           var_entry_no );

        end;

        update entry
           set
            team_id = var_team_id
         where event_id = var_event_id
           and entry_no = var_entry_no;

    end if;

    if p_char_name is not null then
        begin
            select char_id
              into var_char_id
              from charity
             where upper(char_name) = upper(p_char_name);

        exception
            when no_data_found then
                p_output := 'Charity not found: ' || p_char_name;
                return;
        end;


        insert into entry_charity (
            event_id,
            entry_no,
            char_id,
            support_percentage
        ) values ( var_event_id,
                   var_entry_no,
                   var_char_id,
                   100 );

    end if;

    p_output := 'Registration successful. Entry number is ' || var_entry_no;
exception
    when no_data_found then
        p_output := 'Carnival or event not found.';
    when others then
        p_output := 'Unexpected error: ' || sqlerrm;
end;
/


-- Write Test Harness for (c)
-- BEFORE: Check existing entries for competitor 1
select *
  from entry
 where comp_no = 1;

-- TEST 1: Invalid competitor (e.g, doesn't exist)
declare
    output varchar2(200);
begin
    prc_entry_registration(
        9999,
        'RM WINTER SERIES CAULFIELD 2025',
        '5 km Run',
        'Super Runners',
        'Amnesty International',
        output
    );
    dbms_output.put_line(output);
end;
/

-- AFTER
select *
  from entry
 where comp_no = 9999;

-- TEST 2: Valid competitor, new team creation
declare
    output varchar2(200);
begin
    prc_entry_registration(
        1,
        'RM WINTER SERIES CAULFIELD 2025',
        '5 km Run',
        'Super Runners',
        'Amnesty International',
        output
    );
    dbms_output.put_line(output);
end;
/

select *
  from entry
 where comp_no = 1;

select *
  from team
 where upper(team_name) = upper('Super Runners');

-- TEST 3: Same team, second competitor joins as a member
declare
    output varchar2(200);
begin
    prc_entry_registration(
        3,
        'RM WINTER SERIES CAULFIELD 2025',
        '5 km Run',
        'Super Runners',
        'Amnesty International',
        output
    );
    dbms_output.put_line(output);
end;
/

select *
  from entry
 where comp_no = 3;

select *
  from team
 where upper(team_name) = upper('Super Runners');

-- TEST 4: Competitor tries to register with a different charity
declare
    output varchar2(200);
begin
    prc_entry_registration(
        1,
        'RM WINTER SERIES CAULFIELD 2025',
        '5 km Run',
        'Super Runners',
        'Beyond Blue',
        output
    );
    dbms_output.put_line(output);
end;
/

select *
  from entry
 where comp_no = 1;

-- TEST 5: Duplicate entry for same event (should not insert again)
declare
    output varchar2(200);
begin
    prc_entry_registration(
        1,
        'RM WINTER SERIES CAULFIELD 2025',
        '5 km Run',
        'Super Runners',
        'Amnesty International',
        output
    );
    dbms_output.put_line(output);
end;
/

select *
  from entry
 where comp_no = 1;

rollback;