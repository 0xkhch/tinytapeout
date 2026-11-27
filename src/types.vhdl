library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package types is
    type bullet_t is record
        x : unsigned(4 downto 0);
        y : unsigned(3 downto 0);
        active : std_logic;
    end record;
    type bullet_array_t is array (natural range <>) of bullet_t;
    signal en_bullet_count : integer := 1;
    signal pl_bullet_count : integer := 1;
end package types;