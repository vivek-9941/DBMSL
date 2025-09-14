DELIMITER //

CREATE PROCEDURE calculatefine(
    IN p_roll INT,
    IN p_bookname VARCHAR(200),
    IN p_returndate DATE
)
BEGIN
    DECLARE v_doi DATE;
    DECLARE v_status VARCHAR(1);
    DECLARE v_days INT;
    DECLARE v_fine_amt INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND 
    BEGIN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'BOOK NOT FOUND OR ALREADY RETURNED';
    END;

    -- Fetch date of issue and status
    SELECT doi, status 
    INTO v_doi, v_status
    FROM BORROWER 
    WHERE roll = p_roll 
      AND bookname = p_bookname 
      AND status = 'I'
    LIMIT 1;

    -- Calculate days difference
    SET v_days = DATEDIFF(p_returndate, v_doi);

    -- Fine calculation
    IF v_days BETWEEN 15 AND 30 THEN
        SET v_fine_amt = v_days * 5;
    ELSEIF v_days > 30 THEN
        SET v_fine_amt = (30 * 5) + ((v_days - 30) * 50);
    ELSE
        SET v_fine_amt = 0;
    END IF;

    -- Insert fine record if applicable
    IF v_fine_amt > 0 THEN
        INSERT INTO FINE(roll, `date`, amount) 
        VALUES (p_roll, p_returndate, v_fine_amt);
    END IF;

    -- Update borrower status
    UPDATE BORROWER 
    SET status = 'R' 
    WHERE roll = p_roll 
      AND bookname = p_bookname 
      AND status = 'I';

    -- Show result
    SELECT CONCAT('FINE CALCULATED: ', v_fine_amt) AS result;

END //

DELIMITER ;
