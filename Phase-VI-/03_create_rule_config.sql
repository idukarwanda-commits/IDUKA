/*
Name       : Kwizera Josias
Student ID : 26135
Group      : I - Monday Evening
Project    : SMART IDUKA
Phase      : VI - Advanced Programming and Auditing
Object     : IDUKA_RULE_CONFIG
*/

CREATE TABLE IDUKA_RULE_CONFIG (
    CONFIG_ID NUMBER PRIMARY KEY,

    RULE_DATE_OVERRIDE DATE,

    CONSTRAINT CK_IDUKA_CONFIG_ID
        CHECK (CONFIG_ID = 1),

    CONSTRAINT CK_RULE_OVERRIDE_DATE
        CHECK (
            RULE_DATE_OVERRIDE IS NULL
            OR RULE_DATE_OVERRIDE = TRUNC(RULE_DATE_OVERRIDE)
        )
);

INSERT INTO IDUKA_RULE_CONFIG (
    CONFIG_ID,
    RULE_DATE_OVERRIDE
)
VALUES (1, NULL);

COMMIT;