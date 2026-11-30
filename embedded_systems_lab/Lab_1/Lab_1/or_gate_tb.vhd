LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY or_gate_tb IS
END or_gate_tb;
 
ARCHITECTURE behavior OF or_gate_tb IS 
 
    COMPONENT or_gate
    PORT(
         x : IN  std_logic;
         y : IN  std_logic;
         z : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal x : std_logic := '0';
   signal y : std_logic := '0';

 	--Outputs
   signal z : std_logic;
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: or_gate PORT MAP (
          x => x,
          y => y,
          z => z
        );

   -- Stimulus process
   stim_proc: process
   begin		
      x <= '0'; y <= '0';
		wait for 10 ns;

		x <= '0'; y <= '1';
      wait for 10 ns;

      x <= '1'; y <= '0';
      wait for 10 ns;

      x <= '1'; y <= '1';
      wait for 10 ns;

      wait;
   end process;

END;
