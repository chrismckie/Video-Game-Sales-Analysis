--Create database
CREATE DATABASE GameSales;

-- Games(game_id, game_name, genre, publisher)
CREATE TABLE Games (
    game_id INT PRIMARY KEY, 
    game_name VARCHAR(255) NOT NULL,
    genre VARCHAR(50),
    publisher VARCHAR(100)
);

-- Consoles(console_id, console_name, developer, generation)
CREATE TABLE Consoles (
    console_id VARCHAR(50) PRIMARY KEY,
    console_name VARCHAR(255) NOT NULL,
    developer VARCHAR(100),
    generation INT
);

-- Game_Releases(game_id, console_id, release_year)
CREATE TABLE Game_Releases (
    game_id INT,
    console_id VARCHAR(50),
    release_year INT,
    PRIMARY KEY (game_id, console_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    FOREIGN KEY (console_id) REFERENCES Consoles(console_id) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    INDEX idx_game_id (game_id),
    INDEX idx_console_id (console_id),
    INDEX idx_release_year (release_year)
);

-- Global_Game_Sales(game_id, console_id, sales, rank)
CREATE TABLE Global_Game_Sales (
    game_id INT,
    console_id VARCHAR(50), 
    sales DECIMAL(10, 2),
    sales_rank INT,
    PRIMARY KEY (game_id, console_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    FOREIGN KEY (console_id) REFERENCES Consoles(console_id) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

-- Regional_Game_Sales(game_id, console_id, region, sales)
CREATE TABLE Regional_Game_Sales (
    game_id INT,
    console_id VARCHAR(50),
    region VARCHAR(50),
    sales DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (game_id, console_id, region),
    FOREIGN KEY (game_id) REFERENCES Games(game_id) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    FOREIGN KEY (console_id) REFERENCES Consoles(console_id) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    INDEX idx_region (region),
    INDEX idx_game_id_region (game_id, region)
);

-- Global_Console_Sales(console_id, sales, rank)
CREATE TABLE Global_Console_Sales (
    console_id VARCHAR(50),
    sales DECIMAL(10, 2),
    sakes_rank INT,
    PRIMARY KEY (console_id),
    FOREIGN KEY (console_id) REFERENCES Consoles(console_id) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

-- Regional_Console_Sales(console_id, region, sales)
CREATE TABLE Regional_Console_Sales (
    console_id VARCHAR(50),
    region VARCHAR(50),
    sales DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (console_id, region),
    FOREIGN KEY (console_id) REFERENCES Consoles(console_id) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,
    INDEX idx_console_id_region (console_id, region)
);