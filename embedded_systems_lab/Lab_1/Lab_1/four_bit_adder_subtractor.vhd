library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity four_bit_adder_subtractor is
	PORT (a0, a1, a2, a3: IN STD_LOGIC;
			b0, b1 ,b2, b3: IN STD_LOGIC;
			k: IN STD_LOGIC;
			s0, s1, s2, s3, c: OUT STD_LOGIC);
end four_bit_adder_subtractor;

architecture structural of four_bit_adder_subtractor is
	COMPONENT xor_gate IS
		PORT (x, y: IN STD_LOGIC;
				z: OUT STD_LOGIC);
	END COMPONENT;
	COMPONENT full_adder IS
		PORT (x, y, z:  IN STD_LOGIC;
				s, c: OUT STD_LOGIC);
	END COMPONENT;
	
	SIGNAL xor0_res, xor1_res, xor2_res, xor3_res, c1, c2, c3: STD_LOGIC;
begin
	xor_0: xor_gate PORT MAP (x => b0, y => k, z => xor0_res);
	xor_1: xor_gate PORT MAP (x => b1, y => k, z => xor1_res);
	xor_2: xor_gate PORT MAP (x => b2, y => k, z => xor2_res);
	xor_3: xor_gate PORT MAP (x => b3, y => k, z => xor3_res);
	
	FA0: full_adder PORT MAP (x => a0, y => xor0_res, z => k,   s => s0, c => c1);
   FA1: full_adder PORT MAP (x => a1, y => xor1_res, z => c1, s => s1, c => c2);
   FA2: full_adder PORT MAP (x => a2, y => xor2_res, z => c2, s => s2, c => c3);
   FA3: full_adder PORT MAP (x => a3, y => xor3_res, z => c3, s => s3, c => c);
	
end structural;

