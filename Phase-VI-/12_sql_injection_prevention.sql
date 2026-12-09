/*
Name       : Kwizera Josias
Student ID : 26135
Group      : I - Monday Evening
Project    : SMART IDUKA
Phase      : VI - SQL Injection Prevention
*/

CREATE OR REPLACE FUNCTION FN_SAFE_CUSTOMER_SEARCH (
    P_CUSTOMER_ID IN VARCHAR2
)
RETURN NUMBER
IS
    V_COUNT NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM CUSTOMER
    WHERE CUSTOMER_ID = P_CUSTOMER_ID;

    RETURN V_COUNT;
END;
/