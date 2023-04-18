-- -----------------------------------------
-- Self-Verifying Testbench for RSflop
-- -----------------------------------------
-- (c) 2006 - ALSE

Library IEEE;
    use IEEE.std_logic_1164.all;

Entity RSflop_tb is end;

architecture Bench of RSflop_tb is

  constant Period : time := 100 ns;  -- 10 MHz
  signal Clock : std_logic := '0';
  signal Reset : std_logic;
  signal R     : std_logic;
  signal S     : std_logic;
  signal Q     : std_logic;

  signal Running : boolean;
  signal OK      : boolean;

begin

  -- Clock and Reset generation
  Clock <= not Clock after Period / 2 when Running else '0';
  Reset <= '1', '0'  after Period * 3;

  -- RSflop Instantiation
  UUT : entity work.RSflop(RTL)
    port map ( Clock => Clock,
               Reset => Reset,
               R     => R,
               S     => S,
               Q     => Q   );

  -- Generates the stimuli and checks the outputs
  process
  begin
    S <= '0';
    R <= '0';
    Running <= true;
    OK <= true;

    wait for Period;
    -- Reset still active
    if Q /= '0' then OK <= false; end if;

    wait until falling_edge(Clock);
    S <= '1';
    wait until falling_edge(Clock);
    -- Reset still active
    if Q /= '0' then OK <= false; report "Not the expected output. 1." severity error; end if;
    wait until falling_edge(Clock);
    if Q /= '1' then OK <= false; report "Not the expected output. 2." severity error; end if;
    R <= '1';
    wait until falling_edge(Clock);
    if Q /= '1' then OK <= false; report "Not the expected output. 3." severity error; end if;
    S <= '0';
    R <= '0';
    wait until falling_edge(Clock);
    if Q /= '1' then OK <= false; report "Not the expected output. 4." severity error; end if;
    R <= '1';
    wait until falling_edge(Clock);
    if Q /= '0' then OK <= false; report "Not the expected output. 5." severity error; end if;
    wait until falling_edge(Clock);
    if Q /= '0' then OK <= false; report "Not the expected output. 6." severity error; end if;
    R <= '0';
    wait until falling_edge(Clock);
    if Q /= '0' then OK <= false; report "Not the expected output. 7." severity error; end if;
    S <= '1';
    R <= '1';
    wait until falling_edge(Clock);
    if Q /= '0' then OK <= false; report "Not the expected output. 8." severity error; end if;

    Running <= false;  -- Stop the clock
    if OK then
      report LF & "End of Simulation : no error detected. Well done !";
    else
      report LF & "Some error(s) was/were detected. You must modify your code !" & LF &
             "(Check where OK becomes false).";
    end if;
      wait;
  end process;

end architecture Bench;