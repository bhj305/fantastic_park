CREATE TABLE sequences (name VARCHAR(32), currval BIGINT UNSIGNED) ENGINE = InnoDB;

DELIMITER $$
CREATE PROCEDURE `create_sequence` (IN input_name TEXT)
MODIFIES SQL DATA
DETERMINISTIC
BEGIN
	DELETE FROM sequences WHERE name = input_name;
	INSERT INTO sequences VALUES (input_name, 0);
END $$

DELIMITER $$
CREATE FUNCTION `nextval` (input_name VARCHAR(32))
RETURNS BIGINT UNSIGNED 
MODIFIES SQL DATA
DETERMINISTIC
BEGIN
	DECLARE ret BIGINT UNSIGNED;
    UPDATE sequences SET currval = currval + 1 WHERE name = input_name;
    SELECT currval INTO ret FROM sequences WHERE name = input_name LIMIT 1;
    RETURN ret;
END $$

CALL create_sequence('test_sequence');

SELECT nextval('test_sequence') FROM dual;
