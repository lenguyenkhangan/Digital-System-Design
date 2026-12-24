-- Experiment 6, part B (ModelSim, VHDL-93): four real VHDL counters in the same
-- cascade as in lab2_ex6.v replay trace.txt, which was written by tb_ex6_top.v.
-- It also compares hex7seg_vhd with hex.txt, written by the Verilog hex7seg.
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
library std;  use std.textio.all;
entity tb_bcd_trace is end entity;
architecture sim of tb_bcd_trace is
  signal clk, rst_n, clr, en : std_logic := '0';
  signal s0, s1, m0, m1, h : std_logic_vector(3 downto 0) := "0000";
  signal c0, c1, c2, c3 : std_logic;
  signal seg : std_logic_vector(6 downto 0);
begin
  u_s0 : entity work.bcd_counter_vhd generic map (MAX => 9) port map (clk, rst_n, clr, en, s0, c0);
  u_s1 : entity work.bcd_counter_vhd generic map (MAX => 5) port map (clk, rst_n, clr, c0, s1, c1);
  u_m0 : entity work.bcd_counter_vhd generic map (MAX => 9) port map (clk, rst_n, clr, c1, m0, c2);
  u_m1 : entity work.bcd_counter_vhd generic map (MAX => 5) port map (clk, rst_n, clr, c2, m1, c3);
  dec  : entity work.hex7seg_vhd port map (h, seg);
  process
    file f : text open read_mode is "trace.txt";
    file g : text open read_mode is "hex.txt";
    variable l : line; variable r, c, e, co : bit; variable q : bit_vector(15 downto 0);
    variable sg : bit_vector(6 downto 0); variable n, errors, wraps : integer := 0;
  begin
    while not endfile(f) loop
      readline(f, l); read(l, r); read(l, c); read(l, e); read(l, q); read(l, co);
      rst_n <= to_stdulogic(r); clr <= to_stdulogic(c); en <= to_stdulogic(e);
      wait for 10 ns; clk <= '0'; wait for 10 ns;      -- inputs and outputs are stable now
      if (m1 & m0 & s1 & s0) /= to_stdlogicvector(q) or c3 /= to_stdulogic(co) then errors := errors + 1; end if;
      if c3 = '1' then wraps := wraps + 1; end if;
      n := n + 1;
      clk <= '1'; wait for 0 ns;                      -- next inputs come just after the edge
    end loop;
    report "trace replayed: " & integer'image(n) & " clocks, 59:59 wraps = " & integer'image(wraps)
         & ", differences = " & integer'image(errors);
    for i in 0 to 15 loop
      h <= std_logic_vector(to_unsigned(i, 4)); readline(g, l); read(l, sg); wait for 5 ns;
      if seg /= to_stdlogicvector(sg) then errors := errors + 1; end if;
    end loop;
    report "hex7seg_vhd compared with hex7seg for 16 inputs";
    if errors = 0 then report "RESULT part B: 0 errors -> PASS"; else report "RESULT part B: FAIL"; end if;
    wait;
  end process;
end architecture;
