set echo on
set SERVEROUTPUT on

CREATE OR REPLACE FUNCTION calc_costpermin(f_drone_id IN NUMBER)
 RETURN NUMBER
 IS v_costpermin NUMBER(6,2);
 BEGIN
 SELECT drone_cost_hr/60
 INTO v_costpermin
 FROM drone
 WHERE drone_id = f_drone_id;
 RETURN(v_costpermin);
 END;
/

--excecute the function
SELECT drone_id,
 drone_cost_hr,
 lpad(to_char(calc_costpermin(drone_id), '90.99'),12) as cost_per_min
 FROM drone
 ORDER BY drone_id;

CREATE OR REPLACE FUNCTION calc_costperhour(
    f_rent_no IN NUMBER,
    f_hours_flown IN NUMBER)
    RETURN NUMBER
    IS v_costperhour NUMBER(6,2);
    BEGIN
    SELECT f_hours_flown * drone_cost_hr
    INTO v_costperhour
    FROM rental natural join drone 
    where rent_no = f_rent_no;
    RETURN(v_costperhour);
    END;
    /

select rent_no, drone_cost_hr, to_char(CALC_COSTPERHOUR(rent_no, 2), '9990.99')AS rent_cost
FROM RENTAL
NATURAL join drone
where rent_in_dt IS NOT NULL
ORDER BY rent_no;


CREATE OR REPLACE TRIGGER display_high_flighttime AFTER
 UPDATE OF drone_flight_time ON drone
 FOR EACH ROW
 WHEN ( new.drone_flight_time > 1000 )
BEGIN
 dbms_output.put_line('Drone: ' || :new.drone_id
 || ' old flight time: ' || :old.drone_flight_time
 || ' and new flight time: ' || :new.drone_flight_time);
END;

CREATE OR REPLACE TRIGGER MAINTAIN_DRONE_RENT_COUNT
AFTER INSERT OR DELETE ON RENTAL
For EACH ROW
BEGIN
IF inserting then 
    UPDATE drone
    SET drone_rent_count = drone_rent_count + 1
    where drone_id = :new.drone_id;

    dbms_output.PUT_LINE('New rental has been added for drone ' || :new.drone_id);
    END IF;

    IF deleting then
        UPDATE drone
        SET drone_rent_count = drone_rent_count - 1
        where drone_id = :old.drone_id;
        dbms_output.PUT_LINE('A rental has been deleted for drone ' || :old.drone_id);
    END IF;
END;
/

