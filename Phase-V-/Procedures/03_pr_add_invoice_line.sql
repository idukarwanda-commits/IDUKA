/*
=========================================================
Name       : Kwizera Josias
Student ID : 26135
Group      : I
Project    : SMART IDUKA
Phase      : V - PL/SQL Development
Object     : PR_ADD_INVOICE_LINE
=========================================================
*/

CREATE OR REPLACE PROCEDURE PR_ADD_INVOICE_LINE (
    P_INVOICE_NO  IN INVOICE_LINE.INVOICE_NO%TYPE,
    P_PRODUCT_CODE IN INVOICE_LINE.PRODUCT_CODE%TYPE,
    P_QUANTITY    IN INVOICE_LINE.QUANTITY%TYPE,
    P_UNIT_PRICE  IN INVOICE_LINE.UNIT_PRICE%TYPE
)
IS
    V_COUNT NUMBER;
BEGIN
    -- Validate quantity
    IF P_QUANTITY IS NULL OR P_QUANTITY <= 0 THEN
        RAISE_APPLICATION_ERROR(-20020,
            'Quantity must be greater than zero.');
    END IF;

    -- Validate unit price
    IF P_UNIT_PRICE IS NULL OR P_UNIT_PRICE < 0 THEN
        RAISE_APPLICATION_ERROR(-20021,
            'Unit price cannot be negative or NULL.');
    END IF;

    -- Validate invoice
    SELECT COUNT(*)
    INTO V_COUNT
    FROM INVOICE
    WHERE INVOICE_NO = P_INVOICE_NO;

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20022,
            'Invoice does not exist.');
    END IF;

    -- Validate product
    SELECT COUNT(*)
    INTO V_COUNT
    FROM PRODUCT
    WHERE PRODUCT_CODE = P_PRODUCT_CODE;

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20023,
            'Product does not exist.');
    END IF;

    -- Insert invoice line
    INSERT INTO INVOICE_LINE (
        INVOICE_NO,
        PRODUCT_CODE,
        QUANTITY,
        UNIT_PRICE
    )
    VALUES (
        P_INVOICE_NO,
        P_PRODUCT_CODE,
        P_QUANTITY,
        P_UNIT_PRICE
    );

    DBMS_OUTPUT.PUT_LINE(
        'Invoice line added successfully.'
    );

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20001 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20024,
                'Adding invoice line failed: ' || SQLERRM
            );
        END IF;
END;
/

SELECT OBJECT_NAME, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'PR_ADD_INVOICE_LINE'
AND OBJECT_TYPE = 'PROCEDURE';