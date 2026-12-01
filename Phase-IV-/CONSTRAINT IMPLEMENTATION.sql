-- ==========================================================
-- PROJECT: SMART IDUKA
-- STUDENT: KWIZERA JOSIAS
-- STUDENT ID: 26135
-- PHASE IV - TASK 3
-- STEP 2: CONSTRAINT IMPLEMENTATION
-- DATABASE: ORACLE AI DATABASE 26ai
-- PDB: IDUKAPDB
-- ==========================================================

-- Verify current connection
SELECT
    SYS_CONTEXT('USERENV', 'CON_NAME') AS PDB_NAME,
    USER AS DB_USERNAME
FROM DUAL;


-- ==========================================================
-- 1. PRIMARY KEY CONSTRAINTS
-- ==========================================================

ALTER TABLE COUNTRY
ADD CONSTRAINT pk_country
PRIMARY KEY (COUNTRY_ID);

ALTER TABLE CUSTOMER
ADD CONSTRAINT pk_customer
PRIMARY KEY (CUSTOMER_ID);

ALTER TABLE PRODUCT
ADD CONSTRAINT pk_product
PRIMARY KEY (PRODUCT_CODE);

ALTER TABLE INVOICE
ADD CONSTRAINT pk_invoice
PRIMARY KEY (INVOICE_NO);

ALTER TABLE INVOICE_LINE
ADD CONSTRAINT pk_invoice_line
PRIMARY KEY (INVOICE_LINE_ID);


-- ==========================================================
-- 2. UNIQUE CONSTRAINT
-- ==========================================================

ALTER TABLE COUNTRY
ADD CONSTRAINT uq_country_country_name
UNIQUE (COUNTRY_NAME);


-- ==========================================================
-- 3. CHECK CONSTRAINT
-- ==========================================================

ALTER TABLE COUNTRY
ADD CONSTRAINT ck_country_country_name
CHECK (LENGTH(TRIM(COUNTRY_NAME)) > 0);


-- ==========================================================
-- 4. FOREIGN KEY CONSTRAINTS
-- ==========================================================

-- Invoice references Country
ALTER TABLE INVOICE
ADD CONSTRAINT fk_invoice_country
FOREIGN KEY (COUNTRY_ID)
REFERENCES COUNTRY (COUNTRY_ID);


-- Invoice references Customer
ALTER TABLE INVOICE
ADD CONSTRAINT fk_invoice_customer
FOREIGN KEY (CUSTOMER_ID)
REFERENCES CUSTOMER (CUSTOMER_ID)
ON DELETE SET NULL;


-- Invoice Line references Invoice
ALTER TABLE INVOICE_LINE
ADD CONSTRAINT fk_invoice_line_invoice
FOREIGN KEY (INVOICE_NO)
REFERENCES INVOICE (INVOICE_NO)
ON DELETE CASCADE;


-- Invoice Line references Product
ALTER TABLE INVOICE_LINE
ADD CONSTRAINT fk_invoice_line_product
FOREIGN KEY (PRODUCT_CODE)
REFERENCES PRODUCT (PRODUCT_CODE);


-- ==========================================================
-- 5. VERIFY ALL CONSTRAINTS
-- ==========================================================

SELECT
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE,
    TABLE_NAME,
    STATUS,
    VALIDATED
FROM USER_CONSTRAINTS
WHERE TABLE_NAME IN (
    'COUNTRY',
    'CUSTOMER',
    'PRODUCT',
    'INVOICE',
    'INVOICE_LINE'
)
ORDER BY TABLE_NAME, CONSTRAINT_TYPE, CONSTRAINT_NAME;