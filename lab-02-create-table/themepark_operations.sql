CREATE DATABASE IF NOT EXISTS themepark_operations
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;

USE themepark_operations;

-- ============================================================================
-- TABLE: THEMEPARK
-- ============================================================================
CREATE TABLE THEMEPARK (
    PARK_CODE    VARCHAR(10) NOT NULL,
    PARK_NAME    VARCHAR(35) NOT NULL,
    PARK_CITY    VARCHAR(50) NOT NULL,
    PARK_COUNTRY CHAR(2) NOT NULL,

    PRIMARY KEY (PARK_CODE),

    CONSTRAINT chk_themepark_country_length
        CHECK (CHAR_LENGTH(PARK_COUNTRY) = 2)
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;

-- ============================================================================
-- TABLE: EMPLOYEE
-- ============================================================================
CREATE TABLE EMPLOYEE (
    EMP_NUM       NUMERIC(4) NOT NULL,
    EMP_TITLE     VARCHAR(4),
    EMP_LNAME     VARCHAR(15) NOT NULL,
    EMP_FNAME     VARCHAR(15) NOT NULL,
    EMP_DOB       DATE NOT NULL,
    EMP_HIRE_DATE DATE NOT NULL,
    EMP_AREACODE  VARCHAR(4) NOT NULL,
    EMP_PHONE     VARCHAR(12) NOT NULL,
    PARK_CODE     VARCHAR(10) NOT NULL,

    PRIMARY KEY (EMP_NUM),

    INDEX idx_employee_park_code (PARK_CODE),

    CONSTRAINT chk_employee_emp_num_range
        CHECK (EMP_NUM BETWEEN 0 AND 9999),

    CONSTRAINT fk_employee_park
        FOREIGN KEY (PARK_CODE)
        REFERENCES THEMEPARK (PARK_CODE)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;

-- ============================================================================
-- TABLE: TICKET
-- ============================================================================
CREATE TABLE TICKET (
    TICKET_NO    NUMERIC(10) NOT NULL,
    TICKET_PRICE NUMERIC(4,2) NOT NULL,
    TICKET_TYPE  VARCHAR(10) NOT NULL,
    PARK_CODE    VARCHAR(10) NOT NULL,

    PRIMARY KEY (TICKET_NO),

    INDEX idx_ticket_park_code (PARK_CODE),

    CONSTRAINT fk_ticket_park
        FOREIGN KEY (PARK_CODE)
        REFERENCES THEMEPARK (PARK_CODE)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;

-- ============================================================================
-- TABLE: ATTRACTION
-- ============================================================================
CREATE TABLE ATTRACTION (
    ATTRACT_NO       NUMERIC(10) NOT NULL,
    PARK_CODE        VARCHAR(10) NOT NULL,
    ATTRACT_NAME     VARCHAR(35) NOT NULL,
    ATTRACT_AGE      NUMERIC(3) NOT NULL DEFAULT 0,
    ATTRACT_CAPACITY NUMERIC(3) NOT NULL,

    PRIMARY KEY (ATTRACT_NO),

    INDEX idx_attraction_park_code (PARK_CODE),

    CONSTRAINT fk_attraction_park
        FOREIGN KEY (PARK_CODE)
        REFERENCES THEMEPARK (PARK_CODE)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;

-- ============================================================================
-- TABLE: HOUR
-- ============================================================================
CREATE TABLE HOUR (
    EMP_NUM           NUMERIC(4) NOT NULL,
    ATTRACT_NO        NUMERIC(10) NOT NULL,
    HOURS_PER_ATTRACT NUMERIC(2) NOT NULL,
    HOUR_RATE         NUMERIC(4,2) NOT NULL,
    DATE_WORKED       DATE NOT NULL,

    PRIMARY KEY (EMP_NUM, ATTRACT_NO),

    INDEX idx_hour_attract_no (ATTRACT_NO),

    CONSTRAINT fk_hour_employee
        FOREIGN KEY (EMP_NUM)
        REFERENCES EMPLOYEE (EMP_NUM)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,

    CONSTRAINT fk_hour_attraction
        FOREIGN KEY (ATTRACT_NO)
        REFERENCES ATTRACTION (ATTRACT_NO)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;

-- ============================================================================
-- TABLE: SALES
-- ============================================================================
CREATE TABLE SALES (
    TRANSACTION_NO NUMERIC NOT NULL,
    PARK_CODE      VARCHAR(10) NOT NULL,
    SALE_DATE      DATE NOT NULL,

    PRIMARY KEY (TRANSACTION_NO),

    INDEX idx_sales_park_code (PARK_CODE),

    CONSTRAINT fk_sales_park
        FOREIGN KEY (PARK_CODE)
        REFERENCES THEMEPARK (PARK_CODE)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;

-- ============================================================================
-- TABLE: SALESLINE
-- ============================================================================
CREATE TABLE SALESLINE (
    TRANSACTION_NO NUMERIC NOT NULL,
    LINE_NO        NUMERIC(2) NOT NULL,
    TICKET_NO      NUMERIC(10) NOT NULL,
    LINE_QTY       NUMERIC(4) NOT NULL,
    LINE_PRICE     NUMERIC(9,2) NOT NULL,

    PRIMARY KEY (TRANSACTION_NO, LINE_NO),

    INDEX idx_salesline_ticket_no (TICKET_NO),

    CONSTRAINT fk_salesline_sales
        FOREIGN KEY (TRANSACTION_NO)
        REFERENCES SALES (TRANSACTION_NO)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,

    CONSTRAINT fk_salesline_ticket
        FOREIGN KEY (TICKET_NO)
        REFERENCES TICKET (TICKET_NO)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;
