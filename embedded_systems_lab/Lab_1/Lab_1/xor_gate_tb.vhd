LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY xor_gate_tb IS
END xor_gate_tb;

ARCHITECTURE behavior OF xor_gate_tb IS 

    -- Component Declaration for the Unit Under Test (UUT)
    COMPONENT xor_gate
    PORT(
         x : IN  std_logic;
         y : IN  std_logic;
         z : OUT std_logic
        );
    END COMPONENT;

    -- Inputs
    signal x : std_logic := '0';
    signal y : std_logic := '0';

    -- Output
    signal z : std_logic;

BEGIN

    -- Instantiate the Unit Under Test (UUT)
    uut: xor_gate PORT MAP (
          x => x,
          y => y,
          z => z
        );

    -- Stimulus process: test all 4 input combinations
    stim_proc: process
    begin
        -- x=0, y=0
        x <= '0'; y <= '0'; wait for 10 ns;

        -- x=0, y=1
        x <= '0'; y <= '1'; wait for 10 ns;

        -- x=1, y=0
        x <= '1'; y <= '0'; wait for 10 ns;

        -- x=1, y=1
        x <= '1'; y <= '1'; wait for 10 ns;

        wait; -- end simulation
    end process;

END behavior;
