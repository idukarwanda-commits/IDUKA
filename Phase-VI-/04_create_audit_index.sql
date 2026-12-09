/*
Name       : Kwizera Josias
Student ID : 26135
Group      : I - Monday Evening
Project    : SMART IDUKA
Phase      : VI - Advanced Programming and Auditing
Object     : IDX_AUDIT_TIMESTAMP
*/

CREATE INDEX IDX_AUDIT_TIMESTAMP
ON AUDIT_LOG (EVENT_TIMESTAMP);

CREATE INDEX IDX_AUDIT_TABLE_OPERATION
ON AUDIT_LOG (TABLE_NAME, OPERATION);