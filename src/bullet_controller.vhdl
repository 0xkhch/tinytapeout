library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.types.all;

entity bullet_controller is
    port (
        clk : in std_logic;
        rst_n : in std_logic;
        shoot : in std_logic;
        pl_x : in unsigned(4 downto 0);
        en_bullets_out : out bullet_array_t(0 to en_bullet_count - 1);
        pl_bullets_out : out bullet_array_t(0 to pl_bullet_count - 1)
    );
end bullet_controller;

architecture Behavioral of bullet_controller is
    signal en_bullets : bullet_array_t(0 to en_bullet_count - 1);
    signal pl_bullets : bullet_array_t(0 to pl_bullet_count - 1);
    signal cnt : unsigned(9 downto 0) := (others => '0');
    signal bullet_tick : std_logic := '0';
begin

    process (clk, rst_n) is
    begin
        if rst_n = '0' then
            cnt <= (others => '0');
        elsif rising_edge(clk) then
            cnt <= cnt + 1;
        end if;
    end process;

    bullet_tick <= '1' when cnt = 0 else
                   '0';

    process (clk, rst_n)
    begin
        if rst_n = '0' then
            for i in 0 to en_bullet_count - 1 loop
                en_bullets(i).x <= (others => '0');
                en_bullets(i).y <= (others => '0');
                en_bullets(i).active <= '0';
            end loop;

            for i in 0 to pl_bullet_count - 1 loop
                pl_bullets(i).x <= (others => '0');
                pl_bullets(i).y <= (others => '0');
                pl_bullets(i).active <= '0';
            end loop;

        elsif rising_edge(clk) then
            if bullet_tick = '1' then
                for i in 0 to en_bullet_count - 1 loop
                    if en_bullets(i).active = '1' then
                        en_bullets(i).y <= en_bullets(i).y + 1;
                        if en_bullets(i).y > 20 then
                            en_bullets(i).active <= '0';
                        end if;
                    end if;
                end loop;

                for i in 0 to pl_bullet_count - 1 loop
                    if pl_bullets(i).active = '1' then
                        if pl_bullets(i).y = 0 then
                            pl_bullets(i).active <= '0';
                        else
                            pl_bullets(i).y <= pl_bullets(i).y - 1;
                        end if;
                    end if;
                end loop;
            end if;

            if shoot = '1' then
                for i in 0 to pl_bullet_count - 1 loop
                    if pl_bullets(i).active = '0' then
                        pl_bullets(i).y <= to_unsigned(12, 6); -- not sure where to put it
                        pl_bullets(i).x <= pl_x;
                        pl_bullets(i).active <= '1';
                        exit;
                    end if;
                end loop;
            end if;
        end if;
    end process;
    en_bullets_out <= en_bullets;
    pl_bullets_out <= pl_bullets;
end Behavioral;