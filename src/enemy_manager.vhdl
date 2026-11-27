LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE IEEE.MATH_REAL.ALL;

ENTITY enemy_manager IS
    GENERIC (
        tile_count_x: INTEGER;
        tile_count_y: INTEGER;
        pixl_bus_width: INTEGER := 3
    );
    PORT ( 
            tile_coord_x: IN STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_x + 1)))) - 1 DOWNTO 0);
            tile_coord_y: IN STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_y + 1)))) - 1 DOWNTO 0);
            pixl_coord_x : IN STD_LOGIC_VECTOR(pixl_bus_width - 1 DOWNTO 0);
            pixl_coord_y : IN STD_LOGIC_VECTOR(pixl_bus_width - 1 DOWNTO 0);

            player_bullet_x: IN STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_x + 1)))) - 1 DOWNTO 0);
            player_bullet_y: IN STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_y + 1)))) - 1 DOWNTO 0);
            player_bullet_alive: IN STD_LOGIC;

            update: IN STD_LOGIC;

            clk: IN STD_LOGIC;
            rst: IN STD_LOGIC;

            enemy_sprite: OUT STD_LOGIC;
            player_win: OUT STD_LOGIC
    );
END enemy_manager;

ARCHITECTURE behavioral OF enemy_manager IS
    CONSTANT enemy_cols: INTEGER := (tile_count_x - 2) / 2;
    CONSTANT enemy_rows: INTEGER := tile_count_y - 5;
    TYPE alive_array_t IS ARRAY (enemy_rows - 1 DOWNTO 0) OF STD_LOGIC_VECTOR(enemy_cols - 1 DOWNTO 0);
    SIGNAL position: UNSIGNED(1 DOWNTO 0);
    SIGNAL alive: alive_array_t;
    SIGNAL enable_updates: STD_LOGIC;
    SIGNAL x_counter: UNSIGNED(INTEGER(CEIL(LOG2(REAL(enemy_cols + 1)))) - 1 DOWNTO 0);
    SIGNAL y_counter: UNSIGNED(INTEGER(CEIL(LOG2(REAL(enemy_rows + 1)))) - 1 DOWNTO 0);
    SIGNAL sprite_color: STD_LOGIC_VECTOR;

    SIGNAL is_moving_left: STD_LOGIC;

    SIGNAL hits_checkerboard: STD_LOGIC;
    SIGNAL is_within_h_bounds: STD_LOGIC;
    SIGNAL is_within_v_bounds: STD_LOGIC;
BEGIN
    PROCESS(clk, rst) IS
    BEGIN
        IF rst = '1' THEN
            FOR i IN 0 TO alive'LENGTH LOOP
                FOR j IN 0 TO alive(0)'LENGTH LOOP
                    alive(i)(j) <= '1';
                END LOOP;
                enable_updates <= '0';
                x_counter <= UNSIGNED(enemy_cols, x_counter'LENGTH);
                y_counter <= UNSIGNED(enemy_rows, y_counter'LENGTH);
                position <= "00";
                is_moving_left <= '0';
            END LOOP;
        ELSE
            IF RISING_EDGE(clk) THEN
                IF update = '1' THEN
                    IF position = 2 - (tile_count_x MOD 2) THEN
                        is_moving_left <= '1';
                        position <= position - 1;
                    ELSIF position = 0 THEN
                        is_moving_left <= '0';
                        position <= position + 1;
                    ELSE
                        IF is_moving_left = '1' THEN
                            position <= position - 1;
                        ELSE
                            position <= position + 1;
                        END IF;
                    END IF;
                    enable_updates <= '1';
                END IF;

                IF enable_updates = '1' THEN
                    -- IF player_bullet_x = SHIFT_LEFT(x_counter, 1) + position + (y_counter MOD 2) AND player_bullet_y <= (tile_count_y - 2) THEN
                    --     alive(player_bullet_y)(player_bullet_x) <= '0';
                    -- END IF;

                    IF y_counter = 0 THEN
                        enable_updates <= '0';
                        y_counter <= UNSIGNED(enemy_rows, y_counter'LENGTH);
                    ELSE
                        IF x_counter = 0 THEN
                            x_counter <= UNSIGNED(enemy_cols, x_counter'LENGTH);
                            y_counter <= y_counter - 1;
                        END IF;
                    END IF;
                END IF;
            END IF;
        END IF;
    END PROCESS;

    hits_checkerboard <= '1' WHEN ((tile_coord_x MOD 2) XOR (tile_coord_y MOD 2) XOR position) = '1' ELSE
                         '0';
    is_within_h_bounds <= '1' WHEN (tile_coord_x >= position) AND (tile_coord_x < (tile_count_x + (tile_count_x MOD 2) - 2 + position )) ELSE
                          '0';
    is_within_v_bounds <= '1' WHEN (tile_coord_y >= 1) AND (tile_coord_y < (tile_count_y - 4)) ELSE
                          '0';

    sprite: ENTITY work.enemy_sprite_generator
        GENERIC MAP (
            pixl_bus_width => pixel_bus_width
        )
        PORT MAP ( 
            pixl_coord_x => pixl_coord_x,
            pixl_coord_y => pixl_coord_y,
            enemy_sprite => sprite_color
        );
END ARCHITECTURE;
