/*
=========================================================
Name       : Kwizera Josias
Student ID : 26135
Group      : I
Project    : SMART IDUKA
Phase      : V - PL/SQL Development
Object     : PR_DELETE_INVOICE
=========================================================
*/

CREATE OR REPLACE PROCEDURE PR_DELETE_INVOICE (
    P_INVOICE_NO IN INVOICE.INVOICE_NO%TYPE
)
IS
    V_COUNT NUMBER;
BEGIN
    IF P_INVOICE_NO IS NULL OR TRIM(P_INVOICE_NO) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20030,
            'Invoice number cannot be empty.');
    END IF;

    SELECT COUNT(*)
    INTO V_COUNT
    FROM INVOICE
    WHERE INVOICE_NO = TRIM(P_INVOICE_NO);

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20031,
            'Invoice does not exist.');
    END IF;

    DELETE FROM INVOICE
    WHERE INVOICE_NO = TRIM(P_INVOICE_NO);

    DBMS_OUTPUT.PUT_LINE(
        'Invoice and associated invoice lines deleted: '
        || P_INVOICE_NO
    );

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20001 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20032,
                'Invoice deletion failed: ' || SQLERRM
            );
        END IF;
END;
/