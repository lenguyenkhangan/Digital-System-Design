-- ============================================================================
--  DSD Lab 2 - Experiment 6 (VHDL exercise) : BCD counter in VHDL
--  Drop-in replacement for the Verilog bcd_counter of Experiment 4.
--  Same ports, same behaviour: async active-low reset, synchronous clear,
--  counts 0..MAX when en = '1', co = en AND (q = MAX).
-- ============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bcd_counter_vhd is
  generic (MAX : natural := 9);
  port (clk   : in  std_logic;
        rst_n : in  std_logic;
        clr   : in  std_logic;
        en    : in  std_logic;
        q     : out std_logic_vector(3 downto 0);
        co    : out std_logic);
end entity bcd_counter_vhd;

architecture rtl of bcd_counter_vhd is
  signal cnt : unsigned(3 downto 0);
begin
  -- Clocked process: async reset first, then rising_edge(clk)
  process (clk, rst_n)
  begin
    if rst_n = '0' then
      cnt <= (others => '0');
    elsif rising_edge(clk) then
      if clr = '1' then
        cnt <= (others => '0');
      elsif en = '1' then
        if cnt = MAX then
          cnt <= (others => '0');
        else
          cnt <= cnt + 1;
        end if;
      end if;
    end if;
  end process;

  -- Outputs: q from cnt, co = '1' when en = '1' and cnt = MAX
  q  <= std_logic_vector(cnt);
  co <= '1' when (en = '1' and cnt = MAX) else '0';
end architecture rtl;
