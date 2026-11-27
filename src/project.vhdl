library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.types.all;

entity tt_um_Leonel_Khaled_invaders is
    port (
        ui_in : in std_logic_vector(7 downto 0);
        uo_out : out std_logic_vector(7 downto 0);
        uio_in : in std_logic_vector(7 downto 0);
        uio_out : out std_logic_vector(7 downto 0);
        uio_oe : out std_logic_vector(7 downto 0);
        ena : in std_logic;
        clk : in std_logic;
        rst_n : in std_logic
    );
end tt_um_Leonel_Khaled_invaders;

architecture Behavioral of tt_um_Leonel_Khaled_invaders is
    component vga is
        port (
            clk : in std_logic;
            rst_n : in std_logic;
            tile_x : out unsigned(4 downto 0);
            tile_y : out unsigned(3 downto 0);
            hsync : out std_logic;
            vsync : out std_logic;
            hpos : out unsigned(9 downto 0);
            vpos : out unsigned(9 downto 0)
        );
    end component;

    component bullet_controller is
        port (
            clk : in std_logic;
            rst_n : in std_logic;
            shoot : in std_logic;
            pl_x : in unsigned(4 downto 0);
            en_bullets_out : out bullet_array_t(0 to en_bullet_count - 1);
            pl_bullets_out : out bullet_array_t(0 to pl_bullet_count - 1)
        );
    end component;

    signal hsync, vsync : std_logic;
    signal r, g, b : std_logic_vector(1 downto 0);
    signal tile_x : unsigned(4 downto 0);
    signal tile_y : unsigned(3 downto 0);
    signal hpos, vpos : unsigned(9 downto 0);

    signal en_bullets : bullet_array_t(0 to en_bullet_count - 1);
    signal pl_bullets : bullet_array_t(0 to pl_bullet_count - 1);
begin
    bullets : bullet_controller port map(
        clk => clk,
        rst_n => rst_n,
        shoot => ui_in(2),
        pl_x => to_unsigned(10, 5),
        en_bullets_out => en_bullets,
        pl_bullets_out => pl_bullets
    );

    display : vga port map(
        clk => clk,
        rst_n => rst_n,
        tile_x => tile_x,
        tile_y => tile_y,
        hsync => hsync,
        vsync => vsync,
        hpos => hpos,
        vpos => vpos
    );
    uo_out <= hsync & b(0) & g(0) & r(0) & vsync & b(1) & g(1) & r(1);
    uio_oe <= "00000000";
end Behavioral;