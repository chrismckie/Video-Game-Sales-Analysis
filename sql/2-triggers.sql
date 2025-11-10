DELIMITER //
-- Check that year is valid on game releases
CREATE TRIGGER validate_year_insert
BEFORE INSERT ON Game_Releases
FOR EACH ROW
BEGIN
    IF NEW.release_year < 1970 OR NEW.release_year > YEAR(CURRENT_DATE) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid release year. Must be between 1970 and current year.';
    END IF;
END; //
CREATE TRIGGER validate_year_update
BEFORE UPDATE ON Game_Releases
FOR EACH ROW
BEGIN
    IF NEW.release_year < 1970 OR NEW.release_year > YEAR(CURRENT_DATE) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid release year. Must be between 1970 and current year.';
    END IF;
END; //

-- Insert global sales entry whenever a game release is inserted in the database
CREATE TRIGGER new_global_game_entry
BEFORE INSERT ON Game_Releases
FOR EACH ROW
BEGIN
    INSERT INTO Global_Game_Sales (game_id, console_id, sales)
    VALUES (NEW.game_id, NEW.console_id, 0);
END; //

-- Insert global sales entry whenever a console release is inserted in the database
CREATE TRIGGER new_global_console_entry
BEFORE INSERT ON Consoles
FOR EACH ROW
BEGIN
    INSERT INTO Global_Console_Sales (console_id, sales)
    VALUES (NEW.console_id, 0);
END; //

-- Calculate global game sales after changes to regional game sales
CREATE TRIGGER calculate_global_game_sales_insert
AFTER INSERT ON Regional_Game_Sales
FOR EACH ROW
BEGIN
    UPDATE Global_Game_Sales
    SET sales = ( 
        SELECT SUM(sales)
        FROM Regional_Game_Sales
        WHERE game_id = NEW.game_id AND console_id = NEW.console_id )
    WHERE game_id = NEW.game_id AND console_id = NEW.console_id;
END; //
CREATE TRIGGER calculate_global_game_sales_update
AFTER UPDATE ON Regional_Game_Sales
FOR EACH ROW
BEGIN
    UPDATE Global_Game_Sales
    SET sales = ( 
        SELECT SUM(sales)
        FROM Regional_Game_Sales
        WHERE game_id = NEW.game_id AND console_id = NEW.console_id )
    WHERE game_id = NEW.game_id AND console_id = NEW.console_id;
END; //
CREATE TRIGGER calculate_global_game_sales_delete
AFTER DELETE ON Regional_Game_Sales
FOR EACH ROW
BEGIN
    UPDATE Global_Game_Sales
    SET sales = ( 
        SELECT IFNULL(SUM(sales), 0)
        FROM Regional_Game_Sales
        WHERE game_id = OLD.game_id AND console_id = OLD.console_id )
    WHERE game_id = OLD.game_id AND console_id = OLD.console_id;
END; //

-- Calculate global console sales after changes to regional console sales
CREATE TRIGGER calculate_global_console_sales_insert
AFTER INSERT ON Regional_Console_Sales
FOR EACH ROW
BEGIN
    UPDATE Global_Console_Sales
    SET sales = (
        SELECT SUM(sales)
        FROM Regional_Console_Sales
        WHERE console_id = NEW.console_id )
    WHERE console_id = NEW.console_id;
END; //
CREATE TRIGGER calculate_global_console_sales_update
AFTER UPDATE ON Regional_Console_Sales
FOR EACH ROW
BEGIN
    UPDATE Global_Console_Sales
    SET sales = (
        SELECT SUM(sales)
        FROM Regional_Console_Sales
        WHERE console_id = NEW.console_id )
    WHERE console_id = NEW.console_id;
END; //
CREATE TRIGGER calculate_global_console_sales_delete
AFTER DELETE ON Regional_Console_Sales
FOR EACH ROW
BEGIN
    UPDATE Global_Console_Sales
    SET sales = (
        SELECT IFNULL(SUM(sales), 0)
        FROM Regional_Console_Sales
        WHERE console_id = OLD.console_id )
    WHERE console_id = OLD.console_id;
END; //

DELIMITER ;