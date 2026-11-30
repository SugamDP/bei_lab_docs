LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY four_bit_adder_subtractor_tb IS
END four_bit_adder_subtractor_tb;

ARCHITECTURE behavior OF four_bit_adder_subtractor_tb IS 

    -- Component Declaration for the Unit Under Test (UUT)
    COMPONENT four_bit_adder_subtractor
    PORT(
         a0 : IN  std_logic;
         a1 : IN  std_logic;
         a2 : IN  std_logic;
         a3 : IN  std_logic;
         b0 : IN  std_logic;
         b1 : IN  std_logic;
         b2 : IN  std_logic;
         b3 : IN  std_logic;
         k  : IN  std_logic;  -- 0=add, 1=subtract
         s0 : OUT std_logic;
         s1 : OUT std_logic;
         s2 : OUT std_logic;
         s3 : OUT std_logic;
         c  : OUT std_logic
        );
    END COMPONENT;

    -- Inputs
    signal a0, a1, a2, a3 : std_logic := '0';
    signal b0, b1, b2, b3 : std_logic := '0';
    signal k : std_logic := '0';

    -- Outputs
    signal s0, s1, s2, s3 : std_logic;
    signal c : std_logic;

BEGIN

    -- Instantiate the Unit Under Test (UUT)
    uut: four_bit_adder_subtractor PORT MAP (
          a0 => a0, a1 => a1, a2 => a2, a3 => a3,
          b0 => b0, b1 => b1, b2 => b2, b3 => b3,
          k  => k,
          s0 => s0, s1 => s1, s2 => s2, s3 => s3,
          c  => c
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Addition examples (k=0)
        k <= '0';  -- add
        -- 3 + 2 = 5
        a3 <= '0'; a2 <= '0'; a1 <= '1'; a0 <= '1'; -- 3
        b3 <= '0'; b2 <= '0'; b1 <= '1'; b0 <= '0'; -- 2
        wait for 20 ns;

        -- 7 + 1 = 8
        a3 <= '0'; a2 <= '1'; a1 <= '1'; a0 <= '1'; -- 7
        b3 <= '0'; b2 <= '0'; b1 <= '0'; b0 <= '1'; -- 1
        wait for 20 ns;

        -- Subtraction examples (k=1)
        k <= '1';  -- subtract
        -- 5 - 3 = 2
        a3 <= '0'; a2 <= '1'; a1 <= '0'; a0 <= '1'; -- 5
        b3 <= '0'; b2 <= '0'; b1 <= '1'; b0 <= '1'; -- 3
        wait for 20 ns;

        -- 8 - 7 = 1
        a3 <= '1'; a2 <= '0'; a1 <= '0'; a0 <= '0'; -- 8
        b3 <= '0'; b2 <= '1'; b1 <= '1'; b0 <= '1'; -- 7
        wait for 20 ns;

        wait; -- end simulation
    end process;

END behavior;
