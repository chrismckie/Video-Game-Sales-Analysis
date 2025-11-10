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