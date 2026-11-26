LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE IEEE.MATH_REAL.ALL;

ENTITY enemy_manager IS
    GENERIC (
    GENERIC (
        tile_count_x: INTEGER;
        tile_count_y: INTEGER;
        pixl_bus_width: INTEGER := 3;
    );
    PORT ( 
            pixl_coord_x : IN STD_LOGIC_VECTOR(pixl_bus_width - 1 DOWNTO 0);
            pixl_coord_y : IN STD_LOGIC_VECTOR(pixl_bus_width - 1 DOWNTO 0);

            player_bullet_x: IN STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_x + 1)))) - 1 DOWNTO 0);
            player_bullet_y: IN STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_x + 1)))) - 1 DOWNTO 0);
            player_bullet_alive: IN STD_LOGIC;

            update: IN STD_LOGIC;

            clk: IN STD_LOGIC;
            rst: IN STD_LOGIC;

            enemy_sprite: OUT STD_LOGIC;
            player_win: OUT STD_LOGIC;
    );
END enemy_manager;

ARCHITECTURE behavioral OF enemy_manager IS
    TYPE alive_array_t IS ARRAY (tile_count_y - 3 DOWNTO 0) OF STD_LOGIC_VECTOR(tile_count_x - 2 DOWNTO 0);
    SIGNAL position: UNSIGNED(0 DOWNTO 0);
    SIGNAL alive: alive_array_t;
    SIGNAL enable_updates: STD_LOGIC;
    SIGNAL x_counter: UNSIGNED(INTEGER(CEIL(LOG2(REAL(tile_count_x - 2 + 1)))) - 1 DOWNTO 0);
    SIGNAL y_counter: UNSIGNED(INTEGER(CEIL(LOG2(REAL(tile_count_y - 3 + 1)))) - 1 DOWNTO 0);
    SIGNAL sprite_color: STD_LOGIC_VECTOR;
BEGIN
    PROCESS(clk, rst) IS
    BEGIN
        IF rst = '1' THEN
            FOR i IN 0 TO alive'LENGTH LOOP
                FOR j IN 0 TO alive(0)'LENGTH LOOP
                    alive(i)(j) <= '1';
                END LOOP;
                enable_updates <= '0';
                x_counter <= UNSIGNED(tile_count_x - 2, x_counter'LENGTH);
                y_counter <= UNSIGNED(tile_count_y - 3, y_counter'LENGTH);
            END LOOP;
        ELSE
            IF RISING_EDGE(clk) THEN
                IF update = '1' THEN
                    position <= 1 - position;
                    enable_updates <= '1';
                END IF;

                IF enable_updates = '1' THEN
                    IF player_bullet_x = SHIFT_LEFT(x_counter, 1) + position + (y_counter MOD 2) AND player_bullet_y <= (tile_count_y - 2) THEN
                        alive(player_bullet_y)(player_bullet_x) <= '0';
                    END IF;

                    IF y_counter = 0 THEN
                        enable_updates <= '0';
                        y_counter <= UNSIGNED(tile_count_y - 3, y_counter'LENGTH);
                    ELSE
                        IF x_counter = 0 THEN
                            x_counter <= UNSIGNED(tile_count_x - 2, x_counter'LENGTH);
                            y_counter <= y_counter - 1;
                        END IF;
                    END IF;
                END IF;
            END IF;
        END IF;
    END PROCESS;
END ARCHITECTURE;
