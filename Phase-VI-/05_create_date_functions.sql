/*
Name       : Kwizera Josias
Student ID : 26135
Group      : I - Monday Evening
Project    : SMART IDUKA
Phase      : VI - Advanced Programming and Auditing
Object     : DATE CHECKING FUNCTIONS
*/

-- FUNCTION 1: Get the effective rule date
CREATE OR REPLACE FUNCTION FN_GET_RULE_DATE
RETURN DATE
IS
    V_RULE_DATE DATE;
BEGIN
    SELECT RULE_DATE_OVERRIDE
    INTO V_RULE_DATE
    FROM IDUKA_RULE_CONFIG
    WHERE CONFIG_ID = 1;

    RETURN NVL(V_RULE_DATE, TRUNC(SYSDATE));
END;
/

-- FUNCTION 2: Check whether a date is a weekday, weekend or holiday
CREATE OR REPLACE FUNCTION FN_CHECK_BUSINESS_DAY (
    P_CHECK_DATE IN DATE
)
RETURN VARCHAR2
IS
    V_HOLIDAY_COUNT NUMBER;
    V_DAY_NAME VARCHAR2(3);
BEGIN
    IF P_CHECK_DATE IS NULL THEN
        RAISE_APPLICATION_ERROR(-20010, 'Date cannot be NULL.');
    END IF;

    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM HOLIDAYS
    WHERE HOLIDAY_DATE = TRUNC(P_CHECK_DATE);

    IF V_HOLIDAY_COUNT > 0 THEN
        RETURN 'HOLIDAY';
    END IF;

    V_DAY_NAME := UPPER(
        TO_CHAR(P_CHECK_DATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH')
    );

    IF V_DAY_NAME IN ('MON', 'TUE', 'WED', 'THU', 'FRI') THEN
        RETURN 'WEEKDAY';
    ELSE
        RETURN 'WEEKEND_ALLOWED';
    END IF;
END;
/