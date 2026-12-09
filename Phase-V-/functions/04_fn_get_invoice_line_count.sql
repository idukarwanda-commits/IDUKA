/*
Name       : Kwizera Josias
Student ID : 26135
Group      : I
Project    : SMART IDUKA
Phase      : V - PL/SQL Development
Object     : FN_GET_INVOICE_LINE_COUNT
*/

CREATE OR REPLACE FUNCTION FN_GET_INVOICE_LINE_COUNT (
    P_INVOICE_NO IN INVOICE.INVOICE_NO%TYPE
)
RETURN NUMBER
IS
    V_LINE_COUNT NUMBER;
    V_INVOICE_COUNT NUMBER;
BEGIN
    IF P_INVOICE_NO IS NULL OR TRIM(P_INVOICE_NO) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20049, 'Invoice number cannot be empty.');
    END IF;

    SELECT COUNT(*)
    INTO V_INVOICE_COUNT
    FROM INVOICE
    WHERE INVOICE_NO = TRIM(P_INVOICE_NO);

    IF V_INVOICE_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20050, 'Invoice does not exist.');
    END IF;

    SELECT COUNT(*)
    INTO V_LINE_COUNT
    FROM INVOICE_LINE
    WHERE INVOICE_NO = TRIM(P_INVOICE_NO);

    RETURN V_LINE_COUNT;

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20001 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20051,
                'Invoice line count failed: ' || SQLERRM
            );
        END IF;
END;
/