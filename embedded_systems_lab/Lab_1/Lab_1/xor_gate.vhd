library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity xor_gate is
	PORT (x, y: IN STD_LOGIC;
			z: OUT STD_LOGIC);
end xor_gate;

architecture dataflow of xor_gate is
begin
	z <= x XOR y;
end dataflow;

