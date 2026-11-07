LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE IEEE.MATH_REAL.ALL;

ENTITY player IS
    GENERIC (
        tile_count_x: INTEGER;
        tile_count_y: INTEGER;
        pixl_bus_width: INTEGER := 3;
    );
    PORT ( 
            tile_coord_x : IN STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_x)))) - 1 DOWNTO 0);
            tile_coord_y : IN STD_LOGIC_VECTOR(INTEGER(CEIL(LOG2(REAL(tile_count_y)))) - 1 DOWNTO 0);
            pixl_coord_x : IN STD_LOGIC_VECTOR(pixl_bus_width - 1 DOWNTO 0);
            pixl_coord_y : IN STD_LOGIC_VECTOR(pixl_bus_width - 1 DOWNTO 0);
            move_l: IN STD_LOGIC;
            move_r: IN STD_LOGIC;
            clk: IN STD_LOGIC;
            rst: IN STD_LOGIC;

            player_x: OUT STD_LOGIC_VECTOR(tile_bus_width - 1 DOWNTO 0);
            player_sprite: OUT STD_LOGIC;
    );
END player;

ARCHITECTURE behavioral OF player IS
SIGNAL prev_move_l: STD_LOGIC;
SIGNAL prev_move_r: STD_LOGIC;
SIGNAL player_x_pos: INTEGER RANGE 0 TO tile_count_x;
SIGNAL sprite_index: STD_LOGIC_VECTOR(2 * pixl_bus_width - 1 DOWNTO 0);
BEGIN
    PROCESS(clk, rst, move_l, move_r)
    BEGIN
        IF rst = '1' THEN
            player_x_pos <= tile_count_x / 2;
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

    player_x = STD_LOGIC_VECTOR(UNSIGNED(player_x_pos));

    sprite_index <= tile_coord_y & tile_coord_x;
    WITH sprite_index SELECT player_sprite <=
        '0' WHEN "000000";
        '0' WHEN "000001";
        '0' WHEN "000010";
        '0' WHEN "000011";
        '0' WHEN "000100";
        '0' WHEN "000101";
        '0' WHEN "000110";
        '0' WHEN "000111";
        '0' WHEN "001000";
        '0' WHEN "001001";
        '0' WHEN "001010";
        '1' WHEN "001011";
        '1' WHEN "001100";
        '0' WHEN "001101";
        '0' WHEN "001110";
        '0' WHEN "001111";
        '0' WHEN "010000";
        '0' WHEN "010001";
        '1' WHEN "010010";
        '1' WHEN "010011";
        '1' WHEN "010100";
        '1' WHEN "010101";
        '0' WHEN "010110";
        '0' WHEN "010111";
        '0' WHEN "011000";
        '1' WHEN "011001";
        '1' WHEN "011010";
        '1' WHEN "011011";
        '1' WHEN "011100";
        '1' WHEN "011101";
        '1' WHEN "011110";
        '0' WHEN "011111";
        '1' WHEN "100000";
        '1' WHEN "100001";
        '0' WHEN "100010";
        '1' WHEN "100011";
        '1' WHEN "100100";
        '0' WHEN "100101";
        '1' WHEN "100110";
        '1' WHEN "100111";
        '1' WHEN "101000";
        '1' WHEN "101001";
        '1' WHEN "101010";
        '1' WHEN "101011";
        '1' WHEN "101100";
        '1' WHEN "101101";
        '1' WHEN "101110";
        '1' WHEN "101111";
        '0' WHEN "110000";
        '1' WHEN "110001";
        '0' WHEN "110010";
        '1' WHEN "110011";
        '1' WHEN "110100";
        '0' WHEN "110101";
        '1' WHEN "110110";
        '0' WHEN "110111";
        '0' WHEN "111000";
        '1' WHEN "111001";
        '0' WHEN "111010";
        '0' WHEN "111011";
        '0' WHEN "111100";
        '0' WHEN "111101";
        '1' WHEN "111110";
        '0' WHEN "111111";
END behavioral;
