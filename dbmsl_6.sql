CREATE TABLE O_EmpId (
    empId INT PRIMARY KEY,
    name VARCHAR(100),
    salary INT
);

CREATE TABLE N_EmpId (
    empId INT PRIMARY KEY,
    name VARCHAR(100),
    salary INT
);

INSERT INTO O_EmpId (empId, name, salary) VALUES
(101, 'Alice', 50000),
(102, 'Bob', 52000),
(103, 'Charlie', 48000),
(104, 'David', 51000),
(105, 'Eva', 53000),
(106, 'Frank', 55000),
(107, 'Grace', 60000);

INSERT INTO N_EmpId (empId, name, salary) VALUES
(101, 'Alice', 50000),   -- Already exists in old table
(104, 'David', 51000);   -- Already exists in old table

DELIMITER //
CREATE PROCEDURE merge(IN LOW INT  , IN HIGH INT)
BEGIN
        DECLARE DONE INT DEFAULT FALSE;
        DECLARE V_empid INT;
        DECLARE V_name VARCHAR(100);
        DECLARE V_salary INT;
        DECLARE ROWCNT INT;

        DECLARE  merger CURSOR FOR
        SELECT empId , name ,salary FROM O_EmpId WHERE empId BETWEEN LOW AND HIGH;

        DECLARE CONTINUE HANDLER FOR NOT FOUND SET DONE = TRUE;
        OPEN merger;
        READLOOP: LOOP
            FETCH merger INTO V_empid,V_name,V_salary ;
            IF DONE THEN
                LEAVE READLOOP;
            END IF;
            SELECT COUNT(*) INTO ROWCNT FROM N_EmpId WHERE empId = V_empid;
            if ROWCNT =0 THEN 
                INSERT INTO N_EmpId(empId, name, salary) VALUES ( V_empid,V_name,V_salary);
            END IF;
        END LOOP;
        CLOSE merger;
END //
DELIMITER ;