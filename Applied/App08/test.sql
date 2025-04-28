desc uni.unit;

info uni.unit;

SELECT
    unitcode,
    unitname
FROM
    uni.unit;

SELECT
    to_char(sysdate, 'dd/Mon/yyyy hh24:mi:ss') AS server_date
FROM
    dual;

SELECT
    to_char(sysdate+10/24, 'hh24:mi:ss') AS server_time_plus_10_hrs
FROM
    dual;