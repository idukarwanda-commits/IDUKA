/*
=========================================================
Name       : Kwizera Josias
Student ID : 26135
Group      : [YOUR GROUP]
Project    : SMART IDUKA
Phase      : V - PL/SQL Development
Object     : FN_GET_INVOICE_TOTAL
=========================================================
*/

CREATE OR REPLACE FUNCTION FN_GET_INVOICE_TOTAL (
    P_INVOICE_NO IN INVOICE.INVOICE_NO%TYPE
)
RETURN NUMBER
IS
    V_TOTAL NUMBER;
    V_COUNT NUMBER;
BEGIN
    IF P_INVOICE_NO IS NULL OR TRIM(P_INVOICE_NO) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20040,
            'Invoice number cannot be empty.');
    END IF;

    SELECT COUNT(*)
    INTO V_COUNT
    FROM INVOICE
    WHERE INVOICE_NO = TRIM(P_INVOICE_NO);

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20041,
            'Invoice does not exist.');
    END IF;

    SELECT NVL(SUM(QUANTITY * UNIT_PRICE), 0)
    INTO V_TOTAL
    FROM INVOICE_LINE
    WHERE INVOICE_NO = TRIM(P_INVOICE_NO);

    RETURN V_TOTAL;

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20001 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20042,
                'Invoice total calculation failed: ' || SQLERRM
            );
        END IF;
END;
/