
/*
=========================================================
Name       : Kwizera Josias
Student ID : 26135
Group      : I
Project    : SMART IDUKA
Phase      : V - PL/SQL Development
Object     : PR_CREATE_INVOICE
=========================================================
*/

CREATE OR REPLACE PROCEDURE PR_CREATE_INVOICE (
    P_INVOICE_NO       IN INVOICE.INVOICE_NO%TYPE,
    P_INVOICE_DATETIME IN INVOICE.INVOICE_DATETIME%TYPE,
    P_CUSTOMER_ID      IN INVOICE.CUSTOMER_ID%TYPE,
    P_COUNTRY_ID       IN INVOICE.COUNTRY_ID%TYPE
)
IS
    V_CUSTOMER_COUNT NUMBER;
    V_COUNTRY_COUNT  NUMBER;
BEGIN
    IF P_INVOICE_NO IS NULL OR TRIM(P_INVOICE_NO) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20010, 'Invoice number cannot be empty.');
    END IF;

    IF P_INVOICE_DATETIME IS NULL THEN
        RAISE_APPLICATION_ERROR(-20011, 'Invoice date cannot be empty.');
    END IF;

    SELECT COUNT(*)
    INTO V_COUNTRY_COUNT
    FROM COUNTRY
    WHERE COUNTRY_ID = P_COUNTRY_ID;

    IF V_COUNTRY_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20012, 'Selected country does not exist.');
    END IF;

    IF P_CUSTOMER_ID IS NOT NULL THEN
        SELECT COUNT(*)
        INTO V_CUSTOMER_COUNT
        FROM CUSTOMER
        WHERE CUSTOMER_ID = P_CUSTOMER_ID;

        IF V_CUSTOMER_COUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20013, 'Selected customer does not exist.');
        END IF;
    END IF;

    INSERT INTO INVOICE (
        INVOICE_NO,
        INVOICE_DATETIME,
        CUSTOMER_ID,
        COUNTRY_ID
    )
    VALUES (
        TRIM(P_INVOICE_NO),
        P_INVOICE_DATETIME,
        P_CUSTOMER_ID,
        P_COUNTRY_ID
    );

    DBMS_OUTPUT.PUT_LINE(
        'Invoice created successfully: ' || P_INVOICE_NO
    );

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20014, 'Invoice number already exists.');

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20001 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20015,
                'Invoice creation failed: ' || SQLERRM
            );
        END IF;
END;
/


SELECT COUNTRY_ID, COUNTRY_NAME
FROM COUNTRY
FETCH FIRST 5 ROWS ONLY;

SELECT CUSTOMER_ID
FROM CUSTOMER
FETCH FIRST 5 ROWS ONLY;


SET SERVEROUTPUT ON;

BEGIN
    PR_CREATE_INVOICE(
        'TEST_PHASE5_001',
        TIMESTAMP '2026-11-30 10:00:00',
        'YOUR_EXISTING_CUSTOMER_ID',
        YOUR_COUNTRY_ID
    );
END;
/

ROLLBACK;




