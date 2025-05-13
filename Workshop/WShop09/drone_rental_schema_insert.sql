/*
FIT3171 Databases Workshop09
drone_rental_schema_insert.sql

Databases Units
Author: FIT Database Teaching Team
License: Copyright Monash University, unless otherwise stated. All Rights Reserved.
COPYRIGHT WARNING
Warning
This material is protected by copyright. For use within Monash University only. NOT FOR RESALE.
Do not remove this notice.
*/

DROP TABLE drone CASCADE CONSTRAINTS;

DROP TABLE drone_service CASCADE CONSTRAINTS;

DROP TABLE drone_type CASCADE CONSTRAINTS;

DROP TABLE employee CASCADE CONSTRAINTS;

DROP TABLE rental CASCADE CONSTRAINTS;

CREATE TABLE drone (
    drone_id          NUMBER(5) NOT NULL,
    drone_pur_date    DATE NOT NULL,
    drone_pur_price   NUMBER(7,2) NOT NULL,
    drone_flight_time NUMBER(6,1) NOT NULL,
    drone_cost_hr     NUMBER(6,2) NOT NULL,
    drone_rent_count  NUMBER(3),
    dt_code           CHAR(4) NOT NULL
);

COMMENT ON COLUMN drone.drone_id IS
    'drone id (unique for each drone)';

COMMENT ON COLUMN drone.drone_pur_date IS
    'drone purchase date';

COMMENT ON COLUMN drone.drone_pur_price IS
    'drone purchase price';

COMMENT ON COLUMN drone.drone_flight_time IS
    'drone flight time completed since purchase - initially 0';

COMMENT ON COLUMN drone.drone_cost_hr IS
    'drone rate per hour';

COMMENT ON COLUMN drone.drone_rent_count IS
    'Number of rentals for this drone';

COMMENT ON COLUMN drone.dt_code IS
    'drone type code (identifier)';

ALTER TABLE drone ADD CONSTRAINT drone_pk PRIMARY KEY ( drone_id );

CREATE TABLE drone_service (
    drone_id         NUMBER(5) NOT NULL,
    ds_date_serviced DATE NOT NULL,
    emp_no           NUMBER(3) NOT NULL
);

COMMENT ON COLUMN drone_service.drone_id IS
    'drone id (unique for each drone)';

COMMENT ON COLUMN drone_service.ds_date_serviced IS
    'Date drone was servioced';

COMMENT ON COLUMN drone_service.emp_no IS
    'Identifier for employee';

ALTER TABLE drone_service ADD CONSTRAINT drone_service_pk PRIMARY KEY ( ds_date_serviced,
                                                                        drone_id );

CREATE TABLE drone_type (
    dt_code     CHAR(4) NOT NULL,
    dt_model    VARCHAR2(50) NOT NULL,
    dt_carry_kg NUMBER(3) NOT NULL
);

COMMENT ON COLUMN drone_type.dt_code IS
    'drone type code (identifier)';

COMMENT ON COLUMN drone_type.dt_model IS
    'drone type model';

COMMENT ON COLUMN drone_type.dt_carry_kg IS
    'drone type carrying capacity in kg';

ALTER TABLE drone_type ADD CONSTRAINT drone_type_pk PRIMARY KEY ( dt_code );

CREATE TABLE employee (
    emp_no    NUMBER(3) NOT NULL,
    emp_fname VARCHAR2(25),
    emp_lname VARCHAR2(25),
    emp_type  VARCHAR2(1) NOT NULL
);

ALTER TABLE employee
    ADD CONSTRAINT chk_emp_type CHECK ( emp_type IN ( 'C','F' ) );

COMMENT ON COLUMN employee.emp_no IS
    'Identifier for employee';

COMMENT ON COLUMN employee.emp_fname IS
    'Customers first name';

COMMENT ON COLUMN employee.emp_lname IS
    'Customers last name';

COMMENT ON COLUMN employee.emp_type IS
    'Type of employee (Fixed or Contract)';

ALTER TABLE employee ADD CONSTRAINT employee_pk PRIMARY KEY ( emp_no );

CREATE TABLE rental (
    rent_no               NUMBER(8) NOT NULL,
    rent_bond             NUMBER(6,2) NOT NULL,
    rent_out_dt           DATE NOT NULL,
    rent_due_date         DATE NOT NULL,
    rent_in_dt            DATE,
    rent_returned_damaged CHAR(1),
    drone_id              NUMBER(5) NOT NULL,
    emp_no_out            NUMBER(3) NOT NULL,
    emp_no_in             NUMBER(3)
);

ALTER TABLE rental
    ADD CONSTRAINT chk_rent_return_damaged CHECK ( rent_returned_damaged IN ( 'N','Y' ) );

COMMENT ON COLUMN rental.rent_no IS
    'rental number';

COMMENT ON COLUMN rental.rent_bond IS
    'rental bond';

