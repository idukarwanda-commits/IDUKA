/*
=========================================================
Name       : Kwizera Josias
Student ID : 26135
Group      : I Monday evening group
Project    : SMART IDUKA
Phase      : V - PL/SQL Development
Object     : PR_ADD_CUSTOMER
=========================================================
*/

CREATE OR REPLACE PROCEDURE PR_ADD_CUSTOMER (
    P_CUSTOMER_ID IN CUSTOMER.CUSTOMER_ID%TYPE
)
IS
BEGIN
    IF P_CUSTOMER_ID IS NULL OR TRIM(P_CUSTOMER_ID) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Customer ID cannot be empty.');
    END IF;

    INSERT INTO CUSTOMER (CUSTOMER_ID)
    VALUES (TRIM(P_CUSTOMER_ID));

    DBMS_OUTPUT.PUT_LINE(
        'Customer registered successfully: ' || TRIM(P_CUSTOMER_ID)
    );

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20002, 'This customer already exists.');

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20001 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20003,
                'Customer registration failed: ' || SQLERRM
            );
        END IF;
END;
/


SET SERVEROUTPUT ON;

BEGIN
    PR_ADD_CUSTOMER('TEST_CUST_PHASE5_001');
END;
/

ROLLBACK;