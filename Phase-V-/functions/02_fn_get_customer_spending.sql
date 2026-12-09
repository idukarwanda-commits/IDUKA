/*
=========================================================
Name       : Kwizera Josias
Student ID : 26135
Group      : I
Project    : SMART IDUKA
Phase      : V - PL/SQL Development
Object     : FN_GET_CUSTOMER_SPENDING
=========================================================
*/

CREATE OR REPLACE FUNCTION FN_GET_CUSTOMER_SPENDING (
    P_CUSTOMER_ID IN CUSTOMER.CUSTOMER_ID%TYPE
)
RETURN NUMBER
IS
    V_TOTAL NUMBER;
    V_COUNT NUMBER;
BEGIN
    IF P_CUSTOMER_ID IS NULL OR TRIM(P_CUSTOMER_ID) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20043,
            'Customer ID cannot be empty.');
    END IF;

    SELECT COUNT(*)
    INTO V_COUNT
    FROM CUSTOMER
    WHERE CUSTOMER_ID = TRIM(P_CUSTOMER_ID);

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20044,
            'Customer does not exist.');
    END IF;

    SELECT NVL(SUM(L.QUANTITY * L.UNIT_PRICE), 0)
    INTO V_TOTAL
    FROM INVOICE I
    JOIN INVOICE_LINE L
        ON I.INVOICE_NO = L.INVOICE_NO
    WHERE I.CUSTOMER_ID = TRIM(P_CUSTOMER_ID);

    RETURN V_TOTAL;

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20001 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20045,
                'Customer spending calculation failed: ' || SQLERRM
            );
        END IF;
END;
/