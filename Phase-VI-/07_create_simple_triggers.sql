/*
Name       : Kwizera Josias
Student ID : 26135
Group      : I - Monday Evening
Project    : SMART IDUKA
Phase      : VI - Advanced Programming and Auditing
Object     : SIMPLE SECURITY AND AUDIT TRIGGERS
*/

-- =====================================================
-- COUNTRY TRIGGER
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_COUNTRY_SECURITY
BEFORE INSERT OR UPDATE OR DELETE ON COUNTRY
FOR EACH ROW
DECLARE
    V_OPERATION VARCHAR2(10);
    V_STATUS VARCHAR2(30);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    V_STATUS := FN_CHECK_BUSINESS_DAY(FN_GET_RULE_DATE);

    IF V_STATUS = 'WEEKEND_ALLOWED' THEN
        PR_LOG_AUDIT('COUNTRY', V_OPERATION, 'ALLOWED',
                     'Operation permitted by date policy.');
    ELSE
        PR_LOG_AUDIT('COUNTRY', V_OPERATION, 'DENIED',
                     'Operation blocked. Date classification: ' || V_STATUS);

        RAISE_APPLICATION_ERROR(
            -20020,
            'ACCESS DENIED: COUNTRY changes are forbidden on weekdays and public holidays.'
        );
    END IF;
END;
/

-- =====================================================
-- CUSTOMER TRIGGER
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_CUSTOMER_SECURITY
BEFORE INSERT OR UPDATE OR DELETE ON CUSTOMER
FOR EACH ROW
DECLARE
    V_OPERATION VARCHAR2(10);
    V_STATUS VARCHAR2(30);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    V_STATUS := FN_CHECK_BUSINESS_DAY(FN_GET_RULE_DATE);

    IF V_STATUS = 'WEEKEND_ALLOWED' THEN
        PR_LOG_AUDIT('CUSTOMER', V_OPERATION, 'ALLOWED',
                     'Operation permitted by date policy.');
    ELSE
        PR_LOG_AUDIT('CUSTOMER', V_OPERATION, 'DENIED',
                     'Operation blocked. Date classification: ' || V_STATUS);

        RAISE_APPLICATION_ERROR(
            -20021,
            'ACCESS DENIED: CUSTOMER changes are forbidden on weekdays and public holidays.'
        );
    END IF;
END;
/

-- =====================================================
-- PRODUCT TRIGGER
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_PRODUCT_SECURITY
BEFORE INSERT OR UPDATE OR DELETE ON PRODUCT
FOR EACH ROW
DECLARE
    V_OPERATION VARCHAR2(10);
    V_STATUS VARCHAR2(30);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    V_STATUS := FN_CHECK_BUSINESS_DAY(FN_GET_RULE_DATE);

    IF V_STATUS = 'WEEKEND_ALLOWED' THEN
        PR_LOG_AUDIT('PRODUCT', V_OPERATION, 'ALLOWED',
                     'Operation permitted by date policy.');
    ELSE
        PR_LOG_AUDIT('PRODUCT', V_OPERATION, 'DENIED',
                     'Operation blocked. Date classification: ' || V_STATUS);

        RAISE_APPLICATION_ERROR(
            -20022,
            'ACCESS DENIED: PRODUCT changes are forbidden on weekdays and public holidays.'
        );
    END IF;
END;
/

-- =====================================================
-- INVOICE TRIGGER
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_INVOICE_SECURITY
BEFORE INSERT OR UPDATE OR DELETE ON INVOICE
FOR EACH ROW
DECLARE
    V_OPERATION VARCHAR2(10);
    V_STATUS VARCHAR2(30);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    V_STATUS := FN_CHECK_BUSINESS_DAY(FN_GET_RULE_DATE);

    IF V_STATUS = 'WEEKEND_ALLOWED' THEN
        PR_LOG_AUDIT('INVOICE', V_OPERATION, 'ALLOWED',
                     'Operation permitted by date policy.');
    ELSE
        PR_LOG_AUDIT('INVOICE', V_OPERATION, 'DENIED',
                     'Operation blocked. Date classification: ' || V_STATUS);

        RAISE_APPLICATION_ERROR(
            -20023,
            'ACCESS DENIED: INVOICE changes are forbidden on weekdays and public holidays.'
        );
    END IF;
END;
/