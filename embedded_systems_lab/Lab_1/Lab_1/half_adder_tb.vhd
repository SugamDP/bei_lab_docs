LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY half_adder_tb IS
END half_adder_tb;
 
ARCHITECTURE behavior OF half_adder_tb IS 
 
    COMPONENT half_adder
    PORT(
         x : IN  std_logic;
         y : IN  std_logic;
         sum : OUT  std_logic;
         carry : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal x : std_logic := '0';
   signal y : std_logic := '0';

 	--Outputs
   signal sum : std_logic;
   signal carry : std_logic;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: half_adder PORT MAP (
          x => x,
          y => y,
          sum => sum,
          carry => carry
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
