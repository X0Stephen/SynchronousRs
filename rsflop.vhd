-- -----------------------------------------
-- Template for RSflop Exercise
-- -----------------------------------------
-- (c) ALSE
--
-- Modify only the last statement

Library IEEE;
    use IEEE.std_logic_1164.all;

Entity RSflop is
  port (  Reset : in  std_logic;
          Clock : in  std_logic;
          R     : in  std_logic;
          S     : in  std_logic;
          Q     : out std_logic  );
end entity RSflop;


Architecture RTL of RSflop is

  signal Di, Qi : std_logic;

begin

  Q <= Qi;

  -- This is the D Flip Flop : Clock, async Reset, Di -> Qi
  process(Clock, Reset)
  begin
    if Reset = '1' then
      Qi <= '0';
    elsif rising_edge(Clock) then
      Qi <= Di;
    end if;
  end process;

  -- Do NOT modify anything above this line.

  -- Write BELOW your logic Equation (using: Qi, R, S) :
  -- Hint. VHDL Logic operators are : or, and, not, xor

  -- >>>>>>

  Di <= ???;

  -- <<<<<<<



end architecture RTL;