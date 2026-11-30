library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
	PORT (x, y, z: IN STD_LOGIC;
			s, c: OUT STD_LOGIC);
end full_adder;

architecture structural of full_adder is

	COMPONENT half_adder IS
		PORT (x, y: IN STD_LOGIC;
				sum, carry: OUT STD_LOGIC);
	END COMPONENT;
	COMPONENT or_gate IS
		PORT (x, y: IN STD_LOGIC;
				z: OUT STD_LOGIC);
	END COMPONENT;
	SIGNAL s1, c1, c2: STD_LOGIC;
begin
	
	HA0: half_adder PORT MAP (x=>x, y=>y, sum=>s1, carry=>c1);
	HA1: half_adder PORT MAP (x=>s1, y=>z, sum=>s, carry=>c2);
	OR1: or_gate PORT MAP (x=>c1, y=>c2, z=>c);

end structural;

