/*
Name       : Kwizera Josias
Student ID : 26135
Group      : I - Monday Evening
Project    : SMART IDUKA
Phase      : VI - Advanced Programming and Auditing
Object     : INVOICE_LINE COMPOUND SECURITY TRIGGER
*/

CREATE OR REPLACE TRIGGER TRG_INVOICE_LINE_SECURITY
FOR INSERT OR UPDATE OR DELETE ON INVOICE_LINE
COMPOUND TRIGGER

    V_OPERATION VARCHAR2(10);
    V_STATUS VARCHAR2(30);

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;

        V_STATUS := FN_CHECK_BUSINESS_DAY(FN_GET_RULE_DATE);
    END BEFORE STATEMENT;


    BEFORE EACH ROW IS
    BEGIN
        IF V_STATUS = 'WEEKEND_ALLOWED' THEN

            PR_LOG_AUDIT(
                'INVOICE_LINE',
                V_OPERATION,
                'ALLOWED',
                'Compound trigger: row operation permitted.'
            );

        ELSE

            PR_LOG_AUDIT(
                'INVOICE_LINE',
                V_OPERATION,
                'DENIED',
                'Compound trigger: operation blocked. Classification: '
                || V_STATUS
            );

            RAISE_APPLICATION_ERROR(
                -20024,
                'ACCESS DENIED: INVOICE_LINE changes are forbidden on weekdays and public holidays.'
            );

        END IF;
    END BEFORE EACH ROW;


    AFTER STATEMENT IS
    BEGIN
        NULL;
    END AFTER STATEMENT;

END TRG_INVOICE_LINE_SECURITY;
/