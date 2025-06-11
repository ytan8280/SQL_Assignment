--****PLEASE ENTER YOUR DETAILS BELOW****
--T4-rm-mods.sql

--Student ID: 33524378
--Student Name: Tan Yan Yi

/* Comments for your marker:




*/

--(a)
alter table competitor add (
    comp_completed_event number(3) default 0 not null
);

comment on column competitor.comp_completed_event is
    'The number of events completed by the competitor';

update competitor c
   set
    comp_completed_event = (
        select count(event_id)
          from entry e
         where e.comp_no = c.comp_no
           and e.entry_finishtime is not null
    );

DESC competitor;

select *
  from competitor
 order by comp_no;

commit;

--(b)
drop table entry_charity cascade constraints purge;

create table entry_charity (
    event_id           number(6) not null,
    entry_no           number(5) not null,
    char_id            number(3) not null,
    support_percentage number(3) not null
);

comment on column entry_charity.event_id is
    'Event id (surrogate primary key)';

comment on column entry_charity.entry_no is
    'Entry number (unique only within an event)';

comment on column entry_charity.char_id is
    'Charity unique identifier';

comment on column entry_charity.support_percentage is
    'Percentage of the total funds raised to the charity (0 to 100) ';

alter table entry_charity
    add constraint entry_charity_pk primary key ( event_id,
                                                  entry_no,
                                                  char_id );

alter table entry_charity
    add constraint chk_supportpercentage check ( support_percentage between 0 and 100
    );

alter table entry_charity
    add constraint entry_charity_entry_fk
        foreign key ( event_id,
                      entry_no )
            references entry ( event_id,
                               entry_no );

alter table entry_charity
    add constraint charity_charity_entry foreign key ( char_id )
        references charity ( char_id );

alter table entry drop column char_id;

DESC entry_charity;

commit;