LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY two_bit_adder_tb IS
END two_bit_adder_tb;

ARCHITECTURE behavior OF two_bit_adder_tb IS 

    -- Component Declaration for the Unit Under Test (UUT)
    COMPONENT two_bit_adder
    PORT(
         a0    : IN  std_logic;
         a1    : IN  std_logic;
         b0    : IN  std_logic;
         b1    : IN  std_logic;
         s0    : OUT std_logic;
         s1    : OUT std_logic;
         carry : OUT std_logic
        );
    END COMPONENT;

    -- Inputs
    signal a0 : std_logic := '0';
    signal a1 : std_logic := '0';
    signal b0 : std_logic := '0';
    signal b1 : std_logic := '0';

    -- Outputs
    signal s0    : std_logic;
    signal s1    : std_logic;
    signal carry : std_logic;

BEGIN

    -- Instantiate the Unit Under Test (UUT)
    uut: two_bit_adder PORT MAP (
          a0 => a0,
          a1 => a1,
          b0 => b0,
          b1 => b1,
          s0 => s0,
          s1 => s1,
          carry => carry
        );

    -- Stimulus process: test all combinations (0-3 + 0-3)
    stim_proc: process
    begin
        -- a=00, b=00
        a1 <= '0'; a0 <= '0';
        b1 <= '0'; b0 <= '0';
        wait for 10 ns;

        -- a=00, b=01
        a1 <= '0'; a0 <= '0';
        b1 <= '0'; b0 <= '1';
        wait for 10 ns;

        -- a=00, b=10
        a1 <= '0'; a0 <= '0';
        b1 <= '1'; b0 <= '0';
        wait for 10 ns;

        -- a=00, b=11
        a1 <= '0'; a0 <= '0';
        b1 <= '1'; b0 <= '1';
        wait for 10 ns;

        -- a=01, b=00
        a1 <= '0'; a0 <= '1';
        b1 <= '0'; b0 <= '0';
        wait for 10 ns;

        -- a=01, b=01
        a1 <= '0'; a0 <= '1';
        b1 <= '0'; b0 <= '1';
        wait for 10 ns;

        -- a=01, b=10
        a1 <= '0'; a0 <= '1';
        b1 <= '1'; b0 <= '0';
        wait for 10 ns;

        -- a=01, b=11
        a1 <= '0'; a0 <= '1';
        b1 <= '1'; b0 <= '1';
        wait for 10 ns;

        -- a=10, b=00
        a1 <= '1'; a0 <= '0';
        b1 <= '0'; b0 <= '0';
        wait for 10 ns;

        -- a=10, b=01
        a1 <= '1'; a0 <= '0';
        b1 <= '0'; b0 <= '1';
        wait for 10 ns;

        -- a=10, b=10
        a1 <= '1'; a0 <= '0';
        b1 <= '1'; b0 <= '0';
        wait for 10 ns;

        -- a=10, b=11
        a1 <= '1'; a0 <= '0';
        b1 <= '1'; b0 <= '1';
        wait for 10 ns;

        -- a=11, b=00
        a1 <= '1'; a0 <= '1';
        b1 <= '0'; b0 <= '0';
        wait for 10 ns;

        -- a=11, b=01
        a1 <= '1'; a0 <= '1';
        b1 <= '0'; b0 <= '1';
        wait for 10 ns;

        -- a=11, b=10
        a1 <= '1'; a0 <= '1';
        b1 <= '1'; b0 <= '0';
        wait for 10 ns;

        -- a=11, b=11
        a1 <= '1'; a0 <= '1';
        b1 <= '1'; b0 <= '1';
        wait for 10 ns;

        wait; -- end simulation
    end process;

END behavior;
