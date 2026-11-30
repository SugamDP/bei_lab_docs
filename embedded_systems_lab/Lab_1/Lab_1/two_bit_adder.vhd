library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity two_bit_adder is
	PORT (a0, a1: IN STD_LOGIC;
			b0, b1: IN STD_LOGIC;
			s0, s1, carry: OUT STD_LOGIC);
end two_bit_adder;

architecture structural of two_bit_adder is
	COMPONENT half_adder IS
		PORT (x, y: IN STD_LOGIC;
				sum, carry: OUT STD_LOGIC);
	END COMPONENT;
	
	COMPONENT full_adder IS
		PORT (x, y, z: IN STD_LOGIC;
				s, c: OUT STD_LOGIC);
	END COMPONENT;
	
	SIGNAL c0: STD_LOGIC;
				
begin	
	HA: half_adder PORT MAP (x=>a0, y=>b0, sum=>s0, carry=>c0);
	FA: full_adder PORT MAP (x=>a1, y=>b1, z=>c0, s=>s1, c=>carry);

end structural;

