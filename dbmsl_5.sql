CREATE TABLE newstud(
    name VARCHAR(200),
    marks INT
);

CREATE TABLE result(
    class VARCHAR(200),
    roll INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200)
);

-- ✅ Insert into newstud (not stud_marks)
INSERT INTO newstud VALUES 
    ('aliquid',756),
    ('et',1253),
    ('ab',755),
    ('hic',1285),
    ('sunt',877),
    ('suscipit',696),
    ('eos',1404),
    ('necessitatibus',873),
    ('praesentium',1353),
    ('officia',619),
    ('asperiores',871),
    ('illum',808),
    ('quis',1108),
    ('incidunt',1306),
    ('nemo',1595),
    ('soluta',783),
    ('ratione',821),
    ('ut',753)
;

DELIMITER $$

DROP FUNCTION IF EXISTS classification$$
CREATE FUNCTION classification(MARKS INT) 
RETURNS VARCHAR(200)
DETERMINISTIC
BEGIN
    IF MARKS BETWEEN 990 AND 1500 THEN
        RETURN 'DISTINCTION';
    ELSEIF MARKS BETWEEN 900 AND 989 THEN 
        RETURN 'FIRST CLASS';
    ELSEIF MARKS BETWEEN 825 AND 899 THEN 
        RETURN 'HIGHER SECOND CLASS';
    ELSE 
        RETURN 'PASS';
    END IF;
END$$

DROP PROCEDURE IF EXISTS proc_grade$$
CREATE PROCEDURE proc_grade(IN stud_name VARCHAR(200)) 
BEGIN
    DECLARE CLASS VARCHAR(200);
    DECLARE STD_MARKS INT;

    SELECT marks INTO STD_MARKS 
    FROM newstud 
    WHERE name = stud_name 
    LIMIT 1;

    IF STD_MARKS IS NULL THEN
        SET CLASS = 'NOT FOUND';
    ELSE
        SET CLASS = classification(STD_MARKS);
    END IF;

    INSERT INTO result (class, name) VALUES (CLASS, stud_name);
END$$

DELIMITER ;

-- ✅ Calls
CALL proc_grade('aliquid');
CALL proc_grade('ut');
CALL proc_grade('random_name'); -- test missing student

SELECT * FROM result;
