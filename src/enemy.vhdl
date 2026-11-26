LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE IEEE.MATH_REAL.ALL;

ENTITY enemy IS
    GENERIC (
        tile_count_x: INTEGER;
        tile_count_y: INTEGER;
        pixl_bus_width: INTEGER := 3;
        initial_x: INTEGER;
        initial_y: INTEGER;
    );
    PORT ( 
            pixl_coord_x : IN STD_LOGIC_VECTOR(pixl_bus_width - 1 DOWNTO 0);
            pixl_coord_y : IN STD_LOGIC_VECTOR(pixl_bus_width - 1 DOWNTO 0);

            clk: IN STD_LOGIC;
            rst: IN STD_LOGIC;

            enemy_x: OUT STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_x))))- 1 DOWNTO 0);
            enemy_y: OUT STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_y))))- 1 DOWNTO 0);
            enemy_sprite: OUT STD_LOGIC;
    );
END enemy;

ARCHITECTURE behavioral OF enemy IS
SIGNAL alive: STD_LOGIC;
SIGNAL enemy_x_pos: INTEGER RANGE 0 TO tile_count_x;
SIGNAL enemy_y_pos: INTEGER RANGE 0 TO tile_count_y;
SIGNAL sprite_index: STD_LOGIC_VECTOR(2 * pixl_bus_width - 1 DOWNTO 0);
SIGNAL sprite_color: STD_LOGIC;
BEGIN
    PROCESS(clk, rst, move_l, move_r)
    BEGIN
        IF rst = '1' THEN
            enemy_x_pos <= initial_x;
            enemy_y_pos <= initial_y;
            alive = '1';
        ELSE
            IF RISING_EDGE(clk) THEN
                IF (move_l = '1' AND prev_move_l = '0') THEN
                    IF player_x_pos /= 0 THEN
                        player_x_pos <= player_x_pos - 1;
                    END IF;
                END IF;

                IF (move_r = '1' AND prev_move_r = '0') THEN
                    IF player_x_pos /= tile_count_x THEN
                        player_x_pos <= player_x_pos + 1;
                    END IF;
                END IF;

                prev_move_l <= move_l;
                prev_move_r <= move_r;
            END IF;
        END IF;
    END PROCESS;

    enemy_x = STD_LOGIC_VECTOR(UNSIGNED(enemy_x_pos));
    enemy_y = STD_LOGIC_VECTOR(UNSIGNED(enemy_y_pos));

    sprite_index <= tile_coord_y & tile_coord_x;
    WITH sprite_index SELECT sprite_color <=
        '0' WHEN "000000";
        '1' WHEN "000001";
        '0' WHEN "000010";
        '0' WHEN "000011";
        '0' WHEN "000100";
        '0' WHEN "000101";
        '1' WHEN "000110";
        '0' WHEN "000111";
        '0' WHEN "001000";
        '0' WHEN "001001";
        '1' WHEN "001010";
        '0' WHEN "001011";
        '0' WHEN "001100";
        '1' WHEN "001101";
        '0' WHEN "001110";
        '0' WHEN "001111";
        '0' WHEN "010000";
        '1' WHEN "010001";
        '1' WHEN "010010";
        '1' WHEN "010011";
        '1' WHEN "010100";
        '1' WHEN "010101";
        '1' WHEN "010110";
        '0' WHEN "010111";
        '1' WHEN "011000";
        '1' WHEN "011001";
        '0' WHEN "011010";
        '1' WHEN "011011";
        '1' WHEN "011100";
        '0' WHEN "011101";
        '1' WHEN "011110";
        '1' WHEN "011111";
        '1' WHEN "100000";
        '1' WHEN "100001";
        '1' WHEN "100010";
        '1' WHEN "100011";
        '1' WHEN "100100";
        '1' WHEN "100101";
        '1' WHEN "100110";
        '1' WHEN "100111";
        '1' WHEN "101000";
        '0' WHEN "101001";
        '0' WHEN "101010";
        '0' WHEN "101011";
        '0' WHEN "101100";
        '0' WHEN "101101";
        '0' WHEN "101110";
        '1' WHEN "101111";
        '0' WHEN "110000";
        '1' WHEN "110001";
        '1' WHEN "110010";
        '0' WHEN "110011";
        '0' WHEN "110100";
        '1' WHEN "110101";
        '1' WHEN "110110";
        '0' WHEN "110111";
        '0' WHEN "111000";
        '0' WHEN "111001";
        '0' WHEN "111010";
        '0' WHEN "111011";
        '0' WHEN "111100";
        '0' WHEN "111101";
        '0' WHEN "111110";
        '0' WHEN others;
    enemy_sprite <= sprite_color AND alive;
END behavioral;