COMMENT ON COLUMN rental.rent_out_dt IS
    'date/time that the drone leaves';

COMMENT ON COLUMN rental.rent_due_date IS
    'rental due date';

COMMENT ON COLUMN rental.rent_in_dt IS
    'drone return date/time';

COMMENT ON COLUMN rental.rent_returned_damaged IS
    'Was drone damaged on return (Y/N)';

COMMENT ON COLUMN rental.drone_id IS
    'drone id (unique for each drone)';

COMMENT ON COLUMN rental.emp_no_out IS
    'Identifier for employee';

COMMENT ON COLUMN rental.emp_no_in IS
    'Identifier for employee';

ALTER TABLE rental ADD CONSTRAINT rental_pk PRIMARY KEY ( rent_no );

ALTER TABLE drone_service
    ADD CONSTRAINT drone_drone_service_fk FOREIGN KEY ( drone_id )
        REFERENCES drone ( drone_id );

ALTER TABLE rental
    ADD CONSTRAINT drone_rental_fk FOREIGN KEY ( drone_id )
        REFERENCES drone ( drone_id );

ALTER TABLE drone
    ADD CONSTRAINT dronetype_drone_fk FOREIGN KEY ( dt_code )
        REFERENCES drone_type ( dt_code );

ALTER TABLE drone_service
    ADD CONSTRAINT employee_drone_service_fk FOREIGN KEY ( emp_no )
        REFERENCES employee ( emp_no );

ALTER TABLE rental
    ADD CONSTRAINT employee_rental_in_fk FOREIGN KEY ( emp_no_in )
        REFERENCES employee ( emp_no );

ALTER TABLE rental
    ADD CONSTRAINT employee_rental_out_fk FOREIGN KEY ( emp_no_out )
        REFERENCES employee ( emp_no );

INSERT INTO drone_type VALUES ( 'DIN2',
                                'DJI Inspire 2',
                                5 );

INSERT INTO drone (
    drone_id,
    drone_pur_date,
    drone_pur_price,
    drone_flight_time,
    drone_cost_hr,
    drone_rent_count,
    dt_code
) VALUES ( 100,
           TO_DATE('13/JAN/2025','DD/MON/YYYY'),
           1494,
           0,
           15,
           0 ,
           'DIN2');

INSERT INTO drone (
    drone_id,
    drone_pur_date,
    drone_pur_price,
    drone_flight_time,
    drone_cost_hr,
    drone_rent_count,
    dt_code
) VALUES ( 101,
           TO_DATE('13/JAN/2025','DD/MON/YYYY'),
           1494,
           0,
           20,
           0,
           'DIN2' );

INSERT INTO employee (
    emp_no,
    emp_fname,
    emp_lname,
    emp_type
) VALUES ( 1,
           'Malika',
           'Casey',
           'F' );
INSERT INTO employee (
    emp_no,
    emp_fname,
    emp_lname,
    emp_type
) VALUES ( 3,
           'Jozef',
           'Snow',
           'F' );
INSERT INTO employee (
    emp_no,
    emp_fname,
    emp_lname,
    emp_type
) VALUES ( 5,
           'Efa',
           'Mann',
           'C' );
INSERT INTO employee (
    emp_no,
    emp_fname,
    emp_lname,
    emp_type
) VALUES ( 8,
           'Kajus',
           'Tran',
           'C' );

INSERT INTO drone_service (
    drone_id,
    ds_date_serviced,
    emp_no
) VALUES ( 100,
           TO_DATE('21/FEB/2025','DD/MON/YYYY'),
           3 );
INSERT INTO drone_service (
    drone_id,
    ds_date_serviced,
    emp_no
) VALUES ( 101,
           TO_DATE('22/FEB/2025','DD/MON/YYYY'),
           3 );
INSERT INTO drone_service (
    drone_id,
    ds_date_serviced,
    emp_no
) VALUES ( 100,
           TO_DATE('26/FEB/2025','DD/MON/YYYY'),
           8 );
INSERT INTO drone_service (
    drone_id,
    ds_date_serviced,
    emp_no
) VALUES ( 101,
           TO_DATE('26/FEB/2025','DD/MON/YYYY'),
           8 );
INSERT INTO drone_service (
    drone_id,
    ds_date_serviced,
    emp_no
) VALUES ( 101,
           TO_DATE('19/MAR/2025','DD/MON/YYYY'),
           3 );

INSERT INTO rental (
    rent_no,
    rent_bond,
    rent_out_dt,
    rent_due_date,
    rent_in_dt,
    rent_returned_damaged,
    drone_id,
    emp_no_out,
    emp_no_in
) VALUES (
    1,
    30.22,
    TO_DATE('19/MAR/2025','DD/MON/YYYY'),
    TO_DATE('25/MAR/2025','DD/MON/YYYY'),
    TO_DATE('23/MAR/2025','DD/MON/YYYY'),
    'N',
    100,
    1,
    3
);

COMMIT;