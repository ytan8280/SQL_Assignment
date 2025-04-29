SELECT
    *
FROM
    DRONE.DRONE
WHERE
    DRONE_FLIGHT_TIME > (
        SELECT
            AVG(DRONE_PUR_PRICE)
        FROM
            DRONE.DRONE
        GROUP BY
            DRONE_PUR_DATE
    )
ORDER BY
    DRONE_ID;

--step 1
--get the DJI Da-Jiang Innovations drones
--step 2
--calculate the average drone purchase price of all drones in step 1
--step 3
--show all drone that has purchase price < the value calculated in step 2
SELECT
    DRONE_ID,
    DT_CODE,
    TO_CHAR(DRONE_PUR_PRICE, '$9990.99') AS PURCHASED_PRICE,
    TO_CHAR(DRONE_PUR_DATE, 'yyyy') AS PURCHASE_YEAR,
    MANUF_NAME
FROM
         DRONE.DRONE
    NATURAL JOIN DRONE.DRONE_TYPE
    NATURAL JOIN DRONE.MANUFACTURER
WHERE
    DRONE_PUR_PRICE < (
        SELECT
            AVG(DRONE_PUR_PRICE)
        FROM
                 DRONE.DRONE
        WHERE
            UPPER(MANUF_NAME) = UPPER('DJI Da-Jiang Innovations')
    )
ORDER BY
    DRONE_ID;