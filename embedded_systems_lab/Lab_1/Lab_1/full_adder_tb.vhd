LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY full_adder_tb IS
END full_adder_tb;

ARCHITECTURE behavior OF full_adder_tb IS 

    -- Component Declaration
    COMPONENT full_adder
    PORT(
         x : IN  std_logic;
         y : IN  std_logic;
         z : IN  std_logic;
         s : OUT  std_logic;
         c : OUT  std_logic
        );
    END COMPONENT;

    -- Inputs
    signal x : std_logic := '0';
    signal y : std_logic := '0';
    signal z : std_logic := '0';

    -- Outputs
    signal s : std_logic;
    signal c : std_logic;

BEGIN

    -- Instantiate the Unit Under Test (UUT)
    uut: full_adder PORT MAP (
          x => x,
          y => y,
          z => z,
          s => s,
          c => c
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- All 8 input combinations
        x <= '0'; y <= '0'; z <= '0'; wait for 10 ns;
        x <= '0'; y <= '0'; z <= '1'; wait for 10 ns;
        x <= '0'; y <= '1'; z <= '0'; wait for 10 ns;
        x <= '0'; y <= '1'; z <= '1'; wait for 10 ns;
        x <= '1'; y <= '0'; z <= '0'; wait for 10 ns;
        x <= '1'; y <= '0'; z <= '1'; wait for 10 ns;
        x <= '1'; y <= '1'; z <= '0'; wait for 10 ns;
        x <= '1'; y <= '1'; z <= '1'; wait for 10 ns;

        wait; -- stop simulation
    end process;

END;
