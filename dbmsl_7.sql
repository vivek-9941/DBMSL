CREATE TABLE Library (
    book_id INT PRIMARY KEY,
    book_name VARCHAR(200),
    author VARCHAR(200),
    price DECIMAL(10,2)   -- changed from 3,2
);

CREATE TABLE Library_Audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    action_type VARCHAR(200),
    book_id INT,
    book_name VARCHAR(200),
    author VARCHAR(200),
    price DECIMAL(10,2),  -- changed from 3,2
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER before_insert 
BEFORE INSERT ON Library
FOR EACH ROW
BEGIN
    SET NEW.book_name = UPPER(NEW.book_name);
END//


CREATE TRIGGER after_insert 
AFTER INSERT ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit(action_type, book_id, book_name, author, price) 
    VALUES ('AFTER INSERT', NEW.book_id, NEW.book_name, NEW.author, NEW.price);
END //


CREATE TRIGGER before_update 
BEFORE UPDATE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit(action_type, book_id, book_name, author, price) 
    VALUES ('BEFORE UPDATE', OLD.book_id, OLD.book_name, OLD.author, OLD.price);
END //


CREATE TRIGGER after_update 
AFTER UPDATE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit(action_type, book_id, book_name, author, price) 
    VALUES ('AFTER UPDATE', NEW.book_id, NEW.book_name, NEW.author, NEW.price);
END //


CREATE TRIGGER before_delete
BEFORE DELETE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit(action_type, book_id, book_name, author, price)
    VALUES ('BEFORE DELETE', OLD.book_id, OLD.book_name, OLD.author, OLD.price);
END//

CREATE TRIGGER after_delete
AFTER DELETE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit(action_type, book_id, book_name, author, price)
    VALUES ('AFTER DELETE', OLD.book_id, OLD.book_name, OLD.author, OLD.price);
END//

DELIMITER ;
