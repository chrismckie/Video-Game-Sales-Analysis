CREATE TRIGGER validate_year_insert
BEFORE INSERT ON Game_Releases
FOR EACH ROW
BEGIN
    IF NEW.release_year < 1970 OR NEW.release_year > YEAR(CURRENT_DATE) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid release year. Must be between 1970 and current year.';
    END IF;
END; //