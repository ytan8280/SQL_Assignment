--SET PAGESIZE 200

SELECT
    JSON_OBJECT ( '_id' VALUE stuid, 'name' VALUE stufname
                || ' '
                || stulname, 
                'contactInfo' VALUE JSON_OBJECT ( 
                    'address' VALUE stuaddress, 
                    'phone'   VALUE rtrim(stuphone), 
                    'email' VALUE stuemail 
                    ), 
                'dob' VALUE TO_CHAR(studob, 'DD-MM-YYYY'),
                'enrolmentInfo' VALUE JSON_ARRAYAGG(
                    JSON_OBJECT(
                        'unitcode' VALUE unitcode, 
                        'unitname' VALUE unitname,
                        'year' VALUE to_char(ofyear, 'yyyy'), 
                        'semester' VALUE ofsemester, 
                        'mark' VALUE enrolmark, 
                        'grade' VALUE enrolgrade
                        )
                    ) FORMAT JSON )
    || ','
FROM
    uni.student
    NATURAL JOIN uni.enrolment  
    NATURAL JOIN uni.UNIT
GROUP BY
    stuid,
    stufname,
    stulname,
    stuaddress,
    stuphone,
    stuemail,
    studob
ORDER BY
    stuid;