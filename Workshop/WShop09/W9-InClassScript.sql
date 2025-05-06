set echo on
set SERVEROUTPUT on

DECLARE
 grade VARCHAR2(2);
BEGIN
 grade := 'HD';
 IF grade = 'HD' THEN
 DBMS_OUTPUT.PUT_LINE('High Distinction');
 ELSIF grade = 'D' THEN
 DBMS_OUTPUT.PUT_LINE('Distinction');
 ELSIF grade = 'C' THEN
 DBMS_OUTPUT.PUT_LINE('Credit');
 ELSIF grade = 'P' THEN
 DBMS_OUTPUT. PUT_LINE('Pass');
 ELSIF grade = 'N' THEN
 DBMS_OUTPUT.PUT_LINE('Not Pass');
 ELSE
 DBMS_OUTPUT.PUT_LINE('No such grade');
 END IF;
END;

DECLARE
 grade VARCHAR2(2);
BEGIN
 grade := 'D';
 CASE grade
 WHEN 'HD' THEN
 DBMS_OUTPUT.PUT_LINE('High Distinction');
 WHEN 'D' THEN
 DBMS_OUTPUT.PUT_LINE('Distinction');
 WHEN 'C' THEN
 DBMS_OUTPUT.PUT_LINE('Credit');
 WHEN 'P' THEN
 DBMS_OUTPUT. PUT_LINE('Pass');
 WHEN 'N' THEN
 DBMS_OUTPUT.PUT_LINE('Not Pass');
 ELSE
 DBMS_OUTPUT.PUT_LINE('No such grade');
 END CASE;
END;

DECLARE
 mark NUMBER(3);
BEGIN
 mark := 75;
 CASE
 WHEN mark >= 80 THEN
 DBMS_OUTPUT.PUT_LINE('High Distinction');
 WHEN mark >= 70 THEN
 DBMS_OUTPUT.PUT_LINE('Distinction');
 WHEN mark >= 60 THEN
 DBMS_OUTPUT.PUT_LINE('Credit');
 WHEN mark >= 50 THEN
 DBMS_OUTPUT. PUT_LINE('Pass');
 WHEN mark >= 0 THEN
 DBMS_OUTPUT.PUT_LINE('Not Pass');
 ELSE
 DBMS_OUTPUT.PUT_LINE('Mark must be positive');
 END CASE;
END; 

DECLARE
 x NUMBER := 0;
BEGIN
 LOOP
 DBMS_OUTPUT.PUT_LINE ('Inside loop: x = ' || TO_CHAR(x));
 x := x + 1;
 IF x > 3 THEN
 EXIT;
 END IF;
 END LOOP;
 -- After EXIT, control resumes here
 DBMS_OUTPUT.PUT_LINE(' After loop: x = ' || TO_CHAR(x));
END;

DECLARE
 i NUMBER := 0;
 j NUMBER := 0;
BEGIN
 LOOP
 i := i + 1;
 DBMS_OUTPUT.PUT_LINE ('i = ' || i);

 LOOP
 j := j + 1;
 DBMS_OUTPUT.PUT_LINE ('j = ' || j);
 EXIT WHEN (j > 3);
 END LOOP;
 DBMS_OUTPUT.PUT_LINE ('Exited inner loop');
 EXIT WHEN (i > 2);
 END LOOP;
 DBMS_OUTPUT.PUT_LINE ('Exited outer loop');
END;

DECLARE
 x NUMBER := 0;
BEGIN
 LOOP -- After CONTINUE statement, control resumes here
 DBMS_OUTPUT.PUT_LINE ('Inside loop: x = ' || TO_CHAR(x));
 x := x + 1;
 CONTINUE WHEN x < 3;
 DBMS_OUTPUT.PUT_LINE
 ('Inside loop, after CONTINUE: x = ' || TO_CHAR(x));
 EXIT WHEN x = 5;
 END LOOP;
 DBMS_OUTPUT.PUT_LINE (' After loop: x = ' || TO_CHAR(x));
END;

BEGIN
 DBMS_OUTPUT.PUT_LINE ('lower_bound < upper_bound');
 FOR i IN 1..3 LOOP
 DBMS_OUTPUT.PUT_LINE (i);
 END LOOP;
 DBMS_OUTPUT.PUT_LINE ('lower_bound = upper_bound');
 FOR i IN 2..2 LOOP
 DBMS_OUTPUT.PUT_LINE (i);
 END LOOP;
 DBMS_OUTPUT.PUT_LINE ('lower_bound > upper_bound');
 FOR i IN 3..1 LOOP
 DBMS_OUTPUT.PUT_LINE (i);
 END LOOP;
END;

purge RECYCLEBIN;