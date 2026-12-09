/*
Name       : Kwizera Josias
Student ID : 26135
Group      : I - Monday Evening
Project    : SMART IDUKA
Phase      : VI - Advanced Programming and Auditing
Object     : AUTONOMOUS AUDIT PROCEDURE
*/

CREATE OR REPLACE PROCEDURE PR_LOG_AUDIT (
    P_TABLE_NAME IN VARCHAR2,
    P_OPERATION IN VARCHAR2,
    P_RESULT IN VARCHAR2,
    P_DETAILS IN VARCHAR2 DEFAULT NULL
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO AUDIT_LOG (
        DB_USERNAME,
        EVENT_TIMESTAMP,
        TABLE_NAME,
        OPERATION,
        RESULT,
        DETAILS
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        UPPER(P_TABLE_NAME),
        UPPER(P_OPERATION),
        UPPER(P_RESULT),
        P_DETAILS
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/